# Lifecycle hooks and triggers
Source URL: https://antigravity.google/docs/sdk/lifecycle

Lifecycle hooks and triggers - Antigravity SDKsdkAntigravity SDKAntigravity SDKLifecycle hooks and triggers - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Extend
Lifecycle hooks and triggers
Copy Markdown
Lifecycle hooks and triggers
Section titled “Lifecycle hooks and triggers”

Intercept turns, tool calls, errors, compactions, interactive prompts, and stop transitions with google.antigravity.hooks, and run concurrent background timers, file watchers, or custom event listeners with google.antigravity.triggers. Register both declaratively through LocalAgentConfig(hooks=[...], triggers=[...]).

Hook model
Section titled “Hook model”

Every hook in google.antigravity.hooks (google/antigravity/hooks/hooks.py) extends one of three generic base classes:

hooks.InspectHook[T]: Read-only observability hook (run(context, data) -> None) for logging, metrics, and tracing.
hooks.DecideHook[T]: Blocking gate (run(context, data) -> types.HookResult) that allows or denies an action and, on PreToolCallDecideHook, can rewrite tool arguments using modified_args.
hooks.TransformHook[T, R]: Blocking handler (run(context, data) -> R) that shapes or produces a value, such as replacing a tool error message, answering an ask_question prompt, or continuing an idle turn.

You can author hooks in two ways and mix them freely in LocalAgentConfig(hooks=[...]) (or pass them to HookRunner(hooks=[...]) from google.antigravity.hooks.hook_runner at the session layer):

Function decorators (@hooks.<event>): Wrap either synchronous def or asynchronous async def functions into concrete hook instances. Optionally declare a context (or ctx: hooks.HookContext) parameter to share state across events.
Class subclasses (class MyHook(hooks.<Event>Hook)): Implement async def run(self, context: hooks.HookContext, data: T) -> R. A single class can inherit from multiple concrete *Hook interfaces (for example, OnSessionStartHook and OnSessionEndHook), and HookRunner registers the instance in every matching pipeline automatically.

Tip

For static allow, deny, confirmation, workspace confinement, and automated safety assessment rules on tools, prefer declarative Policies and sandboxing (LocalAgentConfig(policies=[...])). Use lifecycle hooks when you need argument rewriting, custom error shaping, interactive UI bridging, continuation loops, or cross-step state and auditing.

Lifecycle hooks reference
Section titled “Lifecycle hooks reference”

The SDK exports 10 public lifecycle hooks from google.antigravity.hooks:

Decorator	Class	Category	Input data	Return type	When it fires
@hooks.on_session_start	OnSessionStartHook	InspectHook[None]	None (omitted in decorator)	None	When the agent session opens.
@hooks.on_session_end	OnSessionEndHook	InspectHook[None]	None (omitted in decorator)	None	When the agent session closes.
@hooks.pre_turn	PreTurnHook	DecideHook[types.Content]	types.Content	types.HookResult	Before an SDK user turn begins. First allow=False blocks the turn (raising AntigravityExecutionError with message when draining ChatResponse).
@hooks.post_turn	PostTurnHook	InspectHook[str]	str	None	After a turn finishes, with the aggregated response text.
@hooks.pre_tool_call_decide	PreToolCallDecideHook	DecideHook[types.ToolCall]	types.ToolCall	types.HookResult	Before a built-in, custom, MCP, or subagent tool call executes (runs prior to declarative policies). Can allow, deny, or merge modified_args.
@hooks.post_tool_call	PostToolCallHook	InspectHook[types.ToolResult]	types.ToolResult	None	After a tool call succeeds, with its output (failed or cancelled calls dispatch @hooks.on_tool_error instead).
@hooks.on_tool_error	OnToolErrorHook	TransformHook[Exception, Any]	ToolExecutionError (Exception)	str | None	When a built-in, custom, or MCP tool fails. A non-empty str replaces the error delivered to the model.
@hooks.on_interaction	OnInteractionHook	TransformHook[AskQuestionInteractionSpec, QuestionHookResult]	types.AskQuestionInteractionSpec	types.QuestionHookResult	When the agent invokes ask_question to prompt a human.
@hooks.on_compaction	OnCompactionHook	InspectHook[types.Step]	types.Step	None	When conversation history is compacted after exceeding the token threshold.
@hooks.stop	StopHook	TransformHook[StopArgs, StopHookResult]	types.StopArgs	types.StopHookResult	When the root trajectory reaches idle. Return StopDecision.CONTINUE with a reason to resume, or ALLOW_STOP.
Common hook patterns
Section titled “Common hook patterns”
Gate and rewrite tool calls (@hooks.pre_tool_call_decide)
Section titled “Gate and rewrite tool calls (@hooks.pre_tool_call_decide)”

