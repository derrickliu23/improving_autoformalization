import Mathlib

def IsValidStromino (s : Finset (Fin 5 × Fin 5)) : Prop :=
  (∃ (r : Fin 5) (c : Fin 3),
    s = {(r, (⟨c.val, by omega⟩ : Fin 5)),
         (r, (⟨c.val + 1, by omega⟩ : Fin 5)),
         (r, (⟨c.val + 2, by omega⟩ : Fin 5))}) ∨
  (∃ (r : Fin 3) (c : Fin 5),
    s = {((⟨r.val, by omega⟩ : Fin 5), c),
         ((⟨r.val + 1, by omega⟩ : Fin 5), c),
         ((⟨r.val + 2, by omega⟩ : Fin 5), c)})

theorem inmo_2020_6 :
    ¬∃ (strominos : Fin 16 → Finset (Fin 5 × Fin 5)),
      (∀ k, IsValidStromino (strominos k)) ∧
      (∀ cell : Fin 5 × Fin 5,
        1 ≤ (Finset.univ.filter (fun k : Fin 16 => cell ∈ strominos k)).card ∧
        (Finset.univ.filter (fun k : Fin 16 => cell ∈ strominos k)).card ≤ 2) := by sorry
