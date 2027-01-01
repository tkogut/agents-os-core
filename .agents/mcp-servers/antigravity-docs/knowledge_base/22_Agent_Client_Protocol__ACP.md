# Agent Client Protocol (ACP)
Source URL: https://antigravity.google/docs/ide/extensions/acp

Agent Client Protocol (ACP) - IDE extensionsideIDE extensionsGet startedAgent Client Protocol (ACP) - IDE extensions IDE extensions Get startedIDE extensions
Get started
IDE extensions
Agent Client Protocol (ACP)
Copy Markdown
Agent Client Protocol (ACP)
Section titled “Agent Client Protocol (ACP)”

Use Antigravity in any editor that supports the Agent Client Protocol (ACP). Antigravity CLI includes an ACP server, agy acp, so any ACP client can run it and chat with the agent in its own panel. JetBrains IDEs, Android Studio, and Zed support ACP natively and offer one-click installation from the ACP Registry. Other editors can also connect manually (for VS Code, use the official VS Code extension; for Xcode, use Xcode Intelligence).

agy acp starts an ACP server that talks JSON-RPC over stdin and stdout. Your editor launches it as a subprocess, sends prompts, and renders the agent’s replies, tool calls, file diffs, and permission requests in its native UI. The agent, its tools, and your settings come from Antigravity CLI, so the agent behaves the same in the editor as it does in the terminal.

Using JetBrains IDEs, Android Studio, or Zed?

Install Antigravity in one click from the ACP Registry using the IntelliJ-based IDEs, Android Studio, or Zed guide—your editor downloads and manages agy acp automatically, with no local Antigravity CLI install required. Jump straight to Work with the agent, Authentication, or Troubleshooting.

This video demo shows how to configure a custom local agy acp agent in the Zed editor:

Before you begin
Section titled “Before you begin”

Skip this section if you installed Antigravity from the ACP Registry (JetBrains IDEs, Android Studio, or Zed)—your editor installs and updates agy acp automatically. Complete these steps only if you are configuring another ACP client or overriding agy acp flags with a local Antigravity CLI install:

Install Antigravity CLI and confirm that agy is on your PATH:

agy --version

Sign in once with an interactive agy session (or run agy acp --login for a personal Google Account). agy acp reuses the cached credentials. To authenticate from the editor instead, refer to Authentication.

Find the absolute path to agy. Some editors launch agents without your shell’s PATH:

which agy
Connect your editor
Section titled “Connect your editor”

JetBrains IDEs, Android Studio, and Zed offer one-click installation from the ACP Registry, which launches agy acp --process-per-session automatically. Use the custom agent configurations below if you want to run a local agy binary directly or customize flags. Every custom setup registers the same command: agy with the argument acp.

VS Code
Zed
JetBrains IDEs
Android Studio
Xcode
Other clients
VS Code

VS Code doesn’t support ACP natively. Install the community ACP Client extension, then add Antigravity to your user settings.json:

{
  "acp.agents": {
    "Antigravity": {
      "command": "agy",
      "args": ["acp"]
    }
  }
}

To start a session:

Open the ACP Client view from the activity bar.
Run ACP: Connect to Agent from the Command Palette and choose Antigravity.
Type a prompt in the Chat panel.

Note

The ACP Client extension is maintained by the community, not by Google. For the official Antigravity extension for VS Code, refer to VS Code.

Work with the agent
Section titled “Work with the agent”

After you connect, prompt the agent the same way you would in the terminal. The editor shows each step of the turn:

Tool calls appear as they run, with the command or file they touch.
Edits stream back as diffs, so you can review a change in the editor.
Permission requests pause the turn until you allow or deny the action.
Slash commands that Antigravity CLI supports appear in the client’s command menu, including /usage to view session token usage, context usage, and account quota without consuming a model turn.
Conversation titles update automatically as the session progresses.
Attachments and embedded resources: Paste or attach images, audio, video, PDFs, and workspace files as context in your prompt (up to 20 MiB per media attachment and 30 MiB of total inline media per prompt).
Questions: When the agent asks a question, clients that support ACP elicitation forms show a native form. Other clients show the question in chat.
Steering: Sending a prompt while a turn runs steers that turn instead of starting a new one.
Cancel: Cancelling a turn ends open tool calls and abandons pending permission requests.

