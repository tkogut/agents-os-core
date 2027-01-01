# Policies and sandboxing
Source URL: https://antigravity.google/docs/sdk/policies

Policies and sandboxing - Antigravity SDKsdkAntigravity SDKAntigravity SDKPolicies and sandboxing - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Security and operations
Policies and sandboxing
Copy Markdown
Policies and sandboxing
Section titled “Policies and sandboxing”

Control which tools an agent can run, require human confirmation for sensitive actions, and confine shell commands with OS-level sandboxing. Use declarative policies for runtime guardrails across built-in tools, custom Python tools, MCP servers, and subagents, and pair them with RunCommandConfig(enable_sandbox=True) for defense in depth.

Default security posture
Section titled “Default security posture”

LocalAgentConfig, LiteRTAgentConfig, and LocalOpenAIAgentConfig ship with conservative defaults:

Shell commands are denied by default: policies defaults to policy.confirm_run_command(), which blocks run_command and approves all other enabled tools (including file reads and edits, web tools, custom Python tools, MCP tools, and subagents).
Workspace path containment is active: Workspace path operations (file and directory tools, run_command working directories, and run_workflow script paths) are scoped to workspaces (defaults to [os.getcwd()], plus app_data_dir, configured skills_paths, and the OS temporary directory) with .. and symlink resolution, and sensitive in-workspace files (such as .env files and writes into .git) require confirmation (automatically denied under the default confirm_run_command() when no approval handler is provided). For @hooks.pre_tool_call_decide hooks and recorded Step.tool_calls, ToolCall.canonical_path also collapses . and .. segments.
Startup safety guard: If write tools or MCP servers are active and you pass an empty policies=[] without registering a PreToolCallDecideHook, entering async with Agent(config) raises a ValueError.
Subagent inheritance: Policies configured on the root agent also enforce every tool call made inside subagent and workflow trajectories.
Removing tools vs. denying calls
Section titled “Removing tools vs. denying calls”

You can restrict tools at two distinct layers depending on whether the model should see the tool definition:

Mechanism	Layer	Visible to model	Best for
CapabilitiesConfig.enabled_tools / disabled_tools	Session configuration	No (removed from prompt)	Tools the agent never needs, saving context tokens and preventing attempted calls.
policy.deny() / policy.ask_user()	Runtime hook evaluation	Yes (rejected or gated per call)	Conditional checks on arguments, interactive confirmation, or returning targeted denial reasons.

See Tools and skills for CapabilitiesConfig and BuiltinTools presets.

Imports
Section titled “Imports”

Import policy builders and presets from the top-level google.antigravity.policy package:

from google.antigravity import policy

google.antigravity.policy exports allow, allow_all, ask_user, auto, AutoPolicy, confirm_run_command, Decision, deny, deny_all, Policy, safe_defaults, and workspace_only.

For low-level hook wiring and type aliases (enforce, flatten_policies, Predicate, and AskUserHandler), import from google.antigravity.hooks.policy:

from google.antigravity.hooks.policy import (
    AskUserHandler,
    Predicate,
    enforce,
    flatten_policies,
)

Pass single Policy instances or nested lists of policies to LocalAgentConfig(policies=[...]). The SDK flattens nested sequences automatically.

Policy rule builders
Section titled “Policy rule builders”

Every rule produces a frozen Policy dataclass (tool, decision, when, ask_user, name, reason) with a Decision enum outcome (Decision.APPROVE, Decision.DENY, or Decision.ASK_USER):

Builder	Signature	Description
policy.allow	allow(tool, mcp_tools=None, *, when=None, name="")	Approves matching calls (Decision.APPROVE). Returns Policy for a tool string or list[Policy] for an MCP server config.
policy.deny	deny(tool, mcp_tools=None, *, when=None, name="", reason="")	Blocks matching calls (Decision.DENY) and returns reason (or a default policy message) to the model.
policy.ask_user	ask_user(tool, mcp_tools=None, *, handler=None, when=None, name="", reason="")	Prompts handler (Decision.ASK_USER) before execution. Approves when handler returns True and denies when False (provide a non-None handler; omitting it auto-denies at runtime on local configs and raises ValueError in enforce()).

