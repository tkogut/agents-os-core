# CLI reference
Source URL: https://antigravity.google/docs/cli/reference

CLI commands - Antigravity CLIcliAntigravity CLICommandsCLI commands - Antigravity CLI Antigravity CLI CommandsAntigravity CLI
Commands
CLI reference
Copy Markdown
AVAILABLE ON:
Antigravity CLI
CLI commands
Section titled “CLI commands”

Look up Antigravity CLI interactive slash commands, keyboard shortcuts, startup flags, shell subcommands, update commands, settings.json keys, and environment variables. Type / inside the prompt box for interactive autocomplete, or run agy help from your terminal.

Core slash commands: Interactive / commands inside the CLI prompt box.
Default keybindings: Global, prompt-editing, navigation, and tool-confirmation shortcuts.
Command-line flags: Startup flags for agy, including execution modes, headless mode, and sandboxing.
Updating the CLI: Upgrade agy with agy update, check versions, and run shell subcommands.
Configuration keys (settings.json): All ~/.gemini/antigravity-cli/settings.json keys, defaults, and environment variables.

Download or print a one-page CLI command card for macOS or for Windows and Linux. It follows the site’s dark or light theme:

macOS
Windows / Linux
Download PNG
Print

Antigravity CLI command cheat sheet

Launch flags, subcommands, slash commands, and default keybindings in the terminal

Windows / Linux

Launch flags and CLI

Shell
--mode
Set plan, accept-edits, or auto
--model
Select model for this session
--effort
Set reasoning effort level
-c
Continue latest conversation
-p
Run one prompt headlessly
--sandbox
Run commands in OS sandbox
--project
Open session in a project
agy mcp
Manage MCP servers
agy plugin
Install or toggle plugins
agy usage
Check model quota from shell
agy update
Update CLI to latest build

Core slash commands

TUI
/plan
Research & write a plan first
/resume
Pick up a prior CLI session
/fork
Branch into a new thread
/compact
Summarize to free context
/rewind
Roll back to a prior turn
/diff
Full-screen diff & comment viewer
/btw
Ask a side question mid-run
/agents
Switch custom agents & subagents
/permissions
Manage tool permission rules
/model
Switch default or turn model
/config
Open interactive Settings

Default keybindings

Terminal
Halt turn / close panel
Esc
Open transcript / rewind
Esc twice
Edit prompt in $EDITOR
Ctrl + G
Cycle execution modes
Shift + Tab
Approve waiting subagent
Ctrl + K
Expand / collapse steps
Ctrl + O
Review artifact
Ctrl + R
Jump to waiting subagent
Alt + J
Open live swarm board
Alt + S
Voice dictation / live call
F5 / F6
Approve / reject tool
y / n
Core slash commands
Section titled “Core slash commands”

Type / inside the prompt box to open the typeahead command menu. Everyday commands appear first, followed by grouped sections for workspace tools, multi-agent reasoning, and account or appearance commands.

