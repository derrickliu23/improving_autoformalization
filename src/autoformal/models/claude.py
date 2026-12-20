"""Claude through the Anthropic API (not Bedrock).

Authentication is the SDK's: `ANTHROPIC_API_KEY`, or a profile from `ant auth login`. `model_id` is an
Anthropic model id such as `claude-sonnet-4-6`.

`reasoning_effort` plays the role it has for the Bedrock thinking models: with a level (`low`, `medium`,
`high`, `max`) the request uses adaptive thinking at that effort; with `None` or `"none"` thinking stays
off. Only the text blocks of the reply are returned, like `BedrockModel` drops reasoning blocks.
Requests are streamed, so a large `max_tokens` (e.g. 32000) does not hit HTTP timeouts.
"""

from __future__ import annotations

from typing import Any

from .base import Completion, Message


class ClaudeModel:
    def __init__(
        self,
        model_id: str,
        max_tokens: int = 8192,
        temperature: float | None = None,
        reasoning_effort: str | None = None,
        client: Any = None,
    ):
        self.name = model_id
        self.model_id = model_id
        self.max_tokens = max_tokens
        self.temperature = temperature
        self.reasoning_effort = None if reasoning_effort in (None, "none") else reasoning_effort
        if client is None:
            import anthropic

            # The SDK already retries 429/5xx with backoff; give it more attempts for long parallel runs.
            client = anthropic.Anthropic(max_retries=8)
        self.client = client

    def generate(self, messages: list[Message], system: str | None = None) -> Completion:
        kwargs: dict[str, Any] = {
            "model": self.model_id,
            "max_tokens": self.max_tokens,
            "messages": [{"role": m.role, "content": m.content} for m in messages],
        }
        if system:
            kwargs["system"] = system
        if self.reasoning_effort:
            kwargs["thinking"] = {"type": "adaptive"}
            kwargs["output_config"] = {"effort": self.reasoning_effort}
        if self.temperature is not None:
            kwargs["temperature"] = self.temperature
        with self.client.messages.stream(**kwargs) as stream:
            response = stream.get_final_message()
        return Completion(
            text="".join(b.text for b in response.content if b.type == "text"),
            input_tokens=response.usage.input_tokens,
            output_tokens=response.usage.output_tokens,
            stop_reason=response.stop_reason,
        )
