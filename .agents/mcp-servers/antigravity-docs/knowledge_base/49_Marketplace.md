# Marketplace
Source URL: https://antigravity.google/docs/marketplace

MarketplaceappAntigravity AppFeaturesMarketplace Antigravity App FeaturesAntigravity AppAntigravity MobileAntigravity CLIWebIDE extensionsAntigravity IDE
Features
Extend
Marketplace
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
Marketplace
Section titled “Marketplace”

The Marketplace lets you discover, install, and manage curated Google and partner plugins that extend your agent with reusable skills, MCP servers, rules, lifecycle hooks, and subagents. Jump straight to the plugin catalog below to open any plugin directly in the Antigravity App or copy its CLI install command.

Note

Cross-surface synchronization: Plugins installed in the Antigravity App are automatically updated and displayed in the Antigravity CLI’s Installed tab.

Antigravity App
App
Antigravity Mobile
Mobile
Antigravity CLI
CLI
Antigravity App
Browse and install plugins
Section titled “Browse and install plugins”

Open Plugins > Marketplace (labeled Customizations in earlier 2.x releases) directly in the Antigravity App, or follow the steps below:

Open Marketplace in Antigravity
Browse plugin catalog

To browse and install Marketplace plugins manually in the Antigravity App:

In the left sidebar, click the Plugins tab (below Automations):

Click the Marketplace tab to view available plugins:

Click any plugin card to inspect its details and bundled capabilities:

Click Add to install the plugin. You can also click + next to a plugin in the Marketplace list to install it without opening its details.

Configure plugin credentials (API keys and OAuth)
Section titled “Configure plugin credentials (API keys and OAuth)”

Some plugins connect to external services that require authentication before their MCP tools can run:

API tokens and configuration variables: If a plugin requires an API key, token, or workspace URL, toggling the plugin on in Plugins > Installed opens a setup dialog prompting for each variable (with a direct link to generate or look up your token).
OAuth sign-in: If a plugin uses OAuth 2.0, Antigravity opens your browser to complete sign-in when the plugin’s tools connect. Plugins waiting for authentication show a Sign in required badge under Plugins > Installed—open the plugin’s detail page to sign in or manage connected accounts.
Manage installed plugins
Section titled “Manage installed plugins”

To inspect, toggle, or uninstall existing plugins:

On the Plugins page, click the Installed tab:

Click the ⋮ menu beside any installed plugin (or open the plugin card) to enable, disable, or configure it. If a disabled plugin requires setup—such as MCP configuration variables or a sidecar permission review—Antigravity prompts you before enabling it.

Select Uninstall from the ⋮ menu (or on the plugin detail page) to remove a plugin.

Any plugins you install in the Antigravity App automatically sync and appear in the Antigravity CLI’s Installed tab.

Open plugins with deep links
Section titled “Open plugins with deep links”

The Antigravity App handles antigravity:// Marketplace links so you can open the catalog or a specific plugin’s detail page in a single click when signed in:

Marketplace home: antigravity://customizations/marketplaces
Google plugin: antigravity://plugin/<plugin-name> (or antigravity://customizations/marketplaces/antigravity-plugins-official/plugins/<plugin-name>)
Partner plugin: antigravity://customizations/marketplaces/antigravity-plugins-partners/plugins/<plugin-name> (or antigravity://plugin/<plugin-name>?marketplace=antigravity-plugins-partners)

If a link names a plugin ID that isn’t found in the catalog, the Antigravity App opens the Marketplace browse tab instead. If you publish plugins and want to embed an Open in Antigravity link in your documentation or README, see Share deep links to your plugin.

Browse Marketplace plugins
Section titled “Browse Marketplace plugins”

Filter curated Google (antigravity-plugins-official) and partner (antigravity-plugins-partners) plugins by publisher, shelf, or keyword. Click Open in Antigravity on any card to open its detail page in the Antigravity App (if the app isn’t installed yet, the button offers a direct download link), or click Copy CLI to copy its agy plugin install command.

All
Google
Partners
All shelves
Build with Google
Google Workspace
Science
Dev Tools
Productivity
Cloud & Hosting
Design & Media
Business
Featured plugins
Chrome DevTools
Google
Build with Google

Reliable automation, in-depth debugging, and performance analysis in Chrome using Chrome DevTools and Puppeteer

