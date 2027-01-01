# Browser
Source URL: https://antigravity.google/docs/browser

Browser useappAntigravity AppFeaturesBrowser use Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Work with agents
Browser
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
Browser use
Section titled “Browser use”

In Google Antigravity, the agent can open web pages, interact with your running application, inspect console errors and failed network requests, take screenshots, and verify visual fixes before finishing a task.

Surface or mode	Availability
Built-in browser and browser agent (Antigravity App)	Available on macOS, Windows, and Linux with zero external browser setup for personal Google Accounts (Free, Plus, Google AI Pro, Google AI Ultra), Google Workspace pay-as-you-go and Gemini Team plans (v2.40.0+, enabled by default unless turned off by your administrator), Gemini Enterprise (v2.41.0+, when Browser access is enabled by your administrator), and unmanaged Google Cloud pay-as-you-go projects (v2.41.0+). Unavailable on free-tier or unmanaged Google Workspace accounts (without Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, or a connected Google Cloud project) and SSH windows. For cloud runs, see Remote Agents.
Chrome DevTools subagent (/browser)	Available in Antigravity CLI, on free-tier or unmanaged Google Workspace accounts and older Antigravity App builds (unless disabled by your administrator), and in local workspaces in Antigravity IDE and the Google Antigravity VS Code extension.
Antigravity Mobile (Android, iOS, iPadOS)	Tap Watch live on running browser cards (Cloud and Remote Control); tap Take control / Hand back (Android) or Take Control / Hand Back (iOS/iPadOS) on paired Remote Control hosts to interact or sign in.

Browser use in the Antigravity App: ask the agent to playtest a local checkout page, watch the browser subagent open localhost:5174/checkout in the built-in browser and reproduce a calculation error, inspect the Review diff after the code fix, and verify the updated total with zero console errors.

Antigravity App
App
Antigravity CLI
CLI
Antigravity IDE & Extensions
IDEs
Antigravity App
Start a browser task
Section titled “Start a browser task”

When signed in with a personal Google Account, a Google Workspace pay-as-you-go, Gemini Team, or Gemini Enterprise plan (with Browser access enabled), or a connected Google Cloud pay-as-you-go project, you don’t need to set up Chrome or type a slash command first. Describe what you want verified, tested, or researched in the message box, and the main agent starts a browser subagent automatically in the built-in browser:

Playtest Annual billing with promo code LAUNCH15 on http://localhost:5174/checkout, fix any bug you hit, and verify the updated total in the browser.
Open in App

You can also invoke /browser explicitly whenever you want to direct a request straight to the browser subagent:

/
browser
 Open http://localhost:3000, switch to a 390px mobile viewport, verify that the navigation drawer opens and closes cleanly, and report any console errors.
Open in App

As the task runs, the built-in browser stays open in the side panel beside your conversation—for example, opening https://antigravity.google live to verify the hero layout, primary buttons, and navigation links while reporting console and network checks inline:

For quick questions answered by static documentation text, the agent reads pages directly without opening a browser tab. It delegates to the browser subagent when a task needs live rendering, clicks or form input, responsive layout checks, visual screenshots, console or network inspection, or pages where you’re signed in.

Check your active browser backend

Open Settings > Browser > Browser Actuation Rules. Accounts with the built-in browser active show “It runs in the built-in browser, so no separate browser install is needed.” Free-tier or unmanaged Google Workspace accounts (without Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, or a connected Google Cloud project) or older App builds show “Requires Google Chrome”, and /browser connects to local Chrome (Set up Chrome). If your organization administrator disables Browser access, both the built-in browser and /browser are unavailable and Settings > Browser shows an administrator notice.

Model usage
Section titled “Model usage”

Each browser subagent runs in its own isolated context window so page snapshots and screenshots don’t crowd your main conversation:

Default model: Browser subagents run on a Gemini Flash model by default to keep UI interactions fast and conserve higher-tier quota. To run the browser subagent on a specific model from your model picker, ask for it in your prompt.
Quota fallback: If Gemini Flash quota runs out or isn’t available, the agent stops and asks how you want to proceed instead of switching to another model automatically.
Watch, browse alongside, and take over
Section titled “Watch, browse alongside, and take over”

In the Antigravity App, the built-in browser lives in the side panel right next to your conversation so you can see every click, scroll, and input as it happens:

Tab and cursor indicators: While an agent controls a tab, the tab’s icon changes to an agent cursor arrow (with a spinning ring while a page loads). On the page, an animated cursor moves between targets, adapts for scrolling and typing, and displays a status pill describing the current step (or Thinking… while the subagent plans its next move).
No focus theft: Browser subagents run without taking keyboard focus away from your conversation box or other tabs. Scrolling or clicking inside an agent-controlled tab doesn’t abort the run, and opening a manual tab of your own keeps working normally.
Foreground tab protection: If you’re actively reading a tab in the side panel when the agent starts browsing, new browser subagents open their own tabs in the background instead of navigating away from the page you’re viewing.
Run parallel browser tabs
Section titled “Run parallel browser tabs”

For multi-page audits, environment comparisons, or broad documentation sweeps, the agent can launch multiple browser subagents concurrently. Each subagent owns its own dedicated tab in the side panel and cannot navigate, inspect, or close another subagent’s tab or tabs that you opened yourself.

Parallel browser subagents in the Antigravity App: three browser subagents open Pricing, Docs, and Changelog tabs simultaneously to spot a quota mismatch while you type a follow-up prompt in the conversation without losing focus.

Pause, take over, and sign in
Section titled “Pause, take over, and sign in”

Stop and take over: Click the red Stop button at the bottom of any agent-controlled tab to halt that browser subagent and take manual control (Browser: you took over). Stopping the main conversation also stops its active browser subagents.

Sign in and resume: The built-in browser keeps an isolated, persistent cookie profile per Antigravity account (separate from Chrome) so site sessions stay signed in across restarts. When a task hits Google Sign-In, third-party OAuth/SSO (Microsoft, Apple, Okta, Auth0), MFA, passkeys, or a CAPTCHA:

Let the agent pause with the login page open in the built-in browser tab.
Sign in directly in that tab (or sign in ahead of time in any built-in browser tab).
Reply in chat (for example, Signed in, continue) so the browser subagent resumes from the authenticated tab.
Use the built-in browser manually
Section titled “Use the built-in browser manually”

You can use the Antigravity App’s built-in browser on personal Google Accounts, Google Workspace pay-as-you-go, Gemini Team, and Gemini Enterprise plans (with Browser access enabled), and connected Google Cloud pay-as-you-go projects to preview local servers, read docs next to your code, and send page context back to the agent (free-tier or unmanaged Google Workspace accounts without Workspace pay-as-you-go, Gemini Team, Gemini Enterprise, or a connected Google Cloud project don’t include the built-in browser):

Open a page or tab:
Click a link in an agent response or artifact to open it in the built-in browser.
Hold CMD (macOS) or CTRL (Windows and Linux) while clicking a link—or middle-click it—to open it in a background built-in browser tab. Hold CMD + SHIFT (macOS) or CTRL + SHIFT (Windows and Linux) to open it in a new foreground tab.
Hold SHIFT (or OPTION on macOS / ALT on Windows and Linux) while clicking a link to open it in your system’s default external browser.
Press CMD + T (macOS) or CTRL + T (Windows and Linux), or click New Tab (+) in the side panel, and choose Browser (or type a URL or search query directly into Search or enter a URL). For local HTTP servers, include http://, such as http://localhost:3000.
Toolbar controls: Use Back, Forward, and Reload to navigate; click the connection security icon in the address bar to check TLS certificate details or choose Cookies and site data > Clear cookies and site data for that site; open Downloads to view downloaded files; click Add screenshot to conversation (the camera icon) to attach a snapshot of the visible viewport to your prompt; or click Open in external browser.
Comment or quote selected text: Select text on a page and right-click to choose Comment or Quote:
Comment (or press C): Attaches feedback anchored to the passage and sends it with your next message.
Quote (or press CMD + L on macOS / CTRL + L on Windows and Linux): Inserts the selected passage and page URL into your message box.
Connect hardware devices: During manual browsing, sites that use WebUSB, WebHID, or Web Serial display a device picker below the address bar so you can choose a device and click Connect.
Configure browser settings
Section titled “Configure browser settings”

