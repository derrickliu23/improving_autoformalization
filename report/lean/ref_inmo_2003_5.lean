def heron (x y z : ℝ) : ℝ :=
  let s : ℝ := (x + y + z) / 2
  Real.sqrt (s * (s - x) * (s - y) * (s - z))

theorem inmo_2003_5
    {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hab : c < a + b) (hbc : a < b + c) (hca : b < c + a) :
    heron (a + b / 2) (b + c / 2) (c + a / 2) ≥
      (9 / 4 : ℝ) * heron a b c := by
  sorry
