import Mathlib
/-! # What picks three planes. Lean 4.15.0, Mathlib v4.15.0. Agent-written (framework session), Dec 28, 2026.
V = the profiles, B = the comparison, q = the charge (step 23): q (u + v) = q u + q v + B u v. turn a x = x + B(a, x) a (F18). Every frame. -/
namespace ThreeForced
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2)
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
def turn (a x : V) : V := x + B a x • a
inductive Made (S : Set V) : V → Prop
  | start {w} : w ∈ S → Made S w
  | fire {u v} : Made S u → Made S v → B u v = 1 → Made S (u + v)
/-- **1. Firing keeps charge.** From a start whose items are all charged, every item made is charged. -/
theorem charge_kept (polar : ∀ u v, q (u + v) = q u + q v + B u v) (S : Set V) (hS : ∀ s ∈ S, q s = 1) : ∀ w, Made B S w → q w = 1 := by
  intro w m
  induction m with
  | start h => exact hS _ h
  | fire _ _ b iu iv => rw [polar, iu, iv, b]; decide
variable (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (polar : ∀ u v, q (u + v) = q u + q v + B u v)
include self sym polar
/-- **2. Two places are exchanged by the register's own turns.** p, p' = two charged places, silent to each other; a = a charged item other
to both (an edge that joins them). Turn by a, then by a + p + p'. This takes p to p' and p' to p; it moves every x that is silent to p and
p' by B(a, x) (p + p'), so it keeps a silent set of places as a set; and it keeps the charge of everything it moves. -/
theorem swap_places (p p' a : V) (qp : q p = 1) (qp' : q p' = 1) (pp : B p p' = 0) (qa : q a = 1) (ap : B a p = 1) (ap' : B a p' = 1) :
    q (a + (p + p')) = 1 ∧ turn B (a + (p + p')) (turn B a p) = p' ∧ turn B (a + (p + p')) (turn B a p') = p ∧
    ∀ x, B p x = 0 → B p' x = 0 → turn B (a + (p + p')) (turn B a x) = x + B a x • (p + p') ∧ q (x + B a x • (p + p')) = q x := by
  have ac : B a (p + p') = 0 := by rw [map_add, ap, ap']; decide
  have qc : q (p + p') = 0 := by rw [polar, qp, qp', pp]; decide
  have gen : ∀ x, B p x = 0 → B p' x = 0 → turn B (a + (p + p')) (turn B a x) = x + B a x • (p + p') := by
    intro x h1 h2
    have cx : B (p + p') x = 0 := by rw [map_add, LinearMap.add_apply, h1, h2, add_zero]
    have pa : B p a = 1 := by rw [sym]; exact ap
    have pa' : B p' a = 1 := by rw [sym]; exact ap'
    have k : B (a + (p + p')) (x + B a x • a) = B a x := by
      simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, self, h1, h2, pa, pa', mul_zero, add_zero, zero_add]
      rcases bit (B a x) with h | h <;> rw [h] <;> decide
    simp only [turn, k]
    rcases bit (B a x) with h | h
    · simp [h]
    · simp only [h, one_smul]
      calc x + a + (a + (p + p')) = x + (a + a) + (p + p') := by abel
        _ = x + (p + p') := by rw [two, add_zero]
  have pself : B p p = 0 := self p
  refine ⟨by rw [polar, qa, qc, ac]; decide, ?_, ?_, fun x h1 h2 => ⟨gen x h1 h2, ?_⟩⟩
  · have := gen p pself (by rw [sym]; exact pp); rw [this, ap, one_smul, ← add_assoc, two, zero_add]
  · have := gen p' pp (self p'); rw [this, ap', one_smul, add_comm p p', ← add_assoc, two, zero_add]
  · have cx : B x (p + p') = 0 := by rw [map_add, sym x p, sym x p', h1, h2, add_zero]
    rcases bit (B a x) with h | h
    · simp [h]
    · rw [h, one_smul, polar, qc, cx]; ring
end ThreeForced
#print axioms ThreeForced.charge_kept
#print axioms ThreeForced.swap_places
