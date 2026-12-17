from __future__ import annotations

from dataclasses import dataclass
from typing import Protocol


@dataclass(frozen=True)
class Message:
    role: str  # "user" or "assistant"
    content: str


class ChatModel(Protocol):
    """Anything that turns a conversation into the assistant's next reply."""

    name: str

    def generate(self, messages: list[Message], system: str | None = None) -> str: ...
