# Settings
Source URL: https://antigravity.google/docs/settings

SettingsappAntigravity AppFeaturesSettings Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Security and settings
Settings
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
Settings
Section titled “Settings”

Configure preferences, execution boundaries, command permissions, and tool telemetry across Antigravity surfaces. Choose your surface below: Antigravity App covers the desktop app (macOS, Windows, and Linux), while Antigravity Mobile covers the native Android and iOS / iPadOS apps.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity Web
Web
Antigravity CLI
CLI
Antigravity IDE
IDE
Antigravity AppOpen with CMD/CTRL + , or click Settings at the bottom of the left sidebar
Antigravity App
Accessing settings
Section titled “Accessing settings”

Open the Settings panel in the desktop Antigravity App (macOS, Windows, and Linux) using any of the following methods:

Keyboard shortcut: Press CMD + , on macOS or CTRL + , on Windows and Linux from any active view.
Settings search: Type in Search settings in the Settings sidebar, or press OPTION + CMD + , on macOS or CTRL + ALT + , on Windows and Linux to jump directly to a setting. Matching settings also appear in the command palette.
Sidebar navigation: Click Settings at the bottom of the left sidebar.
Project settings: Click the gear icon next to a specific project.

Note

If you have an active project open, clicking Settings opens that project’s settings by default. Otherwise, it opens global settings. To install or manage plugins, MCP servers, skills, rules, and custom agents, open Plugins (labeled Customizations in earlier 2.x releases) in the left sidebar instead of Settings.

Settings areas
Section titled “Settings areas”

Global settings in the Antigravity App are grouped into three sidebar sections—Preferences, Agent, and System—along with Account and Give Feedback at the bottom of the sidebar and per-project overrides for individual workspaces. Switch tabs below and select any region to highlight what it controls:

General
Appearance
Permissions
Browser
Environments

General settings cover Search settings in the sidebar, Knowledge Work vs. Software Engineering interface layouts, composer send shortcuts, and desktop application controls.

Inspect UI regions
Select a feature to highlight
Search and sidebar
Search across settings or jump to Preferences, Agent (Models, Usage, Permissions, Browser), and System.
Settings areas
Interface layout
Switch between the simplified Knowledge Work layout and the full Software Engineering interface.
Interface layout
Input box
Configure queued messages and choose Enter or Cmd/Ctrl + Enter to send.
Common settings
Account and feedback
Switch plans, hide name and email, toggle telemetry, or send feedback.
Data collection
Preferences
Section titled “Preferences”
Page	Controls
General	Knowledge Work / Software Engineering interface layouts (personal accounts), Agent Behavior (Plan Review Policy; see Plan review policy), Input Box (Queued messages, Send message shortcut), and Application (Prevent sleep, Keep in menu bar, Automatic check for updates).
Appearance	Language (display language), Conversation steps, Theme (system, light, dark), Contrast, Font, Font size, built-in or custom themes (/theme), and Advanced Settings (context and quota indicator under Chat Layout, Screen reader mode under Accessibility).
Voice	Voice mode voice, microphone, volume, and dictation preferences (Voice mode).
Keyboard Shortcuts	View and customize app keyboard shortcuts.
Notifications	Enable notifications for agent, Enable sounds for agent, and alert Volume.
Agent
Section titled “Agent”
Page	Controls
Models (split from Models & Usage in v2.43.0+)	Default Orchestrator Model / Executor Model thinking levels under Orchestrator Settings (Choose a model) and personal Gemini API key under API Keys (personal accounts; BYOK guide).
Usage	Plan details, model quota, and AI credit overages (Plans and quotas).
Permissions	Global Permission preset (Request Review [default], Auto, or Turbo), Tool permissions, and Network access rules (Agent permissions). Override per conversation in the composer picker and select From settings to reset.
Browser	Built-in Browser (Open links in, Download location, Browsing history / Browsing data) and Browser Subagent (Browser JavaScript execution policy, Browser actuation rules; Browser use).

Enterprise and managed accounts

Google Cloud console–managed Gemini Enterprise accounts (Settings > AI developer tools) show individual file, terminal, and sandbox settings instead of Permission preset. Google Cloud pay-as-you-go and Gemini Admin Console (capped at org ceiling) use Permission preset.

System
Section titled “System”

Configure remote access, shared environment credentials, and local runtime integrations:

Environments:
Remote Control: Toggle Enable Remote Control, set a Device name, and scan the pairing QR code or click copy link (or Pair a new device on supported work accounts) to steer local sessions from Antigravity Mobile or antigravity.google.com (refer to Remote Control).
Network secrets and Environment variables: Store global credentials for Remote Agents cloud environments.
Windows Subsystem for Linux (WSL) (Windows): Connect the app to an installed WSL distribution or switch back to your local Windows environment.
Account and feedback
Section titled “Account and feedback”

At the bottom of the Settings sidebar:

Account (your profile card): Switch plans or Google Cloud projects, sign out, toggle Hide name and email, and manage telemetry settings.
Give Feedback: Send product feedback and optional server logs directly to the team (or submit /feedback in the message box composer).
Project settings and standalone conversations
Section titled “Project settings and standalone conversations”

Project settings apply exclusively within a single project and can override global defaults:

Folders: Manage the local folders associated with the project. Antigravity detects Git repositories so you can start conversations in Local mode (working directly in the folder) or Worktree mode (creating an isolated Git worktree).
Permissions and agent settings: Override your global Permission preset (Inherit Global, Request Review, Auto, or Turbo) and manage project-scoped tool permissions and environment settings (refer to Agent permissions).
Standalone conversations: Conversations started outside a project run in a local scratch directory and can carry their own per-conversation permission overrides independently of any project.
Common app settings
Section titled “Common app settings”

Use this quick reference to locate frequently adjusted preferences:

Setting	Section	Description
Send message	Preferences > General	Choose whether ENTER or CMD + ENTER (macOS) / CTRL + ENTER (Windows and Linux) sends a message in the composer.
Queued messages	Preferences > General	Choose Queue to hold mid-turn messages until the active turn finishes, or Send Immediately to deliver them after the current tool call.
Prevent sleep and Keep in menu bar	Preferences > General	Keep your computer awake while the app runs and keep Antigravity accessible from the menu bar when all windows are closed.
Language	Preferences > Appearance	Choose System default to match your operating system language or select a specific display language (Display language).
Font, Font size, and Theme	Preferences > Appearance	Choose your interface theme, contrast, font family, and UI font size (12px, 14px, or 16px).
Conversation width, Markdown artifact width, and Screen reader mode	Preferences > Appearance > Advanced Settings	Configure maximum panel width (including Fill) and optimize the interface and terminal output for screen readers.
Enable notifications for agent, Enable sounds for agent, and Volume	Preferences > Notifications	Show system notifications and play audio chimes when your action is needed or the agent finishes.
Permission preset	Agent > Permissions	Choose your global default (Request Review, Auto, or Turbo) and configure Tool permissions and Network access rules.
Enable Remote Control and Device name	System > Environments	Enable remote access from Antigravity Mobile or a browser, name this computer, and open the pairing QR code.
Hide name and email	Account	Hide your name, email address, and profile photo from the greeting, settings, and feedback screens.
Interface layout
Section titled “Interface layout”

When signed in with a personal Google Account, Settings > General > Interface Layout lets you choose between two interface configurations for the Antigravity App:

Knowledge Work: Simplified interface for research, writing, and everyday tasks. Keeps focus on conversation, documents, artifacts, and folder outputs while hiding Git, terminal, and code-diff controls.
Software Engineering: Full interface for coding, developer tools, and managing agents. Exposes Git worktrees and branch controls, inline diffs and change review, integrated terminals, subagent cards, and full customization lists.

During first-launch setup with a personal Google Account, Antigravity picks an initial layout based on the role you select (Knowledge Work for Knowledge Work, Science, Design, and Other; Software Engineering for Software Engineering and Data & Analytics), or starts in Software Engineering if you click Skip. Business and Gemini Enterprise accounts always use the Software Engineering layout, and Interface Layout is not shown in settings.

Switching layouts updates open and new conversations immediately without restarting the app. Both layouts run the exact same agent and support the same models, permission presets, skills, rules, MCP servers, and plugins—switching only changes which controls are shown in the interface:

Area	Software Engineering	Knowledge Work
Projects and folders	Prompts for Local or New worktree mode on Git repos; shows Git branch pickers, GitHub controls, and Open in IDE; forks can target a new worktree.	Runs directly in your project’s folders without worktree or Git branch prompts; hides GitHub and Open in IDE controls; forks stay in the current folder (Fork conversation in this folder).
Conversation and approvals	Keeps expandable Worked for tool groups, inline code diffs, line counts, and subagent cards in the thread; permission prompts include raw command-rule editors.	Shows a live progress line while the agent works that clears once the response finishes, keeping focus on replies and artifacts; permission prompts present plain-language summaries.
Side panel and Overview panel	Overview includes Review, Files, Terminal, and Plugins rows, a Customize Sections menu, and sections for Subagents, Background Tasks, Goals, Documents, Artifacts, Links, Modified Files, and Uploads.	Overview stays hidden until the conversation produces output, omits Review, Terminal, and Customize Sections, labels the Files sidebar tree Folders, and focuses on Documents, Artifacts, Links, Uploads, and Background Tasks.
Plugins (Installed tab)	Lists installed Plugins, Skills & Rules, Custom Agents, and MCP Servers.	Lists installed Plugins only (installed skills, rules, custom agents, and MCP tools remain active in the background; switch to Software Engineering layout to view, add, or authenticate custom MCP servers).
Settings	Displays developer subsections (Terminal, Workspaces, and Labs) and detailed permission rules directly.	Tucks advanced permission rules and developer subsections behind Advanced Settings in Settings > General and project settings, and hides the Appearance > Conversation Steps toggle and code syntax preview.

For a guided Day-1 walkthrough of the Knowledge Work workspace, see Getting started with Knowledge Work.

Display language
Section titled “Display language”

Surface availability

Settings > Appearance > Language is rolling out gradually on Antigravity App (v2.43.1+ on macOS, Windows, and Linux for personal accounts) and Antigravity Web (Remote Control). Antigravity Mobile follows your device language settings, Antigravity IDE uses your IDE’s display language, and Antigravity CLI is currently English-only.

The Antigravity App can automatically match your operating system’s display language or use a language you choose manually.

Open Settings > Appearance.
Open the Language dropdown (Display language for the application interface).
Select System default to follow your operating system language, or choose a specific language from the list.
Automatic language notice: When the app detects a supported non-English operating system language and switches automatically, a one-time notice appears at the top of the window. Select Revert to open Settings > Appearance > Language and choose another language (such as English), or select Dismiss to hide the notice permanently.
Interface vs. conversation language: Changing Language updates the application menus, buttons, and labels. Agent replies continue to follow the language you write in your prompts.
Supported languages
Section titled “Supported languages”

The Antigravity App and Antigravity Web interface support 30 languages:

Bengali
Chinese (Simplified)
Chinese (Traditional)
Czech
Dutch
English
Filipino
Finnish
French
German
Hindi
Indonesian
Italian
Japanese
Kazakh
Korean
Malay
Polish
Portuguese (Brazil)
Romanian
Russian
Sinhala
Spanish (Latin America)
Spanish (Spain)
Swedish
Thai
Turkish
Ukrainian
Uzbek
Vietnamese
Context and quota indicator
Section titled “Context and quota indicator”

You can enable an opt-in live usage indicator in the conversation composer to monitor context window usage and model quota without leaving your conversation:

Open Settings > Appearance and expand Advanced Settings.
Under Chat Layout, turn on Context and quota indicator (off by default).

Once enabled—and after a conversation has at least one model response—a circular progress ring appears next to the send button. The ring turns a warning color when context usage reaches 80% or higher.

Click the ring to open the usage popover:

Context Window: Displays the percentage used, token count, a segmented progress bar, and a breakdown across Instructions and tools, Conversation, and Free capacity. If the conversation was compacted since the last response, the popover notes that token counts will refresh after the next response.
Usage: Shows remaining quota across your model groups (for example, 5-hour and weekly limits). You can also view full model quota cards and turn AI credit overages on or off at any time under Settings > Usage (or Models; refer to Plans and quotas).

Note

On Gemini Enterprise and other accounts under Google Cloud Terms of Service (such as Google Cloud project pay-as-you-go and ADC), this option appears as Context window indicator and shows context window usage only; model quota isn’t displayed. Gemini Team users can view their live 5-hour and weekly quota usage under Settings > Models (or View Usage in the model selector).

Data collection settings
Section titled “Data collection settings”

The Enable Telemetry setting is located in the Settings panel under the Account section. When toggled on, Antigravity collects interactions for use in evaluating, developing, and improving Antigravity and models that support Antigravity.

Previous
Workspace trust
Next
Review changes
About Google
Google products
Privacy
Terms