"""LeanValidator waits out Lean memory errors instead of failing the run."""

import pytest

from autoformal.lean import validate as v


class FakeServer:
    instances = []

    def __init__(self, config=None):
        self.config, self.killed = config, False
        FakeServer.instances.append(self)

    def run(self, cmd, timeout=None):
        if len(FakeServer.instances) < 3:
            raise MemoryError("Memory usage is too high")
        return v.CommandResponse(env=0, messages=[])

    def kill(self):
        self.killed = True


def test_retries_memory_error_with_fresh_server(monkeypatch):
    FakeServer.instances = []
    monkeypatch.setattr(v, "AutoLeanServer", FakeServer)
    import autoformal.lean.environments as env
    monkeypatch.setattr(env, "repl_config", lambda: None)
    val = v.LeanValidator(memory_retries=3, memory_wait=0)
    assert val.validate("theorem t : True := by sorry") == []
    assert len(FakeServer.instances) == 3 and FakeServer.instances[0].killed


def test_gives_up_after_retries(monkeypatch):
    FakeServer.instances = []
    monkeypatch.setattr(v, "AutoLeanServer", FakeServer)
    import autoformal.lean.environments as env
    monkeypatch.setattr(env, "repl_config", lambda: None)
    val = v.LeanValidator(memory_retries=1, memory_wait=0)
    with pytest.raises(MemoryError):
        val.validate("theorem t : True := by sorry")
