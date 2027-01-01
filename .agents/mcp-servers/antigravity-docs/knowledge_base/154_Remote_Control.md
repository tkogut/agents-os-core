# Remote Control
Source URL: https://antigravity.google/docs/remote-control/?tab=mobile

Remote ControlappAntigravity AppFeaturesRemote Control Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWeb
Features
Work remotely
Remote Control
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
Remote Control
Section titled “Remote Control”

Steer your local Antigravity App and Antigravity CLI sessions from Antigravity Mobile (Android, iOS, and iPadOS) or any web browser while keeping your local workspace and toolchains intact. Available on personal Google Accounts and admin-enabled work accounts (check eligibility).

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity Mobile
Control local hosts from Antigravity Mobile
Section titled “Control local hosts from Antigravity Mobile”

Once Remote Control is enabled on your desktop Antigravity App (2.40.0+ for work accounts), Googlebook, or CLI (1.5.28+ for work accounts) host, your paired workstation connects over encrypted WebRTC and appears right inside Antigravity Mobile alongside Remote (see mobile eligibility for supported accounts and host versions).

Install Antigravity Mobile (Get started with Antigravity Mobile) on Android 14+ or iOS 26+ / iPadOS 26+ and sign in with the same eligible Google Account used on your host machine.
Pair directly by scanning the QR code shown under Settings > Environments > Remote Control in the desktop Antigravity App (or from a conversation’s title-bar menu (⋮) > Remote Control) using the built-in in-app QR scanner or opening an antigravity.google.com /r/ or /remote/ link (via Android App Links or iOS Universal Links; the in-app parser also accepts antigravity.google links), or open the All devices picker on Home (including Connect a Computer…) or the Devices sheet in the composer.
Unlock the host with biometrics or your device screen lock if prompted (Require authentication is on by default under Settings > Connected machines on Android and Settings > Connected Machines on iOS and iPadOS), then select your online computer (Connected · Direct on your local network, Connected · Relayed remotely, or Available on standby when more than two computers are online). Hosts that are locked, offline, or reconnecting (Locked, Connecting…, Reconnecting…, Offline) display live status badges in the list.
Pick a local repository and branch—or select Clone from GitHub…, Open Folder… (including New Folder), or create an isolated Git worktree—from the native bottom sheet, then send your prompt.
Tap Watch live on running browser subagent cards to view frames (and Take control / Hand back on Android or Take Control / Hand Back on iOS and iPadOS to interact directly), open http://localhost:<port> links inside an isolated in-app preview, manage that computer’s plugins from Plugins, and keep Needs you and Finished runs push notifications enabled (sensitive details are redacted on locked screens).

On unfolded Android foldables and Android tablets (600dp+), unfolded iPhone Duo, and iPad, opening Review Changes or a generated artifact expands into a two-pane split view beside the live Remote Control conversation. For a full walkthrough of the mobile UI, see Mobile workflows and UI.

Availability and organization controls
Section titled “Availability and organization controls”

Note

Remote Control is available on personal Google Accounts, and on eligible Gemini Team plans and Google Workspace pay-as-you-go accounts when enabled by your administrator (off by default) in the Gemini Admin Console (Developer tools > Antigravity > Remote Control), including on Antigravity Mobile for Android, iOS, and iPadOS (work accounts require Antigravity App 2.40.0+ or Antigravity CLI 1.5.28+ on the host). When disabled by organization policy, reverse tunnels are blocked and remote handoff options appear disabled in the app and on antigravity.google.com. It isn’t available on Gemini Enterprise accounts.

Next steps
Section titled “Next steps”

Explore related documentation and guides:

Web UI (agy --hub): Serve the Antigravity visual workspace directly from the CLI on localhost or over ssh -L without a cloud relay.
Connect over SSH: Open a remote Linux machine directly in an Antigravity App window over OpenSSH.
Remote Agents: Run agent sessions in an isolated remote environment without keeping a local machine online.
Settings overview: Explore configuration options across Antigravity.
Permissions and security: Configure permission presets and tool access rules.
Previous
Browser
Next
Connect over SSH
About Google
Google products
Privacy
Terms