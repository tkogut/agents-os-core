# Pay as you go (Gemini API)
Source URL: https://antigravity.google/docs/gemini-api

Pay as you go (Gemini API)appAntigravity AppGet startedPay as you go (Gemini API) Antigravity App Get startedAntigravity App
Get started
Plans and billing
Pay as you go (Gemini API)
Copy Markdown
Pay as you go (Gemini API)
Section titled “Pay as you go (Gemini API)”

Pay only for the tokens you consume—with $0 seat fees and no subscription required—matching the API key tab on Plans and pricing. Choose the path that fits your workflow:

Gemini API (Google AI Studio)

Bring a personal Gemini API key billed per token through Google AI Studio—no Google Cloud project required.

Best for: Individual developers, fast prototyping, local CLI sessions, and Python SDK scripts.
Surfaces: Antigravity App (local chats, personal accounts), CLI, and Python SDK.

Set up a Gemini API key →

Gemini Platform API (Google Cloud)

Connect a Google Cloud project or Cloud API key billed to Cloud Billing under the Google Cloud Terms of Service.

Best for: Teams, CI/CD, regional endpoints (global, us, eu), telemetry off, and Model Garden partner models (Claude).
Surfaces: Antigravity App, CLI, IDE extensions, Python SDK, and headless ADC.

Connect a Google Cloud project →

Compare the two paths
Section titled “Compare the two paths”
Detail	Gemini API (Google AI Studio)	Gemini Platform API (Google Cloud)
Best for	Individuals, quick prototyping, local CLI and SDK scripts	Teams, production CI/CD, regional endpoints, and partner models
Supported surfaces	Antigravity App (local chats on personal accounts), CLI, Python SDK	Antigravity App, CLI, IDE extensions, Python SDK, headless ADC
Available models	Gemini models only (no Claude partner models or Orchestrator)	Gemini models (including Gemini Argon), Orchestrator, and Model Garden partner models (Claude)
Setup and billing	API key in Google AI Studio (no Google Cloud project)	Google Cloud project + Cloud Billing (aiplatform.googleapis.com), or a Google Cloud API key
Terms and data use	Gemini API Additional Terms of Service (data handling differs between free and paid AI Studio billing tiers)	Google Cloud Terms of Service (telemetry off; prompts and code aren’t used to train models)

Need team seat quotas or centralized organization controls?

Compare all work-account paths on Business overview: Gemini Team plans (Standard or Premium, up to 200 seats, zero Google Cloud setup), Google Workspace pay-as-you-go (shared prepaid credits in the Gemini Admin Console in supported regions, zero Google Cloud setup), or Gemini Enterprise plans (pooled quotas and Google Cloud compliance).

Path 1: Gemini API (Google AI Studio)
Section titled “Path 1: Gemini API (Google AI Studio)”

Use a personal Gemini API key from Google AI Studio to bill token usage directly to your Gemini API account with no Google Cloud project setup. Usage is governed by the Gemini API Additional Terms of Service and supports Gemini models only (no third-party partner models or Orchestrator).

Antigravity App
App
Antigravity CLI
CLI
Antigravity SDK
SDK
Antigravity App

Available for personal Google Accounts in the desktop Antigravity App (not supported on Google Workspace, Gemini Enterprise, Web, Mobile, IDE extensions, or over Remote Control).

Create an API key: Generate a Gemini API key in Google AI Studio.
Sign in to the desktop App: Sign in with your personal Google Account.
Add your key in Settings: Open Settings > Models > API Keys, paste your key into Gemini API Key, and press ENTER (or click outside the field) to save it to your OS credential store.
Relaunch Antigravity App: Click Relaunch next to Inactive — Relaunch to apply. After relaunch, the status changes to Active.

Your API key bills local conversations and commit message generation (Gemini models only) and doesn’t fall back automatically to your Antigravity plan quota on rate-limit or auth errors. Cloud (remote) conversations and voice features continue using your Antigravity plan. To switch back to plan quota, delete the saved key and relaunch. For key storage and full limitations, refer to Bring your own Gemini API key.

Path 2: Gemini Platform API (Google Cloud)
Section titled “Path 2: Gemini Platform API (Google Cloud)”

Connect a Google Cloud project to route requests through the Gemini Platform API (aiplatform.googleapis.com) under the Google Cloud Terms of Service. Telemetry is off, your prompts and code aren’t used to train models, Orchestrator is supported, and partner models (Anthropic Claude) appear automatically once enabled in Model Garden.

One-time Google Cloud project setup
Section titled “One-time Google Cloud project setup”

A project owner or administrator completes these steps once in the Google Cloud console:

Select or create a project: Choose an existing project or create a new one.
Verify Cloud Billing: Link the project to an active Cloud Billing account and optionally configure budget spend alerts.
Enable the API: Enable the Gemini Platform API (aiplatform.googleapis.com) (listed as Agent Platform API in the Google Cloud console) on the project.
Grant IAM access: Grant each developer the Agent Platform User (roles/aiplatform.user) role on the project (or a custom role containing aiplatform.endpoints.predict).
Enable partner models (optional): To use Anthropic Claude models, enable them in Model Garden for your project.
Connect your client
Section titled “Connect your client”
Antigravity App
App
Antigravity CLI
CLI
Antigravity SDK
SDK
Antigravity App

Works in the Antigravity App and IDE extensions (VS Code, Visual Studio, Eclipse, JetBrains IDEs, Android Studio, Zed, and Xcode):

Sign in with Google

Click Continue with Google and authenticate in your browser.

Already signed in? Open Settings > Account and click Manage next to Your plan.

Choose Google Cloud project billing

On Select plan, click Use a Google Cloud project ID and select Gemini platform API.

Enter your project ID and multi-region

Provide Google Cloud Project: Select or enter your Project ID (not the project display name).
Choose Region: Pick Global, United States, or Europe (single-zone regions such as us-central1 aren’t used here).
Click Next.

To switch projects or regions later, open Settings > Account > Manage.

Troubleshooting
Section titled “Troubleshooting”
Permission aiplatform.endpoints.predict denied: Ask a project administrator to grant your account the Agent Platform User (roles/aiplatform.user) IAM role on the project, and confirm Cloud Billing and aiplatform.googleapis.com are enabled.
Selected model is not supported in the selected location: Some preview models and image generation are available only in global. Sign out and sign back in with global, or choose another model (see Regional endpoints).
Anthropic Claude models don’t appear: On a Google Cloud project, Antigravity displays only partner models enabled in Model Garden. Google AI Studio API keys support Gemini models only.
GEMINI_API_KEY isn’t taking effect: In the CLI, verify "modelProvider": "gemini" is set in ~/.gemini/antigravity-cli/settings.json. In the desktop App, click Relaunch in Settings > Models > API Keys after saving or changing a key.
Related pages
Section titled “Related pages”
Plans and AI credits
Compare personal Free, Google AI Pro, and Ultra plans, baseline quotas, and AI credit overages.
Business overview
Compare Gemini Team plans, Workspace pay-as-you-go, Gemini Enterprise, and Gemini API options.
Google Workspace accounts
Enable Workspace pay-as-you-go with shared prepaid credits in the Gemini Admin Console—no Google Cloud project required.
Gemini Enterprise plans
Add pooled team quotas, centralized administrator controls, and Google Cloud compliance governance.
Previous
Plans and AI credits
Next
FAQ
About Google
Google products
Privacy
Terms