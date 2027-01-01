# Subagents
Source URL: https://antigravity.google/docs/sdk/subagents

Subagents - Antigravity SDKsdkAntigravity SDKAntigravity SDKSubagents - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Extend
Subagents
Copy Markdown
Subagents
Section titled “Subagents”

Delegate focused subtasks to child agents that run in their own context windows and return distilled results to the parent agent. You can rely on built-in dynamic self-delegation, register static specialist subagents with types.SubagentConfig, isolate custom tools and skills per subagent, and build multi-level hierarchies with bounded recursion depth.

Dynamic self-delegation
Section titled “Dynamic self-delegation”

Subagent delegation is enabled by default on LocalAgentConfig: CapabilitiesConfig.enable_subagents defaults to True, and BuiltinTools.INVOKE_SUBAGENT (wire name invoke_subagent) is included in BuiltinTools.default(). Without registering any custom SubagentConfig, the root agent can spawn a "self" subagent that clones the parent’s instructions and tool access to offload noisy research or multi-file exploration.

from google.antigravity import Agent, LocalAgentConfig

# enable_subagents=True and BuiltinTools.INVOKE_SUBAGENT are active by default
config = LocalAgentConfig(workspaces=["./repo"])

async with Agent(config) as agent:
    response = await agent.chat(
        "Use a subagent to inspect all packages under src/ and summarize their dependencies."
    )
    print(await response.text())

Note

BuiltinTools.START_SUBAGENT (and the "start_subagent" tool name) is retained as a deprecated alias that resolves to BuiltinTools.INVOKE_SUBAGENT ("invoke_subagent"). Use BuiltinTools.INVOKE_SUBAGENT in new configurations, policies, and hooks.

Disable subagent delegation
Section titled “Disable subagent delegation”

Set enable_subagents=False on CapabilitiesConfig to turn off both invoke_subagent and run_workflow (the .lightweight() and .eval() configuration presets also set enable_subagents=False). To disable only invoke_subagent while keeping BuiltinTools.RUN_WORKFLOW active, pass disabled_tools=[BuiltinTools.INVOKE_SUBAGENT]:

from google.antigravity import (
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)

# Turn off all subagent and workflow spawning
no_subagents = LocalAgentConfig(
    capabilities=CapabilitiesConfig(enable_subagents=False),
)

# Disable ad-hoc invoke_subagent calls while keeping run_workflow available
workflows_only = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        disabled_tools=[BuiltinTools.INVOKE_SUBAGENT],
    ),
)
Static specialist subagents
Section titled “Static specialist subagents”

Define purpose-built subagents with types.SubagentConfig and pass them to LocalAgentConfig(subagents=[...]). Each specialist can define its own instructions, built-in capabilities, custom Python tools, model name, and skill visibility.

from google.antigravity import (
    Agent,
    BuiltinTools,
    LocalAgentConfig,
    types,
)

security_reviewer = types.SubagentConfig(
    name="security_reviewer",
    description="Audits Python files for injection, auth, and secret-handling bugs.",
    system_instructions=(
        "Inspect the requested files and report concrete vulnerabilities "
        "with file paths, line numbers, and remediation steps."
    ),
    capabilities=types.SubagentCapabilities(
        enabled_tools=[BuiltinTools.VIEW_FILE],
    ),
)

test_writer = types.SubagentConfig(
    name="test_writer",
    description="Creates and updates pytest unit tests for specified modules.",
    system_instructions="Write focused pytest tests covering edge cases.",
    capabilities=types.SubagentCapabilities(
        enabled_tools=BuiltinTools.file_tools(),
    ),
)

config = LocalAgentConfig(
    workspaces=["./project"],
    subagents=[security_reviewer, test_writer],
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Ask security_reviewer to audit src/auth.py, then have test_writer add regression tests."
    )
    print(await response.text())
types.SubagentConfig parameters
Section titled “types.SubagentConfig parameters”
Parameter	Type	Default	Description
name	str	Required	Unique identifier used by invoke_subagent, allowed_subagents, and workflows.agent(type_name=...) (do not use "self", which is reserved for the built-in dynamic clone subagent).
description	str	Required	Concise description telling the delegating agent when to invoke this subagent.
system_instructions	str | SystemInstructions | None	None	Optional subagent instructions (None inherits the root agent’s system_instructions). Plain str and TemplatedSystemInstructions append to (or override the identity of) default subagent instructions; CustomSystemInstructions replaces the default <identity> section while retaining remaining built-in subagent runtime sections (see Personas and instructions).
capabilities	SubagentCapabilities | None	None	Built-in tool, behavior, delegation, and shell settings. When None, defaults to BuiltinTools.read_only().
tools	list[Callable[..., Any] | str] | None	[]	Custom Python tool callables or registered tool names exposed to this subagent.
model	str | None	None	Optional model name override (for example, "gemini-4-hydrogen"). Always executes against the parent agent’s configured endpoint.
skills_config	SubagentSkillsConfig | SubagentInheritSkillsConfig | SubagentNoneSkillsConfig | SubagentOverrideSkillsConfig | None	None	Controls how the subagent inherits, overrides, or disables skills. When None, inherits all parent skills.
types.SubagentCapabilities parameters
Section titled “types.SubagentCapabilities parameters”

