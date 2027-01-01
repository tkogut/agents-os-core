# FAQ
Source URL: https://antigravity.google/docs/faq

FAQappAntigravity AppGet startedFAQ Antigravity App Get startedAntigravity App
Get started
Help and resources
FAQ
Copy Markdown
FAQ
Section titled “FAQ”

Answers to common questions about sign-in and accounts, plans and quotas, business and Google Workspace, geographical availability, privacy and usage policies, features and compatibility, and support.

Sign-in and accounts
Section titled “Sign-in and accounts”
Why can’t I sign in with my personal Google Account?
Section titled “Why can’t I sign in with my personal Google Account?”

Personal Google Accounts (such as @gmail.com addresses) can use Google Antigravity on any individual plan, including the free tier (business plans such as Gemini Team plans and Google Workspace pay-as-you-go require a work account). If sign-in fails, check the following:

Location: Your account must be associated with a country or territory where Antigravity is available. Refer to What is Google Antigravity’s geographical availability? to check your country.
Age: Antigravity is unavailable to users under 18. Refer to Why is my age unverified? if you believe this to be in error.
Account type: Work or school accounts managed by an organization, such as Google Workspace accounts, aren’t personal Google Accounts. Refer to Can I use Antigravity with my Google Workspace account?
Why is my age unverified?
Section titled “Why is my age unverified?”

Currently, Antigravity is unavailable to users under 18. If you meet the minimum age requirement, you can verify your age to continue using Antigravity.

How do I sign in with a Google Cloud project?
Section titled “How do I sign in with a Google Cloud project?”

To pay per token with your own Google Cloud project, follow Pay As You Go. To sign in with a Gemini Enterprise license, follow Gemini Enterprise plans.

Plans and quotas
Section titled “Plans and quotas”
What are the model rate limits?
Section titled “What are the model rate limits?”

Refer to the Plans documentation for more details.

How do I upgrade to a paid Google AI plan?
Section titled “How do I upgrade to a paid Google AI plan?”

Paid Google AI Pro and Google AI Ultra subscriptions are for personal @gmail.com consumer accounts only (not Google Workspace or enterprise accounts—for work accounts, see Business plans and pricing). They include higher quota entitlements and additional frontier models that may not be included in free trials (refer to Plans for details). To upgrade:

Free or Google AI Plus users: Subscribe to a paid Google AI Pro or Google AI Ultra plan on Google One.
Google AI Pro trial users: Submit a request to cancel your trial and switch to a paid Google AI Pro plan, or upgrade directly to a paid Google AI Ultra plan on Google One. For memberships through third-party partners, Pixel Pass, or Google Fi, learn how to manage third-party subscriptions.
Business and Google Workspace
Section titled “Business and Google Workspace”
Can I use Antigravity with my Google Workspace account?
Section titled “Can I use Antigravity with my Google Workspace account?”

Yes. Google Workspace subscriptions don’t include Antigravity usage, higher rate limits, or AI credits—even if your organization subscribes to a Workspace plan with Gemini features. Instead, Workspace organizations can get Antigravity in two ways without needing a Google Cloud project:

Gemini Team plans (up to 200 seats, available to eligible direct-online teams with or without Google Workspace; resold accounts and net-terms billing are not yet available): Team Standard or Team Premium (5x more usage) with per-user usage shared with Gemini agent (see Plans and pricing). The Antigravity Terms of Service govern usage, and by default, your company data is not used to train AI models.
Pay-as-you-go (no seat license required, no seat caps; requires a Google Workspace account): A Workspace super administrator turns on pay-as-you-go and purchases shared prepaid credits in the Gemini Admin Console so developers can sign in with their @yourcompany.com accounts under the Antigravity Terms of Service.

Organizations that need more than 200 seats, regional data residency (us or eu), API keys, or pooled per-seat quotas can also connect a Google Cloud project or deploy Gemini Enterprise. For setup and sign-in steps, refer to Google Workspace accounts.

Why can’t I sign in with my enterprise account?
Section titled “Why can’t I sign in with my enterprise account?”

If you use Antigravity through a Gemini Enterprise subscription, your organization’s administrator must give your account access before you can sign in. If sign-in fails, check the following:

Business or enterprise plan: Sign in with Continue with Google using your work account (or Use enterprise SSO (Workforce Identity Federation)). Your administrator must assign you a Gemini Enterprise or Gemini Team plan license (or enable Google Workspace pay-as-you-go with prepaid credits). If No plan found appears on Select plan, select Get access through my organization or contact your administrator.
AI developer tools: AI developer tools may be turned off by default in Gemini Enterprise. Your administrator must turn them on for the region where your subscription is provisioned.
Identity: If your email address exists with more than one identity provider, sign in with the identity that matches your Gemini Enterprise license.
Product: Business and enterprise sign-in works in the Antigravity App, Antigravity CLI, and Antigravity IDE extensions. Eligible Gemini Team plans and Google Workspace pay-as-you-go accounts also support Remote Control and Remote Agents (including on Antigravity Mobile for Android, iOS, and iPadOS) when enabled by your administrator (off by default; see remote feature requirements). Antigravity Web and Antigravity Mobile aren’t supported for Gemini Enterprise accounts, and the standalone consumer Antigravity IDE is for personal Google Accounts only.