Command	Category	Alias	Purpose
/btw <query>	Utilities	—	Ask a side question in the background without interrupting the main conversation.
/clear	Utilities	/new	Clear the terminal and reset active conversation contexts.
/compact [message]	Conversations	—	Summarize the conversation into a compaction checkpoint to free context, and optionally continue with <message>.
/config	Configurations	/settings	Open the interactive Settings Editor overlay.
/diff	Utilities	—	Open the interactive diff viewer to inspect changes, turns, and commits.
/effort [level]	Configurations	—	Set or inspect the active model’s reasoning effort level (low through max, depending on the model).
/exit	Core	/quit	Close the TUI session and restore your host shell.
/fork [project_id]	Conversations	/branch	Branch the active conversation into a parallel session, optionally in another project.
/help	Utilities	—	Open the help panel showing commands and shortcuts.
/mcp	Tools and tasks	—	Open the Model Context Protocol (MCP) server manager.
/model	Configurations	—	Choose your preferred reasoning model (persists across sessions). Use /model <model> <prompt> to run one prompt on another model without changing your default.
/permissions	Configurations	—	Open the interactive tool permissions manager panel.
/plan [task]	Planning	—	Explore the codebase, clarify requirements, and draft a reviewable Implementation Plan.
/plugin	Tools and tasks	/plugins	Open the interactive Plugins Manager or run inline install, uninstall, enable, disable, and list commands.
/resume	Conversations	/switch, /conversation	Open the conversation picker overlay to select and load previous threads.
/rewind	Conversations	/undo	Roll back conversation history to a previous message.
Tools, workspace, and automation slash commands
Section titled “Tools, workspace, and automation slash commands”
Command	Category	Alias	Purpose
/add-dir <path>	Utilities	—	Add a directory path to the active workspace.
/agents	Tools and tasks	—	Open the Agent Manager panel to switch custom agents and monitor background subagents.
/agy-customizations [request]	Tools and tasks	—	Load the customization reference so the agent can create, fix, or explain rules, skills, plugins, hooks, and MCP servers.
/artifact	Tools and tasks	—	Open the Artifact Review panel.
/browser <task>	Tools and tasks	—	Delegate web browsing, UI verification, and in-browser debugging to the browser subagent.
/detach	Core	—	Detach from the shared local CLI server, leaving active sessions running in the background.
/hooks	Tools and tasks	—	Browse active pre-flight and post-format script hooks.
/learn [instruction]	Tools and tasks	—	Capture session corrections as persistent rules or skills through a reviewable proposal.
/open <path>	Utilities	—	Open the specified path in your default system editor.
/schedule <when> <task>	Tools and tasks	—	Set a one-shot timer or recurring cron schedule that wakes the agent with an instruction.
/skills	Tools and tasks	—	Browse loaded local and global Agent Skills. Run /skills reload to reload skills from disk.
/tasks	Tools and tasks	—	Open the Task Manager panel to monitor background shell execution logs.
Multi-agent reasoning and remote workflow slash commands
Section titled “Multi-agent reasoning and remote workflow slash commands”
Command	Category	Alias	Purpose
/boost <task>	Reasoning	—	Run on-demand multi-agent deep reasoning loops.
/credentials [list|delete <credential-id>]	Account	/creds	Manage cloud credentials and secrets in Remote Agents sessions. Run without arguments to add or rotate secrets with masked input.
/goal <objective>	Reasoning	—	Run autonomously until the goal is verified complete, without intermediate pauses.
/grill-me [task]	Planning	—	Have the agent interview you one question at a time, with a recommended answer for each, before it starts work.
/projects	Conversations	—	Create and edit local projects, or cloud projects during Remote Agents sessions.
/remote-control [on/off]	Utilities	—	Toggle Remote Control for the active terminal session.
/swarm <task>	Reasoning	—	Run a swarm of named workers and a verifier that coordinate on a shared message board.
/swarm board	Reasoning	—	Open the live swarm board full screen (ALT + S).
/teamwork <task>	Reasoning	—	Launch collaborative multi-agent teams for long-horizon projects (paid plans).
Account, appearance, voice, and utility slash commands
Section titled “Account, appearance, voice, and utility slash commands”
Command	Category	Alias	Purpose
/antigravity-guide [question]	Utilities	—	Ask how to use or configure Antigravity and get an answer from the official documentation.
/changelog	Utilities	—	Open the interactive release notes viewer or print CLI changes in headless mode.
/context	Utilities	—	Open the context usage visualization panel.
/copy [n|btw]	Utilities	—	Copy the last agent response, the n-th most recent response, or the latest /btw answer.
/credits	Account	—	View remaining AI credits and purchase links.
/feedback	Utilities	—	Open the feedback submission panel.
/keybindings	Configurations	—	Open the interactive Keyboard Shortcut Editor.
/logout	Account	—	Disconnect your profile and purge authentication tokens from the secure keyring.
/migrate-agent-settings	Configurations	—	Discover and migrate MCP servers, skills, slash commands, subagents, and instruction files from Claude Code, Codex, Cursor, and Gemini CLI into one Antigravity plugin.
/rename <name>	Conversations	—	Rename the active session thread.
/statusline	Configurations	—	Open the Status Bar customization overlay.
/theme [scheme]	Configurations	—	Open the interactive Color Scheme picker, switch to a named scheme, or run import, new, and delete for custom color themes.
/thinking [on|off]	Configurations	—	Toggle streaming the model’s full thinking in the transcript while it thinks and keeping it expanded when done (saved as showThinking in settings.json).
/title [on/off]	Configurations	—	Toggle or set terminal window title updates.
/usage	Utilities	/quota	Display model quota usage.
/voice	Utilities	—	Talk with the agent by voice (/voice live) or dictate a prompt (/voice dictate). /record always dictates.
Default keybindings
Section titled “Default keybindings”

