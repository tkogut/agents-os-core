# Walkthrough
Source URL: https://antigravity.google/docs/walkthrough

WalkthroughappAntigravity AppFeaturesWalkthrough Antigravity App FeaturesAntigravity AppIDE extensionsAntigravity IDE
Features
Review and deploy
Artifacts
Walkthrough
Copy Markdown
AVAILABLE ON:
Antigravity App
IDE
Walkthrough
Section titled “Walkthrough”

A walkthrough is a Markdown artifact (walkthrough.md) that the agent writes after completing and verifying a task. It summarizes what changed, what was checked, and what the validation produced, so you can review the outcome without following every step of the conversation in real time.

What a walkthrough includes
Section titled “What a walkthrough includes”

A walkthrough typically covers four areas:

Summary: A concise overview of what the task accomplished and the resulting state of your workspace.
Changes made: Key edits grouped by file or feature area, with clickable links to the created or modified files and line ranges.
What was tested: The tests, edge cases, manual checks, or browser flows the agent exercised.
Validation results: The exact verification commands the agent ran and their observed output, such as test pass/fail summaries, build output, or embedded screenshots and recordings for UI changes.

The layout and headings aren’t fixed. The agent adapts the structure to fit the task—for example, combining testing notes into the list of modified files on a focused code change, omitting sections that don’t apply, or organizing a visual or research walkthrough around screens, diagrams, and callout notes instead.

When a walkthrough is created or updated
Section titled “When a walkthrough is created or updated”
After task completion: The agent creates walkthrough.md once it finishes implementing and verifying a task. When you plan with /plan, generating a walkthrough after verification is part of the workflow; you can also ask the agent to write one after any multi-step task.
During follow-up work: When you request related follow-up edits or extra checks in the same conversation, the agent updates the existing walkthrough.md instead of creating a second walkthrough file.
Where to open it: Click the Walkthrough card in your conversation or select Walkthrough under Artifacts in the Overview panel to open it in a side panel tab. In the Antigravity CLI, run /artifact (or press CTRL + R) to open walkthrough.md in the terminal artifact viewer.
Screenshots and recordings
Section titled “Screenshots and recordings”

For browser and UI tasks, the agent can embed screenshots—and recordings when available—directly in the walkthrough so you can verify visual changes alongside code and test output:

With /plan: When you plan with /plan, the agent is instructed to embed screenshots, and recordings when available, in the walkthrough to demonstrate UI changes and user flows.
On request: In any conversation, ask the agent to verify a page in the browser and embed screenshots of what it built or checked in the walkthrough.
How media is embedded: The agent saves or copies each image or video recording into the conversation’s artifact directory and links it in walkthrough.md with Markdown media syntax, which renders inline in the Antigravity App side panel. Recording availability depends on your browser backend and whether the browser subagent interacted with the page; see Browser use and Screenshots for details.

Ask for more or different evidence
Section titled “Ask for more or different evidence”

Unlike an implementation plan, a walkthrough is an informational summary rather than a blocking review gate—its card doesn’t pause execution with a Proceed button (and in the Antigravity CLI /artifact picker, walkthrough.md doesn’t require an approve or reject decision). When you want stronger proof, missed edge cases, or different evidence, leave inline comments on the walkthrough or set standing expectations with a workspace rule.

Comment on a walkthrough
Section titled “Comment on a walkthrough”

Use inline artifact comments to ask for specific follow-up checks anchored to a passage in the walkthrough:

Open Walkthrough in the side panel.

Highlight the line or section you want expanded (for example, the Validation Results block) and click Comment (or press C).

Type the additional evidence you want and click Add Comment:

Add a test for an expired API key returning 401 and include the updated npm test output here.

Your pending comments appear as a chip (such as 1 Comment) above the message box. Send a follow-up message—for example, Address the comment and update the walkthrough.—and the agent runs the extra checks and refreshes walkthrough.md.

For screenshots showing how inline artifact comments attach to your next message, see Implementation plan.

Require specific evidence with a workspace rule
Section titled “Require specific evidence with a workspace rule”

If your team expects the same verification proof on every task, create a workspace rule under .agents/rules/ so the agent follows your checklist automatically without needing reminders.

For example, save .agents/rules/walkthrough-evidence.md with YAML frontmatter:

---
trigger: model_decision
description: "Apply whenever creating or updating a walkthrough artifact after completing a task."
---

# Walkthrough verification evidence

Whenever you create or update a walkthrough, include:

- The exact test, lint, and build commands you ran along with their pass/fail summary.
- At least one edge-case check covering invalid input or an empty state.
- Desktop and 390px mobile screenshots embedded directly in the walkthrough for any UI change.
- A plain-language summary at the top for reviewers who aren't reading the code diff.

Using trigger: model_decision loads the rule on demand when the agent creates or updates a walkthrough. To inject the instructions into every turn instead, set trigger: always_on or add the checklist directly to AGENTS.md.

Reading a walkthrough
Section titled “Reading a walkthrough”

Walkthroughs are designed to be readable even if you don’t write code—for example, if you’re a product designer, product manager, or finance manager reviewing a finished task:

Start with the summary: Check that the top section describes the outcome you asked for before looking at details.
Inspect embedded visuals: Review screenshots, diagrams, and recordings inline to confirm layout, copy, or figures without running the app locally.
Scan validation results for pass or fail: Look at the verification output (such as tests 5 | pass 5 | fail 0) to see what was actually checked. You don’t need to read code diffs in the Review tab—if a scenario or number looks unverified, highlight that section and leave an inline comment in plain language asking the agent to confirm it.
Related pages
Section titled “Related pages”
Artifacts: Overview of plans, walkthroughs, diffs, and media artifacts across surfaces.
Implementation plan: Review and comment on plans before the agent edits files.
Plan (/plan): Use structured planning to generate a plan before implementation and a walkthrough afterward.
Rules: Author persistent workspace and global instructions with .agents/rules/*.md or AGENTS.md.
Screenshots: Save browser screenshots as artifacts and leave region comments.
Previous
Implementation plan
Next
Visual screenshots
About Google
Google products
Privacy
Terms