import Mathlib
/-! On step 242: can one frame hold a crowd on a net? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
om u v = is u other to v: by twos (R = ZMod 2) or with sides (R = the whole numbers). turn w u = u turned by w. No net, no names and no pattern of seats is used in 1 and 2. -/
namespace OneFrame2
variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
def turn (om : V →ₗ[R] V →ₗ[R] R) (w u : V) : V := u + om u w • w
/-- all links of a list turn u, one after the other -/
def turns (om : V →ₗ[R] V →ₗ[R] R) (l : List V) (u : V) : V := l.foldl (fun u w => turn om w u) u
theorem turn_keeps (om : V →ₗ[R] V →ₗ[R] R) (self : ∀ v, om v v = 0) (w u v : V) : om (turn om w u) (turn om w v) = om u v := by
  have anti : om w v = - om v w := by
    have h := self (w + v); simp only [map_add, LinearMap.add_apply, self] at h; linear_combination h
  simp only [turn, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, anti]; ring
/-- **1. Any links, in any order, however named, keep what is other to what.** -/
theorem turns_keep (om : V →ₗ[R] V →ₗ[R] R) (self : ∀ v, om v v = 0) (l : List V) (u v : V) : om (turns om l u) (turns om l v) = om u v := by
  induction l generalizing u v with
  | nil => rfl
  | cons w l ih => simp only [turns, List.foldl_cons] at ih ⊢; rw [ih, turn_keeps om self]
/-- **2. So two things that are other at one place cannot part.** `at_ p t` = the item of kind t at place p. If things at two different places are silent to each other, then two kinds that are other at one place are taken by the links to one and the same place. -/
theorem cannot_part {P K : Type*} (at_ : P → K → V) (om : V →ₗ[R] V →ₗ[R] R) (self : ∀ v, om v v = 0) (l : List V)
    (silent : ∀ p q s t, p ≠ q → om (at_ p s) (at_ q t) = 0) (p p' q' : P) (s t s' t' : K) (other : om (at_ p s) (at_ p t) ≠ 0)
    (go : turns om l (at_ p s) = at_ p' s') (go' : turns om l (at_ p t) = at_ q' t') : p' = q' := by
  by_contra h; apply other; rw [← turns_keep om self l, go, go']; exact silent _ _ _ _ h
/-- **3. The two seats lie equally far apart for x, y and z.** An x in either seat turns a y into a z of the same place, in one of its two seats. -/
theorem one_d (x x' y z z' : V) (hx : x ≠ x') (h : x + y = z ∨ x + y = z') (h' : x' + y = z ∨ x' + y = z') : x - x' = z - z' ∨ x - x' = z' - z := by
  rcases h with h | h <;> rcases h' with h' | h'
  · exact absurd (add_right_cancel (h.trans h'.symm)) hx
  · left; rw [← h, ← h']; abel
  · right; rw [← h, ← h']; abel
  · exact absurd (add_right_cancel (h.trans h'.symm)) hx
/-- **4. By twos one link cannot join the two seats of all three.** If d is other to x and to y, it is silent to x + y. -/
theorem not_all_three {W : Type*} [AddCommGroup W] [Module (ZMod 2) W] (om : W →ₗ[ZMod 2] W →ₗ[ZMod 2] ZMod 2) (x y d : W) (hx : om x d = 1) (hy : om y d = 1) : om (x + y) d = 0 := by
  rw [map_add, LinearMap.add_apply, hx, hy]; decide
end OneFrame2
#print axioms OneFrame2.turns_keep
#print axioms OneFrame2.cannot_part
#print axioms OneFrame2.one_d
#print axioms OneFrame2.not_all_three
