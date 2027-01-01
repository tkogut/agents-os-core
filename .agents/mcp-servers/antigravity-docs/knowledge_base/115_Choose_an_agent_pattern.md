# Choose an agent pattern
Source URL: https://antigravity.google/docs/learn/choosing-an-agent-pattern

Choosing an agent patternallAllLearnChoosing an agent pattern LearnAllAntigravity AppAntigravity MobileAntigravity CLIAntigravity IDEIDE extensionsAntigravity SDK
Learn
Decision guides
Choose an agent pattern
Copy Markdown
Choosing an agent pattern
Section titled “Choosing an agent pattern”

After learning the basics in How AI agents work, match Antigravity’s setup to the job in front of you:

Small, bounded task: stay in a single thread (one regular chat).
Connected change across several files: choose Orchestrator.
One tough, tangled problem: run /boost.
Separate pieces where helpers need to coordinate: run /swarm.
Repeatable checks or staged steps across many items: run /run-workflow.
The five patterns
Section titled “The five patterns”
Single thread (one agent, one model)
Section titled “Single thread (one agent, one model)”

One assistant handles your task step by step in one chat. It’s the quickest option, uses the least quota (your plan’s usage allowance), and is the easiest to steer or undo.

Before adding extra agents, try turning up reasoning depth (letting the assistant spend extra time thinking before acting). See Choose a model and /effort for options.

Orchestrator (two models, one chat)
Section titled “Orchestrator (two models, one chat)”

Orchestrator stays in one chat, swapping between a stronger planner and a faster executor (a faster model that handles routine edits and checks) inside the same reply. Plain questions stay with the planner.

Vs. one top model: keeps strong planning while running faster and using less quota.
Vs. one fast model: hands back to the planner when something gets tricky or fails twice.
Vs. /boost, /swarm, or /run-workflow: no extra helpers to coordinate or wait on.

Check Choose a model for your plan’s models, or change them in Settings > Models > Orchestrator Settings or /model.

Boost (/boost, depth on one problem)
Section titled “Boost (/boost, depth on one problem)”

Use /boost when one problem is deep rather than wide, like a slippery bug. Specialist helpers take turns trying a fix, poking holes in it, and re-running checks until it holds up.

Swarm (/swarm, breadth across parts)
Section titled “Swarm (/swarm, breadth across parts)”

Use /swarm when work divides cleanly into separate pieces that still need to fit together. Your chat acts as coordinator, assigning helpers that each start fresh (avoiding crowded chat memory) and post updates on one shared board using @mentions.

It usually adds a @verifier to check the work, and you can request separate file copies for parallel edits or pick another model per helper.

Dynamic Workflows (/run-workflow, repeatable multi-step scripts)
Section titled “Dynamic Workflows (/run-workflow, repeatable multi-step scripts)”

Use Dynamic Workflows (/run-workflow) when you have a repeatable multi-step job, such as checking every file in a folder with the same checklist, running staged steps in order, or checking and retrying fixes.

You describe the steps in plain English, and Antigravity writes and runs a short Python script (using its built-in Python, so you don’t need to install Python or write code). The script runs agents in parallel or one stage at a time, collects a consistent answer from each one (such as a one-line pass/fail note per file), and summarizes the results in your main chat. Unlike /swarm, workflow agents follow a fixed track and report back to the script instead of talking to each other on a shared board. Unless your permissions already allow it, Antigravity shows you the script to approve before it runs, and you can save a script to run again later.

Quick tie-breakers
Section titled “Quick tie-breakers”
Orchestrator vs. /boost: pick Orchestrator for steady multi-file work in one chat; pick /boost when one tough bug needs challenge-and-retry rounds.
/boost vs. /swarm: depth vs. breadth. Pick /boost when everything interacts tightly; pick /swarm when separate parts can move side by side.
/run-workflow vs. /swarm: fixed script vs. peer collaboration. Pick /run-workflow for repeatable steps or running the same check across many items without agents messaging each other; pick /swarm when helpers need a shared board to coordinate, agree on how pieces fit, or adapt as they go.
Compare at a glance
Section titled “Compare at a glance”

Availability below lists the desktop App, terminal CLI (command-line interface), IDE extensions (for code editors), Remote Agents (cloud chats), and Python SDK (developer library):

