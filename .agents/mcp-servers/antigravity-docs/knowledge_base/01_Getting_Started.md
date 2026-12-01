# Getting Started
Source URL: https://antigravity.google/docs/getting-started

Get started2-0Antigravity AppGet StartedGet started Antigravity App Get StartedAntigravity App
Get Started
Start here
Quickstart
Markdown
Get started
Section titled “Get started”

Welcome to Google Antigravity! Follow the instructions in this guide to get started on your preferred surface.

Choose your surface
Section titled “Choose your surface”
v2.5+
Antigravity App
Desktop application
agy · v1.2+
Antigravity CLI
Terminal client
7 IDEs
For IDEs
Editor extensions
Python
Antigravity SDK
Programmatic runtime
Download and install
Section titled “Download and install”
Antigravity App
Antigravity CLI
For IDEs
Antigravity SDK

Download the Google Antigravity installer for your operating system (or view all builds at antigravity.google/download):

macOS
macOS 13 (Ventura) or later (Apple Silicon or 64-bit Intel)
Download for Apple Silicon
Download for Intel

Open the downloaded Antigravity.dmg disk image and drag Antigravity into your Applications folder. If you are upgrading an existing installation, select Replace when prompted instead of Keep Both.

Windows
Windows 10 (64-bit) or Windows 11
Download for x64
Download for ARM64

Run the downloaded .exe installer and follow the guided setup wizard.

Linux
glibc >= 2.28, glibcxx >= 3.4.25 (Ubuntu 20+, Debian 10+, Fedora 36+, RHEL 8+)
Download for x64
Download for ARM64

Extract the archive with tar -xzf Antigravity.tar.gz and launch ./Antigravity.

Googlebook
Googlebook OS (pre-installed on Googlebooks; update or reinstall via Google Play)
Get it on Google Play

Google Antigravity comes pre-installed on Googlebooks. Open Google Play to install updates or reinstall the application.

Launch Google Antigravity from your applications launcher or menu.

Sign in and choose how you want to set up your workspace:

Personal Google Accounts (v2.30.0+): After signing in through your browser, Antigravity asks what best describes your work—Software Engineering, Knowledge Work, Data & Analytics, Science, Design, or Other (click Skip to start with the default Software Engineering setup):

Your selection sets the initial interface layout (Knowledge Work for Knowledge Work, Science, Design, and Other; Software Engineering for Software Engineering and Data & Analytics) and surfaces up to three dismissible starter prompts above the Home message box after you confirm the Terms & Data Use notice:

No plugins are installed when you pick a role—clicking a starter prompt installs its paired Marketplace plugin in the background if needed, prefills @<Plugin> and the prompt without sending it, and selects the first <...> placeholder so you can edit it first (connected services such as Google Calendar, Drive, Slides, or Figma prompt you to sign in when you run the prompt). Selecting Software Engineering also includes Bring over my setup from other Agentic Developer Tools to import MCP servers, skills, rules, and instructions from Claude Code, Codex, Cursor, and Gemini CLI. You can dismiss any suggestion or switch layouts anytime in Settings > General > Interface Layout.

Gemini Enterprise & Google Cloud accounts: Choose Use Business Account during sign-in and select your assigned license and Google Cloud project, or pay as you go with your own project. Using a Google Workspace account? Refer to Google Workspace accounts.

Start a project
Section titled “Start a project”
Antigravity App
Antigravity CLI
For IDEs
Antigravity SDK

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
Antigravity CLI
For IDEs
Antigravity SDK
Navigation shortcuts
Section titled “Navigation shortcuts”
Cards
Table
Action	macOS	Windows / Linux	Description

For more about searching conversations, files, and commands, see Search and command palette.

Core slash commands
Section titled “Core slash commands”
Command	Description
/goal	Runs the task autonomously until completion without pausing for intermediate input.
/grill-me	Prompts the agent to interview you about requirements before beginning implementation.
/schedule	Runs an instruction as a one-time delayed task or recurring cron schedule.
/browser	Delegates live UI testing, screenshots, and web inspection to the browser subagent (built-in browser on personal accounts v2.30.0+, or Google Chrome).
/plugin	Manages installed Marketplace plugins or creates and configures custom plugin bundles.
Additional resources
Section titled “Additional resources”
Antigravity App
Antigravity CLI
For IDEs
Antigravity SDK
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

Previous
Overview
Next
Authenticate
About Google
Google Products
Privacy
Terms