If your organization uses Google Workspace without Gemini Enterprise, refer to Google Workspace accounts instead. For Gemini Enterprise setup steps and more troubleshooting, refer to Enterprise troubleshooting.

How do I access third-party models with a work account?
Section titled “How do I access third-party models with a work account?”

For work and business accounts (Google Workspace, Gemini Team plans, Gemini Enterprise, and Google Cloud), third-party partner models such as Claude aren’t included in the free tier or in Gemini Team plan base quotas. Your organization must be on a plan with pay-as-you-go enabled:

Google Workspace (with or without a Gemini Team plan): Your administrator turns on Pay-as-you-go and adds prepaid credits in the Gemini Admin Console (Usage & spend), then enables third-party models under Developer tools > Antigravity (see Google Workspace accounts). Usage bills directly from your organization’s prepaid credit balance.
Standalone Gemini Team plans (Team Standard or Team Premium): Base plan quota covers Google Gemini models only. To unlock third-party models, your administrator enables Pay-as-you-go with prepaid credits in the Gemini Admin Console (see Gemini Team plans).
Google Cloud and Gemini Enterprise: Connect Antigravity to an eligible Google Cloud billing project with pay-as-you-go enabled (see Gemini Enterprise plans or Gemini API). For Gemini Enterprise managed in the Gemini Admin Console, administrators enable pay-as-you-go, turn on third-party models under Developer tools > Antigravity > Model availability, and accept the Google Cloud third-party model terms for Anthropic.

Personal Google Accounts & eligibility

Personal Google Accounts (Google One): Google AI Pro and Google AI Ultra subscriptions follow separate consumer model availability—see Plans and Models.
Workspace eligibility: Direct-online Google Workspace customers can enable pay-as-you-go self-serve. Invoiced, resold, Education, and Nonprofit organizations should contact their Google sales representative or reseller.
Where can I find additional information for Google Workspace users?
Section titled “Where can I find additional information for Google Workspace users?”

For Workspace-specific FAQs, including eligibility, administrator setup, and plan management, visit the Google Workspace Help Center.

Geographical availability
Section titled “Geographical availability”
What is Google Antigravity’s geographical availability?
Section titled “What is Google Antigravity’s geographical availability?”

Google Antigravity is available in the following countries and territories. If you’re not in one of these countries or territories, you can’t use Google Antigravity at this time:

Note

Important: Check the country listed on the Google Terms of Service page. If this is the wrong country, you can submit a request to change your associated region.

Gemini Team plans and Google Workspace pay-as-you-go availability

To maintain platform reliability, capacity, and security, Gemini Team plans (Team Standard and Team Premium) and Pay-as-you-go in the Gemini Admin Console are available to eligible organizations in select regions. Organizations in unsupported regions can deploy Gemini Enterprise plans via the Google Cloud console or connect a Google Cloud project via the Gemini API instead.

Antigravity Mobile availability

Antigravity Mobile (Android, iOS, and iPadOS) is available in all supported countries and territories listed below, except the European Economic Area (EEA)—including all European Union (EU) member states, Iceland, Liechtenstein, and Norway—the United Kingdom (UK), and Switzerland (including associated territories). In those regions, Google Antigravity remains supported on desktop (macOS, Windows, Linux, and Googlebook), the web, the IDE, and the CLI. See Antigravity Mobile eligibility for full device and account details.

Americas (51 countries and territories)
Europe (47 countries and territories)
Africa (56 countries and territories)
Asia (44 countries and territories)
Oceania and Antarctica (27 countries and territories)
Why am I ineligible for a Google One AI plan?
Section titled “Why am I ineligible for a Google One AI plan?”

The following regions do not currently have access to Google One AI plans:

Antarctica
Brunei
Caribbean Netherlands
Curaçao
Democratic Republic of the Congo
Eswatini
Falkland Islands (Islas Malvinas)
Faroe Islands
Greenland
Guernsey
Heard Island and McDonald Islands
Isle of Man
Jersey
Kosovo
Montenegro
New Caledonia
Pitcairn Islands
Republic of the Congo
Saint Barthélemy
Saint Helena, Ascension and Tristan da Cunha
Saint Kitts and Nevis
Saint Vincent and the Grenadines
São Tomé and Príncipe
South Georgia and the South Sandwich Islands
South Sudan
Sudan
The Gambia
Türkiye
United States Minor Outlying Islands
U.S. Virgin Islands
Wallis and Futuna
Privacy and usage policies
Section titled “Privacy and usage policies”
What is Google Antigravity’s stance on data collection?
Section titled “What is Google Antigravity’s stance on data collection?”