When SubagentConfig.capabilities is left as None, the subagent receives only BuiltinTools.read_only() (view_file, read_url_content, schedule, and finish) so specialists cannot modify files or execute commands by accident. Provide a types.SubagentCapabilities instance to grant broader or narrower built-in tools:

Parameter	Type	Default	Description
agent_behavior	AgentBehavior	AgentBehavior.AUTONOMOUS	Execution mode for the subagent (AUTONOMOUS, INTERACTIVE, or MINIMAL).
allowed_subagents	list[str] | None	None	Allowlist of declared subagent names this subagent may invoke when nested delegation is enabled (an empty list [] behaves like None and permits all declared subagents; omit INVOKE_SUBAGENT to block delegation). Cannot be set when INVOKE_SUBAGENT and RUN_WORKFLOW are disabled or omitted from enabled_tools.
enabled_tools	list[BuiltinTools] | None	None	Explicit allowlist of built-in tools. Mutually exclusive with disabled_tools. Pass [] (or BuiltinTools.none()) to disable all built-in tools.
disabled_tools	list[BuiltinTools] | None	None	Explicit denylist subtracted from BuiltinTools.default(). Mutually exclusive with enabled_tools.
run_command_config	RunCommandConfig | None	None	Optional per-subagent run_command configuration. On local agent configs, overrides per-subagent timeout_seconds (when run_command is enabled), while enable_daemons and enable_sandbox are inherited from the root agent’s CapabilitiesConfig.run_command_config.

Note

Omitting capabilities (capabilities=None) defaults the subagent to BuiltinTools.read_only(), whereas passing an empty types.SubagentCapabilities() (with both enabled_tools=None and disabled_tools=None) enables BuiltinTools.default(). Specify enabled_tools explicitly on subagents to keep each specialist’s tool boundary predictable.

Scoped custom tools and model overrides
Section titled “Scoped custom tools and model overrides”
Scope custom tools to a subagent
Section titled “Scope custom tools to a subagent”

Custom Python tools passed to SubagentConfig(tools=[...]) are automatically registered with the session’s ToolRunner and exposed only to that subagent unless you also include them in the root LocalAgentConfig(tools=[...]). Likewise, custom tools registered only on the root agent are hidden from static subagents unless listed (as the callable or its string name) in SubagentConfig.tools. Root mcp_servers are inherited by dynamic "self" subagents, while static SubagentConfig specialists are isolated from root MCP servers.

Override the model per subagent
Section titled “Override the model per subagent”

Set model="<model-name>" on SubagentConfig to route a specialist to a different model than the parent agent (for example, pairing a primary orchestrator model with a lighter specialist model). Unlike LocalAgentConfig.model, SubagentConfig.model accepts a model name string rather than a ModelTarget and always uses the parent agent’s endpoint and credentials.

from google.antigravity import Agent, BuiltinTools, LocalAgentConfig, types


def query_compliance_rules(rule_id: str) -> str:
    """Looks up internal compliance guidance for a rule ID."""
    return f"{rule_id}: Require parameterized SQL queries."


def publish_release_tag(tag: str) -> str:
    """Creates a release tag (root agent only)."""
    return f"Published {tag}"


compliance_checker = types.SubagentConfig(
    name="compliance_checker",
    description="Checks source files against compliance rules.",
    model="gemini-4-hydrogen",
    # Only compliance_checker sees query_compliance_rules;
    # it cannot see or call publish_release_tag.
    tools=[query_compliance_rules],
    capabilities=types.SubagentCapabilities(
        enabled_tools=[BuiltinTools.VIEW_FILE],
    ),
)

config = LocalAgentConfig(
    tools=[publish_release_tag],
    subagents=[compliance_checker],
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Have compliance_checker verify rule SEC-101 across src/db/."
    )
    print(await response.text())

For full custom tool features, including async def functions, ToolContext, and media return values, see Tools and skills.

Isolate subagent skills (skills_config)
Section titled “Isolate subagent skills (skills_config)”

