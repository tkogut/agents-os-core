# Authenticate
Source URL: https://antigravity.google/docs/install

AuthenticateappAntigravity AppGet startedAuthenticate Antigravity App Get startedAntigravity AppAntigravity MobileAntigravity CLIIDE extensions
Get started
Start here
Authenticate
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
IDE extensions
Authenticate
Section titled “Authenticate”

Antigravity uses a unified authentication layer across Antigravity App, Antigravity Mobile, Antigravity CLI, and Antigravity for IDEs, so signing in on one local surface shares your credentials across your local environment, and signing in with the same Google Account on mobile links your remote sessions and paired Remote Control hosts. The Antigravity SDK authenticates per application using API keys, Google Cloud Application Default Credentials (ADC), or local models.

Need to install Antigravity first?

Follow the Quickstart to download and install Antigravity App, Antigravity Mobile, Antigravity CLI, an IDE Extension, or the Antigravity SDK.

Sign in by surface
Section titled “Sign in by surface”

Select your surface below to authenticate your account, switch credentials, or configure headless and enterprise environments.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
For IDEs
IDEs
Antigravity SDK
SDK
Personal Google Account
Section titled “Personal Google Account”
Launch Antigravity App.
Click Sign in to open the browser authentication flow.
Complete the browser-based OAuth flow using your personal Google Account (Free, Pro, or Ultra plan).
Complete the redirect back to Antigravity App. On first launch, pick your work role (or click Skip for Software Engineering) and confirm Terms & Data Use to set your initial interface layout and starter prompts (Get started).

Work accounts and personal API keys

Google Workspace account: Follow user onboarding to sign in or request access, or administrator setup to enable pay-as-you-go prepaid credits.
Bring your own Gemini API key (personal accounts only): Add a personal key in Settings > Models > API Keys to bill local conversations to your Gemini Developer API account (setup and limitations).
Business, Google Workspace, and Gemini Enterprise account
Section titled “Business, Google Workspace, and Gemini Enterprise account”

Google Antigravity uses a single sign-on (SSO) flow for business accounts across Google Workspace pay-as-you-go, Gemini Enterprise, and Google Cloud projects:

Start Antigravity App and select your sign-in method:
Google Workspace, Google Cloud, or Cloud Identity: Click Continue with Google.
BYOID / Workforce Identity Federation (WIF): Skip Continue with Google (it can route to the wrong tenant). Click Use enterprise SSO (Workforce Identity Federation), paste your organization’s Workforce Identity Federation URL, and click Sign in with SSO.
Complete authentication in your browser.
If your account has multiple business plans, choose how your session is billed on Select plan and click Next (single-plan accounts are selected automatically):
Your plans: Select your Google Workspace pay-as-you-go, Gemini Admin Console, or Google Cloud console Gemini Enterprise license.
Use a Google Cloud project ID: Select Gemini Enterprise (enter a Project ID and Global, United States, or Europe location) or Gemini platform API (Pay As You Go).

Switching plans or projects

Open Settings > Account and click Manage next to Your plan (or run /logout in the CLI). Direct Google Cloud project connections require the Gemini Platform API (aiplatform.googleapis.com). See the Enterprise guide for admin setup, BYOID/WIF, and VPC Service Controls.

Application Default Credentials (ADC)
Section titled “Application Default Credentials (ADC)”

For automated or headless workflows, authenticate Antigravity App using Google Cloud Application Default Credentials:

Generate local Application Default Credentials for your project:

gcloud auth application-default login --project {GCP_PROJECT}

Enable ADC using an environment variable or your config file:

macOS / Linux:

export AGY_ADC_AUTH=true

Windows PowerShell:

$env:AGY_ADC_AUTH = "true"

Or set enableAdc in ~/.gemini/config/config.json:

{
  "userSettings": {
    "enableAdc": true
  }
}
Next steps
Section titled “Next steps”
GET STARTED
Quickstart

Install Antigravity and complete your first end-to-end agent workflow.

MODELS
Choose a model

Configure Gemini Neon, Gemini Carbon, Gemini Helium, Gemini Hydrogen, Claude, and reasoning effort.

CLOUD & APIS
Build with Google

Connect Vertex AI, Cloud Run, Firebase, and Google Cloud MCP tools.

Previous
Quickstart
Next
Choose a model
About Google
Google products
Privacy
Terms