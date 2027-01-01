# 3D pop-out poster studio
Source URL: https://antigravity.google/docs/learn/build-3d-pop-out-poster-studio

Build a 3D pop-out poster studioappAntigravity AppLearnBuild a 3D pop-out poster studio Antigravity App LearnAntigravity AppAntigravity CLI
Learn
Build guides
3D pop-out poster studio
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Build a 3D pop-out poster studio
Section titled “Build a 3D pop-out poster studio”

Build a 3D Pop-Out Poster Studio from an empty folder using /rewind (or Undo in the Antigravity App), /btw, and /copy. Powered by Nano Banana 3 (Google DeepMind launch and the Gemini API image generation guide), the studio splits a flat poster into four floating 3D layers you can tilt, relight, edit one layer at a time, and save as a standalone 3D web card.

3D Pop-Out Poster Studio walkthrough: start from one flat Kyoto poster that fans into four editable 3D layers, build and test the studio from a single prompt, test a neon CRT glitch filter and snap both files and chat back to clean Iteration 1 with /rewind, draft a Layer 2 Shiba Inu swap prompt with /btw and /copy btw, switch to Moonlit Mist, and save a shareable 3D web card. The video has sound.

Availability and prerequisites

Rewinding a turn: Available on all plans with /rewind (alias /undo) in the Antigravity CLI, or by hovering a turn and clicking Undo in the Antigravity App.
Side questions and clipboard copy: /btw is available on all plans in the Antigravity App and Antigravity CLI. In the CLI, /copy btw copies the latest /btw answer straight to your system clipboard as raw Markdown.
Nano Banana 3 access: Built into Google Antigravity for users with personal Google Accounts with no extra setup required (used by the agent to generate assets during the build). Running live gemini-nano-banana-3 poster splits and layer edits inside your local studio app is optional and requires a GEMINI_API_KEY from Google AI Studio with API billing enabled; the bundled Kyoto sample works locally with no API key.
Model & quota profile: Lightweight single-thread build that runs cleanly on Gemini Helium or Gemini Hydrogen (Medium) across all plans (Free, Google AI Plus, Google AI Pro, Google AI Ultra, and Gemini Enterprise) or Orchestrator on paid Google AI Pro, Google AI Ultra, and Gemini Enterprise plans.
Before you start
Section titled “Before you start”
Requirement	Details
Format	Single starter prompt + /rewind visual experiment + /btw and /copy btw layer edit
Antigravity surface	Antigravity App or Antigravity CLI (agy)
Local tools	Node.js 22+ (for built-in http, fetch, and node --test). Zero external npm packages required.
API key (optional)	A GEMINI_API_KEY from Google AI Studio (with API billing enabled) if you want live gemini-nano-banana-3 layer splits and layer edits on your own posters. The bundled Kyoto sample works with no API key.
MCP or plugins	None. Everything works out of the box with no extra MCP setup.
What you’ll practice
Section titled “What you’ll practice”
Prompting and instructions: Specifying exact API payload constraints (v1beta/interactions, opaque background Layer 0, transparent cutout Layers 1 to 3), loopback binding, and bundled sample fallbacks upfront.
Context windows and tokens: Keeping creative dead ends out of active context with /rewind (or Undo) and offloading side prompts to /btw.
How AI agents work: Pairing fast creative experimentation with clean file-and-chat rollbacks instead of patching over rejected visual edits.
Verification and guardrails: Checking request payloads, layer extraction, HTML-escaped web card export, and CSP headers using zero-dependency node --test coverage before spending API calls.
Build it step by step
Section titled “Build it step by step”

To build and customize the 3D Pop-Out Poster Studio from scratch, do the following:

Create an empty project folder named popout-poster-studio and open it in Antigravity:

Antigravity App
App
Antigravity CLI
CLI

Create an empty popout-poster-studio folder using Finder, File Explorer, or the folder picker, then open it as a new project in the Antigravity App: click the New Project icon in the left sidebar, click Add Folder to select popout-poster-studio, and click Create (see Projects).

Run the starter prompt. Make sure popout-poster-studio is your active project first. Click Open in App on the card below, or click Copy prompt and paste it into your workspace composer or agy:

Build a 3D Pop-Out Poster Studio in this folder with zero-dependency Node.js 22+ (ESM) and plain HTML/CSS/JS:
1) src/nanoBananaClient.mjs calling gemini-nano-banana-3 on the v1beta Interactions API (/v1beta/interactions) to split a flat poster into 4 PNG layers (Layer 0 opaque background, Layers 1-3 transparent cutouts) and edit one layer in place using GEMINI_API_KEY;
2) server.mjs on 127.0.0.1:4180 with CSP headers, /api/health, /api/samples, /api/decompose, /api/edit-layer, and /api/export-html;
3) a dark gallery browser UI with mouse-tilted 3D depth, Flat 2D Original, Spread 3D Layers, Edit Any Layer (with an editable swap prompt box, Edit Layer Live button, and bundled zero-key Calico Cat / Shiba Inu Layer 2 sample preview), Warm Lantern / Moonlit Mist / Studio Print lighting, layer toggles, and Save Web Card export;
4) a bundled 4-layer Kyoto sample poster (plus the Shiba Inu Layer 2 variant) for zero-key preview and node:test unit tests.
Run npm test and confirm everything passes.
Open in App
Studio module	What Antigravity builds
src/nanoBananaClient.mjs	Targets gemini-nano-banana-3 on /v1beta/interactions without forcing background: "transparent" on layer splits so Layer 0 stays an opaque background and Layers 1 to 3 return transparent PNG cutouts.
server.mjs (127.0.0.1:4180)	Loopback static and API server with strict CSP headers, /api/health, /api/samples, /api/decompose, /api/edit-layer, and /api/export-html.
Browser gallery UI & tests	Smooth 3D mouse tilt, Flat 2D Original, Spread 3D Layers, Edit Any Layer (including bundled Calico Cat and Shiba Inu Layer 2 previews), three lighting presets, Save Web Card, and node --test coverage.

Try a bold visual experiment and roll it back cleanly. Once clean Iteration 1 is running, test a loud visual change with this follow-up prompt:

Add a loud neon CRT scanline glitch filter over the whole poster.

When Iteration 2 overpowers your poster, roll straight back to clean Iteration 1 so the rejected visual edit leaves both your files and active context:

Antigravity App
App
Antigravity CLI
CLI

Hover the glitch turn in the conversation, click Undo, and leave Revert file changes checked to roll both your chat history and workspace files back to clean Iteration 1 (or uncheck Revert file changes to keep your code edits and rewind only the conversation).

Draft a layer-swap prompt on the side. Use /btw to write a targeted Layer 2 swap prompt without cluttering your main coding thread:

Antigravity App
App
Antigravity CLI
CLI

Run /btw Write a one-line Nano Banana 3 prompt to swap the calico cat on Layer 2 for a smiling Shiba Inu. to open a Side Question tab, then copy the tailored prompt so it is ready to paste into the studio’s Edit Layer Prompt box.

Verify and launch the studio locally:

Antigravity App
App
Antigravity CLI
CLI

Antigravity runs the unit tests during the build and can start or restart the local server directly from your conversation. If the studio is not running yet, ask Antigravity in the conversation to start or restart popout-poster-studio on port 4180 (export GEMINI_API_KEY before launching if you want live Nano Banana 3 splits and layer edits).

Open http://127.0.0.1:4180 in your browser and confirm each control:

Moving your cursor tilts the Kyoto Twilight poster smoothly in 3D with zero console errors
Clicking Spread 3D Layers fans all four transparent poster layers apart in 3D space, and Flat 2D Original flips back to the flat poster
Inside Edit Any Layer, paste your /copy btw prompt into Edit Layer Prompt and click Edit Layer Live (or use the bundled zero-key sample preview) to swap the calico cat on Layer 2 for a smiling Shiba Inu while the sky (Layer 0), Torii gate (Layer 1), and KYOTO title (Layer 3) stay untouched
Adjust Layer Spacing, Tilt Strength, and 3D Angle, switch between Warm Lantern, Moonlit Mist, and Studio Print, and click Save Web Card to export a standalone HTML file
Optional live split and edit: upload any PNG, JPEG, or WebP poster, add your GEMINI_API_KEY, and click Split Live or Edit Layer Live to run gemini-nano-banana-3 on your own artwork
Why /rewind and /copy fit this build
Section titled “Why /rewind and /copy fit this build”
Creative apps invite bold visual swings, and half of them miss. Neon glitch shaders, heavy lighting filters, or dramatic animations are worth testing live. If you ask an agent to patch over a rejected visual turn in the same thread, stale CSS and assumptions stay in your context window and can bleed into future edits. Selecting the glitch turn in /rewind (or clicking Undo on the glitch turn with Revert file changes in the Antigravity App) restores both your workspace files and chat history straight back to clean Iteration 1 and puts the prompt back in your composer so you can adjust one phrase.
/btw + /copy btw keeps side prompts clean and clipboard-ready. Dragging a mouse across wrapped terminal lines breaks multi-line prompts and Markdown. Asking /btw keeps your layer-swap prompt brainstorm out of main coding history, and /copy btw puts the exact raw Markdown onto your clipboard even after you dismiss the /btw card.
Why this prompt works
Section titled “Why this prompt works”

