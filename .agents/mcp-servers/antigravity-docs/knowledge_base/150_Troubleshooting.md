# Troubleshooting
Source URL: https://antigravity.google/docs/business/troubleshooting

Business troubleshootingappAntigravity AppBusinessBusiness troubleshooting Antigravity App BusinessAntigravity App
Business
Administration and security
Troubleshooting
Copy Markdown
Business troubleshooting
Section titled “Business troubleshooting”

Use this guide to resolve common sign-in, plan selection, billing, IAM, policy, and regional networking issues across Gemini Team plans, Google Workspace, Gemini Enterprise, and Google Cloud deployments.

Common sign-in and license issues
Section titled “Common sign-in and license issues”
Sign-in and plan selection
Section titled “Sign-in and plan selection”
No plan found (or No plan found for this account)
Cause: Workspace pay-as-you-go isn’t set up yet, prepaid credits are at $0, Google Cloud Platform is turned off in the Google Admin console, or your Workspace subscription isn’t eligible.
Resolution: Click Get access through my organization (or Request access), or ask a Workspace super administrator to turn on Pay-as-you-go usage and add prepaid credits in the Gemini Admin Console (see Set up pay-as-you-go). To connect a Google Cloud project instead, click Use a Google Cloud project ID (see Gemini API).
Multiple plans or licenses appear during sign-in
Signed in with a personal account or personal plan instead of a business plan
BYOID sign-in fails in Android Studio
Billing, quotas, and prepaid credits
Section titled “Billing, quotas, and prepaid credits”
Pay-as-you-go isn’t available (subscription, free trial, or region error)
Error messages: "Antigravity is not currently available in your subscription.", "Pay-as-you-go isn't available for this account yet", "Pay-as-you-go usage isn't available during your free trial.", or "Pay-as-you-go isn't available in your region".
Cause: Your Google Workspace subscription is billed by invoice (offline terms), managed through a reseller (resold), uses a non-card payment method (such as PayPal or SEPA), is in a free trial, is in an unsupported country/region, or is on an ineligible edition (Education, Nonprofit, Frontline, or Essentials).
Resolution: Gemini Admin Console pay-as-you-go requires a paid, direct online, card-paying Business or Enterprise subscription (or the Google AI Expanded Access add-on) in a supported region. Resold accounts and net-terms (invoiced) billing are also not yet available for Gemini Team plans. End your free trial in admin.google.com to switch to a paid subscription, or deploy Gemini Enterprise plans (via the Google Cloud console, Google Cloud Sales, or your authorized reseller) or connect a Google Cloud project or API key.
Payment information or payment method needs updating
Organization’s prepaid credit balance is exhausted
5-hour or weekly per-user quota is exhausted (Gemini Team plans)
Weekly pooled quota is exhausted (with a reset time shown)
Gemini Enterprise and Google Cloud IAM
Section titled “Gemini Enterprise and Google Cloud IAM”
No Gemini Enterprise license was found for this project and location
Administrator can configure settings in the Google Cloud console, but can’t sign in
Service agent SERVICE_AGENT_EMAIL not found
Policies, tools, and networking
Section titled “Policies, tools, and networking”
Agent can’t read files outside the workspace folder
MCP tools, the built-in browser, or /browser aren’t available
x509 TLS certificate mismatch in us or eu regions
API provisioning order before purchasing licenses
Section titled “API provisioning order before purchasing licenses”

Caution

Enable discoveryengine.googleapis.com and businessaicode.googleapis.com before purchasing new subscriptions: New Gemini Enterprise subscription purchases in the Google Cloud console can fail to provision if the Discovery Engine API (discoveryengine.googleapis.com) and Business AI Code API (businessaicode.googleapis.com) aren’t enabled first (also enable the Gemini Platform API, aiplatform.googleapis.com, if using pay-as-you-go overages or third-party models). Enable the APIs in the Google Cloud console and wait about 5 minutes for propagation before completing your purchase.

Collect diagnostic logs for support
Section titled “Collect diagnostic logs for support”
Google Workspace administrators: Open a Tech or Billing case with Google Workspace Support from the Gemini Admin Console or Google Admin console (you don’t need a Google Cloud Support account).
Gemini Enterprise and Google Cloud administrators: Open a case with Google Cloud Support.
Developers and end users: Contact your organization’s IT administrator with the diagnostics below (or submit in-app feedback via Settings > Give Feedback with Attach Antigravity server logs selected).

Include any error message (and trace ID, if shown) along with the log file from your most recent session:

Antigravity CLI:
Linux and macOS: ~/.gemini/antigravity-cli/cli.log (earlier session logs are in ~/.gemini/antigravity-cli/log/)
Windows: %USERPROFILE%\.gemini\antigravity-cli\cli.log (earlier session logs are in %USERPROFILE%\.gemini\antigravity-cli\log\)
Antigravity App:
macOS: ~/Library/Logs/Antigravity/language_server.log (and main.log)
Linux: ~/.config/Antigravity/logs/language_server.log (and main.log)
Windows: %APPDATA%\Antigravity\logs\language_server.log (and main.log)
Related pages
Section titled “Related pages”
Gemini Admin Console
Configure permission presets, browser and MCP controls, and prepaid credits.
Gemini Enterprise plans
Review billing prerequisites, IAM roles, and AI developer tools setup.
Gemini API troubleshooting
Resolve aiplatform.endpoints.predict IAM errors and Model Garden availability.
Previous
Networking and endpoints
About Google
Google products
Privacy
Terms