Open in Antigravity
Copy CLI
Guide
Dart and Flutter
Google
Build with Google

Official plugin for Dart and Flutter that installs Flutter/Dart Skills, Rules, Custom Agents, and Dart MCP server for building natively compiled, visually stunning applications for mobile, web, des…

Open in Antigravity
Copy CLI
Guide
Firebase
Google
Build with Google

Prototype, build & run modern apps that users love with Firebase's backend, AI, and operational infrastructure.

Open in Antigravity
Copy CLI
Guide
Gemini API
Google
Build with Google

Build applications and shell workflows with the Gemini Interactions API, Decisions API, Live API, Embeddings and File Search RAG, Genie 4 interactive worlds, and Gemini API CLI, including text, ima…

Open in Antigravity
Copy CLI
Guide
Google Docs
Google
Google Workspace

Read, draft, and edit docs.

Open in Antigravity
Copy CLI
Science Overview
Google
Science

Antigravity for science highlights, and an overview of the main science plugins.

Open in Antigravity
Copy CLI
Guide
Datadog
Partner
Developer Tools

Use Datadog directly in Antigravity through a preconfigured Datadog MCP server. Query logs, metrics, traces, dashboards, and more through natural conversation.

Open in Antigravity
Copy CLI
Docs
Figma
Partner
Design, Creative & Media

Turn Figma designs into production code, map components with Code Connect, and create or edit Figma files in Antigravity.

Open in Antigravity
Copy CLI
Docs
Linear
Partner
Productivity & Project Management

The product development system for teams and agents. Manage issues, projects, and documents across your Linear workspace from Antigravity.

Open in Antigravity
Copy CLI
Docs
Notion
Partner
Productivity & Project Management

Connect Antigravity to your Notion workspace with the Notion MCP server, plus skills for research, documentation, meeting prep, specs, trackers, and project updates.

Open in Antigravity
Copy CLI
Docs
Stripe
Partner
Business

Accept payments and grow your business.

Open in Antigravity
Copy CLI
Docs
Vercel
Partner
Cloud Hosting & Deployment

Build and deploy web apps and AI agents on Vercel with skills for Next.js, AI SDK, and cloud services, plus the official Vercel MCP server.

Open in Antigravity
Copy CLI
Docs
Show all plugins
Using installed plugins
Section titled “Using installed plugins”

Once a plugin is installed and enabled, its bundled capabilities are available in your workspace automatically:

Component	How to use it in your workflow
Starter prompts	In the Antigravity App (Plugins > Installed), open a plugin’s detail view and click any suggested prompt chip to start a guided task immediately.
Skills	Ask for a task in natural language—Antigravity loads relevant plugin skills on demand using progressive disclosure—or invoke a skill explicitly in chat with /<skill-name>.
MCP servers	Ask the agent to query or act on the connected service (such as Jira, Figma, Datadog, Stripe, or Firebase). Bundled MCP tools (namespaced as <plugin-name>_<server-name>) are available automatically while the plugin is enabled.
Custom agents & subagents	The main agent delegates specialized tasks (such as security reviews or accessibility audits) to bundled subagents automatically. You can also run a plugin’s custom agent directly as your primary session agent via the agent selector in the App, /agents in the CLI, or agy --agent <agent-name> from your terminal (run agy agents to list all available agents).
Rules & Hooks	Run automatically in the background while the plugin is enabled—enforcing coding conventions, SDK standards, and pre- or post-tool policy checks without manual invocation.
Next steps
Section titled “Next steps”

Explore related documentation and guides:

Plugins: Learn how to configure, use, and manage installed plugins across the Antigravity App, Antigravity CLI, and Antigravity IDE.
Build plugins: Author plugin.json manifests, bundle skills, MCP servers, custom agents, rules, and hooks, and validate your plugin locally with agy plugin validate.
Get your plugin in the marketplace: Fill out this interest form to submit your validated plugin to the Antigravity Marketplace.
Build with Google: Explore curated Google plugins for Firebase, Android, Flutter, Chrome DevTools, BigQuery, and more.
CLI reference: View all slash commands and keyboard shortcuts in the Antigravity CLI.
Previous
MCP Apps (interactive UI)
Next
Plugins
About Google
Google products
Privacy
Terms