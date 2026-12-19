import Mathlib

open EuclideanGeometry

theorem rmo_2015_2_5
    (Γ Σ : MetricSphere (EuclideanSpace ℝ (Fin 2)))
    (A B C D E : EuclideanSpace ℝ (Fin 2))
    (hAB : A ≠ B)
    (hAΓ : A ∈ Γ)
    (hBΓ : B ∈ Γ)
    (hAΣ : A ∈ Σ)
    (hBΣ : B ∈ Σ)
    (hCenterΣΓ : Σ.center ∈ Γ)
    (hCΓ : C ∈ Γ)
    (hDΣ : D ∈ Σ)
    (hEΣ : E ∈ Σ)
    (hCollinear : Collinear ℝ {C, B, D})
    (hParallel : Parallel (affineSpan ℝ {A, C}) (affineSpan ℝ {D, E})) :
    dist A E = dist A B :=
by sorry
