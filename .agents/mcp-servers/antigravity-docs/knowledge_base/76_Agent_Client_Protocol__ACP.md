# Agent Client Protocol (ACP)
Source URL: https://antigravity.google/docs/cli/acp

Agent Client Protocol (ACP) - Antigravity CLIcliAntigravity CLIFeaturesAgent Client Protocol (ACP) - Antigravity CLI Antigravity CLI FeaturesAntigravity CLI
Features
CLI and editors
Antigravity CLI
Agent Client Protocol (ACP)
Markdown
AVAILABLE ON:
Antigravity CLI
Agent Client Protocol (ACP)
Section titled “Agent Client Protocol (ACP)”

Use Antigravity CLI as the coding agent inside your editor. The agy acp command starts an Agent Client Protocol (ACP) server, so editors that support ACP, such as Zed, JetBrains IDEs, Android Studio, and Xcode, can run the agent in their own chat panel.

agy acp [flags]

Your editor launches agy acp as a subprocess and talks to it with JSON-RPC over stdin and stdout. You don’t run the command yourself. The agent, its tools, your sign-in, and your settings come from Antigravity CLI, so the agent behaves the same in the editor as it does in the terminal.

This video demo shows how to configure ACP in the Zed editor:

Quick start
Section titled “Quick start”

Install Antigravity CLI and confirm that your version includes ACP:

agy acp --help

Sign in once with an interactive agy session, or run agy acp --login. agy acp reuses the cached credentials.

Register agy with the argument acp as a custom agent in your editor. For example, in Zed’s settings.json:

{
  "agent_servers": {
    "Antigravity": {
      "type": "custom",
      "command": "agy",
      "args": ["acp"]
    }
  }
}

Start a new thread with Antigravity in your editor’s agent panel.

For setup steps for each editor, permissions, authentication methods, flags, and troubleshooting, refer to the full guide:

Other editors (ACP)
Connect VS Code, Zed, JetBrains IDEs, Android Studio, Xcode, and other ACP clients to Antigravity CLI.
Next steps
Section titled “Next steps”
Headless mode: Run the agent non-interactively in scripts and CI.
Permissions: Configure which actions the agent can take without asking.
Reference: Full command and flag reference.
Previous
Headless mode
Next
Status line customization
About Google
Google Products
Privacy
Terms