# Networking and endpoints
Source URL: https://antigravity.google/docs/business/networking

Networking and endpointsappAntigravity AppBusinessNetworking and endpoints Antigravity App BusinessAntigravity App
Business
Administration and security
Networking and endpoints
Copy Markdown
Networking and endpoints
Section titled “Networking and endpoints”

Configure regional deployment locations, corporate firewall and mutual TLS (mTLS) allowlists, and Private Service Connect (PSC) routing for Google Antigravity on Google Cloud.

Deployment scope

Multi-region data residency endpoints (us and eu) and Private Service Connect (PSC) apply to Google Cloud–managed Gemini Enterprise and Google Cloud project deployments. Gemini Team plans, Google Workspace pay-as-you-go, and Gemini Admin Console deployments run on the global endpoint today.

Regional endpoints
Section titled “Regional endpoints”

For Gemini Enterprise plans managed in the Google Cloud console, Antigravity CLI, the Antigravity App, and IDE extensions support multi-region deployment endpoints to satisfy regional data residency requirements:

Region	Location ID	Supported capabilities
Global	global	Text generation, code inference, multimodal, image generation
US (Multi-region)	us	Text generation, code inference, multimodal
EU (Multi-region)	eu	Text generation, code inference, multimodal

Note

Image generation is available only on global deployment endpoints.

For full endpoint specifications, consult the Google Cloud deployment endpoints documentation.

Network allowlists and mTLS endpoints
Section titled “Network allowlists and mTLS endpoints”

If your organization restricts outbound developer traffic using corporate firewalls, proxies, or context-aware access rules, allowlist the following endpoints over TCP port 443 for the Antigravity App, Antigravity CLI (agy), and Antigravity IDE extensions:

Service and protocol	Allowed hostnames (TCP port 443)
OAuth, SSO & BYOID / WIF Sign-In (Standard HTTPS)	accounts.google.com
oauth2.googleapis.com
auth.cloud.google (BYOID/WIF)
sts.googleapis.com (BYOID/WIF)
antigravity.google
AI Developer Tools Orchestration — Global, US, EU (Standard HTTPS)	businessaicode.googleapis.com
businessaicode.us.rep.googleapis.com
businessaicode.eu.rep.googleapis.com
AI Developer Tools Orchestration (Mutual TLS)	businessaicode.mtls.googleapis.com
Gemini Platform API — Global, US, EU (Standard HTTPS)	aiplatform.googleapis.com
*-aiplatform.googleapis.com
aiplatform.us.rep.googleapis.com
aiplatform.eu.rep.googleapis.com
Gemini Platform API (Mutual TLS)	aiplatform.mtls.googleapis.com
Discovery Engine — Global, US, EU (Standard HTTPS)	discoveryengine.googleapis.com
us-discoveryengine.googleapis.com
eu-discoveryengine.googleapis.com
Discovery Engine — Global, US, EU (Mutual TLS)	discoveryengine.mtls.googleapis.com
us-discoveryengine.mtls.googleapis.com
eu-discoveryengine.mtls.googleapis.com
Client Services, Settings & Project Discovery (Standard HTTPS)	cloudcode-pa.googleapis.com
cloudresourcemanager.googleapis.com
www.googleapis.com
App and CLI updates and installers (Standard HTTPS)	antigravity-hub-auto-updater-974169037036.us-central1.run.app
antigravity-cli-auto-updater-974169037036.us-central1.run.app
storage.googleapis.com (path /antigravity-public/)

Note

Global endpoints required across all regions: Even when using the us or eu multi-region location, the client connects to the global endpoints (businessaicode.googleapis.com and cloudcode-pa.googleapis.com) during sign-in to discover assigned licenses and load the model catalog before routing inference traffic to *.<location>.rep.googleapis.com. Ensure both global endpoints remain reachable for all regions.

Note

Update endpoints: The Antigravity App checks for updates at antigravity-hub-auto-updater-974169037036.us-central1.run.app, and the CLI updates and installs from antigravity-cli-auto-updater-974169037036.us-central1.run.app. Both download release files from storage.googleapis.com/antigravity-public/. If these are blocked, agy update fails with a connection error, and the App stops updating without showing an error.

Prevent sign-in with personal Google Accounts
Section titled “Prevent sign-in with personal Google Accounts”

Do not block these domains for Gemini Team plans or Workspace pay-as-you-go

Blocking daily-cloudcode-pa.googleapis.com and aicode.googleapis.com also blocks Gemini Team plans and Google Workspace pay-as-you-go plans (in addition to personal Google Accounts), because those plans run under the Antigravity Terms of Service and use the same endpoints. Only apply this block if your organization exclusively uses Gemini Enterprise or Google Cloud project billing under the Google Cloud Terms of Service.

For Gemini Enterprise and Google Cloud project deployments (governed by the Google Cloud Terms of Service), Antigravity routes personal consumer plan sessions and Gemini Enterprise or Google Cloud project sessions to separate API domains. To prevent users on your corporate network or managed workstations from using personal Google Accounts or consumer plans, block outbound access to the consumer endpoints at your DNS filter, corporate firewall, or proxy—while keeping cloudcode-pa.googleapis.com and the enterprise endpoints above allowed:

daily-cloudcode-pa.googleapis.com
aicode.googleapis.com

Because this block operates at the domain (DNS or TLS SNI) level, it doesn’t require a Layer 7 SSL-intercepting web proxy. For organizations routing traffic through an enterprise proxy or gateway, see Configure an enterprise gateway for Antigravity in the Google Cloud documentation.

Private Service Connect (PSC) for regional endpoints
Section titled “Private Service Connect (PSC) for regional endpoints”

When you select the us or eu location, Antigravity connects to multi-regional endpoints (*.<location>.rep.googleapis.com), such as businessaicode.us.rep.googleapis.com and aiplatform.us.rep.googleapis.com.

Global Private Google Access VIPs (private.googleapis.com and restricted.googleapis.com) and global Private Service Connect (PSC) endpoints serve a single-level wildcard TLS certificate for *.googleapis.com that does not match multi-level *.<location>.rep.googleapis.com subdomains. If your network routes Google APIs privately through PSC, Private Google Access, or VPC Service Controls in the us or eu locations, complete the following steps:

Create a PSC regional endpoint: Configure a Private Service Connect regional endpoint in your VPC for each multi-regional API you use in your selected region (businessaicode.<location>.rep.googleapis.com, and aiplatform.<location>.rep.googleapis.com when using pay-as-you-go billing or Application Default Credentials).
Configure a private Cloud DNS zone: Create a private Cloud DNS zone for each regional hostname (for example, businessaicode.us.rep.googleapis.com.) with an A record pointing to the reserved internal regional PSC IP address.
Keep global endpoints routed through your global endpoint: Route businessaicode.googleapis.com and cloudcode-pa.googleapis.com through your global PSC endpoint or Private Google Access configuration so initial license discovery and model catalog requests succeed.
Related pages
Section titled “Related pages”
Admin controls and security
Configure VPC Service Controls (VPC-SC), audit logging, and human-in-the-loop tool permissions.
Troubleshooting
Resolve regional x509 TLS certificate mismatches and connection errors.
Previous
Models and hybrid execution
Next
Troubleshooting
About Google
Google products
Privacy
Terms