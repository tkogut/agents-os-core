# Live bouncing-ball odds game
Source URL: https://antigravity.google/docs/learn/build-live-bouncing-ball-odds-game

Build a live bouncing-ball odds gameappAntigravity AppLearnBuild a live bouncing-ball odds game Antigravity App LearnAntigravity AppAntigravity CLI
Learn
Build guides
Live bouncing-ball odds game
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Build a live bouncing-ball odds game
Section titled “Build a live bouncing-ball odds game”

Build BounceOdds, a live bouncing-ball prediction market game, from an empty folder using /plan and /browser. This build guide draws clean-room inspiration from mday404’s Hacker News project bouncemarket. One /plan prompt lets you review and approve the server physics, live odds stream, rival bots, and Canvas UI before Antigravity writes any code. Antigravity then builds the app and verifies it with unit tests and a single /browser smoke check.

BounceOdds walkthrough: type /plan in a clean folder, review the implementation plan covering server physics, live odds streaming, and rival bots, click Proceed to build and test the app, and run one /browser smoke check placing a 50-share play-money trade. The video has sound. Parts of the video are sped up.

Availability and prerequisites

/plan: Available on all plans in the Antigravity App, Antigravity CLI, and Antigravity IDE. Antigravity drafts a reviewable Implementation Plan artifact and waits for your approval before editing files.
/browser: Built-in browser checks run in the Antigravity App on personal Google Accounts, Google Workspace pay-as-you-go, Gemini Team, and Gemini Enterprise plans (when Browser access is enabled by your administrator), and connected Google Cloud pay-as-you-go projects (refer to Browser use for minimum App versions). In the Antigravity CLI and on free-tier or unmanaged Google Workspace accounts, /browser connects to local Google Chrome v144+. Turn on chrome://inspect/#remote-debugging first (and keep npx on your PATH in the CLI).
Model & quota profile: Runs in a single thread (no parallel workers) on any model, including Gemini Helium or Gemini Hydrogen (Medium) across all plans (Free, Google AI Plus, Google AI Pro, Google AI Ultra, and Gemini Enterprise) or Orchestrator on paid Google AI Pro, Google AI Ultra, and Gemini Enterprise plans.
Before you start
Section titled “Before you start”
Requirement	Details
Format	Single /plan starter prompt + review + targeted /browser smoke check
Antigravity surface	Antigravity App or Antigravity CLI (agy)
Local tools	Node.js 20.19+ (for built-in http, node --test, and Server-Sent Events, plus npx for CLI /browser). Zero external npm packages or API keys required.
Browser backend	Built-in browser on eligible App accounts (personal, Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, and Google Cloud pay-as-you-go). Local Google Chrome v144+ with chrome://inspect/#remote-debugging turned on for CLI and free-tier or unmanaged Workspace accounts.
MCP or plugins	None. Everything works out of the box with no external services.
What you’ll practice
Section titled “What you’ll practice”
Prompting and instructions: Defining exact runtime constraints (zero npm dependencies, 127.0.0.1 binding, play-money settlement rules, and a single-screen layout) upfront.
Context windows and tokens: Keeping server physics, pricing math, bot logic, and Canvas rendering tightly scoped in one focused plan.
How AI agents work: Using /plan to align on multi-file architecture and edge cases before any files are created.
Verification and guardrails: Running deterministic node --test assertions first, then spending one targeted /browser check on real user clicks and live SSE updates.
Build it step by step
Section titled “Build it step by step”

To build and verify BounceOdds from scratch, do the following:

Create an empty project folder named bounce-odds and open it in Antigravity:

Antigravity App
App
Antigravity CLI
CLI

Create an empty bounce-odds folder using Finder, File Explorer, or the folder picker, then open it as a new project in the Antigravity App: click the New Project icon in the left sidebar, click Add Folder to select bounce-odds, and click Create (see Projects).

Run the starter prompt. Make sure bounce-odds is your active project first. Click Open in App on the card below, or click Copy prompt and paste it into your workspace composer or agy:

/
plan
 Build a clean-room live bouncing-ball prediction market web game in Node.js and HTML5 Canvas with zero external npm dependencies or API keys. First present a short plan covering: (1) deterministic 2D pegboard physics on a local Node.js server (127.0.0.1, default port 3000 overridable via PORT) with npm start and npm test scripts, streaming live ball positions over Server-Sent Events, (2) dynamic Left vs. Right share pricing starting at $0.50 with three automated bot traders (Momentum, Contrarian, and Late Sniper) reacting on bounces, and (3) a single-screen dark Canvas UI with a glowing ball trail, live odds sparkline chart, buy/sell buttons, play-money balance, and a 5-Slot Arcade board toggle. After I approve the plan, build the app, run unit tests, and run one targeted /browser smoke check to confirm smooth bouncing, shifting odds, working trades, and zero console errors.
Open in App
Plan slice	What to check before approving
1. Server physics & SSE	Fixed-timestep 2D pegboard simulation on 127.0.0.1 with seeded randomness, anti-stall nudges on peg tops, and live Server-Sent Events streaming.
2. Live odds & rival bots	Dynamic Left vs. Right pricing starting at $0.50 per share, exact buy/sell play-money settlement, and distinct rules for Momentum, Contrarian, and Late Sniper on each bounce.
3. Canvas UI & verification	Single-screen dark pegboard with glowing ball trail, real-time odds sparkline, trade tickets, 5-Slot Arcade toggle, Node unit tests, and one /browser smoke check.

Review the Implementation Plan and approve it. Antigravity pauses after writing implementation_plan.md so you can check the design before any source files are written:

Antigravity App
App
Antigravity CLI
CLI

Open the Implementation Plan artifact in the side pane. Highlight any step to leave inline comments (for example, adjusting 5-Slot Arcade middle-slot payout rules or starting play-money balance), then click Proceed (or press CMD + ENTER on macOS or CTRL + ENTER on Windows and Linux) to start building.

Verify and launch BounceOdds locally:

Antigravity App
App
Antigravity CLI
CLI

Antigravity already runs the unit tests during the build and can start or restart the local server for you directly from the conversation. If the server isn’t running yet, ask Antigravity to start or restart BounceOdds on port 3000.

Open http://127.0.0.1:3000 in your browser (or the built-in browser in the Antigravity App) and play a few rounds:

Watch the ball drop through the staggered pegboard while Left and Right share prices update on every ricochet
Choose a share size (for example 10, 25, or 50) and click Buy Left, Buy Right, or Sell to trade play money against Momentum, Contrarian, and Late Sniper
Toggle 5-Slot Arcade in the header to add arcade bumpers and five bottom payout buckets (for example L2, L1, MID, R1, R2)

Run a targeted browser smoke check anytime you edit the game. Copy and paste this prompt into your bounce-odds conversation (or click Open in App with that project active):

/
browser
 Open http://127.0.0.1:3000, confirm the ball bounces smoothly and live odds update over Server-Sent Events, place a 50-share play-money trade, toggle 5-Slot Arcade, and verify zero console errors.
Open in App
Why /plan and /browser fit this build
Section titled “Why /plan and /browser fit this build”
Real-time games fail quietly when modules drift. Physics tick rates, Server-Sent Events payloads, market-maker pricing, bot reactions, and Canvas rendering all share the same round lifecycle. /plan locks down that contract in a short reviewable artifact before a single file is created, so every module builds in sync on the first pass.
Fast unit tests and one browser check cover both layers. node --test proves deterministic physics, normalized odds, and play-money accounting in milliseconds. A single /browser pass at the end confirms live SSE streaming, Canvas animation, real trade clicks, and zero console errors without spending extra turns on visual debugging loops.
Why this prompt works
Section titled “Why this prompt works”

Four reusable guardrails are baked into the starter prompt to keep the build fast, predictable, and easy to verify:

Zero external npm dependencies (Node.js built-ins + HTML5 Canvas): Avoids package downloads, build pipelines, and version drift so the server and client start immediately with npm start.
Loopback server binding (127.0.0.1): Keeps the local game server restricted to your machine while staying directly reachable for npm test and /browser checks.
Seeded server-side physics: Running the pegboard simulation on the server prevents client desync and lets node --test assert reproducible drops and payout math deterministically.
One targeted /browser smoke check after unit tests: Catches real UI, SSE, and console issues once the core logic is already proven green.
Make it yours
Section titled “Make it yours”

Once BounceOdds is running, copy and paste any prompt below into your open bounce-odds conversation. You can also click Open in App while that project is active:

Custom peg editor (quick tweak)
Section titled “Custom peg editor (quick tweak)”
Add a Custom Peg Editor mode between rounds so players can click the pegboard to place, move, or remove orange bumper pegs before the ball drops. Add a Reset Board button, keep existing unit tests passing, and verify in /browser that custom pegs deflect the ball and shift live odds with zero console errors.
Open in App
Bounce chimes and mute toggle (quick tweak)
Section titled “Bounce chimes and mute toggle (quick tweak)”
Add subtle Web Audio API bounce chimes that play on each peg ricochet and shift slightly higher in pitch as the ball approaches the payout slots, plus a clean Mute button in the top bar. Verify in /browser that toggling mute works and console errors stay at zero.
Open in App
Multi-ball chaos mode (intermediate)
Section titled “Multi-ball chaos mode (intermediate)”
Add a toggleable 3-Ball Drop mode where three color-coded balls drop at once, live odds reflect the combined trajectories, and round settlement pays out across all three landings. Add Node unit tests for multi-ball settlement and confirm smooth rendering in /browser with zero console errors.
Open in App
Troubleshooting
Section titled “Troubleshooting”
Site approval prompt for 127.0.0.1:3000: Under Default, Auto, or Request Review, /browser asks Allow executing actions on this URL?. Choose Yes, allow 127.0.0.1:3000 in this conversation.
Port 3000 is already in use: The verification server from the build step may still be running, or another local app is bound to 3000. Open http://127.0.0.1:3000 directly, ask Antigravity in your conversation to restart BounceOdds on another port, or run PORT=3001 npm start from the terminal.
CLI or Chrome /browser cannot connect: Open local Google Chrome (v144+) and go to chrome://inspect/#remote-debugging. Turn on Allow remote debugging for this browser instance, then click Allow within 60 seconds when prompted.
No live odds updates after opening the page: Confirm the local server is still listening (in the Antigravity App, ask Antigravity to restart BounceOdds; in the Antigravity CLI, check the terminal running npm start), and hard-refresh the browser tab so the EventSource stream reconnects to the local server.
Next steps
Section titled “Next steps”
FEATURE GUIDE
Plan (/plan)

See how /plan drafts reviewable implementation plans and pauses for inline feedback before editing code.

VERIFICATION
Browser use

Explore built-in browser agents, parallel tabs, and Chrome DevTools checks.

AI FOUNDATIONS
Verification and guardrails

Pair fast unit tests with targeted browser checks and clear permission rules.

Previous
Playable 3D browser world
Next
3D pop-out poster studio
About Google
Google products
Privacy
Terms