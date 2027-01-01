# Gemini Team plans
Source URL: https://antigravity.google/docs/teams

Gemini Team plansappAntigravity AppBusinessGemini Team plans Antigravity App BusinessAntigravity App
Business
Access options
Gemini Team plans
Copy Markdown
Gemini Team plans
Section titled “Gemini Team plans”

Gemini Team plans give organizations up to 200 seats, predictable per-user Antigravity usage, and centralized administrator controls in the Gemini Admin Console—with no Google Cloud project or existing Google Workspace subscription required.

Plans and included usage
Section titled “Plans and included usage”

Available to eligible direct-online teams and businesses (with or without Google Workspace) in supported regions for up to 200 seats combined across Standard and Premium (see Plans and pricing):

Eligibility: resold accounts and net-terms billing

Reseller-managed (resold) Google Workspace accounts and net-terms (invoiced) billing are not yet available for Gemini Team plans. If your organization uses a resold account or net-terms billing, deploy Gemini Enterprise plans (via the Google Cloud console, Google Cloud Sales, or your authorized reseller) or connect a Google Cloud project via the Gemini API instead.

Team Standard

Per-seat subscription with per-user quota (shared with Gemini agent) for teams getting started.

Get Team Standard →

Team Premium

Per-seat subscription with 5x more usage per user for high-volume engineering teams.

Get Team Premium →

Feature	How it works
5-hour and weekly quotas	Each licensed seat includes independent 5-hour and weekly Gemini quotas shared between Antigravity and Gemini agent. Both windows start on your first prompt and reset to 0% used (100% remaining in Antigravity) when they expire.
Check live usage	Open Settings > Models (or View Usage in the model selector) in the Antigravity App, or run /usage in the Antigravity CLI. See model availability.
Pay-as-you-go overages	Add shared prepaid credits in the Gemini Admin Console—or stack Gemini Team plans with Workspace pay-as-you-go. When on, hitting a limit spills over automatically to prepaid credits; when off, requests pause until the displayed reset time.
Set up Gemini Team plans
Section titled “Set up Gemini Team plans”

Subscribe to Team Standard or Team Premium

Choose Get Team Standard or Get Team Premium and sign in with your @yourcompany.com work email. No existing Google Workspace subscription or Google Cloud project is required.

Confirm Antigravity access is turned on

Turning Antigravity on or off is managed in the Google Admin console under Apps > Additional Google services > Google Cloud Platform > AI developer tools settings. Confirm that access is allowed for AI developer tools (enabled by default unless an administrator has already turned it off).

Assign seats and configure policies

Open the Gemini Admin Console to assign seats (up to 200 combined) and manage Antigravity security, feature, and model policies—including allowed models, permission presets (Request Review, Auto, or Turbo), Remote Control, Hosted remote agents, browser access, and MCP servers.

Sign in to Antigravity

Team members install a supported client and sign in with Continue with Google using their @yourcompany.com account (see sign-in steps).

Models and supported surfaces
Section titled “Models and supported surfaces”
Category	Details
Included Gemini models	Base plan quota covers Gemini Neon, Gemini Carbon, Gemini Helium, Gemini Hydrogen, and Orchestrator (dynamically pairs administrator-enabled planner and executor models).
Third-party models	Claude Sonnet 5.5 (thinking) and Claude Opus 5.5 (thinking) are available via pay-as-you-go with prepaid credits when enabled in the Gemini Admin Console (see third-party models FAQ).
Enterprise-only models	Gemini Argon and Gemini 3.8 Flash are available on Gemini Enterprise only.
Supported clients	Antigravity App, Antigravity CLI (agy), and IDE extensions (VS Code, Visual Studio, Eclipse, JetBrains IDEs, Android Studio, Zed, and Xcode).
Built-in browser	Includes the built-in browser and browser agent in the Antigravity App, enabled by default unless turned off by your administrator in the Gemini Admin Console.
Remote features	Remote Control and Remote Agents (antigravity.google.com/remote and Antigravity Mobile on Android, iOS, and iPadOS) when enabled by your administrator (off by default; see remote feature requirements).
Not supported	Standalone Antigravity IDE is for personal Google Accounts only.
Terms and compliance scope
Section titled “Terms and compliance scope”

Team Standard and Team Premium usage is governed by the Antigravity Terms of Service and Google’s privacy notices. By default, your company data is not used to train AI models. Regional data residency (DRZ), Workforce Identity Federation (BYOID), VPC Service Controls, self-serve Cloud Audit Logs (and CMEK on Cloud Logging buckets), and Google Cloud compliance offerings such as HIPAA are not supported on Gemini Team plans.

Need Google Cloud governance, resold or invoiced billing, or more than 200 seats?

Organizations with reseller-managed (resold) accounts, net-terms (invoiced) billing, more than 200 seats, pooled quotas, or Google Cloud compliance controls should deploy Gemini Enterprise plans on Google Cloud.

Related guides
Section titled “Related guides”
Google Workspace accounts
Set up Workspace pay-as-you-go prepaid credits, check edition eligibility, and manage Gemini Admin Console settings.
Gemini Enterprise plans
Deploy Gemini Enterprise with unlimited seats, pooled quotas, and Google Cloud compliance controls.
Previous
Overview
Next
Google Workspace accounts
About Google
Google products
Privacy
Terms