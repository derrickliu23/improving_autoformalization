import Mathlib
noncomputable section

def Stmt : Prop := ∀ (n : ℕ) (p : Fin n → EuclideanSpace ℝ (Fin 2)), Function.Injective p →
    (Finset.image
        (fun IJ : { ij : Fin n × Fin n // ij.fst < ij.snd } =>
          Int.floor ((Real.log (dist (p IJ.val.fst) (p IJ.val.snd))) / Real.log 2))
        (Finset.univ : Finset { ij : Fin n × Fin n // ij.fst < ij.snd })).card
      < 2 * n

-- n = 0 gives 0 < 0.
example : ¬ Stmt := by
  intro h
  have := h 0 (fun i => i.elim0) (fun i => i.elim0)
  simp at this
