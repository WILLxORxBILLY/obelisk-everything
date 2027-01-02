import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Tactic
/-! # The net of three ties is a flat net of squares and its moments. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 614)
Take the net of step 490 in d directions. Two links at one place are other, so they do not act at once (step 610). So let the links act in 2 d sets, one set at each moment: forth in direction 1, ..., forth in direction d, back in direction 1, ..., back in direction d, and so on. A knot is a place p at its moment t. It has three ties: to the same place a moment before and a moment after, and over the link that acts.
1. `same_moment`  clocks can be set so that the two ends of each link act at the same moment.
2. `four_kinds`, `six_kinds`  the kinds of knots are the moments of one turn. For d = 2 they are four, each tied with each: the Ellis session's least pattern. For d = 3 they are six, and i and j are tied if i + j is odd: three against three.
3. `flat`, `flat_all`  for d = 2 the whole net is the Ellis session's net (run 109): its knots one for one, and each tie a tie. So its three directions are two of places and one of before and after. -/
namespace Weave
/-- place p at time t, on its own count: link t mod 2 d acts. The neighbour forth in direction i does its link back at t + d -/
theorem same_moment (d t n : ℤ) : (t + d) - d * (n + 1) = t - d * n := by ring
def tied (d : ℕ) (i j : Fin (2 * d)) : Bool := (i.val + 1) % (2 * d) == j.val || (j.val + 1) % (2 * d) == i.val || (i.val + d) % (2 * d) == j.val
theorem four_kinds : ∀ i j : Fin (2 * 2), tied 2 i j = (i != j) := by decide
theorem six_kinds : ∀ i j : Fin (2 * 3), tied 3 i j = ((i.val + j.val) % 2 == 1) := by decide
/-- a knot of the Ellis session's net: a kind and a cell -/
abbrev Knot := Fin 4 × ℤ × ℤ × ℤ
/-- its ties: kind 0 to 1, 2 and 3 in its own cell, and 1 to 2, 2 to 3, 3 to 1 one cell on, each in a direction of its own -/
inductive Tie : Knot → Knot → Prop
  | a (x y z) : Tie (0, x, y, z) (1, x, y, z)
  | b (x y z) : Tie (0, x, y, z) (2, x, y, z)
  | c (x y z) : Tie (0, x, y, z) (3, x, y, z)
  | d (x y z) : Tie (1, x, y, z) (2, x + 1, y, z)
  | e (x y z) : Tie (2, x, y, z) (3, x, y + 1, z)
  | f (x y z) : Tie (3, x, y, z) (1, x, y, z + 1)
/-- place (p, q) in the flat net, turn n, moment r of the turn -/
def knot (p q n : ℤ) : Fin 4 → Knot
  | 0 => (0, p + q - n, q, q - n)
  | 1 => (2, p + q - n, q, q - n)
  | 2 => (1, p + q - n - 1, q, q - n)
  | 3 => (3, p + q - n - 1, q, q - n - 1)
theorem Tie.at {u u' v v' : Knot} (h : Tie u v) (a : u = u') (b : v = v') : Tie u' v' := a ▸ b ▸ h
theorem flat (p q n : ℤ) :
    -- a moment on, at the same place
    Tie (knot p q n 0) (knot p q n 1) ∧ Tie (knot p q n 2) (knot p q n 1) ∧ Tie (knot p q n 3) (knot p q n 2) ∧ Tie (knot p q (n + 1) 0) (knot p q n 3) ∧
    -- over the link: forth in direction 1 with back at the neighbour, forth in direction 2 with back at the neighbour
    Tie (knot p q n 0) (knot (p + 1) q n 2) ∧ Tie (knot p q n 1) (knot p (q + 1) n 3) := by
  refine ⟨Tie.b _ _ _, (Tie.d (p + q - n - 1) q (q - n)).at rfl ?_, (Tie.f (p + q - n - 1) q (q - n - 1)).at rfl ?_, (Tie.c (p + q - n - 1) q (q - n - 1)).at ?_ rfl, (Tie.a (p + q - n) q (q - n)).at rfl ?_, (Tie.e (p + q - n) q (q - n)).at rfl ?_⟩ <;> simp only [knot, Prod.mk.injEq, true_and] <;> (try constructor) <;> (try constructor) <;> ring
theorem flat_all : Function.Bijective fun u : (ℤ × ℤ × ℤ) × Fin 4 => knot u.1.1 u.1.2.1 u.1.2.2 u.2 := by
  constructor
  · rintro ⟨⟨p, q, n⟩, r⟩ ⟨⟨p', q', n'⟩, r'⟩ h
    fin_cases r <;> fin_cases r' <;> simp [knot] at h ⊢ <;> omega
  · rintro ⟨k, x, y, z⟩
    fin_cases k
    · exact ⟨((x - z, y, y - z), 0), by simp [knot]; omega⟩
    · exact ⟨((x + 1 - z, y, y - z), 2), by simp [knot]; omega⟩
    · exact ⟨((x - z, y, y - z), 1), by simp [knot]; omega⟩
    · exact ⟨((x - z, y, y - z - 1), 3), by simp [knot]; omega⟩
end Weave
#print axioms Weave.four_kinds
#print axioms Weave.six_kinds
#print axioms Weave.flat
#print axioms Weave.flat_all
