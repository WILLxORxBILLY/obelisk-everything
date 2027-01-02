import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
/-! # One comparison can not say both what a thing is and where it is. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 242)
Meanings by odd and even, all in one frame: M. R is the ring of moves of the net: a moves everything one place on along x, b one place on along y. (So the things are alike at every place: X is what an x-thing in the even seat of a place means, a X the same one place on along x.) `two`: by odd and even twice anything is nothing.
Y: a y-thing in the even seat. d: what the odd seat has more: X + d for -x, and Y + d for -y. (It must be the same for both, or a turn by y does not send the two seats of x to the two seats of z.)
go: the going on. It is made of turns by items that are fixed, so it adds up (`go` is linear), and it is alike at every place.
Asked: x goes on by a, and y by b; -x and -y go back (`back_x`, `back_y`: go them, move them on by one, and they are where they were). And what x and y make at a place, X + Y, is the z-thing there, so it goes on by a b.
`four_and_four`: then an x-thing four places on along x means the same as one four places on along y. So places repeat, on every net, also on one without end. -/
namespace OneFrame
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
    linear_combination (norm := module) (C1) • r1 + (C2) • q1 + (C3) • r2 + (C3) • q2 + (KX) • t X + (KY) • t Y + (KD) • t d
  have e : (a ^ 4 + b ^ 4) • X = 0 := by
    have := congrArg (fun m => a' • m) k
    simp only [smul_smul, smul_zero, ← mul_assoc, ha, one_mul] at this
    exact this
  linear_combination (norm := module) e - (b ^ 4) • t X
end OneFrame
#print axioms OneFrame.four_and_four
