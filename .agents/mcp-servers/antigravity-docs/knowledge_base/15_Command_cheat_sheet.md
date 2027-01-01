# Command cheat sheet
Source URL: https://antigravity.google/docs/cheatsheet

Commands and keyboard shortcuts cheat sheetappAntigravity AppGet startedCommands and keyboard shortcuts cheat sheet Antigravity App Get startedAntigravity AppAntigravity CLIWeb
Get started
Start here
Command cheat sheet
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Web
Commands and keyboard shortcuts cheat sheet
Section titled “Commands and keyboard shortcuts cheat sheet”

Use this page as a quick reference for keyboard shortcuts, CLI launch commands, prompt prefixes, slash commands, and customization building blocks (skills, rules, subagents, plugins, hooks, and MCP) in the Antigravity App and Antigravity CLI. Select a tab to see shortcuts for each surface.

To keep the essentials handy, download or print the one-page cheat sheet for macOS or for Windows and Linux. It follows the site’s dark or light theme:

macOS
Windows / Linux
Download PNG
Print

Google Antigravity cheat sheet

The fastest keyboard shortcuts and slash commands across the App and CLI

Windows / Linux

Antigravity App

Desktop
Search conversations
Ctrl + K
Search files
Ctrl + P
Search commands
Ctrl + Shift + P
Split conversation right
Ctrl + D
Focus box / quote selection
Ctrl + L
Comment on selected text
c
Start / stop voice input
Ctrl + M
Open model selector
Ctrl + /
Show / hide terminal
Ctrl + J
Side question on selection
Ctrl + E
Show / hide sidebar
Ctrl + B

Antigravity CLI

Terminal
Open shortcuts list
?
Toggle inline bash mode
!
Edit prompt in $EDITOR
Ctrl + G
Paste image or video
Ctrl + V
Cycle execution modes
Shift + Tab
Flip Queued Messages mode
Alt + M
Expand / collapse steps
Ctrl + O
Review artifact
Ctrl + R
Jump to waiting subagent
Alt + J
Approve waiting subagent
Ctrl + K
Voice dictation / live call
F5 / F6

Slash commands

App + CLI
/plan
Research & write a plan first
/grill-me
Interview you on edge cases
/goal
Work until verified done
/browser
Delegate web tasks to browser
/schedule
Run tasks later or recurring
/learn
Turn fixes into rules or skills
/boost
Multi-agent deep reasoning
/btw
Ask a side question mid-run
/resume
Pick up a prior CLI session
/diff
Full-screen diff & comment viewer
/agents
Switch custom agents & subagents
/keybindings
Remap shortcuts in keybindings.json
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

To view or customize shortcuts for your operating system, open Settings (CMD + , on macOS or CTRL + , on Windows and Linux) and select Shortcuts, or open Shortcuts directly with CMD + OPTION + / on macOS (CTRL + SHIFT + / on Windows and Linux). In the command palette, the Commands category also displays the shortcut next to each command that has one.

Essentials
Section titled “Essentials”

Start with these six everyday shortcuts:

macOS
Windows / Linux
Action	Shortcut
Search conversations	CTRL + K
Search files	CTRL + P
Focus the message box	CTRL + L / CTRL + I
Open model selector	CTRL + /
New conversation	CTRL + N
Cancel active response	CTRL + D
Search and navigation
Section titled “Search and navigation”

The first four shortcuts open the command palette with the Conversations, Files, Commands, or Projects category selected:

Action	Shortcut
Search conversations	CTRL + K
Search files	CTRL + P
Search commands	CTRL + SHIFT + P
Search projects	CTRL + SHIFT + K
Search across workspace code	CTRL + SHIFT + F
Find in conversation or file	CTRL + F
Go back	CTRL + [
Go forward	CTRL + ]
Open Settings	CTRL + ,
Search Settings	CTRL + ALT + ,
Open Shortcuts	CTRL + SHIFT + /

Inside Settings, pressing CMD + F (CTRL + F on Windows and Linux) focuses the Settings search box and selects any existing query. Automations has no default shortcut, but you can assign one in Settings > Shortcuts.

Conversations
Section titled “Conversations”

Use these shortcuts to start, navigate, split, pin, and archive conversations:

Action	Shortcut
New conversation	CTRL + N
Previous conversation	ALT + ↑
Next conversation	ALT + ↓
Jump to previous turn	CTRL + ALT + [ / [
Jump to next turn	CTRL + ALT + ] / ]
Split right	CTRL + D
Split down	CTRL + SHIFT + D
Pin or unpin conversation	ALT + SHIFT + P
Archive conversation	CTRL + ALT + A

