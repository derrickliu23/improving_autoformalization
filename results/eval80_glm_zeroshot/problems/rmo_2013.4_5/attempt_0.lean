import Mathlib
open EuclideanGeometry
open scoped Topology

theorem rmo_2013_4_5
    (A B C : EuclideanSpace ℝ (Fin 2))
    (hBC : B ≠ C)
    (hABC : ¬ Collinear ℝ {A, B, C}) :
    let tABC : Triangle (EuclideanSpace ℝ (Fin 2)) := ⟨A, B, C, hABC⟩
    let H := tABC.orthocenter
    let P_ref := reflection A (lineThrough B C hBC)
    let hABP : ¬ Collinear ℝ {A, B, P_ref} := by sorry
    let tABP : Triangle _ := ⟨A, B, P_ref, hABP⟩
    let cABP := tABP.circumscribedCircle
    let hACP : ¬ Collinear ℝ {A, C, P_ref} := by sorry
    let tACP : Triangle _ := ⟨A, C, P_ref, hACP⟩
    let cACP := tACP.circumscribedCircle
    let hBH : B ≠ H := by sorry
    let hCH : C ≠ H := by sorry
    ∀ (Q R : EuclideanSpace ℝ (Fin 2)),
      Q ∈ lineThrough B H hBH →
      Q ∈ cABP ∧ Q ≠ B →
      R ∈ lineThrough C H hCH →
      R ∈ cACP ∧ R ≠ C →
      let tPQR : Triangle _ := ⟨P_ref, Q, R, by sorry⟩
      tPQR.incenter = H := by sorry
