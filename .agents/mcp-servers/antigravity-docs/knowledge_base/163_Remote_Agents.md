# Remote Agents
Source URL: https://antigravity.google/docs/remote-agents/?tab=mobile

Remote AgentsappAntigravity AppFeaturesRemote Agents Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWeb
Features
Work remotely
Remote Agents
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
Remote Agents
Section titled “Remote Agents”

Antigravity Remote Agents run your agent sessions and tools in an isolated, Google-managed cloud environment rather than on your local machine.

Because execution happens in the cloud, Remote Agents keep working on long-running tasks even when you close your browser, put your laptop to sleep, or switch between desktop and mobile devices.

Account or feature	Availability	Notes
Personal Google Accounts	Free, Google AI Plus, Google AI Pro, and Google AI Ultra	Supported on web, desktop App, CLI, and Antigravity Mobile (Android, iOS, iPadOS).
Work accounts	Gemini Team plans and Google Workspace pay-as-you-go (supported regions)	Admin must enable Hosted remote agents (off by default) in Gemini Admin Console. Requires App 2.40.0+, CLI 1.5.28+, web, or Mobile. GitHub repos and OAuth Marketplace plugins (Gmail, Docs, Sheets, Slides, Drive, Calendar) are personal-only.
Not supported	Gemini Enterprise	Use local Antigravity App, CLI, IDE extensions, or Connect over SSH instead.
Cloud Automations	Google AI Pro, Google AI Ultra, eligible Gemini Team, or Workspace pay-as-you-go	Not included on Free or Google AI Plus.
Goal	Section
Start a remote session	Getting started — launch from the web, Antigravity App, Antigravity Mobile, or Antigravity CLI.
Connect repos and files	Projects and resources — attach GitHub repositories, Google Drive files, and local uploads.
Automate setup and store secrets	Environment and credentials — configure setup scripts, /env-setup, Network secrets, and Environment variables.
Load rules, skills, and plugins	Rules and skills and Plugins — use AGENTS.md, repo or uploaded skills, and Marketplace integrations.
Review code, run terminal commands, preview, and browse	Source control, terminal, previews, and browser — commit Git changes, open an interactive terminal, preview web apps, and run browser automation.
Deploy and host live web apps	Deploy and host apps — publish up to 10 no-cost live full-stack apps on Google Cloud Run with .cloud.run domains, Firestore, and Google Sign-In.
Schedule tasks and run agent swarms	Automations and Swarm — run recurring scheduled automations and parallel /swarm teams in the background.
Remote Agents vs. Remote Control
Section titled “Remote Agents vs. Remote Control”

Antigravity provides multiple ways to work with agents remotely depending on where your code and tools live:

Feature	Remote Agents	Remote Control
Execution environment	Isolated, Google-managed cloud environment	Your own desktop workstation or server
Host machine requirement	Runs independently; no local machine needs to stay on	Requires your host machine to remain powered on and online
Workspace and files	Attached Resources (GitHub repositories, Google Drive files, and uploaded files)	Local filesystem folders, local toolchains, and Git worktrees
Best for	Repository tasks, mobile workflows, and background execution while away	Tasks that require local hardware, local dev servers, or uncommitted local checkouts

To connect the Antigravity App directly to your own remote Linux machine over OpenSSH, see Connect over SSH. To open Antigravity’s visual workspace directly from Antigravity CLI over localhost or ssh -L without a cloud relay, see Web UI (agy --hub).

Getting started
Section titled “Getting started”

Start and continue Remote Agents conversations from any desktop or mobile browser at antigravity.google.com, the Antigravity App, Antigravity Mobile on Android, iOS, and iPadOS, or the Antigravity CLI.

Start on the web
Section titled “Start on the web”

Use Remote Agents without installing a local app:

Open antigravity.google.com and sign in with a personal Google Account (any plan) or an eligible work account with Hosted remote agents enabled.
Enter a prompt in the message box to start a quick remote conversation without a project, or click the new-project button next to Projects in the left sidebar to create a project with GitHub repositories, Google Drive files, or uploaded files.

If you also use Remote Control to connect to local machines, use the instance switcher on antigravity.google.com (below Settings in the desktop sidebar, or in the top bar on mobile) to switch between Remote Conversations and your connected host machines.

Start in the app, mobile app, or CLI
Section titled “Start in the app, mobile app, or CLI”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity Mobile
Start and monitor remote agents on mobile
Section titled “Start and monitor remote agents on mobile”

