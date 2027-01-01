# Choose a remote workflow
Source URL: https://antigravity.google/docs/learn/working-remotely

Working remotelyappAntigravity AppLearnWorking remotely Antigravity App LearnAntigravity AppAntigravity MobileAntigravity CLIWeb
Learn
Decision guides
Choose a remote workflow
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
Working remotely
Section titled “Working remotely”

Antigravity has three cross-machine options with similar names. Ignore the word “remote” and ask two questions: where are you typing? and where should Antigravity do the work?

Picking an app for your own computer first? See Choosing a surface.

Which one should you pick?
Section titled “Which one should you pick?”
Connect over SSH (SSH is a secure link to another computer): your files live on a remote Linux server, and you want to open them from the App on your laptop.
Remote Control: your files and tools live on your own computer, and you want to check in or approve steps from your phone or another browser.
Remote Agents: you want Antigravity to run in Google’s cloud using GitHub, Google Drive, or uploaded files so your laptop can stay off.
Browser web UI (agy --hub): you want Antigravity’s visual workspace in a local browser directly from Antigravity CLI on a headless Linux server, WSL, or devbox over ssh -L, with no cloud relay or desktop app install.

Both Remote Control and Remote Agents work in the native Antigravity Mobile apps (see mobile eligibility) and in any browser at antigravity.google.com. Use the device switcher to jump between cloud chats and your connected computers, with native push notifications, biometric host unlock, and adaptive foldable, tablet, and iPad split views on mobile (or add the web dashboard to your home screen).

Key limits to check
Section titled “Key limits to check”
What to check	Connect over SSH	Remote Control	Remote Agents
Who can use it	Personal and business plans; requires a 64-bit Linux server.	Same Google Account on both devices (subject to plan and org policy).	All personal Google Account plans (including Free and Google AI Plus), plus eligible Gemini Team plans and Google Workspace pay-as-you-go when enabled by an administrator (off by default; not Gemini Enterprise). See availability.
If your computer sleeps	Keeps running on the server and reconnects automatically.	Phone or viewer can sleep; your main computer must stay awake.	Keeps running in the cloud while you’re offline.
Files and local tools	Remote server’s folders, tools, and customizations.	Your computer’s files, unsaved edits, and local tools.	GitHub repositories, Google Drive, or uploads, plus repository or uploaded rules and skills. No local-only folders or tools.
Built-in browser	Not built in (links open locally; /browser can attach to Chrome on the server).	Uses your computer’s browser setup (including live view and takeover on mobile).	Runs inside the cloud environment (live view on desktop web and mobile).

Check each linked guide above for full operating system requirements, minimum versions, voice support, and unsupported CLI (terminal app) commands.

Fastest way to start
Section titled “Fastest way to start”
Connect over SSH
Section titled “Connect over SSH”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

In the sidebar (requires Software Engineering layout), click Create New Project > SSH Host…, enter your server details, and sign in. See Connect over SSH for setup help.

Remote Control
Section titled “Remote Control”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Open Settings > Environments, turn on Enable Remote Control, and pick your computer at antigravity.google.com. See Remote Control for troubleshooting.

Remote Agents
Section titled “Remote Agents”
Antigravity App
App
Antigravity CLI
CLI
Antigravity App

In the message box project menu, click New Project > Remote, attach GitHub repositories, Google Drive files, or uploads, and start chatting (or open antigravity.google.com with no install). See Remote Agents for limits and plugins.

Leaving work (or a multi-agent run) going while you step away? Next, set safe boundaries in Permissions and unattended runs.

Next steps
Section titled “Next steps”
NEXT IN LEARN
Permissions and unattended runs

Set what Antigravity can do while you're away.

FEATURES
Connect over SSH

Open a Linux server in the Antigravity App.

FEATURES
Remote Control

View your awake computer from any browser.

FEATURES
Remote Agents

Run cloud chats with GitHub, Drive, or uploads.

Previous
Choose an agent pattern
Next
Choose permissions and automation
About Google
Google products
Privacy
Terms