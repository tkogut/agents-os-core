# Authenticate
Source URL: https://antigravity.google/docs/install

Authenticate2-0Antigravity AppGet StartedAuthenticate Antigravity App Get StartedAntigravity AppAntigravity CLIIDE Extensions
Get Started
Start here
Authenticate
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
IDE extensions
Authenticate
Section titled “Authenticate”

Antigravity uses a unified authentication layer across Antigravity App, Antigravity CLI, Antigravity for IDEs, and the Antigravity SDK. Signing in on one local surface shares your credentials across your local environment.

Need to install Antigravity first?

Follow the Quickstart to download and install Antigravity App, Antigravity CLI, an IDE Extension, or the Antigravity SDK.

Sign in by surface
Section titled “Sign in by surface”

Select your surface below to authenticate your account, switch credentials, or configure headless and enterprise environments.

Antigravity App
Antigravity CLI
For IDEs
Antigravity SDK
Personal Google Account
Section titled “Personal Google Account”
Launch Antigravity App.
Click Sign in to open the browser authentication flow.
Complete the browser-based OAuth flow using your personal Google Account (Free, Pro, or Ultra plan).
Once authenticated, the browser redirects back to Antigravity App. On first launch (v2.30.0+), select what best describes your work (or click Skip for the default Software Engineering setup) and confirm Terms & Data Use to configure your initial interface layout and starter prompts on Home (refer to Get started).

Signing in with a Google Workspace account?

Google Workspace plans don’t include Antigravity plans. To compare your options, including paying as you go with your own Google Cloud project, refer to Google Workspace accounts.

Gemini Enterprise & Google Cloud Account
Section titled “Gemini Enterprise & Google Cloud Account”

Google Antigravity uses a single sign-on (SSO) flow for business accounts. You can use a Gemini Enterprise license or pay as you go with your own Google Cloud project:

Start Antigravity App and select Use Business Account (subject to the Google Cloud Terms of Service). If you’ve signed in before, select Other sign-in options first.
Under Business Account Sign In, choose your organization’s sign-in method:
Standard Google Cloud, Google Workspace, or Cloud Identity accounts: Click Continue with Google Cloud.
BYOID / Workforce Identity Federation (WIF): Skip Continue with Google Cloud (selecting it can route you to the wrong tenant). Expand Use Advanced SSO Config, paste your administrator’s provider resource name into WIF Config, and click Sign In with SSO.
Complete authentication in your browser.
In Select Billing Model, choose how you pay:
Subscription: Select the Gemini Enterprise license linked to your project. If it isn’t listed, select Other License to self-assign a license by entering your Google Cloud Project ID and selecting a location (global, us, or eu).
Pay As You Go: Enter your Google Cloud Project ID and choose a region to pay per token without a Gemini Enterprise license (refer to Pay As You Go).

Note

Project Switching & Governance: To switch to a different Google Cloud project or location, log out of Antigravity App and log back in to select your new project or region. Ensure the Gemini Enterprise API (aiplatform.googleapis.com) is enabled in your project. See the Enterprise guide for full administrator setup, BYOID/WIF, and VPC Service Controls details.

Application Default Credentials (ADC)
Section titled “Application Default Credentials (ADC)”

For automated or headless workflows, you can authenticate Antigravity App using Google Cloud Application Default Credentials:

Generate local Application Default Credentials for your project:
gcloud auth application-default login --project {GCP_PROJECT}
Enable ADC in Antigravity App using either option:
Launch from a terminal with export AGY_ADC_AUTH=true.
Or enable the enableAdc user setting in ~/.gemini/config/config.json:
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

Configure Gemini 4 Neon, Gemini 4 Carbon, Gemini 4 Hydrogen, Claude, and reasoning effort.

CLOUD & APIS
Build with Google

Connect Vertex AI, Cloud Run, Firebase, and Google Cloud MCP tools.

Previous
Quickstart
Next
Choose a model
About Google
Google Products
Privacy
Terms