By default (skills_config=None), every subagent inherits all skills configured on the parent agent. Set skills_config on types.SubagentConfig to one of the three mode configs below (either directly or wrapped in types.SubagentSkillsConfig(inherit_config=..., override_config=..., none_config=...), which accepts at most one field):

types.SubagentInheritSkillsConfig(skill_names=[], extra_skills_paths=[]): Inherits parent skills, optionally restricted to an allowlist of skill_names (empty list inherits all parent skills) and extended with extra SKILL.md directories in extra_skills_paths.
types.SubagentOverrideSkillsConfig(skills_paths=[], inline_skills=[]): Replaces parent skills completely with subagent-specific skills_paths (list[str]) or inline_skills (list[InlineSkill]). At least one of skills_paths or inline_skills must be non-empty, or validation raises ValueError. On local agent configs (LocalAgentConfig, LiteRTAgentConfig, and LocalOpenAIAgentConfig), only filesystem skills_paths are supported; passing inline_skills raises ValueError at session start. Note the plural parameter name skills_paths.
types.SubagentNoneSkillsConfig(): Disables all skills and skill lookup for the subagent, keeping its prompt minimal.
from google.antigravity import LocalAgentConfig, types

# 1. Inherit only a named subset of parent skills, plus an extra directory
security_auditor = types.SubagentConfig(
    name="security_auditor",
    description="Audits code using security review skills.",
    skills_config=types.SubagentInheritSkillsConfig(
        skill_names=["owasp-check"],
        extra_skills_paths=["./skills/security-extras"],
    ),
)

# 2. Replace parent skills with a dedicated subagent skill directory
style_reviewer = types.SubagentConfig(
    name="style_reviewer",
    description="Checks formatting and docstring rules with dedicated skills.",
    skills_config=types.SubagentOverrideSkillsConfig(
        skills_paths=["./skills/python-style"],
    ),
)

# 3. Disable all skills for a focused summarizer
summarizer = types.SubagentConfig(
    name="summarizer",
    description="Condenses audit reports without loading any skills.",
    skills_config=types.SubagentNoneSkillsConfig(),
)

config = LocalAgentConfig(
    skills_paths=["./skills/shared"],
    subagents=[security_auditor, style_reviewer, summarizer],
)

Note

On LocalAgentConfig (and the local model configs LiteRTAgentConfig and LocalOpenAIAgentConfig), SubagentOverrideSkillsConfig requires filesystem skills_paths and raises ValueError if inline_skills is populated. To attach in-memory InlineSkill objects locally and expose them only to selected subagents, configure inline_skills=[InlineSkill(...)] on the root LocalAgentConfig, restrict subagents with SubagentInheritSkillsConfig(skill_names=[...]), and use SubagentNoneSkillsConfig() on subagents that should not see them.

Multi-level hierarchies
Section titled “Multi-level hierarchies”

By default, CapabilitiesConfig.max_subagent_depth is None, which enforces a single delegation level (depth 1: the root agent can spawn subagents, and those subagents cannot spawn further children). To build multi-tier trees, combine:

CapabilitiesConfig(max_subagent_depth=N, allowed_subagents=[...]) on the root agent, where N >= 1 sets the session-wide recursion ceiling and allowed_subagents restricts which subagents the root agent can call directly.
SubagentCapabilities(enabled_tools=[..., BuiltinTools.INVOKE_SUBAGENT], allowed_subagents=[...]) on each intermediate subagent that delegates to the next tier.
Top-level registration in LocalAgentConfig(subagents=[...]) for every subagent at every tier in the hierarchy.
from google.antigravity import (
    Agent,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
    types,
)

# Leaf tier (cannot invoke further subagents)
fact_checker = types.SubagentConfig(
    name="fact_checker",
    description="Reads specific files to verify claims and line references.",
    capabilities=types.SubagentCapabilities(
        enabled_tools=[BuiltinTools.VIEW_FILE],
    ),
)

# Middle tier (can delegate only to fact_checker)
lead_researcher = types.SubagentConfig(
    name="lead_researcher",
    description="Investigates modules and delegates verification to fact_checker.",
    capabilities=types.SubagentCapabilities(
        enabled_tools=[
            BuiltinTools.VIEW_FILE,
            BuiltinTools.INVOKE_SUBAGENT,
        ],
        allowed_subagents=["fact_checker"],
    ),
)

# Root tier (can delegate only to lead_researcher; depth ceiling >= 2)
config = LocalAgentConfig(
    workspaces=["./project"],
    # Register every subagent in the tree, including leaf subagents
    subagents=[lead_researcher, fact_checker],
    capabilities=CapabilitiesConfig(
        max_subagent_depth=3,
        allowed_subagents=["lead_researcher"],
    ),
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Use lead_researcher to map the connection layer and verify timeout defaults."
    )
    print(await response.text())