Pattern	How it works	Speed and quota	Availability
Single thread	1 helper, 1 model	Lightest; scales with reasoning depth	All plans; App, CLI, IDE extensions
Orchestrator	Planner + fast executor, 1 chat	Faster than a top model alone	Eligible Pro, Ultra, Enterprise; App, CLI
/boost	Build, challenge, check in turns	Slower; higher usage	Paid plans; App, CLI, IDE extensions
/swarm	Parallel helpers + shared board	Faster overall; idle helpers cost nothing	All plans (Preview); App, CLI, Remote Agents
Dynamic Workflows (/run-workflow)	Python script runs parallel or staged agents; no shared board	Fast batch runs; can use lighter models per step	All plans; App, CLI, Python SDK (agent.beta.run_workflow)

Admin settings manage /swarm on work accounts; check Choose a model for plan rules, or Choosing a surface for IDE extensions.

For a single focused side task (like quick research, browsing, or a custom role in Extending Antigravity), Subagents handle the job in the background and report straight back. For multi-day projects, large migrations, or deep research that need an upfront scoping interview and milestone review gates, see Teamwork (/teamwork) (paid plans; App, CLI, IDE extensions).

Match your task
Section titled “Match your task”
Task	Start with	Why
Edit a doc or fix a small typo	Single thread	Bounded scope; no hand-offs needed.
Add a feature across linked files	Orchestrator	Planner guides; executor moves fast.
Hunt down a rare, tricky bug	/boost	Needs test-backed challenge rounds.
Build three interacting parts of a feature	/swarm	Helpers coordinate on a shared board and @verifier checks the result.
Check three causes of slow startup	/swarm (read-only)	Investigators share clues on the board so they don’t chase the same dead end.
Review every file in a folder with the same checklist	/run-workflow	Script runs agents in parallel and collects a consistent pass/fail note per file.
Plan before you add more agents
Section titled “Plan before you add more agents”

Settle open questions in one chat before adding extra agents. Run /grill-me and /plan as separate steps. Start with /grill-me so Antigravity asks one question at a time:

/
grill-me
 Add a monthly spending summary to our budget tracker, and pause before editing so we can review a plan.
Open in App

Once your answers are locked in, ask for a reviewable plan:

/
plan
 Turn our agreed decisions into a short plan with files to edit and checks to run.
Open in App

For clear, longer work that shouldn’t stop early, add /goal (see Permissions and unattended runs).

How to start
Section titled “How to start”
Run Orchestrator
Section titled “Run Orchestrator”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Open the model menu below the message box and pick Orchestrator (save defaults in Settings > Models > Orchestrator Settings).

Picking Orchestrator and choosing a planner from the model menu in the Antigravity App.

Run Boost (/boost)
Section titled “Run Boost (/boost)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Type /boost <task> in the message box.

Handing a tricky bug to a specialist helper with /boost and re-checking the fix in the Antigravity App.

Run Swarm (/swarm)
Section titled “Run Swarm (/swarm)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Type /swarm <task> and click Open the Swarm UI to follow Board, Members, and Graph.

Following /swarm updates across the Board and Graph tabs in the Antigravity App (sped up).

Run a dynamic workflow (/run-workflow)
Section titled “Run a dynamic workflow (/run-workflow)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Type /run-workflow <task> in the message box, approve the generated script if prompted, and expand the workflow step to follow each phase and agent card. See Dynamic Workflows for model options and saving reusable scripts.

/
run-workflow
 Review every file in docs/ for broken links or missing summaries, and return a one-line pass/fail note per file.
Open in App

Launching /run-workflow in the Antigravity App, approving the generated script, and following the Discover and Review phases (sped up).

Stretch your quota

Start in a single thread on a lighter model like Gemini Helium or Gemini Hydrogen, keep /swarm to two or three helpers, ask /run-workflow to use lighter models for bulk checks, and shrink long chats with /compact. Check usage in Settings, /usage, and Plans.

Common pitfalls
Section titled “Common pitfalls”
Don’t aim /swarm at edits in the same file; use Orchestrator or a single thread so helpers don’t collide.
Skip /boost for everyday writing or quick edits where there’s no test to run.
Clear up vague requests with /grill-me or /plan before adding extra helpers.
Give /boost and @verifier a concrete check, like a test or checklist.
Next steps
Section titled “Next steps”
NEXT IN LEARN
Working remotely

Work when your files or device are somewhere else.

BUILD GUIDE
Build a playable 3D browser world

See /swarm build a live 3D web app in parallel.

MODELS
Choose a model

Compare models, reasoning depth, and Orchestrator pairings.

Previous
Choose how to extend
Next
Choose a remote workflow
About Google
Google products
Privacy
Terms