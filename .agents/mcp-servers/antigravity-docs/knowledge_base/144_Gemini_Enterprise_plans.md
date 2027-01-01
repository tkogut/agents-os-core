# Gemini Enterprise plans
Source URL: https://antigravity.google/docs/enterprise

Gemini Enterprise plansappAntigravity AppBusinessGemini Enterprise plans Antigravity App BusinessAntigravity App
Business
Access options
Gemini Enterprise plans
Copy Markdown
Gemini Enterprise plans
Section titled “Gemini Enterprise plans”

Deploy Google Antigravity with Gemini Enterprise for unlimited seats, pooled model quotas (shared across Gemini and Antigravity) or usage-based pay-as-you-go billing, and centralized administrator controls under the Google Cloud Terms of Service.

Manage Gemini Enterprise in the Gemini Admin Console (no Google Cloud project required) or in the Google Cloud console when you need BYOID, regional data residency, VPC Service Controls, CMEK, Cloud Audit Logs, or regulated compliance.

Gemini Team plans eligibility: resold accounts and net-terms billing

Gemini Team plans and Workspace pay-as-you-go are not yet available for reseller-managed (resold) Google Workspace accounts or net-terms (invoiced) billing. If your organization uses a resold account or invoiced billing—and you were redirected here from a Gemini Team sign-up link—follow the Gemini Enterprise setup workflow (via the Google Cloud console, Google Cloud Sales, or your authorized reseller) or connect a Google Cloud project via the Gemini API.

Looking for smaller team plans or $0-seat-fee usage billing?

You don’t need Gemini Enterprise to use Antigravity at work. Eligible direct-online teams—with or without Google Workspace (up to 200 seats, excluding resold accounts and net-terms billing)—can subscribe to Gemini Team plans, eligible Workspace organizations can also enable Workspace pay-as-you-go, and developers can bill per token via the Gemini API.

Choose your deployment model
Section titled “Choose your deployment model”

Compare the Gemini Admin Console (Google-hosted, no customer-managed GCP project) and Google Cloud console (full GCP governance) before setting up:

Capability	Gemini Admin Console	Google Cloud console
Admin console and GCP setup	Managed in gemini.admin.google.com—no customer-managed GCP project required	Managed in the Google Cloud console (requires a GCP project, API enablement, and IAM roles)
Terms of Service	Google Cloud Terms of Service	Google Cloud Terms of Service
Pooled quotas and billing	Pooled 7-day quota across seats (Standard/Plus) or Pay-as-you-go; invoiced or upgraded self-serve Cloud Billing	Pooled 7-day quota across seats (Standard/Plus) or Pay-as-you-go; invoiced or upgraded self-serve Cloud Billing
Identity	Google SSO (Google Workspace or Cloud Identity) (BYOID/WIF not supported today)	Google Cloud SSO and Workforce Identity Federation (BYOID)
Regional data residency (DRZ)	Not supported today (global endpoint only)	Supported (global, us, eu multi-regions; see Gemini Enterprise locations)
VPC Service Controls (VPC-SC)	Not supported today	Supported
Audit logging and CMEK	Not self-serve today (prompt/response compliance logging enabled on request; no CMEK)	Supported (Cloud Audit Logs; CMEK applies to Cloud Logging buckets in your project, not inference)
Regulated compliance	Not supported today (no HIPAA BAA)	HIPAA covered where eligible (see Google Cloud compliance for current certifications)
Supported editions
Section titled “Supported editions”

Antigravity is included with these Gemini Enterprise editions—no separate Antigravity add-on license is required:

Edition	Licensing & quota	Billing account requirement
Gemini Enterprise Standard or Plus (per-seat subscriptions)	Per-seat monthly subscription with a 7-day rolling quota pool across seats (for first-party Gemini models only) plus optional pay-as-you-go overages	Gemini Admin Console billing, an invoiced Cloud Billing account (or subaccount), or an upgraded self-serve Cloud Billing account with prepaid credits
Gemini Enterprise Pay-as-you-go	$0 seat fee and no included quota; all usage is billed by token consumption with centralized Gemini Enterprise admin controls	Invoiced Cloud Billing account, or an upgraded self-serve Cloud Billing account with prepaid credits

