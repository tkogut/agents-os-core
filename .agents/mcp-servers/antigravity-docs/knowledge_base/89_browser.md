# /browser
Source URL: https://antigravity.google/docs/commands/browser

Browser command (/browser)appAntigravity AppCommandsBrowser command (/browser) Antigravity App CommandsAntigravity AppAntigravity CLIIDE extensionsAntigravity IDE
Commands
App and CLI
/browser
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
IDE
Browser command (/browser)
Section titled “Browser command (/browser)”

Hand a web task directly to the browser subagent to open pages, interact with your running app, inspect console and network activity, capture screenshots, and verify visual fixes.

Full browser guide

For built-in browser workflows, parallel tabs, sign-in handoff, browser profiles, IDE browser settings and recordings, and allowlist/denylist rules across the App, CLI, and IDEs, see Browser use.

Overview
Section titled “Overview”

Many development tasks end in a browser: confirming that a layout fix rendered, reproducing a console error, filling in a form end to end, or verifying a signed-in flow. Typing /browser instructs the main agent to delegate your request to the specialized browser subagent in its own isolated context window:

Antigravity App (built-in browser, eligible accounts): Runs directly inside the App’s built-in side-panel browser with zero external browser setup, parallel tabs across concurrent subagents, an animated live cursor, a one-click Stop takeover button, and pause-and-resume sign-in handoff. Available on personal Google Accounts, Google Workspace pay-as-you-go and Gemini Team plans, Gemini Enterprise (when Browser access is enabled by your administrator), and unmanaged Google Cloud pay-as-you-go projects. On these accounts, the main agent also starts browser subagents automatically from plain-language prompts—you don’t have to type /browser unless you want to force a browser subagent run. For availability details, walkthroughs, and demos, refer to Browser use.
Antigravity CLI, Antigravity IDE, and Chrome fallback in the Antigravity App (Chrome DevTools MCP): Used in the CLI, in IDE workspaces, on free-tier or unmanaged Google Workspace accounts (without Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, or a connected Google Cloud project), and on older App builds. Controls your running local Google Chrome (v144+) through the Chrome DevTools MCP server, which Antigravity starts automatically when /browser is invoked (using npx in the CLI and IDE, or the App’s bundled Node.js runtime). Supports Chrome DevTools performance traces, Lighthouse audits, heap snapshots, device/network throttling, custom script evaluation (evaluate_script), and optional session recordings when interacting with a page (MP4 in Antigravity CLI; WebM in other surfaces). Chrome must already be running on the same machine with remote debugging enabled; refer to Set up Chrome.

Note

In Google Cloud–managed Gemini Enterprise, browser access is off by default. Until your administrator turns on Browser access in Gemini Enterprise > Settings > AI developer tools in the Google Cloud console, the built-in browser and /browser are unavailable and Chrome DevTools MCP tools, including the Chrome DevTools plugin, fail with a permission error even if you haven’t set any deny rules. In the Gemini Admin Console (Google Workspace pay-as-you-go, Gemini Team plans, and Gemini Enterprise plans managed in the Gemini Admin Console), Browser is enabled by default unless an administrator turns it off. /browser is also supported in the Antigravity IDE and the Google Antigravity VS Code extension for local workspaces; refer to the IDEs tab in Browser use.

Run a browser task
Section titled “Run a browser task”

Type /browser followed by the task. Describe a clear end condition so the subagent knows when to return, such as “report whether X renders” or “capture a screenshot of Y.”

Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Type /browser in the message box (or, on an eligible Antigravity App account with the built-in browser active, ask in plain language):

/
browser
 Open http://localhost:3000, resize to a 390px-wide mobile viewport, verify the navigation drawer opens and closes, and capture a screenshot of each state
Open in App

When the built-in browser is active, it opens a side-panel tab where you can watch the subagent live or click Stop to take over, or click the subagent’s name in your conversation to inspect its step log:

Running the browser subagent in the Antigravity App (using /browser or plain language on eligible accounts): watch the subagent open localhost:5174/checkout in a built-in browser tab, reproduce a calculation bug with the live animated cursor, and verify the updated total after applying a code fix.

To comment on a screenshot, ask the agent to save it to the conversation’s artifacts or click Add screenshot to conversation in the browser toolbar. For parallel tabs and sign-in handoff demos, refer to Browser use and Screenshots.

Set up Chrome
Section titled “Set up Chrome”

Tip

If you’re signed in to the Antigravity App with a personal Google Account, a Google Workspace pay-as-you-go, Gemini Team, or Gemini Enterprise plan (with Browser access enabled), or a connected Google Cloud pay-as-you-go project, skip this section—/browser runs inside the built-in browser with no Chrome or Node.js setup required.

