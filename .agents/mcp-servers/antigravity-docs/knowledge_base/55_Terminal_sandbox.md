# Terminal sandbox
Source URL: https://antigravity.google/docs/sandbox

Terminal sandboxappAntigravity AppFeaturesTerminal sandbox Antigravity App FeaturesAntigravity AppAntigravity CLIIDE extensionsAntigravity IDE
Features
Security and settings
Terminal sandbox
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
IDE
Terminal sandbox
Section titled “Terminal sandbox”

The terminal sandbox isolates agent shell commands inside OS-level container boundaries to protect your workstation and sensitive files.

Antigravity App
App
Antigravity CLI
CLI
Antigravity App
Updated permission settings
Section titled “Updated permission settings”
Overview
Section titled “Overview”

Antigravity includes a terminal sandbox, enabled by default, that isolates agent shell commands with OS-level boundaries:

Allowed by default: Write to project folders, temporary directories, and common build caches; read system directories (such as /usr and /etc on macOS and Linux) so toolchains keep working.
Blocked by default: Sensitive files (~/.ssh, .env, ~/.git-credentials), user config folders (~/.config, XDG_CONFIG_HOME, ~/Library/Application Support, AppData\Roaming outside built-in Git, Go, npm, and Python toolchains), and unapproved network domains.
OS visibility: On macOS and Linux, unmounted paths are invisible. On Windows, folders outside your user profile are read-only while other files in your profile and other users’ profiles stay hidden.

The sandbox is built on native operating system primitives, so there are no virtual machines or Docker images to manage and no startup delay:

Operating System	Technology	Details
Linux	Namespaces	Kernel namespaces isolate the filesystem, hide host processes, and cut off networking.
macOS	sandbox-exec	Seatbelt profiles (SBPL) restrict filesystem access and socket connections.
Windows	Process security environments	Commands run in an AppContainer inside a process security environment, which restricts filesystem and network access. Requires Windows 11 24H2 or later with the August 2026 update or later.
Configuration
Section titled “Configuration”

Your permission preset controls whether the sandbox is used:

Preset	Sandbox	Commands
Request Review (default)	On when available	Allowed in sandbox; ask outside (always ask if no sandbox)
Auto	On	Allowed in sandbox; safe, reversible commands allowed outside
Turbo	Off	Allowed without prompting, unrestricted

You can change your preset in three places:

For all projects: Open Settings > Permissions > Permission Preset (This Computer if remote agents are available to you).
For a single project: Override the global preset under Settings > Projects. Projects default to Inherit Global upon creation, which follows your global preset.
From the message box: Choose a preset from the permissions picker. Picking a preset applies to the active conversation (or the next conversation started from the home screen) without changing your global or project default. To return the conversation to your configured default, select the preset marked From settings.

Refer to Agent permissions for the full preset behavior, including file access, MCP tools, and web page reads.

Auto availability

Auto requires the terminal sandbox. It is available on personal accounts, Google Cloud pay-as-you-go, and organizations whose Gemini Admin Console Permission preset allows Auto or Turbo, and isn’t available on Google Cloud console–managed Gemini Enterprise accounts.

Unsandboxed commands
Section titled “Unsandboxed commands”

Some commands cannot work inside the sandbox—for example, those needing network access or talking to system services. The agent can request to run such commands outside the sandbox, where they run on your host with full privileges:

Request Review: Requests to run outside the sandbox always pause for your approval, unless the command is already covered by a command allow or deny rule. (On hosts without a terminal sandbox, every command requires approval.)
Auto: Antigravity automatically checks commands that need to run outside the sandbox so safe, reversible commands run without prompting, while risky or irreversible commands still pause for your approval (unless covered by a command allow or deny rule).

To let a specific command run without prompting—inside or outside the sandbox—add a command allow rule:

command(git push)
command(regex:docker compose .*)
Permissions integration
Section titled “Permissions integration”

The sandbox derives its access boundaries from your Permissions configuration:

Filesystem: Your project folders are mounted read-write. Paths allowed under read_file are mounted read-only, and paths allowed under write_file are mounted read-write, on top of the default system mounts (use absolute paths or * for read_file and write_file rules when the sandbox is enabled). Everything else is inaccessible, except that on Windows, folders outside your user profile stay readable.
Network: Sandboxed commands run without network access by default. Domains allowed under read_url are added to the sandbox’s outbound allowlist.
Previous permission settings
Section titled “Previous permission settings”

Note

Business and enterprise accounts use the behavior described in this section.

Overview
Section titled “Overview”

Antigravity includes a terminal sandbox that isolates shell commands executed by agents. Sandboxed commands can write to your project folders, temporary directories, and common build caches, and read system directories so your tools keep working. Sensitive files and directories, such as ~/.ssh, .env, ~/.git-credentials, and user configuration folders (~/.config or XDG_CONFIG_HOME, ~/Library/Application Support on macOS, and AppData\Roaming on Windows, outside built-in developer toolchains such as Git, Go, npm, and Python), are blocked by default, and network access is limited to domains you’ve approved. On macOS and Linux, anything not explicitly mounted is invisible inside the sandbox. On Windows, the sandbox requires Windows 11 24H2 or later with the August 2026 update or later, and folders outside your user profile are readable but not writable inside it.

Configuration
Section titled “Configuration”

You can configure the sandbox globally or per project.

Global settings
Section titled “Global settings”

In Settings > Permissions, under Global Permissions, configure the following options:

Enable Sandbox Mode (Preview): Runs agent terminal commands inside the sandbox.
Terminal Command Auto Execution: Set to Proceed in Sandbox to let sandboxed commands run without approval; commands that need to run outside the sandbox still ask first. The other options are Require Review and Always Proceed.
Project settings
Section titled “Project settings”

Select a project under Settings > Projects to override these settings for that project. Each setting gains an Inherit Global option, and Enable Sandbox Mode becomes a dropdown: Inherit Global, Enabled, or Disabled.

Security presets
Section titled “Security presets”

The Security Preset dropdown in the same settings section bundles the terminal and file access policies:

Preset	Terminal Command Auto Execution	Outside-of-folders file access
Default	Require Review	Always Ask
Full machine	Require Review	Allow
Turbo mode	Always Proceed	Allow

None of the presets turn the sandbox on. Enabling Enable Sandbox Mode switches the preset to Custom, where you set each option yourself—a common combination is the sandbox with Proceed in Sandbox.

Unsandboxed commands
Section titled “Unsandboxed commands”

When a command needs to run outside the sandbox—because it matches an unsandboxed(...) rule, the agent requested it, or the sandbox is disabled—the command runs on your host with full privileges. Depending on your execution policy, the agent pauses for your approval first.

Permissions integration
Section titled “Permissions integration”

The sandbox derives its access boundaries from your Permissions configuration:

Filesystem: Your project folders are mounted read-write. Paths allowed under read_file are mounted read-only, and paths allowed under write_file are mounted read-write, on top of the default system mounts (use absolute paths or * for read_file and write_file rules when the sandbox is enabled). Everything else is inaccessible, except that on Windows, folders outside your user profile stay readable.
Network: When network access is enabled, domains allowed under read_url are added to the sandbox’s outbound allowlist.
Escape hatches (unsandboxed): To let specific commands run outside the sandbox without disabling it entirely, add an unsandboxed allow rule:
unsandboxed(git push)
unsandboxed(regex:docker compose .*)
Related resources
Section titled “Related resources”

Explore related documentation and guides:

Verification and guardrails: Pair OS-level sandboxing with permissions, tests, and diff review.
Agent permissions: Configure allow, deny, and ask rules, command execution policies, and file access controls.
Settings: Global application and CLI preferences.
Projects: Multi-folder configuration and per-project settings.
Previous
Permissions
Next
Workspace trust
About Google
Google products
Privacy
Terms