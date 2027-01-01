# MCP servers
Source URL: https://antigravity.google/docs/mcp

MCPappAntigravity AppFeaturesMCP Antigravity App FeaturesAntigravity AppAntigravity CLIIDE extensionsAntigravity IDE
Features
Extend
MCP servers
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
IDE
Model Context Protocol (MCP)
Section titled “Model Context Protocol (MCP)”
What is MCP?
Section titled “What is MCP?”

The Model Context Protocol (MCP) is an open standard that connects Antigravity directly to local tools, databases, and remote APIs so the agent can query live context and run actions beyond your workspace. Use MCP to inspect database schemas (such as Supabase, Cloud SQL, or AlloyDB), pull deployment logs (such as Netlify or Heroku), create issues or search docs (such as Linear, Notion, and GitHub), or render interactive UIs with MCP Apps in the Antigravity App (non-UI surfaces like Antigravity CLI receive plain-text tool output).

Connect your first MCP server
Section titled “Connect your first MCP server”

Choose your Antigravity surface to install a pre-configured server or connect a custom one:

Antigravity App
App
Antigravity CLI
CLI
Antigravity IDE
IDE
Antigravity App
Install from the catalog
Section titled “Install from the catalog”
Open Plugins > Installed, scroll to MCP Servers, and click Add MCP Server (+).
Search for a server and click Add.
Add a custom remote server
Section titled “Add a custom remote server”
Under MCP Servers, click Add MCP Server (+) and then click + Custom next to the search field.
Enter the server’s https:// endpoint in Server URL and click Continue.
Confirm the Name (saved as the server ID in ~/.gemini/config/mcp_config.json) and configure optional OAuth or headers.
Click Add. If the server requires OAuth, click Authenticate next to it and follow Authenticate a server.

Optional settings in the Add custom MCP server dialog:

OAuth client: Leave on Automatic for most servers (supports Dynamic Client Registration, Client ID Metadata Documents, and servers without OAuth). Choose Your own OAuth client only to enter a custom Client ID and optional Client secret with https://antigravity.google/oauth-callback registered as the redirect URI.
Other options: Click + Add extra header to attach custom HTTP headers such as an API key or bearer token.

To add local stdio servers or edit JSON directly, click Copy Config File Path in the MCP Servers header to open ~/.gemini/config/mcp_config.json (see MCP configuration structure). Click More actions (⋮) next to any server to Restart, Disable, or Delete it. Repository-level mcp_config.json files stay blocked in Restricted Mode until you trust the workspace (Workspace trust).

Note

Knowledge Work layout: The Installed tab shows Plugins only and hides MCP Servers (configured tools still run in the background). Switch Settings > General > Interface Layout to Software Engineering to view, add, or authenticate custom MCP servers, or use /mcp in Antigravity CLI.
Marketplace plugins: Official Marketplace plugins (such as Google Drive or Gmail) manage sign-in under Plugins > Installed, not under MCP Servers or mcp_config.json.
Supported MCP servers
Section titled “Supported MCP servers”

Install popular MCP servers across databases, developer tools, CI/CD, design, security, cloud, and productivity services through Antigravity Marketplace plugins. Each plugin bundles a pre-configured MCP server alongside companion skills and setup prompts, and syncs automatically between the Antigravity App and Antigravity CLI:

Open Marketplace in Antigravity
Browse all Marketplace plugins
Example: connect Firebase
Section titled “Example: connect Firebase”

The official Firebase plugin bundles the Firebase MCP server and companion skills so Antigravity can inspect Firebase projects, Firestore data, security rules, Authentication users, and Crashlytics issues alongside your local code.

Install the Firebase plugin from the Marketplace in the Antigravity App or copy its CLI command below:

Open in Antigravity
agy plugin install firebase

After connecting, ask the agent to audit live configuration against your repository:

Inspect the active Firebase project's Firestore security rules and flag any collection that allows unauthenticated writes.
Open in App
MCP configuration structure
Section titled “MCP configuration structure”

Across Antigravity App, Antigravity IDE, Antigravity CLI, and plugins (<plugin-root>/mcp_config.json), mcp_config.json uses a root mcpServers map keyed by unique server identifiers:

{
  "mcpServers": {
    "sqlite-explorer": {
      "command": "node",
      "args": ["/usr/local/bin/sqlite-mcp-server.js"],
      "env": {
        "SQLITE_DB_PATH": "/var/data/app.db"
      }
    },
    "my-remote-server": {
      "serverUrl": "https://api.example.com/mcp/",
      "headers": {
        "Authorization": "Bearer YOUR_API_TOKEN"
      }
    }
  }
}
MCP configuration properties
Section titled “MCP configuration properties”

Each entry under mcpServers must specify one transport property—command for a local stdio server or serverUrl for a remote Streamable HTTP server—and accepts these optional properties:

