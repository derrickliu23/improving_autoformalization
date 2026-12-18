import pytest

from autoformal.lean import DEFAULT_ENV, ENVIRONMENTS, repl_config


def test_default_environment_is_the_papers():
    env = ENVIRONMENTS["lean-4.22"]
    assert env.mathlib_rev == "f858fcc3b49c546705ba7d79c58217e85aaa5f0e"  # appendix C of the paper
    assert env.lean_version.startswith("v4.22")


def test_default_environment_is_lean_4_22():
    assert DEFAULT_ENV == "lean-4.22"
    assert "lean-4.8" in ENVIRONMENTS


def test_unknown_environment_is_rejected():
    with pytest.raises(KeyError, match="unknown Lean environment"):
        repl_config("nope")