When running /browser in the Antigravity CLI, in the Antigravity IDE or the Google Antigravity VS Code extension, on a free-tier or unmanaged Google Workspace account in the Antigravity App, or on an older App build, the subagent attaches to Google Chrome (version 144 or later) that’s already running on the same local machine as your workspace (remote SSH, Dev Container, and cloud workstation sessions cannot attach to Chrome on your local computer). It doesn’t launch Chrome for you, and Chrome doesn’t need to be signed in. Before you run /browser:

In the Antigravity CLI or IDE: Ensure Node.js is installed so npx is on your PATH (used to launch chrome-devtools-mcp; the desktop Antigravity App includes its own bundled runtime).
Open Google Chrome (v144+).
Go to chrome://inspect/#remote-debugging.
Turn on Allow remote debugging for this browser instance.

If remote debugging is off, Antigravity displays Remote Debugging Required with these steps. When the subagent connects, Chrome asks you to allow remote debugging—click Allow within 60 seconds so the subagent can attach to the browser. In an SSH window, /browser connects to Chrome running on the remote SSH host rather than on your local computer.

What the browser subagent can do
Section titled “What the browser subagent can do”

Both browser engines navigate pages, click, hover, drag, type, upload approved files, capture screenshots and page snapshots, resize viewports, and inspect console errors and network requests. When connected to Chrome through Chrome DevTools MCP, the subagent additionally exposes DevTools profiling and auditing tools:

Capability	Built-in browser (App, eligible accounts)	Chrome DevTools MCP (CLI, IDE, and App Chrome fallback)
Navigate and manage tabs	Open URLs, wait for pages, and run multiple browser subagents in parallel isolated tabs.	Open a URL, create or close pages, switch tabs, and wait for elements or text.
Interact with the page	Click, double-click, right-click, hover, drag, scroll, press keys, type text, select options, and upload or download approved files, with live cursor visualization and Stop takeover.	Click, hover, drag, press keys, type text, fill fields or forms, upload files, and handle dialogs.
Inspect state	Capture page snapshots and screenshots, and read console messages and sanitized network requests.	Capture accessibility snapshots and screenshots, list console messages and network requests, and record optional interaction videos (MP4 in Antigravity CLI).
Debug, profile, and emulate	Resize the viewport and verify live hot-reload changes without external setup.	Evaluate JavaScript (evaluate_script), run performance traces and Lighthouse audits, take heap snapshots, and emulate slow networks or CPU throttling.

In the Antigravity App, open Settings > Browser and go to the Browser Subagent section to configure browser permissions:

Browser Actuation Rules: Click Edit to manage Execute URLs (sites the subagent can open without asking or must never open) and Download files (sites the subagent may download from). For matching rules, localhost:port isolation, and enterprise domain policies, refer to Allowlist and denylist.
Browser Javascript Execution Policy (Chrome DevTools MCP only): Choose whether the Chrome-based subagent can run custom JavaScript (evaluate_script) in the page. Request Review (the default) asks for your approval first, Always Proceed runs scripts without asking, and Disabled blocks them. When the built-in browser agent is active, arbitrary in-page JavaScript execution isn’t used, so this setting is hidden.

If your organization’s administrator has disabled the browser subagent, the section displays a notice instead of these settings. In the Antigravity IDE, click Antigravity in the status bar and select Open Settings > Browser to manage the same controls; refer to the IDEs tab in Browser use.

Example tasks
Section titled “Example tasks”

The following prompts show typical /browser workflows:

Verify a UI fix:

/
browser
 Reload http://localhost:5173/settings and confirm the save button is no longer disabled after editing the display name
Open in App

Reproduce a console error:

/
browser
 Go to http://localhost:3000/checkout, add any item to the cart, and report the full text and stack of any console errors
Open in App

Check responsive and slow-network behavior:

/
browser
 Load http://localhost:3000 with a Slow 3G network profile and a 375px viewport, then screenshot the hero section once it finishes loading
Open in App

Research documentation:

/
browser
 Open the Astro docs for content collections and summarize how to define a schema with zod
Open in App
Next steps
Section titled “Next steps”

Explore related documentation:

Verification and guardrails: Pair unit tests, live browser checks, and permission rules to ship reliable code.
Build a playable 3D browser world: Try a step-by-step build guide that verifies a live WebGL scene with /browser.
Browser use: Watch live built-in browser workflows, parallel browser tabs, sign-in handoff, and browser settings in the Antigravity App.
Subagents: Learn how built-in and custom subagents run in isolated contexts.
Permissions: Control which browser tools run automatically and which ask first.
Artifacts: Find screenshots and session recordings the subagent produces.
Slash commands overview: Browse every available slash command.
Previous
/boost
Next
/btw
About Google
Google products
Privacy
Terms