Property	Type	Default	Description
command	string	Required for stdio	Executable path or command name that launches a local stdio MCP server process.
serverUrl	string	Required for remote	Endpoint URL of a remote Streamable HTTP MCP server (url also works).
args	string[]	[]	Command-line arguments passed to command (stdio transport only).
env	object	{}	Key-value map of environment variables injected into the local stdio server process.
cwd	string	—	Working directory for spawning a local stdio server process.
headers	object	{}	Custom HTTP request headers sent with remote serverUrl requests (such as Authorization or API keys).
authProviderType	string	—	Built-in authentication provider. Set to "google_credentials" to attach Google Application Default Credentials (ADC).
oauth	object	—	Manual OAuth 2.0 client credentials (clientId and optional clientSecret) for remote servers without Client ID Metadata Documents (CIMD) or Dynamic Client Registration (DCR).
disabled	boolean	false	When true, suspends the server connection without removing its configuration from mcp_config.json.
enabledTools	string[]	—	Allowlist of tool names exposed from this server. When set, all other tools on the server stay hidden.
disabledTools	string[]	[]	Denylist of tool names withheld from the agent.
tools	object	—	Per-tool settings keyed by tool name (tools.<toolName>). eager (boolean) registers the tool upfront instead of lazily (Tool loading). background ("off" or "always") runs calls in the foreground ("off") or as background tasks ("always").
timeoutSeconds	integer	180 per tool call, 300 to connect	Timeout, in seconds, for connecting and listing tools, and for each tool call. A negative value such as -1 turns both off (MCP server timeouts).
MCP server timeouts
Section titled “MCP server timeouts”

By default, Antigravity waits up to 5 minutes (300 seconds) to connect and list tools, and up to 3 minutes (180 seconds) per tool call. Longer tool calls fail with an error naming the server and limit:

MCP tool call to server "sqlite-explorer" timed out after 3m0s

To adjust timeouts for a server, set timeoutSeconds in its entry:

Positive integer: Replaces both the connection and per-tool-call limits (for example, 600 allows up to 10 minutes).
Negative integer (such as -1): Disables both limits.
0 or unset: Keeps the defaults.

Because timeoutSeconds applies to startup as well as tool calls, avoid setting a value too small for slow-starting servers:

{
  "mcpServers": {
    "sqlite-explorer": {
      "command": "node",
      "args": ["/usr/local/bin/sqlite-mcp-server.js"],
      "timeoutSeconds": 600
    }
  }
}

Antigravity SDK

In Python applications built with the Antigravity SDK, pass mcp_servers=[...] on LocalAgentConfig (or other AgentConfig subclasses) using McpStdioServer for local stdio servers or McpStreamableHttpServer for remote Streamable HTTP servers. The SDK runs MCP tools in the same pipeline as built-in tools and Python functions and doesn’t auto-load ~/.gemini/config/mcp_config.json or .agents/mcp_config.json. See the Antigravity SDK MCP guide for options, tool filtering, and policy rules.

MCP authentication
Section titled “MCP authentication”

Remote MCP servers authenticate with OAuth 2.0, Google Application Default Credentials, or custom HTTP headers.

OAuth
Section titled “OAuth”

Antigravity handles OAuth 2.0 with PKCE automatically for remote servers that support Dynamic Client Registration (DCR) or Client ID Metadata Documents (CIMD)—no extra oauth block is required in mcp_config.json:

{
  "mcpServers": {
    "oauth-server": {
      "serverUrl": "https://api.example.com/mcp/"
    }
  }
}

For server-side redirect URIs, Dynamic Client Registration, and Client ID Metadata Documents (CIMD), see the MCP server authoring guide.

Authenticate a server
Section titled “Authenticate a server”

In the Antigravity App, open Plugins > Installed. (If you use the Knowledge Work interface layout, switch Settings > General > Interface Layout to Software Engineering to show MCP Servers.)

Under MCP Servers, click Authenticate next to the server.

Complete sign-in in your browser and copy the authorization code.

Paste the code into Enter authorization code and click Submit.

After authentication succeeds, the server reconnects automatically:

In Antigravity CLI, run /mcp, select the server marked [Auth Needed], press ENTER, and choose Authenticate to open the browser flow and paste the authorization code in your terminal.

Access tokens are stored in ~/.gemini/antigravity/mcp_oauth_tokens.json. Antigravity refreshes expired tokens automatically and removes invalid tokens.

Manual client credentials
Section titled “Manual client credentials”

If a remote server requires your own OAuth client ID (configured in Add custom MCP server > Your own OAuth client or directly in mcp_config.json), add an oauth object:

{
  "mcpServers": {
    "oauth-server": {
      "serverUrl": "https://api.example.com/mcp/",
      "oauth": {
        "clientId": "your-client-id",
        "clientSecret": "your-client-secret"
      }
    }
  }
}

