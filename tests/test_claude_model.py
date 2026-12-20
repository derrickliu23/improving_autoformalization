"""ClaudeModel builds the right Messages request and keeps only text blocks (no network: a fake client)."""

from types import SimpleNamespace

from autoformal.models import ClaudeModel, Message


class FakeStream:
    def __init__(self, response):
        self.response = response

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        return False

    def get_final_message(self):
        return self.response


class FakeClient:
    def __init__(self):
        self.calls = []
        response = SimpleNamespace(
            content=[SimpleNamespace(type="thinking", thinking="..."), SimpleNamespace(type="text", text="theorem x : True := by sorry")],
            usage=SimpleNamespace(input_tokens=11, output_tokens=22),
            stop_reason="end_turn",
        )
        self.messages = SimpleNamespace(stream=lambda **kw: (self.calls.append(kw), FakeStream(response))[1])


def test_thinking_request_and_text_only():
    client = FakeClient()
    model = ClaudeModel("claude-sonnet-4-6", max_tokens=32000, reasoning_effort="high", client=client)
    out = model.generate([Message("user", "hi")], system="sys")
    call = client.calls[0]
    assert call["model"] == "claude-sonnet-4-6" and call["max_tokens"] == 32000 and call["system"] == "sys"
    assert call["thinking"] == {"type": "adaptive"} and call["output_config"] == {"effort": "high"}
    assert call["messages"] == [{"role": "user", "content": "hi"}]
    assert out.text == "theorem x : True := by sorry"
    assert (out.input_tokens, out.output_tokens, out.stop_reason) == (11, 22, "end_turn")


def test_no_thinking_by_default_or_with_none():
    for effort in (None, "none"):
        client = FakeClient()
        ClaudeModel("claude-sonnet-4-6", reasoning_effort=effort, client=client).generate([Message("user", "hi")])
        assert "thinking" not in client.calls[0] and "output_config" not in client.calls[0]
        assert "system" not in client.calls[0]


def test_provider_auto_routing():
    from argparse import Namespace

    from autoformal.models import BedrockModel
    from autoformal.run import make_model

    args = Namespace(provider="auto", max_tokens=100, temperature=None, reasoning_effort=None, region="us-east-1")
    assert isinstance(make_model(args, "claude-sonnet-4-6"), ClaudeModel)
    assert isinstance(make_model(args, "us.anthropic.claude-sonnet-4-6"), BedrockModel)


def test_bedrock_claude_thinking_fields():
    from autoformal.models import BedrockModel

    calls = []
    client = SimpleNamespace(converse=lambda **kw: (calls.append(kw), {
        "output": {"message": {"content": [{"reasoningContent": {}}, {"text": "ok"}]}},
        "usage": {"inputTokens": 1, "outputTokens": 2}, "stopReason": "end_turn"})[1])
    out = BedrockModel("us.anthropic.claude-sonnet-4-6", reasoning_effort="high", client=client).generate([Message("user", "hi")])
    assert calls[0]["additionalModelRequestFields"] == {"thinking": {"type": "adaptive"}, "output_config": {"effort": "high"}}
    assert out.text == "ok"
    BedrockModel("deepseek.v3.2", reasoning_effort="high", client=client).generate([Message("user", "hi")])
    assert calls[1]["additionalModelRequestFields"] == {"reasoning_effort": "high"}


def test_run_cost_sums_finished_problems(tmp_path):
    import json

    from autoformal.run import run_cost

    f = tmp_path / "results.jsonl"
    assert run_cost(f, [2.2, 13.2]) == 0.0
    f.write_text("\n".join(json.dumps({"input_tokens": 1_000_000, "output_tokens": o}) for o in (500_000, 1_500_000)) + "\n")
    assert abs(run_cost(f, [2.2, 13.2]) - (2 * 2.2 + 2 * 13.2)) < 1e-9
