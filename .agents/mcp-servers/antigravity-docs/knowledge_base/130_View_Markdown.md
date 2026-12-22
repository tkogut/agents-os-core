# View Markdown
Source URL: https://antigravity.google/docs/getting-started.md

# Get started

Welcome to Google Antigravity! Follow the instructions in this guide to get started on your preferred surface.

## Choose your surface

## Download and install

### Antigravity App

1.  Download the Google Antigravity installer for your operating system (or view all builds at [antigravity.google/download](/download)):
    
    macOSmacOS 13 (Ventura) or later (Apple Silicon or 64-bit Intel)
    
    [Download for Apple Silicon](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/darwin-arm/Antigravity.dmg)[Download for Intel](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/darwin-x64/Antigravity.dmg)
    
    Open the downloaded `Antigravity.dmg` disk image and drag **Antigravity** into your **Applications** folder. If you are upgrading an existing installation, select **Replace** when prompted instead of **Keep Both**.
    
    WindowsWindows 10 (64-bit) or Windows 11
    
    [Download for x64](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/windows-x64/Antigravity-x64.exe)[Download for ARM64](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/windows-arm/Antigravity-arm64.exe)
    
    Run the downloaded `.exe` installer and follow the guided setup wizard.
    
    Linuxglibc >= 2.28, glibcxx >= 3.4.25 (Ubuntu 20+, Debian 10+, Fedora 36+, RHEL 8+)
    
    [Download for x64](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/linux-x64/Antigravity.tar.gz)[Download for ARM64](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.37.0-6712985268387840/linux-arm/Antigravity.tar.gz)
    
    Extract the archive with `tar -xzf Antigravity.tar.gz` and launch `./Antigravity`.
    
    GooglebookGooglebook OS (pre-installed on Googlebooks; update or reinstall via Google Play)
    
    [Get it on Google Play](https://play.google.com/store/apps/details?id=com.google.android.apps.antigravity)
    
    Google Antigravity comes pre-installed on Googlebooks. Open Google Play to install updates or reinstall the application.
    
2.  Launch Google Antigravity from your applications launcher or menu.
    
3.  Sign in and choose how you want to set up your workspace:
    
    *   **Personal Google Accounts** (`v2.30.0+`): After signing in through your browser, Antigravity asks what best describes your work—**Software Engineering**, **Knowledge Work**, **Data & Analytics**, **Science**, **Design**, or **Other** (click **Skip** to start with the default **Software Engineering** setup):
        
        ![First-launch role selection screen in Antigravity App asking What best describes your work? with Knowledge Work selected and a Continue button](/assets/image/docs/onboarding-role-selection.png)
        
        Your selection sets the initial [interface layout](/docs/settings#interface-layout) (**Knowledge Work** for _Knowledge Work_, _Science_, _Design_, and _Other_; **Software Engineering** for _Software Engineering_ and _Data & Analytics_) and surfaces up to three dismissible starter prompts above the Home message box after you confirm the **Terms & Data Use** notice:
        
        ![Home message box in Antigravity App with three starter prompts for Google Calendar, Google Drive, and Google Slides](/assets/image/docs/onboarding-starter-suggestions.png)
        
        No plugins are installed when you pick a role—clicking a starter prompt installs its paired [Marketplace](/docs/marketplace) plugin in the background if needed, prefills `@<Plugin>` and the prompt without sending it, and selects the first `<...>` placeholder so you can edit it first (connected services such as Google Calendar, Drive, Slides, or Figma prompt you to sign in when you run the prompt). Selecting **Software Engineering** also includes **Bring over my setup from other Agentic Developer Tools** to import MCP servers, skills, rules, and instructions from [Claude Code](/docs/migration/claude-code), [Codex](/docs/migration/codex), [Cursor](/docs/migration/cursor), and [Gemini CLI](/docs/cli/gcli-migration). You can dismiss any suggestion or switch layouts anytime in **Settings** > **General** > **[Interface Layout](/docs/settings#interface-layout)**.
        
    *   **Gemini Enterprise & Google Cloud accounts**: Choose **Use Business Account** during [sign-in](/docs/install) and select your assigned license and Google Cloud project, or pay as you go with your own project. Using a Google Workspace account? Refer to [Google Workspace accounts](/docs/workspace).

### Antigravity CLI

1.  Install the Antigravity CLI (`agy`) binary using the automated installer for your operating system:
    
    **macOS / Linux / Googlebook:**
    
    ```bash
    curl -fsSL https://antigravity.google/cli/install.sh | bash
    ```
    
    Default binary location: `~/.local/bin/agy`
    
    **Windows (PowerShell):**
    
    ```powershell
    irm https://antigravity.google/cli/install.ps1 | iex
    ```
    
    Default binary location: `C:\Users\<username>\AppData\Local\agy\bin`
    
    **Windows (CMD):**
    
    ```cmd
    curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd && del install.cmd
    ```
    
    Default binary location: `C:\Users\<username>\AppData\Local\agy\bin`
    
2.  Open a terminal window and verify the installation:
    
    ```bash
    agy --version
    ```
    
3.  Complete the interactive terminal configuration on initial launch:
    
    *   **Color scheme**: Select your visual preference (Dark, Solarized Dark, Solarized Light, or terminal default).
    *   **Rendering mode**: Choose **Alt-Screen** mode (full-screen buffer) or **Inline** mode (sequential output in terminal history).
    *   **Workspace trust**: Confirm that you trust the repository directory before the agent begins file indexing.

Note

For authentication options or enterprise configurations, consult the **[Authenticate guide](/docs/install?tab=cli)** and **[Enterprise guide](/docs/enterprise)**.

### For IDEs

1.  Install the official Google Antigravity extension for your preferred editor, or download the standalone **Antigravity IDE**:
    
    **VS Code:**
    
    [Install from VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=Google.google-antigravity)
    
    **Requirements:** Visual Studio Code 1.90 or later on macOS, Linux, or Windows.
    
    Open the Extensions sidebar (Cmd + Shift + X on macOS or Ctrl + Shift + X on Windows/Linux), search for **Google Antigravity**, and click **Install**. See the [VS Code extension guide](/docs/ide/extensions/vscode).
    
    **JetBrains:**
    
    **Requirements:** Any IntelliJ-based IDE (IntelliJ IDEA, PyCharm, WebStorm, GoLand, CLion, Rider) version 2026.2.1 or later.
    
    Open **JetBrains AI** > **Settings** > **Agents**, search for **Antigravity**, and click **Install**. See the [IntelliJ-based IDEs guide](/docs/ide/extensions/jetbrains).
    
    **Android Studio:**
    
    **Requirements:** An Android Studio release with [Bring Your Own Agent](https://developer.android.com/studio/releases#bring-your-own-agent) (ACP) support.
    
    Open the **Agent** tool window, click the agent picker at the top of the panel, and choose **Google Antigravity** (or install it from **Settings** > **Tools** > **AI** > **Agents** on the **Marketplace** tab). See the [Android Studio guide](/docs/ide/extensions/android-studio).
    
    **Visual Studio:**
    
    [Download from Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=Google.GoogleAntigravity)
    
    **Requirements:** Visual Studio 2026 (version 17.8 or higher) on Windows 10/11.
    
    Navigate to **Extensions** > **Manage Extensions**, search for **Google Antigravity**, click **Download**, and restart Visual Studio to complete the VSIX installation. See the [Visual Studio guide](/docs/ide/extensions/visual-studio).
    
    **Zed:**
    
    **Requirements:** Zed version 0.140.0 or later on macOS or Linux.
    
    Open the Command Palette (Cmd + Shift + P / Ctrl + Shift + P), run `agent: open settings`, and navigate to **External Agents** > **Add** > **Install from Registry** to install **Antigravity**. See the [Zed guide](/docs/ide/extensions/zed).
    
    **Xcode:**
    
    **Requirements:** Xcode 27 beta 6 or later on macOS.
    
    Open **Xcode** > **Settings** (Cmd + ,), select the **Intelligence** panel, and click **Get** next to **Antigravity**. See the [Xcode guide](/docs/ide/extensions/xcode).
    
    **Eclipse:**
    
    [Install from Eclipse Marketplace](https://marketplace.eclipse.org/content/google-antigravity)
    
    **Requirements:** Eclipse 2026-06 or later on macOS, Linux, or Windows.
    
    Select **Help** > **Eclipse Marketplace…**, search for **Google Antigravity**, click **Install**, and restart Eclipse when prompted. Check out the [Eclipse guide](/docs/ide/extensions/eclipse).
    
    **Antigravity IDE:**
    
    [Download Antigravity IDE](/download#antigravity-ide)
    
    **Requirements:** macOS 12 (Monterey)+, Windows 10 (64-bit)+, or Linux / Googlebook (glibc >= 2.28, glibcxx >= 3.4.25).
    
    Download the standalone **Antigravity IDE** installer for your platform from [antigravity.google/download](/download). When a new version is available on macOS or Windows, Antigravity IDE downloads it in the background and prompts you to click **Restart to Update** (a system-wide Windows installation shows **Install Update** instead). On Linux, an **Update Available** button appears in the title bar and a badge appears on your account icon. Click **Update Available** for instructions: if you installed Antigravity IDE with a package manager such as apt, update it through your system’s update process; if you installed it from the tarball, download the new tarball yourself:
    
    ![The Antigravity IDE title bar on Linux, with a 1 badge on the account icon and an Update Available button next to it](/assets/image/docs/ide-update-badge-linux.png)
    
    **Basic navigation (Editor & Agent panel):** The agent runs in the **Agent** side panel on the right side of the editor. Press Cmd + L (Ctrl + L on Windows/Linux) to move to the panel. From the editor, this also adds the selected lines (or the current line) to your prompt as context. Press Cmd + Shift + L (Ctrl + Shift + L) to start a new conversation. To show or hide the panel, click **Toggle Agent** in the title bar:
    
    ![The Antigravity IDE editor with the Agent side panel open on the right, showing a new conversation with Gemini 4 Argon Medium selected in the model picker](/assets/image/docs/editor-open-agent-manager.png)
    
2.  Sign in with your personal Google Account or **Gemini Enterprise** credentials (Enterprise support is available in IDE extensions—GA in VS Code, Visual Studio, JetBrains, Zed, Xcode, and Eclipse, and in **Preview** for Android Studio) when prompted in the Antigravity panel or settings.

### Antigravity SDK

1.  Install the official Antigravity Python package inside a Python 3.10+ virtual environment:
    
    ```bash
    pip install google-antigravity
    ```
    
    If you use Poetry or uv for package management:
    
    ```bash
    # Poetry
    poetry add google-antigravity
    
    # uv
    uv add google-antigravity
    ```
    
2.  Authenticate and configure your environment:
    
    Configure your API credentials in your environment before initializing the agent harness:
    
    ```bash
    export GEMINI_API_KEY="your_api_key_here"
    ```
    
    Note
    
    **Enterprise & Google Cloud**: To authenticate using Gemini Enterprise or Vertex AI, set your project configuration:
    
    ```bash
    export GOOGLE_GENAI_USE_VERTEXAI=True
    export GOOGLE_CLOUD_PROJECT="your-gcp-project"
    export GOOGLE_CLOUD_LOCATION="us-central1"
    gcloud auth application-default login
    ```

## Start a project

### Antigravity App

Agents operate within **Projects**, which define the repository boundaries, file scopes, and security permissions for your workspaces.

1.  Click the **New Project** icon (folder with a plus sign) in the left sidebar.
    
2.  Click **Add Folder** to select one or more local Git repositories or working directories.
    
3.  Click **Create**.
    
4.  Type your instruction in the prompt input (for example: `Add unit tests for the authentication handlers`) and press Enter.
    
5.  Choose a **Mode** in the setup modal to boot up your agent (in the **Software Engineering** [interface layout](/docs/settings#interface-layout)):
    
    *   **Local mode**: The agent operates directly in your active folders.
    *   **New worktree mode**: The agent operates in an isolated Git worktree.
    
    In the **Knowledge Work** [interface layout](/docs/settings#interface-layout), conversations run directly in your project’s folders without prompting for a Git worktree—or you can start chatting directly from **Home** without creating a project first.

### Antigravity CLI

Navigate to any codebase directory in your terminal and start a session:

1.  Create or navigate to a project directory and launch the TUI:
    
    ```bash
    mkdir agy-demo && cd agy-demo
    agy
    ```
    
2.  Enter your first task prompt and press Enter:
    
    ```prompt
    Write a simple python script to fetch web page text
    ```
    
    The agent indexes the workspace and creates `main.py` in your workspace. Press Y when prompted to approve the file creation (in `auto` mode, workspace edits and sandboxed commands run automatically).
    
3.  Inspect diffs or review artifacts at any time:
    
    *   Run `/diff` to open the interactive diff viewer and inspect the changes made in each turn, or press Ctrl + R when notified to review generated artifacts such as implementation plans (press Esc to return to the prompt).
    *   Press Shift + Tab inside the prompt box if you want to switch between `auto`, `plan`, `default`, and `accept-edits` [execution modes](/docs/cli/modes).
4.  Execute a test command with the agent to verify the output:
    
    ```text
    Run the python script and show me the output
    ```
    
    Press Y to confirm and run `python3 main.py` (in `auto` mode, the agent runs it inside the terminal sandbox automatically). Once finished, press Ctrl + D (or type `/exit`) to close the TUI session.

### For IDEs

1.  Open your workspace folder, repository, or solution in your preferred editor.
2.  Open the Antigravity panel or agent view in your IDE (for example, click the Antigravity icon in the VS Code Activity Bar, press Ctrl + \\, Ctrl + Alt + L in Visual Studio, select **Antigravity** > **Toggle Chat** in Eclipse, or select Antigravity in JetBrains AI, Zed External Agents, or Xcode Intelligence).
3.  Enter a task prompt in the conversation panel to start an agent session that shares context and [customizations](/docs/skills) with the rest of the Antigravity ecosystem.
4.  Inspect interactive implementation plans, review granular inline diffs, and execute multi-step engineering tasks directly inside your editor.

### Antigravity SDK

1.  Create a file named `hello_agent.py` to instantiate and run an autonomous agent:
    
    ```python
    import asyncio
    from google.antigravity import Agent, LocalAgentConfig
    
    async def main():
        # Initialize the local agent harness
        config = LocalAgentConfig()
        async with Agent(config) as agent:
            response = await agent.chat("What files are in the current directory and what is their purpose?")
            print(await response.text())
    
    if __name__ == "__main__":
        asyncio.run(main())
    ```
    
2.  Execute the agent script in your terminal:
    
    ```bash
    python hello_agent.py
    ```
    
3.  Configure declarative tool policies:
    
    Use `LocalAgentConfig` and `google.antigravity.hooks.policy` to define explicit tool execution rules:
    
    ```python
    from google.antigravity import LocalAgentConfig
    from google.antigravity.hooks.policy import allow, deny
    
    config = LocalAgentConfig(
        policies=[
            deny("*"),
            allow("view_file"),
        ]
    )
    ```

## Shortcuts and commands

### Antigravity App

#### Navigation shortcuts

| Action | macOS | Windows / Linux | Description |
| --- | --- | --- | --- |
| **Conversation picker** | Cmd + K | Ctrl + K | Search past conversations by title or full text and switch to one |
| **File search** | Cmd + P | Ctrl + P | Search files in the current project by name and open one |
| **Commands** | Cmd + Shift + P | Ctrl + Shift + P | Search and run app commands |
| **Find** | Cmd + F | Ctrl + F | Find text in the current conversation or open file |
| **Focus input** | Cmd + L | Ctrl + L | Jump cursor focus directly into the message box |
| **New conversation** | Cmd + N | Ctrl + N | Start a fresh autonomous agent session |
| **Previous or next conversation** | Option + ↑ / ↓ | Alt + ↑ / ↓ | Move to the previous or next conversation in the sidebar |

For more about searching conversations, files, and commands, see [Search and command palette](/docs/search).

#### Core slash commands

| Command | Description |
| --- | --- |
| [`/goal`](/docs/commands/goal) | Runs the task autonomously until completion without pausing for intermediate input. |
| [`/grill-me`](/docs/commands/grill-me) | Prompts the agent to interview you about requirements before beginning implementation. |
| [`/schedule`](/docs/commands/schedule) | Runs an instruction as a one-time delayed task or recurring cron schedule. |
| [`/browser`](/docs/commands/browser) | Delegates live UI testing, screenshots, and web inspection to the [browser subagent](/docs/browser) (built-in browser on personal accounts `v2.30.0+`, or Google Chrome). |
| [`/plugin`](/docs/plugins) | Manages installed [Marketplace](/docs/marketplace) plugins or creates and configures custom plugin bundles. |

### Antigravity CLI

#### Common CLI commands

| Command | Description |
| --- | --- |
| `agy` | Launches the interactive TUI in the current directory. |
| `agy -i "prompt"` | Launches an interactive session with an initial prompt. |
| `agy -p "prompt"` | Runs a single prompt non-interactively and prints the response. |
| `/agents` | Switches between active background subagents. |
| `/statusline` | Toggles or configures the terminal status line display. |
| `/usage` | Displays current model credit consumption and quota limits. |
| `/exit` | Closes the TUI and restores your original shell session. |

#### Keyboard shortcuts

| Shortcut | Action |
| --- | --- |
| Ctrl + R | Open the **Artifact Review** screen to inspect plans and diffs |
| Tab | Inspect file diffs and tool execution details |
| Ctrl + C | Interrupt current agent generation |
| Ctrl + O | Expand or collapse active tool execution pill |
| Ctrl + D | Exit the active Antigravity CLI session |
| Esc | Exit diff inspector or close active overlay |

### For IDEs

#### Editor commands and shortcuts

| IDE | Shortcut / Command | Action |
| --- | --- | --- |
| **VS Code** | Cmd + Shift + X / Ctrl + Shift + X | Open Extensions sidebar to install or manage **Google Antigravity** |
| **Visual Studio** | Ctrl + \\, Ctrl + Alt + L | Open the Antigravity tool window |
| **Zed** | Cmd + Shift + P / Ctrl + Shift + P → `agent: open settings` | Open Agent settings to configure **External Agents** |
| **JetBrains** | **JetBrains AI** > **Settings** > **Agents** | Install or configure the **Antigravity** agent |
| **Xcode** | Cmd + , → **Intelligence** | Manage and authenticate **Antigravity** in Xcode Settings |
| **Eclipse** | Cmd + Option + E / Ctrl + Alt + K | Toggle the **Antigravity** chat view |

#### Authentication configuration

| Auth type (`auth.type`) | Account tier | Description |
| --- | --- | --- |
| `"oauth-personal"` | Individual Google Accounts | Authenticates personal Free, Pro, and Ultra plans. |
| `"oauth-business"` | Gemini Enterprise (Preview) | Authenticates corporate identity with `gcp.project` and `gcp.location`. |
| `"gemini-api-key"` | Gemini API | Authenticates using a Gemini API key. |
| `"agent-platform"` | Agent Platform (Preview) | Authenticates with Gemini Enterprise Agent Platform via API key or ADC. |

### Antigravity SDK

#### Common SDK methods and configuration

| Method / Command | Description |
| --- | --- |
| `await agent.chat(prompt)` | Sends a user prompt to the agent and returns the turn response. |
| `LocalAgentConfig(policies=...)` | Configures declarative tool execution policies (`allow`, `deny`, `ask_user`). |
| `LocalAgentConfig(system_instructions=...)` | Customizes the agent persona and system instructions. |
| `export GEMINI_API_KEY="..."` | Sets Gemini API credentials in the environment. |

## Additional resources

### Antigravity App

[

Learn

Learn with Antigravity

AI engineering fundamentals and hands-on build guides with runnable prompts.

](/docs/learn/)[

Core

Features guide

Autonomous subagents, visual artifacts, and tool integrations.

](/docs/features/)[

Security

Permissions

Local security boundaries, sandboxing, and execution gates.

](/docs/permissions/)[

Models

Choose a model

Reasoning effort levels, thinking budgets, and supported frontier models.

](/docs/models/)

### Antigravity CLI

[

Learn

Learn with Antigravity

Prompting, context hygiene, and hands-on build guides you can run in the CLI.

](/docs/learn/)[

Workflow

Best practices

Verification loops, rule files, and session checkpoints.

](/docs/cli/best-practices/)[

Debug

CLI troubleshooting

Path resolution, keyring authentication, and SSH forwarding.

](/docs/cli/troubleshooting/)[

Reference

CLI reference

Catalog of commands, keybindings, and JSON schemas.

](/docs/cli/reference/)

### For IDEs

[

Extensions

IDE extensions overview

Supported editors, unified authentication, and enterprise licensing across IDEs.

](/docs/ide/extensions/)[

VS Code

Visual Studio Code

Install from the VS Code Marketplace and configure your local workspace.

](/docs/ide/extensions/vscode/)[

JetBrains

IntelliJ-based IDEs

Set up the Antigravity agent in IntelliJ IDEA, PyCharm, WebStorm, GoLand, and Rider.

](/docs/ide/extensions/jetbrains/)[

Enterprise

Enterprise governance

Configure Gemini Enterprise sign-in, IAM policies, and VPC Service Controls.

](/docs/enterprise/)

### Antigravity SDK

[

Architecture

SDK overview

Architectural overview of the Python runtime harness and async session manager.

](/docs/sdk/overview/)[

Agent API

Personas and directives

System prompt configuration and specialized agent personas.

](/docs/sdk/personas/)[

Extensibility

Tools and skills API

Register custom Python tools, shell executors, and skills.

](/docs/sdk/tools/)[

MCP

Model Context Protocol

Integrate external MCP servers and resources into SDK pipelines.

](/docs/sdk/mcp/)