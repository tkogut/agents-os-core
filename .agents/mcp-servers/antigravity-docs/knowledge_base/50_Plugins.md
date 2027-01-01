# Plugins
Source URL: https://antigravity.google/docs/plugins

PluginsappAntigravity AppFeaturesPlugins Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIIDE extensionsAntigravity IDE
Features
Extend
Plugins
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
IDE
Plugins
Section titled “Plugins”

Plugins package reusable skills, Model Context Protocol (MCP) servers, custom agents and subagents, rules, and lifecycle hooks into a single versioned unit. You can install curated plugins from the Antigravity Marketplace, install plugins from a GitHub repository or local directory, or build and publish your own plugins.

Remote Agents

Remote Agents offer supported Marketplace plugins—including GitHub, Google Workspace apps, and partner integrations (see Marketplace). Newly added plugins take effect in new conversations. Local-only plugins (such as local stdio servers or interactive-browser-login plugins) aren’t carried over to remote sessions. Learn more.

Goal	Guide
Browse the Marketplace catalog	Marketplace — discover, install, and configure Google and partner plugins in the App and CLI.
Use and manage installed plugins	This page — learn what plugins bundle, how to use installed plugins, and how to manage plugins by surface.
Build, validate, and publish a plugin	Build plugins — follow the 3-step quickstart, plugin.json manifest schema, component authoring guides, agy plugin validate, and Marketplace submission.
What a plugin bundles
Section titled “What a plugin bundles”

A single plugin can bundle any combination of customization components:

Component	How it extends Antigravity
Skills	Task-specific workflows, helper scripts, and reference docs loaded on demand or invoked explicitly via /<skill-name>.
MCP servers	Remote HTTPS or local stdio Model Context Protocol tool servers (<plugin-name>_<server-name>), including OAuth sign-in and user-prompted API key variables.
Custom agents & subagents	Specialized agents with dedicated system prompts, model tiers, and tool allowlists that can run as background subagents or as your primary session agent.
Rules	Persistent coding conventions, architectural constraints, or file-glob-scoped instructions.
Lifecycle hooks	Synchronous shell commands or prompt evaluations that inspect, block, or augment agent lifecycle events and tool calls.
Sidecars	Background processes and scheduled automations (Antigravity App only; global plugins only) that run alongside Antigravity and can start agent conversations using agentapi.
Using installed plugins
Section titled “Using installed plugins”

Once a plugin is installed and enabled, its bundled components are available across your workspace sessions automatically:

Starter prompts and skills
Section titled “Starter prompts and skills”

Starter prompt chips: In the Antigravity App (Plugins > Marketplace or Plugins > Installed), open a plugin’s detail page and click any suggested prompt chip at the top of the page to start a guided task immediately:

Automatic skill loading: Describe your task in natural language. At session startup, Antigravity loads only the name and description of each enabled plugin skill and reads the full SKILL.md instructions on demand when your prompt matches.

Slash command invocation: Type /<skill-name> in chat (for example, /dart-add-unit-test or /hello) to trigger a plugin skill explicitly.

MCP tools and credential setup
Section titled “MCP tools and credential setup”
Scenario	Behavior and setup
Calling MCP tools	Ask the agent to query or act on the connected service (such as Firebase, Dart and Flutter, Stripe, Datadog, Figma, or Jira). Bundled tools are namespaced as <plugin-name>_<server-name>.
API keys and variables	CLI installs start disabled until required variables are set. Toggle the plugin on in Plugins > Installed (or press SPACE in /plugin Installed) to enter credentials in the setup dialog.
OAuth sign-in	OAuth 2.0 plugins without required variables install enabled and prompt for browser sign-in on first tool use. Open any Sign in required plugin under Plugins > Installed to sign in or manage accounts (Marketplace plugins manage their own sign-in and don’t appear in ~/.gemini/config/mcp_config.json or standalone MCP Servers).
Custom agents and subagents
Section titled “Custom agents and subagents”
Automatic background delegation (subagent: true, default): The primary agent delegates specialized tasks—such as security reviews, accessibility audits, or framework migrations—to bundled subagents automatically.
Select as primary agent (mainAgent: true, default): Pick the agent in the Antigravity App conversation agent selector (Plugins > Installed > Custom Agents), run /agents in the Antigravity CLI, or launch from your shell:
# List built-in, workspace, and plugin agents
agy agents