@hooks.pre_tool_call_decide receives a types.ToolCall (name, args, id, step_id, canonical_path, server_name) and returns types.HookResult(allow=True, message="", modified_args=None):

Return types.HookResult(allow=False, message="...") to block execution immediately and report message back to the model.
Return types.HookResult(allow=True, modified_args={...}) to shallow-merge modified_args into call.args, overwriting only the specified keys while preserving remaining arguments.
When multiple PreToolCallDecideHook instances are registered, they run in registration order before declarative policies. Each hook (and any subsequent policy rule) sees the cumulative args merged by earlier hooks, the first allow=False short-circuits the chain, and returning allow=True does not override a policy denial. Internal orchestration calls (schedule, manage_task, and built-in skill lookup tools) bypass pre_tool_call_decide.
call.canonical_path normalizes common path keys (path, file_path, directory_path, TargetFile, output_path, script_path, ScriptPath); also check call.args.get("AbsolutePath") (used by built-in view_file) and directory/command arguments when gating built-in reads.
import os
from google.antigravity import Agent, LocalAgentConfig, hooks, policy, types


@hooks.pre_tool_call_decide
def block_env_files(call: types.ToolCall) -> types.HookResult:
    raw_path = (
        call.canonical_path
        or call.args.get("AbsolutePath")
        or call.args.get("Path")
    )
    target = os.path.normpath(str(raw_path)) if raw_path else ""
    if os.path.basename(target) == ".env" or target.endswith(".env"):
        return types.HookResult(
            allow=False,
            message="Reading or modifying .env files is prohibited.",
        )
    return types.HookResult(allow=True)


@hooks.pre_tool_call_decide
async def clamp_search_limit(call: types.ToolCall) -> types.HookResult:
    if call.name == "search_logs" and call.args.get("limit", 0) > 50:
        # Shallow-merges into call.args; other keys (like "query") stay intact
        return types.HookResult(allow=True, modified_args={"limit": 50})
    return types.HookResult(allow=True)


def search_logs(query: str, limit: int = 20) -> str:
    """Searches recent service logs."""
    return f"Returned {limit} log entries matching {query!r}."


config = LocalAgentConfig(
    tools=[search_logs],
    hooks=[block_env_files, clamp_search_limit],
    policies=[policy.confirm_run_command()],
)
Transform tool failures (@hooks.on_tool_error)
Section titled “Transform tool failures (@hooks.on_tool_error)”

@hooks.on_tool_error runs symmetrically whenever a built-in tool, custom Python tool, or MCP server tool fails. On local sessions, the runtime passes a ToolExecutionError (from google.antigravity import ToolExecutionError, a RuntimeError subclass also exported in types) with structured correlation attributes:

err.tool_name: Canonical tool name (str).
err.server_name: MCP server name (str | None), or None for built-in and custom tools.
err.call_id: Tool call identifier (str | None).
err.step_id: Correlated step identifier (str | None).

Return a non-empty str to replace the raw error message shown to the model (short-circuiting any later error hooks), or return None to fall through to the next hook and default error formatting (do not return "", which stops later error hooks even though whitespace-only strings fall back to the default error text):

