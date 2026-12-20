import Mathlib

open Real

theorem inmo_2023_5 (n : ℕ) (hn : 1 ≤ n) (points : Fin n → EuclideanSpace ℝ (Fin 2))
    (h_distinct : Function.Injective points) :
    (Finset.image (fun p : Fin n × Fin n =>
        ⌊log (dist (points p.1) (points p.2)) / log 2⌋)
      ((Finset.univ : Finset (Fin n × Fin n)).filter (fun p => p.1 ≠ p.2))).card < 2 * n := by
  sorry