Customize these shortcuts interactively with /keybindings. On macOS, CTRL shortcuts stay CTRL, and ALT shortcuts map to OPTION automatically without changing terminal Option-as-Meta settings (set AGY_CLI_MAC_OPTION_AS_ALT=0 to disable).

Global controls
Section titled “Global controls”

Active regardless of which panel, overlay, or prompt has focus.

Key	TUI command	Action behavior
ESC	cli.escape	Closes active panels, halts active streams, or clears empty prompts.
ESC twice	cli.escape	On an empty prompt while the agent is idle, opens transcript mode in full-screen mode, or the chat-only rewind picker in inline mode.
CTRL + C	cli.escape	Interrupts the agent’s active turn. When nothing is running, press twice to exit the CLI.
CTRL + D	cli.exit	Exits the CLI session (only when the prompt box is empty).
CTRL + Z	cli.suspend	Suspends the CLI session to the terminal background.
CTRL + L	cli.clear_screen	Refreshes and clears the visual terminal buffer.
ALT + [	agent_view.focus_left	Opens Agent View or steps one layout left toward the list-only view. See Agent View keyboard shortcuts for list actions.
ALT + ]	agent_view.focus_right	Steps one Agent View layout right toward the single-conversation view.
Prompt focus keys
Section titled “Prompt focus keys”

Active while typing in the prompt box.

Key	TUI command	Action behavior
ENTER	cli.enter	Submits your prompt or active menu selection to the agent.
ALT + M	prompt.submit_alternate	Sends one message opposite to your Queued Messages setting: after the active step instead of waiting for turn end, or queued instead of mid-turn.
ALT + ENTER / CTRL + J / SHIFT + ENTER	prompt.insert_newline	Inserts a newline without submitting.
SHIFT + TAB	cli.cycle_mode	Cycles between execution modes (default > accept-edits > auto > plan; auto only where available).
CTRL + V / ALT + V	edit.paste	Pastes text, image files, or clipboard blocks into the prompt.
CTRL + O	view.toggle_trajectory	Expands or collapses detailed tool reasoning outputs.
CTRL + R	view.review_artifact	Opens the Artifact Review panel.
CTRL + G	edit.open_editor	Opens your prompt in your external editor (the editor setting; defaults to $EDITOR).
ALT + J	subagent.jump_to_waiting	Switches focus to the next subagent awaiting confirmation.
CTRL + K	subagent.approve_fast	Approves the pending subagent action shown in the status alert.
ALT + S	swarm.board	Opens the live swarm board full screen.
ALT + X	swarm.dismiss	Dismisses a finished swarm’s status row.
CTRL + A	—	Moves the insertion cursor to the start of the line.
CTRL + E	—	Moves the insertion cursor to the end of the line.
CTRL + _ / CTRL + SHIFT + -	edit.undo	Reverts the last edit.
CTRL + SHIFT + Z	edit.redo	Redoes the last undone edit.
CTRL + Y	edit.yank	Pastes (yanks) text from the kill ring.
CTRL + D	—	Forward delete (only when the prompt box isn’t empty).
F5	voice.start_dictation	Starts or stops voice dictation.
F6	live.toggle	Starts a live voice call, or toggles mute during an active call.
SHIFT + F6	live.mute	Mutes or unmutes an active live voice call.
F7	live.stop	Ends an active live voice call.
Navigation and scrolling
Section titled “Navigation and scrolling”