Use Antigravity Mobile on Android 14+ phones, foldables, and tablets and iOS 26+ / iPadOS 26+ to launch Cloud Agent runs, follow live execution and browser frames, preview localhost servers in-app, inspect Review Changes diffs, and approve actions without opening a laptop.

Install Google Antigravity (Get started with Antigravity Mobile) and sign in with an eligible Google Account.
Tap Ask anything, or start a run and confirm Remote is selected in the Devices switcher.
Choose a connected GitHub repository and branch (personal Google Accounts; authorize GitHub with in-app OAuth if needed), or start without a project (No project, or Empty project on Android).
Pick your model, thinking effort (Low, Medium, High, Extra, or Max where supported), and permission preset (Request Review / Request review or Turbo; defaults to Turbo in Settings > Permissions).
(Optional) Attach up to 10 files or photos (up to 8 MiB each; supports text, code, images, and PDFs where enabled; excludes audio, video, and archives), then tap Send.
Switch apps freely—Antigravity keeps running in the cloud sandbox and sends private lock-screen alerts (Needs you and Finished runs) when input is needed or the run completes.

Mobile cloud notes

Resources and standalone runs: Creating projects from GitHub repositories (From GitHub repo…, on personal Google Accounts), launching standalone runs without a project, continuing existing remote projects, and managing Remote plugins / Remote Plugins all work directly on mobile; uploading persistent project files and using the Google Drive file picker are configured on the desktop App or web.
Orchestrator: Standard frontier models, thinking effort levels, and plan-eligible preset Orchestrator variants work on Remote Agents; custom Orchestrator planner and effort selection is available on local and Remote Control sessions.

For side-by-side comparisons of Remote Agents and Remote Control on mobile, see Mobile workflows and UI.

Finding archived conversations

In the Antigravity App and on the web, open the sidebar display menu and select Archived Only to view conversations you’ve archived (on Antigravity Mobile, open View options and select Archived).

Projects and resources
Section titled “Projects and resources”

While local projects mount folders from your workstation, projects in Remote Agents attach external context under Resources:

GitHub (personal Google Accounts): Authorize GitHub with OAuth and select one or more repositories to attach (not available on Gemini Team or Google Workspace pay-as-you-go accounts). Conversations clone and mount your connected repositories into the cloud workspace automatically. All private repositories within the same project must belong to the same GitHub user or organization owner; to work with private repositories from multiple owners, create a separate project for each owner.
Google Drive: Attach files or folders from Google Drive (such as Google Docs, Sheets, Slides, PDFs, or folders). The agent reads attached Drive files on demand during conversations.
Uploaded files: Upload local files from your device (up to 8 MiB per file, 50 files and 100 MiB per project, and 2 GiB total across your account), including source code, text and data files, images, PDFs, and .zip archives. Uploaded files persist across conversations in the project and are available to the agent at /home/antigravity/upload. Inline files and images attached directly to a remote conversation prompt are also limited to 8 MiB per file (checked before upload; voice recordings are exempt).
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Attach or remove resources when creating a project in the Antigravity App or on the web, or at any time under Project Settings > Resources by clicking Add Resource.

To reorganize existing remote conversations in the Antigravity App, open a conversation’s menu and select Move to Project—or drag and drop the conversation in the sidebar—to move it to another remote project, create a project (New Project…), or return it to standalone (Remove from Project).

Environment and credentials
Section titled “Environment and credentials”
Setup scripts and /env-setup
Section titled “Setup scripts and /env-setup”

Each new remote conversation starts in a fresh environment. To install your project’s packages, runtimes, and build tools automatically in every new conversation, configure a setup script in one of two ways:

Repository setup (.agents/environment.json): Recommended for GitHub repositories shared with collaborators. Define an install command ({"install": "<command>"})—and an optional terminals array ([{"name": "<tab>", "command": "<command>"}]) for dev servers or watchers that should start automatically in background terminals after install—in <repo>/.agents/environment.json.
Project setup script: A bash script saved to your project under Project Settings > Environment > Setup script (or under the Setup Script step when creating or editing a project with /projects in the Antigravity CLI). It runs at /home/antigravity/env-setup.sh after any repository .agents/environment.json commands.

Run /env-setup in any remote chat to have the agent inspect your attached repositories, uploaded files, or Google Drive files, verify the install commands, and save either .agents/environment.json (opening a pull request) or your project setup script interactively.

Caution

Don’t hardcode secrets, API keys, or tokens in .agents/environment.json or in your project setup script. Use Network secrets or Environment variables below instead.

