# Structured output
Source URL: https://antigravity.google/docs/sdk/structured-output

Structured output - Antigravity SDKsdkAntigravity SDKAntigravity SDKStructured output - Antigravity SDK Antigravity SDK Antigravity SDKAntigravity SDK
Antigravity SDK
Work with agents
Structured output
Copy Markdown
Structured output
Section titled “Structured output”

Configure response_schema on LocalAgentConfig (or any AgentConfig subclass) when downstream code needs a validated, machine-readable JSON payload instead of free-form prose. The agent can still reason across multiple steps and call tools during the turn before returning its final structured result.

Enforce a response schema
Section titled “Enforce a response schema”

response_schema accepts three formats (dict[str, Any] | type[pydantic.BaseModel] | str | None):

Format	Validation at config time	How it is serialized
pydantic.BaseModel subclass	Checks issubclass(schema, pydantic.BaseModel)	Calls schema.model_json_schema() and serializes to JSON.
dict[str, Any]	Accepts a JSON Schema mapping	Serializes the dictionary with json.dumps(...).
str	Parses with json.loads(...) and raises ValueError on invalid JSON	Sends the validated JSON Schema string as provided.

Passing any other type (including an instantiated BaseModel object rather than the class) raises ValueError. Raw dict and str schemas must define a top-level JSON object ("type": "object"), which the backend enforces at runtime when declaring the finish tool rather than during LocalAgentConfig validation; wrap top-level lists or scalar values inside a named object property.

Pydantic model
JSON Schema dict
JSON Schema string
Pydantic model
import pydantic
from google.antigravity import Agent, LocalAgentConfig


class ActionItem(pydantic.BaseModel):
    """A single follow-up task extracted from meeting notes."""

    assignee: str
    task: str
    deadline: str


class MeetingSummary(pydantic.BaseModel):
    """Structured summary of a meeting."""

    summary: str
    action_items: list[ActionItem]


async def fetch_meeting_notes(meeting_id: str) -> str:
    """Returns raw unstructured notes for the requested meeting ID."""
    if meeting_id == "meeting-2026-05":
        return (
            "Reviewed release readiness. Alice will update integration tests "
            "by Monday. Bob will run final latency benchmarks tomorrow."
        )
    return "Meeting notes not found."


config = LocalAgentConfig(
    tools=[fetch_meeting_notes],
    response_schema=MeetingSummary,
)

async with Agent(config) as agent:
    response = await agent.chat(
        "Fetch notes for 'meeting-2026-05' and extract the summary and action items."
    )
    payload = await response.structured_output()
    if payload is not None:
        result = MeetingSummary.model_validate(payload)
        for item in result.action_items:
            print(f"{item.assignee}: {item.task} (due {item.deadline})")
How response_schema binds to the finish tool
Section titled “How response_schema binds to the finish tool”

When you initialize Agent(config) with response_schema, the SDK serializes the schema into CapabilitiesConfig.finish_tool_schema_json and binds it to the built-in finish tool (BuiltinTools.FINISH). During the turn, the model can still invoke read, write, search, or custom tools; when it completes the task, it submits the schema-conforming JSON through the finish step (types.StepType.FINISH).

Caution

Configuring response_schema automatically registers and requires the finish tool regardless of enabled_tools (including BuiltinTools.minimal()) or disabled_tools. However, declarative safety policies still apply to "finish": do not add policy.deny("finish"), and include policy.allow(BuiltinTools.FINISH.value) whenever you use a policy.deny_all() allowlist. See Policies and sandboxing and Tools and skills.

Retrieve and validate structured payloads
Section titled “Retrieve and validate structured payloads”

The SDK exposes two accessors for the parsed JSON value:

await response.structured_output() -> Any | None: Drains the ChatResponse stream if it has not finished yet, re-raises any stream or cancellation error, and returns the parsed JSON object (typically a dict) snapshotted for that turn, or None if no structured finish payload was produced (for example, if a budget limit stopped the turn early).
agent.conversation.get_last_structured_output() -> Any | None: Synchronous accessor on Conversation that returns the parsed structured output from the most recent completed root FINISH step, or None if the turn has not finished or produced no payload. Each new send() or chat() call resets this value until the next finish step arrives.

Because both methods return decoded Python data (a dict matching your JSON Schema) rather than a Pydantic instance, call Model.model_validate(payload) to construct a typed Pydantic model:

payload = await response.structured_output()
if payload is None:
    # Fall back to text and inspect stop_reason if the turn ended without one
    print(f"No structured payload (stop_reason={response.stop_reason.value})")
    print(await response.text())
else:
    typed = MeetingSummary.model_validate(payload)
    # Also accessible synchronously on the conversation until the next turn:
    assert agent.conversation.get_last_structured_output() == payload
