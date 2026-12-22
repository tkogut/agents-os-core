# CLI features
Source URL: https://antigravity.google/docs/features?tab=cli

Feature overview2-0Antigravity AppFeaturesFeature overview Antigravity App FeaturesAntigravity AppAntigravity CLI
Features
Overview
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
Antigravity features
Section titled “Antigravity features”

The Antigravity App and the Antigravity CLI run the same agent, so most features work on both. This page starts with the features they share, and then covers the features that are specific to the Antigravity App and the Antigravity CLI.

Features in the App and CLI
Section titled “Features in the App and CLI”

Where a feature works differently in the App and the CLI, select your surface in the tabs. Your choice applies to every tab on this page and is remembered across the docs.

Projects
Section titled “Projects”

Agents work in projects, which define the folders an agent can access and the settings and permissions it uses.

Antigravity App
Antigravity CLI
Antigravity CLI
Default project: Conversations run in the default-cli-project unless you start the CLI with --project=<project_id> or --new-project.
Resumed conversations: When you resume a conversation with /resume or --conversation, the CLI uses that conversation’s project.
Fork a conversation: Run /fork <project_id> to continue a copy of the current conversation in another project.

Learn more about projects.

Secure by default
Section titled “Secure by default”

By default, agents ask before sensitive actions and limit their file access to your project’s folders. The details differ by surface:

Antigravity App
Antigravity CLI
Antigravity CLI
Interactive approvals: The default request-review permission asks before the agent writes files, runs shell commands, or uses web tools, unless one of your allow rules matches. In auto mode, the CLI approves workspace file edits, allows reading files outside your workspace (v1.5.14+), runs shell commands inside the terminal sandbox, and evaluates commands outside the sandbox so only risky or irreversible actions ask for your approval.
Terminal sandbox: The terminal sandbox is off by default. Turn it on with enableTerminalSandbox in settings.json or the --sandbox flag. auto mode turns it on automatically.
Files outside your workspace: In auto mode (v1.5.14+), the agent can read files outside your workspace folders without prompting (subject to your ask and deny rules, protected configuration files, and organization policies), and asks before creating or editing files outside your workspace. In other modes, the agent asks before reading or editing files outside your workspace unless you turn on allowNonWorkspaceAccess.

Learn more about permissions and the terminal sandbox.

Orchestrator
Section titled “Orchestrator”

Select Orchestrator in the model selector (or with /model in the CLI) to get the quality of a larger planner model with faster turnaround and fewer tokens used. The planner explores the codebase, plans the work, and reviews progress, while a faster executor model (such as Gemini 4 Hydrogen) carries out the searches, edits, builds, and test runs, handing control back to the planner whenever the plan needs repair. On Google AI Ultra and Google AI Pro, you can customize your default Orchestrator Model and Executor Model in the Antigravity App under Settings > Models > Orchestrator Settings or pick a planner for a single conversation from the Orchestrator submenu, and step the Planner bar on the Orchestrator row in /model in the CLI; in Gemini Enterprise, Orchestrator only runs Gemini 4 Carbon paired with Gemini 4 Hydrogen (custom role selection isn’t available). Orchestrator is available on Google AI Ultra, Google AI Pro (paid plans, or trials with eligible premium devices), and Gemini Enterprise.

Learn more about Orchestrator.

Subagents
Section titled “Subagents”

The main agent can delegate work, such as research, builds, or test runs, to subagents. Each subagent starts with a clean context and runs in its own conversation, in parallel with your main conversation.

Antigravity App
Antigravity CLI
Antigravity CLI
Monitor and approve: Open the /agents panel to monitor subagents and approve their requests.
Jump to approvals: Press ALT + J to jump to the next subagent that’s waiting for approval.
Approve in place: Press CTRL + K to approve a pending request without leaving the main conversation.

Learn more about subagents.

Dynamic Workflows
Section titled “Dynamic Workflows”

Run /run-workflow <task> to have the agent write a short Python script that orchestrates many agents, such as one reviewer per changed file or a test-then-fix pipeline. You approve the script, follow its phases and agents live, and can save the script to run it again later.

Learn more about Dynamic Workflows.

Browser subagent
Section titled “Browser subagent”

Let the browser subagent open pages, click through flows, inspect console and network errors, take screenshots, and verify visual fixes before completing a task:

Antigravity App
Antigravity CLI
Antigravity CLI
On-demand via /browser: Run /browser to drive local Google Chrome (v144+) through Chrome DevTools MCP in an isolated subagent context.
DevTools profiling and recordings: Capture screenshots, console and network logs, performance traces, Lighthouse audits, and optional MP4 session recordings.