Refer to the Terms of Service. You can opt out of data collection at any point from the Settings panel.

Can I use third-party software (such as Hermes, OpenClaw, OpenCode, or Claude Code) with my Antigravity account?
Section titled “Can I use third-party software (such as Hermes, OpenClaw, OpenCode, or Claude Code) with my Antigravity account?”

A Google AI Ultra plan can be used independently of your Antigravity login for Gemini inference in participating third-party apps (such as Hermes, OpenClaw, OpenCode, and others) when signing in with Google. To learn how, refer to using Google AI Ultra plans in participating apps. If you don’t have a Google AI Ultra plan, you can subscribe on Google One, or connect directly to Gemini models using a Gemini API key from Google AI Studio or the Gemini Platform API.

Under our Terms of Service, you may not use Antigravity entitlements or credentials (such as OAuth tokens) directly inside third-party software, tools, or services outside the official Antigravity runtime. You also may not modify or bypass the Antigravity runtime, repurpose the Antigravity harness as a raw model proxy for an external agent loop or inference backend, or share, pool, or resell individual entitlements across multiple users.

Running the unmodified Antigravity harness through its supported interfaces is permitted—including wrapping it with a third-party UI (for example, via Agent Client Protocol), calling it as a tool or subagent from another harness, using the Antigravity CLI in headless mode, or configuring it through supported customization and extension mechanisms (such as custom agents, MCP servers, skills, rules, hooks, plugins, or supported prompt extensions).

Violations may result in suspension of your Antigravity access with an appeal path for re-enablement, and have no impact on your broader Google account.

Can I use Antigravity CLI headless mode from another harness or share accounts?
Section titled “Can I use Antigravity CLI headless mode from another harness or share accounts?”

Yes, running the unmodified Antigravity CLI in headless mode (agy -p)—including calling it as a tool or subagent from another harness—is permitted under our Terms of Service. However, repurposing the Antigravity harness as a raw model proxy for an external agent loop or sharing, pooling, or reselling individual entitlements across multiple users is not permitted.

Features and compatibility
Section titled “Features and compatibility”
What programming languages and frameworks does Google Antigravity support?
Section titled “What programming languages and frameworks does Google Antigravity support?”

Google Antigravity supports any public text-based programming language or framework across the Antigravity App, Antigravity CLI, Antigravity IDE, and Antigravity IDE extensions. Supported languages and frameworks include:

Angular
C
C++
C#
COBOL
Dart
FORTRAN
Go
Java
JavaScript
Kotlin
Node
PHP
PL/I
Python
React
Ruby
Rust
Spring
SQL and database procedural languages, such as PL/SQL and T-SQL
Swift / Objective-C
TypeScript
Visual Basic / VB.NET
Which devices and accounts work with Antigravity Mobile?
Section titled “Which devices and accounts work with Antigravity Mobile?”

Antigravity Mobile runs on Android 14+ (phones, foldables, and tablets via Google Play) and iOS 26 / iPadOS 26+ (iPhone, iPhone Duo, and iPad via the Apple App Store), and supports personal Google Accounts on all plans as well as eligible admin-enabled Google Workspace accounts on Android, iOS, and iPadOS (Gemini Enterprise is not supported). It is available across supported Antigravity countries and territories outside the EEA (including the EU), the UK, and Switzerland; in those regions, Google Antigravity remains supported on desktop (macOS, Windows, Linux, and Googlebook), the web, the IDE, and the CLI. For full device, plan, and host version details, see Supported devices, OS versions, and plans.

Does Google Antigravity currently support worktrees?
Section titled “Does Google Antigravity currently support worktrees?”

Yes, you can use Git worktrees in the Antigravity App and create or pick worktrees on paired Remote Control hosts from Antigravity Mobile.

What happens when my computer goes to sleep?
Section titled “What happens when my computer goes to sleep?”

If an agent is running, Antigravity prevents your computer from sleeping.

Support
Section titled “Support”
How do I get support?
Section titled “How do I get support?”

Follow the Google Antigravity community channels on X, YouTube, and LinkedIn, or browse guides and troubleshooting in the documentation.

How do I submit a legal notice or regulatory inquiry?
Section titled “How do I submit a legal notice or regulatory inquiry?”

To submit a legal notice, regulatory inquiry, or report content under applicable local laws, use Google’s Legal Troubleshooter.

Previous
Pay as you go (Gemini API)
Next
App troubleshooting
About Google
Google products
Privacy
Terms