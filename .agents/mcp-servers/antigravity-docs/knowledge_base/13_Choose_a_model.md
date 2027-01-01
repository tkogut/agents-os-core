# Choose a model
Source URL: https://antigravity.google/docs/models

Choose a modelappAntigravity AppGet startedChoose a model Antigravity App Get startedAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Get started
Start here
Choose a model
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
IDE
Choose a model
Section titled “Choose a model”

Antigravity gives you access to leading frontier reasoning models from Google DeepMind and partner providers. You can switch models at any time and choose a thinking level (Low, Medium, High, or Extra on supported models) to balance response speed for quick edits against deeper multi-step reasoning for complex architecture and debugging tasks. To pair a top-tier planner model with a faster executor model in the same conversation, select Orchestrator.

Select a model
Section titled “Select a model”

You can select which reasoning model you want to use from the model selector menu under the conversation prompt box:

Free
Pro Trial
Pro Paid
Ultra
Enterprise
Model
Gemini Helium
High
New
Gemini Hydrogen
Medium
Available on paid Google AI Pro and Ultra plans
Gemini Neon
Paid Pro
Gemini Carbon
Paid Pro
Claude Sonnet 5.5
Paid Pro
Claude Opus 5.5
Paid Pro
View Usage

Greyed-out models are shown for reference and require a paid Google AI Pro or Google AI Ultra plan. See Plans for details.

Most adjustable Gemini models offer Low, Medium (default), and High thinking levels. Gemini Neon and Gemini Helium (both defaulting to High), along with Gemini Hydrogen, add a fourth level labeled Extra in the model selector, which sets the Extra High reasoning budget (xhigh in the Antigravity CLI, such as --model gemini-4-neon-xhigh, --model gemini-helium-xhigh, or --effort xhigh) when a task needs maximum reasoning depth.

Your choice of reasoning model persists between messages within a conversation. If you change the reasoning model while the agent is running, it continues to use the previously selected reasoning model until it completes its steps for that turn (or until you cancel the current execution).

Reasoning model
Section titled “Reasoning model”

For the core reasoning model, Antigravity offers leading frontier models. Availability depends on your plan:

Model	Free & Google AI Plus	Google AI Pro	Google AI Ultra	Enterprise

Gemini Neon
	❌	✅
†
	✅	✅

Gemini Carbon
	❌	✅
†
	✅	✅

Gemini Helium
	✅	✅	✅	✅

Gemini Hydrogen
	✅	✅	✅	✅

Orchestrator
	❌	✅
†
	✅	✅
‡


Gemini Argon
	❌	❌	❌	✅

Gemini 3.8 Flash
	❌	❌	❌	✅

Gemini 3.7 Flash
	❌	❌	❌	✅

Gemini 3.6 Flash
	❌	❌	❌	✅

Gemini 3.1 Pro
	❌	❌	❌	✅

Claude Sonnet 5.5 (thinking)**
	❌	✅
**
	✅	✅

Claude Opus 5.5 (thinking)**
	❌	✅
**
	✅	✅

** Available on Google AI Pro for non-trial subscriptions only. To cancel your trial and switch to a paid Google AI Pro plan, submit a request.

† Available with paid Google AI Pro plans or on trial with eligible premium devices. To switch to a paid Google AI Pro plan, submit a request.

‡ In Gemini Enterprise (including Google Cloud project pay-as-you-go and ADC), Gemini Team plans, and Google Workspace pay-as-you-go, Orchestrator resolves planner and executor models dynamically from your administrator-enabled catalog and supports custom selection in local App and CLI sessions on App v2.40.0+ and CLI v1.5.28+. Earlier builds on Gemini Enterprise, Google Cloud project pay-as-you-go, and ADC fall back to Gemini Carbon (High) paired with Gemini Hydrogen (High).

To learn more about reasoning model rate limits—including differences between paid Google AI Pro plans and Google AI Pro trials—refer to the plans page. If you are using Antigravity with Gemini Enterprise, see Supported models in Gemini Enterprise.

