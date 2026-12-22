# FAQ
Source URL: https://antigravity.google/docs/faq

FAQ2-0Antigravity AppGet StartedFAQ Antigravity App Get StartedAntigravity App
Get Started
Resources
FAQ
Markdown
FAQ
Section titled “FAQ”
Why can’t I sign in with my personal Google Account?
Section titled “Why can’t I sign in with my personal Google Account?”

Personal Google Accounts (such as @gmail.com addresses) can use Google Antigravity on any plan, including the free tier. If sign-in fails, check the following:

Location: Your account must be associated with a country or territory where Antigravity is available. Refer to What is Google Antigravity’s geographical availability? to check your country.
Age: Antigravity is unavailable to users under 18. Refer to Why is my age unverified? if you believe this to be in error.
Account type: Work or school accounts managed by an organization, such as Google Workspace accounts, aren’t personal Google Accounts. Refer to Can I use Antigravity with my Google Workspace account?
Can I use Antigravity with my Google Workspace account?
Section titled “Can I use Antigravity with my Google Workspace account?”

This applies to accounts on your own domain, such as you@yourcompany.com, that are managed through Google Workspace or Cloud Identity, including one-person companies. Google Workspace plans don’t currently include Antigravity plans, higher rate limits, or AI credits, even if your organization subscribes to a Workspace plan with Gemini features. By default, a Workspace account signed in with Continue with Google gets a limited starter quota, unless your Workspace administrator has turned off access for individuals.

To use Antigravity with more usage, choose one of these options:

Personal Google Account: Sign in with a personal account and use the free plan or a Google AI Pro or Google AI Ultra subscription.
Your own Google Cloud project: Sign in with your Workspace account, choose Pay As You Go, and pay per token at Google Cloud API pricing.
Gemini Enterprise: Your administrator sets up Gemini Enterprise licenses for your organization.

For a comparison and setup steps, refer to Google Workspace accounts.

Why can’t I sign in with my enterprise account?
Section titled “Why can’t I sign in with my enterprise account?”

If you use Antigravity through a Gemini Enterprise subscription, your organization’s administrator must give your account access before you can sign in. If sign-in fails, check the following:

Gemini Enterprise license: Select Use Business Account when you sign in. Your organization’s Google Cloud administrator must assign you a Gemini Enterprise license or the required IAM role. If no licenses appear when you sign in, contact your administrator.
AI developer tools: AI developer tools may be turned off by default in Gemini Enterprise. Your administrator must turn them on for the region where your subscription is provisioned.
Identity: If your email address exists with more than one identity provider, sign in with the identity that matches your Gemini Enterprise license.
Product: Enterprise sign-in works in the Antigravity App, Antigravity CLI, and Antigravity IDE extensions, but not in the standalone Antigravity IDE.

If your organization uses Google Workspace without Gemini Enterprise, refer to Google Workspace accounts instead. For Gemini Enterprise setup steps and more troubleshooting, refer to Antigravity in Gemini Enterprise.

Why is my age unverified?
Section titled “Why is my age unverified?”

Currently, Antigravity is unavailable to users under 18. If you meet the minimum age requirement, you can verify your age to continue using Antigravity.

What is Google Antigravity’s geographical availability?
Section titled “What is Google Antigravity’s geographical availability?”

Google Antigravity is available in the following countries and territories. If you’re not in one of these countries or territories, you can’t use Google Antigravity at this time:

Note

Important: Check the country listed on the Google Terms of Service page. If this is the wrong country, you can submit a request to change your associated region.

