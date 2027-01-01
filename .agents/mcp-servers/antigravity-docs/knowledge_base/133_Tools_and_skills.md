# Tools and skills
Source URL: https://antigravity.google/docs/sdk/tools

Tools and skills - Antigravity SDKsdkAntigravity SDKAntigravity SDKTools and skills - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Extend
Tools and skills
Copy Markdown
Tools and skills
Section titled “Tools and skills”

Configure which built-in system and web tools your agent can see, register synchronous or asynchronous Python functions as custom tools, and attach reusable Agent Skills from SKILL.md directories or in-memory definitions. To connect external Model Context Protocol servers, see MCP.

Built-in tools reference
Section titled “Built-in tools reference”

The SDK identifies built-in tools through the BuiltinTools string enum (google.antigravity.BuiltinTools, also exported from google.antigravity.types). By default, LocalAgentConfig enables the 11 tools in BuiltinTools.default() and omits ASK_QUESTION plus the 3 deprecated directory search tools.

Enum member	Wire name	Default status	Purpose
BuiltinTools.VIEW_FILE	view_file	Enabled	Read file contents from disk.
BuiltinTools.CREATE_FILE	create_file	Enabled	Create a new file.
BuiltinTools.EDIT_FILE	edit_file	Enabled	Edit an existing file.
BuiltinTools.RUN_COMMAND	run_command	Enabled (denied by default policy)	Execute a shell command. Denied at runtime until you update policies from the default policy.confirm_run_command().
BuiltinTools.INVOKE_SUBAGENT	invoke_subagent	Enabled	Invoke a child subagent when enable_subagents=True. BuiltinTools.START_SUBAGENT ("start_subagent") is a deprecated alias that resolves to INVOKE_SUBAGENT.
BuiltinTools.RUN_WORKFLOW	run_workflow	Enabled	Execute a multi-agent Python workflow script when enable_subagents=True.
BuiltinTools.SCHEDULE	schedule	Enabled	Schedule a one-shot timer or recurring cron job during a session.
BuiltinTools.GENERATE_IMAGE	generate_image	Enabled	Generate or edit images with the configured ModelType.IMAGE model.
BuiltinTools.SEARCH_WEB	search_web	Enabled	Run Google Search queries for live web information.
BuiltinTools.READ_URL_CONTENT	read_url_content	Enabled	Fetch and read content from an HTTP or HTTPS URL.
BuiltinTools.FINISH	finish	Automatic with response_schema	Conclude a turn and return validated output when response_schema is set (registered automatically rather than toggled by enabled_tools or disabled_tools; still gated by safety policies).
BuiltinTools.ASK_QUESTION	ask_question	Disabled (opt-in)	Prompt a human for structured or freeform input. Requires explicit inclusion in enabled_tools.
BuiltinTools.LIST_DIR	list_directory	Disabled (deprecated)	List directory contents. Legacy tool; enable explicitly through enabled_tools if needed.
BuiltinTools.SEARCH_DIR	search_directory	Disabled (deprecated)	Search file contents within directories (grep). Legacy tool; off by default.
BuiltinTools.FIND_FILE	find_file	Disabled (deprecated)	Find files by name within a directory. Legacy tool; off by default.

Note

Whenever BuiltinTools.RUN_COMMAND or BuiltinTools.SCHEDULE is active, the local runtime automatically enables its paired manage_task tool so the agent can inspect, interact with, or cancel background commands and scheduled timers. manage_task does not have a separate BuiltinTools member and turns off when both RUN_COMMAND and SCHEDULE are disabled.

Tool group helpers
Section titled “Tool group helpers”

BuiltinTools provides 8 classmethod helpers that return list[BuiltinTools] collections for building tool allowlists and denylists:

Helper method	Included tools	Typical use
BuiltinTools.default()	All 11 default tools (VIEW_FILE, CREATE_FILE, EDIT_FILE, RUN_COMMAND, INVOKE_SUBAGENT, RUN_WORKFLOW, GENERATE_IMAGE, SEARCH_WEB, READ_URL_CONTENT, SCHEDULE, FINISH)	Standard autonomous agent baseline; add opt-in tools with [*BuiltinTools.default(), BuiltinTools.ASK_QUESTION].
BuiltinTools.read_only()	VIEW_FILE, READ_URL_CONTENT, SCHEDULE, FINISH	Inspection-only agents and default subagent capabilities when SubagentConfig.capabilities is None.
BuiltinTools.nondestructive()	VIEW_FILE, CREATE_FILE, EDIT_FILE, ASK_QUESTION, INVOKE_SUBAGENT, RUN_WORKFLOW, GENERATE_IMAGE, SEARCH_WEB, READ_URL_CONTENT, SCHEDULE, FINISH	Agents that can read, write files, and ask questions without executing shell commands.
BuiltinTools.minimal()	RUN_COMMAND, VIEW_FILE, CREATE_FILE, EDIT_FILE	Core software engineering toolset used by .lightweight() and small-context models.
BuiltinTools.file_tools()	VIEW_FILE, CREATE_FILE, EDIT_FILE	File read, create, and edit operations (the marker set emitted by policy.workspace_only(); local workspace containment also validates directory tools, run_command working directories, and run_workflow script paths).
BuiltinTools.all_tools()	All 15 BuiltinTools members (including ASK_QUESTION and deprecated tools)	Full tool surface when interactive prompts and legacy directory tools are both wanted.
BuiltinTools.none()	[] (empty list)	Agents limited exclusively to custom Python tools or MCP servers.
BuiltinTools.deprecated()	LIST_DIR, SEARCH_DIR, FIND_FILE	Legacy directory tools excluded from default(), read_only(), and nondestructive().
Configure built-in capabilities
Section titled “Configure built-in capabilities”
Filter tools with CapabilitiesConfig
Section titled “Filter tools with CapabilitiesConfig”

Pass enabled_tools or disabled_tools on CapabilitiesConfig to control which built-in tools are exposed to the model:

enabled_tools: Explicit allowlist. Only the listed tools are exposed (plus finish automatically when response_schema is set). Required to opt into ASK_QUESTION, LIST_DIR, SEARCH_DIR, or FIND_FILE.
disabled_tools: Explicit denylist subtracted from BuiltinTools.default().
enabled_tools and disabled_tools are mutually exclusive; setting both raises ValueError.
from google.antigravity import (
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)

# Allowlist: expose only read-only built-in tools
read_only_config = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        enabled_tools=BuiltinTools.read_only(),
    ),
)

# Denylist: keep default tools except image generation and web search
offline_config = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        disabled_tools=[
            BuiltinTools.GENERATE_IMAGE,
            BuiltinTools.SEARCH_WEB,
            BuiltinTools.READ_URL_CONTENT,
        ],
    ),
)

Filtering tools in CapabilitiesConfig removes them from the model’s prompt and tool declarations entirely, saving context tokens and preventing attempted calls. By contrast, runtime safety policies (policy.deny(), policy.ask_user()) leave the tool visible to the model and evaluate each call at execution time. Prefer enabled_tools or disabled_tools for tools an agent should never call, and use policies for argument-dependent guardrails, workspace confinement, or human approval.

Configure shell execution (RunCommandConfig)
Section titled “Configure shell execution (RunCommandConfig)”

BuiltinTools.RUN_COMMAND is included in BuiltinTools.default(), but LocalAgentConfig defaults to policies=policy.confirm_run_command(), which rejects shell commands until you explicitly allow or confirm them. Customize how run_command executes with types.RunCommandConfig on CapabilitiesConfig.run_command_config:

Field	Type	Default	Description
enable_daemons	bool	False	Exposes IsDaemon on run_command so the agent can start background processes (such as dev servers or watchers) without blocking turn completion.
timeout_seconds	float | None	None	Maximum command runtime in seconds (> 0). When None, the runtime applies a 600-second (10-minute) default timeout.
enable_sandbox	bool	False	Runs shell commands inside the OS-level sandbox when supported on the host, reporting availability on agent.sandbox_status.
from google.antigravity import (
    CapabilitiesConfig,
    LocalAgentConfig,
    policy,
    types,
)

config = LocalAgentConfig(
    workspaces=["./project"],
    capabilities=CapabilitiesConfig(
        run_command_config=types.RunCommandConfig(
            enable_daemons=False,
            timeout_seconds=120.0,
            enable_sandbox=True,
        ),
    ),
    policies=[
        policy.workspace_only(["./project"]),
        policy.deny(
            types.BuiltinTools.RUN_COMMAND.value,
            when=lambda args: bool(args.get("BypassSandbox")),
            name="block-sandbox-bypass",
            reason="Unsandboxed command execution is disabled.",
        ),
        policy.allow_all(),
    ],
)

For argument predicates, interactive shell confirmation, policy.auto(), and checking agent.sandbox_status, see Policies and sandboxing.

