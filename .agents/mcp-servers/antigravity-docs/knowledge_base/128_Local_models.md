# Local models
Source URL: https://antigravity.google/docs/sdk/local-models

Local models - Antigravity SDKsdkAntigravity SDKAntigravity SDKLocal models - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Start here
Local models
Copy Markdown
Local models
Section titled “Local models”

Run Antigravity agents on your own hardware using local models without a cloud API key or internet connection. Choose between two configuration classes based on how you host your weights:

LiteRTAgentConfig: Runs .litertlm model checkpoints (such as Gemma 4 26B A4B) directly on-device using Google AI Edge’s LiteRT-LM runtime with hardware acceleration (LiteRTBackend.GPU, LiteRTBackend.NPU, or LiteRTBackend.CPU), on-device vision, thought streaming, and automatic KV prefix caching.
LocalOpenAIAgentConfig: Connects to an external local server that exposes an OpenAI-compatible API, such as Ollama, LM Studio, or vLLM.
On-device execution with LiteRT (LiteRTAgentConfig)
Section titled “On-device execution with LiteRT (LiteRTAgentConfig)”

LiteRTAgentConfig loads your .litertlm checkpoint into an in-process litert_lm.Engine and binds a managed local loopback server (127.0.0.1) for the duration of the Agent session. By default, inference runs on LiteRTBackend.GPU (Metal on Apple Silicon, CUDA on Linux and Windows). You can switch to LiteRTBackend.NPU (including NVIDIA TensorRT-RTX (preview) on Linux and Windows RTX GPUs) or LiteRTBackend.CPU through backend.

If you start LiteRTAgentConfig with the default GPU backend on a host where Metal or CUDA acceleration is not detected, the SDK logs a startup warning because quantized local inference on CPU can be slow. Pass backend=LiteRTBackend.CPU (or "cpu") when running intentionally on CPU, or export ANTIGRAVITY_ALLOW_CPU=1 to suppress the warning.

Set up LiteRT and Gemma 4 26B A4B
Section titled “Set up LiteRT and Gemma 4 26B A4B”

Recommended hardware

Use a machine with at least 24 GB of VRAM or unified memory to run the Gemma 4 26B A4B checkpoint with a 64k KV cache. Importing the checkpoint downloads about 16.8 GB of weights. New (preview): On Linux (x86_64) and Windows 11 (x64) machines with an NVIDIA RTX 30 series GPU or newer (16 GB VRAM minimum), you can also use NVIDIA TensorRT-RTX (preview) for faster decode and optional Multi-Token Prediction (MTP) speculative decoding.

Create and activate a Python 3.10+ virtual environment:

python3 -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

Install the SDK and the litert-lm package (use litert-lm >= 0.19.1 for on-device vision support):

pip install google-antigravity litert-lm

Import the Gemma 4 26B A4B checkpoint with the litert-lm CLI:

litert-lm import \
  --from-huggingface-repo=litert-community/gemma-4-26B-A4B-it-litert-lm \
  gemma-4-26B-A4B-it-gpu.litertlm \
  gemma4-26b

This command registers the checkpoint at ~/.litert-lm/models/gemma4-26b/model.litertlm. Use the gemma-4-26B-A4B-it-gpu.litertlm checkpoint from the LiteRT-LM Hugging Face repository for standard GPU and vision workflows, or see NVIDIA TensorRT-RTX (preview) for the unified gemma-4-26B-A4B-it.litertlm checkpoint.

macOS SSL certificate errors

If litert-lm import fails on macOS with an SSL certificate verification error, install certifi and export SSL_CERT_FILE before retrying:

pip install certifi
export SSL_CERT_FILE=$(python3 -c "import certifi; print(certifi.where())")
Run a local LiteRT agent
Section titled “Run a local LiteRT agent”

Pass the path to your .litertlm file in LiteRTAgentConfig. You can also stream model reasoning deltas from response.thoughts (v0.1.24+, allocated an 8,192-token default thinking budget) alongside response text tokens:

