"""Harness tests. Everything runs offline except the one real-Lean validator test, which needs
AUTOFORMAL_LEAN_TESTS=1."""

import os
from types import SimpleNamespace

import pytest

from autoformal.lean.validate import LeanValidator, format_errors
from autoformal.models import BedrockModel, ChatModel, Completion, MockModel
from autoformal.prompting import extract_lean, formalize

GOOD = "```lean\nimport Mathlib\ntheorem t : 1 = 1 := by sorry\n```"
BAD = "```lean\nimport Mathlib\ntheorem t : 1 = := by sorry\n```"


class FakeValidator:
    """Reports an error for any code containing `= :=`."""

    def __init__(self):
        self.seen = []

    def validate(self, code):
        self.seen.append(code)
        return ["1:0: error: bad"] if "= :=" in code else []


# --- extract_lean -------------------------------------------------------------

@pytest.mark.parametrize("reply, expected", [
    ("```lean\nA\n```", "A"),
    ("```lean4\nA\n```", "A"),
    ("text\n```lean\nA\n```\nmore\n```lean\nB\n```", "B"),  # last block wins
    ("<think>try ```lean\nX\n```</think><answer>\n```lean\nA\n```\n</answer>", "A"),  # inside <answer>
    ("```\nplain\n```", "plain"),  # no lean tag: last plain block
    ("```lean\nA\n/-- doc\n```\nnested\n```\n-/\ndef x := 1\n```", "A\n/-- doc\n```\nnested\n```\n-/\ndef x := 1"),  # fence inside a comment
    ("```lean\nA\n```\nprose\n```lean\nB\n```\nthanks", "B"),
    ("```lean\nA with no closing fence", "A with no closing fence"),
    ("no code here", None),
])
def test_extract_lean(reply, expected):
    assert extract_lean(reply) == expected


# --- the FORMALIZE loop --------------------------------------------------------

def test_compiles_first_try_makes_one_call():
    model, v = MockModel([GOOD]), FakeValidator()
    r = formalize("p1", "Show 1 = 1.", model, v)
    assert r.compiled and r.rounds == 0 and len(model.calls) == 1
    assert "Problem p1:\nShow 1 = 1." in model.calls[0][0][0].content


def test_error_feedback_reaches_the_model_and_is_fixed():
    model, v = MockModel([BAD, GOOD]), FakeValidator()
    r = formalize("p1", "Show 1 = 1.", model, v)
    assert r.compiled and r.rounds == 1 and r.code.endswith("sorry")
    second = model.calls[1][0]
    assert [m.role for m in second] == ["user", "assistant", "user"]
    assert second[1].content == BAD  # previous attempt is in the conversation
    assert "1:0: error: bad" in second[2].content  # and so are the compiler errors
    assert "<think>" in second[2].content  # refinement prompt format


def test_gives_up_after_max_rounds_and_reports_failure():
    model, v = MockModel([BAD]), FakeValidator()
    r = formalize("p1", "q", model, v, max_rounds=6)
    assert not r.compiled and r.rounds == 6 and r.errors
    assert len(model.calls) == 7  # first attempt + six refinements
    assert len(r.history) == 7 and len(v.seen) == 7  # the last attempt is validated too
    assert [a.index for a in r.history] == list(range(7))


def test_zero_rounds_means_no_feedback():
    model = MockModel([BAD])
    r = formalize("p1", "q", model, FakeValidator(), max_rounds=0)
    assert not r.compiled and r.rounds == 0 and len(model.calls) == 1


def test_missing_code_block_is_fed_back_as_an_error():
    model = MockModel(["I cannot do that.", GOOD])
    r = formalize("p1", "q", model, FakeValidator())
    assert r.compiled and r.rounds == 1
    assert "no ```lean code block" in model.calls[1][0][-1].content


