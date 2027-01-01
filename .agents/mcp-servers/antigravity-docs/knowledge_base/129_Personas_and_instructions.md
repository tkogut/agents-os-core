# Personas and instructions
Source URL: https://antigravity.google/docs/sdk/personas

Personas and instructions - Antigravity SDKsdkAntigravity SDKAntigravity SDKPersonas and instructions - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Work with agents
Personas and instructions
Copy Markdown
Personas and instructions
Section titled “Personas and instructions”

Configure how an Antigravity SDK agent behaves by customizing its system_instructions, choosing an AgentBehavior mode, invoking built-in slash commands such as /plan, and handling interactive clarification questions. The same system_instructions options work on LocalAgentConfig, LiteRTAgentConfig, LocalOpenAIAgentConfig, and static types.SubagentConfig definitions.

Choose a system instructions format
Section titled “Choose a system instructions format”

Pass system_instructions as a plain str, a TemplatedSystemInstructions instance, or a CustomSystemInstructions instance (the union type SystemInstructions = CustomSystemInstructions | TemplatedSystemInstructions). All instruction classes are exported from google.antigravity and google.antigravity.types.

Format	Default scaffolding	Identity override	Named sections	When to use
str	Preserved	Keeps default	Auto-wrapped in one user_system_instructions section	Quick single-block rules or domain context.
TemplatedSystemInstructions	Preserved	Optional identity	Zero or more SystemInstructionSection items	Recommended for production agents that need a custom persona and structured guidelines.
CustomSystemInstructions	Replaced completely	Manual in text	Manual in text (optional outer title tag)	Advanced cases that require full control over every token in the system prompt.
Plain string shorthand
Section titled “Plain string shorthand”

When you pass a plain str, the SDK automatically normalizes it into TemplatedSystemInstructions(sections=[SystemInstructionSection(content=...)]) with the default section title "user_system_instructions". The agent keeps its default runtime instructions, workspace context, skill discovery guidelines, and tool usage conventions.

from google.antigravity import Agent, LocalAgentConfig

config = LocalAgentConfig(
    system_instructions=(
        "Focus on Python 3.10+ type safety. Prefer concise explanations and "
        "cite exact file paths and line numbers for every finding."
    ),
)

async with Agent(config) as agent:
    response = await agent.chat("Review src/parser.py for typing issues.")
    print(await response.text())
Templated system instructions
Section titled “Templated system instructions”

Use TemplatedSystemInstructions when you want to override the agent’s persona with identity and append one or more named SystemInstructionSection blocks while keeping the default harness scaffolding intact.

TemplatedSystemInstructions(identity: str | None = None, sections: list[SystemInstructionSection] = [])
SystemInstructionSection(content: str, title: str = "user_system_instructions")

Distinct section titles help organize domain rules, output conventions, and guidance for specific custom or built-in tools:

from google.antigravity import (
    Agent,
    LocalAgentConfig,
    SystemInstructionSection,
    TemplatedSystemInstructions,
)


def check_style_guide(language: str) -> str:
    """Returns style guide rules for the specified programming language."""
    if language.lower() == "python":
        return "Use snake_case for functions and variables, CamelCase for classes."
    return "No language-specific rules configured."


instructions = TemplatedSystemInstructions(
    identity=(
        "You are a senior code quality reviewer. Review changes for "
        "readability, maintainability, and adherence to project style rules."
    ),
    sections=[
        SystemInstructionSection(
            title="review_criteria",
            content=(
                "- Prioritize correctness and clarity over micro-optimizations.\n"
                "- Require descriptive function and variable names."
            ),
        ),
        SystemInstructionSection(
            title="tool_guidance",
            content=(
                "Always call `check_style_guide` before commenting on naming "
                "or formatting conventions."
            ),
        ),
    ],
)

config = LocalAgentConfig(
    system_instructions=instructions,
    tools=[check_style_guide],
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Review this Python function: `def COMPUTE_TOTAL(X): return X * 2`"
    )
    print(await response.text())
Custom system instructions
Section titled “Custom system instructions”

Use CustomSystemInstructions(text: str, title: str | None = None) only when you need to replace the entire default system prompt.

text: Raw system prompt body sent directly to the runtime.
title: Optional section tag name (None by default). When set to a non-empty string, the runtime renders text inside <title>...</title> tags (replacing any spaces in title with underscores, such as "My Agent" becoming <My_Agent>) instead of the default generic <System> wrapper.

Caution

CustomSystemInstructions removes all built-in harness scaffolding and dynamic environment context, including active workspace paths, application data storage paths, skill discovery instructions, subagent coordination rules, and default safety and tool protocols. If your agent relies on any of that context, assemble and inject it into text yourself.

import os
import sys
from google.antigravity import Agent, CustomSystemInstructions, LocalAgentConfig

workspace = os.getcwd()
prompt_text = f"""
<identity>
You are a security-focused code auditor. Report concrete vulnerabilities with
file paths, severity ratings, and minimal remediation diffs.
</identity>

<environment>
Operating system: {sys.platform}
Workspace root: {workspace}
</environment>

<rules>
- Never modify files or execute destructive commands.
- Quote the relevant lines before recommending a fix.
</rules>
""".strip()

