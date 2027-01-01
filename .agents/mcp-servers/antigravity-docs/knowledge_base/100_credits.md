# /credits
Source URL: https://antigravity.google/docs/cli/commands/credits

AI credits command (/credits) - Antigravity CLIcliAntigravity CLICommandsAI credits command (/credits) - Antigravity CLI Antigravity CLI CommandsAntigravity CLI
Commands
CLI only
/credits
Copy Markdown
AVAILABLE ON:
Antigravity CLI
AI credits command (/credits)
Section titled “AI credits command (/credits)”

View your remaining Google One AI credits and open billing actions interactively inside Antigravity CLI (agy).

Overview
Section titled “Overview”

The /credits command opens the Model AI Credits panel in the CLI for eligible personal Paid Google AI Pro and Google AI Ultra accounts. It displays your current credit balance and provides quick links to top up credits or inspect credit activity in your browser.

For eligibility, pricing, and how AI credit overages work across Antigravity App and CLI, refer to Plans and AI credits.

Personal Google AI Pro and Ultra accounts only

Google One AI credits don’t apply to Google Workspace, Gemini Team plans, Gemini Enterprise, or Gemini API key sessions. Running /credits on an unsupported signed-in account reports AI credits aren't available for this account.; in a Gemini API key session, it reports Not available with a Gemini API key; see https://aistudio.google.com/usage for the key's usage.

Using the credits command
Section titled “Using the credits command”

To open the credits panel in an interactive CLI session:

Type /credits in the prompt box.
Press ENTER.
/credits

The Model AI Credits panel displays:

Remaining AI Credits: Your current Google One AI credits balance (or AI Credits not enabled (enable in /settings) if overages are turned off).
Get More AI Credits: Opens the AI credits purchase page (antigravity.google/g1-credits) in your browser.
See Activity: Opens your AI credits activity history (antigravity.google/g1-activity) in your browser.

Use ↑/↓ (or J/K) to select an action, press ENTER to open or expand its URL, and press ESC to return to the prompt.

Enable overages and status line tracking
Section titled “Enable overages and status line tracking”

To let Antigravity CLI draw from your AI credits after baseline model quota runs out, turn on Use AI Credits in /config (alias /settings) or set useG1Credits in ~/.gemini/antigravity-cli/settings.json:

{
  "useG1Credits": true
}

When useG1Credits is enabled and your balance is above 0, the right side of the CLI status line displays AI Credits: <N>, switching to a bold warning (AI: <N> (/credits to add more)) when your remaining balance drops below 1000.

Next steps
Section titled “Next steps”
Plans and AI credits: Learn how AI credit overages work across Antigravity App and CLI.
Model quotas command (/usage): Monitor your model quotas and Model Credits status together.
CLI reference: View all CLI slash commands, flags, and settings.json keys.
Previous
/context
Next
/diff
About Google
Google products
Privacy
Terms