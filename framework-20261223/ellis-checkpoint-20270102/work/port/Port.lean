import Mathlib
/-! # Firing makes every port. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
One pair, from one x and one j. An item is its derivation (decision 2). Its count = how many x and how many j it was made from. -/
namespace Port
/-- a derivation (F13) from x and j -/
inductive D | x | j | fire (u v : D)
/-- the count: how many x, how many j -/
def cx : D → ℤ | .x => 1 | .j => 0 | .fire u v => cx u + cx v
def cj : D → ℤ | .x => 0 | .j => 1 | .fire u v => cj u + cj v
/-- the bracket of two counts. By twos it is the comparison of the register (F8 on one pair): two items are other when it is odd. -/
def br (u v : D) : ℤ := cx u * cj v - cj u * cx v
/-- it can be made: every firing in it is of two that are other -/
def Made : D → Prop | .x => True | .j => True | .fire u v => Made u ∧ Made v ∧ Odd (br u v)
/-- **1. The first port.** Fire x with j, and what comes out with j again. By twos it means x again. Counted, it is one x and two j: the port (1, 2). -/
def again : D := .fire (.fire .x .j) .j
theorem the_first_port : Made again ∧ cx again = 1 ∧ cj again = 2 ∧ cx again % 2 = cx .x % 2 ∧ cj again % 2 = cj .x % 2 := by
  refine ⟨⟨⟨trivial, trivial, ?_⟩, trivial, ?_⟩, rfl, rfl, rfl, rfl⟩ <;> decide
/-- write [x, j] for each j -/
def right : D → D | .x => .x | .j => .fire .x .j | .fire u v => .fire (right u) (right v)
/-- write [x, j] for each x -/
def left : D → D | .x => .fire .x .j | .j => .j | .fire u v => .fire (left u) (left v)
theorem right_counts : ∀ w, cx (right w) = cx w + cj w ∧ cj (right w) = cj w := by
  intro w; induction w with
  | x => exact ⟨rfl, rfl⟩
  | j => exact ⟨rfl, rfl⟩
  | fire u v iu iv => simp only [right, cx, cj]; rw [iu.1, iv.1, iu.2, iv.2]; constructor <;> ring
theorem left_counts : ∀ w, cx (left w) = cx w ∧ cj (left w) = cx w + cj w := by
  intro w; induction w with
  | x => exact ⟨rfl, rfl⟩
  | j => exact ⟨rfl, rfl⟩
  | fire u v iu iv => simp only [left, cx, cj]; rw [iu.1, iv.1, iu.2, iv.2]; constructor <;> ring
theorem right_made : ∀ w, Made w → Made (right w) := by
  intro w; induction w with
  | x => exact id
  | j => intro _; exact ⟨trivial, trivial, by decide⟩
  | fire u v iu iv =>
    rintro ⟨hu, hv, o⟩; refine ⟨iu hu, iv hv, ?_⟩
    have : br (right u) (right v) = br u v := by unfold br; rw [(right_counts u).1, (right_counts u).2, (right_counts v).1, (right_counts v).2]; ring
    rw [this]; exact o
theorem left_made : ∀ w, Made w → Made (left w) := by
  intro w; induction w with
  | x => intro _; exact ⟨trivial, trivial, by decide⟩
  | j => exact id
  | fire u v iu iv =>
    rintro ⟨hu, hv, o⟩; refine ⟨iu hu, iv hv, ?_⟩
    have : br (left u) (left v) = br u v := by unfold br; rw [(left_counts u).1, (left_counts u).2, (left_counts v).1, (left_counts v).2]; ring
    rw [this]; exact o
