# permission preset
Source URL: https://antigravity.google/docs/permissions/?tab=mobile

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
Antigravity Mobile
Interactive approvals on Android and iOS
Section titled “Interactive approvals on Android and iOS”

Antigravity Mobile enforces the same permission boundaries as Remote Agents or your paired Remote Control workstation, surfacing pending decisions as native approval cards and Needs you push notifications:

Action-scoped approvals: Approve or deny terminal commands, file access, tool calls, and external browser URLs using Allow (or Allow once), Allow for this conversation, and Always allow (iOS and iPadOS) / Allow always (Android) where offered for that action (with explicit confirmation before persisting a saved rule), or select Deny or Deny with instructions….
Clarifying questions: Answer structured multi-choice or free-text agent questions directly inside the thread—or from the Android notification shade after unlocking your device.
Lock-screen privacy: Sensitive approval payloads, commands, and repository names are automatically redacted on locked screens until you unlock your phone or iPad.
Configuring presets and rules: Choose Request Review (iOS and iPadOS) / Request review (Android; runs sandboxed commands automatically and asks before sensitive actions, or asks before every command when unsandboxed) or Turbo (runs all commands without asking)—plus Auto on paired Remote Control hosts where sandboxed Auto is supported—per conversation in the mobile composer (with your inherited default badged From settings), or set your default Remote preset under Settings > Permissions (new Remote conversations default to Turbo; Remote Control sessions inherit your paired host’s default). Manage explicit allow, ask, and deny rule lists in the desktop Antigravity App or Antigravity CLI (settings.json).

See Mobile workflows and UI for more on mobile approvals and notification channels.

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