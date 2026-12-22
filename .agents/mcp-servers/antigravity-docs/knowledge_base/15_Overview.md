# Overview
Source URL: https://antigravity.google/docs/ide/extensions

IDE extensionsideIDE ExtensionsGet StartedIDE extensions IDE Extensions Get StartedIDE Extensions
Get Started
IDE extensions
Overview
Markdown
IDE extensions
Section titled “IDE extensions”

Antigravity IDE extensions bring Google’s agentic development platform directly into your favorite editor. Without switching your development environment, you can converse with agents in dedicated side panels, review granular inline diffs, inspect interactive plans, and execute multi-step engineering tasks natively within your daily workflow.

Supported IDEs and editors
Section titled “Supported IDEs and editors”
Visual Studio Code
Visual Studio
JetBrains
Android Studio
Zed
Xcode
Eclipse
Visual Studio Code

Lightweight extension in the VS Code Marketplace for macOS, Linux, and Windows.

Install & VS Code Guide
Visual Studio

Official VSIX extension for Visual Studio 2026 and .NET solution architectures.

Install & Visual Studio Guide
JetBrains

One-click installation for IntelliJ IDEA, PyCharm, WebStorm, GoLand, CLion, Rider, and more.

Install & JetBrains Guide
Android Studio

Agentic coding with Google Antigravity inside the Android Studio Agent tool window via the ACP Registry.

Install & Android Studio Guide
Zed

High-performance, native agentic editing in the Zed editor.

Install & Zed Guide
Xcode

Native agentic development inside Xcode for macOS, iOS, iPadOS, watchOS, and visionOS.

Install & Xcode Guide
Eclipse

Agentic workflows, multi-step task execution, and diff reviews inside Eclipse on macOS, Linux, and Windows.

Install & Eclipse Guide
Other editors and tools (ACP)
Section titled “Other editors and tools (ACP)”

Antigravity also works in other editors that support the Agent Client Protocol (ACP). Antigravity CLI includes an ACP server, agy acp, that these editors launch to run the agent in their own chat panel. Available features depend on the editor.

Other editors (ACP)
Connect VS Code, Zed, JetBrains IDEs, Android Studio, Xcode, and other ACP clients to Antigravity CLI.
Authentication and licensing
Section titled “Authentication and licensing”

Antigravity uses a unified authentication system across all IDE extensions, the Antigravity CLI, and the Antigravity App (desktop). Your sign-in determines your model entitlements, quota limits, and data privacy policies.

Individual developers
Section titled “Individual developers”

If you are an individual developer, you can sign in with any personal Google Account:

Click the Antigravity icon in your editor’s activity bar or tool window and click Sign In.
Complete authentication in your default web browser.
Your session automatically connects to your account to use your plan’s model credits and rate limits (including the free tier).
Antigravity pricing and plans
Explore available plans, credit limits, and developer pricing.
Enterprise teams and organizations
Section titled “Enterprise teams and organizations”

For enterprise developers, Antigravity integrates directly with Gemini Enterprise and Google Cloud governance (currently in Preview for Android Studio):

In VS Code, Visual Studio, or Eclipse, open the Antigravity panel and select Use Business Account. (For IntelliJ-based IDEs, Zed, and Xcode, configure your authentication method in JSON settings instead — see Agent configuration.)
Under Business Account Sign In, choose your organization’s sign-in method:
Standard Google Cloud, Google Workspace, or Cloud Identity accounts: Click Continue with Google Cloud.
BYOID / Workforce Identity Federation (WIF): Skip Continue with Google Cloud, expand Use Advanced SSO Config, paste your administrator’s provider resource name into WIF Config, and click Sign In with SSO.
Complete browser authentication, then select your billing model and license (or target Google Cloud Project and Region when prompted).
Enterprise guarantees: Review the following enterprise protections:
Data privacy: Your code, prompts, and agent transcripts are never used to train Google foundation models.
Compliance: All agent interactions operate under the enterprise-grade Google Cloud Terms of Service.
Security: Respects your organization’s IAM policies, VPC Service Controls (VPC-SC), and custom dual-region or sovereign cloud boundaries.
Gemini Enterprise documentation
Learn more about enterprise deployment, IAM role mapping, VPC Service Controls, and data residency.
Previous
Build with Google
Next
Visual Studio Code
About Google
Google Products
Privacy
Terms