Gemini Helium is available on all plans and is the default model for Free, Google AI Plus, and standard Google AI Pro trial accounts (Gemini Hydrogen also remains available on all plans). Gemini Carbon is included on paid Google AI Pro plans (and trials with eligible premium devices), Google AI Ultra, and Gemini Enterprise within the shared Gemini quota.

Gemini Neon
Section titled “Gemini Neon”

Gemini Neon appears at the top of the model selector on every plan that includes it. It’s the default model for new conversations if you haven’t chosen a model; if you’ve already selected one, Antigravity keeps your selection. You can switch to any other model at any time.

Thinking levels: Low, Medium, High (default), and Extra. In the Antigravity CLI, these are low, medium, high, and xhigh (for example, --model gemini-4-neon-xhigh).
Context window: Up to 512K tokens.
Availability: Google AI Ultra, Google AI Pro (paid plans, or trials with eligible premium devices), Gemini Team plans, Google Workspace pay-as-you-go, and Gemini Enterprise. Gemini Neon isn’t available on Free and Plus plans.
Orchestrator: Select Orchestrator on Google AI Ultra, Google AI Pro, Gemini Team plans, Google Workspace pay-as-you-go, or Gemini Enterprise (where enabled) to plan with Gemini Neon by default and hand implementation steps to a faster executor, or choose Gemini Neon as the executor itself.
Gemini Helium
Section titled “Gemini Helium”

Gemini Helium is Google’s fast, high-efficiency model built for focused execution, high-frequency coding workflows, and parallel subagent tasks. It’s the default model for Free, Google AI Plus, and standard Google AI Pro trial accounts, and is available on all plans.

Thinking levels: Low, Medium, High (default), and Extra. In the Antigravity CLI, these are low, medium, high, and xhigh (for example, --model gemini-helium-xhigh).
Context window: Up to 512K tokens.
Availability: All plans, including Free, Google AI Plus, Google AI Pro (trials and paid plans), Google AI Ultra, Gemini Team plans, Google Workspace pay-as-you-go, and Gemini Enterprise.
Orchestrator: Gemini Helium is the default executor model for Orchestrator whenever it’s available on your plan, region, and client version—pairing a larger planner model (such as Gemini Neon, Gemini Carbon, Gemini Argon on Enterprise, or Claude Opus 5.5) with Gemini Helium for fast implementation (falling back to Gemini Hydrogen when Gemini Helium isn’t available).
Orchestrator
Section titled “Orchestrator”

Orchestrator pairs two models in a single conversation: a larger orchestrator (planner) model plans and reviews the work, while a faster executor model carries out searches, file edits, builds, and tests. It’s available on Google AI Ultra, Google AI Pro (paid plans, or trials with eligible premium devices), Gemini Team plans, Google Workspace pay-as-you-go, and Gemini Enterprise (including Google Cloud project pay-as-you-go and Application Default Credentials).

In the Antigravity App, choose your default orchestrator and executor models and thinking levels under Settings > Models (labeled Models & Usage in v2.42) > Orchestrator Settings, or hover Orchestrator in the model selector to override the planner for a single conversation:

Role	Responsibilities	Supported models
Orchestrator Model (planner)	Explores the codebase, writes the plan, and reviews progress	Gemini Neon (default), Gemini Carbon, Gemini Argon (Gemini Enterprise via Google Cloud console or Gemini Platform API only), Claude Opus 5.5
Executor Model	Searches, edits files, runs builds and tests	Gemini Helium (default), Gemini Hydrogen (fallback when Gemini Helium isn’t available), Gemini Neon, Claude Sonnet 5.5
Defaults and same-model behavior: Models and thinking levels match your plan and admin catalog (reasoning model table), defaulting to the first enabled model at High effort (or highest enabled). Pairing Gemini Neon at different effort levels (for example, High planner, Low executor) hands off normally; setting both to the same effort runs that model directly without a hand-off.
Antigravity CLI: Run /model to select a Planner, an Executor, and their effort levels on the Orchestrator row.
Surface or plan	Orchestrator support
Business and Enterprise	Custom planner and executor selection in local App (v2.40.0+) and CLI (v1.5.28+) across Gemini Enterprise, GCP pay-as-you-go, ADC, Gemini Team plans, and Google Workspace pay-as-you-go (not hosted Remote Agents). See Business Orchestrator details for fallbacks and Gemini Helium regional support (global, us on v2.41.1+ App / v1.5.32+ CLI).
Enterprise Gateway	With Antigravity Enterprise Gateway and App v2.42.0+, select enabled non-image gateway models with a resolved provider (built-in IDs, google//anthropic//openai/ prefixes, or custom aliases with provider set).
Antigravity Mobile	Frontier models, thinking levels (Low, Medium, High, Extra, Max), and preset Orchestrator variants (Orchestrator (Neon), Orchestrator (Carbon)) work on Remote Agents; paired Remote Control sessions also support custom planner and effort selection.

Unlike a prompt router that sends an entire request to one model, Orchestrator coordinates both models within a single turn—giving you top-tier planning while finishing faster and using fewer tokens than running the planner alone:

Planner plans first: Explores the codebase in read-only mode, writes a concrete plan with re-planning triggers, and answers questions or reviews directly without handing off.
Executor implements: Gemini Helium (or Gemini Hydrogen) searches, edits files, runs builds and tests, and verifies results against the plan.
Automatic re-planning on friction: If verification fails twice, an interface behaves unexpectedly, or a design decision is unsettled, control returns to the planner to repair the plan.
Progress reviews: On longer tasks or when you send a mid-turn message, the executor reports back to the planner to wrap up, continue, or update the plan.

To run every step on a single model instead, pick that model directly from the model selector (reasoning model table).

Select Orchestrator
Section titled “Select Orchestrator”
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App

Click the model selector under the conversation prompt box.

Click Orchestrator to use your active Orchestrator Model from Settings > Models > Orchestrator Settings (shown next to Orchestrator), or hover Orchestrator to pick a planner model and thinking level for the current conversation only.

Selecting Orchestrator in the Antigravity App: open the model selector under the prompt box, hover the New badge on Orchestrator to view its summary, open the Orchestrator submenu to pick Gemini Carbon High as the planner for the conversation, and type a task.

To change the default Orchestrator Model and Executor Model used across new Orchestrator conversations, open Settings > Models (labeled Models & Usage in v2.42) and update Orchestrator Settings:

Like any other model, Orchestrator stays selected for the rest of the conversation until you choose a different model. Custom orchestrator and executor model selection applies to local conversations and to personal Google Accounts on hosted Remote Agents; business and enterprise hosted remote sessions don’t support custom selection.

When to use Orchestrator
Section titled “When to use Orchestrator”
Orchestrator (recommended default): Most day-to-day development, such as feature work, bug fixes, refactoring, and multi-file debugging, where you want a top-tier planner model (such as Gemini Neon, Gemini Carbon, Gemini Argon on Enterprise, or Claude Opus 5.5) to plan and review the work while an executor model (Gemini Helium, Gemini Hydrogen, Gemini Neon, or Claude Sonnet 5.5) carries out implementation steps.
Gemini Neon or Gemini Carbon: Work where every intermediate step needs maximum reasoning depth on a single model, such as designing complex distributed systems from scratch, untangling subtle concurrency race conditions, or running multi-repository migrations.
Gemini Helium or Gemini Hydrogen: Fast, everyday coding and maintenance tasks where you don’t need a separate planning phase, such as package upgrades, code deduplication, scaffolding boilerplate, writing unit tests for well-defined functions, updating documentation, or generating quick scripts.

Orchestrator keeps a single agent in your conversation and hands off between planning and execution within each turn. To have multiple agents work in parallel or check each other’s work, use subagents, Swarm, Boost, or Teamwork.

Bring your own Gemini API key
Section titled “Bring your own Gemini API key”

If you sign in with a personal Google Account in the desktop Antigravity App, you can add your own Gemini API key from Google AI Studio to run Gemini models directly against the Gemini Developer API. Use this option when you want local conversation model usage billed directly to your Gemini API account instead of drawing from your Antigravity plan quota.

Availability

Personal Gemini API keys in Settings > Models are available for personal Google Accounts in the desktop Antigravity App only. They aren’t available for Google Workspace, Gemini Enterprise, Google Cloud project pay-as-you-go, or managed enterprise accounts. To use a Gemini API key in the terminal instead, refer to Using a Gemini API key in Antigravity CLI.

Configure a Gemini API key in Antigravity App
Section titled “Configure a Gemini API key in Antigravity App”

To add a personal Gemini API key, do the following:

Create a Gemini API key in Google AI Studio.
Sign in to the desktop Antigravity App with your personal Google Account.
Open Settings > Models and scroll to the API Keys section.
Paste your key into the Gemini API Key field, then press ENTER or click outside the field to save it automatically. Press ESC to discard an unsaved draft.
Click Relaunch next to the Inactive — Relaunch to apply notice (or restart Antigravity App manually). After relaunching, the status changes to Active.

While your key is active, the model selector in local conversations displays Using your Gemini API key with a Manage API Key shortcut back to Settings > Models > API Keys:

Replace a saved key: Paste the new key into Gemini API Key, press ENTER (or click outside the field), and click Relaunch next to Using previous key — Relaunch to update.
Switch back to your Antigravity plan quota: There is no enable/disable toggle or per-conversation switch. Click the Delete key (trash) icon in the Gemini API Key field, then click Relaunch next to Key still active — Relaunch to stop. To use your API key again later, paste and save it again and relaunch.
What uses your API key vs. your Antigravity plan
Section titled “What uses your API key vs. your Antigravity plan”

While a personal Gemini API key is active in Antigravity App, you stay signed in to your Google Account, and your API key always takes precedence over your Antigravity plan for supported local features. Antigravity doesn’t consume your plan quota first, and it doesn’t automatically fall back to your plan if your API key hits a rate limit, runs out of quota, or returns an authentication error—requests fail until you fix or replace the key, or delete it and relaunch.

Only local model inference and commit message generation route through your API key; other features continue using your Antigravity plan:

Feature	Billing and routing when API key is active
Local conversations (agent models)	Your personal Gemini API key (Gemini Developer API pricing)
Commit message generation	Your personal Gemini API key (Gemini Developer API pricing)
Cloud (remote) conversations	Your Antigravity plan quota and full plan model list
Voice mode, dictation, and other non-model features	Your Antigravity plan quota
Key storage
Section titled “Key storage”

Your Gemini API key is stored locally on your computer. The full key is write-only in Settings—after you save it, the input displays only a masked placeholder showing the last two characters:

macOS and Windows: Stored in your operating system’s credential manager or keychain under the antigravity.byok service.
Linux: Stored in a 0600 (owner read/write) file at ~/.config/antigravity/byok-secrets.json (within your user configuration directory).
Limitations
Section titled “Limitations”
Area	Limitation
Account eligibility	Personal Google Accounts only (not Google Workspace, Gemini Enterprise, Google Cloud project pay-as-you-go, or enterprise-managed accounts). You must stay signed in to your Google Account.
Supported surfaces	Desktop Antigravity App only—unavailable on Web, Android, IDE extensions, or CLI-launched web sessions. For CLI, configure modelProvider and GEMINI_API_KEY (CLI API key guide).
Models and sessions	Local Gemini models only: third-party partner models (Claude, OpenAI) are unavailable locally while a key is active, and Remote (cloud) agents always use your Antigravity plan quota.
Switching and relaunch	No toggle or automatic fallback: saving, replacing, or deleting a key requires relaunching Antigravity App. If your key hits a quota/rate limit or auth error, requests fail until you fix, replace, or delete it and relaunch.
Remote Control and scope	Blocked over Remote Control. Keys are stored per OS user login (not per Google Account) and activate only when signed in with an eligible personal account.
Endpoints and validation	Connects only to the public Gemini Developer API (GOOGLE_GEMINI_BASE_URL is CLI-only). Keys validate on first message, not on save—verify keys in Google AI Studio if requests fail.
Additional models
Section titled “Additional models”

Antigravity uses other models for various parts of the stack that aren’t customizable:

Nano Banana Pro: Used by the generative image tool when the agent produces a UI mockup, generates images to populate a web page or application, creates system or architecture diagrams, or performs other generative image tasks.
Previous
Authenticate
Next
Build with Google
About Google
Google products
Privacy
Terms