Expand
~
in
model_path

LiteRTAgentConfig does not expand tilde (~) automatically and raises AntigravityValidationError if model_path does not exist. Always pass a full path or wrap the path in os.path.expanduser().

import asyncio
import os
import sys

from google.antigravity import Agent, LiteRTAgentConfig, LiteRTBackend

MODEL_PATH = os.path.expanduser(
    "~/.litert-lm/models/gemma4-26b/model.litertlm"
)


async def main() -> None:
    # .lightweight() presets and 40,960-token compaction are applied automatically
    config = LiteRTAgentConfig(
        model_path=MODEL_PATH,
        backend=LiteRTBackend.GPU,
    )

    async with Agent(config) as agent:
        response = await agent.chat("Summarize README.md in three bullets.")

        async def stream_thoughts() -> None:
            header_printed = False
            async for thought in response.thoughts:
                if not header_printed:
                    print("[thought] ", end="", file=sys.stderr, flush=True)
                    header_printed = True
                print(thought, end="", file=sys.stderr, flush=True)
            if header_printed:
                print(file=sys.stderr, flush=True)

        async def stream_text() -> None:
            async for token in response:
                print(token, end="", flush=True)

        await asyncio.gather(stream_thoughts(), stream_text())
        print()


if __name__ == "__main__":
    asyncio.run(main())

By default, LiteRTAgentConfig permits workspace file operations and denies run_command through policy.confirm_run_command(). To let the local agent create files and run shell commands inside a dedicated project folder, set workspaces and attach a tool policy (pair policy.allow_all() with policy.workspace_only() to keep file tools confined to that folder; see Policies and sandboxing):

import asyncio
import os

from google.antigravity import Agent, LiteRTAgentConfig, policy


async def main() -> None:
    workspace = os.path.expanduser("~/my-local-project")
    os.makedirs(workspace, exist_ok=True)

    config = LiteRTAgentConfig(
        model_path=os.path.expanduser(
            "~/.litert-lm/models/gemma4-26b/model.litertlm"
        ),
        workspaces=[workspace],
        policies=[policy.allow_all(), *policy.workspace_only([workspace])],
    )

    async with Agent(config) as agent:
        response = await agent.chat(
            "Create a static webpage index.html with a dark-mode toggle."
        )
        async for token in response:
            print(token, end="", flush=True)
        print()


if __name__ == "__main__":
    asyncio.run(main())
NVIDIA TensorRT-RTX (preview)
Section titled “NVIDIA TensorRT-RTX (preview)”

New (preview)

NVIDIA TensorRT-RTX support is a new early preview distributed through LiteRT-LM nightly builds. Package names, model checkpoints, and setup steps may evolve before general availability.

On Linux (x86_64) and Windows 11 (x64) machines with an NVIDIA RTX 30 series GPU or newer (16 GB VRAM minimum), setting backend=LiteRTBackend.NPU (or backend="npu") runs inference through LiteRT’s NVIDIA TensorRT-RTX integration. Compared to the standard GPU backend, TensorRT-RTX delivers roughly 3x faster decode (for example, on an RTX 5080), plus an additional 1.2x to 1.45x speedup when you enable Multi-Token Prediction (MTP) speculative decoding. See the Hugging Face model card for full benchmarks.

TensorRT-RTX and MTP use the unified gemma-4-26B-A4B-it.litertlm checkpoint (supporting text, vision, and MTP) and require the LiteRT-LM nightly builds on Python 3.11 or later.

Use a clean Python 3.11+ environment

litert-lm-nightly shares module paths with the stable litert-lm release. Use a fresh Python 3.11+ virtual environment, or uninstall litert-lm, litert-lm-api, and litert-lm-builder before installing the nightly packages, to avoid package collisions.

Install the SDK along with the LiteRT-LM and NVIDIA nightly packages in a fresh Python 3.11+ virtual environment:

pip install --pre google-antigravity litert-lm-nightly ai-edge-litert-sdk-nvidia-nightly

Import the unified gemma-4-26B-A4B-it.litertlm checkpoint:

litert-lm import \
  --from-huggingface-repo=litert-community/gemma-4-26B-A4B-it-litert-lm \
  gemma-4-26B-A4B-it.litertlm \
  gemma4-26b

If you previously imported gemma-4-26B-A4B-it-gpu.litertlm under the gemma4-26b alias, pass gemma-4-26B-A4B-it.litertlm explicitly as shown above (or choose a separate local alias) so you don’t reuse the GPU-only checkpoint.

Configure LiteRTAgentConfig with backend="npu" (or LiteRTBackend.NPU) and optionally enable MTP speculative decoding with enable_speculative_decoding=True:

import os

from google.antigravity import LiteRTAgentConfig

config = LiteRTAgentConfig(
    model_path=os.path.expanduser(
        "~/.litert-lm/models/gemma4-26b/model.litertlm"
    ),
    backend="npu",  # NVIDIA TensorRT-RTX
    enable_speculative_decoding=True,  # Optional: enable MTP speculative decoding
)

On first load, LiteRT-LM compiles TensorRT-RTX engines for your GPU and caches them next to model_path (litert_nvidia_tensorrt_aot_cache and litert_nvidia_dispatch_runtime_cache). For system requirements and troubleshooting, see NVIDIA TensorRT-RTX with LiteRT-LM.

On-device vision support
Section titled “On-device vision support”

Use LiteRTAgentConfig to analyze images locally with vision-capable .litertlm checkpoints such as Gemma 4 26B A4B. This enables offline UI verification, screenshot debugging, and diagram inspection without sending images over the network.

At startup, LiteRTAgentConfig inspects your checkpoint using litert_lm.ModelInfo to check whether vision input is supported and select the first supported 'gpu' or 'cpu' vision backend reported by the checkpoint (falling back to LiteRTBackend.CPU if none is reported). You can override that choice with vision_backend (and similarly set audio_backend to override audio hardware routing). Pass images alongside text in agent.chat() using from_file() or Image (see Streaming and multimodal):

import asyncio
import os

from google.antigravity import Agent, LiteRTAgentConfig, from_file

MODEL_PATH = os.path.expanduser(
    "~/.litert-lm/models/gemma4-26b/model.litertlm"
)


async def main() -> None:
    config = LiteRTAgentConfig(
        model_path=MODEL_PATH,
        # Optional: override the auto-detected vision backend ("gpu", "cpu", or "npu")
        # vision_backend="gpu",
    )

    async with Agent(config) as agent:
        response = await agent.chat([
            "Inspect this UI screenshot and list any layout issues:",
            from_file("screenshot.png"),
        ])
        async for token in response:
            print(token, end="", flush=True)
        print()


if __name__ == "__main__":
    asyncio.run(main())

Vision requirements

On-device vision requires google-antigravity >= 0.1.24, litert-lm >= 0.19.1 (pip install -U google-antigravity litert-lm, or litert-lm-nightly for NVIDIA TensorRT-RTX (preview)), and a vision-capable .litertlm checkpoint from the LiteRT-LM Hugging Face repository. If you imported gemma4-26b before vision support was added, run litert-lm import with gemma-4-26B-A4B-it-gpu.litertlm (standard GPU) or gemma-4-26B-A4B-it.litertlm (unified checkpoint for TensorRT-RTX) to download the updated weights.

Multi-turn KV prefix caching
Section titled “Multi-turn KV prefix caching”

LiteRTAgentConfig caches active LiteRT-LM conversations across sequential turns automatically. When the message prefix, tool schemas, and server settings match the previous turn, the managed loopback server reuses its in-memory KV cache instead of recomputing static system instructions, tool declarations, and earlier history, prefilling only newly appended prompts and tool outputs.

