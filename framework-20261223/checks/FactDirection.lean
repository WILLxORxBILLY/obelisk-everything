import Mathlib.Tactic
/-! # What gives a fact a forth and a back. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027 (Maldacena session; CHAIN step 308).
An act with counts u + v w (step 446, w·w = −1) turns by twice the angle of u + v i. A number of Q(i) whose every power stays in
Q(i) and comes back is a fourth root of 1 [Known: the roots of unity in Q(i)], so the act comes back at all only if its fourth power
is real (checked in `checks/FactDirectionScan.py` up to 48 turns). Here, with z = u + v i as a pair of whole numbers:
* `fourth_power_im`: the imaginary part of z^4 is 4 u v (u^2 − v^2).
* `back_in_four_iff`: that is 0 exactly when u = 0, v = 0, u = v or u = −v: the act left alone, done twice, or the act as it always
  was. These are the register's own acts (step 288).
* `round_never_back`: for m ≥ 2, the counts (1, m) of a round of m things (step 450) never come back in four. -/
namespace FactDirection
def cmul (z w : ℤ × ℤ) : ℤ × ℤ := (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)
def pow4 (z : ℤ × ℤ) : ℤ × ℤ := cmul (cmul z z) (cmul z z)
theorem fourth_power_im (u v : ℤ) : (pow4 (u, v)).2 = 4 * u * v * (u ^ 2 - v ^ 2) := by
  simp [pow4, cmul]; ring
theorem back_in_four_iff (u v : ℤ) : (pow4 (u, v)).2 = 0 ↔ (u = 0 ∨ v = 0 ∨ u = v ∨ u = -v) := by
  rw [fourth_power_im]
  constructor
  · intro h
    have h4 : (4 : ℤ) * (u * v * ((u - v) * (u + v))) = 0 := by linear_combination h
    have h' : u * v * ((u - v) * (u + v)) = 0 := (mul_eq_zero.mp h4).resolve_left (by norm_num)
    rcases mul_eq_zero.mp h' with h1 | h1
    · rcases mul_eq_zero.mp h1 with h2 | h2
      · exact Or.inl h2
      · exact Or.inr (Or.inl h2)
    · rcases mul_eq_zero.mp h1 with h2 | h2
      · exact Or.inr (Or.inr (Or.inl (by linarith)))
      · exact Or.inr (Or.inr (Or.inr (by linarith)))
  · rintro (h | h | h | h) <;> subst h <;> ring
theorem round_never_back (m : ℤ) (hm : 2 ≤ m) : (pow4 (1, m)).2 ≠ 0 := by
  rw [fourth_power_im]; nlinarith
end FactDirection
#print axioms FactDirection.fourth_power_im
#print axioms FactDirection.back_in_four_iff
#print axioms FactDirection.round_never_back