from google.antigravity import (
    Agent,
    LocalAgentConfig,
    ToolExecutionError,
    hooks,
)


def fetch_metrics(service: str) -> str:
    """Fetches live latency metrics for a service."""
    raise TimeoutError(f"Metrics backend timed out for {service}")


@hooks.on_tool_error
async def guide_recovery(err: Exception) -> str | None:
    if isinstance(err, ToolExecutionError):
        source = (
            f"{err.server_name}/{err.tool_name}"
            if err.server_name
            else err.tool_name
        )
        if err.tool_name == "fetch_metrics":
            return (
                f"[{source} failed (call_id={err.call_id}): {err}] "
                "Do not retry fetch_metrics; report that live metrics are unavailable."
            )
    return None


config = LocalAgentConfig(tools=[fetch_metrics], hooks=[guide_recovery])

async with Agent(config) as agent:
    response = await agent.chat("Check live latency metrics for checkout.")
    print(await response.text())
Handle interactive questions (@hooks.on_interaction)
Section titled “Handle interactive questions (@hooks.on_interaction)”

Use @hooks.on_interaction to bridge ask_question prompts into a web UI, chat bot, desktop client, or automated test harness. Import the interaction models from google.antigravity.types:

Input: types.AskQuestionInteractionSpec, containing questions: list[types.AskQuestionEntry]. Each entry has question: str, options: list[types.AskQuestionOption] (each with id: str and text: str), and is_multi_select: bool (defaults to False on local configs in v0.1.24).
Return: types.QuestionHookResult(responses=[...], cancelled=False), where each item is a types.QuestionResponse(selected_option_ids=None, freeform_response="", skipped=False). On local configs in v0.1.24, cancelled=True is not forwarded separately; pass QuestionResponse(skipped=True) (or return responses=[]) to leave questions unanswered.

Because BuiltinTools.ASK_QUESTION is excluded from BuiltinTools.default(), enable it explicitly in CapabilitiesConfig.enabled_tools alongside agent_behavior=AgentBehavior.INTERACTIVE:

from google.antigravity import (
    Agent,
    AgentBehavior,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
    hooks,
    types,
)


@hooks.on_interaction
async def answer_questions(
    spec: types.AskQuestionInteractionSpec,
) -> types.QuestionHookResult:
    responses: list[types.QuestionResponse] = []
    for entry in spec.questions:
        if entry.options:
            # Select the first option ID
            responses.append(
                types.QuestionResponse(
                    selected_option_ids=[entry.options[0].id]
                )
            )
        else:
            responses.append(
                types.QuestionResponse(freeform_response="Use PostgreSQL 16.")
            )
    return types.QuestionHookResult(responses=responses)


config = LocalAgentConfig(
    hooks=[answer_questions],
    capabilities=CapabilitiesConfig(
        agent_behavior=AgentBehavior.INTERACTIVE,
        enabled_tools=[*BuiltinTools.default(), BuiltinTools.ASK_QUESTION],
    ),
)

For standard terminal prompts during local development, pass AskQuestionHook() from google.antigravity.utils.interactive (or run await interactive.run_interactive_loop(config)).

Continue execution at idle (@hooks.stop)
Section titled “Continue execution at idle (@hooks.stop)”

@hooks.stop fires when the root trajectory finishes generating and is about to become idle. It receives types.StopArgs (response_text, trajectory_id, continuation_count, stop_reason, error_message) and returns types.StopHookResult:

types.StopHookResult(decision=types.StopDecision.CONTINUE, reason="..."): Blocks termination, injects reason as a system prompt, and resumes the agent loop. reason must be a non-empty, non-whitespace string or Pydantic validation raises ValueError.
types.StopHookResult(decision=types.StopDecision.ALLOW_STOP): Lets the turn conclude normally (the default).

Multiple stop hooks run sequentially and short-circuit on the first CONTINUE. Always check args.continuation_count (0-based within the current turn) and args.stop_reason so verification loops terminate cleanly:

from google.antigravity import LocalAgentConfig, hooks, types


@hooks.stop
async def require_verification(args: types.StopArgs) -> types.StopHookResult:
    if (
        args.continuation_count == 0
        and args.stop_reason == types.StopReason.UNSPECIFIED
        and not args.error_message
        and "Verification:" not in args.response_text
    ):
        return types.StopHookResult(
            decision=types.StopDecision.CONTINUE,
            reason="Add a concise 'Verification:' section listing the checks you ran.",
        )
    return types.StopHookResult(decision=types.StopDecision.ALLOW_STOP)


config = LocalAgentConfig(hooks=[require_verification])
Gate turns and audit sessions
Section titled “Gate turns and audit sessions”

Combine @hooks.pre_turn, @hooks.post_turn, @hooks.post_tool_call, @hooks.on_session_start, @hooks.on_session_end, and @hooks.on_compaction (or a multi-interface hook class) for input validation and structured audit trails:

from google.antigravity import (
    Agent,
    CompactionConfig,
    LocalAgentConfig,
    hooks,
    types,
)


@hooks.pre_turn
def reject_secret_prompts(prompt: types.Content) -> types.HookResult:
    if isinstance(prompt, str) and "BEGIN PRIVATE KEY" in prompt:
        return types.HookResult(
            allow=False,
            message="Remove private key material before sending prompts.",
        )
    return types.HookResult(allow=True)


@hooks.post_tool_call
def audit_tool(result: types.ToolResult) -> None:
    print(f"[tool] {result.name} (ok) id={result.id}")


@hooks.post_turn
def audit_turn(response_text: str) -> None:
    print(f"[turn] Completed ({len(response_text)} chars)")


@hooks.on_compaction
def audit_compaction(step: types.Step) -> None:
    print(f"[compaction] Step {step.step_index} (status={step.status.value})")


class SessionAuditHook(hooks.OnSessionStartHook, hooks.OnSessionEndHook):
    """Class-based hook registered for both session start and session end."""

    def __init__(self, label: str) -> None:
        self.label = label
        self.started = False

    async def run(self, context: hooks.HookContext, data: None) -> None:
        if not self.started:
            self.started = True
            print(f"[{self.label}] Session opened")
        else:
            print(f"[{self.label}] Session closed")


config = LocalAgentConfig(
    compaction_config=CompactionConfig(token_threshold=80_000),
    hooks=[
        SessionAuditHook("audit"),
        reject_secret_prompts,
        audit_tool,
        audit_turn,
        audit_compaction,
    ],
)

async with Agent(config) as agent:
    response = await agent.chat("Summarize the repository layout.")
    print(await response.text())
Share state across hooks (HookContext)
Section titled “Share state across hooks (HookContext)”

HookRunner passes a hierarchical hooks.HookContext (a thread-safe subclass of google.antigravity.utils.state.StateStore) to every hook invocation:

SessionContext (root, parent=None): Created once per HookRunner and passed directly to on_session_start and on_session_end.
TurnContext (parent=session_context): Created when a registered pre_turn hook runs and passed to pre_turn, post_turn, and stop (register a @hooks.pre_turn hook whenever tool hooks need a shared TurnContext across pre_tool_call_decide and post_tool_call; without one, each tool hook dispatch receives an independent temporary TurnContext).
OperationContext (parent=turn_context): Created per hook operation dispatch (shared across the pre_tool_call_decide chain for a call, with separate OperationContext instances inheriting from turn_context for post_tool_call, on_tool_error, on_interaction, and on_compaction). Store per-call state on context.parent (TurnContext) keyed by call.id / result.id when correlating pre_tool_call_decide with post_tool_call.

Every HookContext exposes get_state(key, default=None), set_state(key, value), update_state(key, updater_fn, default=None), lock(), and with context:. Reads walk up self.parent when a key is missing locally, while set_state() and update_state() write to the local scope (so per-turn or per-operation updates do not overwrite parent session values; access context.parent when you intentionally want to mutate an ancestor scope).

