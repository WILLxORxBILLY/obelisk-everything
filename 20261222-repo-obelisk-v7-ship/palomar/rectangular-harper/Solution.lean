module

public import Harper

/-! Proofs of the Clifford statements. -/

@[expose] public section
noncomputable section

open RH
open scoped InnerProductSpace
namespace Clifford
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [FiniteDimensional ℂ H] {l r s : ℕ}
variable (G : Letters H l) (E : Fin r → H) (F : Fin s → H)

/-- The rectangular estimate, uniform in the number of generators. -/
theorem rectangular (he : Frame E) (hf : Frame F) :
    G.S E F ≤ min (2*(r:ℝ)*s) ((r:ℝ)*s+r+s) :=
  G.rectangular E F he hf

/-- The entropic estimate for total rank at most eight. -/
theorem rankEight (he : Frame E) (hf : Frame F) (hd : r+s ≤ 8) :
    G.S E F * Real.log 2 ≤ (↑(r+s) : ℝ) * Real.log (↑(r+s)) :=
  G.rankEight E F he hf hd

/-- Projection form with arbitrary shift n. -/
theorem projectionHarper (n : ℕ) (he : Frame E) (hf : Frame F)
    (h : G.Quiet E) (k : G.Quiet F) (o : ∀ a b, ⟪F b,E a⟫_ℂ = 0)
    (hp : 0 < r+s) (hd : r+s ≤ 8) :
    (↑(r+s) : ℝ) * Real.log ((2:ℝ)^n / (↑(r+s) : ℝ)) ≤ G.energy E F n * Real.log 2 :=
  G.projectionHarper E F n he hf h k o hp hd

/-- The two-dimensional Pauli example attains S = 2 with two rank-one frames. -/
theorem projection_witness :
    ∃ (L : Letters (EuclideanSpace ℂ Bool) 2) (u v : Fin 1 → EuclideanSpace ℂ Bool),
      Frame u ∧ Frame v ∧ L.Quiet u ∧ L.Quiet v ∧ (∀ a b, ⟪v b,u a⟫_ℂ = 0) ∧ L.S u v = 2 :=
  ⟨twoLetters, axis true, axis false, RH.projection_witness⟩

end Clifford
