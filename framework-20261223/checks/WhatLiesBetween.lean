import Mathlib.Tactic
import Mathlib.Data.Real.Sqrt
import Mathlib.Order.Interval.Finset.Defs
import Mathlib.Data.Int.Interval
/-! # What lies between a part and its whole, counted by meanings. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 186)
A row. A straight thing goes from end to end and does not turn back; its meaning is its two ends. `Line u v n`: v is made from u in n steps.
1. `width_is_size`: a straight thing has as many start items as it is wide. 2. `straight_inside`: the parts of a straight thing are straight and lie in it.
3. `each_can`: let u lie in a wider spread. Every spread between the two is that of some straight w, with u a part of w, and w a part of a straight thing with the wider spread.
4. `how_many`: so the meanings that can stand between are (left gap + 1) x (right gap + 1). 5. `flat`: 4 x left gap x right gap = (change of the width)^2 - (twice the change of the middle)^2: the content of flat space-time.
6. `long_way_shows_less`: take the root of that as a clock. Going by way of a third shows at most as much as going straight. -/
namespace WhatLiesBetween
inductive T (P : Type*) | item (a b : P) | made (u v : T P)
open T
def size {P : Type*} : T P → ℕ | item _ _ => 1 | made u v => size u + size v
inductive Line {P : Type*} (u : T P) : T P → ℕ → Prop
  | here : Line u u 0
  | left {w n} (v : T P) : Line u w n → Line u (made w v) (n + 1)
  | right {w n} (v : T P) : Line u w n → Line u (made v w) (n + 1)
theorem Line.trans {P : Type*} {u v w : T P} {m n : ℕ} (h : Line u v m) (k : Line v w n) : Line u w (m + n) := by
  induction k with
  | here => exact h
  | left x _ ih => exact ih.left x
  | right x _ ih => exact ih.right x
/-- straight things of the row: an item joins x and x + 1; two makers that lie end to end, and either may come first -/
inductive Row : T ℤ → ℤ → ℤ → Prop
  | item (x : ℤ) : Row (item x (x + 1)) x (x + 1)
  | made {u v p r q} : Row u p r → Row v r q → Row (made u v) p q
  | made' {u v p r q} : Row u p r → Row v r q → Row (made v u) p q
theorem lt {u p q} (h : Row u p q) : p < q := by induction h <;> omega
/-- **1.** -/
theorem width_is_size {u p q} (h : Row u p q) : (size u : ℤ) = q - p := by
  induction h with
  | item x => show ((1 : ℕ) : ℤ) = _; push_cast; ring
  | made _ _ i j => show ((size _ + size _ : ℕ) : ℤ) = _; push_cast; linarith
  | made' _ _ i j => show ((size _ + size _ : ℕ) : ℤ) = _; push_cast; linarith
/-- **2.** -/
theorem straight_inside {u v : T ℤ} {n : ℕ} (l : Line u v n) : ∀ {c d}, Row v c d → ∃ a b, Row u a b ∧ c ≤ a ∧ b ≤ d := by
  induction l with
  | here => exact fun {c d} h => ⟨c, d, h, le_rfl, le_rfl⟩
  | left x _ ih =>
    intro c d h; cases h with
    | made h k => obtain ⟨a, b, r, e, f⟩ := ih h; exact ⟨a, b, r, e, by have := lt k; omega⟩
    | made' h k => obtain ⟨a, b, r, e, f⟩ := ih k; exact ⟨a, b, r, by have := lt h; omega, f⟩
  | right x _ ih =>
    intro c d h; cases h with
    | made h k => obtain ⟨a, b, r, e, f⟩ := ih k; exact ⟨a, b, r, by have := lt h; omega, f⟩
    | made' h k => obtain ⟨a, b, r, e, f⟩ := ih h; exact ⟨a, b, r, e, by have := lt k; omega⟩