Models, thinking level, and modes
Section titled “Models, thinking level, and modes”

The server exposes three session options that clients show as pickers:

Option	ID	Values
Model	model	The models available to your account
Thinking level	thought_level	None, Low, Medium, High, Extra, Max (shown when the active model offers effort variants)
Mode	mode	Default, Accept edits, Auto, Plan

Every ACP client receives the models available to your account. The Mode option is also exposed through session/set_mode:

Default (default): Ask before edits and commands, per your permission settings.
Accept edits (accept-edits): Approve file edits in the workspace without asking.
Auto (auto): Approve edits and safe commands, and ask before irreversible actions. Offered when Auto mode and the OS terminal sandbox are available for your environment and account.
Plan (plan): Plan carefully before executing a task.
Permissions
Section titled “Permissions”

When the agent wants to run a command or change a file, the client shows a permission request with Allow and Deny options. Your CLI permission rules from settings.json (allow, deny, and ask) still apply: actions that your rules already allow or deny don’t prompt.

To skip prompts entirely in a custom local configuration, add --dangerously-skip-permissions to the agent’s args. Only do this in a sandboxed or disposable environment.

Sessions
Section titled “Sessions”

The server supports loading, resuming, listing, forking, and closing sessions. Clients that support these ACP features can reopen a previous Antigravity conversation instead of starting a new one. Resuming a session reopens the conversation without replaying its history, and reopening a session in a different directory runs subsequent shell commands from that directory. Editors with multi-root workspaces, such as Zed, can also send extra workspace folders.

Forking a session (session/fork) starts a new session from a copy of an existing conversation so you can explore a different direction without changing the original. The new session is ready for prompts immediately and doesn’t replay copied history. Clients that support fork points (such as JetBrains IDEs) can also fork from a specific agent message.

The session list shows conversations saved by Antigravity CLI, along with unimported conversations from earlier ACP extension releases, which are imported automatically under the same session ID when you load, resume, or fork them. Conversations saved by other Antigravity surfaces, such as the Antigravity App or Antigravity IDE, aren’t listed, and loading, resuming, or forking one fails with error code -32002. Calling session/load, session/fork, session/prompt, session/set_model, session/set_mode, or session/set_config_option with a session ID that doesn’t exist also returns -32002 with Session not found: <id>.

Hooks
Section titled “Hooks”

agy acp runs Antigravity CLI hooks from .agents/hooks.json in your workspace and ~/.gemini/config/hooks.json globally. If you are migrating hooks from an earlier ACP extension release, note the following differences:

Shell execution: Command hooks run through a shell (sh -c on macOS and Linux, cmd on Windows) rather than direct argument splitting, so standard shell quoting, pipes, and expansions apply.
Working directory: Each hook command starts in the directory containing its hooks.json file (for example, .agents/ or ~/.gemini/config/). The workspace directory is passed in the cwd field of the JSON payload on stdin.
Stop hooks: Stop hooks run at the end of every turn when the execution loop terminates.
Strict config validation: Malformed hooks.json files are rejected instead of partially loaded.
MCP servers
Section titled “MCP servers”

In addition to servers configured in mcp_config.json and installed plugins, agy acp accepts editor-configured stdio and Streamable HTTP MCP servers in both default single-process mode and --process-per-session mode:

Lazy tool loading: Editor-configured MCP servers load tools on demand by default (matching mcp_config.json), so large tool catalogs don’t exhaust your prompt context.
Session isolation: Editor-configured servers stay scoped to the active session, don’t modify mcp_config.json or affect other sessions, keep explicit Authorization headers separate from your shared OAuth token store, and aren’t saved into conversation history or forks.
Authentication
Section titled “Authentication”

When your editor starts an ACP session without cached credentials (including after upgrading from an earlier ACP extension release), requests return Authentication required (code -32000) and the client prompts you to sign in directly in the editor using one of these methods. If you already signed in locally with an interactive agy session, agy acp reuses those cached credentials automatically.

