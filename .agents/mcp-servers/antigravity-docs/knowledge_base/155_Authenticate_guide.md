# Authenticate guide
Source URL: https://antigravity.google/docs/install?tab=cli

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

Antigravity CLI (agy) uses secure credentials and token profiles to communicate with the shared agent harness.

Local silent keyring sign-in
Section titled “Local silent keyring sign-in”

When launching agy on your local machine, the CLI attempts to access your operating system’s native secure keyring (such as Apple Keychain, Linux Secret Service/dbus, or Windows Credential Manager). If a valid token profile is found, the CLI authenticates your session silently without opening a browser.

If no saved session is found:

Run agy (or run /logout first if you need to switch accounts).
Choose your sign-in method:
Personal, Google Workspace, Google Cloud, or Cloud Identity accounts: Select Continue with Google and pick your personal plan, Google Workspace pay-as-you-go plan, Gemini Enterprise license, or Other billing options to connect a Google Cloud project (on earlier CLI versions, select Google OAuth for a personal account or Use a Google Cloud project → Continue with Google Cloud for business accounts).
BYOID / Workforce Identity Federation (WIF): Skip Continue with Google (selecting it can route you to the wrong tenant). Select Use Advanced SSO (Use advanced SSO config on earlier CLI versions), enter your administrator’s provider path or URL at the SSO Endpoint: prompt, and press ENTER.
Complete authentication in the web browser window that opens automatically.
Signing in and checking status from the shell
Section titled “Signing in and checking status from the shell”

You can sign in or verify your authentication status directly from your shell without starting the interactive TUI:

# Open a browser to sign in
agy login

# Print the sign-in URL and paste the authorization code (for headless or SSH environments)
agy login --no-browser

# Check whether you are signed in (exits 0 if signed in, 1 otherwise)
agy login --status

--no-browser and --status cannot be combined.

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

Export your key as GEMINI_API_KEY (add the command to ~/.zshrc or ~/.bashrc to persist across sessions):

macOS / Linux:

export GEMINI_API_KEY="your-api-key"

Windows PowerShell (current session):

$env:GEMINI_API_KEY = "your-api-key"

Windows PowerShell (persistent):

setx GEMINI_API_KEY "your-api-key"

Start the CLI:

agy

The CLI skips the sign-in screen and opens the main interface directly. The header shows Gemini API key instead of your account email:

Note

When authenticating with GEMINI_API_KEY, /logout has no effect because no account session is stored.

Point the CLI to a custom endpoint
Section titled “Point the CLI to a custom endpoint”

To send model requests to a different Gemini-compatible endpoint, set GOOGLE_GEMINI_BASE_URL:

macOS / Linux:

export GOOGLE_GEMINI_BASE_URL="https://your-endpoint.example.com"

Windows PowerShell:

$env:GOOGLE_GEMINI_BASE_URL = "https://your-endpoint.example.com"
Revert to default authentication
Section titled “Revert to default authentication”

To switch back to default account-based authentication:

Remove modelProvider from ~/.gemini/antigravity-cli/settings.json.
Restart the CLI to sign in to your account.

Note

The CLI cannot start if GEMINI_API_KEY is unset while modelProvider is still set to gemini.

Troubleshooting API key authentication
Section titled “Troubleshooting API key authentication”
Symptom	Cause	Resolution
The CLI exits at startup reporting that GEMINI_API_KEY is not set	modelProvider is gemini but the key is missing from the environment	Export GEMINI_API_KEY, or remove modelProvider to use the default authentication
The CLI signs in normally and ignores the setting	modelProvider holds an unrecognized value	gemini is the only accepted value. Check the spelling and restart the CLI
A key set through GOOGLE_API_KEY or a .env file has no effect	The CLI reads the credential only from GEMINI_API_KEY in the environment, and does not load .env files	Export GEMINI_API_KEY in your shell or shell profile
Requests fail mid-session with a generic model error	The key is invalid, revoked, or lacks access to the requested model	Verify the key in Google AI Studio. The CLI checks only that the key is non-empty at startup, so an unusable key only surfaces on the first conversation
Application Default Credentials (ADC)
Section titled “Application Default Credentials (ADC)”

For headless enterprise environments and automated terminal workflows, Antigravity CLI supports Google Cloud Application Default Credentials (ADC):

Generate local ADC credentials for your project:

gcloud auth application-default login --project {GCP_PROJECT}

Enable ADC by setting AGY_ADC_AUTH=true (and optionally GOOGLE_CLOUD_QUOTA_PROJECT and GOOGLE_CLOUD_LOCATION):

macOS / Linux:

export AGY_ADC_AUTH=true

Windows PowerShell:

$env:AGY_ADC_AUTH = "true"

To sign out of ADC, unset the variable and restart your terminal:

macOS / Linux:

unset AGY_ADC_AUTH

Windows PowerShell:

Remove-Item Env:AGY_ADC_AUTH
Managing your session (logging out)
Section titled “Managing your session (logging out)”

Terminating your session clears active credentials and local cache directories. To disconnect your account and purge saved authentication profiles from your operating system’s keyring, run /logout in the CLI prompt box or agy logout from your shell:

agy logout
Installation flags
Section titled “Installation flags”

When executing the CLI installation scripts (see Quickstart), you can append the following customization flags:

--skip-aliases: Bypasses shell profile alias purging (prevents the script from purging or updating legacy agy or antigravity shell aliases).
--skip-path: Bypasses shell profile PATH appending (prevents the script from modifying your shell profile’s dynamic environment variables).

On Windows, download the script first so that you can pass a flag to it. In PowerShell:

irm https://antigravity.google/cli/install.ps1 -OutFile install.ps1; powershell -ExecutionPolicy Bypass -File .\install.ps1 --skip-path; del install.ps1

In Command Prompt:

curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd --skip-path && del install.cmd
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