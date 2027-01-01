# /title
Source URL: https://antigravity.google/docs/cli/commands/title

Window title command (/title) - Antigravity CLIcliAntigravity CLICommandsWindow title command (/title) - Antigravity CLI Antigravity CLI CommandsAntigravity CLI
Commands
CLI only
/title
Copy Markdown
AVAILABLE ON:
Antigravity CLI
Window title command (/title)
Section titled “Window title command (/title)”

Toggle dynamic terminal window titles interactively with /title, or pipe live agent state into a custom shell script to format your terminal header.

Overview
Section titled “Overview”

When you configure a title command, Antigravity CLI sets your terminal window title from the script’s output so you can track the active model, workspace, and agent state even when the terminal window is minimized or unfocused. Without a title command in settings.json, the CLI doesn’t change the window title.

Interactive toggling
Section titled “Interactive toggling”

Control terminal window title updates from the TUI with /title:

To toggle the feature on and off, run:

/title

To enable it explicitly, run:

/title on

To disable it explicitly, run:

/title off
Custom title scripting
Section titled “Custom title scripting”

For customized window title formatting, route active TUI state details into a custom shell script.

Configuration
Section titled “Configuration”

Add a title configuration block to ~/.gemini/antigravity-cli/settings.json:

{
    "title": {
        "type": "command",
        "command": "~/.gemini/antigravity-cli/title.sh"
    }
}

Whenever the agent state changes, the CLI runs your command with sh -c (cmd /c on Windows), pipes the session state as JSON to its stdin, and sets your terminal window title from what the command prints to stdout. If the command prints several lines, the CLI joins them with spaces. The CLI removes control characters, including tabs and the escape character, and doesn’t interpret ANSI color codes, so print a single line of plain text.

The title block accepts these properties:

command (string): Shell command that prints the window title.
type (string, default "command"): Optional. "command" is the only supported type.
enabled (boolean, default true): Set to false to stop updating the title while keeping the command in settings.json.

Set title to an object, not to true or false. The CLI reads a boolean as an object without a command, so no script runs.

JSON state payload schema
Section titled “JSON state payload schema”

The JSON state payload matches the payload sent to custom status line scripts, including cwd, conversation_id, agent_state, and vcs details. Refer to the Status line schema for the full property list.

Example script
Section titled “Example script”

Download a layout-adaptive script from the official title.sh example on GitHub. This script sets the title to the agent state, with a matching emoji, followed by your workspace folder name.

Save the script to ~/.gemini/antigravity-cli/title.sh and make it executable:

chmod +x ~/.gemini/antigravity-cli/title.sh
Next steps
Section titled “Next steps”

Explore related guides to customize your terminal display:

Status line customization: Customize dynamic TUI status bars and read the full JSON payload schema.
Status line command: Toggle status line updates interactively.
Settings: Configure CLI settings.json options and keybindings.
CLI reference: View all available slash commands, flags, and configuration keys.
Previous
/statusline
Next
/usage
About Google
Google products
Privacy
Terms