Register the matching redirect URI on your OAuth client (register both if the server also runs with Remote Agents):

# Antigravity App, Antigravity CLI, and Antigravity IDE
https://antigravity.google/oauth-callback

# Antigravity Remote Agents (antigravity.google.com)
https://antigravity.google.com/oauth/callback
Google credentials
Section titled “Google credentials”

To authenticate against a Google-hosted MCP endpoint with Application Default Credentials (ADC), set authProviderType to "google_credentials":

{
  "mcpServers": {
    "my-gcp-service": {
      "serverUrl": "https://example.googleapis.com/mcp/",
      "authProviderType": "google_credentials"
    }
  }
}

Configure local ADC and set your quota project before connecting:

gcloud auth application-default login
gcloud auth application-default set-quota-project {QUOTA_PROJECT}

To protect your credentials, Antigravity attaches Google ADC only when serverUrl points to a trusted Google domain (such as *.googleapis.com or *.google.com), localhost, or a local unix:// socket.

Custom headers
Section titled “Custom headers”

To send static API keys or bearer tokens to a remote server, add them to headers:

{
  "mcpServers": {
    "my-remote-server": {
      "serverUrl": "https://api.example.com/mcp/",
      "headers": {
        "Authorization": "Bearer YOUR_API_TOKEN"
      }
    }
  }
}
MCP permissions and access control
Section titled “MCP permissions and access control”

Antigravity’s permissions system controls MCP tool and resource execution. Unconfigured MCP tools run in Ask mode and prompt for approval before running. Match tools in your permission rules with these patterns:

Pattern	Scope
mcp(server/tool)	Matches one specific tool on one server.
mcp(server/*)	Matches every tool on the specified server.
mcp(*)	Global wildcard matching any MCP tool across all connected servers.
Tool loading: lazy vs. eager
Section titled “Tool loading: lazy vs. eager”

MCP servers can expose dozens of tools with large JSON schemas. Sending every schema on every model turn increases token usage and latency, so Antigravity supports lazy (default) and eager tool loading.

Lazy loading (default)
Section titled “Lazy loading (default)”

All enabled MCP tools load lazily unless marked eager:

Schema caching on disk: When a server connects, Antigravity writes each tool’s schema (name, description, and parameters) to <app-data-dir>/mcp/<serverName>/<toolName>.json (~/.gemini/antigravity/mcp/<serverName>/ in Antigravity App and Antigravity IDE, or ~/.gemini/antigravity-cli/mcp/<serverName>/ in Antigravity CLI), plus an optional instructions.md if provided during initialization.
Compact system prompt: Antigravity passes <app-data-dir>/mcp/<serverName> in the system prompt and lists tool names under Eager and Lazy instead of full schemas.
On-demand invocation: When the agent needs a lazy tool, it reads <toolName>.json for parameters and calls the built-in call_mcp_tool tool with ServerName, ToolName, and Arguments.
Eager loading
Section titled “Eager loading”

Setting "eager": true on an enabled tool registers its full description and parameter schema upfront as mcp_<serverName>_<toolName> (listed under Eager in the system prompt):

Direct single-turn call: The agent invokes mcp_<serverName>_<toolName> directly without reading a schema file or calling call_mcp_tool.
Higher token cost: Reserve eager loading for frequently used tools where skipping a schema read outweighs sending the full declaration on every turn.

Note

If Antigravity can’t write a server’s tool schema files to disk during initialization, it falls back to eager loading for all enabled tools on that server.

Configure eager tools
Section titled “Configure eager tools”

Add a tools map to a server entry in mcp_config.json and set "eager": true for each tool you want pre-registered:

{
  "mcpServers": {
    "sqlite-explorer": {
      "command": "node",
      "args": ["/usr/local/bin/sqlite-mcp-server.js"],
      "env": {
        "SQLITE_DB_PATH": "/var/data/app.db"
      },
      "tools": {
        "read_query": {
          "eager": true
        },
        "list_tables": {
          "eager": true
        }
      }
    }
  }
}

Unlisted enabled tools remain lazy-loaded. Eager loading applies after enabledTools and disabledTools filtering—a tool with "eager": true that is in disabledTools or absent from a non-empty enabledTools list stays hidden.

Next steps
Section titled “Next steps”
Build MCP servers: Build local stdio or remote Streamable HTTP MCP servers with OAuth (DCR and CIMD).
MCP Apps: Attach interactive HTML views to MCP tools in the Antigravity App.
Build with Google: Enable curated Google ecosystem bundles that combine skills and MCP servers.
How AI agents work: See how MCP tool calls fit into the agent loop alongside built-in tools and swarms.
Previous
Sidecars
Next
MCP Apps (interactive UI)
About Google
Google products
Privacy
Terms