In the Antigravity App, open Settings > Browser to manage both the built-in browser and the browser subagent:

Built-in browser
Section titled “Built-in browser”
Open Links In: Choose whether clicking web links in chat opens them in the Built-in Browser (default) or your External Browser.
Download Location: View, Change…, or Reset the folder where built-in browser downloads are saved (~/Downloads by default).
Browsing data: Manage cookies and clear built-in browser data for your signed-in account:
Click Manage to open Cookies by Site, search by domain, and delete cookies for individual sites. Deleting a site’s cookies usually signs you out of that site. (Other site data such as local storage, IndexedDB, and cache is cleared through Clear.)
Click Clear to open the Clear Browsing Data? dialog, select Browsing history (visited URLs and address-bar autocomplete suggestions), Cookies and other site data (cookies, site storage, and cache—this signs you out of all sites in the built-in browser and reloads open tabs), or both, and click Clear.
To clear cookies and storage for a single open page directly, click the security icon in that site’s address bar and select Cookies and site data > Clear cookies and site data.
Browser subagent
Section titled “Browser subagent”
Browser Actuation Rules: Click Edit to open Browser Actuation Permissions, where you can add Allow, Ask, or Deny rules under Execute URLs (sites the subagent may open) and Download files (sites the subagent may download from). For matching rules and enterprise domain restrictions, refer to Allowlist and denylist.
Browser Javascript Execution Policy (shown when using Chrome DevTools MCP): Controls whether the Chrome-based /browser subagent asks before running evaluate_script (Request Review, default), runs without asking (Always Proceed), or blocks custom in-page scripts (Disabled). When the built-in browser agent is active, arbitrary in-page JavaScript execution isn’t used, so this setting is hidden.
Organization controls: If your organization’s administrator disables the browser subagent, the Browser Subagent section shows a notice instead of these controls.
Browser profiles and cookies
Section titled “Browser profiles and cookies”

Which browser profile the browser subagent uses depends on where it runs:

Built-in browser in the Antigravity App (eligible accounts): On personal Google Accounts, Google Workspace pay-as-you-go, Gemini Team, and Gemini Enterprise plans (with Browser access enabled), and connected Google Cloud pay-as-you-go projects, the browser subagent runs inside the App’s built-in side-panel browser rather than Google Chrome. It keeps an isolated, persistent cookie profile per Antigravity account, separate from Chrome, persisting across tabs and app restarts. Manage cookies or clear browsing data under Settings > Browser > Built-in Browser (Manage or Clear next to Browsing data), or clear a single site from the address-bar security icon (Cookies and site data > Clear cookies and site data).
Google Chrome with /browser (Antigravity CLI, Antigravity IDE, VS Code, and free-tier or unmanaged Google Workspace accounts in the Antigravity App): The subagent doesn’t create a separate Chrome profile. Instead, it connects to the Google Chrome that’s already running on your computer through remote debugging and shares the same cookies and sign-ins as your normal Chrome browsing. Because it can open pages on sites where you’re signed in, allow only the sites that you want it to act on in Allowlist and denylist. Antigravity IDE doesn’t include a built-in browser.
Permissions and safety guardrails
Section titled “Permissions and safety guardrails”

Browser subagents combine your permission preset with dedicated site, upload, download, and page-isolation protections:

Guardrail	Behavior and rules
Site navigation (execute_url)	Under Request Review and Auto, unapproved sites pause on Allow executing actions on this URL? (Yes, allow this time, Yes, allow domain in this conversation, or Yes, always allow domain, with editable targets). Every cross-origin redirect hop is checked. Loopback (localhost, 127.0.0.1, [::1]) is isolated per port (enter bare localhost in Browser Actuation Rules for all ports), and sensitive Google subdomains (mail.google.com, docs.google.com, drive.google.com, calendar.google.com, chat.google.com, console.cloud.google.com) always require explicit rules.
File uploads	Agents can select only task-staged files (up to 20 files, 50 MiB each, 100 MiB total), never arbitrary disk files. Every upload pauses on Allow uploading files to origin? (Yes, allow this time)—even in Turbo.
File downloads (download_url)	Pre-configure Download files in Browser Actuation Rules. Built-in agent downloads pause on Allow the browser agent to download a file? (showing filename, origin, redirect source, MIME type, and folder; data: and blob: always ask once, even in Turbo). Approved files save to Download Location with an Agent badge (Show in folder only). Executables, scripts, and active markup (.exe, .dmg, .pkg, .msi, .bat, .cmd, .ps1, .sh, .dll, .so, .dylib, .html, .svg, .xml, .wasm) are blocked.
Turbo preset	Auto-approves general execute_url navigation and standard HTTP(S) download_url downloads outside your Deny list or admin domain restrictions. Uploads, data:/blob: downloads, sign-in pages, payment surfaces, and blocked file types stay gated or blocked.
Always-on protections	Blocked & masked surfaces: Identity providers (accounts.google.com, myaccount.google.com, Microsoft, Apple, Okta, Auth0) and payment processors (Stripe, PayPal, Adyen, Braintree, Google Pay) are blocked from actuation; sign-in, payment, and unapproved cross-origin iframes are masked in screenshots/snapshots. Isolated worker: Uses structured actions with no workspace/shell tools or arbitrary in-page JS, and scrubs cookies, Authorization headers, and OAuth/JWT tokens from logs. Hijack blocks: No fullscreen, pointer/keyboard lock, external-to-localhost/LAN redirects, or cloud metadata/link-local access.
Allowlist and denylist
Section titled “Allowlist and denylist”

Antigravity asks before the browser subagent opens a site or downloads a file from a domain that you haven’t allowed. To decide ahead of time, add rules to Browser Actuation Rules: allow the sites that the subagent can open or download from without asking, and deny the ones that it must never use.

When the subagent opens a site or downloads a file
Section titled “When the subagent opens a site or downloads a file”

When the subagent tries to open a page on a site that has no rule, Antigravity prompts Allow executing actions on this URL? and asks you to choose one of the following:

Option	What it does
Yes, allow this time	Allows the site for the rest of the subagent’s current task.
Yes, allow domain in this conversation	Allows the site until the conversation ends.
Yes, always allow domain	Adds an allow rule for the site to your Browser Actuation Rules.
No	Denies the request. You can tell the agent what to do instead.

When the built-in browser agent triggers a file download, a matching Allow the browser agent to download a file? prompt offers per-run, conversation, or always-allow choices for that domain (data: and blob: downloads always ask for one-time approval, and executable or active-markup file types are automatically blocked).

Edit the rules
Section titled “Edit the rules”

To open Browser Actuation Permissions:

Antigravity App: Go to Settings > Browser, and in the Browser Subagent section, click Edit next to Browser Actuation Rules.
Antigravity IDE and VS Code: Click Antigravity in the status bar and select Open Settings > Browser (or run Antigravity: Open Settings from the Command Palette), and then click Edit next to Browser Actuation Rules.

You can configure two separate rule lists:

Execute URLs (execute_url): Sites that the browser subagent is allowed, asked about, or denied from opening and interacting with.
Download files (download_url): Sites from which the browser subagent may download files.

