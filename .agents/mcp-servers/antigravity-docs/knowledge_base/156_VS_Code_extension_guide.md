# VS Code extension guide
Source URL: https://antigravity.google/docs/ide/extensions/vscode

Visual Studio Code - IDE extensionsideIDE extensionsGet startedVisual Studio Code - IDE extensions IDE extensions Get startedIDE extensions
Get started
IDE extensions
Editors
Visual Studio Code
Copy Markdown
Visual Studio Code
Section titled “Visual Studio Code”

The Antigravity for Visual Studio Code extension brings the full agentic capabilities of Google Antigravity into VS Code. Converse with agents in dedicated side panels, review granular inline diffs, inspect interactive plans, and execute multi-step engineering tasks without leaving your editor.

1. Download VS Code
Get Visual Studio Code for macOS, Linux, or Windows if you don't have it yet.
2. Install Antigravity extension
Download the official Google Antigravity extension from the VS Code Marketplace.
Prerequisites
Section titled “Prerequisites”

Ensure that you meet the following prerequisites before installing the extension:

Visual Studio Code: Version 1.90 or later on macOS, Linux, or Windows.
Antigravity entitlement: A Google Account with any Antigravity plan (including the free tier) or an enterprise account enabled for Gemini Enterprise.
Installation and setup
Section titled “Installation and setup”

Complete the following steps to install the VS Code extension:

Open Visual Studio Code.
Open the Extensions sidebar (CTRL + SHIFT + X on Windows and Linux, CMD + SHIFT + X on macOS) or visit the Visual Studio Code Marketplace.
Search for Google Antigravity (published by Google).
Click Install.
Click the Antigravity icon in the Activity Bar to sign in and begin setup. The extension automatically installs the local agy backend service on first launch.

Authentication and sign-in
Section titled “Authentication and sign-in”

Antigravity uses a unified sign-in across all surfaces. The Antigravity status bar item shows your sign-in state and opens the sign-in panel or the grouped Antigravity: Show Menu (antigravity.statusMenu) command menu. To sign out from any window, run Antigravity: Sign Out (antigravity.signOut) from the Command Palette or the status bar menu; sign-in and sign-out state syncs across open VS Code windows automatically.

Learn more about authentication and entitlements:

Gemini Enterprise authentication
Learn how enterprise developers and administrators configure sign-in with Google Cloud credentials and IAM policies.
Antigravity App overview
Learn how sign-in and account entitlements work across the Antigravity App and developer surfaces.
Remote and cloud environments
Section titled “Remote and cloud environments”
Google Cloud Workstations and Google Cloud Shell: When the Cloud Developer Environments companion extension (google.cloud-developer-environments-auth) is installed, Antigravity detects ambient credentials automatically and starts without a manual sign-in step. If ambient credentials are unavailable, the extension falls back to an interactive sign-in flow in a VS Code terminal. When a pre-installed /usr/bin/agy binary is present in Cloud Workstations or Cloud Shell, the extension uses it directly instead of downloading the backend binary into ~/.gemini/bin/agy, allowing startup in restricted-VPC environments without internet egress.
Remote-SSH, WSL, Dev Containers, and tunnels: During browser sign-in, Antigravity automatically forwards the localhost callback port over Remote-SSH, WSL, and Dev Containers. When loopback port forwarding isn’t available (such as in cloud tunnels or Codespaces), Antigravity falls back to authorization-code sign-in.
Chat and context
Section titled “Chat and context”

Open the Antigravity chat by clicking the Antigravity icon in the Activity Bar, or press CMD + L (macOS) or CTRL + L (Windows and Linux) in the default VS Code Default keybinding scheme:

Action	How to trigger	Shortcut
Attach a code selection	Select code, or right-click and choose Antigravity > Add Selection to Chat	CMD + L (macOS) / CTRL + L (Windows and Linux)
Attach the active file	With no selection in an editor, or right-click a file, folder, or tab and choose Antigravity: Add to Antigravity Chat (antigravity.addFileToChat)	CMD + L (macOS) / CTRL + L (Windows and Linux)
Drag and drop files or images	Hold SHIFT while dragging local or remote files, folders, or images into the chat input	—
Send a message or add a new line	Customize in Antigravity Settings > General > Input Box > Send message to swap ENTER with CMD + ENTER / CTRL + ENTER	ENTER (send) / SHIFT + ENTER (new line)
Open quick-access menus	Click Antigravity in the status bar, run Antigravity: Show Menu, right-click inside an editor for the Antigravity submenu, or use New Conversation and More Actions… in the panel title bar	—
Attach terminal output (@terminal)
Section titled “Attach terminal output (@terminal)”

Type @terminal in the chat prompt to attach one of your open VS Code terminals to the prompt. Each mention includes that terminal’s working directory, its last command and exit code, and about the last 8,000 characters of its output, so the agent can diagnose a failing build or test run without you copying the output. This feature relies on VS Code’s terminal shell integration.

To attach output from the terminal itself, right-click in the terminal and choose Add Terminal Selection or Output to Chat (or run Antigravity: Add Terminal Selection or Output to Chat from the Command Palette). While the terminal is focused, you can also use these shortcuts:

Platform	Selected terminal text	Recent terminal output (no selection)
macOS	CMD + L (CMD + I in Antigravity Style)	CMD + L (CMD + I in Antigravity Style)
Windows and Linux	CTRL + L (CTRL + I in Antigravity Style)	CTRL + ALT + L

Clicking an attached terminal context pill in the chat composer focuses the originating terminal.

Comment on code for the agent
Section titled “Comment on code for the agent”

Leave line-scoped comments directly in local files, remote files, Git views, and diff views to queue feedback for your next prompt (enabled by default through antigravity.enableComments):

Click the + button in the editor gutter on any line, or select lines and press CMD + OPTION + M (macOS) or CTRL + ALT + M (Windows and Linux). You can also right-click a selection and choose Antigravity > Comment for Antigravity, or run Antigravity: Comment for Antigravity (antigravity.commentForSelection) from the Command Palette.
Type your instruction and click Add Comment to Chat.

You can edit or delete queued draft comments inline. All queued comments clear automatically when you send your next chat message.

Voice dictation
Section titled “Voice dictation”

On local desktop VS Code (macOS, Linux, and Windows) with a personal Google Account, you can dictate prompts directly into the chat input. Click the microphone button in the chat input to start and stop recording.

Voice dictation isn’t available in remote workspaces (such as Remote-SSH, Dev Containers, WSL, Cloud Workstations, and Cloud Shell), VS Code Web, or Gemini Enterprise and Google Workspace accounts.

Check quota and usage
Section titled “Check quota and usage”

Monitor your remaining model quota and AI credit overages directly inside VS Code:

Full quota and credits view: Open Antigravity Settings and select Usage (labeled Models & Usage or Models in earlier releases) using any of these shortcuts:
Command Palette: Antigravity: Open Settings (antigravity.openSettings)
Keyboard shortcut: CMD + SHIFT + , (macOS) or CTRL + SHIFT + , (Windows and Linux) in VS Code Default mode (refer to Keybinding schemes for Antigravity Style)
Status bar: click Antigravity in the bottom-right status bar and select Open Settings (the status bar item itself shows sign-in state, not live quota percentages)
Antigravity panel: click More Actions… (...) > Open Settings
Quick check inside chat: Click the Model selector in the chat composer and select View Usage.
Inline context and quota ring: Turn on the opt-in Context and quota indicator under Antigravity Settings > Appearance > Advanced Settings > Chat Layout to show a clickable usage ring next to the send button.

The /usage slash command applies to Antigravity CLI and ACP editors only, not the VS Code extension. For quota visibility across plans and other surfaces, refer to Check your usage and quota.

Review agent changes
Section titled “Review agent changes”

When the agent edits files, its changes appear as inline diffs in the editor:

macOS
Windows / Linux
Action	Menu or button	Shortcut
Accept focused change	Accept CodeLens or Antigravity: Accept Focused Change	ALT + ENTER
Reject focused change	Reject CodeLens or Antigravity: Reject Focused Change	ALT + SHIFT + ENTER
Resolve current file	Accept Changes in Current File / Reject Changes in Current File in the editor title bar or context menu	—
Resolve all pending files	Accept Changes in All Files / Reject Changes in All Files	—
Undo a review decision	Undo an individual or file-level Accept or Reject	CTRL + Z
Redo a review decision	Redo an undone Accept or Reject	CTRL + Y / CTRL + SHIFT + Z

To review changes in a side-by-side diff tab instead, turn off antigravity.enableInlineDiff. The diff tab’s title bar then shows Accept Changes in Current File and Reject Changes in Current File buttons.

By default, sending a new or queued chat message accepts pending changes in background files and keeps the active file’s inline diff open for review. To keep every pending review open across turns and merge later edits to the same file into one cumulative diff, turn off antigravity.autoAcceptOnChat.

Keyboard shortcuts
Section titled “Keyboard shortcuts”

Download or print a one-page VS Code shortcut card for macOS or for Windows and Linux. It follows the site’s dark or light theme:

macOS
Windows / Linux
Download PNG
Print

Antigravity for VS Code cheat sheet

Keyboard shortcuts, inline diff review, and chat commands in Visual Studio Code

Windows / Linux

Chat and navigation

Default scheme
Toggle chat / add selection
Ctrl + L
Attach terminal output
Ctrl + Alt + L
Start a new conversation
Ctrl + Shift + L
Search conversations
Ctrl + Shift + A
Open Antigravity Settings
Ctrl + Shift + ,
Open model selector
Ctrl + /
Previous / next conversation
Alt + ↑ / ↓
Find in conversation
Ctrl + F
Cancel generation
Esc

Review and App style

Diffs + App
Comment on selected code
Ctrl + Alt + M
Accept focused change
Alt + Enter
Reject focused change
Alt + Shift + Enter
Undo diff decision
Ctrl + Z
Redo diff decision
Ctrl + Y
Toggle chat (App style)
Ctrl + I
New chat (App style)
Ctrl + Shift + O
Search chats (App style)
Ctrl + K
Settings (App style)
Ctrl + ,
Chat history (App style)
Ctrl + [ / ]
VS Code Settings (AGY)
Ctrl + Alt + ,

Slash commands

Chat
/plan
Research & write a plan first
/grill-me
Interview you on edge cases
/goal
Work until verified done
/browser
Delegate web tasks to browser
/schedule
Run tasks later or recurring
/learn
Turn fixes into rules or skills
/boost
Multi-agent deep reasoning
/btw
Ask a side question mid-run
/plugin
Manage plugins and Marketplace
@terminal
Attach active terminal output
Keybinding schemes
Section titled “Keybinding schemes”

Choose between two built-in keybinding schemes in Antigravity Settings > Shortcuts (or by setting antigravity.keybindingScheme):

VS Code Default ("vscode", default): Keeps VS Code’s built-in shortcuts intact and uses non-conflicting shortcuts for Antigravity.
Antigravity Style ("agy"): Uses the same keyboard shortcuts as the standalone Antigravity App for chat, settings, and conversation history.

When you choose Antigravity Style, these shortcuts replace the defaults:

macOS
Windows / Linux
Action	Shortcut
Focus chat or attach code	CTRL + I
Start a new conversation	CTRL + SHIFT + O
Pick a conversation in chat	CTRL + K
Open Antigravity Settings	CTRL + ,
Previous or next conversation in history	CTRL + [ / CTRL + ]
Open VS Code Settings (rebound)	CTRL + ALT + ,

Note

Antigravity Style replaces VS Code’s built-in Go to Symbol in Editor and Trigger Suggest shortcuts. Select Open Keyboard Shortcuts on the Shortcuts page to inspect or override any binding in VS Code’s native Keyboard Shortcuts editor filtered to antigravity. commands.

