from autoformal.benchmarks.export import render
from autoformal.benchmarks.problem import Problem


def _problem(**kw):
    base = dict(id="x_1", benchmark="indimathbench", split="test", informal="Prove that 1 + 1 = 2.",
                header="import Mathlib", formal_statement="theorem t : 1 + 1 = 2", category="Algebra")
    return Problem(**{**base, **kw})


def test_render_puts_the_informal_statement_in_a_comment_before_the_code():
    out = render(_problem(meta={"raw_formal": "import Mathlib\n\ntheorem t : 1 + 1 = 2 := by sorry\n"}))
    assert out.startswith("/-\nindimathbench problem: x_1\nCategory: Algebra")
    assert "Prove that 1 + 1 = 2." in out.split("-/")[0]
    assert out.endswith("import Mathlib\n\ntheorem t : 1 + 1 = 2 := by sorry\n")  # original unchanged


def test_render_falls_back_to_header_plus_sorry_and_cannot_close_the_comment_early():
    out = render(_problem(informal="see /- and -/ here"))
    assert out.count("-/") == 1
    assert "theorem t : 1 + 1 = 2 := by sorry" in out
