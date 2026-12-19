import Mathlib

open EuclideanGeometry

/-- Represents a circle in the plane with center and radius -/
def Circle (α : Type*) [NormedAddTorsor ℝ α] := { center : α, radius : ℝ, radius_pos : 0 < radius }

/-- Point of external tangency between two circles -/
def ExternallyTouchingAt {α : Type*} [NormedAddTorsor ℝ α] (Γ₁ Γ₂ : Circle α) (R : α) : Prop :=
  dist Γ₁.center Γ₂.center = Γ₁.radius + Γ₂.radius ∧ R ∈ sphere Γ₁.center Γ₁.radius ∧ R ∈ sphere Γ₂.center Γ₂.radius ∧
  ∃ t ∈ Ioi 0, R = Γ₁.center + t • (Γ₂.center - Γ₁.center)

/-- Line tangent to a circle at a point -/
def TangentLineAt {α : Type*} [NormedAddTorsor ℝ α] (l : affineMap ℝ α ℝ) (Γ : Circle α) (P : α) : Prop :=
  P ∈ l.univ ∧ ∀ X ∈ l.univ, X ≠ P → dist Γ.center P ≤ dist Γ.center X

/-- The center of a circle lies on a given line -/
def LinePassesThroughCenter {α : Type*} [NormedAddTorsor ℝ α] (l : affineMap ℝ α ℝ) (O : α) : Prop :=
  O ∈ l.univ

/-- Two lines intersect at a point and are not parallel -/
def IntersectAtNonParallel {α : Type*} [NormedAddTorsor ℝ α] (l₁ l₂ : affineMap ℝ α ℝ) (K : α) : Prop :=
  K ∈ l₁.univ ∧ K ∈ l₂.univ ∧ ¬AffineSubspace.direction (l₁.univ) ≤ AffineSubspace.direction (l₂.univ)

theorem inmo_2013_1 :
  ∀ {α : Type*} [NormedAddTorsor ℝ α] [CompleteSpace α] [UniqueMetricMidpointSet α],
    ∀ (Γ₁ Γ₂ : Circle α) (R P Q O₁ O₂ K : α) (l₁ l₂ : affineMap ℝ α ℝ),
      O₁ = Γ₁.center →
      O₂ = Γ₂.center →
      ExternallyTouchingAt Γ₁ Γ₂ R →
      TangentLineAt l₁ Γ₂ P →
      LinePassesThroughCenter l₁ O₁ →
      TangentLineAt l₂ Γ₂ Q →
      LinePassesThroughCenter l₂ O₂ →
      IntersectAtNonParallel l₁ l₂ K →
      dist K P = dist K Q →
      dist P Q = dist Q R ∧ dist Q R = dist R P :=
by sorry
