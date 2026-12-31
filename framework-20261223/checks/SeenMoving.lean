import Mathlib.Data.List.Count
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # On a line a string that goes is a string at rest, seen from a moving place. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 270)
All ways are on one line: true for there, false for back. B: the ways of the one half of the links, A: those of the other. An event: a bead at a beat, reached by the first ways a of A and b of B. Its beat t is (length of b) - (length of a), its place x is the sum of these ways. forth = (t + x) / 2 and back = (t - x) / 2 are counted by `forth` and `back`.
`seen p q`: in B each way there is put p times, each way back q times; in A the other way about. 1. `each_event`: then each event of the string is an event of the new one, with p x forth and q x back. That is what relativity calls a boost, times a change of scale. 2. `closes`: a closed string stays closed. 3. `same_weight`: N² - P² is p q times what it was, so with p q = r² it is that of the string at rest with each way put r times. 4. `speeds`: (1 + v) / (1 - v) is p / q times what it was: speeds add up as in relativity. -/
namespace SeenMoving
def put (p q : ℕ) (l : List Bool) : List Bool := l.flatMap fun b => List.replicate (if b then p else q) b
theorem put_append (p q : ℕ) (l k : List Bool) : put p q (l ++ k) = put p q l ++ put p q k := by simp [put]
theorem put_counts (p q : ℕ) (l : List Bool) : (put p q l).count true = p * l.count true ∧ (put p q l).count false = q * l.count false := by
  induction l with
  | nil => simp [put]
  | cons b l h =>
    have e : put p q (b :: l) = List.replicate (if b then p else q) b ++ put p q l := by simp [put]
    rw [e, List.count_append, List.count_append, h.1, h.2]
    cases b <;> simp [List.count_replicate] <;> ring
theorem all_ways (l : List Bool) : l.count true + l.count false = l.length := by
  induction l with
  | nil => rfl
  | cons b l h => cases b <;> simp [List.count_cons] <;> omega
/-- (t + x) / 2 of the event reached by a and b: ways there of b, less ways back of a -/
def forth (a b : List Bool) : ℤ := b.count true - a.count false
def back (a b : List Bool) : ℤ := b.count false - a.count true
theorem beat_and_place (a b : List Bool) : forth a b + back a b = b.length - a.length ∧ forth a b - back a b = (b.count true - b.count false) + (a.count true - a.count false : ℤ) := by
  have ha := all_ways a
  have hb := all_ways b
  unfold forth back
  constructor
  · rw [← ha, ← hb]; push_cast; ring
  · ring
theorem each_event (p q : ℕ) (a b : List Bool) : forth (put q p a) (put p q b) = p * forth a b ∧ back (put q p a) (put p q b) = q * back a b := by
  unfold forth back
  rw [(put_counts q p a).1, (put_counts q p a).2, (put_counts p q b).1, (put_counts p q b).2]
  constructor <;> push_cast <;> ring
/-- closed: the two halves are as many, and all ways together add up to nothing -/
theorem closes (p q : ℕ) (A B : List Bool) (many : A.length = B.length) (nothing : (A.count true : ℤ) + B.count true = A.count false + B.count false) :
    (put q p A).length = (put p q B).length ∧ ((put q p A).count true : ℤ) + (put p q B).count true = (put q p A).count false + (put p q B).count false := by
  have ha := all_ways A
  have hb := all_ways B
  have h1 : A.count true = B.count false := by omega
  have h2 : A.count false = B.count true := by omega
  rw [← all_ways (put q p A), ← all_ways (put p q B), (put_counts q p A).1, (put_counts q p A).2, (put_counts p q B).1, (put_counts p q B).2, h1, h2]
  constructor
  · ring
  · push_cast; ring
/-- n ways there and k ways back, over both halves, those of A turned round: N = n + k, P = n - k -/
theorem same_weight (p q n k : ℝ) : (p * n + q * k) ^ 2 - (p * n - q * k) ^ 2 = p * q * ((n + k) ^ 2 - (n - k) ^ 2) := by ring
theorem speeds (p q n k : ℝ) (hp : 0 < p) (hq : 0 < q) (hn : 0 < n) (hk : 0 < k) :
    (1 + (p * n - q * k) / (p * n + q * k)) / (1 - (p * n - q * k) / (p * n + q * k)) = p / q * ((1 + (n - k) / (n + k)) / (1 - (n - k) / (n + k))) := by
  have h1 : 0 < p * n + q * k := by positivity
  have h2 : 0 < n + k := by positivity
  have e1 : 1 - (p * n - q * k) / (p * n + q * k) = 2 * (q * k) / (p * n + q * k) := by field_simp; ring
  have e2 : 1 - (n - k) / (n + k) = 2 * k / (n + k) := by field_simp; ring
  have e3 : 1 + (p * n - q * k) / (p * n + q * k) = 2 * (p * n) / (p * n + q * k) := by field_simp; ring
  have e4 : 1 + (n - k) / (n + k) = 2 * n / (n + k) := by field_simp; ring
  rw [e1, e2, e3, e4]; field_simp; ring
end SeenMoving
#print axioms SeenMoving.each_event
#print axioms SeenMoving.beat_and_place
#print axioms SeenMoving.closes
#print axioms SeenMoving.same_weight
#print axioms SeenMoving.speeds