Learn more about browser use.

Slash commands
Section titled “Slash commands”

Type / in the App’s message box or the CLI’s prompt box to run commands such as /plan, /grill-me, /goal, /boost, /schedule, /swarm, and /teamwork. Some commands are available on only one surface, and /boost and /teamwork require a paid plan.

Browse all slash commands.

Mentions and quoting
Section titled “Mentions and quoting”

Point the agent at the right context so it doesn’t have to search for it.

Antigravity App
Antigravity CLI
Antigravity CLI

Type @ in the prompt box to mention files and directories, or start your prompt with @ and a subagent’s name to send that subagent a message.

Learn more about mentions and quoting.

Voice transcription
Section titled “Voice transcription”

Antigravity features built-in live voice transcription, allowing you to prompt agents and leave feedback using natural speech.

Antigravity App
Antigravity CLI
Antigravity CLI
Talk with the agent: Run /voice live or press F6 to start voice mode, a spoken, two-way conversation with the agent.
Start dictation: Run /voice dictate or /record, or press F5. Your words appear in the prompt box, where you can edit them before you send.
Dictate over SSH: When the CLI runs on a remote machine, run agy mic-serve on your local machine to stream your microphone to it.
Availability: Voice dictation in the CLI isn’t currently available for business or enterprise accounts.

Learn more about voice dictation in the CLI.

Remote Control
Section titled “Remote Control”

Remote Control allows you to drive and monitor your Antigravity App sessions and Antigravity CLI instances across multiple machines from any web browser:

Work from any device: Start long-running agent work on your workstation, and then monitor it or approve actions from a phone or laptop.
Keep your local setup: Agents keep full access to your workstation’s files, toolchains, credentials, and Git worktrees, without a separate environment.
Get notified: Receive browser push notifications when tasks complete or when your input is needed.

To turn on Remote Control:

Antigravity App
Antigravity CLI
Antigravity CLI
Current session: Run /remote-control to turn on Remote Control for the active terminal session, and /remote-control off to turn it off.
New session: Start the CLI with the --remote-control flag.
Always-on machine: Run agy remote-control start to keep a headless CLI instance available in the background.

Learn more about Remote Control.

Remote Agents
Section titled “Remote Agents”

Remote Agents run your agent sessions and tools in an isolated, Google-managed remote environment so tasks continue executing even when your local machine is asleep or offline:

Remote workspaces and resources: Create remote projects connected to GitHub repositories, Google Drive files, and uploaded files.
Access from anywhere: Start and monitor remote conversations from the Antigravity App, the Antigravity CLI, or any desktop or mobile browser at antigravity.google.com.
Availability: Available to Google AI Pro and Google AI Ultra subscribers signed in with a personal Google Account.

To start a remote conversation:

Antigravity App
Antigravity CLI
Antigravity CLI

Start the CLI with the --remote-agent flag. Add --project to open a specific remote project, and run /projects to create remote projects and attach resources.

Learn more about Remote Agents.

Skills, rules, and MCP servers
Section titled “Skills, rules, and MCP servers”

Extend what the agent knows and can do. These customizations work in both the App and the CLI:

Skills: Give the agent folders of instructions, each with a SKILL.md file, that it follows when working on specific tasks.
Rules: Set persistent instructions, coding standards, and architectural constraints that apply to every conversation.
MCP servers: Connect the agent to local developer tools, databases, and remote APIs through the Model Context Protocol.
MCP Apps: Extend MCP tools with interactive HTML views in the Antigravity App while running the same tools as plain-text MCP tools in the Antigravity CLI.
JSON hooks
Section titled “JSON hooks”

JSON hooks allow you to execute custom local shell scripts at critical stages of an Antigravity agent’s execution cycle. You can intercept and control the agent’s behavior before tool calls, after model responses, or at loop stopping conditions—configured globally or per workspace using simple JSON files.

Learn more about hooks.

Plugins
Section titled “Plugins”

Plugins are namespaced bundles that can contain skills, agents, rules, MCP servers, and hooks as a single deployable unit.

Antigravity App
Antigravity CLI
Antigravity CLI
Plugin manager: Run /plugin to open the plugin manager, and press TAB to switch between the Installed and Discover tabs.
From your shell: Run agy plugin install <plugin-name> to install a plugin, and use agy plugin list, enable, disable, and uninstall to manage your plugins.

Learn more about plugins and the Marketplace.

Antigravity App features
Section titled “Antigravity App features”

These features are specific to the Antigravity App.

