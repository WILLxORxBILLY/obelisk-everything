import Mathlib
/-! # A step that carries. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, turn a x = x + B(a, x) a (F18). u, w = two places, e = the charge of the edge that joins them. Every net. -/
namespace Carry
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
def turn (a x : V) : V := x + B a x • a
theorem fixed (a x : V) (h : B a x = 0) : turn B a x = x := by simp [turn, h]
theorem moved (a x : V) (h : B a x = 1) : turn B a x = x + a := by simp [turn, h]
/-- **1. Only one turn carries x to y: the turn by x + y.** That is what the firing of x and y leaves (`produce`). -/
theorem only_one_turn (z x y : V) (ne : x ≠ y) (h : turn B z x = y) : z = x + y := by
  have c : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  rcases c (B z x) with k | k
  · rw [fixed B z x k] at h; exact absurd h ne
  · rw [moved B z x k] at h; rw [← h, ← add_assoc, two, zero_add]
/-- **2. If x and y are other, that turn exchanges them.** -/
theorem exchanges (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (x y : V) (h : B x y = 1) : turn B (x + y) x = y ∧ turn B (x + y) y = x := by
  constructor
  · rw [moved B _ _ (by simp [self, sym y x, h]), ← add_assoc, two, zero_add]
  · rw [moved B _ _ (by simp [self, h]), add_comm x y, ← add_assoc, two, zero_add]
/-- **3. If x and y are silent to each other, no single turn by their firing does it** (nothing fires): a step from place to place goes by way of the edge. -/
theorem places_need_the_edge (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (x y z : V) (ne : x ≠ y) (h : B x y = 0) : turn B z x ≠ y := by
  intro k; have := only_one_turn B z x y ne k; subst this
  have : B (x + y) x = 0 := by simp [self, sym y x, h]
  rw [fixed B _ _ this] at k; exact ne k
/-- the step, link by link: the turn by u + e, then the turn by e + w -/
def step (u e w x : V) : V := turn B (e + w) (turn B (u + e) x)
variable (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (u e w : V) (ue : B u e = 1) (ew : B e w = 1) (uw : B u w = 0)
include self sym ue ew uw
/-- **4. The step takes u to w, and w to u.** -/
theorem carries : step B u e w u = w ∧ step B u e w w = u := by
  have a := exchanges B self sym u e ue
  have b := exchanges B self sym e w ew
  constructor
  · rw [step, a.1, b.1]
  · have k : B (u + e) w = 1 := by simp [uw, ew]
    have k2 : B (e + w) (w + (u + e)) = 1 := by
      simp only [map_add, LinearMap.add_apply, self, sym w e, sym e u, sym w u, ue, ew, uw]; decide
    rw [step, moved B _ _ k, moved B _ _ k2]
    calc w + (u + e) + (e + w) = u + (w + w) + (e + e) := by abel
      _ = u := by rw [two, two, add_zero, add_zero]
/-- **5. The step back undoes it.** -/
theorem back (x : V) : step B w e u (step B u e w x) = x := by
  have k : B (u + e) (e + w) = 0 := by simp only [map_add, LinearMap.add_apply, self, ue, ew, uw]; decide
  have k' : B (e + w) (u + e) = 0 := by rw [sym]; exact k
  have tt : ∀ a x : V, turn B a (turn B a x) = x := fun a x => by
    simp only [turn, map_add, map_smul, self, smul_eq_mul, mul_zero, add_zero]; rw [add_assoc, two, add_zero]
  have cm : ∀ x, turn B (e + w) (turn B (u + e) x) = turn B (u + e) (turn B (e + w) x) := fun x => by
    simp only [turn, map_add, map_smul, smul_eq_mul] at *
    simp only [map_add, LinearMap.add_apply] at k k'
    have : ∀ c : ZMod 2, c * 0 = 0 := by simp
    simp only [LinearMap.add_apply, k, k', this, add_zero]; abel
  show turn B (e + u) (turn B (w + e) (turn B (e + w) (turn B (u + e) x))) = x
  rw [add_comm w e, tt, add_comm e u, tt]
omit self sym ue ew uw in
/-- **6. It leaves alone everything that is silent to u, e and w:** so every other place. On the places a step is an exchange of two. -/
theorem others_stay (x : V) (h1 : B u x = 0) (h2 : B e x = 0) (h3 : B w x = 0) : step B u e w x = x := by
  rw [step, fixed B _ x (by simp [h1, h2]), fixed B _ x (by simp [h2, h3])]
omit w sym ew uw self in
/-- **7. The turn by the edge alone does not carry:** it makes u into u + e -/
theorem edge_alone (sym : ∀ x y, B x y = B y x) : turn B e u = u + e := moved B e u (by rw [sym]; exact ue)
end Carry
#print axioms Carry.only_one_turn
#print axioms Carry.exchanges
#print axioms Carry.places_need_the_edge
#print axioms Carry.carries
#print axioms Carry.back
#print axioms Carry.others_stay