Americas (51 countries and territories)
American Samoa
Anguilla
Antigua and Barbuda
Argentina
Aruba
The Bahamas
Barbados
Belize
Bermuda
Bolivia
Brazil
British Virgin Islands
Canada
Caribbean Netherlands
Cayman Islands
Chile
Colombia
Costa Rica
Curaçao
Dominica
Dominican Republic
Ecuador
El Salvador
Falkland Islands
Greenland
Grenada
Guatemala
Guyana
Haiti
Honduras
Jamaica
Mexico
Montserrat
Nicaragua
Panama
Paraguay
Peru
Puerto Rico
Saint Barthélemy
Saint Kitts and Nevis
Saint Lucia
Saint Pierre and Miquelon
Saint Vincent and the Grenadines
South Georgia
Suriname
Trinidad and Tobago
Turks and Caicos Islands
United States
Uruguay
U.S. Virgin Islands
Venezuela
Europe (47 countries and territories)
Africa (56 countries and territories)
Asia (43 countries and territories)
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
What is Google Antigravity’s stance on data collection?
Section titled “What is Google Antigravity’s stance on data collection?”

Refer to the Terms of Service. You can opt out of data collection at any point from the Settings panel.

How do I sign in with a Google Cloud project?
Section titled “How do I sign in with a Google Cloud project?”

To pay per token with your own Google Cloud project, follow Pay As You Go. To sign in with a Gemini Enterprise license, follow Antigravity in Gemini Enterprise.

How do I get support?
Section titled “How do I get support?”

Check out the communities on our Support page.

How do I submit a legal notice or regulatory inquiry?
Section titled “How do I submit a legal notice or regulatory inquiry?”

To submit a legal notice, regulatory inquiry, or report content under applicable local laws, use Google’s Legal Troubleshooter.

What are the model rate limits?
Section titled “What are the model rate limits?”

Refer to the Plans documentation for more details.

How do I upgrade to a paid Google AI plan?
Section titled “How do I upgrade to a paid Google AI plan?”

Paid Google AI Pro and Google AI Ultra subscriptions include higher quota entitlements and additional frontier models that may not be included in free trials (refer to Plans for details). To upgrade:

Free or Google AI Plus users: Subscribe to a paid Google AI Pro or Google AI Ultra plan on Google One.
Google AI Pro trial users: Submit a request to cancel your trial and switch to a paid Google AI Pro plan, or upgrade directly to a paid Google AI Ultra plan on Google One. For memberships through third-party partners, Pixel Pass, or Google Fi, learn how to manage third-party subscriptions.
Can I use third-party software (such as Claude Code, OpenClaw, or OpenCode) with my Antigravity account?
Section titled “Can I use third-party software (such as Claude Code, OpenClaw, or OpenCode) with my Antigravity account?”

Under our Terms of Service, you may not use Antigravity entitlements or credentials (such as OAuth tokens) directly inside third-party software, tools, or services outside the official Antigravity runtime. You also may not modify or bypass the Antigravity runtime, repurpose the Antigravity harness as a raw model proxy for an external agent loop or inference backend, or share, pool, or resell individual entitlements across multiple users.

Running the unmodified Antigravity harness through its supported interfaces is permitted—including wrapping it with a third-party UI (for example, via Agent Client Protocol), calling it as a tool or subagent from another harness, using the Antigravity CLI in headless mode, or configuring it through supported customization and extension mechanisms (such as custom agents, MCP servers, skills, rules, hooks, plugins, or supported prompt extensions).

Violations may result in suspension of your Antigravity access with an appeal path for re-enablement, and have no impact on your broader Google account. To connect a third-party coding agent directly to Gemini models outside Antigravity, use a Gemini API key from Google AI Studio or Gemini Enterprise Agent Platform.

Can I use Antigravity CLI headless mode from another harness or share accounts?
Section titled “Can I use Antigravity CLI headless mode from another harness or share accounts?”

Yes, running the unmodified Antigravity CLI in headless mode (agy -p)—including calling it as a tool or subagent from another harness—is permitted under our Terms of Service. However, repurposing the Antigravity harness as a raw model proxy for an external agent loop or sharing, pooling, or reselling individual entitlements across multiple users is not permitted.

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
Does Google Antigravity currently support worktrees?
Section titled “Does Google Antigravity currently support worktrees?”

Yes, you can use worktrees in the Antigravity App.

What happens when my computer goes to sleep?
Section titled “What happens when my computer goes to sleep?”

If an agent is running, Antigravity prevents your computer from sleeping.

Previous
CLI AI credits
Next
Overview
About Google
Google Products
Privacy
Terms