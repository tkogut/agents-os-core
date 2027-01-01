# CLI features
Source URL: https://antigravity.google/docs/features?tab=cli

Feature overviewappAntigravity AppFeaturesFeature overview Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWeb
Features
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
Antigravity features
Section titled “Antigravity features”

The Antigravity App, Antigravity Mobile, Antigravity Web, Antigravity CLI, and IDE extensions run on the same agent harness, so core capabilities carry across surfaces. Use the table below to jump straight to a surface section or open its primary guides.

Surface	Highlights	Key guides
Shared across surfaces	Projects, forking, permissions and sandbox, Orchestrator, subagents, Dynamic Workflows, browser use, voice transcription, Remote Control, Remote Agents, plugins, and app hosting.	Projects, Permissions, Slash commands, Plugins
Antigravity App	Desktop workspace with Knowledge Work layouts, SSH hosts, side panels, split view, built-in browser, PDF viewer, notebooks, VCS review, voice mode, MCP Apps, and automations.	App panels and split view, Review changes, Voice mode, SSH
Antigravity Mobile	Native Android 14+, iOS 26+, and iPadOS 26+ dashboard for Remote Agents and Remote Control with two-pane split view, push triage, and live browser streaming.	Mobile overview, Mobile workflows
Antigravity CLI	Terminal UI (agy), Agent View and shared server, /diff, headless mode (agy -p), browser web UI (agy --hub), and settings.json.	CLI reference, Agent View, Headless mode, Browser web UI
IDE extensions and Antigravity IDE	Agent panel and inline diff review in VS Code, Visual Studio, Eclipse, JetBrains, Android Studio, Zed, and Xcode, plus standalone Antigravity IDE Tab completion.	IDE extensions, Agent side panel, Tab completion
Shared features across surfaces
Section titled “Shared features across surfaces”

These core capabilities work across the Antigravity App, Antigravity Mobile, Antigravity Web, and Antigravity CLI.

Capability	What you can do	Guide
Projects	Group folders with scoped permissions and Git worktrees (App), launch remote repos or paired worktrees (Mobile), or scope CLI sessions with --project and default-cli-project.	Projects
Fork conversations	Branch a thread from the latest response or an earlier turn in the App or CLI (/fork) without altering the original conversation.	Fork conversations
Secure by default	Limit file access to project folders with approvals, OS terminal sandboxing (App Auto preset; CLI --sandbox or auto mode), Restricted Mode for untrusted repos, and redacted mobile push alerts.	Permissions, Terminal sandbox, Workspace trust
Orchestrator	Pair a planner model with a faster executor (Gemini Helium default; Gemini Hydrogen fallback) in the model selector or /model, with customizable local roles on eligible paid and business plans.	Orchestrator
Subagents	Delegate parallel tasks to clean-context child agents. Track them in App Overview > Subagents, Mobile’s status pill, or CLI /agents (ALT + J jumps to approvals; CTRL + K approves inline).	Subagents
Browser subagent	Automate navigation, console and network inspection, and visual checks in the App’s built-in browser (parallel tabs and handoff), Mobile Remote Control streaming, or local Chrome 144+ with /browser.	Browser use
Artifacts and review	Review implementation plans, walkthroughs, screenshots, code diffs, and interactive widgets at milestones.	Artifacts, Review changes
Slash commands	Type / for structured and multi-agent workflows: /plan, /grill-me, /goal, /swarm, /teamwork, /boost, /automation, and /schedule.	Slash commands
Mentions and quoting	Type @ to attach files, folders, rules, past threads, or CLI @<subagent> targets, or select text in App and Mobile to Quote it into your prompt.	Mentions and quoting
Deploy and host apps	Host full-stack web apps on Google Cloud Run from Remote Agents (personal Google AI Pro and Ultra), with up to 10 no-cost Starter Tier apps, .cloud.run domains, Firestore, and Firebase Auth.	Deploy and host apps
Dynamic Workflows
Section titled “Dynamic Workflows”

Run /run-workflow <task> to have the agent write a short Python script that orchestrates many agents, such as one reviewer per changed file or a test-then-fix pipeline. Approve the script, follow its phases and agents live, and save it to reuse later. See Dynamic Workflows.

Voice transcription
Section titled “Voice transcription”

Dictate prompts and inline feedback using natural speech. Select your surface below; your choice applies across the docs.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity CLI
Start dictation: Run /voice dictate or /record, or press F5, to transcribe into the prompt box before sending.
Two-way speech: Run /voice live or press F6 for voice mode.
Over SSH and availability: Run agy mic-serve locally to stream audio over SSH. CLI dictation is not available on business or enterprise accounts.

