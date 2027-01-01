# Mentions and quoting
Source URL: https://antigravity.google/docs/at-mentions

Mentions and quotingappAntigravity AppFeaturesMentions and quoting Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIIDE extensionsAntigravity IDE
Features
Work with agents
Mentions and quoting
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
IDE
Mentions and quoting
Section titled “Mentions and quoting”

Type @ to point the agent at specific files, folders, rules, or past conversations, or quote text that you select, so the agent starts from the right context instead of searching for it. You can also send a message straight to a subagent.

What you can add
Section titled “What you can add”

This table compares the Antigravity App, Antigravity Mobile, and Antigravity CLI:

Context	Antigravity App	Antigravity Mobile	Antigravity CLI
Files and folders	Type @ and part of the name	Type @ on Android and iOS	Type @ and part of the path
Rules	Type @, then choose Rules	Type @ on Android and iOS	Not available
Past conversations	Type @, then choose Conversation	Type @ on Android and iOS	Not available
Selected text	Select the text, then click Quote	Select response text, then tap Quote	Not available
Subagent messages	Open the subagent and use its message box	Read-only subagent transcript and Stop control	Start your prompt with @ and the subagent’s name
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App
Mention files and folders
Section titled “Mention files and folders”

Type @ in the message box, followed by part of a file or folder name. A bare @ lists only the Rules and Conversation categories. As you type, the menu narrows to matching categories, files, and folders from your project, and to matching artifacts in the current conversation, such as an implementation plan. Matching is fuzzy, so @bkmk finds bookmarks.js. For example, typing @r lists the Rules category alongside matching project files and folders:

Press ↑ or ↓ to highlight a result, and then press ENTER or TAB to select it, or click it. The mention appears in your prompt as a chip with its icon and name. To start a mention without typing @, click Add Context (+) in the message box and select Mentions.

The agent receives the full path of each file or folder that you mention, so it knows exactly which one you mean and reads it when it needs to. You can also drag and drop or attach local files (including .zip archives) into the message box; inline images have a 20 MB maximum size, while larger local files are referenced by path.

Attach a rule
Section titled “Attach a rule”

Choose Rules in the @ menu, or type @rules:, to list all your workspace and global rules, whatever their trigger. Each row shows the rule’s name and the start of its text. Keep typing to filter by name. Select a rule to add its full text to your message.

Mentioning a rule is how you apply rules that use the manual trigger, which Antigravity never loads on its own, such as a release checklist that you only need occasionally.

Reference a past conversation
Section titled “Reference a past conversation”

Choose Conversation in the @ menu, or type @conversation:, to list your recent conversations. Keep typing to search past conversations by title and by what you and the agent wrote, for example @conversation:rate limiter. Press ESC to close the list.

Select a conversation to add it to your prompt as a chip with the conversation’s title. The agent can then look up what you discussed and decided there, so you don’t have to restate earlier work.

Quote a selection
Section titled “Quote a selection”

Quote part of an agent response to ask a follow-up about exactly that text. When you select text in a response, a popup shows Quote and its keyboard shortcut:

Select text in an agent response.
Click Quote in the popup, or press CMD + L or CMD + I on macOS, or CTRL + L or CTRL + I on Windows and Linux.
Type your follow-up in the message box and send it.

The quoted text appears as a chip in the message box, and the agent receives the full quoted text along with your message.

Quote from files, diffs, and artifacts
Section titled “Quote from files, diffs, and artifacts”

When you select text in a file or diff in the side panel, or in an artifact such as an implementation plan, the popup shows Comment and Quote. To add the selection to the message box as a chip, click Quote, or press CMD + L or CMD + I on macOS, or CTRL + L or CTRL + I on Windows and Linux. What the chip shows depends on where you selected the text:

Files and diffs: The chip shows the file name and line range, such as bookmarks.js #L13-17. The agent receives the file path and the line numbers.
Artifacts: The chip shows the artifact name and the start of the selected text. The agent receives the selected text.

To leave a review comment on the selection instead, click Comment.

Quote terminal output
Section titled “Quote terminal output”

Select output in the integrated terminal and click Quote to add it to the message box as a terminal chip, such as terminal:bash. For example, quote an error message to ask the agent about it.

Message a subagent
Section titled “Message a subagent”

To send a running or idle subagent a message directly, select the subagent in the conversation to open it in the side panel, and then type in the subagent’s own message box. Your message goes to that subagent instead of the parent agent. Subagents don’t appear in the @ menu, and you can’t message a subagent that was killed. For more about subagent states, see Custom subagents.

What the agent receives
Section titled “What the agent receives”

Mentioning a file or folder doesn’t paste its contents into your prompt. This table shows what the agent gets for each kind of context. In the Antigravity CLI, you can add only files and directories.

You add	The agent receives
A file or folder	Its full path. The agent reads it when it needs to.
A line range	The file path and line numbers, not the selected text. The agent reads those lines when it needs to.
A rule	The rule’s full text.
A past conversation	The conversation’s title and ID. The agent reads that conversation’s saved transcript when it needs details.
Quoted text	The text that you quoted.
Terminal output	The output that you selected (up to the last 8 KB) and the terminal’s name.
Next steps
Section titled “Next steps”
Context windows and tokens: Learn why pointing to an active working set beats pasting entire folders.
Rules: Write rules, including manual rules that you attach with @.
Custom subagents: Learn how subagents run and how to monitor them.
Prompting and interaction: Compose multiline prompts and attach media in the Antigravity CLI.
Slash commands overview: Browse the commands that you can run with /.
Previous
Fork conversations
Next
Voice mode
About Google
Google products
Privacy
Terms