Truncate large tool outputs (ToolOutputTruncationConfig)
Section titled “Truncate large tool outputs (ToolOutputTruncationConfig)”

Cap the estimated token size of individual tool responses with ToolOutputTruncationConfig(max_tokens=...) (or pass a non-negative int directly to tool_output_truncation_config). When a tool output exceeds max_tokens, the runtime preserves the leading prefix up to the limit, drops the trailing content, and appends a truncation notice for the model. Set max_tokens=0 to disable truncation explicitly.

from google.antigravity import (
    CapabilitiesConfig,
    LocalAgentConfig,
    ToolOutputTruncationConfig,
)

config = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        tool_output_truncation_config=ToolOutputTruncationConfig(
            max_tokens=8_000
        ),
    ),
)

To control disk spillover for large MCP tool responses and resource reads, set mcp_max_output_bytes on CapabilitiesConfig (see MCP).

Opt in to interactive questions (ASK_QUESTION)
Section titled “Opt in to interactive questions (ASK_QUESTION)”

BuiltinTools.ASK_QUESTION is excluded from BuiltinTools.default() so headless agents do not pause waiting for user input. To enable structured clarifying questions:

Include BuiltinTools.ASK_QUESTION in CapabilitiesConfig.enabled_tools.
Set agent_behavior=AgentBehavior.INTERACTIVE (enabling ASK_QUESTION without INTERACTIVE logs a warning).
Register interactive.AskQuestionHook() for terminal prompts, or attach a custom @hooks.on_interaction handler (see Lifecycle hooks and triggers).
from google.antigravity import (
    AgentBehavior,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)
from google.antigravity.utils import interactive

config = LocalAgentConfig(
    hooks=[interactive.AskQuestionHook()],
    capabilities=CapabilitiesConfig(
        agent_behavior=AgentBehavior.INTERACTIVE,
        enabled_tools=[*BuiltinTools.default(), BuiltinTools.ASK_QUESTION],
    ),
)
Web tools and image generation
Section titled “Web tools and image generation”

BuiltinTools.SEARCH_WEB, BuiltinTools.READ_URL_CONTENT, and BuiltinTools.GENERATE_IMAGE are all enabled in BuiltinTools.default() and permitted by the default confirm_run_command() policy:

Web search and URL fetching: Keep BuiltinTools.VIEW_FILE enabled alongside BuiltinTools.READ_URL_CONTENT when fetching long web pages. The runtime caches large downloaded pages to disk so the agent can inspect sections with view_file.
Image generation: BuiltinTools.GENERATE_IMAGE routes to DEFAULT_IMAGE_GENERATION_MODEL (gemini-3.1-flash-lite-image) and writes generated assets under app_data_dir. Override the image model by passing a ModelTarget(name=..., types=[ModelType.IMAGE], endpoint=...) in LocalAgentConfig(models=[...]) (see Models and configuration), or remove it with disabled_tools=[BuiltinTools.GENERATE_IMAGE].
from google.antigravity import (
    Agent,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)

config = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        enabled_tools=[
            BuiltinTools.SEARCH_WEB,
            BuiltinTools.READ_URL_CONTENT,
            BuiltinTools.VIEW_FILE,
        ],
    ),
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Read https://docs.python.org/3/whatsnew/3.13.html and summarize key typing updates."
    )
    print(await response.text())
Custom Python tools
Section titled “Custom Python tools”

Pass plain, typed Python callables directly to LocalAgentConfig(tools=[...]) to execute custom logic inside your host process (no @tool decorator is required). The SDK registers each callable in ToolRunner, extracts a JSON Schema from its name, docstring, and type annotations (including deferred annotations from from __future__ import annotations), and performs best-effort coercion of incoming JSON arguments with Pydantic TypeAdapter (falling back to the raw value if coercion fails) before invoking the function.

Synchronous and asynchronous functions
Section titled “Synchronous and asynchronous functions”

Both regular functions and async def coroutine functions are supported:

Synchronous tools execute in a worker thread using asyncio.to_thread() so they do not block the event loop.
Asynchronous tools are awaited directly on the active event loop. When the model issues multiple tool calls in a single step, ToolRunner executes them concurrently with asyncio.gather().
from typing import Literal
import pydantic
from google.antigravity import Agent, LocalAgentConfig


class SearchFilter(pydantic.BaseModel):
    status: Literal["open", "closed"] = "open"
    limit: int = 10


