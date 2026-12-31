import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.Module
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
/-! # One comparison can not say both what a thing is and where it is. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 242)
Meanings by odd and even, all in one frame: M. R is the ring of moves of the net: a moves everything one place on along x, b one place on along y. (So the things are alike at every place: X is what an x-thing in the even seat of a place means, a X the same one place on along x.) `two`: by odd and even twice anything is nothing.
Y: a y-thing in the even seat. d: what the odd seat has more: X + d for -x, and Y + d for -y. (It must be the same for both, or a turn by y does not send the two seats of x to the two seats of z.)
go: the going on. It is made of turns by items that are fixed, so it adds up (`go` is linear), and it is alike at every place.
Asked: x goes on by a, and y by b; -x and -y go back (`back_x`, `back_y`: go them, move them on by one, and they are where they were). And what x and y make at a place, X + Y, is the z-thing there, so it goes on by a b.
`four_and_four`: then an x-thing four places on along x means the same as one four places on along y. So places repeat, on every net, also on one without end. `twelve_on`: and twelve places on, everything is as before. So at most 12 x 4 = 48 places can be told apart by where an x-thing is. -/
namespace OneFrame
/-! ## The short reason (the Ellis session's `turns_keep`, `cannot_part`, `not_all_three`, done again here)
V: meanings by odd and even, B: the one comparison, the same both ways, nothing other to itself. -/
section Part
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →+ V →+ ZMod 2)
def turn (w v : V) : V := v + B v w • w
theorem B_smul (a : ZMod 2) (v w : V) : B (a • v) w = a * B v w := by
  fin_cases a
  · show B ((0 : ZMod 2) • v) w = 0 * _; simp
  · show B ((1 : ZMod 2) • v) w = 1 * _; simp
variable {B} (sym : ∀ v w, B v w = B w v) (self : ∀ v, B v v = 0)
include sym self in
theorem turn_keeps (w u v : V) : B (turn B w u) (turn B w v) = B u v := by
  have h : B (turn B w u) w = B u w := by unfold turn; rw [map_add, AddMonoidHom.add_apply, B_smul, self, mul_zero, add_zero]
  have k : B (turn B w u) v = B u v + B u w * B v w := by unfold turn; rw [map_add, AddMonoidHom.add_apply, B_smul, sym w v]
  have l : B (turn B w u) (B v w • w) = B v w * B u w := by rw [sym, B_smul, sym w, h]
  conv_lhs => rw [show turn B w v = v + B v w • w from rfl, map_add, k, l, mul_comm (B v w), add_assoc]
  rw [show ∀ z : ZMod 2, z + z = 0 by decide, add_zero]
/-- any number of turns by any items, one after the other -/
def along (B : V →+ V →+ ZMod 2) : List V → V → V
  | [], v => v
  | w :: l, v => along B l (turn B w v)
include sym self in
theorem turns_keep : ∀ (l : List V) (u v : V), B (along B l u) (along B l v) = B u v
  | [], _, _ => rfl
  | w :: l, u, v => (turns_keep l _ _).trans (turn_keeps sym self w u v)
