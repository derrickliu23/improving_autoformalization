from __future__ import annotations

from .base import Message


class MockModel:
    """Replies from a fixed list, in order (the last one repeats). Records every call, for tests."""

    def __init__(self, replies: list[str], name: str = "mock"):
        self.name = name
        self.replies = replies
        self.calls: list[tuple[list[Message], str | None]] = []

    def generate(self, messages: list[Message], system: str | None = None) -> str:
        self.calls.append((list(messages), system))
        return self.replies[min(len(self.calls) - 1, len(self.replies) - 1)]
