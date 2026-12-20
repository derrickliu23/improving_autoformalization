import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2018_3
    (Γ₁ Γ₂ : Sphere P)
    (A B C D E F : P)
    -- Γ₁ and Γ₂ intersect at two distinct points A and B
    (hAΓ₁ : A ∈ Γ₁) (hAΓ₂ : A ∈ Γ₂)
    (hBΓ₁ : B ∈ Γ₁) (hBΓ₂ : B ∈ Γ₂)
    (hAB : A ≠ B)
    -- ∠O₁AO₂ is obtuse (O₁ = Γ₁.center, O₂ = Γ₂.center)
    (hangle : ∠ Γ₁.center A Γ₂.center > π / 2)
    -- O₁, A, O₂ are affinely independent (non-collinear), needed for circumcircle
    (hind : AffineIndependent ℝ ![Γ₁.center, A, Γ₂.center])
    -- C is on Γ₁ and on the circumcircle of triangle O₁AO₂, with C ≠ A
    (hCΓ₁ : C ∈ Γ₁)
    (hCΩ : C ∈ (⟨![Γ₁.center, A, Γ₂.center], hind⟩ : Affine.Triangle ℝ P).circumsphere)
    (hCA : C ≠ A)
    -- D is on Γ₂ and on the circumcircle of triangle O₁AO₂, with D ≠ A
    (hDΓ₂ : D ∈ Γ₂)
    (hDΩ : D ∈ (⟨![Γ₁.center, A, Γ₂.center], hind⟩ : Affine.Triangle ℝ P).circumsphere)
    (hDA : D ≠ A)
    -- Non-degeneracy: C ≠ B and D ≠ B so lines CB and DB are proper lines
    (hCB : C ≠ B)
    (hDB : D ≠ B)
    -- E is on Γ₂ and on line CB, with E ≠ B (second intersection of line CB with Γ₂)
    (hEΓ₂ : E ∈ Γ₂)
    (hEline : E ∈ line[ℝ, C, B])
    (hEB : E ≠ B)
    -- F is on Γ₁ and on line DB, with F ≠ B (second intersection of line DB with Γ₁)
    (hFΓ₁ : F ∈ Γ₁)
    (hFline : F ∈ line[ℝ, D, B])
    (hFB : F ≠ B)
    -- Conclusion: C, D, E, F are concyclic
    : Cospherical ({C, D, E, F} : Set P) := by
  sorry