The tool target accepts an exact built-in tool name (such as types.BuiltinTools.VIEW_FILE.value or "run_command"), an exact custom Python tool function name, "*" for all tools, or a types.BaseMcpServerConfig instance (for server-wide server/* or per-tool rules; general glob or regex patterns are not interpreted). Passing policies=[...] replaces the default confirm_run_command(), and unmatched tool calls fail closed (denied) when explicit rules are present without a catch-all wildcard.

import asyncio
from google.antigravity import Agent, LocalAgentConfig, policy, types


def approve_shell(tool_call: types.ToolCall, reason: str = "") -> bool:
    print(f"Confirm {tool_call.name}: {tool_call.args} ({reason})")
    return False


async def main() -> None:
    config = LocalAgentConfig(
        policies=[
            policy.deny_all(),
            policy.allow(types.BuiltinTools.VIEW_FILE.value),
            policy.allow(types.BuiltinTools.SEARCH_WEB.value),
            policy.ask_user(
                types.BuiltinTools.RUN_COMMAND.value,
                handler=approve_shell,
                name="confirm-shell",
                reason="Shell commands require explicit review.",
            ),
        ],
    )
    async with Agent(config) as agent:
        response = await agent.chat("Inspect the README in this directory.")
        print(await response.text())


if __name__ == "__main__":
    asyncio.run(main())
MCP server policy overloads
Section titled “MCP server policy overloads”

allow, deny, and ask_user are overloaded to accept an MCP server configuration object (types.McpStdioServer or types.McpStreamableHttpServer) and an optional mcp_tools sequence of tool names (list[str] or tuple[str, ...], not a single string):

Omit mcp_tools to generate a server-wide prefix rule ("server_name/*").
Pass mcp_tools=["tool_a", "tool_b"] to generate specific rules ("server_name/tool_a", "server_name/tool_b").
from google.antigravity import LocalAgentConfig, policy, types

db_server = types.McpStdioServer(
    name="analytics_db",
    command="python3",
    args=["db_mcp_server.py"],
    force_all_tools_eager=True,  # Needed when deny_all() blocks view_file
)

config = LocalAgentConfig(
    mcp_servers=[db_server],
    policies=[
        policy.deny_all(),
        policy.allow(db_server),
        policy.deny(
            db_server,
            ["drop_table", "truncate_table"],
            reason="Destructive schema operations are blocked.",
        ),
        policy.ask_user(
            db_server,
            ["run_migration"],
            handler=my_approval_handler,
        ),
    ],
)

Because specific rules outrank server-prefix rules, drop_table is denied and run_migration requires confirmation even though policy.allow(db_server) approves the rest of analytics_db.

Conditional predicates with when
Section titled “Conditional predicates with when”

Pass a when predicate to restrict a rule based on runtime call arguments. Predicates can be synchronous or async functions returning bool, and support three parameter styles:

Argument dictionary (default): Receive tool_call.args as dict[str, Any] when unannotated or annotated as dict.
Typed Pydantic model: Annotate the first parameter with a pydantic.BaseModel subclass to validate and parse tool_call.args before checking fields.
Full ToolCall: Annotate the first parameter with types.ToolCall to inspect name, args, and server_name (on local agent configs, canonical_path, id, and step_id are None inside dynamic policy when and ask_user callbacks; normalize path entries directly from call.args).
import os
import pydantic
from google.antigravity import LocalAgentConfig, policy, types


class RunCommandArgs(pydantic.BaseModel):
    command_line: str = pydantic.Field(
        validation_alias=pydantic.AliasChoices("command_line", "CommandLine")
    )


def blocks_destructive_rm(args: RunCommandArgs) -> bool:
    return "rm " in f"{args.command_line} "


async def touches_secret_file(call: types.ToolCall) -> bool:
    raw = (
        call.args.get("TargetFile")
        or call.args.get("AbsolutePath")
        or call.args.get("file_path")
        or call.args.get("path")
        or ""
    )
    path = os.path.normpath(str(raw)) if raw else ""
    return path.endswith((".env", ".pem", ".key"))


config = LocalAgentConfig(
    policies=[
        policy.allow(types.BuiltinTools.VIEW_FILE.value),
        policy.allow(types.BuiltinTools.EDIT_FILE.value),
        policy.allow(types.BuiltinTools.RUN_COMMAND.value),
        policy.allow(types.BuiltinTools.READ_URL_CONTENT.value),
        # Dict predicate (specific deny overrides the allow rule above)
        policy.deny(
            types.BuiltinTools.READ_URL_CONTENT.value,
            when=lambda args: "internal.example" in str(args.get("Url", "")),
            name="block-internal-urls",
        ),
        # Typed Pydantic predicate
        policy.deny(
            types.BuiltinTools.RUN_COMMAND.value,
            when=blocks_destructive_rm,
            name="block-rm",
            reason="File deletion commands are prohibited.",
        ),
        # Full ToolCall async predicate (normalizes TargetFile from call.args)
        policy.deny(
            types.BuiltinTools.EDIT_FILE.value,
            when=touches_secret_file,
            name="protect-secrets",
            reason="Credential files cannot be modified.",
        ),
    ],
)

Fail-closed predicate evaluation

If a when predicate or ask_user handler raises an exception (including a Pydantic validation error when parsing unexpected arguments), policy evaluation fails closed and denies the tool call rather than allowing it through.

Built-in policy presets
Section titled “Built-in policy presets”

Use the built-in preset functions to configure common security postures without enumerating every tool:

Preset	Returns	Behavior
policy.confirm_run_command(handler=None)	list[Policy]	Default on local agent configs. Allows all tools with "*" while denying run_command (when handler is None) or prompting handler on run_command (when provided).
policy.safe_defaults(handler)	list[Policy]	Allows read-only tools (view_file, read_url_content, schedule, finish, plus legacy list_directory, search_directory, find_file) and prompts handler with ask_user("*") for everything else.
policy.workspace_only(workspaces)	list[Policy]	Preserves native runtime workspace path containment when combined with policy.allow_all() (pass config.workspaces; containment always enforces config.workspaces plus app_data_dir, configured skill paths, and the OS temp directory across file/directory tools, run_command working directories, and run_workflow scripts, and does not grant an allow rule on its own).
policy.deny_all()	Policy	Equivalent to deny("*", name="deny_all"). Pair with specific allow() and ask_user() rules for a strict allowlist posture.
policy.allow_all()	Policy	Equivalent to allow("*", name="allow_all"). Approves every tool call without confirmation, including run_command.

Pair
allow_all()
with
workspace_only(workspaces)

Passing policies=[policy.allow_all()] on its own disables automatic workspace path containment for file tools in addition to permitting run_command. To allow autonomous tool and shell execution while keeping view_file, create_file, and edit_file confined to your project directory, combine both presets:

workspaces = ["/abs/path/to/project"]
config = LocalAgentConfig(
    workspaces=workspaces,
    policies=[
        policy.workspace_only(workspaces),
        policy.allow_all(),
    ],
)
Automated safety assessment (policy.auto)
Section titled “Automated safety assessment (policy.auto)”

policy.auto() returns an AutoPolicy that runs pre-tool safety assessment on execution and network tools (run_command and read_url_content), while keeping built-in workspace path containment active and (when used as the sole policy) allowing unassessed workspace and custom tools without prompting:

def auto(
    *,
    name: str = "auto",
    handler: AskUserHandler | None = None,
    model: str | None = None,
) -> AutoPolicy: ...
Headless mode (handler=None): Flagged tool calls are automatically denied (Decision.DENY). When launched through run_interactive_loop(), a handler-less policy.auto() is upgraded to prompt with interactive.ask_user_handler.
Interactive or custom review (handler=...): Flagged calls invoke handler(tc, reason) (Decision.ASK_USER), passing the pending types.ToolCall and a reason: str explaining the safety risk that triggered review. Handlers can be sync or async and accept (tc) or (tc, reason="").
Assessment model (model=...): Optionally override the Gemini model identifier used for safety assessment. Leave None to use the runtime default.
Single-rule constraint: Include at most one policy.auto() rule per configuration; passing multiple AutoPolicy rules raises a ValueError. Used alone (policies=[policy.auto(...)]), native workspace path containment stays active automatically and unassessed tools are allowed; if you combine policy.auto() with other explicit rules (including policy.workspace_only(workspaces)), also include a wildcard fallback such as policy.allow_all() (with policy.workspace_only(workspaces)) or explicit allow() rules so unassessed tools do not fail closed.
from google.antigravity import Agent, LocalAgentConfig, policy, types
from google.antigravity.utils import interactive

workspaces = ["/abs/path/to/project"]

config = LocalAgentConfig(
    workspaces=workspaces,
    policies=[
        policy.auto(handler=interactive.ask_user_handler),
    ],
    hooks=[interactive.AskQuestionHook()],
    capabilities=types.CapabilitiesConfig(
        agent_behavior=types.AgentBehavior.INTERACTIVE,
        enabled_tools=[
            *types.BuiltinTools.default(),
            types.BuiltinTools.ASK_QUESTION,
        ],
    ),
)
Policy evaluation precedence
Section titled “Policy evaluation precedence”

Regardless of the order rules appear in policies=[...], the local runtime enforces built-in workspace path containment first (unless disabled by standalone policy.allow_all() without policy.workspace_only()) and then groups rules by target specificity and safety outcome. Within the same precedence tier, rules evaluate in declaration order, the first matching rule wins (short-circuit evaluation), and any call that matches no rule when explicit rules are present is denied (fail-closed):

Priority	Scope	Decision	Example
1 (highest)	Specific tool or server/tool	DENY	policy.deny("run_command", when=...), policy.deny(mcp_cfg, ["drop_table"])
2	Specific tool or server/tool	ASK_USER	policy.ask_user("edit_file", handler=..., when=...)
3	Specific tool or server/tool	APPROVE	policy.allow("view_file"), policy.allow(mcp_cfg, ["query"])
4	MCP server prefix (server/*)	DENY	policy.deny(mcp_cfg)
5	MCP server prefix (server/*)	ASK_USER	policy.ask_user(mcp_cfg, handler=...)
6	MCP server prefix (server/*)	APPROVE	policy.allow(mcp_cfg)
Auto	Assessed execution/network tools (run_command, read_url_content)	DENY / ASK_USER / APPROVE	policy.auto(handler=...) (runs after specific and server-prefix rules; unassessed tools continue to global wildcards, or allow when policy.auto() is the sole policy)
7	Global wildcard (*)	DENY	policy.deny_all(), policy.deny("*")
8	Global wildcard (*)	ASK_USER	policy.ask_user("*", handler=...)
9 (lowest)	Global wildcard (*)	APPROVE	policy.allow_all(), policy.allow("*")

Static rules (no when predicate and not ASK_USER) evaluate directly inside the local runtime with zero IPC round-trips. Dynamic rules (those with when, ask_user, or an AutoPolicy handler) call back into your Python process.

Interactive approval and low-level enforcement
Section titled “Interactive approval and low-level enforcement”
Terminal confirmation utilities
Section titled “Terminal confirmation utilities”

google.antigravity.utils.interactive provides development-time terminal helpers for human-in-the-loop workflows (with ANSI and control-character sanitization on displayed tool names and arguments):

await run_interactive_loop(config, agent_class=Agent): Starts a terminal REPL (exit, quit, or CTRL + C to stop) that automatically attaches AskQuestionHook, sets AgentBehavior.INTERACTIVE (include BuiltinTools.ASK_QUESTION in capabilities.enabled_tools as well if you want the agent to call ask_question), upgrades unconditional deny("run_command") rules (including the default confirm_run_command()) to ask_user("run_command", handler=ask_user_handler), and upgrades handler-less policy.auto() rules to use ask_user_handler.
await ask_user_handler(tc: ToolCall, reason: str = "") -> bool: Built-in AskUserHandler that prints the tool name, optional safety reason, and arguments, then prompts Allow execution? (y/n) [n]: using non-blocking async_input().
ToolConfirmationHook: PreToolCallDecideHook subclass you can pass to hooks=[ToolConfirmationHook()] to prompt on every tool call directly through the hooks pipeline.
import asyncio
from google.antigravity import LocalAgentConfig, policy
from google.antigravity.utils import interactive

config = LocalAgentConfig(
    policies=policy.safe_defaults(handler=interactive.ask_user_handler),
)

if __name__ == "__main__":
    asyncio.run(interactive.run_interactive_loop(config))
Low-level enforce() hook factory
Section titled “Low-level enforce() hook factory”

When building directly on Layer 2 (Conversation and HookRunner) instead of Agent, convert a policy list into a PreToolCallDecideHook with google.antigravity.hooks.policy.enforce:

from google.antigravity import policy
from google.antigravity.hooks.hook_runner import HookRunner
from google.antigravity.hooks.policy import enforce

policy_hook = enforce(
    [
        policy.deny_all(),
        policy.allow("view_file"),
        policy.ask_user("run_command", handler=my_approval_handler),
    ],
    # Required whenever any rule targets an MCP server ("server/*" or "server/tool"):
    mcp_servers=None,
)

hook_runner = HookRunner(hooks=[policy_hook])

enforce() validates at construction time that every ASK_USER rule has a non-None handler and that mcp_servers is supplied whenever MCP-scoped rules are present, raising ValueError otherwise. Include policy.deny_all() when using enforce() as an allowlist (standalone enforce() allows unmatched calls, ignores policy.auto() rules, and does not enforce native workspace_only() path checks).

OS-level command sandboxing
Section titled “OS-level command sandboxing”

Policies decide whether run_command is allowed to execute; OS-level sandboxing confines what an approved shell command can access on the host filesystem and system interfaces. Configure run_command behavior with types.RunCommandConfig on CapabilitiesConfig.run_command_config (subagents inherit enable_sandbox and enable_daemons from the root agent, while SubagentCapabilities.run_command_config can override per-subagent timeout_seconds):

Field	Type	Default	Description
enable_sandbox	bool	False	Executes run_command calls inside the OS-level command sandbox when supported by the host environment.
enable_daemons	bool	False	Exposes IsDaemon=True on run_command so the agent can start background servers or watchers that outlive a single command call.
timeout_seconds	float | None	None	Maximum command runtime in seconds (> 0). When None, uses the runtime default of 600 seconds (10 minutes).
Verify sandbox enforcement at runtime
Section titled “Verify sandbox enforcement at runtime”

Inspect agent.sandbox_status (also agent.conversation.sandbox_status) after entering the session to verify how the host enforces command sandboxing:

Unavailable at preflight: When host preflight checks detect that OS-level sandboxing cannot be enforced (for example, Linux without unprivileged user namespaces or Windows builds without process security environments), the SDK logs a startup warning and sets SandboxStatus(available=False, unavailable_reason="...").
Linux, macOS, and Windows backends: Sandbox initialization failures (including restricted containers where preflight reports available=True but namespace or mount syscalls are blocked) fail the run_command call rather than silently executing unsandboxed.
No-op platforms: Platforms with a no-op sandbox backend execute run_command without OS sandboxing.

Block
BypassSandbox
when using
policy.allow_all()

Enabling enable_sandbox=True exposes an optional BypassSandbox parameter on run_command. Add an explicit policy.deny() (or policy.ask_user()) rule for BypassSandbox whenever you pair sandboxing with policy.allow_all().

The following configuration enables command sandboxing, verifies sandbox_status, and denies BypassSandbox requests:

import asyncio
from google.antigravity import (
    Agent,
    CapabilitiesConfig,
    LocalAgentConfig,
    policy,
    types,
)


async def main() -> None:
    workspaces = ["/abs/path/to/project"]
    config = LocalAgentConfig(
        workspaces=workspaces,
        capabilities=CapabilitiesConfig(
            run_command_config=types.RunCommandConfig(
                enable_sandbox=True,
                timeout_seconds=120,
                enable_daemons=False,
            ),
        ),
        # Permit sandboxed commands while blocking BypassSandbox and confining paths
        policies=[
            policy.workspace_only(workspaces),
            policy.deny(
                types.BuiltinTools.RUN_COMMAND.value,
                when=lambda args: bool(args.get("BypassSandbox")),
                name="block-sandbox-bypass",
                reason="Unsandboxed command execution is disabled.",
            ),
            policy.allow_all(),
        ],
    )

    async with Agent(config) as agent:
        status = agent.sandbox_status
        if status is not None and not status.available:
            raise RuntimeError(
                f"OS sandbox unavailable: {status.unavailable_reason}"
            )

        response = await agent.chat("Run pytest and summarize any failures.")
        print(await response.text())


if __name__ == "__main__":
    asyncio.run(main())

agent.sandbox_status returns None before the session enters async with Agent(config) or if the backend does not report sandbox status. Combine enable_sandbox=True with explicit policy.deny(), policy.ask_user(), or policy.auto() rules rather than relying on allow_all() alone in untrusted environments.

Next steps
Section titled “Next steps”
Lifecycle hooks and triggers: Rewrite tool arguments with @hooks.pre_tool_call_decide, audit results with @hooks.post_tool_call, and handle ask_question prompts.
Tools and skills: Control model-visible built-in tools and output truncation through CapabilitiesConfig.
Observability, evals, and errors: Trace tool executions with OpenTelemetry and enforce token and call budgets.
Examples: Run policies.py, sandboxing.py, and auto_policy_cli.py from the SDK repository.
Previous
Lifecycle hooks and triggers
Next
Observability, evals, and errors
About Google
Google products
Privacy
Terms