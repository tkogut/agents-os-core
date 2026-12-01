# Authenticate guide
Source URL: https://antigravity.google/docs/install?tab=cli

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

Antigravity CLI (agy) uses secure credentials and token profiles to communicate with the shared agent harness.

Local silent keyring sign-in
Section titled “Local silent keyring sign-in”

When launching agy on your local machine, the CLI attempts to access your operating system’s native secure keyring (such as Apple Keychain, Linux Secret Service/dbus, or Windows Credential Manager). If a valid token profile is found, the CLI authenticates your session silently without opening a browser.

If no saved session is found:

Run agy and select your login method: Google OAuth for a personal Google Account, or Use a Google Cloud project for Gemini Enterprise or pay-as-you-go billing. (If you’ve signed in before, select Other sign-in options first. If you use a Google Workspace account without Gemini Enterprise, refer to Google Workspace accounts.)
If you selected Use a Google Cloud project, choose your sign-in method:
Standard Google Cloud, Google Workspace, or Cloud Identity accounts: Select Continue with Google Cloud.
BYOID / Workforce Identity Federation (WIF): Skip Continue with Google Cloud (selecting it can route you to the wrong tenant). Select Use advanced SSO config, enter your administrator’s provider resource name at the SSO Endpoint: prompt, and press ENTER.
Complete authentication in the web browser window that opens automatically.
Remote SSH OAuth flow
Section titled “Remote SSH OAuth flow”

When running over SSH, the CLI detects the remote connection environment. Because it cannot launch a local web browser, the CLI initiates a manual URL loop:

Launch agy in your remote terminal session.
The CLI detects the SSH environment and prints a unique, secure authorization URL.
Copy this URL and paste it into a web browser on your local machine.
Sign in with your approved credentials and complete the authentication.
The browser displays a unique alphanumeric authorization code.
Copy this code, return to your remote SSH terminal, and paste it into the prompt.
Using a Gemini API key
Section titled “Using a Gemini API key”

Run Antigravity CLI with your own Gemini API key instead of a signed-in Google account. Model requests go directly to the Gemini API, and the CLI never establishes an account session. This suits headless and CI runs, where no browser is available to complete a sign-in. Create a key in Google AI Studio.

To use a Gemini API key, you have to set a provider and an environment variable with the API key. Only setting a GEMINI_API_KEY environment variable on its own has no effect.

Enable the Gemini API key
Section titled “Enable the Gemini API key”

Set modelProvider to gemini in ~/.gemini/antigravity-cli/settings.json:

{
  "modelProvider": "gemini"
}

Export your key as GEMINI_API_KEY:

export GEMINI_API_KEY="your-api-key"

This applies to the current shell only. Add the same line to your shell profile, such as ~/.zshrc or ~/.bashrc, to persist it across sessions.

Start the CLI:

agy

The CLI skips the sign-in screen and opens the main interface directly. The header shows Gemini API key instead of your account email:

Note: When you use the authentication with a GEMINI_API_KEY, /logout has no effect because there is no stored session to clear.

Point the CLI to a custom endpoint
Section titled “Point the CLI to a custom endpoint”

To send model requests to a different Gemini-compatible endpoint, set the GOOGLE_GEMINI_BASE_URL environment variable:

export GOOGLE_GEMINI_BASE_URL="https://your-endpoint.example.com"
Revert to default authentication
Section titled “Revert to default authentication”

If you want to revert back to using the default account based authentication:

Remove modelProvider from ~/.gemini/antigravity-cli/settings.json.
Restart the CLI to sign in to your account.

Note: The CLI cannot start if you unset the GEMINI_API_KEY environment variable, but still have the modelProvider set to gemini.

Troubleshooting API key authentication
Section titled “Troubleshooting API key authentication”
Cards
Table
Symptom	Cause	Resolution
Application Default Credentials (ADC)
Section titled “Application Default Credentials (ADC)”

For headless enterprise environments and automated terminal workflows, Antigravity CLI supports Google Cloud Application Default Credentials (ADC):

Generate local ADC credentials for your project:
gcloud auth application-default login --project {GCP_PROJECT}
Enable ADC in the CLI by setting AGY_ADC_AUTH=true (and optionally GOOGLE_CLOUD_QUOTA_PROJECT and GOOGLE_CLOUD_LOCATION):
export AGY_ADC_AUTH=true
To sign out of ADC on the CLI, unset the environment variable (unset AGY_ADC_AUTH) and restart your terminal session.
Managing your session (logging out)
Section titled “Managing your session (logging out)”

Terminating your session clears active credentials and local cache directories. To disconnect your account and purge saved authentication profiles from your operating system’s keyring, run the following command in the CLI prompt box:

/logout
Installation flags
Section titled “Installation flags”

When executing the CLI installation scripts (see Quickstart), you can append the following customization flags:

--skip-aliases: Bypasses shell profile alias purging (prevents the script from purging or updating legacy agy or antigravity shell aliases).
--skip-path: Bypasses shell profile PATH appending (prevents the script from modifying your shell profile’s dynamic environment variables).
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