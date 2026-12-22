# /btw
Source URL: https://antigravity.google/docs/commands/btw

Side question command (/btw)2-0Antigravity AppCommandsSide question command (/btw) Antigravity App CommandsAntigravity AppAntigravity CLIIDE ExtensionsAntigravity IDE
Commands
App and CLI
/btw
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
IDE extensions
Antigravity IDE
Side question command (/btw)
Section titled “Side question command (/btw)”

Use /btw to ask a quick question while the agent keeps working. The side question can read files and search your workspace to check its answer, and nothing it does is added to your main conversation.

Antigravity App
Antigravity CLI
Antigravity CLI

In the Antigravity CLI, the /btw card shows each tool call as it runs, then a Called 4 tools summary and the answer, while the main task keeps running. Sped-up parts show a speed badge.

Overview
Section titled “Overview”

During a long task, you often need a quick fact: where a function is defined, which value a setting uses, or what the agent decided earlier. Asking in the main conversation interrupts the agent and adds turns that every later turn pays for. A side question avoids both:

Knows your conversation: it starts from everything said and done in the conversation so far.
Checks your code: it can read files, search your workspace, and run read-only commands instead of answering from memory.
Runs alongside the agent: you can ask while the agent is responding, running tests, or using long-running tools.
Keeps your history clean: the question, its tool calls, and its answer stay out of the main conversation.
How side questions work
Section titled “How side questions work”

When you send /btw, Antigravity does the following:

Forks the conversation: Antigravity creates a new conversation that starts with a copy of your conversation history. The main agent keeps running, and nothing in the fork is written back to the main conversation.
Asks the model to stay read-only: the model is told it’s answering a side question. It can read files, search code, and read external context, but it doesn’t edit files, change your workspace or external state, start subagents or workflows, or schedule background tasks unless you explicitly ask it to.
Keeps your settings: the fork uses the same model, permission settings, terminal sandbox, MCP servers, and administrator policies as your main conversation. Read-only is an instruction to the model on top of these controls, not a separate sandbox, so if you ask a side question to make a change, such as /btw fix that typo, it can do so within your permissions.
Runs one agentic turn: the model calls tools until it finishes its answer or you stop it. Like a normal turn, it has no time limit.

Side questions differ by surface:

Behavior	Antigravity App	Antigravity CLI
Where the answer appears	A Side Question tab in the side panel.	A /btw card above the prompt box.
Tool calls	Appear as steps in the tab, like in a conversation.	Appear as live lines on the card, then one summary line.
Tool calls that need approval	The approval request appears in the tab.	Denied automatically, because the card can’t show approval prompts.
Follow-up questions	Send more messages in the tab.	Not supported. Each /btw starts a new fork.
Keep or discard	Promote the side question to a conversation, or delete it.	Dismiss the card. Answers stay in the card’s history for the session.
Ask a side question
Section titled “Ask a side question”
Antigravity App
Antigravity CLI
Antigravity CLI

In the Antigravity CLI (v1.5.0+), type /btw followed by your question in the prompt box. If you haven’t started a conversation yet, the CLI creates one:

/btw Which port and timeouts does server.go configure? Read the file to check.

A /btw card opens above the prompt box while the main conversation continues. The card shows each tool call as it runs (✓ done, ⋯ running, ✗ failed). When the answer is ready, the tool calls collapse into a summary line, such as Called 4 tools (3 read_file, 1 run_command).

Keep the following in mind:

One question per card: each /btw starts a fresh fork of the main conversation and doesn’t see earlier side questions.
One at a time: if you ask another side question before the first finishes, the CLI asks you to wait or press ESC to cancel the running one.
No approval prompts: a tool call that would ask for your approval, such as a shell command that isn’t already allowed, is denied. If a side question still ends up waiting for an approval, it stops and tells you to ask in the main conversation instead.
Interactive sessions only: /btw isn’t available in headless mode (-p or --print) or in remote agent sessions.

Tip

Side questions often search with read-only shell commands such as grep or find. If those commands need approval in your setup, the card denies them and the side question can’t finish its search. To let side questions run them, add allow rules such as command(grep) and command(find) to your permission settings.

Manage side questions
Section titled “Manage side questions”

In the Antigravity App, side questions are saved with the conversation until you delete them. In the Antigravity CLI, /btw answers are kept for the current session.

Antigravity App
Antigravity CLI
Antigravity CLI
Reopen previous /btw answers
Section titled “Reopen previous /btw answers”

To reopen the most recent /btw card without asking a new question, run /btw with no arguments:

/btw

Note

If you haven’t asked any /btw questions in the current session yet, running bare /btw displays Usage: /btw <question>.

Card navigation controls
Section titled “Card navigation controls”

When a /btw card is visible in the CLI, use the following keyboard shortcuts:

Key	Action
TAB	Expand a truncated answer or collapse an expanded card.
↑ / ↓	Scroll up or down by one line inside an expanded card when the answer exceeds the viewport height. Otherwise, these keys keep their usual prompt-history behavior.
PGUP / PGDN	Scroll up or down by one page inside an expanded card.
← / →	Cycle through previous and next /btw responses in the current session.
ESC	Dismiss the /btw card, or cancel a side question that’s still running.
ENTER	Dismiss the /btw card, or cancel a running side question, when the prompt box is empty. If you’ve typed a prompt, ENTER submits it as usual.
Copy a /btw response to the clipboard
Section titled “Copy a /btw response to the clipboard”

To copy the latest /btw answer instead of the main agent’s last response, run:

/copy btw

The CLI copies the full Markdown of the answer on screen, or of the most recent answer if you’ve dismissed the card, even when the card is collapsed or scrolled.

Next steps
Section titled “Next steps”
Context command (/context): visualize how your main conversation consumes the model’s context window.
Side panel and Overview panel: open side questions and other tabs next to your conversation in the Antigravity App.
Permissions: control which tool calls the agent, and any side question, can make without asking.
Slash commands overview: browse all cross-surface slash commands in Google Antigravity.
CLI reference: view all available CLI slash commands and keyboard shortcuts.
Previous
/browser
Next
/compact
About Google
Google Products
Privacy
Terms