def test_context_and_solution_appear_in_the_prompt_only_when_given():
    plain = MockModel([GOOD])
    formalize("p1", "q", plain, FakeValidator())
    text = plain.calls[0][0][0].content
    assert "Mathlib library documentation" not in text and "Solution (for context" not in text

    rich = MockModel([GOOD])
    formalize("p1", "q", rich, FakeValidator(), context="DOCS HERE", solution="x = 5")
    text = rich.calls[0][0][0].content
    assert "Below is Mathlib library documentation" in text and "DOCS HERE" in text and "Solution (for context" in text and "x = 5" in text
    assert "so that you have the answer to help you formalize the statement containing the answer" in text


# --- Bedrock -------------------------------------------------------------------

class StubClient:
    def __init__(self):
        self.kwargs = None

    def converse(self, **kwargs):
        self.kwargs = kwargs
        return {"usage": {"inputTokens": 12, "outputTokens": 3}, "stopReason": "end_turn", "output": {"message": {"content": [
            {"reasoningContent": {"reasoningText": {"text": "hidden"}}},
            {"text": "hello "}, {"text": "world"},
        ]}}}


def test_bedrock_builds_a_converse_request_and_returns_only_text():
    from autoformal.models import Message

    client = StubClient()
    m = BedrockModel("some-model-id", client=client, max_tokens=100, temperature=0.2)
    out = m.generate([Message("user", "hi")], system="be brief")
    assert out == Completion("hello world", input_tokens=12, output_tokens=3, stop_reason="end_turn")
    k = client.kwargs
    assert k["modelId"] == "some-model-id"
    assert k["messages"] == [{"role": "user", "content": [{"text": "hi"}]}]
    assert k["system"] == [{"text": "be brief"}]
    assert k["inferenceConfig"] == {"maxTokens": 100, "temperature": 0.2}


def test_bedrock_omits_temperature_unless_set():
    from autoformal.models import Message

    client = StubClient()
    BedrockModel("id", client=client).generate([Message("user", "hi")])
    assert "temperature" not in client.kwargs["inferenceConfig"] and "system" not in client.kwargs


def test_bedrock_requires_a_region(monkeypatch):
    monkeypatch.delenv("AWS_REGION", raising=False)
    monkeypatch.delenv("AWS_DEFAULT_REGION", raising=False)
    with pytest.raises(ValueError, match="region"):
        BedrockModel("id")


# --- Lean validation -----------------------------------------------------------

def test_format_errors_keeps_errors_only_and_quotes_the_line():
    msgs = [
        SimpleNamespace(severity="warning", data="declaration uses 'sorry'", start_pos=SimpleNamespace(line=2, column=0)),
        SimpleNamespace(severity="error", data="unknown identifier 'foo'", start_pos=SimpleNamespace(line=2, column=8)),
    ]
    out = format_errors("import Mathlib\ntheorem t : foo := by sorry", msgs)
    assert out == ["2:8: error: unknown identifier 'foo'\n    theorem t : foo := by sorry"]


def test_validator_rejects_files_without_a_theorem_without_starting_lean():
    assert "theorem" in LeanValidator().validate("import Mathlib\ndef x := 1")[0]


needs_lean = pytest.mark.skipif(
    os.environ.get("AUTOFORMAL_LEAN_TESTS") != "1", reason="set AUTOFORMAL_LEAN_TESTS=1 to run Lean tests"
)


@needs_lean
def test_validator_with_real_lean():
    with LeanValidator() as v:
        assert v.validate("import Mathlib\n\ntheorem t (n : ℕ) : n + 0 = n := by sorry") == []
        errors = v.validate("import Mathlib\n\ntheorem t (n : ℕ) : Nat.fooBar n = n := by sorry")
        assert errors and "fooBar" in errors[0]
        # A bare unknown name is auto-bound as an implicit variable, so Lean accepts it.
        assert v.validate("import Mathlib\n\ntheorem t (n : ℕ) : n + unknown_name = n := by sorry") == []
        assert v.validate("import Mathlib\n\ntheorem t : 1 = := by sorry")  # parse error