Caution

Every name listed in CapabilitiesConfig.allowed_subagents or any SubagentCapabilities.allowed_subagents must match a SubagentConfig.name declared in the root LocalAgentConfig(subagents=[...]) list, or config validation raises ValueError (the built-in "self" subagent remains callable whenever INVOKE_SUBAGENT is enabled, and passing an empty list [] behaves like None rather than disabling delegation; remove BuiltinTools.INVOKE_SUBAGENT or set enable_subagents=False to disable delegation). Configuring max_subagent_depth or allowed_subagents when subagents are disabled also raises ValueError.

Policy inheritance, hooks, and trajectory inspection
Section titled “Policy inheritance, hooks, and trajectory inspection”
Inherited policies and lifecycle hooks
Section titled “Inherited policies and lifecycle hooks”

Subagents do not define a separate policies or hooks list. Safety policies and tool lifecycle hooks (@hooks.pre_tool_call_decide, @hooks.post_tool_call, and @hooks.on_tool_error) registered on the root LocalAgentConfig enforce both the invoke_subagent call itself and every built-in, custom, or (for "self" subagents) inherited MCP tool call inside child subagent trajectories. Session-level BudgetConfig caps and OpenTelemetry spans (otel.get_otel_hooks()) also cover child trajectories; see Policies and sandboxing, Lifecycle hooks and triggers, and Observability, evals, and errors.

Inspect subagent steps and token usage
Section titled “Inspect subagent steps and token usage”

Every types.Step in agent.conversation.history carries hierarchy metadata:

step.depth: 0 for the root agent conversation (>= 1 for child subagents on backends that report depth; on local agent configs, step.depth remains 0 for all steps, so check bool(step.parent_trajectory_id) to identify subagent steps).
step.trajectory_id: Identifier of the trajectory that owns the step.
step.parent_trajectory_id: Identifier of the parent trajectory that spawned the subagent, or "" for root steps.

For token accounting, agent.conversation.trajectory_usages returns a dict[str, UsageMetadata] keyed by trajectory_id (covering the root trajectory and each subagent trajectory), while response.usage_metadata and agent.conversation.total_usage track aggregated turn and session totals:

from google.antigravity import Agent, LocalAgentConfig

async with Agent(LocalAgentConfig()) as agent:
    response = await agent.chat(
        "Delegate a summary of README.md to a subagent and report the key points."
    )
    await response.text()

    # Inspect steps emitted inside child subagent trajectories
    for step in agent.conversation.history:
        if step.parent_trajectory_id and step.tool_calls:
            names = [tc.name for tc in step.tool_calls]
            print(
                f"traj={step.trajectory_id} "
                f"parent={step.parent_trajectory_id} tools={names}"
            )

    # Compare token usage per trajectory
    for traj_id, usage in agent.conversation.trajectory_usages.items():
        print(f"{traj_id}: {usage.total_token_count} total tokens")
Choose a multi-agent pattern
Section titled “Choose a multi-agent pattern”
Pattern	How control flows	Best fit
Declarative subagents (subagents=[...], invoke_subagent)	The parent model decides at runtime when and which specialist to call.	Open-ended tasks where decomposition depends on what the agent discovers.
Dynamic workflows (beta.workflows, Workflows)	Python code controls phases, parallel() fan-out, pipeline() stages, call_tool(), and multi-turn WorkflowAgent loops (including type_name="<subagent>").	Repeatable audits, fan-out/fan-in pipelines, and deterministic multi-step orchestration with schema-typed intermediate outputs.
Peer Agent instances (asyncio.gather or reactive loops)	Your host application creates multiple top-level Agent instances and routes messages between them.	Multi-persona debates, separate endpoints or safety policies per agent, and long-running peer coordination (see round_based_chat.py and async_chat.py).
Related examples and next steps
Section titled “Related examples and next steps”
examples/getting_started/subagents.py: Dynamic self-delegation, static SubagentConfig with isolated custom tools, and a 3-tier max_subagent_depth hierarchy.
examples/deep_dives/round_based_chat.py and examples/deep_dives/async_chat.py: Synchronized and fully asynchronous peer-to-peer multi-agent loops.
Workflows: Orchestrate registered SubagentConfig specialists from typed Python workflow code with beta.workflows.
Tools and skills: Build custom tools and author SKILL.md or InlineSkill definitions.
Observability, evals, and errors: Trace nested subagent executions with OpenTelemetry and inspect trajectory usage.
Previous
MCP
Next
Workflows
About Google
Google products
Privacy
Terms