config = LocalAgentConfig(
    system_instructions=CustomSystemInstructions(
        text=prompt_text,
        title="auditor_system_prompt",
    ),
)

async with Agent(config) as agent:
    response = await agent.chat("Audit this snippet: `eval(user_input)`")
    print(await response.text())
Subagent instructions
Section titled “Subagent instructions”

Static subagents configured with types.SubagentConfig accept the same system_instructions: str | SystemInstructions | None field:

None inherits the root agent’s system_instructions.
Plain str and TemplatedSystemInstructions append to (or override the identity of) the subagent’s default instructions.
CustomSystemInstructions replaces the subagent’s default <identity> section while keeping the remaining built-in subagent runtime sections (unlike root-level CustomSystemInstructions, which replaces the entire system prompt).
from google.antigravity import (
    LocalAgentConfig,
    SystemInstructionSection,
    TemplatedSystemInstructions,
    types,
)

reviewer = types.SubagentConfig(
    name="security_reviewer",
    description="Audits diffs for injection, auth, and secret-handling issues.",
    system_instructions=TemplatedSystemInstructions(
        identity="You are an application security specialist.",
        sections=[
            SystemInstructionSection(
                title="scope",
                content="Report high-confidence security findings only.",
            ),
        ],
    ),
)

config = LocalAgentConfig(subagents=[reviewer])

See Subagents for subagent tool scoping, model overrides, and skill inheritance.

Control interaction style with AgentBehavior
Section titled “Control interaction style with AgentBehavior”

Set AgentBehavior on CapabilitiesConfig(agent_behavior=...) (or on types.SubagentCapabilities(agent_behavior=...) for a static subagent) to tune how the runtime frames planning, autonomy, and prompt size.

Enum member	Value	Default	Behavior
AgentBehavior.AUTONOMOUS	"autonomous"	Yes	Non-interactive execution. Directs the agent to resolve tasks end to end without waiting for human input.
AgentBehavior.INTERACTIVE	"interactive"	No	Collaborative execution. Directs the agent to surface plans, check assumptions, and work with a user across turns; enables planning mode and built-in slash commands.
AgentBehavior.MINIMAL	"minimal"	No	Compact prompt profile for small-context and on-device models. Filters default instructions down to core identity, guidelines, and communication style.
from google.antigravity import (
    AgentBehavior,
    CapabilitiesConfig,
    LocalAgentConfig,
)

config = LocalAgentConfig(
    capabilities=CapabilitiesConfig(
        agent_behavior=AgentBehavior.INTERACTIVE,
    ),
)

Tip

Calling .lightweight() on a configuration instance (for example, LocalAgentConfig().lightweight()) returns a copy that automatically sets AgentBehavior.MINIMAL alongside BuiltinTools.minimal(), disabled subagents, and a compact compaction threshold. LiteRTAgentConfig applies these lightweight defaults automatically. See Models and configuration and Local models.

Run built-in slash commands programmatically
Section titled “Run built-in slash commands programmatically”

You can prepend a structured types.SlashCommand part to a prompt sequence to trigger built-in harness commands without relying on raw string parsing. Both SlashCommand and BuiltinSlashCommandName are exported from google.antigravity.types:

types.BuiltinSlashCommandName.PLAN ("plan"): Instructs the agent to inspect the task, produce a structured Markdown implementation plan artifact under app_data_dir, and pause for review before implementation.
types.SlashCommand(name: BuiltinSlashCommandName): Immutable Content primitive included in a prompt list alongside text or media attachments.

Pair SlashCommand(name=BuiltinSlashCommandName.PLAN) with AgentBehavior.INTERACTIVE and a policy that permits file operations so the agent can write the plan artifact into app_data_dir (which must be an absolute path; see Sessions and context):

import pathlib
import tempfile
from google.antigravity import (
    Agent,
    AgentBehavior,
    CapabilitiesConfig,
    LocalAgentConfig,
    policy,
    types,
)

with tempfile.TemporaryDirectory() as tmpdir:
    config = LocalAgentConfig(
        workspaces=[tmpdir],
        app_data_dir=tmpdir,
        policies=[policy.allow_all()],
        capabilities=CapabilitiesConfig(
            agent_behavior=AgentBehavior.INTERACTIVE,
        ),
    )

    async with Agent(config) as agent:
        prompt = [
            types.SlashCommand(name=types.BuiltinSlashCommandName.PLAN),
            "Build a CLI utility that validates CSV files against a schema.",
        ]
        response = await agent.chat(prompt)
        print(await response.text())

        # Inspect generated Markdown plan artifacts in app_data_dir
        for plan_path in pathlib.Path(tmpdir).rglob("*.md"):
            print(f"Generated plan artifact: {plan_path}")
Set up human-in-the-loop questions
Section titled “Set up human-in-the-loop questions”

