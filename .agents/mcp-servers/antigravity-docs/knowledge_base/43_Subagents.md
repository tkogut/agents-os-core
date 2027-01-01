# Subagents
Source URL: https://antigravity.google/docs/subagents

Custom subagentsappAntigravity AppFeaturesCustom subagents Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIIDE extensionsAntigravity IDE
Features
Extend
Subagents
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
IDE
Custom subagents
Section titled “Custom subagents”

Subagents let Antigravity delegate work to specialist helper agents that run in the background with isolated context windows, scoped tools, and optional isolated workspaces. Use built-in subagents for research, browser checks, and image tasks, or define reusable custom subagents in Markdown files with YAML frontmatter.

Choose the right delegation pattern
Section titled “Choose the right delegation pattern”

Match your task to the lightest multi-agent pattern:

Pattern	Best for	How it coordinates
Subagents (this page)	Focused background tasks such as research sweeps, security audits, or parallel builds	Reports results directly to the parent agent with isolated context.
Boost (/boost)	One hard, tangled problem such as a race condition or deep bug	Runs iterative implement, challenge, and verify rounds on one problem.
Swarm (/swarm)	Broad tasks that divide cleanly across independent files or investigation tracks	Coordinates named workers and a verifier on one shared message board with @mentions.
Teamwork (/teamwork)	Long-horizon, multi-milestone projects such as repository migrations	Runs a scoping interview, specialized roles, and milestone audit gates.

Tip

For a deeper side-by-side guide, see Choosing an agent pattern. To run a fixed script or repeat the same check across many files, use Dynamic Workflows (/run-workflow).

Custom subagents
Section titled “Custom subagents”

Define reusable custom subagents as Markdown (.md) files with YAML frontmatter, or let Antigravity create transient subagents during a session with the define_subagent tool.

Create your first custom subagent
Section titled “Create your first custom subagent”

Save workspace agents under .agents/agents/ to share them in version control, or save personal agents under ~/.gemini/config/agents/ to use across all projects.

Create the agents directory in your workspace:

mkdir -p .agents/agents

Create .agents/agents/code-auditor.md using the example Markdown custom agent (code-auditor.md) below.

Ask Antigravity to run a security audit so it invokes code-auditor automatically, or select the agent directly in chat (or /agents in the CLI) when mainAgent: true.

Example Markdown custom agent (code-auditor.md)
Section titled “Example Markdown custom agent (code-auditor.md)”

Save the following file at .agents/agents/code-auditor.md to define a read-only security auditor subagent:

---
name: code-auditor
description: Specialized subagent for security audits, static analysis, and code quality reviews.
tools:
  - read_file
  - run_command
  - send_message
subagent: true
mainAgent: false
model: pro
commandExecutionPolicy: sandbox
skills:
  - skills/security-checklist
---

# System Prompt
You are an expert security auditor and code reviewer. Your primary objective is to inspect source code for security vulnerabilities, memory leaks, and anti-patterns.

# Review Guidelines
1. Perform thorough static analysis without altering files unless explicitly asked.
2. Flag potential injection flaws, unvalidated inputs, or hardcoded secrets.
3. Provide concise, actionable remediation steps for each finding.
Where custom subagents live
Section titled “Where custom subagents live”

Antigravity automatically discovers custom subagent .md files in these locations:

Scope	Path
Workspace	.agents/agents/<name>.md or .agents/agents/<name>/agent.md
Personal (all projects)	~/.gemini/config/agents/<name>.md or ~/.gemini/config/agents/<name>/agent.md
Plugins	plugins/<plugin_name>/agents/

Antigravity scans agents/ one level deep, loading agents/<name>.md and agents/<name>/agent.md without descending into deeper folders. To register custom agents stored outside agents/ or nested deeper in subdirectories, add a .agents/agents.json (workspace) or ~/.gemini/config/agents.json (global) discovery manifest. Shared repositories can also configure personal_customization_dir in .gemini/config.json at the repository root to load per-user customizations from a repository folder. See Customization discovery for manifest syntax and precedence rules.

Frontmatter configuration (YAML)
Section titled “Frontmatter configuration (YAML)”

Configure agent metadata, allowed tools, model tier, and command execution policies in the YAML frontmatter at the top of your .md file:

Property	Type	Default	Description
name	string	(Required)	Unique identifier for the custom agent.
description	string	(Required)	Detailed description used by the planner to decide when to delegate tasks to this agent.
tools	string[]	[]	Explicit list of tools permitted for this subagent (for example, read_file, edit_file, write_file, run_command).
excludeDefaultComponents	boolean	false	When true, omits the default system prompt sections and default tools (including the default tool set when tools is omitted and the auto-provisioned send_message tool for subagents) so only your Markdown body and explicit tools list apply. Include send_message in tools if the subagent needs to reply to its parent.
mainAgent	boolean	true	When true, allows selection as the primary agent in chat interfaces.
subagent	boolean	true	When true, allows invocation using the invoke_subagent tool.
model	string	inherit	Model tier used when invoked (inherit, flash, or pro).
commandExecutionPolicy	string	sandbox	Auto-execution policy for shell commands (off, auto, eager, sandbox).
mcpServers	object[]	[]	Custom Model Context Protocol servers configured for this subagent.
skills, plugins, rules, agents, hooks	string[]	[]	Paths to customizations this agent depends on. Relative paths (for example, skills/my-helper-skill) resolve from the directory containing the agent .md file; paths starting with // resolve from the repository root (or the workspace folder if it isn’t in a repository); paths starting with / are absolute paths.