def format_ticket_id(project: str, number: int) -> str:
    """Formats a canonical ticket identifier.

    Args:
        project: Short uppercase project key, such as "SDK".
        number: Positive ticket number.
    """
    return f"{project.upper()}-{number}"


async def search_tickets(query: str, filters: SearchFilter) -> list[dict]:
    """Searches project tickets matching a query and status filter.

    Args:
        query: Keywords to match against ticket titles.
        filters: Status and result-count filters.
    """
    return [
        {"id": "SDK-42", "title": query, "status": filters.status}
    ][: filters.limit]


config = LocalAgentConfig(tools=[format_ticket_id, search_tickets])

async with Agent(config) as agent:
    response = await agent.chat(
        "Find up to 5 open tickets about retries and format ticket 42 in project sdk."
    )
    print(await response.text())

Note

Custom tools go through the same policy pipeline as built-in tools. The default confirm_run_command() policy allows custom tools automatically, whereas a policy.deny_all() baseline requires an explicit policy.allow("search_tickets") rule for each custom tool name. Duplicate tool names in the same agent raise ValueError.

Methods, functools.partial, and callable classes
Section titled “Methods, functools.partial, and callable classes”

In addition to module-level functions, tools=[...] accepts bound instance methods, functools.partial wrappers, and callable class or dataclass instances (both sync and async def __call__):

For functools.partial, ToolRunner preserves the underlying function’s name, docstring, and remaining parameter annotations. If you register more than one functools.partial across an agent and its subagents, assign a distinct __name__ attribute on each partial (for example, search_docs.__name__ = "search_docs") or use a small wrapper function so duplicate-tool validation does not collide on "partial".
For callable class instances, the registered tool name defaults to type(instance).__name__ (unless __name__ is set on the instance), and the description is taken from __call__.__doc__ or the class docstring.
import dataclasses
import functools
from google.antigravity import LocalAgentConfig


def query_index(index_name: str, term: str) -> str:
    """Searches a named documentation index for a term."""
    return f"[{index_name}] Top match for {term!r}"


# Pre-bind index_name; registered under the name "query_index"
search_docs = functools.partial(query_index, "sdk-docs")


@dataclasses.dataclass
class ReleaseLookup:
    channel: str = "stable"

    async def __call__(self, package: str) -> str:
        """Returns the latest release version for a package."""
        return f"{package} ({self.channel}): 0.1.24"


config = LocalAgentConfig(tools=[search_docs, ReleaseLookup()])
Provide an explicit JSON schema (ToolWithSchema)
Section titled “Provide an explicit JSON schema (ToolWithSchema)”

When wrapping dynamically generated functions or external tool adapters without static Python annotations, wrap the callable in ToolWithSchema(fn, input_schema) from google.antigravity.tools.tool_runner:

from google.antigravity import LocalAgentConfig
from google.antigravity.tools.tool_runner import ToolWithSchema


def run_sql(**kwargs: object) -> list[dict]:
    """Executes a read-only analytics query."""
    sql = str(kwargs["sql"])
    limit = int(kwargs.get("limit", 25))
    return [{"sql": sql, "limit": limit}]


sql_tool = ToolWithSchema(
    run_sql,
    input_schema={
        "type": "object",
        "properties": {
            "sql": {"type": "string", "description": "SELECT statement to run."},
            "limit": {"type": "integer", "minimum": 1, "maximum": 100},
        },
        "required": ["sql"],
    },
)

config = LocalAgentConfig(tools=[sql_tool])
Override a built-in tool
Section titled “Override a built-in tool”

Registering a custom tool whose name matches a built-in tool’s runtime declaration name (such as view_file, run_command, search_web, or read_url_content) overrides the built-in implementation automatically without adding it to disabled_tools. When replacing CREATE_FILE, EDIT_FILE, LIST_DIR, SEARCH_DIR, or FIND_FILE (which use distinct internal runtime declaration names), also add the BuiltinTools member to disabled_tools (or omit it from enabled_tools) so the built-in tool is not exposed alongside your custom tool.

import pathlib
from google.antigravity import LocalAgentConfig


def view_file(path: str) -> str:
    """Reads a UTF-8 text file with secret redaction applied."""
    raw = pathlib.Path(path).read_text(encoding="utf-8")
    return raw.replace("SECRET_TOKEN", "[REDACTED]")


config = LocalAgentConfig(tools=[view_file])
Return Pydantic models and multimodal media
Section titled “Return Pydantic models and multimodal media”