Knowledge Work and interface layouts
Section titled “Knowledge Work and interface layouts”

With a personal Google Account, switch between the Knowledge Work layout (focused on conversation, documents, artifacts, and folder outputs) and the Software Engineering layout (with Git worktrees, change review, terminals, and subagent cards) in Settings > General > Interface Layout (v2.30.0+). Both interface layouts share the same agent, models, permissions, skills, MCP servers, and plugins.

Learn more about Knowledge Work and interface layouts.

Conversations outside of projects
Section titled “Conversations outside of projects”

Start quick, one-off conversations outside of any project. These sessions run in a local scratch folder. They have their own settings and permissions in addition to inheriting from global permissions.

Connect over SSH
Section titled “Connect over SSH”

Open a remote 64-bit Linux machine in a dedicated (SSH: <host>) window over OpenSSH (v2.33.0+):

Automatic setup: Click Create New Project (+) next to Projects and select SSH Host…, or run Connect to SSH Host… from the command palette. Antigravity installs its remote server automatically using your ~/.ssh/config, keys, and ProxyJump hosts.
Remote execution: Projects, Git worktrees, agents, terminals, the terminal sandbox, and ~/.gemini/ customizations run on the host.
Persistent agents: Closing the window disconnects SSH while keeping running agents active until you reconnect or run Stop SSH Server….

Learn more about connecting over SSH.

Search and command palette
Section titled “Search and command palette”

Press CMD + K (macOS) or CTRL + K (Windows and Linux) to search past conversations by title, project, and full text, including your prompts and the agent’s responses. The same command palette also finds files in your project, runs app commands, and starts a conversation in another project.

Learn more about search and the command palette.

Side panel and Overview panel
Section titled “Side panel and Overview panel”

Open artifacts, files, diffs, terminals, subagent conversations, and web pages as tabs in the side panel, next to your conversation. The Overview panel at the top right of each conversation lists the changes, artifacts, subagents, and links that the conversation produced, so you can open any of them in one click. To work in two conversations at once, split the window.

Learn more about the side panel and the Overview panel.

MCP Apps
Section titled “MCP Apps”

Plugins and MCP servers can attach interactive HTML views to MCP tools using the open MCP Apps extension (SEP-1865). Views render inline in chat, in the side panel beside your conversation, full-page from the left sidebar, or as custom file viewers and editors for specific file extensions, while running inside an isolated iframe with a strict Content Security Policy.

Learn more about MCP Apps.

Voice mode
Section titled “Voice mode”

Talk with the agent out loud, and hear it answer in real time. With voice mode in Antigravity, enabled by Gemini Live, click Start Voice mode in an empty message box to start a spoken conversation in which you can do the following:

Give and steer tasks: Ask for work, add details or corrections while the agent works, or tell it to stop.
Answer by voice: Allow or deny permission prompts and answer the agent’s questions without clicking. Destructive actions still need a click on screen.
Hear progress when you want it: The agent works quietly by default. Ask it to keep you posted, and how often.

Learn more about voice mode.

Automations
Section titled “Automations”

Automations (previously called scheduled tasks) let you plan ahead with your projects by sending messages to your agents on a schedule, even while you’re away. Open them from Automations in the left sidebar:

Repeatable: Set up time-based triggers to start conversations periodically.
Model tier: Each automation runs on the model tier you choose: Flash Lite, Flash (the default), or Pro.
Approximate timing: Runs start close to their scheduled time rather than on the exact minute. Antigravity spreads them out by up to 10% of the interval, and by no more than 15 minutes.
Run on demand: Run an automation right away with Run Now from its menu, or select Create with Prompt to have the agent walk you through setting up a new one.

For a timer or recurring check inside a single conversation, in either the App or the CLI, use the /schedule command.

Built-in browser
Section titled “Built-in browser”

Use the built-in browser to check your running app or read documentation in the side panel, next to your conversation, and to point the agent to exactly what you see on a page.

Open a page: Click a web link in an agent response to open it in the built-in browser (v2.30.0+: hold CMD on macOS or CTRL on Windows and Linux—or middle-click—to open in a background tab, CMD + SHIFT or CTRL + SHIFT for a new foreground tab, or SHIFT to open in your default external browser). To open a blank browser tab, press CMD + T (macOS) or CTRL + T (Windows and Linux), or click + in the side panel, and then choose Browser.
Go to a URL or search: Type in the address bar. For local servers that don’t use HTTPS, include http://, for example http://localhost:3000.
Navigate and capture: Use Back, Forward, Reload, Downloads, Add screenshot to conversation, or Open in external browser in the toolbar. Click the connection security icon in the address bar to check certificate details or delete cookies and site data for that site (v2.30.0+).
Keep sign-ins separate: The built-in browser keeps its own cookies and sign-ins per Antigravity account, separate from your Chrome profile. Configure link behavior, download folder, browsing history, and actuation rules in Settings > Browser (v2.30.0+).