/-- **Two things that are other can not part.** `at'` says at which place a meaning is. If things at different places are silent to each other, then two that are other are at one place after any turns. -/
theorem cannot_part (sym : ∀ v w, B v w = B w v) (self : ∀ v, B v v = 0) {P : Type*} (at' : V → P) (silent : ∀ u v, at' u ≠ at' v → B u v = 0) (l : List V) (x y : V) (o : B x y = 1) : at' (along B l x) = at' (along B l y) := by
  by_contra h
  have := silent _ _ h
  rw [turns_keep sym self, o] at this
  exact one_ne_zero this
omit [Module (ZMod 2) V] in
/-- a link that is other to x and to y is silent to what they make -/
theorem not_all_three (x y w : V) (a : B x w = 1) (b : B y w = 1) : B (x + y) w = 0 := by
  rw [map_add, AddMonoidHom.add_apply, a, b]; rfl
end Part
variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
theorem four_and_four (two : (2 : R) = 0) (a b a' : R) (ha : a' * a = 1) (X Y d : M) (go : M →ₗ[R] M)
    (on_x : go X = a • X) (on_y : go Y = b • Y) (on_z : go (X + Y) = (a * b) • (X + Y))
    (back_x : a • go (X + d) = X + d) (back_y : b • go (Y + d) = Y + d) : a ^ 4 • X = b ^ 4 • X := by
  have t : ∀ m : M, (2 : R) • m = 0 := fun m => by rw [two, zero_smul]
  have r1 : (a + a * b) • X + (b + a * b) • Y = 0 := by
    rw [map_add, on_x, on_y] at on_z
    linear_combination (norm := module) on_z + (a * b) • t (X + Y)
  have q1 : (a ^ 2 + a ^ 2 * b) • X + (b ^ 2 + a * b ^ 2) • Y = 0 := by
    have := congrArg go r1
    rw [map_add, map_smul, map_smul, on_x, on_y, map_zero] at this
    linear_combination (norm := module) this
  have gx : a • go d = (a ^ 2 + 1) • X + d := by
    rw [map_add, on_x] at back_x
    linear_combination (norm := module) back_x - (a ^ 2) • t X
  have gy : b • go d = (b ^ 2 + 1) • Y + d := by
    rw [map_add, on_y] at back_y
    linear_combination (norm := module) back_y - (b ^ 2) • t Y
  have r2 : (a ^ 2 * b + b) • X + (a * b ^ 2 + a) • Y + (a + b) • d = 0 := by
    linear_combination (norm := module) a • gy - b • gx + (a * b ^ 2 + a) • t Y + a • t d
  have q2 : (a ^ 2 * (a ^ 2 * b + b) + (a + b) * (a ^ 2 + 1)) • X + (a ^ 2 * b ^ 3 + a ^ 2 * b) • Y + (a + b) • d = 0 := by
    have := congrArg go r2
    rw [map_add, map_add, map_smul, map_smul, map_smul, on_x, on_y, map_zero] at this
    linear_combination (norm := module) a • this - (a + b) • gx
  have k : (a * (a ^ 4 + b ^ 4)) • X = 0 := by
    linear_combination (norm := module) ((1) * a ^ 0 * b ^ 1 + (1) * a ^ 0 * b ^ 2 + (1) * a ^ 0 * b ^ 3 + (1) * a ^ 1 * b ^ 0 + (1) * a ^ 1 * b ^ 2 + (1) * a ^ 2 * b ^ 1 + (2) * a ^ 2 * b ^ 3 + (1) * a ^ 3 * b ^ 1 + (1) * a ^ 3 * b ^ 2) • r1 + ((1) * a ^ 0 * b ^ 0 + (1) * a ^ 0 * b ^ 1 + (1) * a ^ 0 * b ^ 2 + (1) * a ^ 2 * b ^ 2 + (1) * a ^ 3 * b ^ 0 + (1) * a ^ 3 * b ^ 1) • q1 + ((1) * a ^ 0 * b ^ 1 + (1) * a ^ 1 * b ^ 1) • r2 + ((1) * a ^ 0 * b ^ 1 + (1) * a ^ 1 * b ^ 1) • q2 + ((-1) * a ^ 0 * b ^ 2 + (-1) * a ^ 1 * b ^ 1 + (-2) * a ^ 1 * b ^ 2 + (-1) * a ^ 1 * b ^ 3 + (-1) * a ^ 2 * b ^ 0 + (-2) * a ^ 2 * b ^ 1 + (-3) * a ^ 2 * b ^ 2 + (-1) * a ^ 2 * b ^ 3 + (-1) * a ^ 3 * b ^ 1 + (-2) * a ^ 3 * b ^ 2 + (-1) * a ^ 3 * b ^ 3 + (-1) * a ^ 3 * b ^ 4 + (-1) * a ^ 4 * b ^ 1 + (-2) * a ^ 4 * b ^ 2 + (-1) * a ^ 4 * b ^ 3 + (-1) * a ^ 5 * b ^ 1 + (-1) * a ^ 5 * b ^ 2) • t X + ((-1) * a ^ 0 * b ^ 2 + (-1) * a ^ 0 * b ^ 3 + (-1) * a ^ 0 * b ^ 4 + (-1) * a ^ 1 * b ^ 1 + (-1) * a ^ 1 * b ^ 2 + (-2) * a ^ 1 * b ^ 3 + (-1) * a ^ 1 * b ^ 4 + (-1) * a ^ 2 * b ^ 1 + (-1) * a ^ 2 * b ^ 2 + (-1) * a ^ 2 * b ^ 3 + (-2) * a ^ 2 * b ^ 4 + (-2) * a ^ 3 * b ^ 2 + (-1) * a ^ 3 * b ^ 3 + (-2) * a ^ 3 * b ^ 4 + (-1) * a ^ 4 * b ^ 2 + (-1) * a ^ 4 * b ^ 3) • t Y + ((-1) * a ^ 0 * b ^ 2 + (-1) * a ^ 1 * b ^ 1 + (-1) * a ^ 1 * b ^ 2 + (-1) * a ^ 2 * b ^ 1) • t d
  have e : (a ^ 4 + b ^ 4) • X = 0 := by
    have := congrArg (fun m => a' • m) k
    simp only [smul_smul, smul_zero, ← mul_assoc, ha, one_mul] at this
    exact this
  linear_combination (norm := module) e - (b ^ 4) • t X
/-- **Twelve places on, everything repeats.** Ask the same of -z, the z-thing in the odd seat: it goes back by a b (`back_z`). Then x, y and -z are alike, three ways that lead back to the start, and what holds for x and y holds for x and -z. -/
theorem twelve_on (two : (2 : R) = 0) (a b a' c : R) (ha : a' * a = 1) (hc : c * (a * b) = 1) (X Y d : M) (go : M →ₗ[R] M)
    (on_x : go X = a • X) (on_y : go Y = b • Y) (on_z : go (X + Y) = (a * b) • (X + Y))
    (back_x : a • go (X + d) = X + d) (back_y : b • go (Y + d) = Y + d) (back_z : go (X + Y + d) = c • (X + Y + d)) : a ^ 12 • X = X := by
  have t : ∀ m : M, (2 : R) • m = 0 := fun m => by rw [two, zero_smul]
  have p := four_and_four two a b a' ha X Y d go on_x on_y on_z back_x back_y
  have e1 : X + (X + Y + d) = Y + d := by linear_combination (norm := module) t X
  have e2 : (a * c) • (b • go (Y + d)) = go (Y + d) := by
    rw [smul_smul, show a * c * b = c * (a * b) by ring, hc, one_smul]
  have q := four_and_four two a c a' ha X (X + Y + d) d go on_x back_z (by rw [e1, ← e2, back_y]) back_x (by
    have e3 : X + Y + d + d = X + Y := by linear_combination (norm := module) t d
    rw [e3, on_z, smul_smul, hc, one_smul])
  have h4 : (a * b) ^ 4 * c ^ 4 = 1 := by rw [← mul_pow, mul_comm (a * b) c, hc, one_pow]
  calc a ^ 12 • X = (a ^ 8) • (a ^ 4 • X) := by rw [smul_smul]; ring_nf
    _ = (a ^ 4) • (a ^ 4 • (b ^ 4 • X)) := by rw [p]; simp only [smul_smul]; ring_nf
    _ = (a * b) ^ 4 • (a ^ 4 • X) := by simp only [smul_smul]; ring_nf
    _ = (a * b) ^ 4 • (c ^ 4 • X) := by rw [q]
    _ = X := by rw [smul_smul, h4, one_smul]
end OneFrame
#print axioms OneFrame.four_and_four
#print axioms OneFrame.twelve_on
#print axioms OneFrame.turns_keep
#print axioms OneFrame.cannot_part
#print axioms OneFrame.not_all_three
