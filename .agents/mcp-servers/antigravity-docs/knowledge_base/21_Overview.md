# Overview
Source URL: https://antigravity.google/docs/ide/extensions

IDE extensionsideIDE extensionsGet startedIDE extensions IDE extensions Get startedIDE extensions
Get started
IDE extensions
Overview
Copy Markdown
IDE extensions
Section titled “IDE extensions”

Antigravity IDE extensions bring Google’s agentic development platform directly into your favorite editor. Without switching your development environment, you can converse with agents in dedicated side panels, review granular inline diffs, inspect interactive plans, and execute multi-step engineering tasks natively within your daily workflow.

Supported IDEs and editors
Section titled “Supported IDEs and editors”

Antigravity integrates with editors in two ways:

Full-panel extensions (Visual Studio Code, Visual Studio, and Eclipse): Embed the Antigravity agent panel directly in your editor. Explore the Editor agent side panel and Review changes in the editor guides to get the most out of inline diffs and comments.
Agent Client Protocol (ACP) editors (JetBrains IDEs, Android Studio, Zed, and Xcode): Run Antigravity inside your editor’s native agent panel through agy acp.
Visual Studio Code
Visual Studio
Eclipse
JetBrains
Android Studio
Zed
Xcode
Visual Studio Code

Lightweight extension in the VS Code Marketplace for macOS, Linux, and Windows.

Install & VS Code Guide
Visual Studio

Official VSIX extension for Visual Studio 2026 and .NET solution architectures.

Install & Visual Studio Guide
Eclipse

Agentic workflows, multi-step task execution, and diff reviews inside Eclipse on macOS, Linux, and Windows.

Install & Eclipse Guide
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
Other editors and tools (ACP)
Section titled “Other editors and tools (ACP)”

Antigravity also works in other editors that support the Agent Client Protocol (ACP). Antigravity CLI includes an ACP server, agy acp, that these editors launch to run the agent in their own chat panel. Available features depend on the editor.

Agent Client Protocol (ACP)
Connect JetBrains IDEs, Android Studio, Zed, Xcode, and other ACP clients to Antigravity CLI (agy acp).
Working in full-panel extensions
Section titled “Working in full-panel extensions”
Editor agent side panel
Attach files, screenshots, and @terminal context, switch models, and steer agent runs from the editor side panel.
Review changes in the editor
Accept or reject inline diffs change by change and queue line comments directly from your editor.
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

For enterprise developers, Antigravity integrates directly with Gemini Enterprise, Google Workspace pay-as-you-go, and Google Cloud governance:

Open the Antigravity panel or agent view in your editor—VS Code, Visual Studio, Eclipse, IntelliJ-based IDEs, Android Studio, Zed (via agy acp), or Xcode > Settings > Intelligence—and choose your organization’s sign-in method:
Google Cloud, Google Workspace, or Cloud Identity accounts: Click Continue with Google (or Sign In).
BYOID / Workforce Identity Federation (WIF): Expand Use enterprise SSO (Workforce Identity Federation), paste your administrator’s sign-in URL or provider path into Workforce Identity Federation URL, and click Sign in with SSO.
Complete browser authentication, then choose your assigned license under Your plans on Select plan (or select Other plan options to connect a Google Cloud project and choose Global, United States, or Europe). See Enterprise authentication and Agent Client Protocol (ACP) for headless/API key configuration.
Enterprise guarantees: Review the following enterprise protections:
Data privacy: Your code, prompts, and agent transcripts are never used to train Google foundation models.
Compliance: Agent interactions on Gemini Enterprise and Google Cloud projects operate under the Google Cloud Terms of Service. Interactions on Gemini Team plans and Google Workspace pay-as-you-go operate under the Antigravity Terms of Service.
Security: For Gemini Enterprise and Google Cloud projects, Antigravity respects your organization’s IAM policies, VPC Service Controls (VPC-SC), and custom dual-region or sovereign cloud boundaries.
Gemini Enterprise documentation
Learn more about enterprise deployment, IAM role mapping, VPC Service Controls, and data residency.
Previous
Get started
Next
Visual Studio Code
About Google
Google products
Privacy
Terms