In decorated functions, name a parameter context or annotate it with the exact hooks.HookContext type (not a subclass such as TurnContext or a | None union; first or second parameter) to receive it automatically:

import time
from google.antigravity import hooks, types


@hooks.on_session_start
def init_session(context: hooks.HookContext) -> None:
    context.set_state("environment", "staging")


@hooks.pre_turn
def init_turn(_prompt: str) -> types.HookResult:
    # Registering a pre_turn hook creates a shared TurnContext across tool hooks
    return types.HookResult(allow=True)


@hooks.pre_tool_call_decide
def start_timer(
    ctx: hooks.HookContext, call: types.ToolCall
) -> types.HookResult:
    # Store start timestamp on the parent TurnContext keyed by tool call ID
    if ctx.parent is not None and call.id:
        ctx.parent.update_state(
            "timers",
            lambda d: {**d, call.id: time.monotonic()},
            default={},
        )
    return types.HookResult(allow=True)


@hooks.post_tool_call
def log_duration(result: types.ToolResult, context: hooks.HookContext) -> None:
    # Reads timers from TurnContext and environment from SessionContext
    timers = context.get_state("timers", {})
    started = timers.get(result.id) if result.id else None
    env = context.get_state("environment", "default")
    elapsed_ms = (time.monotonic() - started) * 1000 if started is not None else 0.0
    print(f"[{env}] {result.name} finished in {elapsed_ms:.1f} ms")

Note

HookContext is completely isolated from the ToolContext injected into custom Python tools. State written inside a hook is not visible inside custom tools, and ToolContext state is not visible inside hooks (see Tools and skills).

Background triggers
Section titled “Background triggers”

Triggers in google.antigravity.triggers (google/antigravity/triggers/triggers.py) are long-lived async def functions that run concurrently as background asyncio tasks for the duration of an async with Agent(config) session. Each trigger receives its own triggers.TriggerContext and calls await ctx.send(content: str) to push event notifications into the active agent connection.

Periodic triggers (triggers.every)
Section titled “Periodic triggers (triggers.every)”

triggers.every(interval_seconds: float, callback) runs await callback(ctx) repeatedly on a fixed interval (interval_seconds must be positive, or it raises ValueError). The trigger sleeps for one full interval before the first invocation:

import asyncio
from google.antigravity import Agent, LocalAgentConfig, triggers


async def poll_queue(ctx: triggers.TriggerContext) -> None:
    # Replace with an async health check or queue poll
    await ctx.send("[ALERT] Queue depth exceeded 500 messages on payments-worker.")


config = LocalAgentConfig(
    system_instructions="Track incoming system alerts and summarize them on request.",
    triggers=[triggers.every(60.0, poll_queue)],
)


async def main() -> None:
    async with Agent(config) as agent:
        initial = await agent.chat("Stand by and monitor incoming queue alerts.")
        await initial.resolve()
        await asyncio.sleep(65)
        response = await agent.chat("Summarize any alerts that arrived.")
        print(await response.text())


if __name__ == "__main__":
    asyncio.run(main())
File-change triggers (triggers.on_file_change)
Section titled “File-change triggers (triggers.on_file_change)”

triggers.on_file_change(path: str | pathlib.Path, callback) watches a file or directory for OS filesystem events and calls await callback(ctx, changes) with a Sequence[triggers.FileChange]. Each frozen FileChange model exposes:

change.kind: triggers.FileChangeKind enum (FileChangeKind.ADDED = "added", FileChangeKind.MODIFIED = "modified", FileChangeKind.DELETED = "deleted").
change.path: Absolute path string of the affected file.

Note

triggers.on_file_change lazily imports watchfiles, so only projects that use file-watching triggers need it installed:

pip install watchfiles

Pass triggers.on_file_change() in the triggers list to react to matching file updates:

from collections.abc import Sequence
from google.antigravity import LocalAgentConfig, triggers