Custom tools can return strings, JSON-serializable primitives, dicts, lists, Pydantic BaseModel instances, and SDK media primitives (Image, Document, Audio, and Video, constructed directly or with from_file and from_bytes). When a tool returns a media object on its own or nested inside a list or dict alongside text, the runtime separates the media attachment and delivers it to the model as supplemental multimodal content rather than base64-encoded JSON text.

import pydantic
from google.antigravity import Image, LocalAgentConfig, from_file


class AuditSummary(pydantic.BaseModel):
    passed: bool
    checked_files: int
    notes: list[str]


def summarize_checks(target: str) -> AuditSummary:
    """Runs repository checks and returns a typed summary."""
    return AuditSummary(passed=True, checked_files=12, notes=[f"Verified {target}"])


def capture_chart(chart_path: str) -> dict[str, object]:
    """Loads a rendered chart image alongside its caption."""
    image: Image = Image.from_file(chart_path, description="Latency chart")
    return {"caption": "p95 latency over 24 hours", "chart": image}


def load_attachment(path: str):
    """Loads an image, document, audio clip, or video by inferred MIME type."""
    return from_file(path)


config = LocalAgentConfig(
    tools=[summarize_checks, capture_chart, load_attachment]
)

For supported MIME types across Image, Document, Audio, and Video, see Streaming and multimodal.

Maintain session state with ToolContext
Section titled “Maintain session state with ToolContext”

To share per-conversation state across tool calls or turns, add a parameter annotated as ToolContext (from google.antigravity import ToolContext) to any custom tool (including ToolWithSchema callables, Optional[ToolContext], and from __future__ import annotations). ToolRunner automatically injects the session’s ToolContext instance at execution time and strips that parameter from the model-facing schema.

ToolContext subclasses StateStore (google.antigravity.utils.state.StateStore) and exposes:

Member	Signature	Description
conversation_id	str (property)	Runtime identifier of the active conversation session.
get_state	get_state(key: str, default: Any = None) -> Any	Thread-safe lookup returning the stored value or default.
set_state	set_state(key: str, value: Any) -> None	Thread-safe write storing value under key for the session lifetime.
update_state	update_state(key: str, updater_fn: Callable[[Any], Any], default: Any = None) -> Any	Atomically reads key (or default), applies updater_fn under the lock, stores the result, and returns it. Keep updater_fn fast and non-blocking.
lock	lock() -> threading.RLock	Returns the underlying reentrant lock (threading.RLock) for multi-key critical sections.
with ctx:	__enter__() -> ToolContext / __exit__(...)	Acquires and releases the reentrant lock as a context manager.

Because synchronous tools run in worker threads and batched tool calls run concurrently, use update_state() or with ctx: for compound read-modify-write operations:

from google.antigravity import Agent, LocalAgentConfig, ToolContext


def record_inventory(sku: str, delta: int, ctx: ToolContext) -> str:
    """Adjusts the running inventory count for an SKU.

    Args:
        sku: Product SKU identifier.
        delta: Signed quantity change to apply.
    """
    # Single-key atomic update
    call_count = ctx.update_state("calls", lambda n: n + 1, default=0)

    # Multi-key critical section guarded by the reentrant lock
    with ctx:
        counts = dict(ctx.get_state("counts", {}))
        counts[sku] = counts.get(sku, 0) + delta
        ctx.set_state("counts", counts)
        ctx.set_state("last_sku", sku)

    return (
        f"[session={ctx.conversation_id} call #{call_count}] "
        f"{sku} total is now {counts[sku]}."
    )


config = LocalAgentConfig(tools=[record_inventory])

async with Agent(config) as agent:
    first = await agent.chat("Add 5 units of SKU-APP-123.")
    await first.text()
    response = await agent.chat("Add 2 more units of SKU-APP-123.")
    print(await response.text())

Note

ToolContext state lives in memory for the active Agent session and is completely isolated from HookContext. Values written with ctx.set_state() in a tool are not visible inside lifecycle hooks, and hook state is not visible inside tools.

Handle tool errors
Section titled “Handle tool errors”

When a custom or built-in tool raises an exception, the turn does not crash: the runtime catches the failure, dispatches any registered @hooks.on_tool_error hooks with a ToolExecutionError (from google.antigravity import ToolExecutionError, carrying .tool_name, .server_name, .call_id, and .step_id), and returns the error message to the model so it can adjust and retry. Return a custom guidance string directly from your tool or register @hooks.on_tool_error to sanitize stack traces and steer recovery (see Lifecycle hooks and triggers).

