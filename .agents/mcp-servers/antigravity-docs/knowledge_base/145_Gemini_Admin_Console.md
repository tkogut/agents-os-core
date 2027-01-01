# Gemini Admin Console
Source URL: https://antigravity.google/docs/business/gemini-admin-console

Gemini Admin ConsoleappAntigravity AppBusinessGemini Admin Console Antigravity App BusinessAntigravity App
Business
Administration and security
Gemini Admin Console
Copy Markdown
Gemini Admin Console
Section titled “Gemini Admin Console”

The Gemini Admin Console (gemini.admin.google.com) is the shared administration surface for management of Antigravity across Gemini Team plans, Google Workspace pay-as-you-go, and certain Gemini Enterprise plans not managed in the Google Cloud console. Note it can also be used to manage day-to-day administration of Gemini for business. For Workspace account-level tasks (adding users, groups, Workspace admin roles, and enabling Google Cloud Platform or Additional Google services), continue using the Google Admin console (admin.google.com) (see the Gemini Team administrator guide and About the Gemini Admin Console).

Open Developer tools > Antigravity (or Antigravity directly in the left navigation for Antigravity-only organizations) at gemini.admin.google.com/antigravity.

Using Google Cloud–managed Gemini Enterprise?

If your organization needs Workforce Identity Federation (BYOID), regional data residency (us or eu), VPC Service Controls, self-serve Cloud Audit Logs (with CMEK for Cloud Logging buckets), or Google Cloud compliance offerings such as HIPAA, manage policies in the Google Cloud console instead—see Admin controls and security and Gemini Enterprise plans.

Service access
Section titled “Service access”
Plan or setting	Where to manage it
Gemini Team plans and Workspace pay-as-you-go	Manage service access in the Google Admin console under Apps > Additional Google services > Google Cloud Platform > AI developer tools settings. Allow access for AI developer tools (enabled by default unless turned off). Users accept the Antigravity Terms of Service in-app on first sign-in.
Gemini Enterprise (Gemini Admin Console)	Always enabled for Gemini Enterprise plans managed in the Gemini Admin Console.
Policies	Security, feature, and model policies for all three plans live in the Gemini Admin Console below. All policies apply organization-wide within 5 minutes, or immediately when a developer restarts Antigravity.
Turning off Antigravity	Workspace super admins shouldn’t disable the Gemini Enterprise service in the Google Admin console solely to turn off Antigravity.
Security and local client policies
Section titled “Security and local client policies”
Permission presets
Section titled “Permission presets”

Set the most permissive Permission preset developers can select:

Preset	Sandbox	Behavior
Request Review	On	Unsandboxed commands and outside-workspace file access require approval.
Auto (default)	On	Background safety checks for unsandboxed commands; outside-workspace file access requires approval.
Turbo	Off	Terminal commands, outside-workspace file access, and allowed MCP and browser actions run automatically.

Developers in the Antigravity App can choose the selected preset or a stricter one (wildcard allow rules are stripped below Turbo). Where a host has no sandbox, Request Review and Auto ask before every command. In Antigravity CLI, auto mode isn’t available on organization-managed accounts yet, so Request Review and Auto enforce sandboxed execution with prompts outside the sandbox and workspace.

Browser and MCP
Section titled “Browser and MCP”
Browser access: Turn Browser on or off (enabled by default), set Browser JavaScript (Disabled, Request review, or Allow [default]—applies to Chrome-based /browser sessions), and restrict agent navigation with Allowed URLs. Controls both the built-in browser and browser agent in the Antigravity App and Chrome DevTools /browser access.
MCP servers: Turn MCP servers on or off, with an optional Allowed server configuration JSON allowlist.
Plug-ins
Section titled “Plug-ins”

On Gemini Enterprise plans managed in the Gemini Admin Console, the Plug-ins card controls agent plugins and marketplace access (both enabled by default):

Allow plug-ins: Allow or block developers from adding plug-ins that bundle agents, skills, and connectors.
Marketplace: Allow or block developers from browsing and installing plug-ins from the marketplace.
Voice dictation
Section titled “Voice dictation”

Built-in voice dictation is available in the Antigravity App and Antigravity CLI (v1.6.0+) for Gemini Enterprise plans managed in the Gemini Admin Console. Voice dictation is always on with no separate admin toggle and isn’t controlled by model allowlists.

Voice dictation is generally available under the Cloud Data Processing Addendum (CDPA): only audio is sent (chat and editor context aren’t included), recordings are limited to 5 minutes, and audio isn’t retained after transcription. Voice dictation might not work behind corporate proxies that inspect TLS traffic using HTTP/1.1 only.