Default shortcuts
Section titled “Default shortcuts”

The table below lists shortcuts for the default VS Code Default scheme:

macOS
Windows / Linux
Action	Shortcut
Toggle chat focus, or add the editor selection or active file to chat	CTRL + L
Add terminal selection or output to chat (terminal focused)	CTRL + L (selection) / CTRL + ALT + L
Start a new conversation	CTRL + SHIFT + L
Search or pick a conversation	CTRL + SHIFT + A
Open Antigravity Settings	CTRL + SHIFT + ,
Toggle model selector (panel focused)	CTRL + /
Select previous or next conversation (panel focused)	ALT + ↑ / ALT + ↓
Find in conversation (panel focused)	CTRL + F
Comment on selected code for Antigravity	CTRL + ALT + M
Accept the focused inline diff change or side-by-side diff	ALT + ENTER
Reject the focused inline diff change or side-by-side diff	ALT + SHIFT + ENTER
Undo an inline diff decision	CTRL + Z
Redo an inline diff decision	CTRL + Y / CTRL + SHIFT + Z
Cancel or stop generation (panel focused)	ESC

To change a shortcut, open Preferences: Open Keyboard Shortcuts and search for its command ID:

Chat and context: antigravity.toggleChatFocus, antigravity.insertSnippet, antigravity.addFileToChat, antigravity.insertTerminalSnippet, antigravity.insertTerminalOutput, antigravity.startNewConversation, antigravity.commentForSelection
Navigation and panel controls: antigravity.searchConversations, antigravity.openSettings, antigravity.dynamic.toggleModelSelector, antigravity.dynamic.conversation.selectPrevious, antigravity.dynamic.conversation.selectNext, antigravity.dynamic.conversationView.findInConversation
Accept: antigravity.inlineDiff.acceptFocusedHunk, antigravity.inlineDiff.acceptAll, antigravity.acceptAllChanges, antigravity.sideBySide.acceptAll
Reject: antigravity.inlineDiff.rejectFocusedHunk, antigravity.inlineDiff.rejectAll, antigravity.rejectAllChanges, antigravity.sideBySide.rejectAll
Undo and redo: antigravity.inlineDiff.undo, antigravity.inlineDiff.redo
Cancel generation: antigravity.dynamic.interruptAgent
Extension settings
Section titled “Extension settings”

Configure the extension in VS Code’s Settings editor (search for antigravity) or in your settings.json file:

Setting	Type	Default	Description
antigravity.keybindingScheme	String	"vscode"	Keybinding scheme for Antigravity shortcuts in VS Code: "vscode" (VS Code Default) or "agy" (Antigravity Style). Application scope.
antigravity.enableInlineDiff	Boolean	true	Shows agent changes as inline diffs with Accept and Reject CodeLens actions. When false, changes open in a side-by-side diff tab with Accept Changes in Current File and Reject Changes in Current File buttons in the tab title bar.
antigravity.autoAcceptOnChat	Boolean	true	When you send a new or queued chat message, accepts pending changes in background files while keeping the active file’s inline diff open. When false, pending reviews accumulate across turns and later edits to the same file merge into one cumulative diff.
antigravity.autoOpenFiles	Boolean	false	Opens files in the editor automatically when the agent proposes edits.
antigravity.enableComments	Boolean	true	Enables leaving comments for the agent in editors and Git diff views using the gutter + button, the editor context menu, or the keyboard shortcut.
antigravity.serverPort	Number	0	Port for the Antigravity background server. Leave at 0 (recommended) to allocate an ephemeral port automatically. Each VS Code window spawns its own background server, so prefer setting a fixed port in Workspace Settings rather than User Settings; if the configured port is already in use, Antigravity falls back to an available ephemeral port automatically.
antigravity.serverStartupTimeoutMs	Number	60000	Time in milliseconds to wait for the background server to start up and pass health checks.
antigravity.heartbeatIntervalMs	Number	15000	Interval in milliseconds between background server /healthz liveness probes (minimum 1000; 4x slower when the Antigravity view is hidden or unfocused). After 3 consecutive missed probes, Antigravity restarts the server automatically. Set to 0 to disable heartbeat probing.
antigravity.caCertificates	String	""	Path to a PEM-encoded CA certificate file (for example, a corporate TLS inspection root CA) trusted by the extension and background server alongside system root certificates. Machine scope; reload the window after changing.
antigravity.enableTelemetry	Boolean	true	Deprecated. Use the Enable Telemetry toggle in Antigravity Settings > Account instead, or run Antigravity: Manage Data Sharing & Telemetry.
Corporate networks
Section titled “Corporate networks”