# --- the ChatModel protocol and attempt logging ---------------------------------

def test_backends_satisfy_the_chatmodel_protocol_without_inheriting():
    assert isinstance(MockModel(["x"]), ChatModel)
    assert isinstance(BedrockModel("id", client=StubClient()), ChatModel)
    assert not isinstance(object(), ChatModel)
    assert ChatModel not in MockModel.__mro__


def test_on_attempt_is_called_per_attempt_with_prompt_and_usage():
    seen = []
    formalize("p1", "q", MockModel([BAD, GOOD]), FakeValidator(), on_attempt=seen.append)
    assert [a.index for a in seen] == [0, 1]
    assert "Problem p1:" in seen[0].prompt and "failed to compile" in seen[1].prompt
    assert seen[0].errors and not seen[1].errors


def test_run_logger_layout_and_resume(tmp_path):
    import json

    from autoformal.runlog import RunLogger

    run = tmp_path / "run"
    log = RunLogger(run)
    log.write_config({"model": "m", "benchmark": "b", "max_rounds": 6})
    result = formalize("rmo/1", "q", MockModel([BAD, GOOD]), FakeValidator(), on_attempt=lambda a: log.attempt("rmo/1", a))
    log.result("rmo/1", {"problem_id": "rmo/1", "compiled": result.compiled, "rounds": result.rounds,
                         "code": result.code, "input_tokens": 5, "output_tokens": 2, "model_seconds": 0.5})
    log.close()

    d = run / "problems" / "rmo_1"  # unsafe characters in ids are replaced
    assert {p.name for p in d.iterdir()} == {"attempt_0.json", "attempt_0.lean", "attempt_1.json", "attempt_1.lean", "result.json"}
    assert json.loads((d / "attempt_0.json").read_text())["errors"]
    assert json.loads((run / "config.json").read_text())["settings"]["model"] == "m"
    assert (run / "run.log").read_text().count("attempt") >= 2
    assert json.loads((run / "summary.json").read_text())["compile_rate"] == 1.0

    again = RunLogger(run)  # resume
    assert again.done_ids() == {"rmo/1"} and again.summary()["problems"] == 1
    again.write_config({"model": "m", "benchmark": "b", "max_rounds": 6})  # same settings: fine
    with pytest.raises(SystemExit):
        again.write_config({"model": "other", "benchmark": "b", "max_rounds": 6})
    again.close()


def test_extract_skips_a_quoted_answer_template_and_finds_the_real_code():
    reply = (
        "The required format is:\n<answer>\n```lean\n[Your corrected Lean code here]\n```\n</answer>\n"
        "So here is mine:\n</answer>\n\n```lean\ntheorem t : 1 = 1 := by sorry\n```\n"
    )
    assert extract_lean(reply) == "theorem t : 1 = 1 := by sorry"



def test_initial_prompt_asks_for_one_theorem_per_problem_named_after_the_id():
    seen = []

    class Spy:
        name = "spy"

        def generate(self, messages, system=None):
            seen.append(messages[0].content)
            return Completion(GOOD, 1, 1, "end_turn")

    formalize("rmo_1", "q", Spy(), FakeValidator())
    assert "exactly one `theorem` for the problem, named after the problem id" in seen[0]
    assert "state all of them in that one theorem" in seen[0]
    assert "start it with `import Mathlib`" in seen[0] and "no other imports" in seen[0]
    assert "end each theorem with `:= by sorry` after its complete statement" in seen[0]
    assert seen[0].count("Problem rmo_1:") == 1


def test_empty_reply_is_not_sent_back_as_an_empty_message():
    from autoformal.prompting.indimath import EMPTY_REPLY

    model, v = MockModel(["", GOOD]), FakeValidator()
    r = formalize("p", "q", model, v)
    assert r.compiled and r.rounds == 1
    second_call_messages = model.calls[1][0]
    assert second_call_messages[1].role == "assistant" and second_call_messages[1].content == EMPTY_REPLY