Next to Execute URLs or Download files, click Add, choose Allow, Ask, or Deny, and enter a site such as https://example.com or localhost:3000. To change or delete a rule, click Edit or Remove next to it.

How rules match
Section titled “How rules match”
Domain and subdomains: A rule matches the domain and its regular subdomains. It doesn’t match paths, so a rule for example.com also covers docs.example.com and every page on both. Every cross-origin redirect hop is checked before the agent interacts with the destination.
Deny takes precedence: A Deny rule wins over an Allow rule for the same site, including under the Turbo permission preset.
Per-port localhost isolation: Loopback addresses (localhost, 127.0.0.1, [::1]) are matched per port—a rule for localhost:3000 doesn’t cover localhost:8080. Enter localhost without a port to match all ports on localhost.
Sensitive Google subdomains: Google properties that hold sensitive account or workspace data—such as accounts.google.com, myaccount.google.com, mail.google.com, docs.google.com, drive.google.com, calendar.google.com, chat.google.com, colab.research.google.com, and console.cloud.google.com—always require their own explicit rule. A rule for google.com or cloud.google.com doesn’t cover them (and sign-in and payment hosts remain blocked from agent actuation even if added).
Direct URL reads: These rules apply to the browser subagent. Web pages that the main agent reads directly without opening a browser tab are controlled by Network Access Rules (read_url) in Permissions.
Rules set by your organization
Section titled “Rules set by your organization”

If your organization’s administrator sets the domains that the browser subagent can use, the subagent can’t open any other site. The administrator’s domains appear under Organization Allowed Domains (Read-Only) in the Browser Actuation Rules, and Antigravity still asks before opening them unless you add an allow rule. If your administrator disables the browser subagent, the Browser Subagent section of the settings shows a notice instead of the rules.

Compare browser modes across surfaces
Section titled “Compare browser modes across surfaces”
Capability	Antigravity App (built-in browser, eligible accounts)	Antigravity CLI and App Chrome fallback (/browser)	Antigravity IDE and VS Code (IDEs tab)
Browser engine and setup	Built-in side-panel browser (zero external browser or Node.js setup)	Local Google Chrome (v144+) using Chrome DevTools MCP (npx / Node.js in CLI; bundled runtime in App)	Local Google Chrome (v144+) using Chrome DevTools MCP (npx / Node.js; local workspaces)
How to start	Plain-language prompts (auto-invoked) or /browser <task>	/browser <task>	/browser <task>
Parallel browser subagents	Yes, each in its own isolated built-in browser tab	Single active Chrome debugging connection per instance	Single active Chrome debugging connection per instance
Cookie and sign-in profile	Isolated persistent profile per Antigravity account, with pause-and-resume login handoff	Your running Google Chrome profile	Your running Google Chrome profile
Visual playback and artifacts	Watch live in the side panel with animated cursor and Stop button; ask the agent to save screenshots as artifacts	Screenshots in subagent steps and optional session recordings (MP4 in Antigravity CLI)	Screenshots and optional WebM browser recordings
DevTools profiling & Lighthouse	Console errors and sanitized failed/recent network requests	Full DevTools performance traces, Lighthouse audits, heap snapshots, network/CPU throttling, and evaluate_script	Full DevTools performance traces, Lighthouse audits, console/network logs, throttling, and evaluate_script (per JS policy)
Next steps
Section titled “Next steps”
Verification and guardrails: Learn how live browser checks fit into a layered agent verification loop.
Build a playable 3D browser world: See /browser inspect lighting presets, console logs, and camera framing on a live Three.js app.
Browser command (/browser): Set up Chrome remote debugging and explore Chrome DevTools MCP capabilities and example prompts.
Agent permissions: Learn how permission presets, read_url, execute_url, and download_url work together.
App panels and split view: Manage browser, file, artifact, and review tabs side by side with your conversation.
Screenshots: Save browser screenshots as artifacts and leave region comments for the agent.
Previous
Search and command palette
Next
Remote Control
About Google
Google products
Privacy
Terms