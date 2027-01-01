# Overview
Source URL: https://antigravity.google/docs/artifacts

ArtifactsappAntigravity AppFeaturesArtifacts Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Review and deploy
Artifacts
Overview
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
IDE
Artifacts
Section titled “Artifacts”

An artifact is a structured deliverable created by the agent to accomplish its task and communicate its progress and thinking to you. Artifacts include rich Markdown plans (implementation plans), code diffs, architecture diagrams, images, and browser recordings.

As agents become more autonomous and execute complex tasks over longer periods, artifacts enable asynchronous collaboration. You don’t need to carefully monitor every individual tool call or step synchronously; instead, you review high-level deliverables at key milestones.

Reviewing artifacts across surfaces
Section titled “Reviewing artifacts across surfaces”

Artifacts are primarily generated when you plan work with /plan, and are accessible across the Antigravity App, Antigravity Mobile, and Antigravity CLI.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App

The desktop app features a visual sidebar and review pane specifically optimized for displaying, organizing, and managing rich artifacts:

Plans, diffs, and media: Inspect interactive plans, review visual code diffs, read PDFs in the built-in viewer, and play back audio, video, and browser recordings (up to 200 MB per streamed file) directly in the side panel.
Export as PDF: On rendered Markdown artifacts, open the overflow menu in the artifact header and choose Export as PDF to save or print a formatted copy.
Interactive HTML: Open interactive widgets that the agent builds, for example with /generative_ui, and use them in the side panel. Press CMD + F (macOS) or CTRL + F (Windows and Linux) to search inside the view, or select text to choose Comment or Add to Chat.
Refresh from disk: Click Refresh in the artifact header to reload the latest contents after external edits.
Interactive steering and feedback
Section titled “Interactive steering and feedback”

Feedback is a core mechanism of the artifact workflow. Depending on your configuration, the agent pauses at intermediate milestones and requests review on its plans or code edits before executing them:

Steering the agent: If an artifact (such as an implementation plan) doesn’t align with your goal, you can provide inline text feedback to steer the agent’s thinking in the proper direction before it modifies any local files.
Granular control: This approval loop ensures that you remain in the driver’s seat, allowing the agent to operate with high autonomy while maintaining strict human-in-the-loop validation.
Next steps
Section titled “Next steps”
Implementation plan: Review, comment on, and approve plan artifacts, and configure your plan review policy.
Walkthrough: Inspect end-of-task verification summaries, test results, and embedded visuals.
Visual screenshots: Capture and annotate browser screenshots as image artifacts.
Review changes: Inspect file diffs, leave line comments, and commit changes across App, Mobile, and CLI.
Managing conversations: Resume, fork, and rewind Antigravity CLI sessions.
Previous
Review changes
Next
Implementation plan
About Google
Google products
Privacy
Terms