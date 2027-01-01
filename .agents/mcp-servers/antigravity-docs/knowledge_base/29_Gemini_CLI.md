# Gemini CLI
Source URL: https://antigravity.google/docs/cli/gcli-migration

Migrate from Gemini CLI - Antigravity CLIcliAntigravity CLIGet startedMigrate from Gemini CLI - Antigravity CLI Antigravity CLI Get startedAntigravity CLI
Get started
Migrate to Antigravity
Gemini CLI
Copy Markdown
Migrating from Gemini CLI
Section titled “Migrating from Gemini CLI”

Convert your legacy configurations, import Gemini CLI extensions as native plugins, adapt custom skills paths, and reformat Model Context Protocol configurations.

How Antigravity CLI builds on Gemini CLI
Section titled “How Antigravity CLI builds on Gemini CLI”

Antigravity CLI preserves backward compatibility with the core developer-experience constructs popularized by Gemini CLI. It provides automatic onboarding conversion alongside explicit CLI migration commands, and you can also import Gemini CLI setups inside the Antigravity App with /migrate-agent-settings.

First-launch onboarding
Section titled “First-launch onboarding”

When you execute agy for the first time in an environment containing legacy configurations, the CLI automatically detects your existing profiles. An interactive checklist prompts you to choose which assets to migrate:

Auto-conversion: Select the extensions and global configurations you want to convert.
Keyring storage: The CLI migrates your active session tokens securely into your operating system’s native keyring storage.
Settings alignment: Default visual parameters and rendering buffers map automatically to your new settings profile.

Note

Partial parity: While Antigravity CLI preserves support for workspace skills, rules, and MCP servers, certain customized terminal themes or experimental visual overlays from Gemini CLI might not be supported.

Converting extensions to plugins
Section titled “Converting extensions to plugins”

Since Gemini CLI launched, the industry has standardized on the term plugins. You can manually convert your legacy Gemini extensions to native Antigravity plugins by executing the following command:

agy plugin import gemini

This utility searches your legacy local directories, parses your extension manifests, and converts files into native layout blocks.

Expected import output
Section titled “Expected import output”
[ok]   conductor-tools
       - skills     : skipped (none detected)
       - agents     : skipped (none detected)
       ✔ commands   : 4 legacy commands converted to skills
       - mcpServers : skipped (none detected)
[ok]   google-workspace
       ✔ skills     : 5 skills processed
       - agents     : skipped (none detected)
       ✔ commands   : 2 legacy commands converted to skills
       ✔ mcpServers : 1 server definition migrated to mcp_config.json
Context files and workspace rules
Section titled “Context files and workspace rules”

Both CLI platforms use identical workspace context rules. No modifications are needed to your existing rule documents:

Workspace local context: The agent continues to parse and enforce rule constraints defined inside your active directory’s GEMINI.md and AGENTS.md files.
Global developer context: The agent automatically consults and enforces your global constraints located at ~/.gemini/GEMINI.md.
Updated skills paths
Section titled “Updated skills paths”

While global shared skills remain in your user home directory, the target folder path for local workspace-specific skills has been updated.

Configuration	Gemini CLI	Antigravity
Global shared path	~/.gemini/skills/ or ~/.agents/skills/	~/.gemini/config/skills/ (shared across App, CLI, and IDE); ~/.gemini/skills/ and ~/.gemini/antigravity-cli/skills/ work in CLI only
Workspace project path	.gemini/skills/ or .agents/skills/	.agents/skills/

Note

Action required: Workspace skills already placed in .agents/skills/ work in Antigravity with no changes. If your project stores custom workspace skills in .gemini/skills/, relocate the folder to .agents/skills/ so the Antigravity agent recognizes them as active slash commands.

MCP config formatting changes
Section titled “MCP config formatting changes”

Antigravity CLI separates Model Context Protocol servers into dedicated, lightweight JSON profiles instead of nesting them inside your primary preferences configuration.

Directory mapping
Section titled “Directory mapping”

The following paths compare the legacy and current MCP configuration files:

