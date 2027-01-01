# Projects
Source URL: https://antigravity.google/docs/projects

ProjectsappAntigravity AppFeaturesProjects Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWeb
Features
Work with agents
Projects
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Web
Projects
Section titled “Projects”

Projects organize multi-folder workspace configurations, isolated agent settings, and conversation histories across Antigravity surfaces.

Remote Agents

In Remote Agents, projects attach external Resources (GitHub repositories, Google Drive files, and uploaded files) instead of local folders, and support repeatable environment setup with /env-setup. Learn more.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App
What is a project?
Section titled “What is a project?”

A project is a configuration of folders defining the environment and the scope of your agent. Instead of forcing an agent to operate within a single folder, a project can work with one folder or multiple folders (for example, a frontend and a backend repository), providing your agents with all of the context required for your codebase. All projects have their own isolated agent settings, allowing you to customize each project’s security settings independently.

Key differences: workspace vs. projects
Section titled “Key differences: workspace vs. projects”
Feature	Original Model (Workspace)	New Model (Project)
Organization Scope	Tightly coupled to a single local repository.	Projects are a configuration of all of the context and folders that your agents should work with.
Directory Boundaries	Agent is strictly confined to one folder structure.	A single project can span multiple folders at once.
Settings Isolation	Settings inherited globally from the machine.	Projects have their own settings. Agents in a project use the project’s settings.
Permissions	Broad, global permissions.	Global permissions are inherited. Projects can have their own permissions in addition to global permissions.
Customizations	Skills/MCPs managed globally or per-workspace.	Reusable skills, MCPs, and hooks are managed globally.
Core project concepts
Section titled “Core project concepts”
Folders
Section titled “Folders”

A project is composed of folders, which define the directories and repositories the agent is allowed to access:

Local folders: A folder that doesn’t have Git configured.
Local Git checkout: A folder that is a Git repository checkout.

To create projects whose folders and Git worktrees live on a remote Linux machine, click + next to Projects and choose SSH Host… (see Connect over SSH).

Worktree selection (local vs. new worktree)
Section titled “Worktree selection (local vs. new worktree)”

When starting a new conversation in a project, you choose how the agent interacts with your folders using the worktree selector:

Local mode: The agent works directly in your active local folders or Git checkouts. Best for quick, interactive edits in your current working folder.
New worktree mode: Creates a new Git worktree for the conversation. Best for complex tasks, keeping your active working folder untouched and preventing parallel subagents from conflicting.

In the Knowledge Work interface layout, new conversations run directly in your project’s folders without showing the worktree selector.

Scoped settings and permissions
Section titled “Scoped settings and permissions”

Settings and permissions are both scoped at the project level:

Settings: When a project is created, it starts with the Inherit Global permission preset, following your global permission settings, with read and write access to all of your project’s folders. Under the Request Review preset, terminal commands run without prompting inside the terminal sandbox when available and require approval to run outside it (under Auto, commands outside the sandbox are evaluated automatically so only risky or irreversible actions pause for your approval). With the previous permission settings, the agent asks for permission to run terminal commands. These settings can be modified and apply to all agents within this project.
Permissions: Projects inherit global permissions, and you can augment them at the project level so agents only have the exact access required for that specific project’s tasks.
Workspace trust: Local projects with repository-level executable customizations run in Restricted Mode until you explicitly trust every folder in the project. See Workspace trust.
Workflows using projects
Section titled “Workflows using projects”

You can configure projects to support several common development workflows:

Working in a single folder: Create a project with a folder and then configure its settings.
Working in multiple folders: Add all related folders into a single project so the agent has full context across your codebases.
Running parallel agents on the same folder: Choose Local Mode when starting an agent so that all of your agents work in the same active folders.
Isolating concurrent agents: Choose New Worktree Mode when starting an agent so that separate, isolated Git worktrees are provisioned for each agent session, avoiding conflicts between agents.
Mixed checkouts and local folders: Working locally operates directly in the existing folders. Using New Worktree Mode spawns a new Git worktree for all active Git checkouts, allowing the agent to operate inside the new worktrees and the existing non-Git local folders simultaneously.
Previous
Overview
Next
Fork conversations
About Google
Google products
Privacy
Terms