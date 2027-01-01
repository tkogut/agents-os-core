# Google Workspace accounts
Source URL: https://antigravity.google/docs/workspace

Google Workspace accountsappAntigravity AppBusinessGoogle Workspace accounts Antigravity App BusinessAntigravity App
Business
Access options
Google Workspace accounts
Copy Markdown
Google Workspace accounts
Section titled “Google Workspace accounts”

Use Google Antigravity with your Google Workspace @yourcompany.com account—no Google Cloud project required. A Workspace administrator can enable Antigravity in the Gemini Admin Console using Gemini Team plans, Pay-as-you-go prepaid credits, or both stacked together (standard Google Workspace subscriptions don’t bundle Antigravity usage automatically):

Gemini Team plans: Predictable per-user quotas (Team Standard or Team Premium, up to 200 seats), with or without Google Workspace.
Pay-as-you-go (prepaid credits): Shared prepaid credits with no seat fee or seat caps for eligible Google Workspace organizations.
Gemini Team plans
Section titled “Gemini Team plans”

Prefer predictable per-seat usage instead of (or stacked with) Workspace pay-as-you-go? Subscribe directly and manage seats in the Gemini Admin Console—no Google Cloud setup required:

Get Team Standard or Get Team Premium (5x more usage; see Plans and pricing).
Shared per-user quota: Each seat includes a per-user quota shared between Antigravity and Gemini agent.
Terms and privacy: Governed by the Antigravity Terms of Service and Google Privacy Policy; by default, data processed by Antigravity in Gemini Team plans is not used to train AI models.

See Gemini Team plans for full setup steps, included models, and compliance scope.

Pay-as-you-go eligibility
Section titled “Pay-as-you-go eligibility”

Gemini Team plans are not yet available for reseller-managed (resold) Google Workspace accounts or net-terms (invoiced) billing (see Gemini Team plans). Workspace pay-as-you-go with prepaid credits also has specific subscription requirements:

Status	Google Workspace subscriptions & capabilities
Eligible	Paid, card-paying Google Workspace Business (Starter, Standard, Plus) and Enterprise (Starter, Standard, Plus) subscriptions (or the Google AI Expanded Access add-on) purchased directly online in supported regions, with no seat cap.
Not eligible	Invoiced (offline terms), reseller-managed, non-card payment methods (such as PayPal or SEPA), free trials, and Education, Nonprofit, Frontline, or Essentials editions.
Compliance boundary	Doesn’t support BYOID / Workforce Identity Federation, regional data residency (DRZ), VPC Service Controls, self-serve Cloud Audit Logs (or CMEK on Cloud Logging buckets), or Google Cloud compliance offerings such as HIPAA.
Terms and privacy: Governed by the Antigravity Terms of Service and Google Privacy Policy; by default, data processed by Antigravity using prepaid credits is not used to train AI models.

If your organization falls outside these requirements, deploy Gemini Enterprise plans on Google Cloud or connect a Google Cloud project via the Gemini API instead.

Accounts and supported clients
Section titled “Accounts and supported clients”
Category	Details
Verified work accounts	Domain- or email-verified @yourcompany.com accounts. @gmail.com accounts (including personal and Google Workspace Individual) use individual plans.
Supported clients	Antigravity App, Antigravity CLI (agy), and IDE extensions (VS Code, Visual Studio, Eclipse, JetBrains IDEs, Android Studio, Zed, Xcode).
Built-in browser	Workspace pay-as-you-go and Gemini Team plans include the built-in browser and browser agent in the Antigravity App, enabled by default unless turned off in the Gemini Admin Console. Free-tier or unmanaged Google Workspace accounts (without Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, or a connected Google Cloud project) don’t include the built-in browser and use /browser with local Google Chrome (v144+).
Remote features	Remote Control and Remote Agents (antigravity.google.com/remote and Antigravity Mobile on Android, iOS, iPadOS) are available on pay-as-you-go or eligible Gemini Team plans once enabled by an admin (off by default; see remote feature requirements).
Not supported	Standalone Antigravity IDE is personal Google Accounts only; Antigravity Web and Antigravity Mobile aren’t supported for Gemini Enterprise accounts.

How credits work alongside other plans

Workspace prepaid credits don’t cover Google AI Studio (which requires a Google Cloud Billing account). Existing Gemini Enterprise licenses and Google Cloud project billing continue to work alongside Workspace plans.

Onboarding workflow
Section titled “Onboarding workflow”