Network secrets and environment variables
Section titled “Network secrets and environment variables”

Store credentials globally (applied across all remote projects) or per project (inheriting global entries while letting you override them for a specific project):

Network secrets: Never exposed inside your remote environment. The proxy injects the secret only on outbound HTTP requests to the allowed hosts you specify (using a Bearer token, custom header, Basic auth, cookie, or query parameter). Use network secrets for API keys and tokens whenever possible.
Environment variables: Available directly inside your remote environment as shell environment variables (KEY=VALUE). Code and commands running in the environment can read these values.
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Configure global credentials under Settings > Environments or per-project credentials under Project Settings > Environment in the Antigravity App or on antigravity.google.com. Click + Add secret to add a network secret or + Add variable to add environment variables (with .env paste support).

Rules and skills
Section titled “Rules and skills”

Remote Agents automatically load customization files inside the remote environment:

Rules: AGENTS.md and GEMINI.md files in attached repositories and in your persistent ~/.gemini directory load automatically into every remote conversation.
Repository skills: Skills committed under .agents/skills in attached repositories are available in remote conversations.
Personal skills: Upload your own skill folders (each containing a SKILL.md file, up to 2 MiB and 100 files) from Plugins > Skills using the + (Add Skill) button. Uploaded personal skills are stored with your account and available across your remote conversations.
Source control, terminal, previews, and browser
Section titled “Source control, terminal, previews, and browser”

In the Antigravity App and on desktop browsers at antigravity.google.com, use the Overview panel on the right (and the side panel) to open Review, Files, Terminal, and Plugins, preview apps, and watch the remote browser.

Git source control
Section titled “Git source control”

In projects connected to GitHub repositories, inspect Git status and diffs, stage or unstage files, discard changes, commit, and push directly from the Review Changes pane (Review in the Overview panel) in the Antigravity App and on antigravity.google.com.

Interactive terminal
Section titled “Interactive terminal”

Once a remote conversation’s environment is running, click Terminal in the Overview panel on the right (or click + > Terminal once the side panel is open) in the Antigravity App or on antigravity.google.com to launch an interactive shell inside the cloud environment. You can run commands, inspect files, or interact with background dev servers started by .agents/environment.json terminals directly alongside the agent.

In Antigravity CLI --remote-agent sessions, press ! on an empty prompt to enter bash mode and run shell commands in a fresh remote terminal with streamed output and cancellation (send one message first so the remote environment has started).

Previews
Section titled “Previews”
Live app previews (desktop web and mobile): When an agent starts a web server on a localhost port inside the cloud environment, preview the running web app directly in a desktop browser at antigravity.google.com or tap http://localhost:<port> in Antigravity Mobile to open an isolated in-app preview (HTTP requests; WebSockets and SSE are not supported on mobile).
Interactive HTML previews (App, web, and mobile): Remote Agents render interactive HTML artifacts and visual previews directly in the conversation and artifact pane.
Live cloud hosting (Antigravity Apps): Connect Google Cloud: Antigravity Apps to publish full-stack web apps directly to Google Cloud Run with up to 10 no-cost live apps per Google Cloud Starter Tier project and .cloud.run domains. See Antigravity Apps.
Browser use
Section titled “Browser use”

Remote Agents include a built-in browser agent that runs inside the cloud environment so the agent can open web pages, interact with running apps, inspect console and network activity, and verify visual changes as part of a task. In the Antigravity App, on desktop browsers at antigravity.google.com, and in Antigravity Mobile (Watch live on running browser subagent cards), you can watch the remote browser live as the agent navigates and tests pages. See Browser use for general browser agent capabilities.

(Source control UI, interactive terminal tabs, previews, and live browser view aren’t displayed in the Antigravity CLI; use ! bash mode to run shell commands in the remote environment from the CLI.)

Plugins
Section titled “Plugins”

While project Resources attach specific repositories and files to your workspace, plugins let the agent interact directly with external services—such as creating GitHub pull requests, searching Drive, or connecting to partner tools.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity Mobile

Open Settings > Manage plugins (Android) or Settings > Plugins (iOS and iPadOS) to browse supported integrations under Remote plugins / Remote Plugins and authorize OAuth plugins in-app (on personal Google Accounts).

Newly added plugins take effect in new conversations. Your OAuth credentials are encrypted at rest and supplied securely when the agent makes requests to authorized services. OAuth Marketplace plugins (including GitHub, Gmail, Google Docs, Sheets, Slides, Drive, and Calendar) and third-party Marketplace plugins require a personal Google Account and aren’t available on Gemini Team or Google Workspace pay-as-you-go accounts; Google Cloud: Antigravity Apps requires a Google AI Pro or Google AI Ultra personal plan.