Three guardrails in the starter prompt keep the build reliable from turn one:

Opaque background on Layer 0 with transparent foreground cutouts: Leaving background: "transparent" off the layer-split call while setting mime_type: "image/png" lets gemini-nano-banana-3 return a filled-in opaque sky on Layer 0 alongside clean transparent cutouts on Layers 1 to 3 so you can tilt layers or edit one subject in place without punching holes in the backdrop.
Zero-key bundled sample and unit tests: Including a bundled four-layer Kyoto sample (plus the Shiba Inu Layer 2 variant) and node --test coverage lets Antigravity verify API request builders, layer extraction, HTML-escaped card export, and local routing immediately before you spend any API calls.
Safe loopback defaults built in: Specifying 127.0.0.1:4180, strict CSP headers, and escaped web card exports guides Antigravity to wire safe DOM rendering, path guards, and in-memory API key handling automatically.
Make it yours
Section titled “Make it yours”

Once your studio is running, copy and paste any follow-up prompt below into your open popout-poster-studio conversation, or click Open in App while that project is active:

Floating shadow-box paper theater (quick tweak)
Section titled “Floating shadow-box paper theater (quick tweak)”
Add a Paper Theater toggle that puts a dark wooden shadow-box frame around the poster and casts soft paper-theater shadows from each floating cutout onto the layer behind it as you move the mouse.
Open in App
Phone tilt motion mode (quick tweak)
Section titled “Phone tilt motion mode (quick tweak)”
Add a Phone Tilt toggle that tilts the 3D pop-out poster automatically using the motion sensors on phones and tablets, plus a Center View button to reset the angle.
Open in App
One-click before-and-after layer strip (intermediate)
Section titled “One-click before-and-after layer strip (intermediate)”
Add a Save Layer Strip button that draws a clean horizontal breakdown image showing the original flat poster on the left followed by each separated transparent layer on a dark checkerboard card, ready to save as a PNG and share online.
Open in App
Troubleshooting
Section titled “Troubleshooting”
Port 4180 is already in use: The verification server from the build step may still be listening, or another local app is bound to 4180. Open http://127.0.0.1:4180 directly, ask Antigravity in your conversation to restart the studio on another port, or run PORT=4181 node server.mjs from the terminal.
Live poster splitting returns an authentication error: Confirm GEMINI_API_KEY is exported in the same shell or session where server.mjs started (or paste it into the live split panel if your UI includes a key input). You can keep previewing the bundled Kyoto Twilight poster and the Calico Cat to Shiba Inu swap without a key.
Selecting Turn 1 in /rewind or App Undo instead of the glitch turn: Both /rewind and Undo revert to the state before the turn you pick. Always pick the glitch turn itself (Turn 2) to return to clean Iteration 1; selecting Turn 1 rewinds before your initial studio build.
No browser updates after restarting the server: Confirm the local server is still listening (in the Antigravity App, ask Antigravity to restart popout-poster-studio; in the Antigravity CLI, check the terminal running node server.mjs) and hard-refresh http://127.0.0.1:4180.
Next steps
Section titled “Next steps”
CLI GUIDE
Managing CLI conversations

Learn how /rewind, /fork, and /resume keep long sessions clean across files and chat history.

FEATURE GUIDE
Side question command (/btw)

Ask read-only side questions while the agent works and copy answers cleanly with /copy btw.

BLOG
Nano Banana 3 in Google Antigravity

See how Nano Banana 3 powers transparent cutouts, reference-guided visuals, and multi-turn consistency.

Previous
Live bouncing-ball odds game
Next
Cozy main street
About Google
Google products
Privacy
Terms