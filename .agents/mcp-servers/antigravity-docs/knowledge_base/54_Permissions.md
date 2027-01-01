# Permissions
Source URL: https://antigravity.google/docs/permissions

PermissionsappAntigravity AppFeaturesPermissions Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Security and settings
Permissions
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
Agent permissions
Section titled “Agent permissions”

Antigravity evaluates sensitive tool operations across Deny, Ask, and Allow lists (evaluated in strict precedence: Deny > Ask > Allow), layered on top of your chosen permission mode. If you use Antigravity with Gemini Enterprise, see Admin controls and security.

Remote Agents

Remote Agents use separate global permission settings (Settings > Permissions > Remote, or /config > Remote Agent in the CLI), default to Always proceed (Turbo), and don’t support the Auto permission preset yet. Learn more.

Defaults by surface
Section titled “Defaults by surface”
Antigravity App: Defaults to Request Review (Settings > Permissions). Choose from Request Review, Auto, or Turbo presets.
Antigravity Mobile: Remote Control sessions inherit your paired computer’s preset; Remote Agents conversations default to Turbo.
Antigravity CLI (and ACP-based IDEs): Starts in auto mode on personal accounts and Google Cloud pay-as-you-go when the Terminal sandbox is available, and falls back to request review (default mode) on hosts without a sandbox or on organization-managed Google Workspace and Gemini Enterprise accounts. Also supports accept-edits (CLI and ACP IDEs only) and always-proceed (Turbo).
Separate rule stores: Antigravity App (Settings > Permissions) and Antigravity CLI (~/.gemini/antigravity-cli/settings.json) store rules separately and use different input formats. Select your surface below for exact modes and copy-paste recipes.
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App
Permission presets
Section titled “Permission presets”

The permission preset controls how agent actions are approved in the desktop App. Your configured Deny, Ask, and Allow rules are layered on top of the preset and always take precedence (Deny > Ask > Allow):

Preset	Terminal sandbox	Terminal Commands	File Access	MCP & Web
Request Review (default)	Enabled when available	Allowed in sandbox; ask outside (every command asks if no sandbox)	Workspace + temp dirs (workspace only if no sandbox)	Ask
Auto	Enabled	Allowed in sandbox; checked automatically outside	Workspace, temp dirs, safe VCS repos, and non-replacing additions	Ask
Turbo	Disabled	Allowed (unrestricted)	Full filesystem	Allowed

How the two sandboxed presets behave when an action reaches outside the sandbox:

Request Review (default): Runs commands inside the isolated Terminal sandbox (workspace and temp directories, no network access), and asks before commands that need network or host access unless covered by a command(...) allow rule. Without a sandbox (“Every command requires approval.”), every terminal command asks.
Auto (“Automatically decide if commands run.”): Runs commands in the sandbox by default and auto-evaluates commands outside it so safe, reversible ones proceed while risky or irreversible ones ask. Outside your project, it also approves safe edits in other VCS repos and non-replacing additions (new files, appends, pure insertions) on safe, non-hidden, non-system paths; overwriting non-VCS files or editing hidden/system/config paths (.git, .vscode, hooks.json, mcp_config.json) still asks.

See Workspace trust for repository-level MCP servers, hooks, custom agents, and plugins.

Preset availability

Auto availability: Requires the Terminal sandbox—available for personal accounts, Google Cloud pay-as-you-go, and organizations whose Gemini Admin Console Permission preset allows Auto or Turbo.
Gemini Enterprise: Google Cloud console–managed accounts (Admin controls) configure individual file, terminal, and sandbox settings instead of bundled presets (no Auto).
Common permission rules (settings UI)
Section titled “Common permission rules (settings UI)”

Rather than switching from Auto to Turbo to stop repeated MCP or build-tool prompts, allowlist specific trusted servers and commands. Rules saved in Settings > Permissions apply only to the Antigravity App (they do not edit ~/.gemini/antigravity-cli/settings.json).

In the App UI, you do not paste JSON or the action(...) wrapper. Open Settings > Permissions, open the matching sub-page (Tool permissions > File access rules, Terminal commands, or MCP tools; or Network access rules > Read URLs), click Add, select Allow, Ask, or Deny, and paste only the target value inside the parentheses—one rule per entry:

Settings > Permissions section	Access	Value to paste
Tool permissions > MCP tools	Allow	github/*
Tool permissions > MCP tools	Allow	linear/list_issues
Tool permissions > MCP tools	Allow	linter/*
Tool permissions > MCP tools	Ask	sql/execute_mutation
Tool permissions > Terminal commands	Allow	git
Tool permissions > Terminal commands	Allow	regex:npm run (build|lint|test)
Tool permissions > Terminal commands	Deny	rm -rf
Tool permissions > Terminal commands	Deny	sudo
Tool permissions > File access rules (File reads)	Deny	/home/user/.aws
Tool permissions > File access rules (File writes)	Deny	/home/user/.ssh
Network access rules > Read URLs	Allow	google.com

Allow rules vs.
PreToolUse
hooks

Allow rules in Settings > Permissions approve matching tool calls without prompting. By contrast, returning "decision": "allow" from a PreToolUse hook passes the tool call through to remaining hooks and normal permission checks (return "auto_approve" from a hook if you want it to skip the default prompt, or add an Allow rule directly). See Hooks for the full PreToolUse decision contract.

Change your permission preset
Section titled “Change your permission preset”

You can set a preset for all projects, override it for a single project, or switch presets from the message box.

For all projects
Section titled “For all projects”

To change the preset for all projects, open Settings > Permissions > Permission Preset (This Computer if remote agents are available to you):

The checkmark marks your current global preset.

For a single project
Section titled “For a single project”

To override the global preset for a single project, change the project’s preset under Settings > Projects. New projects default to Inherit Global, which follows your global preset.

From the message box
Section titled “From the message box”

You can also choose a preset from the permissions picker in the message box:

Picking a preset from the message box applies to the active conversation (or the next conversation started from the home screen) without changing your global or project default. The picker marks your configured default with From settings and switches its header to This Conversation while overridden. To return the conversation to your configured default, select the preset marked From settings.

Supported actions and matching rules
Section titled “Supported actions and matching rules”

Every sensitive operation the agent performs is represented internally as a permission resource formatted as action(target), evaluated across three access lists:

Deny: The action is blocked immediately.
Ask: The agent pauses and prompts for your explicit approval before proceeding.
Allow: The action is allowed without prompting.

Note

Precedence rule: Conflicting rules are strictly evaluated in priority order: Deny > Ask > Allow. For example, if you configure command(*) in Ask and command(git) in Allow, the Ask rule takes precedence and prompts before every command.

The following table lists the supported permission actions, their target formats, and their default behavior:

Action	Target Format	Default Fallback
read_file	read_file(/path), read_file(dir), or read_file(*)	Ask (Allowed in workspace)
write_file	write_file(/path) or write_file(*)	Ask (Allowed in workspace)
read_url	read_url(domain) or read_url(*)	Ask
execute_url	execute_url(domain) or execute_url(*)	Ask
download_url	download_url(domain) or download_url(*)	Ask
command	command(prefix), command(regex:pattern), or command(*)	Ask (Allowed in sandbox under Request Review and Auto when the sandbox is available)
mcp	mcp(server/tool), mcp(server/*), or mcp(*)	Ask

Each action matches its target as follows:

read_file: Matches absolute paths or paths relative to project workspace roots (when the terminal sandbox is enabled, use absolute paths or * in allow and deny rules). Grants recursive read access to all contained files and folders. Using read_file(*) matches all files on the system.
write_file: Same as read_file. Implicitly grants read_file for the exact same target path.
read_url: Matches hostnames and subdomains (for example, google.com covers mail.google.com). Ignores URL path segments. Using read_url(*) matches any domain.
execute_url: Covers the browser subagent opening or redirecting to a page on a domain. Matches hostnames and regular subdomains and ignores URL path segments, while isolating localhost by :port (for example, localhost:3000 is separate from localhost:8080) and requiring explicit rules for sensitive Google subdomains (such as mail.google.com, docs.google.com, drive.google.com, and console.cloud.google.com). A read_url grant doesn’t cover it.
download_url: Covers the built-in browser agent in the Antigravity App downloading files from a domain (configurable under Browser Actuation Rules, with interactive download prompts). Uses the same domain, localhost:port, and sensitive Google subdomain matching rules as execute_url (data: and blob: downloads always ask once, and executable or active-markup file types are blocked). Refer to Browser use permissions and safety guardrails.
command: Matches by exact word or token prefix literally by default on POSIX shells. To match by regular expression, start the target with the regex: prefix (each whitespace-separated token is evaluated as an anchored regular expression ^(?:pattern)$, for example, command(regex:npm run (build.*))). Covers execution both inside and outside the sandbox.
mcp: Matches exact MCP tools or all tools on a specified server (applies equally to local and remote MCP servers). Using mcp(*) matches any tool.

Note

Global wildcard syntax (*): Across all supported action types (such as read_file(*), command(*), and mcp(*)), passing the global wildcard * matches all targets within that entire action namespace.

When commands require an exact match
Section titled “When commands require an exact match”

Antigravity disables prefix matching—and requires a character-for-character match (or a full-line regex: rule such as command(regex:git( .*)?)) or falls back to Ask—whenever a command uses constructs that can hide arbitrary execution or cannot be cleanly parsed:

Category	Triggers requiring an exact match
Shell expansions and redirects	Command/process substitution ($(...), backticks, <(...)), arithmetic ($((...))), brace expansion ({a,b}), non-literal command names, and network or file-descriptor redirections.
Subcommand-executing flags	Developer-tool flags that run nested commands, such as git -c core.pager=<cmd> or tar --to-command.
Execution-hijacking env vars (POSIX)	Setting or exporting PATH, HOME, LD_*, DYLD_*, BASH_ENV, GIT_CONFIG*, GIT_SSH_COMMAND, GIT_EXTERNAL_DIFF, NODE_OPTIONS, PYTHONPATH, or LESSOPEN directly or through wrappers such as env.
Windows shells	All commands in PowerShell, pwsh, and Command Prompt (due to differing quoting and chaining rules).

Standard shell composition still prefix-matches normally: pipelines, &&/||/; chains, quoted literals, benign env assignments, plain $VAR arguments, simple file redirects, and transparent wrappers (timeout, nohup, nice, env without hijacking vars). For example, with command(git) allowed, git status && git log runs automatically while git log $(whoami) or GIT_SSH_COMMAND=/tmp/script.sh git fetch prompts.

Understanding read_url and execute_url across the platform
Section titled “Understanding read_url and execute_url across the platform”
Surface / capability	Permission checked
Web page reading	Checks read_url grants when fetching web page Markdown for research.
Browser subagent	Checks execute_url and download_url grants, not read_url (every file upload asks once, even in Turbo). See Browser use and Allowlist and denylist.
Terminal sandboxing	Compiles read_url domains into the sandbox outbound network allowlist so commands such as curl or npm can reach authorized hosts.
Cross-platform command and path matching
Section titled “Cross-platform command and path matching”

Antigravity ensures your permission rules work consistently whether you’re developing on macOS, Linux, or Windows. On macOS and Linux, paths use standard forward slashes (/). On Windows, Antigravity automatically normalizes paths prior to rule evaluation by stripping drive letters (for example, C:) and converting all backslashes (\) to forward slashes (/).

Implicit permission rules
Section titled “Implicit permission rules”

Antigravity applies the following implicit permission rules:

Write implies read: Allowing write_file on a path automatically grants read_file on that path.
Deny read implies deny write: Denying read_file on a path immediately blocks write_file on that path.
Interactive permission prompts
Section titled “Interactive permission prompts”

When the agent encounters an operation requiring approval (Ask mode), an interactive card appears in your editor. Before clicking Allow for file, URL, or MCP permissions, you can directly edit the target string in the prompt card to expand the granted scope (for example, broadening a single file request like /project/file.txt to the parent directory /project). Antigravity validates that your edited target safely covers the operation and applies the expanded grant for the remainder of the turn, preventing repeated prompts for related operations. (Note: Scope editing isn’t supported for terminal commands).

Terminal commands and the sandbox
Section titled “Terminal commands and the sandbox”

When the Terminal sandbox is available under the Request Review and Auto presets, the agent runs terminal commands inside an isolated sandbox, which by default has access only to your workspace and system temp directories, and no network access. Commands can run without manual approval in the sandbox, and your permission grants can further shape what the sandbox can reach:

Paths granted under read_file dynamically populate the sandbox’s read-only filesystem allowlist.
Paths granted under write_file dynamically populate the sandbox’s read-write filesystem allowlist.
Domains granted under read_url define outbound network access policies.

Because some commands cannot run in the sandbox—for example, those requiring network access—the agent can still choose to run commands outside the sandbox:

Request Review (default): Commands outside the sandbox prompt for your approval unless already allowed or denied by a command rule. On hosts without a terminal sandbox, every command requires approval.
Auto: Antigravity automatically evaluates commands that need to run outside the sandbox so safe, reversible commands proceed without prompting, while risky or irreversible commands still require approval.
Plugin permissions and trusted CLIs
Section titled “Plugin permissions and trusted CLIs”

Antigravity scopes plugin permissions to avoid unnecessary prompts while isolating plugin credentials:

Marketplace plugin upgrades: Upgrading an installed Marketplace plugin only re-prompts for setup or permission review if the updated version adds or modifies hooks.json, declares additional MCP server environment variables, or changes declared sidecar permissions (arguments, argument types or defaults, workspaces, or access grants).
Pinned trusted CLIs for personal Google Accounts: On macOS, Linux, and Windows with the terminal sandbox enabled, authenticated plugins—including Google Workspace plugins—run their pinned, digest-verified CLIs as trusted CLIs. Each trusted CLI runs in its own isolated sandbox with access only to that plugin’s credentials, while the main terminal sandbox is denied direct access to those credentials and provider domains. If a pinned binary is missing or fails its digest check, Antigravity withholds its credentials and hosts. Granular permission rules control the operations these trusted CLIs perform.
Default system behaviors and guardrails
Section titled “Default system behaviors and guardrails”

When an action isn’t explicitly listed in your Allow, Deny, or Ask lists, Antigravity falls back to these defaults:

Area	Default behavior
Commands	Under Request Review, commands run in the sandbox when available and ask outside it (or ask for every command without a sandbox). Under Auto, safe commands outside the sandbox proceed while risky or irreversible commands ask.
Workspace files	Reading and writing inside your project directory is allowed. Non-workspace files ask, except under Auto, which approves safe edits in other VCS repos and non-replacing additions on safe, non-hidden, non-system paths.
Web browsing	read_url and execute_url default to Ask until allowed.
MCP tools	Unconfigured MCP tool calls default to Ask.

Note

Explicit rules always take precedence over defaults. An Ask rule such as command(rm) prompts for approval even when the command would otherwise run without prompting in the sandbox.

Configuration examples
Section titled “Configuration examples”

The examples below use the canonical action(target) syntax to show how rules are evaluated internally. When adding a rule in Settings > Permissions in the App UI, open the corresponding section (File reads, File writes, Terminal commands, MCP tools, or Read URLs), select Allow, Deny, or Ask, and paste only the value inside the parentheses (for example, git or linter/*—not command(git) or mcp(linter/*)).

The following examples show rules for the Allow list, which defines actions that run without prompting:

command(git)                             # Standard git commands
command(regex:npm run (build|lint|test)) # Allow safe npm scripts using regex
command(git push)                        # Allow git push, inside or outside the sandbox
read_file(/var/log/app)                  # Read external log paths
write_file(/tmp/build-output)            # Write to external build directory
read_url(google.com)                     # Fetch Google subdomains
mcp(linter/*)                            # Run linter MCP tools

The following examples show rules for the Deny list, which defines actions that are permanently blocked:

command(rm -rf)                    # Block destructive deletions
command(regex:curl .*)             # Block unvetted curl downloads
command(sudo)                      # Block sudo privileges
read_file(/home/user/.aws)         # Block AWS credentials
write_file(/home/user/.ssh)        # Safeguard SSH keys

The following examples show rules for the Ask list, which defines actions that pause for manual confirmation:

command(*)                         # Prompt all commands
execute_url(aws.amazon.com)        # Prompt before opening AWS pages
mcp(sql/execute_mutation)          # Prompt modifying SQL queries
Previous permission settings (earlier versions) 
Link to section
Related resources
Section titled “Related resources”

Explore related documentation and guides:

Verification and guardrails: Combine permission rules, sandboxing, unit tests, and live browser checks.
Permissions command: Manage rules interactively in the TUI.
Sandbox customization: Enforce OS-level container isolation boundaries.
Plugins and skills: Create your own custom skills and slash commands.
Settings, rendering, and keybindings: Customize keyboard hotkeys and buffers.
Previous
Build MCP servers
Next
Terminal sandbox
About Google
Google products
Privacy
Terms