Previous and next follow the order of conversations in the sidebar. Plain [ and ] jump between turns when focus is outside a text input. The split shortcuts open a second conversation next to or below the current one.

Message box and agent control
Section titled “Message box and agent control”

In the message box, type @ to mention context, such as a file or a rule, and type / to run a slash command or skill.

macOS
Windows / Linux
Action	Shortcut
Focus the message box	CTRL + L / CTRL + I
Send your message	ENTER
Start a new line	SHIFT + ENTER
Cancel active response	CTRL + D
Accept waiting agent step	ALT + ENTER
Reject waiting agent step	ALT + SHIFT + BACKSPACE
Open model selector	CTRL + /
Open project selector	CTRL + ;
Open environment selector	CTRL + .
Start or stop voice input	CTRL + M
Mute or unmute voice mic	ALT + M
Mute or unmute voice speaker	ALT + SHIFT + M

You can also click Cancel (the red square) in an empty message box to stop the agent while it is working, or run /btw to ask a read-only side question without interrupting the active turn. When you have text selected in an agent response, an artifact, a file, or a diff, CMD + L (CTRL + L) quotes that selection instead of only focusing the input. On some plans, voice input records only while you hold CTRL + M.

Selected text
Section titled “Selected text”

Use these shortcuts to quote, comment on, or ask a side question about text you select:

Action	Shortcut
Quote selected text	CTRL + L / CTRL + I
Comment on selected text	C / CTRL + ALT + M
Ask a side question about selection	CTRL + E

To quote text, select it in an agent response, an artifact, a file, or a diff, and press the shortcut. To comment, select text in an artifact, a file, or a diff, and press C or select Comment next to the selection.

Panels and layout
Section titled “Panels and layout”

Use these shortcuts to control the sidebar, side panel, terminal, and zoom level:

macOS
Windows / Linux
Action	Shortcut
Show or hide sidebar	CTRL + B
Show or hide side panel	CTRL + SHIFT + B
Maximize or restore side panel	CTRL + SHIFT + M
New side panel tab	CTRL + T
Reopen last closed tab	CTRL + SHIFT + T
Next side panel tab	CTRL + TAB
Previous side panel tab	CTRL + SHIFT + TAB
Close current side panel tab	CTRL + W
Show or hide terminal	CTRL + J / CTRL + `
Show or hide Overview	CTRL + ALT + O
Zoom in	CTRL + =
Zoom out	CTRL + -
Reset zoom	CTRL + 0

The terminal opens as a tab in the side panel. Overview is the panel at the top right of a conversation that links to views such as Review, Files, and Terminal.

If the side panel is closed, CMD + W (CTRL + W) closes the focused split pane instead, or leaves the conversation if the view isn’t split.

Note

Using Antigravity on the web: Installing as a standalone desktop PWA uses the same shortcuts above. In a regular browser tab, browser-reserved keys switch to these alternates:

Action	Shortcut
Focus, quote, or mention	CTRL + I
New conversation	CTRL + SHIFT + O / L
Show or hide side panel	CTRL + ALT + B
Next or previous side panel tab	CTRL + SHIFT + . / ,

Browser tab management (new, reopen, or close tab), maximize side panel, back/forward navigation, and zoom stay handled by your browser.

Antigravity App slash commands
Section titled “Antigravity App slash commands”

These slash commands are available in the Antigravity App (not the CLI), generated from the shared command registry. For commands shared with the Antigravity CLI, refer to Common slash commands.

Command	What it does	Available on
/automation	Sets up a recurring background task that you manage in the Automations tab.	App, Web
/generative_ui	Builds an interactive widget, such as a diagram, chart, or explainer, in the side panel or inline in the conversation.	App
/mcp-app-development	Loads the MCP Apps development guide so the agent can build, theme, package, or debug interactive MCP App plugins.	App
Customize Antigravity App shortcuts
Section titled “Customize Antigravity App shortcuts”

You can edit shortcuts directly in Settings > Shortcuts. The list groups shortcuts into Recommended, Navigation, Conversation, and Layout Controls. Select any command to record a new key combination, add or remove bindings, or reset shortcuts back to their defaults. If a combination conflicts with another command, the recorder highlights the conflict before saving.

Common slash commands
Section titled “Common slash commands”

Type / in the message box or prompt box to filter available slash commands and skills. All commands below work in both the Antigravity App and Antigravity CLI, pulled directly from the shared command registry. For surface-specific commands, switch tabs above.

Command	What it does	Available on
/plan	Explores the codebase, clarifies requirements, and drafts a reviewable implementation plan before any edits.	App, CLI, IDE extensions (all editors)
/grill-me	Interviews you one question at a time, with a recommended answer for each, before the agent starts work.	App, CLI, IDE extensions
/goal	Keeps working, without pausing for confirmation, until the goal is verified complete.	App, CLI, IDE extensions
/swarm	Splits a task between named agents and a verifier that coordinate on a shared message board. All plans.	App, CLI, Web
/run-workflow	Writes and runs a script that orchestrates many agents in parallel and sequential phases. All plans.	App, CLI
/browser	Hands UI testing, screenshots, and web checks to a browser subagent, in the App’s built-in browser or in Chrome.	App, CLI, IDE extensions
/schedule	Wakes the agent later in the same conversation, once or on a recurring schedule.	App, CLI, IDE extensions
/teamwork	Starts a team of agents for multi-day projects, migrations, and research. Paid plans only.	App, CLI, IDE extensions
/boost	Runs multi-agent deep reasoning on hard bugs, race conditions, and algorithms. Paid plans only.	App, CLI, IDE extensions
/btw	Answers a side question in a read-only fork of the conversation, without interrupting the agent or adding to its history.	App, CLI, IDE extensions
/antigravity-guide	Answers questions about using and configuring Antigravity from the official documentation.	App, CLI
/compact	Summarizes the conversation so far into a checkpoint to free up space in the model’s context window.	App, CLI
/learn	Turns corrections from the session into rules or skills, through a proposal you approve.	App, CLI, IDE extensions
/agy-customizations	Loads the customization reference so the agent can create, fix, or explain rules, skills, plugins, hooks, and MCP servers.	App, CLI, IDE extensions
/plugin	Manages your plugins and browses the Marketplace.	App, CLI, IDE extensions
/theme	Creates or customizes theme plugins in Antigravity App, or switches and manages color schemes in Antigravity CLI.	App, CLI

For task-grouped descriptions with example prompts across every surface, refer to the slash commands overview and CLI commands. For IDE extensions, the Available on column above shows which slash commands your editor supports; keyboard shortcuts follow each host editor’s keymap (see IDE extensions).

Customize and extend
Section titled “Customize and extend”

Use these building blocks to tailor Antigravity to your codebase and workflow. Paths below live inside .agents/ (workspace) or ~/.gemini/config/ (personal defaults). Run /agy-customizations or see Customization discovery for full loading priority.

Feature	Path (.agents/ or ~/.gemini/config/)	How to use or configure	What it does
Skills	skills/<name>/SKILL.md	Type / or let the agent load automatically	Reusable task instructions, scripts, and references loaded on demand.
Rules	rules/*.md, AGENTS.md, GEMINI.md	Always on, file-scoped, or @-mentioned	Persistent coding conventions, style guidelines, and repo constraints.
Subagents	agents/<name>.md or agents/<name>/agent.md	Mention with @ or manage with /agents (CLI)	Specialized agents with their own prompts and tools for delegated tasks.
Plugins and Marketplace	plugins/<plugin-folder>/	Manage with /plugin or browse the Marketplace	Installable bundles of skills, rules, subagents, hooks, and MCP servers.
Hooks	hooks.json	Edit hooks JSON	Shell commands triggered on agent lifecycle events (such as before or after tool calls).
MCP servers	mcp_config.json	Connect with MCP configuration	External tools, APIs, and data sources exposed to the agent.
MCP Apps	MCP server / plugin	Ship ui:// HTML resources with MCP tools (App)	Interactive panels inline in chat, in the side panel, full page, or as file viewers.
Sidecars	sidecars/<name>/sidecar.json	Enable under Automations (App)	Background scripts and scheduled helpers managed alongside Antigravity App.
Custom themes	plugins/<theme>/ (App) or themes/ (CLI)	Run /theme in App or CLI	Custom UI color palettes, wallpapers, and terminal color schemes.
Dynamic workflows	—	Run with /run-workflow	Python scripts that orchestrate multiple agents in parallel or staged pipelines.
@ mentions	—	Type @ in the prompt or message box	Attach files, directories, rules, and other context directly to a prompt.
Next steps
Section titled “Next steps”
Quickstart: Set up the Antigravity App or Antigravity CLI and run your first task.
Slash commands overview: Explore all slash commands by task and surface availability.
Skills and Rules: Create reusable workflows and persistent instructions for your team.
CLI commands: Look up every CLI command, default keybinding, and command-line flag.
Settings: Configure preferences, including keybindings.json.
Previous
Build with Google
Next
Plans and AI credits
About Google
Google products
Privacy
Terms