Automations and Swarm
Section titled “Automations and Swarm”
Scheduled Automations: Run recurring cloud prompts even when your computer is offline. Manage schedules in Automations or run /automation in chat (authorize in the App with a browser sign-in prompt). Requires Google AI Pro, Google AI Ultra, an eligible Gemini Team plan, or Google Workspace pay-as-you-go; downgraded accounts can still view, pause, and delete existing schedules.
Swarm (/swarm): Run /swarm to split a task across parallel agents on a shared cloud message board. Monitor progress in the Swarm panel (Open the Swarm UI) on App and web, or use /swarm board and the active-items swarm tray in CLI --remote-agent sessions (background polling reads updates without waking stopped environments).
Permissions and settings
Section titled “Permissions and settings”

Remote Agents use their own permission settings separately from your local machine. Unless you change it, the default permission preset for Remote Agents is Always proceed (Turbo), which runs commands inside the isolated cloud environment without asking for approval.

Available permission presets:

Request Review (“Run commands in sandbox; ask before sensitive operations.”): Runs commands in the cloud sandbox and asks for confirmation before sensitive operations.
Always proceed (Turbo) (“Run all commands without restrictions.”): Runs all commands without asking.

Note

In the Antigravity App’s Remote dropdown (Settings > Permissions), the sandboxed preset still appears as Default until remote dropdown labels finish syncing, and selecting Request review there resolves to the same sandboxed preset.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity Mobile
Default Remote permissions: Open Settings > Permissions on Android, iOS, or iPadOS (shown for accounts with Remote Agents access) to set the default preset for new Remote conversations (Request review / Request Review or Turbo; defaults to Turbo).
Per-conversation presets: Override the preset directly from the mobile composer before sending (with your saved default badged From settings).
Current limitations
Section titled “Current limitations”
Auto permission preset: The Auto permission preset (and auto execution mode in the CLI) isn’t available on Remote Agents yet.
Antigravity CLI
Section titled “Antigravity CLI”

The following CLI features aren’t available in --remote-agent sessions yet:

Print mode (--print) and --conversation-path
GEMINI_API_KEY authentication (Google Account sign-in is required)
/diff, /fork, /rewind, and /btw
Live voice mode (/voice live); voice dictation with /voice, /voice dictate, and /record is supported
Sending messages to subagents with @ (referencing files in the cloud environment with @ and past remote conversations with @conversation: is supported)
MCP servers, plugins, and agent skills installed only on your local machine (repository AGENTS.md, GEMINI.md, .agents/skills, and uploaded personal skills are supported)

If you run an unsupported slash command, the CLI reports that it isn’t available in remote agent sessions.

Troubleshooting
Section titled “Troubleshooting”
Symptom	Fix
Remote Agents option missing or won’t start	Verify your account, plan, and client version meet availability requirements. For work accounts, confirm Hosted remote agents is enabled in Gemini Admin Console and pay-as-you-go is active. In CLI, run /help, then sign out (/logout) and back in to refresh permissions (the CLI warns automatically).
Project Not Found warning (CLI)	No project matches --project, so the CLI falls back to this machine’s default project. Run /projects to list valid names and IDs.
is a local conversation warning (CLI)	The --conversation ID belongs to a local conversation. Launch agy without --remote-agent to resume it.
@ suggests sending a message first (CLI)	A remote environment starts with your first message. Send one message, then use @ to reference cloud files.
Not available in remote agent sessions. (CLI)	The command isn’t supported in --remote-agent sessions yet. See Current limitations.
Next steps
Section titled “Next steps”

Explore related documentation and guides:

Antigravity Apps: Build, deploy, and host up to 10 no-cost live full-stack web apps on Google Cloud Run directly from Remote Agents.
Connect over SSH: Open a remote Linux machine directly in an Antigravity App window over OpenSSH.
Web UI (agy --hub): Serve Antigravity’s visual workspace directly from Antigravity CLI over localhost or ssh -L with no cloud relay.
Remote Control: Connect to and control local Antigravity App and CLI sessions running on your own machines.
Projects: Learn how projects organize workspaces, scoped settings, and conversations.
Plugins: Configure plugins and external integrations across Antigravity surfaces.
Permissions and security: Configure permission presets and fine-grained tool access rules.
Previous
Connect over SSH
Next
Skills
About Google
Google products
Privacy
Terms