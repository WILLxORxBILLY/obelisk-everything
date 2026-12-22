import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

namespace OwnHull
/-- Constancy of one nonconstant word parity contradicts coverage. -/
theorem parity_obstruction {X W : Type} (read : X → W) (parity : W → Bool)
    (nontrivial : Function.Surjective parity)
    (recovers : ∃ d : {b // ∃ _ : X, () = b} → Bool,
      ∀ x : X, d ⟨(),x,rfl⟩ = parity (read x)) :
    ¬ Function.Surjective read := by
  intro sur
  have h := (Obelisk.recovery_iff_constant_on_fibres
    (fun _ : X => ()) (fun x => parity (read x))).mp recovers
  obtain ⟨u,hu⟩ := nontrivial true
  obtain ⟨v,hv⟩ := nontrivial false
  obtain ⟨x,rfl⟩ := sur u
  obtain ⟨y,rfl⟩ := sur v
  have e := h x y rfl
  simp [hu,hv] at e

/-- The floor counts one affine coefficient and at least four per other block. -/
theorem support_floor (affine other mass c : ℕ)
    (blocks : affine + other = 41*c) (lower : affine + 4*other ≤ mass) :
    164*c ≤ mass + 3*affine := by omega

/-- Propagation of a rank-four minor or a higher degree term. -/
theorem jump (affine other mass c : ℕ)
    (blocks : affine + other = 41*c)
    (loss : affine + 4*other + 12*(5*c) ≤ mass ∨
            affine + 4*other + 4*(16*c) ≤ mass) :
    224*c ≤ mass + 3*affine := by omega

/-- An affine 30-flat in dimension 33 has seven nonzero normal vectors.
    A triple whose seven sums are distinct, nonzero and admissible cannot
    exist if no line extends. -/
theorem no_plane {V : Type} (add : V → V → V) (ok : V → Prop)
    (blocked : ∀ x y z, ok x → ok y → ok (add x y) → ok z →
      ok (add x z) → ok (add y z) → ¬ ok (add (add x y) z)) :
    ¬ ∃ x y z, ok x ∧ ok y ∧ ok z ∧ ok (add x y) ∧
      ok (add x z) ∧ ok (add y z) ∧ ok (add (add x y) z) := by
  rintro ⟨x,y,z,hx,hy,hz,hxy,hxz,hyz,hxyz⟩
  exact blocked x y z hx hy hxy hz hxz hyz hxyz

/-- Sizes for the successive-point argument in dimension six. -/
theorem fifteen (m : ℕ) (h : m < 15) :
    m < 63 ∧ 2*m < 62 ∧ 4*m < 60 := by omega

/-- A derivative witness on an odd three-cube cannot have zero correlation. -/
theorem odd_cube (m k : ℤ) (odd : m = 2*k + 1) : 8 - 2*m ≠ 0 := by omega

open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms parity_obstruction
#print axioms support_floor
#print axioms jump
#print axioms no_plane
#print axioms fifteen
#print axioms odd_cube
#print axioms future
end OwnHull

namespace OwnHull
/-- The maximal correlation cannot be a single product of two
    correlations whose magnitudes are bounded by the same strict maximum. -/
theorem two_terms (a b m : ℚ) (ha : -m ≤ a ∧ a ≤ m)
    (hb : -m ≤ b ∧ b ≤ m) (hm : 0 < m ∧ m < 1) :
    -m < a*b ∧ a*b < m := by
  have h₁ := mul_nonneg (sub_nonneg.mpr ha.2) (sub_nonneg.mpr hb.2)
  have h₂ := mul_nonneg (show 0 ≤ m+a by linarith) (show 0 ≤ m+b by linarith)
  have h₃ := mul_nonneg (show 0 ≤ m+a by linarith) (sub_nonneg.mpr hb.2)
  have h₄ := mul_nonneg (sub_nonneg.mpr ha.2) (show 0 ≤ m+b by linarith)
  have h₅ := mul_pos hm.1 (sub_pos.mpr hm.2)
  constructor <;> nlinarith

/-- A line-free list cannot contain a two-dimensional normal space. -/
theorem no_line {V : Type} (add : V → V → V) (ok : V → Prop)
    (h : ∀ x y, ok x → ok y → ¬ ok (add x y)) :
    ¬ ∃ x y, ok x ∧ ok y ∧ ok (add x y) := by
  rintro ⟨x,y,hx,hy,hxy⟩
  exact h x y hx hy hxy
#print axioms two_terms
#print axioms no_line
end OwnHull
