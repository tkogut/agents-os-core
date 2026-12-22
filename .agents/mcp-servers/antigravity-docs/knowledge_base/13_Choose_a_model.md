# Choose a model
Source URL: https://antigravity.google/docs/models

Choose a model2-0Antigravity AppGet StartedChoose a model Antigravity App Get StartedAntigravity AppAntigravity CLIIDE ExtensionsAntigravity IDE
Get Started
Start here
Choose a model
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
IDE extensions
Antigravity IDE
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
Gemini 4 Hydrogen
Medium
New
Available on paid Google AI Pro and Ultra plans
Gemini 4 Neon
Paid Pro
Gemini 4 Carbon
Paid Pro
Claude Sonnet 5.5
Paid Pro
Claude Opus 5.5
Paid Pro
View Usage

Greyed-out models are shown for reference and require a paid Google AI Pro or Google AI Ultra plan. See Plans for details.

Most adjustable Gemini models offer Low, Medium (default), and High thinking levels. Gemini 4 Neon and Gemini 4 Hydrogen add a fourth level labeled Extra in the model selector, which sets the Extra High reasoning budget (xhigh in the Antigravity CLI, such as --model gemini-4-neon-xhigh or --effort xhigh) when a task needs maximum reasoning depth.

Your choice of reasoning model persists between messages within a conversation. If you change the reasoning model while the agent is running, it continues to use the previously selected reasoning model until it completes its steps for that turn (or until you cancel the current execution).

Reasoning model
Section titled “Reasoning model”

For the core reasoning model, Antigravity offers leading frontier models. Availability depends on your plan:

Model	Free & Google AI Plus	Google AI Pro	Google AI Ultra	Enterprise
Gemini 4 Neon	❌	✅
†
	✅	✅
Gemini 4 Carbon	❌	✅
†
	✅	✅
Gemini 4 Hydrogen	✅	✅	✅	✅
Orchestrator	❌	✅
†
	✅	✅
‡

Gemini 4 Argon	❌	❌	❌	✅
Gemini 3.8 Flash	❌	❌	❌	✅
Gemini 3.7 Flash	❌	❌	❌	✅
Gemini 3.6 Flash	❌	❌	❌	✅
Gemini 3.1 Pro	❌	❌	❌	✅
Claude Sonnet 5.5 (thinking)**	❌	✅
**
	✅	✅
Claude Opus 5.5 (thinking)**	❌	✅
**
	✅	✅

** Available on Google AI Pro for non-trial subscriptions only. To cancel your trial and switch to a paid Google AI Pro plan, submit a request.

† Available with paid Google AI Pro plans or on trial with eligible premium devices. To switch to a paid Google AI Pro plan, submit a request.

‡ In Gemini Enterprise, Orchestrator only runs Gemini 4 Carbon (High) as the planner paired with Gemini 4 Hydrogen (High) as the executor; custom planner and executor selection is available on Google AI Pro and Google AI Ultra only.

To learn more about reasoning model rate limits—including differences between paid Google AI Pro plans and Google AI Pro trials—refer to the plans page. If you are using Antigravity with Gemini Enterprise, see Supported models in Gemini Enterprise.

Gemini 4 Hydrogen is available on all plans and is the default model for Free, Google AI Plus, and standard Google AI Pro trial accounts. Gemini 4 Carbon is included on paid Google AI Pro plans (and trials with eligible premium devices), Google AI Ultra, and Gemini Enterprise within the shared Gemini quota.

Gemini 4 Neon
Section titled “Gemini 4 Neon”

Gemini 4 Neon appears at the top of the model selector on every plan that includes it. It’s the default model for new conversations if you haven’t chosen a model; if you’ve already selected one, Antigravity keeps your selection. You can switch to any other model at any time.

Thinking levels: Low, Medium (default), High, and Extra. In the Antigravity CLI, these are low, medium, high, and xhigh (for example, --model gemini-4-neon-xhigh).
Context window: Up to 512K tokens.
Availability: Google AI Ultra, Google AI Pro (paid plans, or trials with eligible premium devices), and Gemini Enterprise. Gemini 4 Neon isn’t available on Free and Plus plans.
Orchestrator: On Google AI Ultra and Google AI Pro, select Orchestrator to plan with Gemini 4 Neon and hand implementation steps to a faster executor, or choose Gemini 4 Neon as the executor itself (in Gemini Enterprise, Orchestrator only pairs Gemini 4 Carbon with Gemini 4 Hydrogen).
Orchestrator
Section titled “Orchestrator”

Orchestrator is a model selector option available on Google AI Ultra, Google AI Pro (paid plans, or trials with eligible premium devices), and Gemini Enterprise that pairs two models in a single conversation: a larger orchestrator (planner) model plans and reviews the work, while a faster executor model carries out searches, file edits, builds, and tests.

On Google AI Ultra and Google AI Pro in the Antigravity App, you can choose the orchestrator and executor models and their thinking levels under Settings > Models > Orchestrator Settings, or hover Orchestrator in the model selector to override the planner for a single conversation:

Role	Responsibilities	Supported models
Orchestrator Model (planner)	Explores the codebase, writes the plan, and reviews progress	Gemini 4 Neon (default), Gemini 4 Carbon, Claude Opus 5.5
Executor Model	Searches, edits files, runs builds and tests	Gemini 4 Hydrogen (default), Gemini 4 Neon, Claude Sonnet 5.5

Available models and thinking levels match your plan (refer to the reasoning model table). If you select Gemini 4 Neon as both the orchestrator and executor at different thinking levels (for example, High for planning and Low for execution), Orchestrator hands off between them as usual; if you set both to the same thinking level, Antigravity runs that model directly without a separate hand-off. In the Antigravity CLI on Google AI Ultra and Google AI Pro, /model offers a single Orchestrator row where you can choose a Planner (and, in v1.5.14+, press TAB to choose an Executor and their effort levels).

Gemini Enterprise

In Gemini Enterprise (and with Application Default Credentials), Orchestrator (gemini-pro-orchestrator) only runs Gemini 4 Carbon (High) as the planner paired with Gemini 4 Hydrogen (High) as the executor, and appears whenever both models are available to your account. The planner slide-out submenu, Orchestrator Settings, and /model Planner bar—including Gemini 4 Neon and Claude options—are available only on Google AI Ultra and Google AI Pro.

Each planner and executor model is also available as a standalone option in the model selector, depending on your plan. Orchestrator coordinates them automatically, so you get top-tier planning quality while finishing faster and using fewer tokens than running the planner alone.

Orchestrator isn’t a router that classifies your prompt upfront and sends the whole request to a single model. Instead, both models collaborate within the same task and hand control back and forth as the work unfolds:

The orchestrator model plans. Each message you send starts with a read-only planning phase in which the planner explores the codebase, resolves ambiguities, and writes a concrete implementation plan, including the conditions that should trigger re-planning. If your message is a question, review, or explanation that doesn’t need changes, the planner answers it directly; for small follow-ups whose steps are already settled, it hands off a short plan right away.
The executor model does the work. Once the plan is ready, the executor (such as Gemini 4 Hydrogen) takes over to search, apply file edits, write code, run builds and tests, and verify the results against the plan.
Control returns when something unexpected happens. If the executor runs into friction, such as a verification step that fails twice, an interface that behaves differently than expected, or a design choice the plan didn’t settle, it hands control back to the planner, which inspects the conversation state, repairs the plan, and hands execution back to the executor.
The orchestrator model reviews progress. On longer tasks, and whenever you send a message while the executor is working, the executor reports its progress to the planner, which checks what was done against the plan and then wraps up the completed task, continues the remaining steps, or updates the plan.

These hand-offs happen automatically within a single response, so you don’t need to switch models manually between planning and execution. To run every step on a single model, select that model directly in the model selector. Availability depends on your plan; refer to the reasoning model table.

Select Orchestrator
Section titled “Select Orchestrator”
Antigravity App
Antigravity CLI
Antigravity App

Click the model selector under the conversation prompt box.

Click Orchestrator to select it. On Google AI Ultra and Google AI Pro, clicking Orchestrator uses your active Orchestrator Model from Settings > Models > Orchestrator Settings (shown next to Orchestrator, such as Gemini 4 Neon Medium), or you can hover Orchestrator to pick a planner model and thinking level for the current conversation only.

Selecting Orchestrator in the Antigravity App: open the model selector under the prompt box, hover the New badge on Orchestrator to view its summary, open the Orchestrator submenu to pick Gemini 4 Carbon High as the planner for the conversation, and type a task.

To change the default Orchestrator Model and Executor Model used across new Orchestrator conversations, open Settings > Models and update Orchestrator Settings:

Like any other model, Orchestrator stays selected for the rest of the conversation until you choose a different model. Custom orchestrator and executor model selection in the App applies to local conversations.

When to use Orchestrator
Section titled “When to use Orchestrator”
Orchestrator (recommended default): Most day-to-day development, such as feature work, bug fixes, refactoring, and multi-file debugging, where you want a top-tier planner model (such as Gemini 4 Neon, Gemini 4 Carbon, or Claude Opus 5.5) to plan and review the work while an executor model (Gemini 4 Hydrogen by default, or Gemini 4 Neon or Claude Sonnet 5.5) carries out implementation steps.
Gemini 4 Neon or Gemini 4 Carbon: Work where every intermediate step needs maximum reasoning depth on a single model, such as designing complex distributed systems from scratch, untangling subtle concurrency race conditions, or running multi-repository migrations.
Gemini 4 Hydrogen: Fast, everyday coding and maintenance tasks where you don’t need a separate planning phase, such as package upgrades, code deduplication, scaffolding boilerplate, writing unit tests for well-defined functions, updating documentation, or generating quick scripts.

Orchestrator keeps a single agent in your conversation and hands off between planning and execution within each turn. To have multiple agents work in parallel or check each other’s work, use subagents, Swarm, Boost, or Teamwork.

Additional models
Section titled “Additional models”

Antigravity uses other models for various parts of the stack that aren’t customizable:

Nano Banana 2: Used by the generative image tool when the agent produces a UI mockup, generates images to populate a web page or application, creates system or architecture diagrams, or performs other generative image tasks.
Previous
Authenticate
Next
Build with Google
About Google
Google Products
Privacy
Terms