See voice dictation in the CLI.

Remote work and extensibility
Section titled “Remote work and extensibility”

Connect remote machines and extend agent behavior with reusable configuration primitives and plugins:

Remote Control
Steer local App and CLI sessions (--remote-control, agy remote-control start) from Mobile or any browser.
Remote Agents
Run Google-managed remote sessions with GitHub, Drive, /env-setup, secrets, and previews (not on Gemini Enterprise).
Skills
Package reusable SKILL.md instruction folders loaded on demand for specific tasks.
Rules
Apply persistent coding standards and architectural constraints across every conversation.
Lifecycle hooks
Run JSON-configured shell scripts before tool calls, after responses, or at stop points.
MCP servers and MCP Apps
Connect local tools, databases, and APIs with the Model Context Protocol (MCP), or render interactive HTML views.
Plugins and Marketplace
Install namespaced bundles of skills, agents, rules, MCP servers, and hooks (/plugin).
Config paths and precedence
See where Antigravity discovers customizations and which scope wins.

Also see Marketplace, Build plugins, Build MCP servers, MCP Apps, Sidecars, and Custom themes (/theme).

Antigravity App features
Section titled “Antigravity App features”

These capabilities are specific to the desktop Antigravity App.

Capability	What it does	Guide
Knowledge Work layouts	Switch between Knowledge Work (documents, artifacts, folder outputs) and Software Engineering (worktrees, diffs, terminals, subagents) in Settings > General > Interface Layout (personal Google Accounts).	Knowledge Work, Interface layout
Conversations outside of projects	Start one-off threads in a local scratch folder with their own settings and permissions plus inherited global permissions.	—
Connect over SSH	Open 64-bit Linux hosts in (SSH: <host>) windows using ~/.ssh/config, keys, and ProxyJump; agents keep running after you close the window until you run Stop SSH Server….	Connect over SSH
Search and command palette	Press CMD + K (macOS) or CTRL + K (Windows and Linux) to search threads in full text, find files, run commands, and switch projects.	Search
App panels and split view	Open outputs as side-panel tabs, jump from Overview, maximize with a floating composer pill, or split panes (Split Right / Split Down).	App panels
MCP Apps	Render SEP-1865 interactive HTML views inline, in the side panel, full-page from the sidebar, or as custom file viewers inside a strict CSP iframe.	MCP Apps
Voice mode	Click Start Voice mode in an empty message box for a two-way Gemini Live conversation with voice approvals for non-destructive prompts and optional spoken updates.	Voice mode
Automations	Schedule recurring prompts across projects in App and Web (Flash Lite, Flash, or Pro; timing spread up to 10%, max 15 minutes; Run Now or Create with Prompt). Use /schedule for single-thread timers.	Automations
Jupyter notebooks	Inspect .ipynb Markdown, syntax-highlighted code cells, execution counts, and inline outputs; toggle Preview / Raw and comment on cells.	Jupyter notebooks
VCS review panel	Open Review () in Overview to compare Uncommitted, Branch, and Agent Edits, stage or discard files, Commit, Amend, Push, and comment on diff lines.	Review changes
Left sidebar and conversation navigation
Section titled “Left sidebar and conversation navigation”
Left sidebar: Groups threads by status, pins workspaces and conversations, includes inline Plugins, and offers Customize Sidebar (Auto Pin, sorting, activity filters, Pull Requests badges). Reorder a focused row with OPTION + SHIFT + ↑ / ↓ (macOS) or ALT + SHIFT + ↑ / ↓ (Windows and Linux).
Conversation navigator: Multi-turn threads display a navigator rail with AI-generated chapter titles and a Scroll to Top button.
Conversation-only revert: Revert to an earlier turn while keeping your workspace file edits intact.
Prompt deep links: Open the App with a pre-filled prompt using antigravity://open?prompt=<text>.
Built-in browser
Section titled “Built-in browser”

Preview a running app or read documentation beside chat, and point the agent directly to page content.