# Start an interactive or headless session with a plugin agent
agy --agent <agent-name>
Rules and lifecycle hooks
Section titled “Rules and lifecycle hooks”
Rules: Always-on plugin rules and glob- or model-triggered rules apply automatically whenever the plugin is enabled.
Lifecycle hooks: Bundled PreToolUse, PostToolUse, SessionStart, and Stop hooks run automatically in the background while the plugin is enabled.
Sidecars and permission review
Section titled “Sidecars and permission review”

Global plugins in the Antigravity App can bundle background sidecars (sidecars/<sidecar-name>/sidecar.json), which appear on the plugin’s Automations tab under Plugins > Installed and run while the plugin is enabled. If a bundled sidecar declares agent_permissions or arguments, the newly added plugin starts Disabled in the Antigravity App until you click More actions (⋮) > Enable on Plugins > Installed and complete the Review permissions dialog. For the full review flow and sidecar.json configuration, see Sidecars in plugins.

Managing plugins by surface
Section titled “Managing plugins by surface”

Follow the instructions below to install, configure, enable, disable, or uninstall plugins on your preferred surface:

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity IDE
IDE
Antigravity App
Browse and manage plugins in the app
Section titled “Browse and manage plugins in the app”
Open Marketplace in Antigravity
Browse all plugins

Open the Plugins tab below Automations in the left sidebar (labeled Customizations in earlier 2.x releases).

Switch between Marketplace (all available plugins) and Installed (your installed plugins, plus skills, rules, custom agents, and MCP servers in the Software Engineering layout):

In Marketplace, click + on a card to install, or open the card to inspect its starter prompts, Overview, Skills, MCP, Agents, and Rules tabs before clicking Add.

In Installed, click ⋮ beside any plugin (or open its card) to enable, disable, or uninstall it.

For a complete step-by-step walkthrough with screenshots, refer to the Marketplace guide.

Note

Cross-surface synchronization: Plugins installed in the Antigravity App are automatically updated and shown in the Antigravity CLI’s Installed tab.

Manual plugin installation
Section titled “Manual plugin installation”

You can also install custom or local plugins by placing their directories in either of the following locations:

Workspace level: Place your plugin folder in .agents/plugins/ at the root of your workspace. The plugin activates only when working in that project.
Global level: Place your plugin folder in ~/.gemini/config/plugins/. The plugin activates across all workspaces on your workstation.
Build and publish your own plugin
Section titled “Build and publish your own plugin”

A plugin is a self-contained directory defined by a plugin.json manifest (or .antigravity-plugin/plugin.json) alongside optional skills, MCP server configurations, custom agents, rules, and lifecycle hooks:

{
  "$schema": "https://antigravity.google/schemas/v1/plugin.json",
  "name": "my-first-plugin",
  "displayName": "My First Plugin",
  "version": "1.0.0",
  "description": "Starter plugin that bundles custom skills and MCP tools.",
  "logo": "assets/logo.svg",
  "suggestedPrompts": [
    "Run a readiness check on the current project"
  ]
}

Ready to create a custom plugin for your team or publish a partner integration to the Antigravity Marketplace? Continue to Build plugins for:

Quickstart: create your first plugin
plugin.json manifest reference and full JSON schema
Agent Plugins 1.0.0 and 1.1.0 specification (agent-plugins.org) — portable manifests, mcp.json, com.google.antigravity overlays, and 1.1.0 portable hooks.json (including UserPromptSubmit)
Authoring skills, MCP servers, custom agents, rules, and hooks
Plugin auth.json redirect allowlist (additionalAllowedUnauthenticatedHTTPHosts)
Adding interactive HTML views to MCP tools with MCP Apps
Validating locally (agy plugin validate) and submitting to the Marketplace
Previous
Marketplace
Next
Config paths and precedence
About Google
Google products
Privacy
Terms