Note

Upgrading from an earlier ACP extension release? Previously stored credentials don’t carry over to agy acp. Sign in once when prompted; afterward, agy acp and Antigravity CLI share the same cached credentials. Existing conversations are imported automatically when you reopen them.

Method	ID	Notes
Continue with Google	oauth-personal	Opens the unified browser sign-in flow for both personal Google Accounts and Gemini Enterprise (including Google Cloud SSO, BYOID / WIF, and license selection)
Gemini API key	gemini-api-key	Reads GEMINI_API_KEY from the agent’s environment, or uses an API key passed by the client in _meta
Gemini Enterprise Agent Platform	agent-platform	Formerly Vertex AI. Uses Application Default Credentials with GOOGLE_CLOUD_PROJECT and GOOGLE_CLOUD_LOCATION, or gcp.project and gcp.location in settings.json
Log in from the terminal	terminal-login	Signs in with a personal Google Account by pasting a code in a terminal. Works over SSH. Only offered to clients that support ACP terminal authentication

To pass an API key through the editor, set it in the agent’s environment. For example, in Zed:

{
  "agent_servers": {
    "Antigravity": {
      "type": "custom",
      "command": "agy",
      "args": ["acp"],
      "env": { "GEMINI_API_KEY": "<your-api-key>" }
    }
  }
}

Caution

Editor settings files are stored in plain text and are often synced or shared. Don’t commit a settings file that contains an API key. Where possible, sign in through the editor or with agy instead, or export GEMINI_API_KEY in the environment that launches your editor.

Flags
Section titled “Flags”

These flags apply to custom agent configurations using a local agy install. ACP Registry installs run agy acp --process-per-session automatically. Add flags after acp in the client’s args list, for example ["acp", "--sandbox"].

Flag	Default	Description
--add-dir	—	Add a directory to the workspace. Repeat for more directories.
--agent	—	Agent to use for ACP sessions (refer to agy agents)
--sandbox	false	Run with terminal sandbox restrictions enabled
--dangerously-skip-permissions	false	Auto-approve all tool permission requests
--process-per-session	false	Serve each session from an isolated worker process (used by default for ACP Registry installs)
--ide-mcp-port	—	Port of the editor’s MCP server to expose its tools to the agent. Requires nc on PATH.
--login	false	Sign in with a personal Google Account interactively in the terminal by pasting a code, then exit. Works over SSH.
--log-file	—	Write the ACP server log to this path
--disable-telemetry	false	Disable telemetry for this server
Troubleshooting
Section titled “Troubleshooting”

The agent doesn’t start. For ACP Registry installs, update or reinstall Antigravity in your editor’s ACP Registry or agent settings and check ~/.gemini/antigravity-cli/log/acp-*.log for startup errors. For custom local CLI configs, run agy acp --help in a terminal to confirm that your installed version includes ACP; if it works in the terminal but not in the editor, replace agy with the absolute path from which agy.

Requests fail with Authentication required. Start a new session or re-trigger sign-in in your editor’s ACP panel to open the authentication prompt. For local CLI configs, you can also run agy interactively once to sign in, or pass credentials through the agent’s environment as shown in Authentication.

Sign-in fails over SSH or without a browser. Choose terminal-login (Log in from the terminal) in your editor’s sign-in prompt if your client supports ACP terminal authentication. For local CLI configs, you can also run agy acp --login in a terminal on that machine and retry, or use a Gemini API key.

You need more detail. The server writes logs to ~/.gemini/antigravity-cli/log/acp-*.log. For custom local configs, pass --log-file to choose a different path.

Next steps
Section titled “Next steps”
Permissions: Configure which actions the agent can take without asking.
Hooks: Run custom scripts before or after tool calls, model invocations, and turns.
MCP: Connect MCP servers to give the agent more tools.
Headless mode: Run the agent non-interactively in scripts and CI.
Reference: Full command and flag reference.
Previous
Xcode
Next
Setup and quick tips
About Google
Google products
Privacy
Terms