Remote features
Section titled “Remote features”

Available on eligible Gemini Team plans and Google Workspace pay-as-you-go (with pay-as-you-go turned on) when enabled by an administrator. Local clients require Antigravity App 2.40.0 or later or Antigravity CLI 1.5.28 or later (no minimum version on the web; Antigravity Mobile supports eligible work accounts on Android, iOS, and iPadOS). These features, Antigravity Web, and Antigravity Mobile aren’t supported for Gemini Enterprise accounts.

Control	Default	Behavior
Remote Control	Off	Allow or block remote control of local Antigravity sessions from the web (antigravity.google.com) and Antigravity Mobile. When off, reverse tunnels and remote handoff options are disabled.
Hosted remote agents	Off	Allow or block cloud-hosted remote agent conversations across the App, CLI, web (antigravity.google.com/remote), and Antigravity Mobile. Requires Google Cloud Platform and Additional Google services (without individual control) enabled in the Google Admin console.
Remote agent permission preset	—	Independently cap the most permissive preset allowed for cloud-hosted remote agents (Request Review, Auto, or Turbo).
Model availability
Section titled “Model availability”

Under Allowed models, choose which models developers can access:

Setting	Included models
All Gemini models (default)	First-party Gemini models (Gemini Carbon, Gemini Neon, Gemini Helium, and Gemini Hydrogen). (Gemini Argon is available in the Google Cloud console and Gemini Platform API only.)
All models, including third-party models	First-party Gemini models plus Claude Sonnet 5.5 (thinking) and Claude Opus 5.5 (thinking) (off by default; requires pay-as-you-go):
• Gemini Team plans and Google Workspace pay-as-you-go: Uses prepaid credits under the Antigravity Terms of Service (no separate Anthropic clickthrough required).
• Gemini Enterprise (Gemini Admin Console): Turn on Allow all models or individual models under Third-party models (Anthropic), enable pay-as-you-go, and accept the Google Cloud third-party model terms for Anthropic.
Only selected models	Allow specific models and thinking levels; disallowed models are removed from the model picker.

Orchestrator appears automatically in the App and CLI under All Gemini models and All models, including third-party models (and under Only selected models on Gemini Enterprise whenever at least one eligible planner and one eligible executor model are allowed). Custom planner and executor selection is available in local sessions on Antigravity App v2.40.0+ and CLI v1.5.28+.

Third-party model billing

Base plan quotas cover first-party Google Gemini models only. Third-party partner models such as Claude require Pay-as-you-go enabled in the Gemini Admin Console (with prepaid credits on Gemini Team and Workspace plans, or pay-as-you-go plus Google Cloud third-party model terms for Anthropic on Gemini Enterprise). See How do I access third-party models with a work account?.

Usage, spend, and prepaid credits
Section titled “Usage, spend, and prepaid credits”

Track your organization’s credit balance and spending under Usage & spend and Billing in the Gemini Admin Console:

Topic	Details
Per-user quota activity (Gemini Team plans)	View live counts of users near or at their 5-hour or weekly quota limit, plus a per-user table showing percentage used, pay-as-you-go spillover status, and local reset times (visible even when pay-as-you-go is off; shown as percentages only, without dollar or token amounts).
Balance and purchases	View remaining prepaid credits and organization-level spend totals (per-user and per-product dollar/token breakdowns aren’t available), and click Buy credits to top up.
Credit terms	Prepaid credits expire 1 year after purchase, are non-refundable (except as allowed by the Supplemental Paid Credit Terms), and bill separately from Google Workspace (see Manage prepaid credits). Asynchronous deduction can cause a brief negative balance that must be cleared before usage resumes.
Monthly spend limit	Set a monthly maximum on auto-reload to cap replenishment. Per-project and per-user spend caps aren’t available on Workspace prepaid credits.
Organization usage limits	Limits for newly onboarded organizations start conservatively and increase automatically as billing history grows.
Related guides
Section titled “Related guides”
Gemini Team plans
Set up Gemini Team Standard or Team Premium (up to 200 seats) with per-user usage shared with Gemini agent.
Google Workspace accounts
Enable Workspace pay-as-you-go prepaid credits, check edition eligibility, and onboard developers.
Gemini Enterprise plans
Compare Gemini Admin Console vs. Google Cloud console deployments for Gemini Enterprise.
Google Cloud console
Configure Google Cloud console AI developer tools policies, VPC Service Controls, and Cloud Audit Logs.
Previous
Gemini Enterprise plans
Next
Authentication
About Google
Google products
Privacy
Terms