# Choose permissions and automation
Source URL: https://antigravity.google/docs/learn/permissions-and-unattended-runs

Permissions and unattended runsallAllLearnPermissions and unattended runs LearnAllAntigravity AppAntigravity MobileAntigravity CLIAntigravity IDEIDE extensionsAntigravity SDK
Learn
Decision guides
Choose permissions and automation
Copy Markdown
Permissions and unattended runs
Section titled “Permissions and unattended runs”

Verification and guardrails covers everyday safety habits. Once you’ve picked a surface and an agent pattern, two questions set your comfort level:

How much can Antigravity do without asking?
Will you be watching while it runs?
How much can Antigravity do without asking?
Section titled “How much can Antigravity do without asking?”

Three controls stack from broadest to strictest:

Starting preset or mode: sets whether Antigravity edits files, runs commands, or uses tools on its own or asks first.
Sandbox (a fenced-off space for commands): keeps terminal commands (text instructions on your computer) inside your project folder with no unapproved web access.
Rules and hooks (automatic overrides and checks): custom rules always win (Deny > Ask > Allow), and hooks run extra checks automatically before or after an action.
Pick a starting level
Section titled “Pick a starting level”

Compare permission levels in the desktop Antigravity App and terminal Antigravity CLI (command-line interface):

Situation	Antigravity App	Antigravity CLI	What to expect
Sensitive files	Request Review	default	Asks before sensitive actions; add Deny rules for off-limits items.
Everyday work	Request Review (App default)	default + --sandbox (or accept-edits)	App runs sandboxed commands automatically when available and asks outside it; CLI confines commands to the sandbox but still asks before running them unless toolPermission is set to proceed-in-sandbox (default also asks before file edits).
Faster supervised work (personal accounts)	Auto	auto (CLI default where available)	Safe actions run automatically; risky ones pause to ask.
Trusted, isolated spaces only	Turbo	--dangerously-skip-permissions	Turns off the sandbox and skips most approval prompts; explicit Deny rules and sensitive browser prompts still apply.

Note

If your computer doesn’t support the sandbox, both the App and CLI play it safe and ask before commands (auto stays hidden in the CLI). Work and enterprise accounts don’t have Auto yet; see Permissions and Gemini Enterprise.

Change permission levels quickly
Section titled “Change permission levels quickly”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Pick a global preset in Settings > Permissions > Permission preset, override per project in Settings > Projects, or switch from the permissions menu in the message box. See Permissions.

Need automated guardrails beyond allow/deny? See Extending Antigravity and Hooks.

Will you be watching while it runs?
Section titled “Will you be watching while it runs?”

To check on a live chat from another device, use Working remotely. Otherwise, match the run mode to your schedule:

Run mode	How long it lasts	Surfaces	Unapproved actions	Best for
Regular chat	While you chat	App, CLI, IDE extensions (code editors)	Pauses and asks	Everyday writing, coding, questions.
/goal	Until Antigravity verifies the goal is done	App, CLI, IDE extensions	Pauses and asks	Bigger tasks with clear finish lines.
/schedule	One-time timer or repeating schedule while chat stays open	App, CLI, IDE extensions	Current chat rules	Same-day reminders and check-ins.
/automation	Survives App restarts and runs in the cloud; fresh chat each run	App, Web	Blocked automatically	Daily digests and weekly reports.
agy -p	One-shot terminal run (no interactive chat); runs once, exits	CLI	Blocked automatically	Scripts and automated checks.

Neither /automation nor agy -p stalls waiting for a click; anything unapproved is blocked automatically (agy -p logs blocked actions to error output and still exits cleanly with 0, so scripts should check its output). Embedding Antigravity in Python? Use Python SDK (developer library) policies.

Quick examples
Section titled “Quick examples”
In-chat check-in (/schedule)
Section titled “In-chat check-in (/schedule)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App
/
schedule
 every weekday at 9am, check meeting-notes for new files and list open action items with owners
Open in App

Ask Antigravity anytime to list or cancel it.

Setting a weekday 9am /schedule timer in the Antigravity App while the message box stays ready.

Background task (/automation)
Section titled “Background task (/automation)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App
/
automation
 every Monday at 9am Pacific time, check my open pull requests and list any with failing checks
Open in App

Pick how often it runs, your timezone, and an optional test run. New jobs start Paused in the Automations tab so you can review saved permissions first.

Setting up and turning on a recurring job in the Antigravity App Automations tab.

One-shot terminal run (agy -p)
Section titled “One-shot terminal run (agy -p)”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

One-shot -p mode is CLI-only. In the App, use /schedule or /automation.

Keep unattended runs safe
Section titled “Keep unattended runs safe”
Keep the sandbox on so commands stay inside your project folder without unapproved internet access, and review unfamiliar repositories in Restricted Mode with Workspace trust.
Approve only the specific actions a task needs, and inspect a paused automation’s permissions before enabling it.
Pass --print-timeout (plus a specific mode and model) in agy -p scripts, since there’s no default timeout.
Sign in once interactively with agy before scripting, and check error output for blocked actions (agy -p still exits 0 when an action is blocked).
Save Turbo and --dangerously-skip-permissions (the CLI equivalent of Turbo) for isolated, trusted spaces only. Both turn off the sandbox, though explicit Deny rules and sensitive browser steps like file uploads still apply.
Next steps
Section titled “Next steps”
NEXT IN LEARN
Build a playable 3D browser world

Apply prompting, swarms, and live browser checks in a hands-on build guide.

REFERENCE
Permissions

Full allow/ask/deny rules, priority order, and App and CLI settings.

SCHEDULING
Automation command (/automation)

Persistent background jobs with scoped permissions.

CLI AUTOMATION
Headless mode

Options, output formats, and script patterns for agy -p.

Previous
Choose a remote workflow
Next
Playable 3D browser world
About Google
Google products
Privacy
Terms