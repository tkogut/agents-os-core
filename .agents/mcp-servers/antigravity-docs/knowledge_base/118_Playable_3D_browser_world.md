# Playable 3D browser world
Source URL: https://antigravity.google/docs/learn/build-3d-browser-world

Build a playable 3D browser worldappAntigravity AppLearnBuild a playable 3D browser world Antigravity App LearnAntigravity AppAntigravity CLI
Learn
Build guides
Playable 3D browser world
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Build a playable 3D browser world
Section titled “Build a playable 3D browser world”

Build Skycrest Archipelago, a playable low-poly 3D world, from an empty folder using /swarm and /browser. This build guide draws inspiration from Google’s Three-Live project and Three.js builders. One prompt splits terrain, glider physics, crystals, and tests across four parallel agents. You then verify the live WebGL scene visually with no local 3D software required.

Skycrest Archipelago walkthrough: run one /swarm prompt, watch four parallel agents build and test the 3D world, and inspect three sky presets in /browser. The video has sound. Parts of the video are sped up.

Availability and prerequisites

/swarm (Preview): Available on all plans in the Antigravity App and Antigravity CLI (when admin settings allow it on business and enterprise accounts). Parallel workers use quota faster than a single thread.
/browser: Built-in browser checks run in the Antigravity App on personal Google Accounts, Google Workspace pay-as-you-go, Gemini Team, and Gemini Enterprise plans (when Browser access is enabled by your administrator), and connected Google Cloud pay-as-you-go projects (refer to Browser use for minimum App versions). In the Antigravity CLI and on free-tier or unmanaged Google Workspace accounts, /browser uses local Google Chrome v144+. Turn on chrome://inspect/#remote-debugging first (and keep npx on your PATH in the CLI).
Before you start
Section titled “Before you start”
Requirement	Details
Format	Single starter prompt + live visual check
Antigravity surface	Antigravity App or Antigravity CLI (agy)
Local tools	Node.js 22+ (for node --test, plus npx for CLI /browser) and Python 3 (to serve static files). Internet access is required for the Three.js CDN module.
Browser backend	Built-in browser on eligible App accounts (personal, Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, and Google Cloud pay-as-you-go). Local Google Chrome v144+ with chrome://inspect/#remote-debugging turned on for CLI and free-tier or unmanaged Workspace accounts.
MCP or plugins	None. No Blender, Unity, or external texture packs required.
What you’ll practice
Section titled “What you’ll practice”
Prompting and instructions: Scoping goals, file boundaries, constraints, and acceptance checks inside one starter prompt.
Context windows and tokens: Keeping each subsystem in its own clean worker context instead of one oversized thread.
How AI agents work: Coordinating parallel named workers and an independent @verifier on a shared /swarm board.
Verification and guardrails: Pairing fast node --test math assertions with live /browser visual and console checks.
Build it step by step
Section titled “Build it step by step”

To build and verify Skycrest Archipelago from scratch, do the following:

Create an empty project folder named skycrest-archipelago and open it in Antigravity:

Antigravity App
App
Antigravity CLI
CLI

Create an empty skycrest-archipelago folder using Finder, File Explorer, or the folder picker, then open it as a new project in the Antigravity App: click the New Project icon in the left sidebar, click Add Folder to select skycrest-archipelago, and click Create (see Projects).

Run the starter prompt. Make sure skycrest-archipelago is your active project first. Click Open in App on the card below, or click Copy prompt and paste it into your workspace composer or agy:

/
swarm
 Build a playable 3D explorer ("Skycrest Archipelago") using a Three.js CDN import map in index.html (no bundler or npm install) in four slices: @world (src/terrain_math.js, src/world.js: island, ocean, pines, rocks, 4 sky islands, clouds, Daylight/Golden Sunset/Starlight presets toggled with T), @physics (src/player.js: glider with WASD or arrow-key movement, Space jump/glide, Shift boost, island landings, terrain-clamped Follow and C-key Orbit camera), @gameplay (src/gameplay.js, index.html, src/main.js: 8 glowing crystals, Web Audio chimes, glass HUD, inline SVG favicon), and @verifier (tests/world_math.test.mjs Node tests for terrain, islands, and crystals, plus local server and /browser check of all 3 sky presets with zero console errors).
Open in App
Cards
Table
Worker	Owned files	Responsibilities

Follow the parallel agents on the Swarm board. Watch @world, @physics, @gameplay, and @verifier post progress, test runs, and screenshots on the shared board:

Antigravity App
App
Antigravity CLI
CLI

Click Open the Swarm UI in the coordinator’s reply to open the Swarm side pane. Switch between Board, Members, and Graph to inspect live messages and active workers.

Verify and launch Skycrest Archipelago locally:

Antigravity App
App
Antigravity CLI
CLI

@verifier already runs the unit tests during the build and can start or restart the local server for you directly from the conversation. If the server isn’t running yet, ask Antigravity to start or restart Skycrest Archipelago on port 4173.

Open http://localhost:4173 in your browser (or the built-in browser in the Antigravity App) and explore:

W A S D or ↑ ↓ ← → to move
SPACE to jump, and hold SPACE to glide
SHIFT to boost
T to switch between Daylight, Golden Sunset, and Starlight
C to toggle between Follow and Orbit cameras

Run a visual check anytime you edit the scene. Copy and paste this prompt into your skycrest-archipelago conversation (or click Open in App with that project active):

/
browser
 Open http://localhost:4173, verify zero console errors, cycle through Daylight, Golden Sunset, and Starlight modes with the T key, test WASD and Space gliding, and show screenshots confirming the camera never clips into terrain.
Open in App
Why /swarm and /browser fit this build
Section titled “Why /swarm and /browser fit this build”
Clear file boundaries prevent collisions. Terrain math, glider physics, crystal gameplay, and tests each own separate files. /swarm runs @world, @physics, @gameplay, and @verifier in parallel, while idle workers wait on the board without using tokens.
Unit tests and visual checks catch different bugs. node --test verifies finite heightmap math and crystal placement. /browser opens the live WebGL scene, checks console logs, inspects all three sky presets, and confirms clean camera framing.
Why this prompt works
Section titled “Why this prompt works”

Four reusable guardrails are baked into the starter prompt to avoid common 3D web pitfalls:

Three.js CDN import map (index.html): Avoids bundler setup and avoids npm install network prompts inside the terminal sandbox.
Pure math module (src/terrain_math.js): Lets @verifier run fast node --test assertions before launching a browser.
Inline SVG favicon (data:image/svg+xml): Prevents /favicon.ico 404 noise during automated /browser console checks.
Terrain-clamped camera rules in @physics: Keeps Follow and Orbit cameras above hillsides and trees, verified through /browser screenshots.
Make it yours
Section titled “Make it yours”

Once your archipelago runs, copy and paste any prompt below into your open skycrest-archipelago conversation. You can also click Open in App while that project is active:

Rainstorm mode (quick tweak)
Section titled “Rainstorm mode (quick tweak)”
/
swarm
 Add a toggleable rainstorm mode with falling rain, dark storm waves, and glowing light trails behind the glider when holding Space to glide. Verify with /browser that frame rate stays smooth and console errors stay at zero.
Open in App
60-second ring race (intermediate)
Section titled “60-second ring race (intermediate)”
/
swarm
 Add 6 floating sky rings linking the four floating islands, a 60-second countdown timer, and a best-time scoreboard in localStorage. Have @verifier add Node unit tests for timer start and reset and verify the HUD stays readable at 390px mobile width with /browser.
Open in App
Save as a 3D file (export)
Section titled “Save as a 3D file (export)”

Export your island as a standard 3D model file you can open in other 3D apps:

Add a top-right HUD button that downloads the island as a standard 3D model file (.glb) you can open in other 3D apps using Three.js's built-in GLTFExporter (three/addons/exporters/GLTFExporter.js), then verify in /browser that clicking it triggers a clean download with zero console errors.
Open in App

In the Antigravity App built-in browser, blob: file downloads pause once for approval. Click Yes, allow this time when prompted.

Troubleshooting
Section titled “Troubleshooting”
Site approval prompt for localhost:4173: Under Request Review or Auto, /browser asks Allow executing actions on this URL?. Choose Yes, allow localhost:4173 in this conversation.
Port 4173 is already in use: @verifier may still be serving the folder. Open http://localhost:4173 directly, ask Antigravity in your conversation to restart Skycrest Archipelago on another port, or run python3 -m http.server 4174 from the terminal.
CLI or Chrome /browser cannot connect: Open local Google Chrome (v144+) and go to chrome://inspect/#remote-debugging. Turn on Allow remote debugging for this browser instance, then click Allow within 60 seconds when prompted.
ALT + S does not open the CLI board on macOS: Set your terminal to send OPTION as ALT (Meta). You can also run /swarm board, which works in every terminal.
Next steps
Section titled “Next steps”
FEATURE GUIDE
Swarm (/swarm)

Learn how coordinators, named workers, and verifiers coordinate on the shared board.

VERIFICATION
Browser use

Explore built-in browser agents, parallel tabs, and Chrome DevTools checks.

AI FOUNDATIONS
Prompting and instructions

Review the prompt anatomy and constraint patterns behind this build.

Previous
Choose permissions and automation
Next
Live bouncing-ball odds game
About Google
Google products
Privacy
Terms