Separately, LiteRT-LM compiles the model graph on first launch (adding a one-time warmup delay before subsequent runs reuse the cached artifacts) and stores those compiled graph artifacts on disk next to model_path by default. To redirect compilation artifacts to a different directory, create the directory first and pass its expanded path in cache_dir (tilde ~ is not expanded automatically, and litert_lm.Engine requires the directory to exist):

cache_dir = os.path.expanduser("~/.litert-lm/cache")
os.makedirs(cache_dir, exist_ok=True)

config = LiteRTAgentConfig(
    model_path=MODEL_PATH,
    cache_dir=cache_dir,
)
Automatic lightweight preset and compaction
Section titled “Automatic lightweight preset and compaction”

LiteRTAgentConfig applies the .lightweight() preset automatically during initialization, so you do not need to call .lightweight() yourself:

Restricts built-in tools to BuiltinTools.minimal() (run_command, view_file, create_file, and edit_file).
Sets agent_behavior=AgentBehavior.MINIMAL and enable_subagents=False to minimize prompt token overhead.
Derives CompactionConfig(token_threshold=40960) from the default 65,536 KV-cache allocation minus the 16,384 per-turn maximum output limit and an 8,192-token safety buffer (preventing KV-cache overflow during multi-turn sessions).

Any explicit capabilities or compaction_config you pass to LiteRTAgentConfig overrides those defaults while keeping the remaining lightweight settings intact.

LiteRTAgentConfig options
Section titled “LiteRTAgentConfig options”

In addition to standard LocalAgentConfig runtime fields (tools, policies, hooks, triggers, capabilities, mcp_servers, subagents, workspaces, env, skills_paths, inline_skills, response_schema, save_dir, conversation_id, session_continuation_mode, app_data_dir, system_instructions, budget_config, retry_config, and debug_config), LiteRTAgentConfig supports the following options:

Key	Type	Default	Allowed values	Description
model_path	str	Required	Expanded .litertlm file path	Path to the local .litertlm model checkpoint file. Tilde (~) is not expanded automatically; use os.path.expanduser().
backend	LiteRTBackend or str	LiteRTBackend.GPU	'gpu', 'cpu', 'npu'	Hardware backend used for primary model inference (case-insensitive when passed as a string). Use 'npu' to run NVIDIA TensorRT-RTX (preview) on supported Linux and Windows RTX GPUs.
vision_backend	LiteRTBackend, str, or None	None (auto-detected)	'gpu', 'cpu', 'npu', None	Hardware backend override for vision processing. When None, inspects litert_lm.ModelInfo and selects 'gpu' or 'cpu' if the checkpoint supports vision.
audio_backend	LiteRTBackend, str, or None	None	'gpu', 'cpu', 'npu', None	Hardware backend override for audio processing.
enable_speculative_decoding	bool	False	True, False	Enables Multi-Token Prediction (MTP) speculative decoding for faster token generation on supported checkpoints (such as gemma-4-26B-A4B-it.litertlm with NVIDIA TensorRT-RTX (preview)).
cache_dir	str or None	None	Existing expanded directory path or None	Overrides the on-disk compilation cache directory (defaults to alongside model_path). Must be an expanded path to an existing writable directory. Does not redirect NVIDIA TensorRT-RTX engine caches, which are stored next to model_path.
port	int	0	0 or TCP port	Local loopback (127.0.0.1) port for the managed LiteRT server (0 picks an available port automatically).
download_if_missing	bool	False	True, False	Reserved flag for automatic weight downloads (currently has no effect in v0.1.24; a missing model_path always raises AntigravityValidationError, so import checkpoints ahead of time with litert-lm import).
compaction_config	CompactionConfig or None	token_threshold=40960	CompactionConfig or None	Overrides the auto-derived compaction ceiling (65,536 KV cache minus 16,384 max output minus 8,192 buffer).
External OpenAI-compatible servers (LocalOpenAIAgentConfig)
Section titled “External OpenAI-compatible servers (LocalOpenAIAgentConfig)”

