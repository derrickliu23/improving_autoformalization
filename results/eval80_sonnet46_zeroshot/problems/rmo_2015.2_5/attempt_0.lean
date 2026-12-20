import Mathlib

open EuclideanGeometry

theorem rmo_2015_2_5
    (A B C D E O₁ O₂ : EuclideanSpace ℝ (Fin 2))
    (r₁ r₂ : ℝ)
    -- A and B lie on Γ (center O₁, radius r₁)
    (hAΓ : dist A O₁ = r₁)
    (hBΓ : dist B O₁ = r₁)
    -- A and B lie on Σ (center O₂, radius r₂)
    (hAΣ : dist A O₂ = r₂)
    (hBΣ : dist B O₂ = r₂)
    -- A and B are distinct
    (hAB : A ≠ B)
    -- Center of Σ lies on Γ
    (hO₂Γ : dist O₂ O₁ = r₁)
    -- C lies on Γ
    (hCΓ : dist C O₁ = r₁)
    -- D lies on Σ
    (hDΣ : dist D O₂ = r₂)
    -- C, B, D are collinear
    (hCBD : Collinear ℝ ({C, B, D} : Set (EuclideanSpace ℝ (Fin 2))))
    -- E lies on Σ
    (hEΣ : dist E O₂ = r₂)
    -- DE is parallel to AC
    (hpar : ∃ k : ℝ, E - D = k • (C - A))
    : dist A E = dist A B := by sorry
