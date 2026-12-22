# Commands
Source URL: https://antigravity.google/docs/slash-commands

Slash commands overview2-0Antigravity AppCommandsSlash commands overview Antigravity App CommandsAntigravity AppAntigravity CLIIDE ExtensionsAntigravity IDE
Commands
Overview
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
IDE extensions
Antigravity IDE
Slash commands overview
Section titled “Slash commands overview”

Slash commands are shortcuts for agent workflows and tools. Type / in the prompt box of the Antigravity App or the Antigravity CLI to open the command menu, and keep typing to filter it.

The commands below are grouped by what you want to do, and each one links to its guide. Available on lists where you can use it: the Antigravity App (App), the Antigravity CLI (CLI), or IDE extensions. IDE extensions means VS Code, Visual Studio, and Eclipse unless noted. The standalone Antigravity IDE has the same commands as the VS Code extension.

For every CLI command, including utilities such as /clear, /help, and /model, see CLI commands.

Plan before you build
Section titled “Plan before you build”

Agree on the approach before the agent changes any code.

Command	What it does	Available on
/plan	Explores the codebase, clarifies requirements, and drafts a reviewable implementation plan before any edits.	App, CLI, IDE extensions (all editors)
/grill-me	Interviews you one question at a time, with a recommended answer for each, before the agent starts work.	App, CLI, IDE extensions

For example:

/
plan
 Refactor our authentication middleware to support OIDC token verification with JWKS caching
Try in Antigravity

To turn the interview into a plan, use both: /plan /grill-me <task>.

Delegate work
Section titled “Delegate work”

Give the agent more autonomy, deeper reasoning, more agents, a browser, or a schedule.

Command	What it does	Available on
/goal	Keeps working, without pausing for confirmation, until the goal is verified complete.	App, CLI, IDE extensions
/boost	Runs multi-agent deep reasoning on hard bugs, race conditions, and algorithms. Paid plans only.	App, CLI, IDE extensions
/swarm	Splits a task between named agents and a verifier that coordinate on a shared message board. All plans.	App, CLI
/teamwork	Starts a team of agents for multi-day projects, migrations, and research. Paid plans only.	App, CLI, IDE extensions
/run-workflow	Writes and runs a script that orchestrates many agents in parallel and sequential phases. All plans.	App, CLI
/browser	Hands UI testing, screenshots, and web checks to a browser subagent, in the App’s built-in browser or in Chrome.	App, CLI, IDE extensions
/automation	Sets up a recurring background task that you manage in the Automations tab.	App
/schedule	Wakes the agent later in the same conversation, once or on a recurring schedule.	App, CLI, IDE extensions

To choose between /boost, /swarm, and /teamwork, see Choose between Swarm, Teamwork, Boost, and subagents.

For example:

/
schedule
 "0 9 * * 1-5" Run git fetch, prune stale local branches, and summarize pending PR reviews.
Try in Antigravity
/
browser
 Open http://localhost:3000/dashboard, verify that the analytics charts render, and capture a screenshot.
Try in Antigravity
Get help
Section titled “Get help”

Ask a side question, search your code, talk to the agent or dictate, get a visual explanation, or ask how to use Antigravity.

Command	What it does	Available on
/btw	Answers a side question in a read-only fork of the conversation, without interrupting the agent or adding to its history.	App, CLI, IDE extensions
/codesearch	Searches the code in your workspace without leaving the session.	CLI
/voice	Talks with the agent out loud in voice mode, or dictates a prompt with a live transcript.	CLI
/generative_ui	Builds an interactive widget, such as a diagram, chart, or explainer, in the side panel or inline in the conversation.	App
/antigravity-guide	Answers questions about using and configuring Antigravity from the official documentation.	App, CLI

For example:

/btw Which file did you say defines the UserSession interface?
Review and manage sessions
Section titled “Review and manage sessions”

Check changes, compact or inspect context use, reopen past conversations, and monitor running agents.

Command	What it does	Available on
/diff	Shows workspace changes, commit history, and the agent’s turns in an interactive diff viewer.	CLI
/compact	Summarizes the conversation so far into a checkpoint to free up space in the model’s context window.	App, CLI
/context	Shows how much of the model’s context window the conversation uses.	CLI
/resume	Finds and reopens a past conversation.	CLI
/agents	Switches between custom agents and monitors background subagents.	CLI

For example:

/
compact
 Keep the API schema findings, and now add integration tests for the handler.
Try in Antigravity
Customize the agent
Section titled “Customize the agent”

Teach the agent how you work and add new capabilities.

Command	What it does	Available on
/learn	Turns corrections from the session into rules or skills, through a proposal you approve.	App, CLI, IDE extensions
/agy-customizations	Loads the customization reference so the agent can create, fix, or explain rules, skills, plugins, hooks, and MCP servers.	App, CLI, IDE extensions
/mcp-app-development	Loads the MCP Apps development guide so the agent can build, theme, package, or debug interactive MCP App plugins.	App
/plugin	Manages your plugins and browses the Marketplace.	App, CLI, IDE extensions
Configure the CLI
Section titled “Configure the CLI”

Adjust how the Antigravity CLI reasons, asks for permission, and looks.

Command	What it does	Available on
/permissions	Manages the agent’s permission rules in an interactive panel.	CLI
/effort	Sets how much reasoning effort the model spends, trading speed for depth.	CLI
/statusline	Turns the status line on or off, or sets a command that renders it.	CLI
/title	Turns live terminal window titles on or off.	CLI
Account and updates
Section titled “Account and updates”

Check your quota and credits, and see what’s new in the CLI.

Command	What it does	Available on
/usage	Shows how much of your model quota you’ve used.	CLI, IDE extensions (JetBrains, Android Studio, Zed, Xcode)
/credits	Shows your AI credit balance, with links to buy more.	CLI
/changelog	Opens the Antigravity CLI release notes in your terminal.	CLI
Next steps
Section titled “Next steps”
CLI commands: Every CLI slash command, keyboard shortcut, and command-line flag.
Implementation plans: Review and approve the plans that /plan creates.
Rules and Skills: Where /learn saves what the agent learns.
Plugins and Marketplace: Find and install extensions with /plugin.
Previous
IDE workflows
Next
CLI reference
About Google
Google Products
Privacy
Terms