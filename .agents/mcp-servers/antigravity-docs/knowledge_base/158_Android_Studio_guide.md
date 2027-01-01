# Android Studio guide
Source URL: https://antigravity.google/docs/ide/extensions/android-studio

Android Studio - IDE extensionsideIDE extensionsGet startedAndroid Studio - IDE extensions IDE extensions Get startedIDE extensions
Get started
IDE extensions
Editors
Android Studio
Copy Markdown
Android Studio
Section titled “Android Studio”

In Android Studio, Antigravity is available directly from the ACP Registry.

Prerequisites
Section titled “Prerequisites”

Ensure that you meet the following prerequisites before installing the agent:

Android Studio: An Android Studio release with Bring Your Own Agent (ACP) support.
Antigravity entitlement: A Google Account with any Antigravity plan (including the free tier) or Gemini Enterprise.
Installation and setup
Section titled “Installation and setup”

To start a session:

Open the Agent tool window.
Click the agent picker at the top of the panel and choose Google Antigravity. If it isn’t installed yet, Android Studio installs it for you.
Sign in when prompted.
Type a prompt. The model and thinking level pickers appear below the prompt box.

You can also install and manage agents in Settings > Tools > AI > Agents, on the Marketplace tab. To learn more, refer to Bring Your Own Agent in the Android Studio documentation.

Note

Upgrading from an earlier ACP extension release? Android Studio now runs on the Antigravity CLI ACP server (agy acp). Sign in once when prompted after updating; your existing conversations are imported automatically when you reopen them.

Permissions and file access
Section titled “Permissions and file access”

Antigravity in Android Studio uses the Antigravity CLI permission model to control which files, directories, and tools the agent can access.

To configure allow/deny rules or restrict access to sensitive files, see Permissions.

Note

.aiexclude files are not used by the Antigravity agent’s built-in tools. Use Antigravity permission rules to restrict file access instead.

Next steps
Section titled “Next steps”
Agent Client Protocol (ACP): Learn about ACP sessions, hooks, flags, custom agy acp setup, and troubleshooting.
Hooks: Run custom scripts before or after tool calls, model invocations, and turns.
Gemini Enterprise: Configure enterprise sign-in, license selection, and governance.
Previous
JetBrains IDEs
Next
Zed
About Google
Google products
Privacy
Terms