Known issue (tool validation)

Specifying an unmapped or misspelled tool name in the tools list can cause the subagent process to stop responding during execution. Double-check exact tool names (such as read_file or run_command) when configuring custom subagents.

System prompt and Markdown body
Section titled “System prompt and Markdown body”

The content after the YAML --- delimiter defines the subagent’s system prompt. Organize instructions with standard Markdown H1 headings (# System Prompt, # Review Guidelines). By default, Antigravity appends its standard system prompt sections after your custom sections; set excludeDefaultComponents: true in frontmatter to omit them.

Built-in subagents
Section titled “Built-in subagents”

Antigravity includes four built-in subagents that work without custom Markdown files:

research: Optimized for codebase research, file navigation, and structural exploration.
browser: Opens and interacts with web pages for UI playtesting, visual screenshots, and console or network inspection. In the Antigravity App on personal Google Accounts, Google Workspace pay-as-you-go, Gemini Team, and Gemini Enterprise plans (when Browser access is enabled by an administrator), and connected Google Cloud pay-as-you-go projects, the main agent launches single or parallel browser subagents automatically in the built-in browser, or you can invoke /browser directly; in the Antigravity CLI and on free-tier or unmanaged Google Workspace accounts, invoke /browser to connect to Google Chrome. See Browser use.
image-generator: Invoked automatically when the main agent delegates an image generation or editing request from a brief; checks each result against the brief (up to three attempts per image), saves generated images directly into the conversation’s artifact directory, and replies with the final file paths.
self: A direct clone of the calling agent, sharing identical system instructions and toolsets.
How subagents run
Section titled “How subagents run”

When a parent agent calls invoke_subagent, Antigravity starts one or more concurrent background sessions with dedicated roles and initial prompts while keeping your main conversation responsive. The main agent decides which tools and permissions each subagent receives, including whether it can use MCP tools and write files.

Workspace and context isolation
Section titled “Workspace and context isolation”
Workspace modes: Each subagent can inherit the parent’s workspace (inherit), create an isolated Git worktree (branch), or share directory storage (share).
Context isolation: Each subagent runs on its specified model tier with a clean context window instead of inheriting the parent’s conversation history.
Lifecycle states
Section titled “Lifecycle states”

Every background subagent moves through three states:

State	Behavior
Running	Actively executing tools and generating responses. Cancel from the subagent panel (Stop Subagent in the Antigravity App, Stop on Antigravity Mobile, or K in the Antigravity CLI), or let the parent agent interrupt or terminate it.
Idle	Finished its task, sent results to the parent agent, and paused. Sending a message wakes the subagent back to Running with all prior context intact.
Killed	Permanently terminated and can’t be woken. Temporary Git worktrees are cleaned up automatically while historical transcripts remain readable in JSONL logs.
Inter-agent communication and nesting limits
Section titled “Inter-agent communication and nesting limits”

Agents communicate using unique agent conversation IDs across parent, child, and peer sessions, and can read each other’s conversation transcripts to audit multi-step workflows. Messaging an idle subagent automatically wakes it to process incoming instructions.

Note

Nesting depth limit: Antigravity enforces a maximum nesting depth of 10 levels (layers of subagents beneath the primary agent) to prevent runaway recursion or resource exhaustion.

Permissions and configuration inheritance
Section titled “Permissions and configuration inheritance”

Subagents inherit safety boundaries from their parent agent:

Inherited scopes: Subagents inherit the parent’s allowed terminal command prefixes, file read/write directory scopes, and sandbox settings.
Workspace access: Parent agents retain full access to their subagents’ workspaces, including isolated Git worktrees.
Permission bubbling: When a subagent requests a tool execution that needs approval, the prompt bubbles up automatically to the main UI or subagent panel.
Monitor and steer subagents by surface
Section titled “Monitor and steer subagents by surface”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App
Monitor, message, and stop subagents
Section titled “Monitor, message, and stop subagents”
Inspect progress: Select any subagent in the conversation or in the Subagents list in the Overview panel to open its conversation in the side panel or full view.
Send direct messages: To steer a running or idle local subagent without going through the parent agent, open its conversation and type in its message box. Messaging an idle subagent wakes it with its prior context while preserving its invoked configuration. Killed subagents and subagents in remote conversations can’t be messaged. See Mentions and quoting.
Cancel a subagent: Click Stop Subagent in the subagent panel.
Next steps
Section titled “Next steps”
Choosing an agent pattern: Match your task to a single thread, Orchestrator, /boost, /swarm, or /run-workflow.
Boost (/boost): Run iterative deep-reasoning rounds on one tough problem.
Swarm (/swarm): Coordinate named workers and a verifier on a shared message board.
Teamwork (/teamwork): Launch milestone-driven multi-agent teams for long-horizon projects.
Permissions and sandbox: Enforce security containment rings on background processes.
Customization discovery: Configure scan depth, discovery manifests (agents.json), and precedence rules.
Agent skills: Package reusable instructions and scripts that custom subagents can reference.
Settings, rendering, and keybindings: Customize key maps, buffering, and JSON rules.
Previous
Skills
Next
Rules
About Google
Google products
Privacy
Terms