# Commands
Source URL: https://antigravity.google/docs/slash-commands

Slash commands overviewappAntigravity AppCommandsSlash commands overview Antigravity App CommandsAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Commands
Overview
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
IDE
Slash commands overview
Section titled “Slash commands overview”

Slash commands are shortcuts for agent workflows and tools. Type / in the prompt box of the Antigravity App, Antigravity Mobile, or the Antigravity CLI to open the command menu, and keep typing to filter it. (In Antigravity Mobile on Android, iOS, and iPadOS, the / menu surfaces available slash commands, installed skills, workflows, and—on paired Remote Control sessions—MCP prompts from your active Cloud or host environment.)

The commands below are grouped by what you want to do, and each one links to its guide. Available on lists where you can use it: the Antigravity App (App), the Antigravity CLI (CLI), Antigravity Web (Web), or IDE extensions. IDE extensions means VS Code, Visual Studio, and Eclipse unless noted. The standalone Antigravity IDE has the same commands as the VS Code extension.

For keyboard shortcuts, CLI launch flags, and a single-page quick reference, see the command cheat sheet. For every CLI command, including utilities such as /clear, /help, and /model, see CLI commands.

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
Open in App

To turn the interview into a plan, use both: /plan /grill-me <task>.

Delegate work
Section titled “Delegate work”

Give the agent more autonomy, more agents, recurring automations, a browser, a schedule, or deeper reasoning.

Command	What it does	Available on
/goal	Keeps working, without pausing for confirmation, until the goal is verified complete.	App, CLI, IDE extensions
/swarm	Splits a task between named agents and a verifier that coordinate on a shared message board. All plans.	App, CLI, Web
/automation	Sets up a recurring background task that you manage in the Automations tab.	App, Web
/run-workflow	Writes and runs a script that orchestrates many agents in parallel and sequential phases. All plans.	App, CLI
/browser	Hands UI testing, screenshots, and web checks to a browser subagent, in the App’s built-in browser or in Chrome.	App, CLI, IDE extensions
/schedule	Wakes the agent later in the same conversation, once or on a recurring schedule.	App, CLI, IDE extensions
/teamwork	Starts a team of agents for multi-day projects, migrations, and research. Paid plans only.	App, CLI, IDE extensions
/boost	Runs multi-agent deep reasoning on hard bugs, race conditions, and algorithms. Paid plans only.	App, CLI, IDE extensions

To choose between /swarm, /teamwork, and /boost, see Choose between Swarm, Teamwork, Boost, and subagents.

For example:

/
schedule
 "0 9 * * 1-5" Run git fetch, prune stale local branches, and summarize pending PR reviews.
Open in App
/
browser
 Open http://localhost:3000/dashboard, verify that the analytics charts render, and capture a screenshot.
Open in App
Get help
Section titled “Get help”

Ask a side question, search your code, talk to the agent or dictate, get a visual explanation, or ask how to use Antigravity.

Command	What it does	Available on
/btw	Answers a side question in a read-only fork of the conversation, without interrupting the agent or adding to its history.	App, CLI, IDE extensions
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
Open in App
Customize the agent
Section titled “Customize the agent”

Teach the agent how you work and add new capabilities.

Command	What it does	Available on
/learn	Turns corrections from the session into rules or skills, through a proposal you approve.	App, CLI, IDE extensions
/agy-customizations	Loads the customization reference so the agent can create, fix, or explain rules, skills, plugins, hooks, and MCP servers.	App, CLI, IDE extensions
/mcp-app-development	Loads the MCP Apps development guide so the agent can build, theme, package, or debug interactive MCP App plugins.	App
/plugin	Manages your plugins and browses the Marketplace.	App, CLI, IDE extensions
/theme	Creates or customizes theme plugins in Antigravity App, or switches and manages color schemes in Antigravity CLI.	App, CLI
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

In the Antigravity App and built-in IDE extensions (VS Code, Visual Studio, and Eclipse), use Settings > Usage (labeled Models & Usage or Models in earlier releases) or Model selector > View Usage instead (refer to Check your usage and quota).

Custom and plugin skill commands
Section titled “Custom and plugin skill commands”

User, workspace, and installed plugin skills automatically appear in the / menu as /<skill-name>. Plugin skills use their skill name directly (/<skill-name>), without a /<plugin>:<skill> prefix.

When you invoke /<skill-name>, Antigravity directs the agent to read and follow that skill’s SKILL.md instructions. Skills can’t override built-in system commands or /plugin.

To hide a skill from the / menu and /<skill-name> resolution while keeping it available for the agent to discover and use on its own, set disable-slash-command: true in its SKILL.md frontmatter:

---
name: internal-helper
description: Formats error codes during code generation.
disable-slash-command: true
---
Chain multiple commands
Section titled “Chain multiple commands”

You can combine multiple leading slash commands—including both built-in commands and skills—in a single prompt by separating them with spaces or newlines. Antigravity parses and activates each consecutive command in the order you type it, and treats everything starting at the first non-command word as your prompt:

/
plan
 
/
grill-me
 Design the webhook retry queue for billing events
Open in App
Quick reference
Section titled “Quick reference”

Download or print a one-page cheat sheet with every built-in slash command. It follows the site’s dark or light theme:

Download PNG
Print

Slash commands cheat sheet

Every built-in slash command across the Antigravity App, CLI, and IDE extensions

App · CLI · IDE

Plan and delegate

Workflows
/plan
Draft a plan before editing
/grill-me
Clarify requirements first
/goal
Work toward a verified goal
/boost
Deep multi-agent research
/swarm
Parallel agents on a board
/teamwork
Multi-agent review pipeline
/run-workflow
Run a Python workflow script
/browser
Automate a real browser
/automation
Schedule recurring tasks
/schedule
Run a timer or cron job

Help and sessions

Context
/btw
Ask a quick side question
/voice
Start voice mode or dictation
/generative_ui
Render an interactive widget
/antigravity-guide
Ask Antigravity docs
/diff
Review uncommitted changes
/compact
Summarize conversation context
/context
Inspect context window usage
/resume
Reopen a past conversation
/agents
Manage background agents

Customize and CLI

Setup
/learn
Save reusable rules or skills
/agy-customizations
Author skills and hooks
/mcp-app-development
Build an interactive MCP App
/plugin
Install or manage plugins
/theme
Create or switch themes
/permissions
Configure CLI tool permissions
/effort
Set model reasoning effort
/statusline
Customize the CLI status bar
/title
Toggle terminal window titles
/usage
Check token and quota usage
/credits
View remaining AI credits
/changelog
Read recent CLI releases
Next steps
Section titled “Next steps”
Command cheat sheet: One-page quick reference for keyboard shortcuts, CLI launch flags, slash commands, and customization file paths.
CLI commands: Every CLI slash command, keyboard shortcut, and command-line flag.
Implementation plans: Review and approve the plans that /plan creates.
Rules and Skills: Where /learn saves what the agent learns.
Plugins and Marketplace: Find and install extensions with /plugin.
Next
CLI reference
About Google
Google products
Privacy
Terms