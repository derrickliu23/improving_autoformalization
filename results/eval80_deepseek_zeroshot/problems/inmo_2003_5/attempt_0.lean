import Mathlib

theorem inmo_2003_5 (a b c : ℝ) (ha : a > 0) (hb : b > 0) (hc : c > 0) (h1 : a + b > c) (h2 : b + c > a) (h3 : c + a > b) :
    let s := (a + b + c) / 2 in
    let area_abc := Real.sqrt (s * (s - a) * (s - b) * (s - c)) in
    let a1 := a + b / 2 in
    let b1 := b + c / 2 in
    let c1 := c + a / 2 in
    let s1 := (a1 + b1 + c1) / 2 in
    let area_a1b1c1 := Real.sqrt (s1 * (s1 - a1) * (s1 - b1) * (s1 - c1)) in
    area_a1b1c1 ≥ (9/4 : ℝ) * area_abc := by
  sorry
