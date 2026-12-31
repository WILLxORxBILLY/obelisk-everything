import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Module.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # One pair with signs has six directions, and that is enough for a round wave in a crowd. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 226)
The act: two things a and b become the thing they make, a + b, and a nothing, 0, that stays where it is. So the count is kept.
1. `kept_iff`: in whole numbers an amount f is kept by all such acts just when f is a count and an amount that adds up with the meanings. 2. `comes_round`: at a meaning that comes back to nothing when added to itself some times, such an f is what it is at nothing.
So by odd and even only the count is kept. 3. `six_ways`: for the six things of one pair, x, y, x + y and their opposites, with the six acts there are among them: three numbers fix f. A count, and a direction in a plane. `by_twos`: without signs one number does.
4. `made_by_turns`: the whole-number turn of step 218 makes just these six from x, one after the other, and comes back. With the skew sign of step 26a x goes on without end (`skew_goes_on`); by odd and even the two are one (`one_by_twos`). `all_places`. The act is not the register's: `only_swap`, `never_nothing`, `nothing_is_silent`. 5. `six_second`, `six_fourth`: the six directions are alike all round in the second and in the fourth power. `four_fourth`: the four of a square net are not in the fourth. -/
namespace SixWays
theorem kept_iff {V : Type*} [AddCommGroup V] (f : V → ℤ) : (∀ a b, f a + f b = f (a + b) + f 0) ↔ ∃ g : V →+ ℤ, ∀ a, f a = f 0 + g a := by
  constructor
  · intro h
    exact ⟨{ toFun := fun a => f a - f 0, map_zero' := sub_self _, map_add' := fun a b => by have := h a b; dsimp only; linarith }, fun a => by simp⟩
  · rintro ⟨g, h⟩ a b
    rw [h a, h b, h (a + b), map_add]; ring
theorem comes_round {V : Type*} [AddCommGroup V] (f : V → ℤ) (h : ∀ a b, f a + f b = f (a + b) + f 0) {a : V} {n : ℕ} (n0 : n ≠ 0) (back : n • a = 0) : f a = f 0 := by
  obtain ⟨g, k⟩ := (kept_iff f).1 h
  have : (n : ℤ) * g a = 0 := by rw [← nsmul_eq_mul, ← map_nsmul, back, map_zero]
  have z : g a = 0 := by rcases mul_eq_zero.1 this with q | q; exact absurd (by exact_mod_cast q) n0; exact q
  rw [k a, z, add_zero]
/-- the seven seats: nothing, x, y, z = x + y, and the opposites; each of the six is the sum of its two neighbours round the ring x, z, y, -x, -z, -y -/
theorem six_ways (o x z y x' z' y' : ℤ) : (x + y = z + o ∧ z + x' = y + o ∧ y + z' = x' + o ∧ x' + y' = z' + o ∧ z' + x = y' + o ∧ y' + z = x + o) ↔
    (z = x + y - o ∧ x' = 2 * o - x ∧ y' = 2 * o - y ∧ z' = 2 * o - z) := by constructor <;> intro h <;> omega
theorem by_twos (o x y z : ℤ) (a : x + y = z + o) (b : y + z = x + o) (c : z + x = y + o) : x = o ∧ y = o ∧ z = o := by omega
/-- the turn at the first place, and at the second: what the neighbour holds less what was there (step 218, g = 1, a row of two) -/
def first (v : ℤ × ℤ) : ℤ × ℤ := (v.2 - v.1, v.2)
def second (v : ℤ × ℤ) : ℤ × ℤ := (v.1, v.1 - v.2)
theorem made_by_turns : second (1, 0) = (1, 1) ∧ first (1, 1) = (0, 1) ∧ second (0, 1) = (0, -1) ∧ first (0, -1) = (-1, -1) ∧ second (-1, -1) = (-1, 0) ∧ first (-1, 0) = (1, 0) := by decide
theorem no_more (v : ℤ × ℤ) (h : v ∈ [((1 : ℤ), (0 : ℤ)), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]) : first v ∈ [((1 : ℤ), (0 : ℤ)), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)] ∧ second v ∈ [((1 : ℤ), (0 : ℤ)), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)] := by
  revert v; decide
