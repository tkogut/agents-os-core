# SDK
Source URL: https://antigravity.google/docs/sdk/overview

Antigravity SDK overviewsdkAntigravity SDKAntigravity SDKAntigravity SDK overview Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Overview
Copy Markdown
Antigravity SDK overview
Section titled “Antigravity SDK overview”

The Google Antigravity SDK (google-antigravity) is an open-source Python library for embedding the Antigravity agent loop directly in your applications, developer tools, and evaluation pipelines. It pairs an async Python API with a stateful runtime harness that manages tool execution, workspace access, context compaction, safety policies, and multi-agent delegation across Gemini and local models.

Package	Runtime	License	Release status
google-antigravity on PyPI (v0.1.24)	Python 3.10+ (macOS, Linux, Windows wheels)	Apache-2.0	Alpha (0.1.x)

Looking for the managed cloud API?

The Python SDK runs the Antigravity agent harness as a local process under your application’s control. If you need a managed cloud REST or gRPC endpoint instead, see the Gemini API Antigravity Agent documentation.

Run your first agent
Section titled “Run your first agent”

Install the wheel from PyPI (which bundles the compiled localharness runtime), export a Gemini API key, and start an Agent session:

pip install google-antigravity
export GEMINI_API_KEY="your_api_key_here"

On Windows PowerShell, run $env:GEMINI_API_KEY = "your_api_key_here".

import asyncio
from google.antigravity import Agent, LocalAgentConfig


async def main() -> None:
    async with Agent(LocalAgentConfig()) as agent:
        response = await agent.chat("Summarize README.md in three bullets.")
        print(await response.text())


asyncio.run(main())

Follow the Quickstart to set up streaming, multi-turn conversations, workspace permissions, and the interactive terminal loop, or go straight to Authentication to connect to Gemini Enterprise Agent Platform (formerly Vertex AI) or Local models.

Three-layer architecture
Section titled “Three-layer architecture”

The SDK organizes its public surface into three layers so you can start with a single context manager and drop down only when you need custom session or transport control:

Your Python app (tools, hooks, policies, triggers)
  |
  v
Layer 1: Agent               Async lifecycle, runner wiring, safety defaults
  |
  v
Layer 2: Conversation        ChatResponse streams, Step history, usage, runners
  |
  v
Layer 3: Connection          ConnectionStrategy <-> localharness (Go binary)
                             over local WebSocket (JSON-serialized protobuf)
Layer	Role	Key classes
Layer 1: Simplified	High-level entry point that validates safety policies, wires custom tools, hooks, and triggers, and owns the async session lifecycle.	Agent
Layer 2: Session	Stateful conversation interface that tracks Step trajectories, token usage, compaction events, and independent streaming cursors.	Conversation, ChatResponse, Step, ToolCall, ToolResult, AgentConfig, HookRunner, ToolRunner, TriggerRunner
Layer 3: Adapter	Transport and backend abstraction that launches the bundled Go localharness binary, exchanges JSON-serialized protobuf events over a local WebSocket, and routes model inference to Gemini, on-device LiteRT, or local OpenAI-compatible servers.	Connection, ConnectionStrategy, LocalConnection, LocalConnectionStrategy

All configuration subclasses (LocalAgentConfig, LiteRTAgentConfig, and LocalOpenAIAgentConfig) work with the same Agent class and automatically select the matching ConnectionStrategy when the session starts.

Install the SDK skill for coding agents
Section titled “Install the SDK skill for coding agents”

The SDK repository ships an official google-antigravity-sdk skill (see skills/README.md) with API references and runnable patterns that AI coding agents (including the Antigravity App and Antigravity CLI) can load while helping you write SDK code:

# Install with the skills CLI
npx skills add Google-Antigravity/antigravity-sdk-python --skill google-antigravity-sdk --global

# Or install with the Context7 skills CLI
npx ctx7 skills install /Google-Antigravity/antigravity-sdk-python google-antigravity-sdk

Note