Active inside selection panels, menus, and scrollable text views.

Key	TUI command	Action behavior
↑ / ↓	navigation.up / navigation.down	Moves highlighted selection up or down by one item.
PGUP / SHIFT + ↑	navigation.page_up / navigation.half_page_up	PGUP scrolls up one page; SHIFT + ↑ scrolls up half a page.
PGDN / SHIFT + ↓	navigation.page_down / navigation.half_page_down	PGDN scrolls down one page; SHIFT + ↓ scrolls down half a page.
CTRL + HOME / CTRL + END	navigation.go_to_top / navigation.go_to_bottom	Jumps the active viewport to the top or bottom.
← / →	navigation.left / navigation.right	Switches pages inside multipage panels (such as the Session Picker).
TAB	navigation.tab	Confirms the highlighted slash-command autofill option.
F2	item.rename	Renames the highlighted conversation in the conversation picker.
F4	item.delete	Deletes the highlighted conversation in the conversation picker.
Tool confirmations
Section titled “Tool confirmations”

Active during tool and artifact approval prompts.

Key	TUI command	Action behavior
Y	confirm.yes	Authorizes the proposed tool, command, or active artifact.
N	confirm.no	Rejects the proposed tool, command, or active artifact.
CTRL + G	—	Expands a pending shell command into a full-screen editor inside the CLI so you can edit it before approving (fixed shortcut; doesn’t open your external editor).
SHIFT + A	—	Inside the Review panel, approves all generated artifacts in one action (built-in shortcut).
Command-line flags
Section titled “Command-line flags”

Pass startup flags to agy to configure the session, run non-interactively, or connect to local and remote servers.

