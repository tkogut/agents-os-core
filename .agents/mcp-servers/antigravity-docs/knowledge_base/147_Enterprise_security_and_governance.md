# Enterprise security and governance
Source URL: https://antigravity.google/docs/business/security

Google Cloud consoleappAntigravity AppBusinessGoogle Cloud console Antigravity App BusinessAntigravity App
Business
Administration and security
Enterprise security and governance
Copy Markdown
Google Cloud console
Section titled “Google Cloud console”

In Google Cloud–managed Gemini Enterprise, administrators centrally govern agent permissions, external network/MCP access, multi-agent capabilities, and compliance logging under Gemini Enterprise > Settings > AI developer tools (Google Cloud settings reference).

Managing Antigravity in the Gemini Admin Console?

Gemini Team plans, Workspace, and Google-hosted Gemini Enterprise: Configure permission presets, browser/MCP allowlists, remote features, and allowed models in the Gemini Admin Console guide.
Google Cloud–only governance: VPC Service Controls, self-serve Cloud Audit Logs (with CMEK on Cloud Logging buckets), and Google Cloud compliance offerings such as HIPAA require Google Cloud–managed Gemini Enterprise. (Compliance logging for Gemini Enterprise in the Gemini Admin Console is enabled on request.)
Block personal accounts on your network (Gemini Enterprise and Google Cloud project deployments only): See Prevent sign-in with personal Google Accounts.
Centralized Gemini Enterprise policies
Section titled “Centralized Gemini Enterprise policies”

Each administrator control in Settings > AI developer tools, its initial default, and the corresponding feature guide:

Policy area	Google Cloud console setting	Default	Behavior and linked feature guide
Workspace file boundary	Outside of file access policy	Deny	Controls access to files outside the active workspace (Deny, Always ask, or Allow). Switch to Always ask for approval prompts on external paths. See Permissions.
Terminal & sandboxing	Terminal auto-execution mode & Sandbox mode	Require review / Disabled	Require approval (Require review), isolate commands in the OS container (Proceed in sandbox), or enforce Sandbox mode. See Terminal sandbox.
Browser agent	Browser access, Allowed URLs, and Browser JavaScript auto-execution mode	Disabled	Enables the built-in browser and browser agent (Antigravity App v2.41.0+) and /browser, restricts agent navigation to an explicit URL allowlist, and governs Chrome-based JavaScript execution (Disabled, Request review, Allowed).
MCP servers	MCP servers and Allowed server configuration	Disabled	Enables Model Context Protocol (MCP) and optionally enforces a JSON allowlist of local_servers and remote_servers. (Required for ACP-based IDE extensions such as JetBrains IDEs and Android Studio).
Plugins	Enable agent plugins and Enable the plugin marketplace	Enabled	Governs agent plugins and the plugin marketplace (App v2.36.0+, CLI v1.5.16+, plus MDM admin_settings.json). See Configure plugin settings.
Multi-agent commands	/boost command and /teamwork command	Enabled	Governs /boost (App v2.18.0+, CLI v1.2.10+) and /teamwork + /swarm (/swarm requires App v2.32.0+, CLI v1.5.7+) to manage token usage.
Audit and usage logging	Prompts and responses logging and Metadata logging	Disabled	Records developer prompts/responses and third-party model token metadata in your Google Cloud project. Google never uses these logs for model training or human review.
Cloud Audit Logs and VPC Service Controls
Section titled “Cloud Audit Logs and VPC Service Controls”

Request and response audit logging

Store prompt, response, and token consumption logs directly inside your organization’s Google Cloud project for security and compliance reviews. Configure logging

VPC Service Controls (VPC-SC)

Protect against data exfiltration by adding the Business AI Code API (businessaicode.googleapis.com), Discovery Engine API (discoveryengine.googleapis.com), and Gemini Platform API (aiplatform.googleapis.com) to your VPC-SC perimeter. Configure VPC-SC

Developer-side permissions and human-in-the-loop controls
Section titled “Developer-side permissions and human-in-the-loop controls”

Within the boundaries set by your administrator, developers can layer local Deny > Ask > Allow rules across first-party Gemini and (where enabled) Anthropic Claude models.

How admin ceilings map to client settings
Section titled “How admin ceilings map to client settings”
Management surface	How developer permissions work
Google Cloud console (Settings > AI developer tools)	Developers see individual file access, terminal auto-execution, and sandbox controls clamped to the administrator’s limits (rather than a bundled Permission preset or Auto mode).
Gemini Admin Console (Gemini Team plans, Workspace, Google-hosted Enterprise)	The admin’s Permission preset (Request Review, Auto [default], or Turbo) acts as a ceiling in the Antigravity App (v2.37.0+); developers can pick that preset or a stricter one, and wildcard allow rules are stripped below Turbo. In Antigravity CLI (agy), auto mode isn’t available on org-managed accounts yet, so Request Review and Auto enforce sandboxed execution with prompts outside the sandbox and workspace.
Unmanaged Google Cloud pay-as-you-go	Developers can select any preset, including Auto, in the App (v2.30.0+) and CLI (v1.5.6+) when the Terminal sandbox is available.
Local client configuration
Section titled “Local client configuration”
Antigravity App and IDE extensions: Configure fine-grained read_file, write_file, command, unsandboxed, read_url, execute_url, and mcp rules under Settings > Permissions (or your extension’s permission settings).
Antigravity CLI (agy): Run with --sandbox (seatbelt on macOS, bubblewrap on Linux, AppContainer on Windows), inspect plans first with /plan (--mode plan), and manage rules via /permissions or ~/.gemini/antigravity-cli/settings.json.
Agent permissions
Full syntax and precedence rules for allow, ask, and deny access lists in the App and CLI.
Terminal sandbox
How OS-level sandboxing isolates shell commands, filesystem paths, and outbound network traffic.
Workspace trust
How Restricted Mode blocks untrusted repository customizations in the Antigravity App while keeping organization-managed customizations active.
Previous
Authentication
Next
Models and hybrid execution
About Google
Google products
Privacy
Terms