/-- **2. Firing makes every port** (p, q) with p and q not below 0 and no common divisor, from one x and one j. -/
theorem every_port_is_made : ∀ n p q : ℕ, p + q ≤ n → Nat.Coprime p q → ∃ w, Made w ∧ cx w = p ∧ cj w = q := by
  intro n; induction n with
  | zero => intro p q h c; have hp : p = 0 := by omega
            have hq : q = 0 := by omega
            subst hp; subst hq; exact absurd c (by decide)
  | succ n ih =>
    intro p q h c
    rcases Nat.eq_zero_or_pos p with hp | hp
    · subst hp; have : q = 1 := by simpa using c
      subst this; exact ⟨.j, trivial, rfl, rfl⟩
    rcases Nat.eq_zero_or_pos q with hq | hq
    · subst hq; have : p = 1 := by simpa using c
      subst this; exact ⟨.x, trivial, rfl, rfl⟩
    rcases le_total q p with k | k
    · obtain ⟨w, mw, ex, ej⟩ := ih (p - q) q (by omega) ((Nat.coprime_sub_self_left k).mpr c)
      refine ⟨right w, right_made w mw, ?_, ?_⟩
      · rw [(right_counts w).1, ex, ej]; push_cast [k]; ring
      · rw [(right_counts w).2, ej]
    · obtain ⟨w, mw, ex, ej⟩ := ih p (q - p) (by omega) ((Nat.coprime_sub_self_right k).mpr c)
      refine ⟨left w, left_made w mw, ?_, ?_⟩
      · rw [(left_counts w).1, ex]
      · rw [(left_counts w).2, ex, ej]; push_cast [k]; ring
/-- a port (u, v) as a direction, in the letters z and x of step 9, as in `Bell.lean` -/
def z (u v : ℤ) : ℚ := ((u ^ 2 - v ^ 2 : ℤ) : ℚ) / ((u ^ 2 + v ^ 2 : ℤ) : ℚ)
def xx (u v : ℤ) : ℚ := ((2 * u * v : ℤ) : ℚ) / ((u ^ 2 + v ^ 2 : ℤ) : ℚ)
/-- **3. The rule for two pairs is step 78's count.** One reply on both pairs, e1 e1 + e2 e2. Its bracket with the ports (p, q) and (r, s) is p r + q s, and with (p, q) and the opposite of (r, s) it is q r - p s, up to sign. Squares for agreeing answers less squares for disagreeing ones, over the whole, is z z' + x x'. -/
theorem two_pair_rule (p q r s : ℤ) (h : p ^ 2 + q ^ 2 ≠ 0) (h' : r ^ 2 + s ^ 2 ≠ 0) :
    (((p * r + q * s) ^ 2 - (q * r - p * s) ^ 2 : ℤ) : ℚ) / (((p ^ 2 + q ^ 2) * (r ^ 2 + s ^ 2) : ℤ) : ℚ) = z p q * z r s + xx p q * xx r s ∧
    (p * r + q * s) ^ 2 + (q * r - p * s) ^ 2 = (p ^ 2 + q ^ 2) * (r ^ 2 + s ^ 2) := by
  have a : ((p ^ 2 + q ^ 2 : ℤ) : ℚ) ≠ 0 := by exact_mod_cast h
  have b : ((r ^ 2 + s ^ 2 : ℤ) : ℚ) ≠ 0 := by exact_mod_cast h'
  constructor
  · unfold z xx; rw [div_mul_div_comm, div_mul_div_comm, ← add_div]; push_cast; ring
  · ring
def both (p r : ℤ × ℤ) : ℚ := z p.1 p.2 * z r.1 r.2 + xx p.1 p.2 * xx r.1 r.2
/-- **4. Bell's number from made ports.** One side reads x = (1, 0) and [x, j] = (1, 1). The other side reads (2, 1), and (1, 2) with its answer turned round. All are made at depth 2 at most. Then 14/5. At depth 4 come (5, 2) and (2, 5), which give 82/29, and later (12, 5) and (5, 12), which give 478/169. -/
theorem bell_from_made_ports :
    both (1, 0) (2, 1) - both (1, 0) (1, 2) + both (1, 1) (2, 1) + both (1, 1) (1, 2) = 14 / 5 ∧
    both (1, 0) (5, 2) - both (1, 0) (2, 5) + both (1, 1) (5, 2) + both (1, 1) (2, 5) = 82 / 29 ∧
    both (1, 0) (12, 5) - both (1, 0) (5, 12) + both (1, 1) (12, 5) + both (1, 1) (5, 12) = 478 / 169 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [both, z, xx]
end Port
#print axioms Port.the_first_port
#print axioms Port.every_port_is_made
#print axioms Port.two_pair_rule
#print axioms Port.bell_from_made_ports
