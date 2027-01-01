# Business
Source URL: https://antigravity.google/docs/business

Business overviewappAntigravity AppBusinessBusiness overview Antigravity App BusinessAntigravity App
Business
Overview
Copy Markdown
Antigravity for business and enterprise
Section titled “Antigravity for business and enterprise”

Deploy Google Antigravity across your team or organization on the Antigravity App, Antigravity CLI (agy), IDE extensions, and Python SDK with centralized administrator controls and privacy protections.

Which option fits my team?
Section titled “Which option fits my team?”
Small-to-midsize team (up to 200 seats, predictable monthly bill, no Google Cloud setup): Choose Gemini Team plans (Team Standard or Team Premium; see Plans and pricing).
Existing Google Workspace org wanting $0 seat fees and zero Google Cloud setup: Choose Google Workspace pay-as-you-go with shared prepaid credits in the Gemini Admin Console.
Large org, resold/invoiced billing, pooled quotas, or HIPAA, DRZ, VPC-SC, and BYOID: Choose Gemini Enterprise plans (seat licenses or $0-seat pay-as-you-go; see Plans and pricing).
Developers, CI/CD pipelines, or direct per-token billing without organization seats: Choose Pay as you go (Gemini API) ($0 seat fees via Google Cloud or Google AI Studio; see API pricing).
Gemini Team plans
Per-seat quotas (Team Standard or Team Premium, up to 200 seats) in the Gemini Admin Console with zero Google Cloud setup.
Google Workspace accounts
Workspace pay-as-you-go prepaid credits ($0 seat fee, no seat caps, no Google Cloud project) and Workspace compatibility.
Gemini Enterprise plans
Unlimited seats, pooled 7-day quotas or pay-as-you-go, and full Google Cloud security and compliance governance.
Pay as you go (Gemini API)
Per-token billing with $0 seat fees through the Gemini Platform API (Google Cloud) or a Gemini API key (Google AI Studio).
Compare business access options
Section titled “Compare business access options”
Detail	Gemini Team plans	Google Workspace pay-as-you-go	Gemini Enterprise plans	Pay as you go (Gemini API)
Seats and eligibility	Up to 200 seats (eligible direct-online teams, with or without Workspace; excludes resold and net-terms billing)	No seat fee, no seat caps (paid direct-online card-paying Workspace Business/Enterprise orgs)	Unlimited seats (including resold and invoiced accounts)	No seat fee (developers, CI/CD, CLI and SDK)
Billing and usage	Per-seat subscription (Team Standard, or Team Premium with 5x usage); per-user 5-hour and weekly quota (see pricing)	$0 seat fee; consumption-only via shared prepaid credits (optional auto-reload)	Per-seat licenses (pooled 7-day quota + optional overages) or $0-seat pay-as-you-go (see pricing)	$0 seat fee; per-token Cloud Billing or Google AI Studio (see pricing)
Admin console	Gemini Admin Console (no Google Cloud setup)	Gemini Admin Console (no Google Cloud setup)	Gemini Admin Console (no GCP setup) or Google Cloud console (BYOID, DRZ, VPC-SC, Audit Logs, HIPAA)	Google Cloud console (Gemini Platform API) or Google AI Studio (Gemini API)
Models	Gemini Neon, Carbon, Helium, Hydrogen, and Orchestrator; Claude Sonnet 5.5 and Opus 5.5 via prepaid credits (FAQ)	Gemini Neon, Carbon, Helium, Hydrogen, and Orchestrator; Claude Sonnet 5.5 and Opus 5.5 via Allowed models	Gemini Neon, Carbon, Helium, Hydrogen, Orchestrator, plus Gemini Argon and Gemini 3.8 Flash (Cloud console; not on Team or Workspace); Claude 5.5 via opt-in	Google Cloud: Gemini (including Gemini Argon), Orchestrator, and Model Garden Claude
AI Studio key: Gemini models only
Terms and data use	Antigravity Terms (company data not used for training by default)	Antigravity Terms (company data not used for training by default)	Google Cloud Terms (not used for training)	Google Cloud: Google Cloud Terms (not used for training)
AI Studio: Gemini API Additional Terms

No Google Cloud project required for most teams

Gemini Team plans and Google Workspace pay-as-you-go run in the Gemini Admin Console under the Antigravity Terms of Service with no Google Cloud setup (see Plans and pricing). Gemini Enterprise and Google Cloud projects add Google Cloud billing, identity, data residency, and governance under the Google Cloud Terms of Service. Workspace prepaid credits don’t cover Google AI Studio.

Supported surfaces and shared workflows
Section titled “Supported surfaces and shared workflows”

Business and enterprise accounts use the same core workflows documented across the main docs, with organization policies layered on top:

Supported clients: Works in the Antigravity App, Antigravity CLI (agy) (interactive and headless agy -p), IDE extensions (VS Code, Visual Studio, Eclipse, JetBrains IDEs, Android Studio, Zed, and Xcode), and Python SDK.
Web and Mobile (Remote Control and Remote Agents): Available on eligible Gemini Team plans and Google Workspace pay-as-you-go when enabled by an administrator (off by default; see remote feature requirements). Antigravity Web and Antigravity Mobile aren’t supported on Gemini Enterprise accounts.
Not supported on work accounts: Standalone Antigravity IDE is for personal Google Accounts only.
Same core agent features: Use Projects, Git worktrees, Mentions, Artifacts, Skills, Rules, Subagents, Plugins, and multi-agent commands (/plan, /boost, /teamwork, /swarm)—governed by administrator MCP allowlists, /browser, sandboxing, and model policies.
Administration, security, and reference
Section titled “Administration, security, and reference”

Manage Gemini Team plans, Workspace pay-as-you-go, and certain Gemini Enterprise plans not managed in the Google Cloud console in the Gemini Admin Console. For Google Cloud–managed deployments, use the reference guides below:

Gemini Admin Console
Configure permission presets, browser and MCP controls, Remote Control, Hosted remote agents, allowed models, and prepaid credits.
Authentication
Sign in developers with Google Cloud SSO, Workforce Identity Federation (BYOID), headless ADC, or API keys.
Google Cloud console
Configure sandbox, file, browser, MCP, and multi-agent controls, prompt audit logging, and VPC Service Controls.
Models and hybrid execution
Review included Gemini models, enable Anthropic Claude partner models, and configure reasoning effort.
Networking and endpoints
Configure global, us, and eu regional endpoints, firewall/mTLS allowlists, and Private Service Connect.
Troubleshooting
Fix missing licenses, service agent errors, regional PSC certificate mismatches, and collect support logs.
Next
Gemini Team plans
About Google
Google products
Privacy
Terms