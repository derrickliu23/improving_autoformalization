"""ValidateInLean / ParseErrors from the IndiMathBench pipeline: compile a Lean file, return errors."""

from __future__ import annotations

import re

from lean_interact import AutoLeanServer, Command, LeanREPLConfig
from lean_interact.interface import CommandResponse

_THEOREM = re.compile(r"^\s*(?:theorem|lemma)\s", re.MULTILINE)


def format_errors(code: str, messages: list) -> list[str]:
    """One readable entry per Lean error: `line:col: message`, with the source line quoted."""
    lines = code.splitlines()
    out = []
    for m in messages:
        if m.severity != "error":
            continue
        line, col = m.start_pos.line, m.start_pos.column
        src = lines[line - 1].strip() if 0 < line <= len(lines) else ""
        out.append(f"{line}:{col}: error: {m.data.strip()}" + (f"\n    {src}" if src else ""))
    return out


class LeanValidator:
    """Compiles complete Lean files (imports included) and reports errors.

    Warnings, including the one for `sorry`, are not errors. A file with no theorem or lemma
    is reported as an error, since there is nothing to evaluate. The Lean process starts on
    first use; use as a context manager, or call `close()`.
    """

    def __init__(self, config: LeanREPLConfig | None = None, timeout: int = 120):
        self._config = config
        self.timeout = timeout
        self._server: AutoLeanServer | None = None

    def validate(self, code: str) -> list[str]:
        if not _THEOREM.search(code):
            return ["no `theorem` or `lemma` found in the code"]
        if self._server is None:
            from autoformal.eval.beq import make_repl_config

            self._server = AutoLeanServer(config=self._config or make_repl_config())
        try:
            out = self._server.run(Command(cmd=code), timeout=self.timeout)
        except TimeoutError:
            return [f"Lean timed out after {self.timeout}s"]
        if not isinstance(out, CommandResponse):
            return [f"Lean failed to process the file: {out}"]
        return format_errors(code, out.messages)

    def close(self) -> None:
        if self._server is not None:
            self._server.kill()
            self._server = None

    def __enter__(self) -> "LeanValidator":
        return self

    def __exit__(self, *exc) -> None:
        self.close()