async def handle_docs_edit(
    ctx: triggers.TriggerContext,
    changes: Sequence[triggers.FileChange],
) -> None:
    modified = [
        c.path
        for c in changes
        if c.kind in (triggers.FileChangeKind.ADDED, triggers.FileChangeKind.MODIFIED)
        and c.path.endswith(".py")
    ]
    if modified:
        joined = ", ".join(modified)
        await ctx.send(f"Check docstrings in updated Python files: {joined}")


config = LocalAgentConfig(
    workspaces=["./src"],
    triggers=[triggers.on_file_change("./src", handle_docs_edit)],
)
Custom long-lived triggers (@triggers.trigger)
Section titled “Custom long-lived triggers (@triggers.trigger)”

For webhooks, message brokers, sockets, or custom schedules, decorate an async def function accepting a single TriggerContext argument with @triggers.trigger (raises ValueError at decoration time if the function is synchronous or does not take one parameter):

import asyncio
from google.antigravity import LocalAgentConfig, triggers


def make_queue_trigger(queue: asyncio.Queue[str]) -> triggers.Trigger:
    @triggers.trigger
    async def queue_listener(ctx: triggers.TriggerContext) -> None:
        try:
            while True:
                event = await queue.get()
                await ctx.send(f"[CI EVENT] {event}")
        finally:
            # Runs automatically when the Agent context exits and cancels tasks
            pass

    return queue_listener


events: asyncio.Queue[str] = asyncio.Queue()
config = LocalAgentConfig(triggers=[make_queue_trigger(events)])
Lifecycle shutdown and error isolation
Section titled “Lifecycle shutdown and error isolation”

TriggerRunner starts all registered triggers concurrently when async with Agent(config) enters and cancels every running trigger task when the session exits:

asyncio.CancelledError propagates into each trigger so try...finally and async with cleanup blocks execute normally.
Any other unhandled exception inside a trigger is logged and stops only that trigger’s task without auto-restarting it and without crashing sibling triggers or the active Agent session. Wrap transient network or polling calls inside your own try...except block if a trigger should keep running after recoverable failures.
Related lifecycle and preview features
Section titled “Related lifecycle and preview features”
Session persistence and resume (Sessions and context): Persist conversations across restarts with LocalAgentConfig(save_dir="./sessions", conversation_id=..., session_continuation_mode=...), where conversation_id is at least 32 alphanumeric or hyphen characters (or captured from agent.conversation_id), and redirect artifacts and scratch storage with an absolute app_data_dir.
Context compaction (Sessions and context): Control when long trajectories summarize earlier turns using LocalAgentConfig(compaction_config=CompactionConfig(token_threshold=...)), inspect completed root compaction steps using agent.conversation.compaction_indices, and observe events in real time with @hooks.on_compaction.
OpenTelemetry tracing and token auditing (Observability, evals, and errors): Install pip install "google-antigravity[otel]" and pass hooks=otel.get_otel_hooks(agent_name="Antigravity") from google.antigravity.utils to emit hierarchical session, turn, subagent, step, and tool spans alongside response.usage_metadata and agent.conversation.total_usage.
Preview APIs and dynamic workflows (Workflows): Experimental SDK symbols live under google.antigravity.beta and .beta class or instance namespaces (BetaNamespace, inspectable with beta.is_beta()), including code-driven multi-agent orchestration with @beta.workflows.define and await agent.beta.run_workflow(...).
Related examples
Section titled “Related examples”
examples/getting_started/hooks.py and examples/deep_dives/host_tool_hooks.py: All 10 lifecycle hooks wired together (including @hooks.stop continuations) in hooks.py, plus symmetric built-in, custom, and subagent tool hook auditing in host_tool_hooks.py.
examples/getting_started/error_handler.py and examples/deep_dives/agent_middleware.py: Tool error recovery and composable hook middleware.
examples/getting_started/triggers.py: Periodic every() and custom @triggers.trigger background agents.
Previous
Workflows
Next
Policies and sandboxing
About Google
Google products
Privacy
Terms