# Remote ControlSteer your local App and CLI from mobile or web→
Source URL: https://antigravity.google/docs/remote-control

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
Antigravity App
Enabling Remote Control in the Antigravity App
Section titled “Enabling Remote Control in the Antigravity App”

You can enable Remote Control directly from the Antigravity App settings:

Open the Settings panel by pressing CMD + , (or CTRL + , on Linux and Windows), or click Settings at the bottom of the left sidebar.
Under System, select Environments.
In the Remote Control section, toggle Enable Remote Control on.
(Optional) Enter a Device name (for example, workstation-primary or server-machine) to identify this computer in your device list.
To connect from another device, scan the QR code displayed beside Device name, click copy link to copy the device link (or click Pair a new device on supported work accounts), or open Remote Control from a conversation’s title-bar menu (⋮).

Connecting from a web browser
Section titled “Connecting from a web browser”

To access your remote Antigravity instance:

Open your web browser on any device and navigate to the Antigravity Remote Control Dashboard. (Tip: On mobile devices, you can optionally install the web app to your home screen to receive push notifications when agents complete tasks or request input.)
Sign in with the same Google Account that you used on your desktop application.
In the instance switcher, select the machine you want to control.
You now have full access to view active conversations, start new agent tasks, review implementation plans, and inspect artifacts.
Desktop troubleshooting
Section titled “Desktop troubleshooting”
Antigravity App desktop
Section titled “Antigravity App desktop”

If you encounter issues connecting to your desktop instance, review the following troubleshooting steps:

Machine does not appear in the web UI:
Ensure that Enable Remote Control is toggled on in the Antigravity App settings on your host machine.
Verify that your host machine has an active internet connection and is not asleep or suspended.
Check that you are signed in with the same Google Account in both the desktop app and the web browser.
Reconnection and disconnects:
If your local network connectivity drops temporarily, the web interface automatically tries to reconnect. Any running background agent tasks and shell commands continue executing on your host machine uninterrupted as long as the host maintains an internet connection.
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