# Choose a surface
Source URL: https://antigravity.google/docs/learn/choosing-a-surface

Choosing a surfaceallAllLearnChoosing a surface LearnAllAntigravity AppAntigravity MobileAntigravity CLIAntigravity IDEIDE extensionsAntigravity SDK
Learn
Decision guides
Choose a surface
Copy Markdown
Choosing a surface
Section titled “Choosing a surface”

Antigravity meets you where you already work: a desktop app, native mobile apps, a browser, a terminal, your code editor, or Python code. You don’t have to pick just one forever, since the Antigravity App, Antigravity Mobile, Antigravity Web, Antigravity CLI (command-line interface in your terminal), and IDE extensions (for code editors like VS Code) share the same assistant and sign-in.

For a filterable feature matrix, see Choose your Antigravity.

Start here: which one should you pick?
Section titled “Start here: which one should you pick?”
If you want to…	Start with	Why it fits
Build code, review drafts, PDFs, or web pages visually, multitask, or schedule jobs	Antigravity App	Desktop workspace, no command line needed, plus a Knowledge Work layout on personal Google Accounts.
Start, monitor, review, and approve runs away from your desk	Antigravity Mobile (or Antigravity Web)	Native Android, iOS, and iPadOS apps (plus browser access) for cloud agents and paired computers.
Work in a terminal, use remote servers, or automate steps in scripts	Antigravity CLI (agy)	Keyboard-friendly and easy to run as a single command.
Stay inside your current code editor while editing and debugging	IDE extensions	Adds a chat panel and inline edit previews beside your files.
Let your software call Antigravity, or run offline on local models	Python SDK (developer library, google-antigravity)	Runs the assistant from code with custom functions or offline models.
How the surfaces fit together
Section titled “How the surfaces fit together”

The Antigravity App, Antigravity CLI, and IDE extensions are three front doors to the same assistant on your computer. For coding, use the App when you want to delegate multi-file builds and review plans or change previews visually across parallel chats; use an IDE extension when you’re editing and debugging hands-on right beside your cursor. You can mix them on the same project too: kick off a draft in the App, tweak a detail in your editor, and run a repeatable check from the terminal.

The Python SDK flips that around: your own program calls the assistant behind the scenes instead of you chatting directly.

Antigravity App
Section titled “Antigravity App”

The standalone desktop window gives you space to guide tasks visually and run several chats at once, with files, web pages, PDFs, notebooks, and change previews in a side panel. App-only extras include scheduled Automations, MCP Apps (interactive panels linked to outside apps), and remote Linux folders over SSH (a secure remote connection).

Best when: You want a visual workspace for writing, research, coding, or running parallel tasks. Go deeper in Feature overview.

Interface layouts
Section titled “Interface layouts”

On personal Google Accounts, you can switch layouts during setup or in Settings > General > Interface Layout:

Software Engineering: Shows code previews, terminals, and developer tools.
Knowledge Work: Hides coding controls to focus on chats, documents, and folders.

Both use the same assistant, models, skills, and permissions. Business and Gemini Enterprise accounts always use Software Engineering. For a guided Day-1 ramp in the Knowledge Work workspace, see Getting started with Knowledge Work, or check Interface layout settings for the full panel breakdown.

Antigravity CLI
Section titled “Antigravity CLI”

The CLI (agy) runs the same assistant inside your terminal. Besides back-and-forth chat, its headless mode (agy -p) answers one prompt without opening a chat window, making it easy to drop into scripts (Permissions and unattended runs).

Best when: You live in the terminal, work over SSH, or want single-command runs in scripts. Go deeper in CLI settings and tips and CLI commands.

IDE extensions (and other editors)
Section titled “IDE extensions (and other editors)”

IDE extensions add chat and inline edit previews to Visual Studio Code, Visual Studio, JetBrains IDEs, Zed, Xcode, Eclipse, and Android Studio. Other code editors can also connect through the open Agent Client Protocol (ACP), a standard bridge between editors and AI assistants; see Other editors for setup.

Best when: You’re actively editing or debugging and want help right beside your code. Go deeper in IDE extensions.

Python SDK
Section titled “Python SDK”

The Google Antigravity SDK (google-antigravity) embeds the assistant inside your own Python apps. Wire in custom functions, code-based approval rules, external tools, or offline local models like LiteRT and Ollama with no API key (a developer access key). For a managed cloud API instead, see the Gemini API Antigravity Agent docs.

import asyncio
from google.antigravity import Agent, LocalAgentConfig

async def main() -> None:
    # Uses your GEMINI_API_KEY by default; see Local models for offline use
    async with Agent(LocalAgentConfig()) as agent:
        response = await agent.chat("Summarize README.md in three bullets.")
        print(await response.text())

asyncio.run(main())

Best when: Your own software calls the assistant, enforces approval rules in code, or runs offline. Go deeper in Antigravity SDK overview.

What carries over when you switch
Section titled “What carries over when you switch”

What’s shared: Your sign-in carries across the App, CLI, and IDE extensions. All three also read the same project instructions and customization folders (.agents/ and ~/.gemini/config/), including skills and App-installed plugins.
What stays CLI-only: Terminal preferences, keyboard shortcuts, and extra CLI skill folders stay in the CLI.
How the Python SDK is different: Your code sets its own instructions, tools, permissions, and API key (or local model), with optional reuse of shared skills.

See Customization discovery for folder paths and Permissions and unattended runs for how permissions work across surfaces.

Where you type vs. where the work runs

Surfaces only set where you type and view work. See Working remotely to run on another machine or in the cloud, and Choosing an agent pattern for multi-agent work.

Fastest way to try one
Section titled “Fastest way to try one”
Antigravity App: Install from Quickstart and sign in. Personal accounts can switch layouts in Settings > General > Interface Layout.
Antigravity CLI: Follow CLI Quickstart, run agy, or try agy -p "Summarize this project".
IDE extensions and other editors: Pick your editor in IDE extensions, or follow Other editors.
Python SDK: Run pip install google-antigravity, set GEMINI_API_KEY, and open Antigravity SDK overview, or see Local models to run offline.

For enterprise SSO (single sign-on) or API key setup, see Authenticate.

Next steps
Section titled “Next steps”
NEXT IN LEARN
Extending Antigravity

Choose between skills, external connections (MCP), interactive panels, background helpers, and plugins.

ANTIGRAVITY
Feature overview

Compare shared App and CLI features alongside surface-specific extras.

SDK
Antigravity SDK overview

Install the Python library and run your first agent in code.

BUILD GUIDE
Build a playable 3D browser world

Try these workflows end to end in the Antigravity App or CLI.

Previous
Verification and guardrails
Next
Choose how to extend
About Google
Google products
Privacy
Terms