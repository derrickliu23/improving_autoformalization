from __future__ import annotations

from dataclasses import dataclass
from typing import Protocol, runtime_checkable


@dataclass(frozen=True)
class Message:
    role: str  # "user" or "assistant"
    content: str


@dataclass(frozen=True)
class Completion:
    """One model reply plus what the call cost, for logging."""

    text: str
    input_tokens: int | None = None
    output_tokens: int | None = None
    stop_reason: str | None = None  # e.g. "end_turn", or "max_tokens" if the reply was cut off


@runtime_checkable
class ChatModel(Protocol):
    """What the harness needs from a model: a `name` and a `generate` method.

    This is a structural type (a `Protocol`): backends do not inherit from it. Any object with these
    two members works, which is how `BedrockModel` and `MockModel` both qualify, and how a new
    backend can be added without touching this file. It is used for type hints and, via
    `isinstance`, to check that an object has the two members; it does not check signatures.
    """

    name: str

    def generate(self, messages: list[Message], system: str | None = None) -> Completion: ...