To connect to a local server that exposes an OpenAI-compatible Chat Completions API (/chat/completions, such as Ollama, LM Studio, or vLLM), use LocalOpenAIAgentConfig. Unlike LiteRTAgentConfig, LocalOpenAIAgentConfig does not apply .lightweight() automatically; chain .lightweight() explicitly to prune system instructions, limit built-in tools to BuiltinTools.minimal(), disable subagents, and set a 65,536-token compaction threshold for smaller-context local models.

Do not point
LocalOpenAIAgentConfig
at
litert-lm serve

Use LiteRTAgentConfig instead of connecting LocalOpenAIAgentConfig to litert-lm serve. LiteRTAgentConfig manages the LiteRT-LM engine lifecycle, vision translation, thought streaming, and multi-turn KV prefix caching directly.

For example, connect an agent to a local Ollama server running Gemma 4:

import asyncio
from google.antigravity import Agent, LocalOpenAIAgentConfig


async def main() -> None:
    config = LocalOpenAIAgentConfig(
        model="gemma4:26b",
        base_url="http://localhost:11434/v1",
    ).lightweight()

    async with Agent(config) as agent:
        response = await agent.chat("Summarize README.md in three bullets.")
        async for token in response:
            print(token, end="", flush=True)
        print()

        if response.usage_metadata:
            print(f"Total tokens: {response.usage_metadata.total_token_count}")


if __name__ == "__main__":
    asyncio.run(main())
LocalOpenAIAgentConfig options
Section titled “LocalOpenAIAgentConfig options”

LocalOpenAIAgentConfig supports all standard LocalAgentConfig runtime fields along with these connection parameters:

base_url (str or None, required at session start): Base URL of your local server’s OpenAI-compatible endpoint, such as "http://localhost:11434/v1" for Ollama, "http://localhost:1234/v1" for LM Studio, or "http://localhost:8000/v1" for vLLM. If base_url is omitted (and not supplied on model.endpoint.base_url), starting the session raises types.AntigravityValidationError.
model (str, ModelTarget, or None, required at session start): Model identifier registered on your local server, such as "gemma4:26b" or "gemma-4-26B-A4B-it". Defaults to None on the config object, but a non-empty model name must be set before starting a session (omitting it fails conversation initialization with RuntimeError). When a ModelTarget is passed, LocalOpenAIAgentConfig forwards only the model name and endpoint.base_url (any api_key, http_headers, or options on model.endpoint are ignored).
Token usage, retries, and error handling
Section titled “Token usage, retries, and error handling”

When talking to an OpenAI-compatible server (v0.1.24+), the local runtime:

Populates turn and session UsageMetadata from streaming Chat Completions SSE chunks, accessible through response.usage_metadata and agent.conversation.total_usage.
Automatically retries transient HTTP 429 and 5xx responses (respecting server Retry-After headers and your configured retry_config).
Raises types.AntigravityConnectionError on non-retryable HTTP 400, 401, and 403 responses, and types.AntigravityExecutionError on other terminal HTTP failures such as 404 or exhausted 429/5xx retries (see Observability, evals, and errors).
Sample code and next steps
Section titled “Sample code and next steps”
local_models.py: Runnable starter script covering both LiteRTAgentConfig and LocalOpenAIAgentConfig with a --dry_run config inspection flag.
multimodal.py: Attaching local images and other media with from_file() and Image.from_file().
Antigravity Hybrid Gauntlet: Hybrid workflow pairing a cloud Gemini planner with local Gemma 4 26B agents for on-device code auditing and patching.
Models and configuration: Tune .lightweight(), retry_config, and core agent configuration fields.
Sessions and context: Monitor compaction events, persist local trajectories, and enforce token budgets.
Previous
Models and configuration
Next
Personas and instructions
About Google
Google products
Privacy
Terms