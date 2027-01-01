# Best practices
Source URL: https://antigravity.google/docs/cli/best-practices

CLI best practices - Antigravity CLIcliAntigravity CLIFeaturesCLI best practices - Antigravity CLI Antigravity CLI FeaturesAntigravity CLI
Features
Mobile, CLI, and editors
Antigravity CLI
Best practices
Copy Markdown
AVAILABLE ON:
Antigravity CLI
CLI best practices
Section titled “CLI best practices”

Master the workflows, prompt architectures, and local configuration choices to maximize agent velocity while maintaining robust control.

Establish verification loops
Section titled “Establish verification loops”

The single most effective way to ensure reliable, correct modifications from an autonomous agent is to provide the agent with a local verification mechanism (such as unit tests, build commands, or formatting scripts).

Before asking the agent to implement a code change, follow these steps:

Ensure your workspace directory has a test suite ready.
If tests don’t exist, direct the agent to write a standard test block first.
Once the agent proposes code, instruct it to run the local test command to verify its work.
Watch the agent execute the command and iterate on the test outputs automatically.
> Implement feature X in main.py. Run npm test afterward to verify the build.
Explore, plan, then execute
Section titled “Explore, plan, then execute”

Autonomous local agents operate with the highest accuracy when complex changes are partitioned into distinct exploration, planning, and execution phases:

Exploration: Ask the agent to explain how the target codebase resolves a particular problem or where an interface is defined before writing any changes.
Planning: Request an implementation plan. The agent lists targeted files, required dependencies, and logic overrides in an implementation plan artifact.
Execution: Once you approve the structured plan, direct the agent to apply the edits.
> Explore how our router resolves `/docs/:page`. Write down an implementation plan to add `/docs/best-practices`.
Enrich your prompting context
Section titled “Enrich your prompting context”

Give local agents high-fidelity indicators to narrow down reasoning boundaries and minimize token overhead.

Target file autocompletion
Section titled “Target file autocompletion”

Type @ in the prompt box to open path suggestions, and then select a file or directory to add it to your prompt. The agent receives the full path, so it knows exactly which file or directory you mean. For details, see Mentions and quoting.

Attaching visual evidence
Section titled “Attaching visual evidence”

If you’re debugging visual UI issues, rendering bugs, or frontend layout inconsistencies, capture a screenshot or video recording, copy it, and press CTRL + V inside the prompt box to attach it. The agent consults the media file to diagnose the issue.

Configure your workspace environment
Section titled “Configure your workspace environment”

Optimize your local workstation rules and security boundaries to match your engineering flow.

Write a codebase rule file
Section titled “Write a codebase rule file”

Create a GEMINI.md or AGENTS.md file at your workspace root to outline specific directory standards, styling paradigms, test command parameters, and deprecation warnings. The agent automatically parses these rules on startup and consults them before suggesting changes.

Establish structured permissions
Section titled “Establish structured permissions”

For fewer prompts, switch to auto mode, which runs shell commands inside the terminal sandbox and automatically evaluates commands that need to run outside it. Otherwise, tune toolPermission in ~/.gemini/antigravity-cli/settings.json based on your project risk level:

request-review (default toolPermission value): Outside auto mode, prompts you before executing any write operations, Bash commands, or remote network calls.
proceed-in-sandbox: Outside auto mode, restricts terminal executions to the sandbox containment ring so sandboxed commands run autonomously while commands outside the sandbox prompt for review.
strict: Always prompts for all non-read operations (overrides auto mode), providing complete line-by-line transparency.
{
    "toolPermission": "proceed-in-sandbox",
    "enableTerminalSandbox": true
}
Manage TUI sessions proactively
Section titled “Manage TUI sessions proactively”

Use active session navigation tools to recover from engineering dead-ends or course-correct intermediate agent loops.

Course-correct early (Esc)
Section titled “Course-correct early (Esc)”

If you watch an agent execute an incorrect search pattern or write code that deviates from your intentions, press the global escape hatch key ESC immediately to interrupt the turn and regain focus of a clean prompt.

Rewind history with /rewind
Section titled “Rewind history with /rewind”

If an agent has made several successive changes that introduce build errors, you don’t need to discard the session. Type /rewind (or /undo) to roll back your conversation thread to a previous stable checkout.

Compact between milestones with /compact
Section titled “Compact between milestones with /compact”

After finishing an exploration phase or completing a subtask in a long session, run /compact (or /compact <next-step>) to summarize earlier turns into a checkpoint so subsequent turns run with a leaner context window.

Branch experiments with /fork
Section titled “Branch experiments with /fork”

If you’re unsure of the best implementation path, follow these steps:

Reach a stable baseline thread.
Type /fork to spin up a duplicate parallel session.
Test your speculative code modifications in the branched session.
If the approach fails, run /resume to swap back to your stable main branch.
Automate and script
Section titled “Automate and script”

Antigravity CLI is designed to operate seamlessly within standard shell pipeline tools.

Run non-interactive commands (-p)
Section titled “Run non-interactive commands (-p)”

To automate quick queries or integrate agents into Git hooks, use the one-shot prompt flag -p:

agy -p "Review this git diff and draft a conventional commit message"
Fan out using parallel subagents
Section titled “Fan out using parallel subagents”

For large-scale sweeps or multi-file refactoring, direct the primary agent to spawn concurrent background subagents. The agent manager handles background threads autonomously while you continue working on your primary screen.

Related resources
Section titled “Related resources”

Learn how to build durable agent habits, configure settings, and customize visual layouts:

Prompting and instructions: Structure goals, constraints, rules, and skills across any Antigravity surface.
Context windows and tokens: Keep active context focused and compact long sessions cleanly.
Verification and guardrails: Combine unit tests, browser checks, permissions, and sandboxing.
Settings, rendering, and keybindings: Customize keyboard hotkeys and buffers.
Permissions and sandbox: Enforce filesystem containment.
Plugins and skills: Create your own custom slash commands.
Previous
Agent View
Next
Prompting and interaction
About Google
Google products
Privacy
Terms