Open and navigate: Click chat links or + > Browser (include http:// for local servers like http://localhost:3000). Use toolbar buttons for navigation, Downloads, Add screenshot to conversation, Open in external browser, Save Image, and per-site certificates and cookies.
Separate sign-in profile: Cookies stay scoped per Antigravity account, separate from Chrome; configure defaults and actuation rules in Settings > Browser.
macOS
Windows / Linux
Action	Shortcut
Open link in background tab	CTRL + click (or middle-click)
Open link in foreground tab	CTRL + SHIFT + click
Open link in external browser	SHIFT + click
New blank browser tab	CTRL + T
Find in page	CTRL + F
Comment / Quote selected text	C / CTRL + L

Eligible personal, Workspace pay-as-you-go, Gemini Team, Gemini Enterprise (with Browser access enabled), and Google Cloud pay-as-you-go accounts also drive built-in browser tabs directly with /browser; other Workspace accounts connect /browser to local Chrome. See Browser use.

PDF viewer
Section titled “PDF viewer”

Open local PDFs from chat or + > Open File (web PDFs open in the built-in browser).

Navigate and search: Use the bottom toolbar for thumbnails, pages, zoom, and fit modes, and More actions to search, download, or copy the path.
Comment or quote: Select text and choose Comment (C) or Quote (CMD + L on macOS, CTRL + L on Windows and Linux).
Integrated terminal
Section titled “Integrated terminal”

Open a side-panel terminal from + > Terminal, or toggle it with CMD + J (macOS) or CTRL + J (Windows and Linux).

Antigravity Mobile features
Section titled “Antigravity Mobile features”

Native Android 14+, iOS 26+, and iPadOS 26+ apps bring Remote Agents and Remote Control to phones, foldables, tablets, and iPad:

Dashboard and push triage: Group runs by Status (Pinned, Unread, Running, Idle) or Project, filter with View options (Needs you, Archived), scope by device, and get lock-screen-redacted Needs you and Finished runs push alerts.
Adaptive split view: Unfolded Android foldables (600dp+), Android tablets, unfolded iPhone Duo, and iPad pair active turns on the left with Review Changes diffs, artifacts, PDFs, or HTML embeds on the right.
Live browser streaming and localhost previews: Watch browser subagents live (with Take control / Hand back on Remote Control) and open http://localhost:<port> links in isolated previews.
Native OS integrations: Android supports inline notification Reply, Android Bubbles, New run and Voice run Quick Settings tiles, Share sheet / Ask Antigravity, and dictation. iOS and iPadOS add redacted push alerts, Universal Links (/r/, /remote/), antigravity:// deep links, dictation, and inline PDFKit and video viewers.
Android
iOS and iPadOS
Android

Explore Antigravity Mobile overview and Mobile workflows and UI.

Antigravity CLI features
Section titled “Antigravity CLI features”

Run agy for interactive terminal coding, parallel session triage, CI scripting, and local web workspaces:

Terminal UI and commands
Use /resume, /rewind, /model, /context, /tasks, /usage, and /keybindings in the terminal.
Agent View and shared server
Triage parallel runs with agy agentview, backed by a persistent agy server and /detach.
Diff viewer (/diff)
Review workspace changes, commits, and per-turn edits, and attach line comments.
Headless mode
Script single-shot runs and CI pipelines with agy -p (--print or --prompt).
Browser web UI (agy --hub)
Serve the visual workspace locally on port 4400 (--hub-port) over Linux, WSL, containers, or ssh -L.
CLI settings and status line
Set allow and deny rules in ~/.gemini/antigravity-cli/settings.json and pipe live JSON state.

Also see CLI best practices, prompting, conversations, CLI artifacts, Vim editor mode, execution modes, status lines, custom window titles, and Agent Client Protocol (ACP) (agy acp).

IDE extensions and Antigravity IDE features
Section titled “IDE extensions and Antigravity IDE features”

IDE extensions embed Antigravity inside VS Code, Visual Studio, Eclipse, and (using Agent Client Protocol (ACP)) JetBrains IDEs, Android Studio, Zed, and Xcode. Standalone Antigravity IDE bundles the VS Code extension and Tab completion for individual accounts; enterprise accounts use the App, CLI, or IDE extensions.

Editor agent side panel
Chat beside your code and attach selections or @terminal output in VS Code, Visual Studio, Eclipse, and Antigravity IDE.
Review changes in the editor
Accept or reject inline edits change by change and leave comments directly in the editor gutter.
Tab completion
Inline Supercomplete and Tab-to-Jump navigation in the standalone Antigravity IDE.
IDE extensions setup
Install Antigravity in your editor and configure individual or enterprise sign-in.
Next steps
Section titled “Next steps”
Get started: Install Antigravity and run your first task.
Choose a surface: Compare when to use the App, Mobile, CLI, IDE extensions, or Remote Agents.
Slash commands: Browse planning, review, automation, and multi-agent commands.
Keyboard shortcuts cheatsheet: Look up shortcuts across the App, CLI, and IDE extensions.
Next
Projects
About Google
Google products
Privacy
Terms