When a prompt is ambiguous, an interactive agent can pause mid-turn and ask the user structured multiple-choice or freeform questions with the ask_question tool. Enabling this flow requires three pieces:

Opt in to BuiltinTools.ASK_QUESTION: BuiltinTools.ASK_QUESTION is not included in BuiltinTools.default(). Add it explicitly with enabled_tools=[*BuiltinTools.default(), BuiltinTools.ASK_QUESTION] so the runtime exposes ask_question to the model.
Use AgentBehavior.INTERACTIVE: Configure CapabilitiesConfig(agent_behavior=AgentBehavior.INTERACTIVE) so the agent collaborates rather than guessing silently.
Register an interaction hook: Attach interactive.AskQuestionHook() for terminal prompts, implement a custom @hooks.on_interaction handler for web or app UIs, or launch the session with interactive.run_interactive_loop().

Note

Setting agent_behavior=AgentBehavior.INTERACTIVE (or calling run_interactive_loop()) alone does not enable ask_question. Always include BuiltinTools.ASK_QUESTION in CapabilitiesConfig.enabled_tools when you want the model to call ask_question.

Prompt in the terminal with AskQuestionHook
Section titled “Prompt in the terminal with AskQuestionHook”

AskQuestionHook (from google.antigravity.utils.interactive) renders incoming questions in the terminal and returns the user’s selections to the active turn:

import sys
from google.antigravity import (
    Agent,
    AgentBehavior,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)
from google.antigravity.utils import interactive

config = LocalAgentConfig(
    system_instructions=(
        "When a request is underspecified, call `ask_question` to clarify "
        "requirements before making changes."
    ),
    hooks=[interactive.AskQuestionHook()],
    capabilities=CapabilitiesConfig(
        agent_behavior=AgentBehavior.INTERACTIVE,
        enabled_tools=[*BuiltinTools.default(), BuiltinTools.ASK_QUESTION],
    ),
)

async with Agent(config) as agent:
    response = await agent.chat("Set up testing for this project.")
    async for token in response:
        sys.stdout.write(token)
        sys.stdout.flush()
    print()
Run an interactive development REPL
Section titled “Run an interactive development REPL”

For local prototyping, run_interactive_loop(config, agent_class=Agent) starts a multi-turn terminal REPL that automatically attaches AskQuestionHook, sets AgentBehavior.INTERACTIVE, and upgrades the default confirm_run_command() deny rule to an interactive confirmation prompt. Include BuiltinTools.ASK_QUESTION in enabled_tools so the agent can ask structured questions during the session:

from google.antigravity import (
    AgentBehavior,
    BuiltinTools,
    CapabilitiesConfig,
    LocalAgentConfig,
)
from google.antigravity.utils.interactive import run_interactive_loop

config = LocalAgentConfig(
    system_instructions="Collaborate with the user and clarify ambiguous goals.",
    capabilities=CapabilitiesConfig(
        agent_behavior=AgentBehavior.INTERACTIVE,
        enabled_tools=[*BuiltinTools.default(), BuiltinTools.ASK_QUESTION],
    ),
)

await run_interactive_loop(config)
Handle questions programmatically
Section titled “Handle questions programmatically”

In non-terminal applications, register an @hooks.on_interaction hook that accepts types.AskQuestionInteractionSpec and returns types.QuestionHookResult:

from google.antigravity import hooks, types


@hooks.on_interaction
async def answer_questions(
    spec: types.AskQuestionInteractionSpec,
) -> types.QuestionHookResult:
    responses: list[types.QuestionResponse] = []
    for entry in spec.questions:
        # Route entry.question and entry.options to your UI or workflow
        if entry.options:
            responses.append(
                types.QuestionResponse(
                    selected_option_ids=[entry.options[0].id],
                )
            )
        else:
            responses.append(
                types.QuestionResponse(freeform_response="Use pytest.")
            )
    return types.QuestionHookResult(responses=responses)

For full tool group configuration, see Tools and skills. For the complete on_interaction hook interface and lifecycle stages, see Lifecycle hooks and triggers.

Sample code
Section titled “Sample code”

Explore runnable scripts in the SDK repository on GitHub:

persona_config.py: Templated system instructions with custom sections alongside a full CustomSystemInstructions override.
slash_commands.py: Programmatic /plan execution with types.SlashCommand and AgentBehavior.INTERACTIVE.
human_in_the_loop.py: Interactive clarification prompts with AskQuestionHook (add BuiltinTools.ASK_QUESTION to enabled_tools as shown earlier).
Next steps
Section titled “Next steps”
Streaming and multimodal: Stream response tokens and thoughts, attach media, and cancel in-flight turns.
Tools and skills: Configure BuiltinTools, custom Python tools, and Agent Skills.
Lifecycle hooks and triggers: Intercept interactions, turns, and tool calls with hooks.
Policies and sandboxing: Pair interactive agents with ask_user approval rules and command sandboxing.
Previous
Local models
Next
Streaming and multimodal
About Google
Google products
Privacy
Terms