/-- the other sign, the skew one of step 26a: om ((a, b), (c, d)) = a d - b c, and the turn by w sends v to v + om (v, w) w. By y again and again x goes on without end. So that sign does not give six things. -/
def om (v w : ℤ × ℤ) : ℤ := v.1 * w.2 - v.2 * w.1
def skewTurn (w v : ℤ × ℤ) : ℤ × ℤ := (v.1 + om v w * w.1, v.2 + om v w * w.2)
theorem skew_goes_on (n : ℕ) : (skewTurn (0, 1))^[n] (1, 0) = (1, (n : ℤ)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih]; simp [skewTurn, om]
def six : List (ℤ × ℤ) := [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
/-- (after the Ellis session's `only_swap`) among the six, two that are other can do nothing that keeps how many there are and their sum, but change places. So the act needs a seventh thing, the nothing. -/
theorem only_swap : ∀ a ∈ six, ∀ b ∈ six, om a b % 2 = 1 → ∀ c ∈ six, ∀ d ∈ six, a + b = c + d → (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by decide
/-- (after the Ellis session's `never_nothing`) two that are other never make nothing, by odd and even; and nothing is silent to all, so the way back, a + b and a nothing to a and b, is an act of two that are silent. -/
theorem never_nothing (v w : ℤ × ℤ) (h : om v w % 2 = 1) : ¬ ((v.1 + w.1) % 2 = 0 ∧ (v.2 + w.2) % 2 = 0) := by
  rintro ⟨p, q⟩
  obtain ⟨m, hm⟩ : ∃ m, w.1 = 2 * m - v.1 := ⟨(v.1 + w.1) / 2, by omega⟩
  obtain ⟨n, hn⟩ : ∃ n, w.2 = 2 * n - v.2 := ⟨(v.2 + w.2) / 2, by omega⟩
  have e : om v w = 2 * (v.1 * n - v.2 * m) := by unfold om; rw [hm, hn]; ring
  rw [e] at h
  omega
theorem nothing_is_silent (v : ℤ × ℤ) : om v (0, 0) = 0 := by simp [om]
/-- by odd and even the two signs are one: symmetric form 2 a c - a d - b c + 2 b d, skew form a d - b c -/
theorem one_by_twos (v w : ℤ × ℤ) : (2 * v.1 * w.1 - v.1 * w.2 - v.2 * w.1 + 2 * v.2 * w.2) % 2 = om v w % 2 := by
  have e : 2 * v.1 * w.1 - v.1 * w.2 - v.2 * w.1 + 2 * v.2 * w.2 = om v w + 2 * (v.1 * w.1 - v.1 * w.2 + v.2 * w.2) := by unfold om; ring
  rw [e, Int.add_mul_emod_self_left]
/-- **The places.** What is reached from one place by going on along x and y, forth and back, is every whole sum of the two. -/
inductive Reached : ℤ × ℤ → Prop
  | start : Reached (0, 0)
  | x {p} : Reached p → Reached (p.1 + 1, p.2)
  | y {p} : Reached p → Reached (p.1, p.2 + 1)
  | backx {p} : Reached p → Reached (p.1 - 1, p.2)
  | backy {p} : Reached p → Reached (p.1, p.2 - 1)
theorem all_places (a b : ℤ) : Reached (a, b) := by
  have h : ∀ a : ℤ, Reached (a, 0) := fun a => by
    induction a using Int.induction_on with
    | hz => exact .start
    | hp i ih => exact .x ih
    | hn i ih => exact .backx ih
  induction b using Int.induction_on with
  | hz => exact h a
  | hp i ih => exact .y ih
  | hn i ih => exact .backy ih
/-- s is the height of the even triangle, s² = 3/4; the directions x = (1, 0), z = (1/2, s), y = (-1/2, s) and their opposites; (p, q) any direction looked in -/
theorem six_second (s p q : ℝ) (h : s ^ 2 = 3 / 4) : 2 * (p ^ 2 + (p / 2 + s * q) ^ 2 + (-p / 2 + s * q) ^ 2) = 3 * (p ^ 2 + q ^ 2) := by linear_combination 4 * q ^ 2 * h
theorem six_fourth (s p q : ℝ) (h : s ^ 2 = 3 / 4) : 2 * (p ^ 4 + (p / 2 + s * q) ^ 4 + (-p / 2 + s * q) ^ 4) = 9 / 4 * (p ^ 2 + q ^ 2) ^ 2 := by
  linear_combination (6 * p ^ 2 * q ^ 2 + 4 * q ^ 4 * (s ^ 2 + 3 / 4)) * h
theorem four_fourth : ¬ ∃ c : ℝ, ∀ p q : ℝ, 2 * (p ^ 4 + q ^ 4) = c * (p ^ 2 + q ^ 2) ^ 2 := by
  rintro ⟨c, h⟩
  have a := h 1 0
  have b := h 1 1
  norm_num at a b
  linarith
end SixWays
#print axioms SixWays.kept_iff
#print axioms SixWays.comes_round
#print axioms SixWays.six_ways
#print axioms SixWays.by_twos
#print axioms SixWays.made_by_turns
#print axioms SixWays.no_more
#print axioms SixWays.six_second
#print axioms SixWays.six_fourth
#print axioms SixWays.four_fourth
#print axioms SixWays.skew_goes_on
#print axioms SixWays.one_by_twos
#print axioms SixWays.all_places
#print axioms SixWays.only_swap
#print axioms SixWays.never_nothing
#print axioms SixWays.nothing_is_silent
