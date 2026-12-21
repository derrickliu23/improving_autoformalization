import Mathlib

noncomputable section
open Real EuclideanGeometry

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- Three of the reference's hypotheses (verbatim) are already contradictory.
example (A B C D : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (s : Affine.Simplex ℝ P 2)
    (h_circ_ABC : s.points = ![A, B, C])
    (h_circ_ABD : s.points = ![A, B, D])
    (h_circ_ACD : s.points = ![A, C, D]) : False := by
  have h1 := congrFun (h_circ_ABC.symm.trans h_circ_ABD) 2
  have h2 := congrFun (h_circ_ABD.symm.trans h_circ_ACD) 1
  simp at h1 h2
  subst h2
  have := hABC.injective.ne (show (1 : Fin 3) ≠ 2 by decide)
  simp at this