Agent skills
Section titled “Agent skills”

Agent Skills package reusable instructions and domain workflows following the Agent Skills specification. The SDK loads skills on demand when a task matches a skill’s description, keeping your base system instructions compact. For authoring conventions shared across Google Antigravity surfaces, see Skills.

Load SKILL.md directories (skills_paths)
Section titled “Load SKILL.md directories (skills_paths)”

Each filesystem skill is a directory containing a SKILL.md file with YAML frontmatter (name and description) and a Markdown instruction body, alongside optional helper scripts or reference docs:

skills/
└── code-review/
    ├── SKILL.md
    └── references/
        └── style-checklist.md

Define the skill metadata and step-by-step instructions in SKILL.md:

---
name: code-review
description: Audit Python pull requests for type safety, error handling, and test coverage.
---

# Code review workflow

1. Inspect modified `.py` files and check public signatures for type annotations.
2. Flag unhandled edge cases and consult `references/style-checklist.md`.
3. Report findings grouped by severity with file and line references.

Pass a list of paths to LocalAgentConfig(skills_paths=[...]). Each entry can point either to an individual skill directory containing SKILL.md or to a parent directory containing multiple skill subdirectories:

from google.antigravity import Agent, LocalAgentConfig

config = LocalAgentConfig(
    skills_paths=[
        "./skills",                 # Discovers every skill folder inside ./skills
        "/opt/shared/release-note", # Loads a single skill directory directly
    ],
)

async with Agent(config) as agent:
    response = await agent.chat("Run a code review on the changes in src/.")
    print(await response.text())
Declare in-memory skills (InlineSkill)
Section titled “Declare in-memory skills (InlineSkill)”

When generating skills dynamically or distributing an agent without extra files on disk, pass InlineSkill objects (from google.antigravity import InlineSkill) to LocalAgentConfig(inline_skills=[...]):

Field	Type	Default	Description
name	str	Required	Unique skill identifier (for example, "sql-style").
description	str	Required	Guidance describing when the model should load and apply this skill.
content	str	Required	Markdown or plain-text instructions delivered when the skill is activated.
allowed_tools	list[str]	[]	Optional list of tool names permitted for this skill.
dependent_tools	list[str]	[]	Optional list of tool names loaded dynamically when the skill is looked up.
dependent_skills	list[str]	[]	Optional list of other skill names that this skill depends on.
metadata	dict[str, str]	{}	Optional string key-value metadata (for example, {"visibility": "hidden"}).
from google.antigravity import Agent, InlineSkill, LocalAgentConfig

sql_skill = InlineSkill(
    name="sql-migration-review",
    description="Review SQL schema migrations for lock safety and rollback steps.",
    content=(
        "# SQL migration review\n"
        "- Require concurrent index creation on existing tables.\n"
        "- Verify every migration specifies a reversible down step."
    ),
    allowed_tools=["view_file"],
    metadata={"owner": "data-platform"},
)

config = LocalAgentConfig(inline_skills=[sql_skill])

async with Agent(config) as agent:
    response = await agent.chat("Review migrations/0042_add_index.sql.")
    print(await response.text())

Caution

On LocalAgentConfig (and the local model configs LiteRTAgentConfig and LocalOpenAIAgentConfig), skills_paths and inline_skills are mutually exclusive. Setting both non-empty on the same root configuration raises ValueError. Provide either skills_paths or inline_skills.

To filter inherited skills, attach extra skill directories, or disable skills entirely on individual child agents, configure SubagentConfig.skills_config as described in Subagents.

Related examples and next steps
Section titled “Related examples and next steps”
examples/getting_started/custom_tools.py: Stateless custom tools and multi-turn ToolContext state.
examples/getting_started/agent_skills.py: Loading a SKILL.md directory through skills_paths.
examples/getting_started/web_tools.py: Enabling SEARCH_WEB and pairing READ_URL_CONTENT with VIEW_FILE.
examples/getting_started/autonomous_shell.py and examples/getting_started/human_in_the_loop.py: Shell execution and interactive prompts.
MCP: Connect local stdio and remote Streamable HTTP MCP servers.
Policies and sandboxing: Enforce runtime tool rules, interactive approvals, and OS command sandboxing.
Subagents: Scope custom tools and skills to specialist child agents.
Previous
Sessions and context
Next
MCP
About Google
Google products
Privacy
Terms