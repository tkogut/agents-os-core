# Getting startedInstall and launch your first agent→
Source URL: https://antigravity.google/docs/getting-started

Get startedappAntigravity AppGet startedGet started Antigravity App Get startedAntigravity App
Get started
Start here
Quickstart
Copy Markdown
Get started
Section titled “Get started”

Welcome to Google Antigravity! Follow the instructions in this guide to get started on your preferred surface.

Using a @yourcompany.com Google Workspace or work account? See Google Workspace onboarding or Enterprise setup.

Setup
Section titled “Setup”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity Web
Web
Antigravity CLI
CLI
For IDEs
IDEs
Antigravity SDK
SDK

Download the Google Antigravity installer for your operating system (or view all builds at antigravity.google/download):

macOS
Windows
Linux
Googlebook
Web
v2.43.1
.deb
(Debian / Ubuntu)
.AppImage
(Other distros)
.tar.gz
(Archive)
Download .deb (x64)
Download .deb (ARM64)

Installs Antigravity App (antigravity-app) and configures automatic APT updates on Debian, Ubuntu, and ChromeOS.

Or install via APT repository in terminal

Requirements: Linux (glibc >= 2.28, glibcxx >= 3.4.25) or ChromeOS (setup guide)

Installing on ChromeOS (Chromebooks) 
Link to section
Upgrading from an older Linux install 
Link to section

Launch Google Antigravity from your applications launcher or menu (on Linux, look for Antigravity App or run antigravity-app in a terminal).

Sign in and choose your workspace setup:

Personal Google Accounts: Sign in through your browser, select what best describes your work (Software Engineering, Knowledge Work, Data & Analytics, Science, Design, or Other—or click Skip for Software Engineering), and confirm Terms & Data Use.
Business, Google Workspace, and Gemini Enterprise: Click Continue with Google (or Use enterprise SSO (Workforce Identity Federation)) during sign-in and confirm your plan on Select plan, or choose Use a Google Cloud project ID. See Google Workspace accounts.

Role setting	What it configures
Initial layout	Knowledge Work (Knowledge Work, Science, Design, Other; see Knowledge Work guide) or Software Engineering (Software Engineering, Data & Analytics). Change anytime in Settings > General > Interface Layout.
Starter prompts	Shows up to 3 dismissible prompts on Home. Clicking one installs its Marketplace plugin on demand and prefills an editable prompt (connected apps prompt for sign-in on first run).
Import setup	Choosing Software Engineering offers to import MCP servers, skills, rules, and instructions from Claude Code, Codex, Cursor, and Gemini CLI.

Start a project
Section titled “Start a project”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity Web
Web
Antigravity CLI
CLI
For IDEs
IDEs
Antigravity SDK
SDK

Agents operate within Projects, which define the repository boundaries, file scopes, and security permissions for your workspaces.

Click the New Project icon (folder with a plus sign) in the left sidebar.

Click Add Folder to select one or more local Git repositories or working directories.

Click Create.

Type your instruction in the prompt input (for example: Add unit tests for the authentication handlers) and press ENTER.

Choose a Mode in the setup modal to boot up your agent (in the Software Engineering interface layout):

Local mode: The agent operates directly in your active folders.
New worktree mode: The agent operates in an isolated Git worktree.

In the Knowledge Work interface layout, conversations run directly in your project’s folders without prompting for a Git worktree—or you can start chatting directly from Home without creating a project first.

Shortcuts and commands
Section titled “Shortcuts and commands”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity Web
Web
Antigravity CLI
CLI
For IDEs
IDEs
Antigravity SDK
SDK
Navigation shortcuts
Section titled “Navigation shortcuts”
macOS
Windows / Linux
Action	Shortcut	Description
Conversation picker	CTRL + K	Search past conversations by title or full text and switch to one
File search	CTRL + P	Search files in the current project by name and open one
Commands	CTRL + SHIFT + P	Search and run app commands
Find	CTRL + F	Find text in the current conversation or open file
Focus input	CTRL + L	Jump cursor focus directly into the message box
New conversation	CTRL + N	Start a fresh autonomous agent session
Previous or next conversation	ALT + ↑ / ↓	Move to the previous or next conversation in the sidebar

For more about searching conversations, files, and commands, see Search and command palette.

Core slash commands
Section titled “Core slash commands”
Command	Description
/goal	Runs the task autonomously until completion without pausing for intermediate input.
/grill-me	Prompts the agent to interview you about requirements before beginning implementation.
/schedule	Runs an instruction as a one-time delayed task or recurring cron schedule.
/browser	Delegates live UI testing, screenshots, and web inspection to the browser subagent (built-in browser on eligible App accounts, or Google Chrome).
/plugin	Manages installed Marketplace plugins or creates and configures custom plugin bundles.
Additional resources
Section titled “Additional resources”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity Web
Web
Antigravity CLI
CLI
For IDEs
IDEs
Antigravity SDK
SDK
LEARN
Learn with Antigravity

AI engineering fundamentals and hands-on build guides with runnable prompts.

CORE
Features guide

Autonomous subagents, visual artifacts, and tool integrations.

SECURITY
Permissions

Local security boundaries, sandboxing, and execution gates.

MODELS
Choose a model

Reasoning effort levels, thinking budgets, and supported frontier models.

Explore by use case

Jump from setup into end-to-end engineering, research, and team workflows across Antigravity App, Mobile, Web, CLI, IDE, and SDK.

All 21 use cases
→
Previous
Overview
Next
Authenticate
About Google
Google products
Privacy
Terms