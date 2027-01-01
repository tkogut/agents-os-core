# Skills
Source URL: https://antigravity.google/docs/skills

Agent skillsappAntigravity AppFeaturesAgent skills Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Extend
Skills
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
Agent skills
Section titled “Agent skills”

Skills are an open standard for extending agent capabilities. A skill is a folder containing a SKILL.md file with instructions that the agent can follow when working on specific tasks.

Antigravity reads each skill’s name and description on every turn and loads the full instructions only when a task matches or when you run /<skill-name>. Choosing between a skill, a rule, or an MCP server? Compare options in Extending Antigravity.

Create your first skill
Section titled “Create your first skill”

Put workspace skills in .agents/skills/ to commit and share with your team, or put personal skills in ~/.gemini/config/skills/ to use across all projects.

Create a folder for the skill:

mkdir -p .agents/skills/code-review

Create .agents/skills/code-review/SKILL.md with YAML frontmatter and task instructions:

---
name: code-review
description: Reviews code changes for bugs, style issues, and best practices. Use when reviewing pull requests or checking code quality.
---

# Code review

When reviewing code, follow these steps:

1. **Correctness**: Verify that the code satisfies specifications.
2. **Edge cases**: Check error handling and boundary conditions.
3. **Style**: Match project naming and architectural patterns.
4. **Performance**: Identify bottlenecks or inefficiencies.

Ask Antigravity to review your changes so it activates the skill automatically, or type /code-review in the prompt box to invoke it directly.

Antigravity loads skills with progressive disclosure: it sees only each skill’s name and description on every turn, reads the full SKILL.md when the task matches (or when you mention or invoke the skill), and then follows the instructions.

Where skills live
Section titled “Where skills live”

Antigravity loads skills from workspace folders, personal folders, and installed plugins:

Scope	Location	Behavior
Workspace	<workspace-root>/.agents/skills/<skill-folder>/	Scoped to one project and shareable in version control. Antigravity also checks .agents/skills/ in parent folders up to the repository root (including .git and non-colocated .jj repositories) and keeps backward compatibility for .agent/skills/.
Personal (all workspaces)	~/.gemini/config/skills/<skill-folder>/	Available across all projects in the Antigravity App, CLI, and IDE. Takes precedence over ~/.agents/skills/ when names match.
Personal (cross-tool)	~/.agents/skills/<skill-folder>/	Cross-tool Agent Skills location loaded across all workspaces.
Plugins	~/.gemini/config/plugins/<plugin-folder>/skills/	Bundled inside installed plugins.

Antigravity scans skills/ one level deep, so place each skill folder directly inside skills/. Versioned directories (<package>/<version>/SKILL.md, where <version> is a SemVer directory name such as 1.0.0 or v2.1.0) resolve the stable channel when defined or the highest SemVer version otherwise.

To load skills from other directories or deeper subfolders, register them in .agents/skills.json (workspace) or ~/.gemini/config/skills.json (global), which support leading ~ and ~/ (~\ on Windows) home-directory expansion. Shared repositories can also set personal_customization_dir in .gemini/config.json at the repository root (with a {user} placeholder) to load per-user skills from a repository folder. See Customization discovery or run /agy-customizations for manifest syntax and precedence rules.

Remote Agents

Repository skills committed under .agents/skills in attached GitHub repositories and personal skills uploaded in Plugins > Skills load automatically in remote conversations, alongside the built-in /env-setup skill. Skills installed only on your local machine aren’t available in remote sessions. Learn more.

Invoke and manage skills by surface
Section titled “Invoke and manage skills by surface”
Antigravity App
App
Antigravity CLI
CLI
Antigravity IDE
IDE
Antigravity App
Invoke and inspect skills in the Antigravity App
Section titled “Invoke and inspect skills in the Antigravity App”
Automatic activation: Antigravity reads and follows matching skills based on your prompt.
Manual slash command: Type /<skill-name> in the message box to invoke a skill explicitly.
Skill pills: Invoked and referenced skills appear as clickable pills in the conversation. Hover over a pill to preview the skill’s name and description, or click it to open SKILL.md directly.
Manage skills: Open Plugins > Skills to view and upload personal skills.

On Antigravity Mobile (Android, iOS, and iPadOS) and Antigravity Web, skills configured in your Remote Agents environment (repository .agents/skills/, uploaded personal skills, and connected plugins) or on a paired Remote Control computer load automatically. Type / in the composer to invoke a skill manually. Author or edit SKILL.md files on the desktop App, CLI, or your IDE; see Mobile workflows and UI.

Manifest format (SKILL.md)
Section titled “Manifest format (SKILL.md)”

Every SKILL.md file begins with YAML frontmatter defining its identifier and trigger criteria, followed by Markdown instructions:

Field	Required	Description
name	No	Unique identifier for the skill (lowercase, hyphens for spaces). Defaults to the folder name when omitted.
description	Yes	Summary of what the skill does and when to use it. Antigravity reads this text on every turn to decide whether to activate the skill.
disable-slash-command	No	Boolean (default false). When true, hides the skill from the / slash command menu and disables /<skill-name> invocation while keeping automatic discovery enabled.
Write descriptions that trigger accurately
Section titled “Write descriptions that trigger accurately”

