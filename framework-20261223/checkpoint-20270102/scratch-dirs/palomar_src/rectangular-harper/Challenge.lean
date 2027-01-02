module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Rectangular Clifford transition bounds

For two complex orthonormal frames, S sums squared matrix elements of a family of
self-adjoint Clifford generators. No relation between the two frames is required
for the rectangular estimate. For the energy inequality they span orthogonal
subspaces with zero within-frame matrix elements. All logarithms are natural.
-/

@[expose] public section
noncomputable section

open scoped InnerProductSpace
namespace RH
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {l r s : ℕ}

/-- Self-adjoint generators with anticommutator twice the Kronecker delta. -/
structure Letters (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] (l : ℕ) where
  g : Fin l → H →L[ℂ] H
  adj : ∀ i x y, ⟪g i x,y⟫_ℂ = ⟪x,g i y⟫_ℂ
  car : ∀ i j x, g i (g j x) + g j (g i x) = if i = j then (2:ℂ) • x else 0
/-- An ordered orthonormal family. -/
def Frame (E : Fin r → H) := ∀ a c, ⟪E a,E c⟫_ℂ = if a = c then 1 else 0
namespace Letters
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)
/-- Transition amplitude for one generator. -/
def X (x y : H) (i : Fin l) := ⟪x,G.g i y⟫_ℂ
/-- Total transition mass for two vectors. -/
def T (x y : H) : ℝ := ∑ i, Complex.normSq (G.X x y i)
/-- Transition mass from a vector to a frame. -/
def row (F : Fin s → H) (x : H) := ∑ b, G.T x (F b)
/-- Transition mass between frames. -/
def S := ∑ a, G.row F (E a)
/-- Projection onto the span of an orthonormal frame. -/
def project (E : Fin r → H) (x : H) := ∑ a, ⟪E a,x⟫_ℂ • E a
/-- For the sum P of the projections, nP minus half the sum of its conjugates. -/
def number (n : ℕ) (x : H) := (n:ℂ) • (project E x + project F x) -
  (2:ℂ)⁻¹ • ∑ i, G.g i (project E (G.g i x) + project F (G.g i x))
/-- Trace of this operator along the two frames. -/
def energy (n : ℕ) := (∑ a, (⟪E a,G.number E F n (E a)⟫_ℂ).re) +
  ∑ b, (⟪F b,G.number E F n (F b)⟫_ℂ).re
/-- Every generator has zero compression to this frame. -/
def Quiet := ∀ a c i, G.X (E a) (E c) i = 0
end Letters
end RH

open RH
open scoped InnerProductSpace
namespace Clifford
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [FiniteDimensional ℂ H] {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

/-- The rectangular estimate, uniform in the number of generators. -/
theorem rectangular (he : Frame E) (hf : Frame F) :
    G.S E F ≤ min (2*(r:ℝ)*s) ((r:ℝ)*s+r+s) :=
  by sorry

/-- The entropic estimate for total rank at most eight. -/
theorem rankEight (he : Frame E) (hf : Frame F) (hd : r+s ≤ 8) :
    G.S E F * Real.log 2 ≤ (↑(r+s) : ℝ) * Real.log (↑(r+s)) :=
  by sorry

/-- Projection form with arbitrary shift n. -/
theorem projectionHarper (n : ℕ) (he : Frame E) (hf : Frame F)
    (h : G.Quiet E) (k : G.Quiet F) (o : ∀ a b, ⟪F b,E a⟫_ℂ = 0)
    (hp : 0 < r+s) (hd : r+s ≤ 8) :
    (↑(r+s) : ℝ) * Real.log ((2:ℝ)^n / (↑(r+s) : ℝ)) ≤ G.energy E F n * Real.log 2 :=
  by sorry

/-- The two-dimensional Pauli example attains S = 2 with two rank-one frames. -/
theorem projection_witness :
    ∃ (L : Letters (EuclideanSpace ℂ Bool) 2) (u v : Fin 1 → EuclideanSpace ℂ Bool),
      Frame u ∧ Frame v ∧ L.Quiet u ∧ L.Quiet v ∧ (∀ a b, ⟪v b,u a⟫_ℂ = 0) ∧ L.S u v = 2 :=
  by sorry

end Clifford