Select your role to sign in or set up Antigravity for your organization:

For developers
For administrators
For developers
Sign in with a work account
Section titled “Sign in with a work account”

Install a supported client

Download the Antigravity App, install the Antigravity CLI, or add an IDE extension.

Sign in with your @yourcompany.com account

Antigravity App: Click Continue with Google and sign in with your @yourcompany.com account.
Antigravity CLI (agy): Run agy, select Continue with Google, and sign in with your @yourcompany.com account. Run /logout first if you need to switch accounts.
IDE extensions: Click Sign In and complete browser sign-in with your @yourcompany.com account.

Confirm or request your plan

What you see	What to do
Single plan	Antigravity selects your Workspace plan automatically—no action needed.
Multiple plans	On Select plan, pick <Tier name> for <Organization> under Your plans (for example, Google Workspace Business Standard for acme.com or Google AI Expanded Access for acme.com) and click Next.
No plan found	Click Get access through my organization (or Request access) to email your Workspace super administrator, or click Use a Google Cloud project ID to connect a Google Cloud project or Gemini Enterprise license. Once pay-as-you-go and prepaid credits are enabled, reopen Antigravity or open Settings > Account > Manage.

Accept the data-use notice

On your first business sign-in, review Terms of Service & Data Use and click Continue. Prompts and responses aren’t used to train models.

Manage your plan later
Section titled “Manage your plan later”
Switch plans or projects: Open Settings > Account in the Antigravity App and click Manage next to Your plan.
When credits run out: Ask your Workspace administrator to add prepaid credits or turn on auto-reload.
Available models: See Supported models below for included Gemini models and administrator-managed third-party models.
Start building
Section titled “Start building”

Once you’re signed in, explore core Antigravity workflows—or try a guided walkthrough in Learn with Antigravity:

Start your first project
Open a folder or isolated Git worktree in the App, run the CLI in your repository, or chat from your IDE.
Add context with @ mentions
Attach files, directories, symbols, and connected tools directly to your prompt.
Run slash commands
Draft a plan before editing with /plan, test web apps with /browser, or coordinate multi-agent /swarm runs.
Explore features, skills, and MCP
Browse all App and CLI features, connect MCP servers, and customize agent behavior with skills and rules.
Supported models
Section titled “Supported models”

Gemini Team plans and Google Workspace pay-as-you-go include these models, subject to your administrator’s Allowed models setting in Developer tools > Antigravity:

Gemini Carbon, Gemini Helium, Gemini Hydrogen, and Gemini Neon
Orchestrator: Available automatically in the App and CLI under All Gemini models or All models, including third-party models, with custom planner and executor selection in local sessions on Antigravity App v2.40.0+ and CLI v1.5.28+.
Claude Sonnet 5.5 (thinking) and Claude Opus 5.5 (thinking): Billed from your organization’s prepaid credit balance.

Gemini Argon and Gemini 3.8 Flash are available on Gemini Enterprise only.

Third-party models on work and business accounts

On Gemini Team plans, base plan quota covers Google Gemini models—third-party models require pay-as-you-go with prepaid credits. For full requirements across work and business accounts (as distinct from personal Google One plans), see How do I access third-party models with a work account?.

Google Workspace for Education
Section titled “Google Workspace for Education”

Eligible 18+ Google Workspace for Education users can access Antigravity in three ways:

Free tier: Sign in with your Education account where allowed by your institution.
Paid individual plans: Sign in with a personal @gmail.com account to subscribe to Google AI Pro or Google AI Ultra (see Plans).
University labs and departments: Connect a Google Cloud project or API key or deploy Gemini Enterprise in the Google Cloud console.

Gemini Admin Console pay-as-you-go isn’t available for Google Workspace for Education, and K–12 or under-18 accounts aren’t eligible to use Antigravity.

What’s next
Section titled “What’s next”
Networking and endpoints
Review required domains and endpoint guidance for Antigravity.
Troubleshoot sign-in and access
Resolve missing plans, unsupported subscription notices, exhausted prepaid balances, and sign-in messages.
Compare business and enterprise paths
Compare Workspace pay-as-you-go with Google Cloud projects (ADC, API keys, Python SDK, partner models) and Gemini Enterprise.
Plans and pricing
Review business pricing for Google Workspace pay-as-you-go, Gemini Enterprise, and Google Cloud.
Previous
Gemini Team plans
Next
Gemini Enterprise plans
About Google
Google products
Privacy
Terms