If your organization routes traffic through a proxy or inspects TLS traffic, configure the following before you start VS Code.

Proxy servers
Section titled “Proxy servers”

The extension and its background server use the standard HTTP_PROXY, HTTPS_PROXY, and NO_PROXY environment variables. If those variables are not set, the extension copies VS Code’s http.proxy and http.noProxy settings into them; environment variables always take precedence. The extension keeps localhost and 127.0.0.1 in the proxy bypass list so it can always reach the local agy background server.

Custom root CA certificates
Section titled “Custom root CA certificates”

If a TLS inspection proxy (such as Zscaler) re-signs traffic with your organization’s root certificate, configure trust using your system trust store and either the antigravity.caCertificates setting or NODE_EXTRA_CA_CERTS:

Operating system trust store: Install the root certificate in your system’s trust store (Keychain Access on macOS, the Windows certificate store, or your distribution’s CA bundle on Linux).

antigravity.caCertificates setting (recommended): Export your organization’s root CA as a PEM file, set "antigravity.caCertificates" in VS Code User or Remote Settings (for example, "/etc/ssl/certs/corp-root-ca.pem" or "~/certs/corporate-root-ca.pem"), and run Developer: Reload Window. Both the extension host and the background server trust this certificate alongside system roots.

NODE_EXTRA_CA_CERTS fallback: If you manage certificates through environment variables instead of VS Code settings, point NODE_EXTRA_CA_CERTS at your PEM file before launching VS Code. Antigravity honors it as a fallback during extension sign-in, binary downloads, and proxy connections.

On macOS and Linux:

export NODE_EXTRA_CA_CERTS="$HOME/certs/corporate-root-ca.pem"
code .

On Windows, set it persistently from PowerShell or Command Prompt, then restart VS Code:

setx NODE_EXTRA_CA_CERTS "C:\certs\corporate-root-ca.pem"
Troubleshooting and diagnostics
Section titled “Troubleshooting and diagnostics”
Automatic server recovery
Section titled “Automatic server recovery”

If the local background server crashes or misses 3 consecutive /healthz liveness probes, Antigravity automatically restarts it (up to 3 restarts within 10 minutes) and reconnects the chat sidebar along with open Settings, Artifact, and Terminal tabs. To adjust the liveness probe interval or turn off heartbeat probing, configure antigravity.heartbeatIntervalMs.

Download logs for support
Section titled “Download logs for support”

To collect diagnostics for troubleshooting or a support request, run Antigravity: Download Logs for Support (antigravity.downloadLogs) from the Command Palette, the Antigravity panel More Actions… menu, or the status bar menu (Antigravity: Show Menu):

Review the privacy notice and click Continue.
Choose where to save the archive (default filename: antigravity-logs-YYYYMMDD-HHmmss.zip).

The .zip archive contains a diagnostics summary (summary.txt), extension and installation logs, the current window’s backend session log, and recent console logs from open chat panels. Common secrets and personal data are redacted on a best-effort basis; review the archive before sharing it. In remote workspaces, the archive is saved on the remote host—right-click it in the Explorer view and select Download… to copy it to your local machine.

Previous
Overview
Next
Visual Studio
About Google
Google products
Privacy
Terms