Note

Upgrade Google Cloud Free Trial billing accounts to a paid Cloud Billing account before activating AI developer tools (free-trial Gemini Enterprise subscriptions include a limited AI developer tools quota only when linked to an invoiced billing account).

Administrator setup workflow
Section titled “Administrator setup workflow”

Select where your organization administers Gemini Enterprise:

Gemini Admin Console
Google Cloud console
Gemini Admin Console

If your organization manages Gemini Enterprise licenses in gemini.admin.google.com with no customer-managed Google Cloud project:

Area	Details
Included by default	Antigravity access is included automatically and turned on by default with each assigned Gemini Enterprise Standard or Plus license—no separate Antigravity license required.
Shared weekly usage pool	Antigravity shares a weekly usage pool (and any single-user limit configured in the Gemini Admin Console) with Gemini. Pay-as-you-go licenses bill every request by consumption.
Admin controls	Configure permission presets (Request Review, Auto [default], or Turbo), browser use, MCP servers, Plug-ins (Allow plug-ins and Marketplace), and model availability under Developer tools > Antigravity (see Gemini Admin Console). Policy changes apply organization-wide within 5 minutes, or immediately on restart.
Voice dictation and logging	Built-in voice dictation is included in the Antigravity App and CLI. Compliance logging is enabled per customer on request via Google Cloud Support or your account team.
Models	First-party Gemini models (Gemini Carbon, Gemini Neon, Gemini Helium, and Gemini Hydrogen) are enabled by default on the global endpoint, with opt-in Anthropic Claude Opus 5.5 and Claude Sonnet 5.5 (off by default; requires pay-as-you-go and accepting Google Cloud Anthropic terms). (Gemini Argon is available in the Google Cloud console and Gemini Platform API only.)
When to use Google Cloud console	Use the Google Cloud console path if you need Gemini Argon, regional endpoints (us or eu; see Gemini Enterprise locations), Workforce Identity Federation (BYOID), VPC Service Controls, self-serve Cloud Audit Logs (with CMEK on Cloud Logging buckets), or Google Cloud compliance offerings such as HIPAA.
How licenses appear at sign-in
Section titled “How licenses appear at sign-in”

When users sign in with Continue with Google (see Enterprise authentication), Antigravity selects their plan automatically if only one business plan is available.

When multiple plans are available, Select plan lists them under Your plans:

Gemini Admin Console and Google Workspace: Shows <Tier name> for <Organization> (for example, Google Workspace Business Standard for acme.com or Gemini Enterprise Standard for acme.com).
Google Cloud console: Shows Gemini Enterprise <Edition> - <project-id> (for example, Gemini Enterprise Plus - acme-cloud-prod) with Location: Global, United States, or Europe.
Auto-assigned project licenses: If your license isn’t listed yet, click Other plans → Gemini Enterprise, enter your Google Cloud project ID and location, and click Next.

You can’t use a Gemini Admin Console license and a Google Cloud console license in the same session.

Google Cloud admin guide

Full Google Cloud prerequisites, custom IAM roles, and billing configuration. Set up Gemini Enterprise

AI developer tools overview

Supported editions, compliance scope, and regional data residency details. Read the Google Cloud overview

Next steps
Section titled “Next steps”
Authentication (SSO, WIF, ADC, API keys)
Sign in developers across Antigravity App, CLI, and IDE extensions.
Admin controls and security
Configure file access, sandbox, browser, MCP allowlists, audit logging, and VPC-SC.
Previous
Google Workspace accounts
Next
Gemini Admin Console
About Google
Google products
Privacy
Terms