Tune automatic schema validation retries
Section titled “Tune automatic schema validation retries”

If the model emits a malformed tool call or a payload that fails response_schema validation, the runtime automatically prompts the model to correct its output up to 4 retries by default. If validation still fails after exhausting max_retries, await response.structured_output() returns None.

Override this limit with RetryConfig(model_output_retry=ModelOutputRetryConfig(max_retries=...)), where max_retries is an integer >= 0 (or None to keep the backend default). Set max_retries=0 to fail fast without validation retries, or raise it for deeply nested schemas:

from google.antigravity import (
    Agent,
    LocalAgentConfig,
    ModelOutputRetryConfig,
    RetryConfig,
)

config = LocalAgentConfig(
    response_schema=MeetingSummary,
    retry_config=RetryConfig(
        model_output_retry=ModelOutputRetryConfig(
            max_retries=2,  # Reduce from the default of 4 retries
        ),
    ),
)

async with Agent(config) as agent:
    response = await agent.chat("Extract action items from README.md.")
    data = await response.structured_output()

You can combine model_output_retry with ModelAPIRetryConfig for transient network and rate-limit backoff; see Models and configuration.

Combine with streaming and multimodal inputs
Section titled “Combine with streaming and multimodal inputs”

response_schema works with streaming cursors and multimodal Content inputs in the same turn.

Stream reasoning before reading structured output
Section titled “Stream reasoning before reading structured output”

All ChatResponse cursors share the same turn buffer, so you can stream response.thoughts, response.tool_calls, or async for token in response in real time and then call await response.structured_output() on the same response without re-running the turn:

import pydantic
from google.antigravity import Agent, LocalAgentConfig


class CodeAudit(pydantic.BaseModel):
    severity: str
    findings: list[str]
    recommended_fix: str


config = LocalAgentConfig(response_schema=CodeAudit)

async with Agent(config) as agent:
    response = await agent.chat("Audit src/auth.py for token handling issues.")

    async for thought in response.thoughts:
        print(thought, end="", flush=True)

    async for token in response:
        print(token, end="", flush=True)

    payload = await response.structured_output()
    if payload is not None:
        audit = CodeAudit.model_validate(payload)
        print(f"\nSeverity: {audit.severity} ({len(audit.findings)} findings)")

Note that draining response.thoughts sequentially completes the turn before replaying any buffered text tokens (use response.chunks or asyncio.gather to stream cursors concurrently; see Streaming and multimodal), and response.text() may be empty when the model submits its result directly through finish without emitting a separate text reply.

Extract typed data from images and documents
Section titled “Extract typed data from images and documents”

Pair response_schema with from_file, Image, Document, Audio, or Video attachments in a Content list to extract typed records from unstructured files:

import pydantic
from google.antigravity import (
    Agent,
    Document,
    Image,
    LocalAgentConfig,
    from_file,
)


class LineItem(pydantic.BaseModel):
    description: str
    quantity: int
    unit_price: float


class InvoiceRecord(pydantic.BaseModel):
    vendor: str
    invoice_date: str
    currency: str
    items: list[LineItem]
    total: float


config = LocalAgentConfig(response_schema=InvoiceRecord)

async with Agent(config) as agent:
    invoice_pdf = from_file("invoices/inv-2048.pdf")
    receipt_photo = Image.from_file("invoices/receipt-2048.png")
    notes = Document.from_file("invoices/po-notes.txt")

    response = await agent.chat([
        "Extract the invoice fields and verify line items against the receipt and notes:",
        invoice_pdf,
        receipt_photo,
        notes,
    ])

    payload = await response.structured_output()
    if payload is not None:
        record = InvoiceRecord.model_validate(payload)
        print(f"{record.vendor}: {record.total} {record.currency}")

For the full ChatResponse streaming API, concurrent cursor consumption, supported MIME types across all four media classes, image generation, and turn cancellation, see Streaming and multimodal.

Sample code
Section titled “Sample code”

Explore the runnable example in the SDK repository on GitHub:

structured_output.py: Enforcing a nested Pydantic response_schema on an agent that calls a custom async tool.
Next steps
Section titled “Next steps”
Streaming and multimodal: Full reference for ChatResponse streams, media loaders, supported MIME types, and cancellation.
Sessions and context: Inspect Step.structured_output in conversation.history, persist sessions, and configure budgets.
Models and configuration: Configure RetryConfig, ModelAPIRetryConfig, and ThinkingLevel.
Tools and skills: Configure BuiltinTools and custom Python tools alongside structured outputs.
Previous
Streaming and multimodal
Next
Sessions and context
About Google
Google products
Privacy
Terms