Write description in third person with concrete task keywords (for example, "Generates unit tests for Python code using pytest conventions.").

When multiple skills share vocabulary, add explicit negative triggers ("Don't use for..." or "Don't trigger when...") to prevent over-triggering and route to the right alternative:

---
name: database-migrations
description: >-
  Creates, validates, and applies PostgreSQL schema migrations using Prisma.
  Use when adding tables, altering columns, or writing migration scripts.
  Don't use for ad-hoc read queries, seed data, or ORM query debugging
  (use the database-query skill instead).
---

Follow these guidelines when authoring skills:

Keep each skill focused: Create separate single-purpose skills instead of combining unrelated workflows in one SKILL.md.
Call out look-alike tasks: Name adjacent workflows that shouldn’t trigger the skill, list the right alternative in parentheses, and keep exclusions to one concise sentence.
Include decision trees: For multi-path workflows, add a short decision section so the agent selects the right branch.
Bundle scripts and reference files
Section titled “Bundle scripts and reference files”

A skill folder can include supporting files alongside SKILL.md:

my-skill/
├── SKILL.md       # Required skill instructions and metadata
├── references/    # Optional detailed docs loaded on demand
├── scripts/       # Optional executable scripts
├── examples/      # Optional reference implementations
└── resources/     # Optional templates, schemas, or data files
Use scripts as black boxes: Instruct the agent to run scripts in scripts/ with --help first instead of reading their full source code.
Link references one level deep: Move API tables, schemas, or long examples into references/ and link to each file from SKILL.md with a short note on when to read it.
How the agent uses skills
Section titled “How the agent uses skills”

Skills follow a progressive disclosure pattern:

Discovery: On every turn, the agent sees a list of available skills with their names and descriptions.
Activation: If a skill looks relevant to your task, the agent reads the full SKILL.md content.
Execution: The agent follows the skill’s instructions while working on your task.

You don’t need to explicitly tell the agent to use a skill—it decides based on context. However, you can mention a skill by name if you want to ensure it’s used.

Size limits and token budgets
Section titled “Size limits and token budgets”

To keep the context window responsive and ensure skills load in a single pass, Antigravity enforces runtime limits alongside the Agent Skills specification guidelines:

Limit	Threshold	Behavior
Per-read file ceiling	800 lines or 45 KiB (46,080 bytes)	When the agent activates a skill on demand (automatically or with /<skill-name>), each file read returns at most 800 lines or 46,080 bytes. Content past that threshold requires extra read calls and risks being missed.
Preloaded body limit	24 KB (24,000 bytes)	When Antigravity parses and inlines a skill body directly (for example, for preloaded skills), it truncates the Markdown body after YAML frontmatter at 24,000 bytes from the bottom, keeping the top of the file. Plugin validation also warns when a SKILL.md body exceeds 24,000 bytes.
Aggregate customization budget	20,000 tokens	All active user skills share a 20,000-token customization budget with custom subagents, workflows, and MCP tools (separate from the 20,000-token rules budget). Built-in skills don’t count against this budget. Each user skill counts its name, path, and description toward this budget. When exceeded, Antigravity evicts the largest items first, reducing evicted skills to name-only entries without descriptions.
Recommended standard bounds	name: 64 chars, description: 1,024 chars, body: under 500 lines	Recommended by the Agent Skills open standard for cross-tool portability and reliable single-read loading.
Keep skills within limits
Section titled “Keep skills within limits”

When a SKILL.md file approaches these limits, trim it with progressive disclosure:

Offload deep content to references/: Move reference tables, data schemas, and secondary sub-workflows into focused files one level deep inside references/.
Extract repeatable logic into scripts/: Replace long inline shell recipes with executable scripts in scripts/, and store templates or static data in resources/ or examples/.
Split broad skills: Break unrelated workflows into separate focused skills so each stays shorter and triggers accurately.
Trim generic advice: Omit general coding advice the agent already knows; keep exact commands, decision points, and project-specific edge cases.
Keep description concise: Every skill’s description counts toward the shared 20,000-token customization budget on every turn, so verbose descriptions are evicted first when many skills or MCP tools are enabled.
Next steps
Section titled “Next steps”
Extending Antigravity: Compare skills, rules, MCP servers, hooks, custom agents, and plugins.
Prompting and instructions: Layer rules, reusable skills, and focused turn prompts.
Rules: Set persistent workspace constraints and coding standards.
Customization discovery: Configure scan depth, discovery manifests (skills.json), personal repository folders, and precedence rules.
Customizations command (/agy-customizations): Load the built-in customization guide in chat to create or troubleshoot skills and manifests.
Learn command (/learn): Turn hard-won fixes from a session into reusable skills and rules.
Previous
Remote Agents
Next
Subagents
About Google
Google products
Privacy
Terms