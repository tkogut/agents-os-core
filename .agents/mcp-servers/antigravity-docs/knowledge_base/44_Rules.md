# Rules
Source URL: https://antigravity.google/docs/rules

RulesappAntigravity AppFeaturesRules Antigravity App FeaturesAntigravity AppAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Extend
Rules
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Web
IDE
Rules
Section titled “Rules”

Rules are persistent instructions, coding standards, and architectural constraints that Antigravity automatically discovers from your filesystem and injects into the agent’s context across sessions. Write a rule for constraints and invariants that always hold in your codebase; to compare rules with skills (multi-step workflows) and hooks (automated shell checks), see Extending Antigravity.

Remote Agents

AGENTS.md and GEMINI.md files in attached GitHub repositories and in your persistent remote ~/.gemini directory load automatically in remote conversations. Learn more.

Add your first rule
Section titled “Add your first rule”

Start with AGENTS.md for project-wide conventions that apply to every turn, or create a file in .agents/rules/ when you want a rule to activate only for matching files or tasks.

Always-active workspace rule (AGENTS.md)
Section titled “Always-active workspace rule (AGENTS.md)”

Create AGENTS.md in your workspace root—no frontmatter required:

# Workspace rules

- Always use `zod` to validate external inputs and API payloads.
- Never import `internal/` modules across top-level packages.
- Run unit tests before finalizing code edits.
Scoped rule (.agents/rules/*.md)
Section titled “Scoped rule (.agents/rules/*.md)”

To load a rule only when the agent works with specific files, create a Markdown file inside .agents/rules/ with YAML frontmatter declaring a trigger:

---
trigger: glob
globs: "*.ts, *.tsx"
description: "TypeScript coding conventions and type-safety requirements."
---

# TypeScript rules

- Avoid `any`; use `unknown` and narrow types with type guards.
- Export explicit return types on public module functions.

Antigravity automatically discovers both files and injects matching rules into the agent’s context.

Where rules are stored
Section titled “Where rules are stored”

Antigravity discovers rules across your workspace and your global configuration. Rules are cumulative, not replacement-based: Antigravity combines every rule it finds into the agent’s context.

Directory-scoped rules
Section titled “Directory-scoped rules”

Place AGENTS.md, GEMINI.md, or a .agents/rules/ directory in your workspace folder and in any parent folder up to the repository root. Antigravity loads rules from each level:

<dir>/AGENTS.md or <dir>/GEMINI.md (always active, no frontmatter required)
<dir>/.agents/AGENTS.md or <dir>/.agents/GEMINI.md (always active, no frontmatter required)
<dir>/.agents/rules/*.md (YAML frontmatter required; legacy <dir>/.agent/rules/*.md is also supported)

Antigravity doesn’t load rules from subfolders below the workspace folder, even when the agent reads or edits files there. For full traversal rules, see Customization discovery.

Global rules
Section titled “Global rules”

Global rules apply across all projects on your workstation:

Standalone global files (no frontmatter needed, always active): ~/.gemini/AGENTS.md, ~/.gemini/GEMINI.md, ~/.gemini/config/AGENTS.md, or ~/.gemini/config/GEMINI.md
Modular global rules (YAML frontmatter required): ~/.gemini/config/rules/*.md

Flat directory scanning

Antigravity scans only immediate .md children inside .agents/rules/ (such as .agents/rules/typescript.md). Antigravity ignores files nested in subdirectories (such as .agents/rules/frontend/react.md) unless you explicitly register them in .agents/rules.json.

Manage rules by surface
Section titled “Manage rules by surface”

Select your surface to see how to inspect or create rules and any surface-specific paths:

Antigravity App
App
Antigravity CLI
CLI
Antigravity IDE & Extensions
IDEs
Antigravity App

Create or edit rule files directly on disk, or inspect loaded rules in the Antigravity App:

Click Plugins in the left sidebar and open the Installed tab.
Expand Skills & Rules, then filter the list to Rules.
To view project-scoped rules, open Settings, select the project under Projects, and scroll to Customizations.

Antigravity App loads all directory-scoped and global locations listed above.

YAML frontmatter and activation modes
Section titled “YAML frontmatter and activation modes”

Frontmatter requirements depend on the file type:

AGENTS.md and GEMINI.md don’t require frontmatter. Antigravity keeps these standalone files continuously active (always_on). You can optionally add leading YAML frontmatter with a description (or summary as a fallback) so Antigravity displays a concise summary and uses it as fallback context if the rule is demoted under the 20,000-token rules budget. Missing or malformed frontmatter fails open without modifying the rule content.
Every .md file inside rules/ must start with YAML frontmatter that declares a valid trigger.

Missing frontmatter or invalid trigger

If a file in .agents/rules/*.md omits frontmatter or uses an unrecognized trigger value (such as camelCase alwaysOn or modelDecision), Antigravity silently discards the rule.

Supported frontmatter keys
Section titled “Supported frontmatter keys”

Rules in .agents/rules/ support these YAML frontmatter fields:

---
trigger: model_decision       # Required: always_on | model_decision | glob | manual
description: "..."            # Required for model_decision; recommended for all rules
globs: "*.ts, *.tsx"          # Required for glob (singular `glob:` is also accepted)
---
Field	Type	Required	Description
trigger	string	Yes	Controls how and when the rule activates: model_decision, always_on, glob, or manual.
description	string	Required for model_decision	Concise summary of when the rule applies. Antigravity injects this summary into the prompt index for model_decision rules and uses it as fallback context if an always_on rule exceeds the token budget.
globs (or glob)	string	Required for glob	Comma-separated file glob patterns (for example, "*.py, *_test.py"). Wrap patterns starting with * in quotes so YAML doesn’t treat * as an alias anchor.
Activation modes
Section titled “Activation modes”

Set trigger to control when Antigravity loads a rule into context:

Mode	When it loads	Best for
model_decision	Injects only path and description upfront (progressive disclosure); agent reads the full rule when your task matches.	Detailed domain guides that shouldn’t consume tokens on unrelated tasks.
always_on	Injects full content into the system prompt on every turn.	Universal constraints (prefer AGENTS.md when you don’t need frontmatter).
glob	Activates automatically when the agent interacts with files matching any pattern in globs.	Language-, framework-, or directory-specific conventions.
manual	Never loads automatically; added only when you @-mention it. Not supported in Antigravity CLI.	Release checklists, audit rubrics, and on-demand review standards.

Example: model_decision rule

---
trigger: model_decision
description: "Apply these guidelines whenever writing or reviewing database migrations or SQL schema changes."
---

# Database migration rules

1. Never drop or rename a column in a single deployment; use an expand-and-contract migration.
2. Always add `CONCURRENTLY` when creating indexes on existing tables in PostgreSQL.

Example: glob rule

---
trigger: glob
globs: "*.proto, **/*.pb.go"
description: "Protobuf schema design and backward-compatibility rules."
---

# Protobuf conventions

- Never reuse a deleted field number; always mark both the field number and name as `reserved`.
Advanced configuration and limits
Section titled “Advanced configuration and limits”
File includes
Section titled “File includes”

Inside any rule file (AGENTS.md, GEMINI.md, or .agents/rules/*.md), you can reference external files with two @ syntaxes:

@[label](path) (inline contents): Splices the target file’s contents directly into the rule before prompt evaluation and size-limit checks. Relative paths resolve from the directory containing the rule file, and ~/ expands to your home directory. If the included file contains YAML frontmatter, Antigravity strips it and includes only the Markdown body.
@filename (canonical path reference): Doesn’t inline file contents. Resolves the path (relative to the rule file, workspace-relative, or absolute) and rewrites it to a canonical absolute workspace path (@/workspace/path) so the agent gets an unambiguous file pointer.
Follow our shared API design standards:
@[API Design Standards](../docs/api-standards.md)

When updating database models, check @src/db/schema.ts first.
Share rules across projects
Section titled “Share rules across projects”

To share rules stored outside .agents/rules/ or include nested subdirectories while preserving YAML frontmatter and triggers, create .agents/rules.json:

{
  "inherits": [
    { "path": "../shared-config/.agents/rules.json" }
  ],
  "entries": [
    {
      "path": "../shared-rules",
      "exclude": ["deprecated_rules.md", "draft_rules.md"]
    },
    {
      "path": ".agents/rules",
      "include_only": ["frontend/react.md"]
    }
  ]
}

Directory entries in rules.json use the same one-level scan depth as .agents/rules/, so list nested files in include_only. Paths starting with ~ or ~/ (~\ on Windows) expand to your home directory.

To load shared rules across all projects, create ~/.gemini/config/rules.json. To load per-user rules from a shared repository, configure personal_customization_dir in .gemini/config.json at the repository root with a {user} placeholder. See Customization discovery and Personal folders in a shared repository.

Size limits and token budgets
Section titled “Size limits and token budgets”

To prevent rules from exhausting the context window, Antigravity enforces two limits:

Limit	Threshold	Behavior when exceeded
Per-file limit	24 KB (24,000 bytes)	Antigravity truncates any single rule file over 24,000 bytes (measured after expanding @[label](path) includes).
Aggregate rules budget	20,000 tokens	All active global and always_on rules share a 20,000-token budget separate from the customization budget (plugins such as skills and MCP). When exceeded, Antigravity demotes the largest rule files from inline text to lightweight pointers (- <path>: <description>) so the agent can read them on demand.
Next steps
Section titled “Next steps”
Extending Antigravity: Choose between rules, skills, hooks, MCP servers, and plugins.
Prompting and instructions: Learn how workspace rules, reusable skills, and turn prompts layer together.
Agent skills: Package multi-step procedures that load on demand.
Customization discovery: Review one-level scan depth, discovery manifests (rules.json), and per-user repository folders.
Customizations command (/agy-customizations): Load the built-in customization guide in chat to create or troubleshoot rules.
Learn command (/learn): Turn session corrections into persistent rules and skills.
Previous
Subagents
Next
Lifecycle hooks
About Google
Google products
Privacy
Terms