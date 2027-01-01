# Authentication
Source URL: https://antigravity.google/docs/business/authentication

Enterprise authenticationappAntigravity AppBusinessEnterprise authentication Antigravity App BusinessAntigravity App
Business
Administration and security
Authentication
Copy Markdown
Enterprise authentication
Section titled “Enterprise authentication”

Antigravity uses a unified authentication layer across its business-supported clients:

Supported: Antigravity App, Antigravity CLI (agy), and Antigravity IDE extensions (VS Code, Visual Studio, Eclipse, JetBrains IDEs, Android Studio, Zed, and Xcode).
Not supported: Antigravity Web and Antigravity Mobile are not supported for Gemini Enterprise accounts (eligible Gemini Team and Google Workspace pay-as-you-go accounts can use Web and Mobile on Android, iOS, and iPadOS when remote features are enabled), and the standalone Antigravity IDE is for personal Google Accounts only.

Deployment scope

Workforce Identity Federation (BYOID) and Application Default Credentials (ADC) apply to Google Cloud–managed Gemini Enterprise and Google Cloud project deployments. Gemini Team plans, Google Workspace pay-as-you-go, and Gemini Admin Console deployments use Continue with Google (Google Workspace / Cloud Identity SSO).

Choose an authentication method
Section titled “Choose an authentication method”

Choose the tab below that matches your organization’s identity setup:

Google Cloud SSO
BYOID and WIF
ADC (Headless)
API Keys
Google Cloud SSO
Sign in with Google Cloud SSO
Section titled “Sign in with Google Cloud SSO”

Use unified Google sign-in for Google Workspace pay-as-you-go, Gemini Enterprise licenses, and Google Cloud project Pay As You Go:

Start sign-in in your client

Antigravity App: Click Continue with Google.
Antigravity CLI (agy): Run agy and select Continue with Google (run /logout first if switching accounts). On earlier CLI versions, select Use a Google Cloud project → Continue with Google Cloud.
IDE extensions: Click Sign In (and choose Sign in with Gemini Enterprise if prompted).

Authenticate in your browser

Complete sign-in with your work or Google Workspace account.

Choose your plan or Google Cloud project

Single-plan accounts (such as Workspace pay-as-you-go) are selected automatically. Otherwise, pick a billing option on Select plan and click Next:

Option	What to choose
Your plans (Workspace / Gemini Admin Console)	Pick <Tier name> for <Organization> (for example, Google Workspace Business Standard for acme.com, Gemini Enterprise Standard for acme.com, or Google AI Expanded Access for acme.com).
Your plans (Google Cloud console)	Pick Gemini Enterprise <Edition> - <project-id> with Location: Global, United States, or Europe.
Use a Google Cloud project ID (CLI: Other billing options) → Gemini Enterprise	Enter your Google Cloud Project ID and location (Global/global, United States/us, or Europe/eu) to discover or self-assign a license.
Use a Google Cloud project ID → Gemini platform API (CLI: Pay As You Go)	Enter your Google Cloud Project ID and multi-region (Global, United States, or Europe) to pay per token without a Gemini Enterprise license.

Note

Switch plans later: In the Antigravity App, open Settings > Account and click Manage next to Your plan.
CLI project defaults: The CLI saves your selected project and location under gcp in ~/.gemini/antigravity-cli/settings.json. Run /logout and sign back in to change projects or regions in the CLI.
Next steps
Section titled “Next steps”
Admin controls and security
Configure centralized Gemini Enterprise policies for file access, sandboxing, MCP, browser use, and multi-agent commands.
Troubleshooting
Resolve missing licenses, service agent errors, and regional PSC TLS issues.
Previous
Gemini Admin Console
Next
Enterprise security and governance
About Google
Google products
Privacy
Terms