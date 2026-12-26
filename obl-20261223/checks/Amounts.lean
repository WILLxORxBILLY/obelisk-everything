/- Agent-written, 2026-12-26. Where amounts come from: counting, with other. Joined to axiom-return-1220 (Dec 20):
Result.md and Probe.lean there derive the same from one two-answer question; Probe.lean needs Mathlib and the v7 core, so
it was read here, not run. This file proves the chain again in Lean core.
An answer is false (it matches the reference) or true (it does not). A batch is a list of answers, with repeats. -/
import Init
set_option autoImplicit false
namespace Amounts
def sgn (x : Bool) : Int := if x then -1 else 1
/-- The net count: matches less mismatches -/
def net : List Bool → Int
  | [] => 0
  | x :: l => sgn x + net l

/-- **The only count that adds over lists and cancels opposite answers.** Any reading r of batches that adds when two
batches are put together, gives 1 to one match, and 0 to a match with a mismatch, is the net count -/
theorem only_net (r : List Bool → Int) (nil : r [] = 0) (add : ∀ l m, r (l ++ m) = r l + r m)
    (unit : r [false] = 1) (cancel : r [false, true] = 0) : ∀ l, r l = net l := by
  have t : r [true] = -1 := by have := add [false] [true]; simp at this; omega
  intro l
  induction l with
  | nil => exact nil
  | cons x l ih =>
    have := add [x] l; simp only [List.singleton_append] at this
    rw [this, ih]; cases x
    · simp [net, sgn, unit]
    · simp [net, sgn, t]

theorem sgn_other (x y : Bool) : sgn (xor x y) = sgn x * sgn y := by cases x <;> cases y <;> rfl
/-- other, counted over every ordered pair of answers from two batches -/
def cross (l m : List Bool) : Int := (l.map fun x => net (m.map fun y => xor x y)).foldr (· + ·) 0
theorem net_map (x : Bool) (m : List Bool) : net (m.map fun y => xor x y) = sgn x * net m := by
  induction m with
  | nil => simp [net]
  | cons y m ih => simp only [List.map, net, ih, sgn_other]; grind
/-- **Counted over every ordered pair, other gives the product of the two net counts** -/
theorem cross_eq (l m : List Bool) : cross l m = net l * net m := by
  induction l with
  | nil => simp [cross, net]
  | cons x l ih =>
    simp only [cross, List.map, List.foldr] at ih ⊢
    rw [net_map, ih]; simp only [net]; grind
/-- **And over one batch, with itself, the square.** The diagonal is counted too -/
theorem square (l : List Bool) : cross l l = net l * net l := cross_eq l l

/-- Batches pooled: each batch gives its two net counts (a, b) at two inputs. The pooled table A, B, D -/
def A : List (Int × Int) → Int | [] => 0 | (a, _) :: l => a * a + A l
def B : List (Int × Int) → Int | [] => 0 | (a, b) :: l => a * b + B l
def D : List (Int × Int) → Int | [] => 0 | (_, b) :: l => b * b + D l
theorem sq_nonneg' (x : Int) : 0 ≤ x * x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h)
    rwa [Int.neg_mul_neg] at this
def gaps (a b : Int) : List (Int × Int) → Int | [] => 0 | (c, d) :: l => (a * d - b * c) * (a * d - b * c) + gaps a b l
theorem gaps_eq (a b : Int) (l : List (Int × Int)) : gaps a b l = a * a * D l + b * b * A l - 2 * a * b * B l := by
  induction l with
  | nil => simp [gaps, A, B, D]
  | cons p l ih => obtain ⟨c, d⟩ := p; simp only [gaps, A, B, D, ih]; grind
theorem gaps_nonneg (a b : Int) (l : List (Int × Int)) : 0 ≤ gaps a b l := by
  induction l with
  | nil => simp [gaps]
  | cons p l ih => obtain ⟨c, d⟩ := p; simp only [gaps]; have := sq_nonneg' (a * d - b * c); omega
/-- **The pooled table is never negative**: A D - B B is a sum of squares, one for each two batches -/
theorem table_nonneg (l : List (Int × Int)) : 0 ≤ A l * D l - B l * B l := by
  induction l with
  | nil => simp [A, B, D]
  | cons p l ih =>
    obtain ⟨a, b⟩ := p
    have h : A ((a, b) :: l) * D ((a, b) :: l) - B ((a, b) :: l) * B ((a, b) :: l) = gaps a b l + (A l * D l - B l * B l) := by
      simp only [A, B, D]; rw [gaps_eq]; grind
    rw [h]; have := gaps_nonneg a b l; omega
/-- **The cone.** With t = A + D, x = 2B, z = A - D: t t - x x - z z = 4 (A D - B B), so t t is at least x x + z z -/
theorem cone (l : List (Int × Int)) :
    (A l + D l) * (A l + D l) - (2 * B l) * (2 * B l) - (A l - D l) * (A l - D l) = 4 * (A l * D l - B l * B l) ∧
    (2 * B l) * (2 * B l) + (A l - D l) * (A l - D l) ≤ (A l + D l) * (A l + D l) := by
  have := table_nonneg l; constructor <;> grind

/-- A later probe (u, v): read u times the first input and v times the second, then compare, over every batch -/
def probe (u v : Int) : List (Int × Int) → Int | [] => 0 | (a, b) :: l => (u * a + v * b) * (u * a + v * b) + probe u v l
/-- **The table is enough for every probe** -/
theorem probe_eq (u v : Int) (l : List (Int × Int)) : probe u v l = u * u * A l + 2 * u * v * B l + v * v * D l := by
  induction l with
  | nil => simp [probe, A, B, D]
  | cons p l ih => obtain ⟨a, b⟩ := p; simp only [probe, A, B, D, ih]; grind
/-- **And three probes give the table back.** So the table is exactly what must be kept for "probe, then compare" -/
theorem three_probes (l : List (Int × Int)) :
    probe 1 0 l = A l ∧ probe 0 1 l = D l ∧ probe 1 1 l - probe 1 0 l - probe 0 1 l = 2 * B l := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [probe_eq] <;> try rw [probe_eq] <;> try rw [probe_eq]
  all_goals grind
end Amounts
#print axioms Amounts.only_net
#print axioms Amounts.cross_eq
#print axioms Amounts.square
#print axioms Amounts.table_nonneg
#print axioms Amounts.cone
#print axioms Amounts.probe_eq
#print axioms Amounts.three_probes