/-- from u to any wider spread, by start items one after another -/
theorem widen {u : T ℤ} {a b : ℤ} (hu : Row u a b) (i j : ℕ) : ∃ v n, Row v (a - i) (b + j) ∧ Line u v n := by
  have right : ∀ j : ℕ, ∃ v n, Row v a (b + j) ∧ Line u v n := fun j => by
    induction j with
    | zero => exact ⟨u, 0, by simpa using hu, Line.here⟩
    | succ k ih =>
      obtain ⟨v, n, r, l⟩ := ih
      exact ⟨_, _, by have := r.made (Row.item (b + k)); rwa [show b + ((k + 1 : ℕ) : ℤ) = b + k + 1 by push_cast; ring], l.left _⟩
  obtain ⟨w, m, r, l⟩ := right j
  induction i with
  | zero => exact ⟨w, m, by simpa using r, l⟩
  | succ k ih =>
    obtain ⟨v, n, r', l'⟩ := ih
    have t := Row.item (a - k - 1); rw [show a - (k : ℤ) - 1 + 1 = a - k by ring] at t
    exact ⟨_, _, by have := t.made r'; rwa [show a - ((k + 1 : ℕ) : ℤ) = a - k - 1 by push_cast; ring], l'.right _⟩
/-- **3.** -/
theorem each_can {u : T ℤ} {a b c d p q : ℤ} (hu : Row u a b) (h1 : c ≤ p) (h2 : p ≤ a) (h3 : b ≤ q) (h4 : q ≤ d) :
    ∃ w v m n, Row w p q ∧ Row v c d ∧ Line u w m ∧ Line w v n := by
  obtain ⟨w, m, r, l⟩ := widen hu (a - p).toNat (q - b).toNat
  rw [show a - ((a - p).toNat : ℤ) = p by omega, show b + ((q - b).toNat : ℤ) = q by omega] at r
  obtain ⟨v, n, r', l'⟩ := widen r (p - c).toNat (d - q).toNat
  rw [show p - ((p - c).toNat : ℤ) = c by omega, show q + ((d - q).toNat : ℤ) = d by omega] at r'
  exact ⟨w, v, m, n, r, r', l, l'⟩
/-- **4.** the spreads from p to q with c ≤ p ≤ a and b ≤ q ≤ d -/
theorem how_many (a b c d : ℤ) (h1 : c ≤ a) (h2 : b ≤ d) : (((Finset.Icc c a) ×ˢ (Finset.Icc b d)).card : ℤ) = ((a - c) + 1) * ((d - b) + 1) := by
  rw [Finset.card_product, Int.card_Icc, Int.card_Icc]; push_cast
  rw [Int.toNat_of_nonneg (by omega), Int.toNat_of_nonneg (by omega)]; ring
/-- **5. The content of flat space-time.** -/
theorem flat (a b c d : ℤ) : 4 * ((a - c) * (d - b)) = ((d - c) - (b - a)) ^ 2 - ((c + d) - (a + b)) ^ 2 := by ring
/-- **6. The long way shows less.** i, j: the gaps left and right, on the first and on the second part of the way -/
theorem long_way_shows_less (i j i' j' : ℝ) (hi : 0 ≤ i) (hj : 0 ≤ j) (hi' : 0 ≤ i') (hj' : 0 ≤ j') : √(i * j) + √(i' * j') ≤ √((i + i') * (j + j')) := by
  apply Real.le_sqrt_of_sq_le
  have e1 := Real.sq_sqrt (mul_nonneg hi hj); have e2 := Real.sq_sqrt (mul_nonneg hi' hj')
  have e3 : √(i * j) * √(i' * j') = √(i * j') * √(i' * j) := by
    rw [← Real.sqrt_mul (mul_nonneg hi hj), ← Real.sqrt_mul (mul_nonneg hi hj')]; congr 1; ring
  have e4 := Real.sq_sqrt (mul_nonneg hi hj'); have e5 := Real.sq_sqrt (mul_nonneg hi' hj)
  nlinarith [sq_nonneg (√(i * j') - √(i' * j))]
end WhatLiesBetween
#print axioms WhatLiesBetween.width_is_size
#print axioms WhatLiesBetween.straight_inside
#print axioms WhatLiesBetween.each_can
#print axioms WhatLiesBetween.how_many
#print axioms WhatLiesBetween.flat
#print axioms WhatLiesBetween.long_way_shows_less
