import Mathlib

open EuclideanGeometry Real

theorem rmo_2014_4_5
    (A B C : EuclideanSpace ℝ (Fin 2))
    (hND : ¬ Collinear ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2))))
    (hAcuteA : angle B A C < π / 2)
    (hAcuteB : angle A B C < π / 2)
    (hAcuteC : angle A C B < π / 2)
    (I : EuclideanSpace ℝ (Fin 2))
    (hI : I = (dist B C / (dist B C + dist C A + dist A B)) • A +
              (dist C A / (dist B C + dist C A + dist A B)) • B +
              (dist A B / (dist B C + dist C A + dist A B)) • C)
    (D : EuclideanSpace ℝ (Fin 2))
    (hD_seg : ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ D = (1 - t) • B + t • C)
    (hD : dist B D = (dist B C + dist A B - dist C A) / 2)
    (E : EuclideanSpace ℝ (Fin 2))
    (hE_seg : ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ E = (1 - t) • A + t • B)
    (hE : dist B E = (dist A B + dist B D - dist A D) / 2)
    (F : EuclideanSpace ℝ (Fin 2))
    (hF_seg : ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ F = (1 - t) • C + t • D)
    (hF : dist C F = (dist A C + dist C D - dist A D) / 2)
    : ∃ (O : EuclideanSpace ℝ (Fin 2)) (r : ℝ),
        dist O B = r ∧ dist O E = r ∧ dist O I = r ∧ dist O F = r := by
  sorry
