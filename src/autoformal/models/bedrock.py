"""Amazon Bedrock through the Converse API.

Authentication is boto3's: a Bedrock API key in `AWS_BEARER_TOKEN_BEDROCK`, or ordinary AWS
credentials. The region comes from the `region` argument, `AWS_REGION` or `AWS_DEFAULT_REGION`.
`model_id` is whatever Bedrock calls the model in your account, e.g. a cross-region inference
profile id such as `us.anthropic.claude-...`; this module does not pick a default.
"""

from __future__ import annotations

import os
from typing import Any

from .base import Completion, Message


class BedrockModel:
    def __init__(
        self,
        model_id: str,
        region: str | None = None,
        max_tokens: int = 8192,
        temperature: float | None = None,
        reasoning_effort: str | None = None,
        client: Any = None,
    ):
        self.name = model_id
        self.model_id = model_id
        self.max_tokens = max_tokens
        self.temperature = temperature
        # Sent as `reasoning_effort` in additionalModelRequestFields (DeepSeek V3.2: "high" turns thinking on).
        self.reasoning_effort = reasoning_effort
        if client is None:
            import boto3
            from botocore.config import Config

            region = region or os.environ.get("AWS_REGION") or os.environ.get("AWS_DEFAULT_REGION")
            if not region:
                raise ValueError("no AWS region: pass region= or set AWS_REGION")
            client = boto3.client(
                "bedrock-runtime",
                region_name=region,
                # Throttling is routine on Bedrock; let botocore back off and retry.
                config=Config(retries={"max_attempts": 8, "mode": "adaptive"}, read_timeout=600),
            )
        self.client = client

    def generate(self, messages: list[Message], system: str | None = None) -> Completion:
        inference: dict[str, Any] = {"maxTokens": self.max_tokens}
        if self.temperature is not None:
            inference["temperature"] = self.temperature
        kwargs: dict[str, Any] = {
            "modelId": self.model_id,
            "messages": [{"role": m.role, "content": [{"text": m.content}]} for m in messages],
            "inferenceConfig": inference,
        }
        if self.reasoning_effort and self.reasoning_effort != "none" and "anthropic.claude" in self.model_id:
            # Claude takes adaptive thinking plus an effort level, not DeepSeek/GLM's `reasoning_effort`.
            kwargs["additionalModelRequestFields"] = {
                "thinking": {"type": "adaptive"},
                "output_config": {"effort": self.reasoning_effort},
            }
        elif self.reasoning_effort:
            kwargs["additionalModelRequestFields"] = {"reasoning_effort": self.reasoning_effort}
        if system:
            kwargs["system"] = [{"text": system}]
        response = self.client.converse(**kwargs)
        blocks = response["output"]["message"]["content"]
        # Reasoning models also return "reasoningContent" blocks; only the text is the answer.
        usage = response.get("usage", {})
        return Completion(
            text="".join(b["text"] for b in blocks if "text" in b),
            input_tokens=usage.get("inputTokens"),
            output_tokens=usage.get("outputTokens"),
            stop_reason=response.get("stopReason"),
        )
