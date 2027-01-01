# How AI agents work
Source URL: https://antigravity.google/docs/learn/how-agents-work

How AI agents workallAllLearnHow AI agents work LearnAllAntigravity AppAntigravity MobileAntigravity CLIAntigravity IDEIDE extensionsAntigravity SDK
Learn
AI foundations
How AI agents work
Copy Markdown
How AI agents work
Section titled “How AI agents work”

A plain chat model can only suggest code in a reply. An AI agent pairs a reasoning model with tools: reading files, editing code, running terminal commands, and inspecting a live browser. That lets the agent observe real feedback and iterate until the task passes.

The agent loop
Section titled “The agent loop”

When you give Antigravity a task, the agent works through a repeating loop rather than guessing the whole answer at once:

The agent inspects context. It reads relevant files, searches symbols, and checks your workspace rules and prompt constraints.
The agent plans the next step. It chooses which files to change or which diagnostic command to run next.
The agent calls a tool. It edits a file, runs a test command, queries an MCP server, or opens a page in the browser.
The agent reads the result. It checks compiler diagnostics, test assertions, console output, or screenshots from that tool call.
The agent iterates or finishes. It fixes any failures and repeats until verification passes, then summarizes the diff for your review.
Example: one bug fix through the loop
Section titled “Example: one bug fix through the loop”

Here is how a single billing-date bug moves through those five steps:

Inspect: The agent reads src/billing/renewal.ts and tests/renewal.test.ts to trace where renewal dates shift.
Plan: It spots a local-midnight Date call that breaks across daylight saving transitions.
Call tools: It updates the calculation to UTC and runs npm test -- tests/renewal.test.ts.
Read result: One edge-case test fails on February 29 leap-year rollover.
Iterate and finish: It clamps month-end dates, re-runs the tests until they pass, and hands back the diff.
Tools, MCP, and hooks
Section titled “Tools, MCP, and hooks”

Built-in tools cover local files, code search, terminal commands, and browser checks. For external context like issue trackers, databases, or cloud docs, the agent connects through the Model Context Protocol (MCP):

Standardized external tools: MCP lets agents discover and call external tools without custom glue code for each service.
Global and workspace configs: Configure global MCP servers in ~/.gemini/config/mcp_config.json or project-scoped servers in .agents/mcp_config.json.
Curated plugin bundles: Install pre-built bundles of skills, MCP servers, rules, agents, and hooks from the Marketplace or Build with Google.
Deterministic lifecycle hooks: Configure Hooks in .agents/hooks.json or ~/.gemini/config/hooks.json to run shell scripts on PreToolUse and PostToolUse. Use them to auto-format files or block risky commands.
Choose an agent pattern
Section titled “Choose an agent pattern”

Most everyday tasks run best in a single conversation. Reach for specialized orchestrators when work is unusually hard, divides cleanly across files, or needs independent review, or see Choosing an agent pattern for diagrams, side-by-side tie-breakers, and walkthroughs:

Pattern	How it works	Best for	Surfaces	Plans
Single agent	One conversation reads, edits, and verifies sequentially.	Focused bug fixes, single-module edits, and quick prototypes.	All surfaces	All plans
Orchestrator	Pairs a planner model with a faster executor model inside one conversation.	Everyday feature work and multi-file debugging with lower latency.	App, CLI	Paid Pro, Ultra, Enterprise
Subagents (built-in & custom)	Main agent delegates scoped tasks (research, browser, or .agents/agents/*.md) to isolated child sessions.	Deep codebase research, browser checks, or reusable audit roles.	App, CLI, IDE extensions	All plans
Swarm (/swarm)	A coordinator splits work across named workers and a @verifier on a shared live board.	Broad tasks that divide cleanly across separate files or packages.	App, CLI, Remote Agents	All plans (Preview)
Dynamic workflows (/run-workflow)	Agent writes and runs a Python script coordinating parallel() and pipeline() agents.	Fan-out audits across many files or repeatable staged pipelines.	App, CLI, Python SDK	All plans
Boost (/boost)	Multi-agent pipeline where workers implement, challenge, fix, and re-verify solutions.	Hard bugs, race conditions, and complex algorithms.	App, CLI, IDE extensions	Paid plans
Teamwork (/teamwork)	Scoping interview followed by milestone orchestration (Critic, Challenger, Auditor) in ~/teamwork_projects/.	Multi-milestone migrations, simulations, and multi-day projects.	App, CLI, IDE extensions	Paid plans

Parallel agents and quota

Each parallel worker runs in its own fresh context window, preventing context bloat. Idle /swarm workers sleep on the board without using tokens. Active parallel workers still consume model quota faster than a single conversation.

Compare a focused single-agent prompt with a parallel /swarm prompt you can try in any repository:

Find all TODO and FIXME comments in this repository, group them by directory, and list the top three with the highest bug risk without editing any files.
Open in App
/
swarm
 Audit this repository's tests and docs in parallel: have @test-audit list untested edge cases, @docs-audit check README commands against project scripts, and @verifier cross-check both reports on the board.
Open in App
Where you stay in control
Section titled “Where you stay in control”

Agents do the heavy lifting, while you own the architecture and release bar:

Define boundaries up front with clear prompts, Rules, Hooks, and Permissions.
Review plans and diffs before accepting edits or running sensitive commands.
Keep verification objective by anchoring tasks to automated tests and visual checks.
Next steps
Section titled “Next steps”
NEXT IN LEARN
Verification and guardrails

Learn how to combine tests, live browser checks, hooks, and sandboxing to keep agent edits safe.

MULTI-AGENT
Swarm (/swarm)

Run parallel named workers and an independent verifier on a shared board.

BUILD GUIDE
Build a playable 3D browser world

Watch four parallel swarm workers and /browser build and verify a live Three.js app.

Previous
Context windows and tokens
Next
Verification and guardrails
About Google
Google products
Privacy
Terms