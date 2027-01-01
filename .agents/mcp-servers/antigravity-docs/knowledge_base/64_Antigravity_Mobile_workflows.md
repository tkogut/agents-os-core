# Antigravity Mobile workflows
Source URL: https://antigravity.google/docs/mobile/workflows

Mobile workflows and UI - Antigravity MobilemobileAntigravity MobileFeaturesMobile workflows and UI - Antigravity Mobile Antigravity Mobile FeaturesAntigravity Mobile
Features
Mobile, CLI, and editors
Antigravity Mobile workflows
Copy Markdown
AVAILABLE ON:
Antigravity Mobile
Mobile workflows and UI
Section titled “Mobile workflows and UI”

Antigravity Mobile adapts the desktop Antigravity agent dashboard into native Android Material 3 and iOS 26 interfaces—optimized for single-hand triage on phones and two-pane side-by-side review on unfolded Android foldables, Android tablets, iPhone Duo, and iPad.

Use the tabs below to see how each core workflow behaves on mobile.

Core mobile workflows
Section titled “Core mobile workflows”
Remote Agents
Remote Control
Approvals
Diffs and files
Plugins
Remote Agents
Run autonomous tasks remotely
Section titled “Run autonomous tasks remotely”

When you select Remote in the composer scope bar, your session executes inside an isolated, Google-managed cloud sandbox (Remote Agents).

Always-on background execution: Lock your phone, switch apps, or step onto a flight—the agent keeps running and syncs every step back to your dashboard.
GitHub repositories and standalone runs: On personal Google Accounts, connect GitHub with in-app OAuth to create a project (From GitHub repo…) and pick your target branch (GitHub repository connections aren’t available on Google Workspace accounts; see Remote Agents availability). You can also start a standalone run without a project (No project, or Empty project in Android’s project picker) or continue existing remote projects. (Google Drive pickers and persistent project file uploads are configured on desktop or web.)
Models, thinking effort, and permissions: Pick from supported frontier models (including plan-eligible preset Orchestrator variants), tune thinking effort (Low, Medium, High, Extra, or Max where supported), and set your Remote permission preset (Request review / Request Review or Turbo) per conversation or under Settings > Permissions (new Remote conversations default to Turbo, with the inherited option badged From settings). Custom Orchestrator planner and effort controls—and the Auto permission preset where supported on the host—are available on paired Remote Control sessions.
Attachments: Attach up to 10 files or photos per turn (up to 8 MiB each on Remote; up to 20 MiB each on paired Remote Control hosts; 80 MiB total per turn; inline remote attachments support text, code, and images—plus PDFs where enabled—and exclude audio, video, and archives).
Step checklists, live previews, scheduled-task consent, and control: Follow progress in the expandable step checklist above the composer (for example, 4/5 to 5/5 steps checked off live), open interactive HTML pages and SVG previews directly in the app (Preview and Code), preview http://localhost:<port> servers started by the agent, and tap Watch live on a running browser subagent card to view live frames. When asking a remote agent to run a scheduled task while you are offline, authorize one-time offline access inline (Connect and Retry), or tap Stop anytime to redirect the run.

Input, slash commands, mentions, and dictation
Section titled “Input, slash commands, mentions, and dictation”
Slash commands, skills, workflows, and MCP prompts: Type / in the mobile composer to trigger slash commands, installed Skills, workflows, and (on Remote Control sessions) MCP prompts synced from your account or host.
Context @ mentions: Type @ in the composer on both Android and iOS to mention files, folders, past conversations, and rules.
Built-in voice dictation vs. Live Voice:
Both Android and iOS / iPadOS include a built-in microphone dictation button inside the composer for hands-free prompt capture (tapping Send while recording automatically finalizes active speech). Android also adds a Voice run Quick Settings tile for starting dictated runs from anywhere.
Two-way real-time Voice mode (Gemini Live) is not supported on mobile.

Platform highlights: Android vs. iOS
Section titled “Platform highlights: Android vs. iOS”

Both apps deliver the same core agent dashboard, cloud agents, biometric-secured Remote Control, built-in QR scanner, approvals, inline Markdown artifact comments, diffs, Swarm sheet, live browser streaming, localhost previews, @ mentions, voice dictation, and Plugin Marketplace, while leaning into native OS strengths on each platform:

Platform capability	Android (14+)	iOS and iPadOS (26+)
Appearance	Material 3 UI with system, light, and dark themes plus Full color, Zenith, and Graphite app-logo finishes	iOS 26 UI with system, light, and dark themes plus Full color, Zenith, and Graphite app-logo finishes
Large-screen split view	Draggable two-pane split on unfolded foldables (hinge-aware, such as Pixel Fold) and Android tablets (600dp+)	Two-pane sidebar and conversation or diff inspector on iPad and unfolded iPhone Duo
Multitasking and shortcuts	Floating Android Bubbles, New run and Voice run Quick Settings tiles, and launcher shortcuts	Separate Needs you and Finished runs push alerts, Universal Links (/r/, /remote/), and antigravity:// links
Security and capture	Biometric or screen-lock host unlock, App Links, inline notification replies, Share sheet, and Ask Antigravity	Face ID, Touch ID (iPhone Duo), or passcode host unlock, redacted lock-screen alerts, and in-app QR scanner
Media and composer	Inline PDF and video playback, one-tap Proceed on plans, voice dictation, @ mentions, / menu, and Quote	Inline PDF and video playback, voice dictation, @ mentions, / menu, and Quote
Android
iOS and iPadOS
Android

Troubleshooting
Section titled “Troubleshooting”
Symptom	What to do
Paired computer shows Offline	Confirm the desktop Antigravity App (2.40.0+ for work accounts), Googlebook, or CLI (1.5.28+ for work accounts) is awake, online, signed in with the same Google Account, and has Remote Control enabled (including in the Gemini Admin Console for work accounts).
Paired computer shows Locked	Tap the computer and authenticate with biometrics, Face ID, Touch ID, passcode, or device screen lock (controlled by Require authentication under Settings > Connected machines / Connected Machines).
Paired computer shows Available	When more than two paired computers are online, standby hosts appear as Available—tap the host to connect on demand over WebRTC.
Plugin shows Needs reconnect	Open Settings > Manage plugins (Android) or Settings > Plugins (iOS and iPadOS), select Remote or the paired computer, and reconnect via OAuth or credentials.
Remote run unavailable or asks to verify	Confirm you are signed in with a supported account (including Hosted remote agents enabled for Google Workspace accounts), complete any in-app verification prompt, or check usage and subscription status under Settings; otherwise select a paired Remote Control computer.
Local preview lacks live reload	Isolated http://localhost:<port> previews support standard HTTP requests and do not proxy WebSockets or Server-Sent Events (SSE); reload the preview or open the host browser for live sockets.
Next steps
Section titled “Next steps”
Install and sign in with Get started with Antigravity Mobile or open the Download page.
Configure cloud sandboxes and repositories in Remote Agents, or pair your workstation in Remote Control.
Connect Google Workspace, GitHub, and partner tools in Plugins, review all mobile features in the Features overview, or explore highlights on the Antigravity Mobile product page.
Previous
Deploy and host apps
Next
Browser web UI (--hub)
About Google
Google products
Privacy
Terms