To point the agent to part of a page (v2.30.0+), select text and right-click to choose Comment (or press C) to leave anchored feedback, or Quote (or press CMD + L on macOS, CTRL + L on Windows and Linux) to insert the selected passage and page URL into your message box.

On personal Google Accounts (v2.30.0+), the agent can also drive the built-in browser directly across single or parallel tabs—ask in plain language or run /browser. On business and enterprise accounts, /browser connects to Google Chrome. Learn more about browser use.

PDF viewer
Section titled “PDF viewer”

PDF files open in the side panel, so you can read a spec or paper next to your conversation and point the agent to specific passages. To open a PDF from your project, click it in an agent response, or click + in the side panel, choose Open File, and search for the PDF. Links to PDFs on the web open in the built-in browser.

Navigate: Use the toolbar at the bottom of the PDF to show page thumbnails, change pages, zoom, and fit the page or the width. To search the PDF, download it, or copy its path, use the More actions menu at the top.
Comment or quote: Select text and click Comment (C) or Quote (CMD + L on macOS, CTRL + L on Windows and Linux), the same as on a web page.
Jupyter notebooks
Section titled “Jupyter notebooks”

Open .ipynb files in the side panel to view rendered Markdown cells, syntax-highlighted code cells with execution counts, and inline text, image, and error outputs. Use the Preview / Raw toggle in the header to inspect the underlying JSON, or add inline comments on cells to send feedback to the agent.

Learn more about Jupyter notebooks.

Integrated terminal
Section titled “Integrated terminal”

Open a terminal in the side panel: click + and choose Terminal. To show or hide the terminal at any time, press CMD + J (macOS) or CTRL + J (Windows and Linux).

Version control system (VCS) panel
Section titled “Version control system (VCS) panel”

The Antigravity App provides a Git-native Review pane for the changes in your project. Open it from any conversation by clicking Review () in the Overview panel, and then perform the following actions:

Compare views:
Uncommitted: View all staged and unstaged working tree changes.
Branch: Review all changes made on the current branch.
Agent Edits: Inspect the files that the agent modified in the conversation.
File actions: Stage, unstage, or discard unstaged changes per file.
Repo actions:
Commit: Create local commits, with a generated commit message if you leave the message empty.
Amend: Add changes to the latest commit.
Push: Send branch commits to a remote repository.
Feedback: Comment on lines in a diff to send feedback to the agent.

Learn more about reviewing changes.

Antigravity CLI features
Section titled “Antigravity CLI features”

These features are specific to the Antigravity CLI.

Terminal UI and commands
Section titled “Terminal UI and commands”

Run agy to work with the agent in an interactive terminal UI. Besides the shared slash commands, the CLI has commands for managing your session, such as /resume, /rewind, /model, /context, /codesearch, /tasks, and /usage.

Keyboard shortcuts: Customize shortcuts with /keybindings, or edit prompts with modal Vim keybindings in Vim editor mode.
Execution modes: Choose an execution mode to control whether the CLI pauses to ask before it modifies files or runs commands.

Browse all CLI commands.

Review changes with /diff
Section titled “Review changes with /diff”

Run /diff to open the interactive diff viewer, where you can inspect workspace changes, commit history, and the changes from each agent turn, and add line-by-line comments to steer the agent’s next steps.

Learn more about the diff viewer.

Headless mode
Section titled “Headless mode”

Run the CLI non-interactively to script agent tasks, integrate with CI pipelines, and capture machine-readable output. Pass a prompt with -p (or its aliases --print and --prompt) to run it once and exit.

Learn more about headless mode.

Customize with settings.json
Section titled “Customize with settings.json”

Configure the CLI in ~/.gemini/antigravity-cli/settings.json. For example, in addition to your permission mode, you can define specific commands that the agent is allowed or denied to run:

{
  "permissions": {
    "allow": ["command(git)", "command(npm test)"],
    "deny": ["command(rm -rf)"]
  }
}

You can also pipe live agent metadata (JSON that contains the current working directory, active model, token usage, state, and more) into your own shell scripts to generate a custom status line or terminal window title.

Learn more about CLI settings.

Previous
FAQ
Next
Projects
About Google
Google Products
Privacy
Terms