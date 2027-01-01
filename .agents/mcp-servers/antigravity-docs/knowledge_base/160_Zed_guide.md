# Zed guide
Source URL: https://antigravity.google/docs/ide/extensions/zed

Zed - IDE extensionsideIDE extensionsGet startedZed - IDE extensions IDE extensions Get startedIDE extensions
Get started
IDE extensions
Editors
Zed
Copy Markdown
Zed
Section titled “Zed”

Antigravity integrates directly into the Zed editor for high-performance, agentic editing within your native Rust-powered workflow.

Prerequisites
Section titled “Prerequisites”

Ensure that you meet the following prerequisites before installing the extension:

Zed: Version 0.140.0 or later on macOS or Linux.
Antigravity entitlement: A Google Account with any Antigravity plan (including the free tier) or Gemini Enterprise.
Installation and setup
Section titled “Installation and setup”

Complete the following steps to install Antigravity in Zed:

Open Zed.
Open the Command Palette (CMD + SHIFT + P on macOS, CTRL + SHIFT + P on Linux and Windows).
Enter agent: open settings and press ENTER.
Navigate to External Agents > Add > Install from Registry.
Search for Antigravity.
Click Install.
Open the Agent Panel, click +, choose Antigravity under External Agents, and sign in when prompted with your Google Account or Gemini Enterprise credentials.

Note

Upgrading from an earlier ACP extension release? Zed now runs on the Antigravity CLI ACP server (agy acp). Sign in once when prompted after updating; your existing conversations are imported automatically when you reopen them.

Permissions and file access
Section titled “Permissions and file access”

Antigravity in Zed uses the Antigravity CLI permission model to control which files, directories, and tools the agent can access.

To configure allow/deny rules or restrict access to sensitive files, see Permissions.

Next steps
Section titled “Next steps”
Agent Client Protocol (ACP): Learn about ACP sessions, hooks, flags, custom agy acp setup, and troubleshooting.
Hooks: Run custom scripts before or after tool calls, model invocations, and turns.
Gemini Enterprise: Configure enterprise sign-in, license selection, and governance.
Previous
Android Studio
Next
Xcode
About Google
Google products
Privacy
Terms