Legacy Gemini config: Servers were declared inline within ~/.gemini/settings.json.
Antigravity CLI config: Servers are defined inside a standalone mcp_config.json profile:
Global servers: ~/.gemini/config/mcp_config.json
Workspace servers: .agents/mcp_config.json
Required schema updates
Section titled “Required schema updates”

When manually migrating remote HTTP MCP servers, use Streamable HTTP with serverUrl (or url):

Legacy Gemini CLI keys: httpUrl and sseUrl (legacy HTTP+SSE transport is not supported)
Antigravity key: serverUrl (or url) pointing to a Streamable HTTP endpoint
{
  "mcpServers": {
    "remote-indexer": {
      "serverUrl": "https://mcp.example.com/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_TOKEN"
      }
    }
  }
}

If an upstream server only exposes a legacy /sse endpoint, wrap it as a stdio server with npx -y mcp-remote <url> instead of pointing serverUrl directly at /sse. See MCP for full transport and authentication options.

Antigravity workflows for Gemini CLI users
Section titled “Antigravity workflows for Gemini CLI users”

Map your regular Gemini CLI commands and configuration files to their Antigravity equivalents:

Gemini CLI workflow	Antigravity equivalent	Notes
gemini extensions install	agy plugin install and agy plugin import gemini	Extensions convert to native Antigravity plugins
GEMINI.md context files	Native GEMINI.md and AGENTS.md	Loaded automatically at workspace and global (~/.gemini/GEMINI.md) scopes (Rules)
settings.json hooks (BeforeTool, AfterTool)	hooks.json (PreToolUse, PostToolUse, SessionStart, Stop)	Standalone hooks.json with regex tool matchers and command handlers (Lifecycle hooks)
/compress	/compact	Summarizes conversation history into a compaction checkpoint to free context (/compact)
Checkpoints and /rewind	/rewind (alias /undo) and /fork	Roll back history and file edits with /rewind (CLI conversations), or branch with /fork
Non-interactive -p mode	agy -p / --print	Supports --output-format text|json|stream-json and --json-schema (Headless mode)
Why did my legacy SSE MCP server stop working after migrating?
Section titled “Why did my legacy SSE MCP server stop working after migrating?”

Antigravity requires Streamable HTTP for remote MCP servers and does not support legacy HTTP+SSE endpoints (httpUrl, sseUrl, or /sse URLs). Switch the server to its Streamable HTTP URL, or configure it as a stdio server bridged through npx -y mcp-remote <url>.

Where should I put global skills so both Antigravity App and Antigravity CLI find them?
Section titled “Where should I put global skills so both Antigravity App and Antigravity CLI find them?”

Put shared global skills in ~/.gemini/config/skills/<skill-name>/SKILL.md. Antigravity CLI still reads ~/.gemini/skills/ and ~/.gemini/antigravity-cli/skills/ (with highest priority in CLI), but the Antigravity App does not scan those CLI-only directories.

How do Gemini CLI hooks in settings.json translate to Antigravity?
Section titled “How do Gemini CLI hooks in settings.json translate to Antigravity?”

Move hook definitions out of ~/.gemini/settings.json into hooks.json and update the event names: BeforeTool becomes PreToolUse and AfterTool becomes PostToolUse. Antigravity also supports SessionStart, PreInvocation, PostInvocation, and Stop events. See Lifecycle hooks for the exact schema and matcher syntax.

What Antigravity workflows go beyond Gemini CLI?
Section titled “What Antigravity workflows go beyond Gemini CLI?”

Once migrated, you can use /plan to review an implementation plan before edits, /goal for uninterrupted autonomous runs, /swarm for parallel multi-agent tasks, /schedule for timed or cron wakeups, and /browser for automated UI testing.

Next steps
Section titled “Next steps”

Begin configuring your new visual parameters and troubleshooting any setup anomalies, or explore other migration guides:

Migrate from Claude Code, Codex, Cursor, or Jules: Bring over MCP servers, skills, rules, setup scripts, and instructions into Antigravity.
Settings, rendering, and keybindings: Customize keyboard hotkeys, themes, and screen buffers.
Troubleshooting: Learn how to resolve authentication lockouts or path issues.
CLI reference: Access standard parameter lists and slash command mappings.
Previous
Cursor
Next
Jules
About Google
Google products
Privacy
Terms