Setting vertex=True (or GOOGLE_GENAI_USE_VERTEXAI=True) configures the SDK to route requests through the Gemini Platform API (aiplatform.googleapis.com) using Google Cloud credentials.

Explore the SDK documentation
Section titled “Explore the SDK documentation”
Start here
Section titled “Start here”

Install the SDK, authenticate against cloud or on-device backends, and configure models, reasoning effort, and presets.

SETUP
Quickstart

Install google-antigravity, run multi-turn and streaming chats, configure workspaces, and launch an interactive REPL.

AUTH
Authentication

Authenticate with Gemini API keys, Gemini Enterprise Express or Standard ADC, custom gateways, or offline local models.

CONFIG
Models and configuration

Configure ModelTarget routing, ThinkingLevel, ServiceTier, retries, .lightweight() and .eval() presets, and LocalAgentConfig.

ON-DEVICE
Local models

Run agents offline with Gemma 4 and LiteRT (including on-device vision and KV prefix caching) or Ollama, LM Studio, and vLLM.

Work with agents
Section titled “Work with agents”

Shape agent behavior, stream real-time output and multimodal content, validate structured responses, and persist long-running sessions.

BEHAVIOR
Personas and instructions

Customize system instructions with templated or replacement prompts, select AgentBehavior modes, and invoke slash commands.

I/O
Streaming and multimodal

Stream tokens, thoughts, tool calls, and chunks, attach images, documents, audio, and video, and cancel in-flight turns.

SCHEMAS
Structured output

Constrain final responses with Pydantic models or JSON Schema through response_schema and retrieve validated payloads.

STATE
Sessions and context

Inspect Conversation trajectories, persist and resume sessions, tune CompactionConfig thresholds, and enforce BudgetConfig limits.

Extend
Section titled “Extend”

Connect built-in and custom Python tools, reusable skills, MCP servers, specialized subagents, multi-agent workflows, and event-driven hooks.

TOOLS
Tools and skills

Select BuiltinTools groups, register sync or async Python tools with ToolContext, and load SKILL.md or InlineSkill definitions.

PROTOCOL
MCP

Attach stdio and Streamable HTTP Model Context Protocol servers with tool filtering, eager or lazy loading, and scoped policies.

AGENTS
Subagents

Delegate subtasks with dynamic self-cloning or static SubagentConfig definitions with isolated tools, models, and skills.

BETA
Workflows

Orchestrate deterministic multi-agent pipelines, parallel fan-out, and programmatic tool calls with beta.workflows.

EVENTS
Lifecycle hooks and triggers

Intercept session, turn, tool, interaction, compaction, and stop events, and push proactive messages from background triggers.

Security and operations
Section titled “Security and operations”

Enforce deterministic runtime boundaries, trace agent execution with OpenTelemetry, run reproducible evaluations, and handle errors.

SECURITY
Policies and sandboxing

Control tool execution with allow, deny, ask_user, workspace_only, and auto policies plus OS-level command sandboxing.

OPERATIONS
Observability, evals, and errors

Track UsageMetadata, export OpenTelemetry spans, standardize benchmarks with .eval(), and handle SDK exceptions.

Reference
Section titled “Reference”

Look up public exports, signatures, and runnable end-to-end sample scripts.

REFERENCE
API reference

Consolidated index of top-level and submodule exports, classes, functions, enums, exceptions, and environment variables.

SAMPLES
Examples

Catalog of runnable getting-started scripts and deep-dive applications in the official Python SDK repository.

Additional resources
Section titled “Additional resources”
GitHub repository: Browse the google-antigravity source code, runnable examples, agent skills, and issue tracker.
PyPI package: View published versions, supported platform wheels, and dependency metadata.
Changelog: Track new features, model defaults, and breaking changes across Antigravity SDK releases (also available in CHANGELOG.md).
Gemini API Antigravity Agent: Use the managed cloud REST and gRPC Antigravity Agent API instead of the local Python SDK runtime.
Next
Quickstart
About Google
Google products
Privacy
Terms