Core session and execution flags
Section titled “Core session and execution flags”
Flag	Default	Description
--mode	""	Set the agent execution mode for this session: accept-edits, auto (requires the terminal sandbox; not available for business or enterprise accounts; when unavailable, the CLI runs in default mode and hides auto from SHIFT + TAB and /config), or plan.
--model	—	Select the model for this CLI session (list options with agy models).
--effort	—	Set the reasoning effort for this session (low through max, depending on the model).
--agent	—	Select the custom agent for this session (list options with agy agents).
--add-dir	[]	Add a directory to the active workspace (repeatable).
-c, --continue	false	Continue the most recent conversation.
--conversation	—	Resume a previous conversation by ID.
-i, --prompt-interactive	—	Run an initial prompt interactively and stay in the session.
--sandbox	false	Run in a terminal sandbox with OS containment restrictions enabled (no effect if the sandbox isn’t available on your machine).
--dangerously-skip-permissions	false	Auto-approve all tool permission requests without prompting.
Headless print and structured output flags
Section titled “Headless print and structured output flags”
Flag	Default	Description
-p, --print, --prompt	—	Run a single prompt non-interactively in headless mode and print the response.
--output-format	text	Output format for print mode (text, json, or stream-json).
--input-format	text	Input format for print mode (text or stream-json).
--json-schema	—	JSON schema string or path to a schema file to enforce structured output in print mode.
--print-timeout	0s	Optional time limit for print mode (0 waits until the turn completes).
--disable-slash-commands	false	Disable slash command and skill expansion in print mode.
Server, web UI, remote, project, and debug flags
Section titled “Server, web UI, remote, project, and debug flags”
Flag	Default	Description
--settings	""	Override settings.json keys for this session only (never saved to disk). Pass an inline JSON object starting with { or a path to a JSON file.
--hub	false	Serve the Antigravity Web UI on a local HTTP port instead of launching the terminal UI.
--hub-port	0	Port for the local Web UI server in --hub mode; 0 uses 4400.
--remote-control	false	Create a Remote Control connection for the CLI session on startup.
--server	false	Attach to a running shared local CLI server, and fail if none is running. Can’t be combined with --no-server.
--no-server	false	Run with an embedded local server instead of attaching to or starting a shared local CLI server. Pass before a subcommand, such as agy --no-server agentview.
--remote-agent	false	Run the session’s conversations on Remote Agents. With --project, opens the remote project with that name or ID; otherwise opens this machine’s default remote project.
--project	—	Project ID or project name for this CLI session.
--new-project	false	Create a new project for this session.
--log-file	—	Override the CLI log file path.
Updating the CLI
Section titled “Updating the CLI”

To upgrade Antigravity CLI to the latest version from your shell, run agy update:

# Update Antigravity CLI to the latest version
agy update

# Check your installed version and view the changelog
agy --version
agy changelog

If you need to configure shell paths or reinstall the binary, run agy install or see Installation.

Command-line subcommands
Section titled “Command-line subcommands”

Run standalone agy <subcommand> commands directly from your shell:

Subcommand	Description
agy acp	Start the Agent Client Protocol (ACP) stdio server so ACP editors can run Antigravity CLI.
agy agents (agent)	List available custom agents.
agy agentview	Open the interactive CLI in Agent View. Supports --needs-you, --remote-agent, and an optional [search] query.
agy changelog	Show changelog and release notes.
agy conversations	List, clean, and compact saved conversations (list, clean, and compact).
agy help	Show help for subcommands.
agy install	Configure environment paths and shell settings (Installation).
agy login	Sign in to your account without starting the TUI. Supports --no-browser (print the sign-in URL and paste the authorization code) and --status (check authentication status and exit 0 if signed in or 1 otherwise).
agy logout	Sign out and clear saved credentials from the keyring.
agy mcp	Manage MCP servers (add, remove, list, enable, and disable).
agy mic-serve	Serve this machine’s microphone to an Antigravity CLI session on another host.
agy models	List available models.
agy plugin (plugins)	Manage plugins (install, uninstall, list, enable, and disable).
agy remote-control	Manage the Remote Control background daemon (start, status, and stop).
agy server	Manage the shared local CLI server (start, status, stop, restart, and run).
agy update	Update Antigravity CLI to the latest version.
agy usage	Show your model quota without starting the TUI. Add --json or --output-format (text, json, or stream-json) for scripts.
Configuration keys (settings.json)
Section titled “Configuration keys (settings.json)”

Every key you can set in ~/.gemini/antigravity-cli/settings.json appears below with its type and default. Any omitted key uses its default. For how the CLI reads and saves the file, and for object-valued settings, see CLI settings.

Example settings.json
Section titled “Example settings.json”
{
    "agentMode": "auto",
    "colorScheme": "tokyo night",
    "altScreenMode": "always",
    "toolPermission": "proceed-in-sandbox",
    "notifications": true,
    "enableTerminalSandbox": true
}

To enable editor autocomplete and schema validation (such as in VS Code), add "$schema": "https://antigravity.google/schemas/v1/settings.json" at the top of the file. See Editor autocomplete and validation.

Execution, permissions, and safety
Section titled “Execution, permissions, and safety”
Key	Type	Default	Description
agentMode	string	"auto" where available, otherwise "" (default mode)	Default startup execution mode: "" (default mode), "accept-edits" (auto-approves workspace file edits), "auto" (requires the terminal sandbox; auto-approves workspace edits, outside-workspace reads, safe edits in other VCS repositories, and non-replacing additions on safe non-hidden, non-system paths; runs commands in the terminal sandbox by default and auto-checks commands that must run outside it so reversible actions run without prompting while irreversible actions prompt; unavailable for business or enterprise accounts—when unavailable, falls back to default and hides auto from SHIFT + TAB and /config), or "plan" (research and plan before editing). Override per session with --mode.
toolPermission	string	"request-review"	Global safety preset: "request-review" (prompts for write, bash, web, and MCP tools unless allowed), "proceed-in-sandbox" (runs sandboxed terminal commands without prompting; matches "request-review" if the sandbox isn’t available), "always-proceed" (runs commands, web requests, and MCP tools without prompting unless an ask or deny rule matches), or "strict" (prompts before every tool action, including file reads, even if an allow rule matches). Deny rules apply in every mode.
artifactReviewPolicy	string	"asks-for-review"	Controls whether the agent waits for review when asking for feedback on an artifact such as an implementation plan: "asks-for-review" (always waits), "agent-decides" (same behavior as "asks-for-review"), or "always-proceed" (never waits). Doesn’t affect file edits.
enableTerminalSandbox	boolean	false	Restricts local commands launched by agents to OS containment rings (no effect if the sandbox isn’t available on your machine).
allowNonWorkspaceAccess	boolean	false	Allows reading and editing files outside workspace folders, subject to toolPermission, agentMode, and permission rules. In auto mode, outside-workspace reads, safe edits in other VCS repositories, and non-replacing additions on safe non-hidden, non-system paths are already auto-approved; other outside-workspace writes prompt unless this setting is true or a write_file allow rule matches.
trustedWorkspaces	string[]	[]	Folders you chose to trust when prompted. Managed automatically by the CLI.
model	string	""	Saved label of the model selected with /model.
modelProvider	string	""	Set to "gemini" to send model requests directly to the Gemini API using GEMINI_API_KEY (Using a Gemini API key).
Appearance, layout, and notifications
Section titled “Appearance, layout, and notifications”
Key	Type	Default	Description
colorScheme	string	"terminal"	Color theme: "light", "solarized light", "colorblind-friendly light", "dark", "solarized dark", "colorblind-friendly dark", "tokyo night", "terminal" (inherits native shell colors), "adaptive" (switches between lightColorScheme and darkColorScheme as your terminal background changes), or the name of a custom color theme in ~/.gemini/antigravity-cli/themes/.
lightColorScheme	string	"light"	Scheme used by "adaptive" on a light terminal background: "light", "solarized light", "colorblind-friendly light", "terminal", or a custom light theme. Ignored by other schemes.
darkColorScheme	string	"dark"	Scheme used by "adaptive" on a dark terminal background: "dark", "solarized dark", "colorblind-friendly dark", "tokyo night", "terminal", or a custom dark theme. Ignored by other schemes.
altScreenMode	string	"default"	Screen buffer usage: "default" (renders conversations inline and opens full-screen views in the alternate screen), "always" (runs the entire TUI in the alternate screen), or "never" (never uses the alternate screen; settings.json only).
verbosity	string	"medium"	Visual verbosity level: "high" (shows every tool call, command, and thought in full), "medium" (summarizes related tool calls and thoughts while keeping commands and responses visible), or "low" (shows only responses and collapses tool activity into a token summary).
showThinking	boolean	false	Streams the model’s full thinking in the transcript while it thinks and keeps it expanded when done. Toggled with /thinking [on|off].
runningLightSpeed	string	"medium"	Progress animation speed: "fast", "medium", "slow", or "off".
usageIndicators	string[]	[]	Opt-in live usage indicators around the prompt (Usage Indicators in /config; toggle with SPACE for a live preview): "context" (context window usage aligned with the auto-compaction ceiling, such as ctx 42%, on the bottom prompt divider), "quota" (active model’s remaining quota bar and percentage in the built-in status line), and "reset" (time until the active model’s quota resets in the built-in status line).
hideActiveItems	boolean	false	Hides the list of active subagents and background tasks below the prompt box (Show Active Tasks in /config).
notifications	boolean	false	Rings the terminal bell and shows a desktop notification when the agent needs approval or an answer, or finishes its turn.
showTips	boolean	true	Displays usage tips while the agent generates responses.
showFeedbackSurvey	boolean	true	Displays periodic quality feedback surveys after task completions.
Editor, input, history, and session behavior
Section titled “Editor, input, history, and session behavior”
Key	Type	Default	Description
editor	string	"auto"	External editor for opening artifacts and files and composing prompts (CTRL + G): "auto" (uses $EDITOR, then falls back to vim, or edit and notepad on Windows), "vim", "emacs", or any editor command.
editorMode	string	"default"	Prompt editing model: "default" (flat editing) or "vim" (modal editing). Distinct from editor, which sets an external program. See Vim editor mode.
vimInsertFirst	boolean	false	Starts Vim editing in Insert mode and submits on bare ENTER. Requires editorMode set to "vim".
copyOnSelect	boolean	true	In alt-screen mode, copies text to the clipboard when you release a mouse selection. When false, the artifact viewer uses your terminal’s native text selection.
queuedMessages	string	"queue"	Controls messages sent while the agent is working: "queue" (held until the active turn ends) or "send-immediately" (delivered after the agent’s active step).
pickerGrouping	string	"none"	How /resume lists conversations: "none" (one list, most recent first) or "grouped" (grouped by workspace).
clearScrollbackOnResize	boolean	true	In inline rendering, clears terminal scrollback when the CLI redraws the conversation (such as after resizing the window).
disableSlashCommands	boolean	false	In headless mode (-p), sends prompts starting with / as literal text instead of expanding slash commands or skills. Same as --disable-slash-commands.
historySize	integer	2000	Prompt history entries kept on disk and trimmed on exit: -1 keeps every entry; 0 clears history.
useTerminalCursor	boolean	false	Uses your terminal’s native cursor shape instead of a block cursor.
agentViewOnStart	boolean	false	Opens bare interactive sessions directly in Agent View on the next launch. Local sessions attach to or start the shared local CLI server unless --no-server is passed. Launches with -c, -r, --conversation, --resume, -i, or --remote-control stay in single-conversation view.
sharedServer	string	"off"	Default attachment to the shared local CLI server for local interactive sessions: "off" (stay standalone unless --server, agy agentview, or agentViewOnStart is used), "attach" (attach if a server is running, otherwise stay standalone), or "auto-start" (attach to a running server or start one in the background). Takes effect on the next launch.
useG1Credits	boolean	false	Uses AI credits for model requests after your plan’s quota runs out. Not available for business accounts.
Object settings configured in dedicated guides
Section titled “Object settings configured in dedicated guides”
Key	Type	Default	Description
permissions	object	—	Allow, ask, and deny rules for agent tools. See permissions.
statusLine	object	—	Custom status line script. See statusLine and title.
title	object	—	Custom terminal title script. See statusLine and title.
sandboxProxy	object	—	HTTP proxy for sandboxed terminal commands. See sandboxProxy.
customModelsConfig	object	—	Extra models for the Gemini API key setup. See customModelsConfig and gcp.
gcp	object	—	Saved by Use a Google Cloud project sign-in. See customModelsConfig and gcp.
orchestrator	object	—	Model overrides (planner and executor) for Orchestrator mode. See orchestrator.
voice	object	—	Persistent /voice preferences (voiceMode, voice, fullDuplex, volume, and playbackSpeed). Reads the legacy live key when voice is absent. See voice.

Note

Enable Telemetry in /config has no settings.json key; the CLI saves that choice with your account.

Environment variables
Section titled “Environment variables”

Override terminal rendering and macOS shortcut behavior for Antigravity CLI with these environment variables:

Variable	Values	Description
AGY_CLI_GRAPHICS	kitty, iterm2, off, none, false, 0	Force an inline terminal graphics protocol or disable inline graphics (replaces CLI_GRAPHICS). Inside tmux 3.3+, set AGY_CLI_GRAPHICS=kitty with set -g allow-passthrough on to enable opt-in Kitty graphics passthrough.
AGY_CLI_OSC94	on, off	Override auto-detection for OSC 9;4 terminal progress bars.
AGY_CLI_MAC_OPTION_AS_ALT	0	Disables automatic macOS mapping of OPTION to ALT shortcuts.
Next steps
Section titled “Next steps”
CLI settings: Use the interactive /config panel, choose a rendering mode, and see how settings.json loads and saves.
Permissions and sandbox: Enforce command-line containment and approval rules.
Plugins and skills: Install plugins or create custom skills and slash commands.
Installation and auth: Reinstall Antigravity CLI, configure shell paths, or manage authentication.
Previous
Overview
Next
Planning
About Google
Google products
Privacy
Terms