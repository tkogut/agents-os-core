# Models and hybrid execution
Source URL: https://antigravity.google/docs/business/models

Models and hybrid executionappAntigravity AppBusinessModels and hybrid execution Antigravity App BusinessAntigravity App
Business
Administration and security
Models and hybrid execution
Copy Markdown
Models and hybrid execution
Section titled “Models and hybrid execution”

Configure which first-party Gemini and third-party partner models are available to developers in your organization, and understand how Antigravity coordinates reasoning and background tasks across models.

Supported models across business and enterprise plans
Section titled “Supported models across business and enterprise plans”
All business plans (Gemini Team plans, Workspace pay-as-you-go, and Gemini Enterprise):
First-party Gemini: Gemini Neon, Gemini Carbon, Gemini Helium, Gemini Hydrogen, and Orchestrator (dynamically pairs enabled planner and executor models).
Third-party models: Claude Sonnet 5.5 (thinking) and Claude Opus 5.5 (thinking) (via pay-as-you-go in Gemini Admin Console—with prepaid credits on Team/Workspace, or Google Cloud Anthropic terms on Gemini Enterprise—or Google Cloud console opt-in on Enterprise; see FAQ).
Gemini Enterprise only (exclusive to Gemini Enterprise plans; not available on Gemini Team plans or Workspace pay-as-you-go): Gemini Argon and Gemini 3.8 Flash.
Gemini Enterprise model list
Section titled “Gemini Enterprise model list”

The table below lists all Gemini Enterprise models and their CLI / API identifiers:

Model	CLI / API Identifier	Enterprise

Gemini Neon
	gemini-4-neon	✅

Gemini Carbon
	gemini-4-carbon	✅

Gemini Helium
	gemini-helium	✅

Gemini Hydrogen
	gemini-4-hydrogen	✅

Orchestrator
	gemini-pro-orchestrator	✅
†


Gemini Argon
	gemini-4-argon	✅

Gemini 3.8 Flash
	gemini-3.8-flash	✅

Gemini 3.7 Flash
	gemini-3.7-flash	✅

Gemini 3.6 Flash
	gemini-3.6-flash	✅

Gemini 3.1 Pro
	gemini-3.1-pro-preview	✅

Claude Sonnet 5.5 (thinking)
	claude-sonnet-5-5-<level>*	✅
**


Claude Opus 5.5 (thinking)
	claude-opus-5-5-<level>*	✅
**

* Available at four thinking levels (<level>): low, medium (default), high, and max (for example, claude-opus-5-5-high or claude-sonnet-5-5-max).

** Off by default; requires administrator opt-in and pay-as-you-go billing. Available on Gemini Enterprise managed in the Google Cloud console (with Pay-as-you-go usage above quota enabled first on Standard and Plus) or in the Gemini Admin Console (after enabling pay-as-you-go and accepting the Google Cloud third-party terms for Anthropic), on Google Cloud project Pay As You Go via Model Garden, and on Gemini Team plans and Google Workspace pay-as-you-go via prepaid credits in the Gemini Admin Console. First-party Gemini models are enabled by default; Gemini Team plans, Workspace pay-as-you-go, and Gemini Admin Console deployments include Gemini Neon, Gemini Carbon, Gemini Helium, and Gemini Hydrogen (plus Orchestrator), while Gemini Argon and Gemini 3.8 Flash are available in the Google Cloud console and Gemini Platform API only.

† In Gemini Enterprise, Google Cloud project pay-as-you-go, ADC, Gemini Team plans, and Google Workspace pay-as-you-go, Orchestrator resolves planner and executor models dynamically from your administrator-enabled catalog (defaulting to Gemini Neon (High) and Gemini Helium (High), or Gemini Hydrogen (High) where Gemini Helium isn't available) and supports custom selection in local App and CLI sessions on App v2.40.0+ and CLI v1.5.28+. Earlier builds on Gemini Enterprise, Google Cloud project pay-as-you-go, and ADC fall back to Gemini Carbon (High) and Gemini Hydrogen (High).

Selecting models and thinking levels
Section titled “Selecting models and thinking levels”

Once enabled by your administrator, models appear automatically in your client:

Antigravity App and IDE
Antigravity CLI
Orchestrator
Antigravity App and IDE

Open the Model picker in the chat composer and select your preferred model (third-party models appear under Other Models).

Anthropic Claude Opus 5.5 and Anthropic Claude Sonnet 5.5 offer four thinking levels—Low, Medium (default), High, and Max—shown as separate entries in the picker (for example, Claude Opus 5.5 (High)). Higher levels allow deeper reasoning on complex tasks and consume more tokens.

Architectural transparency: Hybrid execution
Section titled “Architectural transparency: Hybrid execution”

When you select Anthropic Claude Opus 5.5 or Anthropic Claude Sonnet 5.5, your chosen third-party model executes all primary reasoning, planning, tool orchestration, and code generation turns.

Lightweight first-party Gemini models continue to run in the background for high-frequency client-side coordination—such as context management and summaries. These background models consume first-party tokens, which can incur charges.

Related pages
Section titled “Related pages”
Choose a model (all plans)
Compare model availability and capabilities across individual and enterprise plans.
Gemini Enterprise setup
Enable third-party partner models in the Google Cloud console under AI developer tools.
Previous
Enterprise security and governance
Next
Networking and endpoints
About Google
Google products
Privacy
Terms