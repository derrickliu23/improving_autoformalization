import Mathlib
import Mathlib.Data.Real.Basic

open Locale.Geometry

-- Define the problem using Euclidean plane geometry
-- We work in ℝ² with the standard inner product and norm.

/-- Represents a point in the Euclidean plane. -/
def Point := ℝ × ℝ

/-- Vector difference between two points. -/
def Vec (P Q : Point) := (P.1 - Q.1, P.2 - Q.2)

/-- Dot product of two vectors. -/
def dot (v w : ℝ × ℝ) : ℝ := v.1 * w.1 + v.2 * w.2

/-- Norm squared of a vector. -/
def normSq (v : ℝ × ℝ) : ℝ := dot v v

/-- Angle between two vectors (in radians), defined via arccos of cosine formula. -/
def angle (u v : Point) (A : Point) : ℝ :=
  Real.arccos (dot (Vec u A) (Vec v A) / (√(normSq (Vec u A)) * √(normSq (Vec v A))))

/-- Predicate for right angle at A. -/
def isRightAngleAt (A B C : Point) : Prop :=
  dot (Vec B A) (Vec C A) = 0

/-- Predicate for AB = AC (equal lengths). -/
def equalLengths (A B C : Point) : Prop :=
  normSq (Vec B A) = normSq (Vec C A)

/-- Points B, D, E, C are collinear and on segment BC with BD:DE:EC = 3:5:4. -/
def pointOnSegment (P B C : Point) : Prop :=
  ∃ t ∈ Icc (0 : ℝ) 1, P = (B.1 + t * (C.1 - B.1), B.2 + t * (C.2 - B.2))

def hasRatio (B D E C : Point) : Prop :=
  ∃ (bd de ec : ℝ), bd / de = 3 / 5 ∧ de / ec = 5 / 4 ∧
    (∃ tD tE ∈ Icc (0 : ℝ) 1, tD < tE ∧
      D = (B.1 + tD * (C.1 - B.1), B.2 + tD * (C.2 - B.2)) ∧
      E = (B.1 + tE * (C.1 - B.1), B.2 + tE * (C.2 - B.2)) ∧
      normSq (Vec D B) = bd^2 ∧
      normSq (Vec E D) = de^2 ∧
      normSq (Vec C E) = ec^2)

/-- We fix coordinates for simplicity: place A at (0,0), B at (1,0), C at (0,1) — but wait, AB = AC and angle A = 90°.
  So better: place A at (0,0), B at (a,a), C at (a,-a)? No — need right angle at A and AB = AC.

  Let’s place: A = (0, 0), B = (1, 0), C = (0, 1) → then AB ≠ AC.

  Instead: A = (0,0), B = (a, 0), C = (0, a) → then AB = AC = a, angle at A is 90°.

  Then BC is from (a,0) to (0,a). Parametrize BC: (a - a*t, a*t) for t ∈ [0,1].

  Then BD : DE : EC = 3:5:4 → total parts = 12. So D is at 3/12 = 1/4 along BC? But BD = 3 parts, so D divides BC in ratio 3:9? Wait: BD:DE:EC = 3:5:4 → BD = 3k, DE = 5k, EC = 4k → BC = 12k.

  So from B to C: D is at distance 3k from B, E at 8k from B.

  So parameter t = distance from B divided by total length.

  But easier: affine parameter: from B to C, vector (-a, a), length √(2)a = 12k → k = √2 a / 12.

  But we can work directly with parameter t ∈ [0,1], t = (distance from B) / (length BC) → but since uniform speed, t_D = 3/12 = 1/4, t_E = (3+5)/12 = 8/12 = 2/3.

  So:
    D = B + (1/4)(C - B) = (a,0) + (1/4)(-a,a) = (a - a/4, 0 + a/4) = (3a/4, a/4)
    E = B + (2/3)(C - B) = (a,0) + (2/3)(-a,a) = (a - 2a/3, 0 + 2a/3) = (a/3, 2a/3)

  Then compute vectors AD and AE, then angle between them.

  Vector AD = (3a/4, a/4), AE = (a/3, 2a/3)

  Dot product = (3a/4)(a/3) + (a/4)(2a/3) = (3a²/12) + (2a²/12) = (5a²)/12

  |AD|² = (9a²/16) + (a²/16) = 10a²/16 = 5a²/8
  |AE|² = (a²/9) + (4a²/9) = 5a²/9

  |AD||AE| = √(5a²/8 * 5a²/9) = (5a²) / √(72) = (5a²)/(6√2)

  cos θ = (5a²/12) / (5a²/(6√2)) = (1/12) * (6√2) = √2 / 2 → θ = 45°

  So angle DAE is 45 degrees.

  But we need to formalize this without computation — or rather, to state the theorem in Lean.

  We state it using vectors and angles.
-/

/-- The main theorem for problem rmo_2013.1_5 -/
theorem rmo_2013_1_5 : 
  ∀ (A B C D E : Point),
    isRightAngleAt A B C ∧
    equalLengths A B C ∧
    pointOnSegment D B C ∧
    pointOnSegment E B C ∧
    hasRatio B D E C
    → angle D E A = π / 4 :=
by sorry
