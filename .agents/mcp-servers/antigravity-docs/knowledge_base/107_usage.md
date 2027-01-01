# /usage
Source URL: https://antigravity.google/docs/cli/commands/usage

Model quotas (/usage) - Antigravity CLIcliAntigravity CLICommandsModel quotas (/usage) - Antigravity CLI Antigravity CLI CommandsAntigravity CLI
Commands
CLI only
/usage
Copy Markdown
AVAILABLE ON:
Antigravity CLI
Model quotas (/usage)
Section titled “Model quotas (/usage)”

View your active model quota usage and refresh your configuration.

Overview
Section titled “Overview”

Antigravity CLI provides the /usage command (alias /quota) to help you monitor your resource consumption. When run, the command refreshes your model configuration and quota status from the backend and opens an interactive TUI panel.

Viewing your usage
Section titled “Viewing your usage”

To open the Models & Quota panel, follow these steps:

Type /usage (or /quota) in the prompt box.
Press ENTER.
/usage

Interactive panel features
Section titled “Interactive panel features”

The panel displays the following details:

Model quotas: Your remaining quota for each model group, such as Gemini models (Gemini Flash and Gemini Pro) and Claude and GPT models. The models in a group share a weekly limit and a five-hour limit. On Gemini Team plans, the panel displays your per-user 5-hour and weekly Gemini quota alongside a pay-as-you-go card for third-party models. For Google Cloud and Gemini Enterprise accounts without per-model quota bars, the panel links to enterprise documentation instead.
Plan and AI credits: For eligible personal Google Accounts, the panel also summarizes your active plan and (when you have available credits) your Model Credits balance and overage status (use /credits to check zero balances or purchase credits).
Active refresh: The CLI automatically triggers a fresh check of your quotas on disk and from the backend service when you open this panel.
Navigation controls
Section titled “Navigation controls”

Use the following keyboard shortcuts to navigate the panel:

Key	Action
↑ / ↓ (or J / K)	Scroll up or down by one line.
PGUP / PGDN	Scroll up or down by one page.
G / SHIFT + G	Jump to the top or bottom of the list.
ESC (or Q)	Close the panel and return to the prompt.
Checking usage from your shell
Section titled “Checking usage from your shell”

Run agy usage to check your quota without starting an interactive session. It prints one row per quota limit, showing the model group, the limit, how much is left (a percentage or a count), and when it resets:

agy usage

For scripts, add --json or --output-format (text, json, or stream-json):

agy usage --json

This produces the same output as agy -p "/usage". The agy usage command isn’t available when you sign in with a Gemini API key. Check your key’s usage in Google AI Studio instead.

Tip

To keep your active model’s remaining quota and reset countdown visible in the built-in status line while you work, turn on Model quota and Quota reset time under Usage Indicators in /config. Refer to Built-in usage indicators.

Using /usage in ACP editors
Section titled “Using /usage in ACP editors”

In editors connected via the Agent Client Protocol (ACP) (JetBrains IDEs, Android Studio, Zed, and Xcode), type bare /usage in the chat panel to inspect session token usage and remaining account quota without running a model turn. Note that /quota and /credits aren’t supported in ACP editors.

For Google Cloud and Gemini Enterprise accounts without per-model quota visibility, ACP /usage still reports session context and token usage and notes that no account quota summary is available. Account quota isn’t available when signing in with a Gemini API key (check Google AI Studio) or Agent Platform authentication.

Looking for how to check quota in the Antigravity App, VS Code, Visual Studio, Eclipse, or Antigravity Mobile? Refer to Check your usage and quota.

Next steps
Section titled “Next steps”

Explore the following guides to learn more about quota, commands, and settings:

Plans and quota usage across surfaces: Check remaining quota in Antigravity App, IDE extensions, Mobile, and CLI.
AI credits command (/credits): View and manage purchased AI credits in the CLI.
CLI reference: View all available slash commands and keybindings.
Settings, rendering, and keybindings: Configure your default models and credit usage preferences.
Previous
/title
Next
/voice
About Google
Google products
Privacy
Terms