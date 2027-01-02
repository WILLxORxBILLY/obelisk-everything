import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.Tactic
/-! # The rule of sums, read from the register. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027 (Maldacena session; CHAIN step 288).
1. `pair_is_unmade`   two ways of one meaning, joined, are never made: their product means nothing (step 256, restated here).
                      So a comparing of two ways reads a value that no act makes.
2. `pairs_square`     over a list of signs, the sum of all products of pairs is the square of the sum.
3. `pair_reading`     any reading that adds g(answer) over all pairs of a list of signed ways is g(1) (n+^2 + n-^2) + 2 g(-1) n+ n-.
4. `square_needs_minus` such a reading is the square of the signed sum for every list only if g(-1) = -g(1): an opposite pair must
                      count minus. With g(-1) = g(1) it is the square of the unsigned count (`counts_alike`). -/
namespace RuleOfSums
/-! ## 1. A pair of ways of one meaning is unmade (the definitions of `UnmadeSign.lean`, step 256) -/
def madeT (Bf : Nat → Nat → Bool) : Nat → List Nat → Bool
  | _, [] => true
  | acc, p :: ps => Bf acc p && madeT Bf (acc ^^^ p) ps
def made (Bf : Nat → Nat → Bool) : List Nat → Bool | [] => false | p :: ps => madeT Bf p ps
def meanT (ps : List Nat) : Nat := ps.foldl (· ^^^ ·) 0
theorem act_never_nothing (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) {u v : Nat} (h : Bf u v = true) : u ^^^ v ≠ 0 := by
  intro h0; have : u = v := by
    apply Nat.eq_of_testBit_eq; intro i
    have := congrArg (fun n => n.testBit i) h0; simp only [Nat.testBit_xor, Nat.zero_testBit] at this
    revert this; cases u.testBit i <;> cases v.testBit i <;> simp
  rw [this, alt] at h; exact Bool.false_ne_true h
theorem madeT_ne (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) :
    ∀ (ps : List Nat) (acc : Nat), acc ≠ 0 → madeT Bf acc ps = true → ps.foldl (· ^^^ ·) acc ≠ 0
  | [], _, h, _ => h
  | p :: ps, acc, _, hm => by
    simp only [madeT, Bool.and_eq_true] at hm
    exact madeT_ne Bf alt ps (acc ^^^ p) (act_never_nothing Bf alt hm.1) hm.2
theorem made_never_nothing (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) (ps : List Nat) (h0 : ∀ p ∈ ps, p ≠ 0)
    (hm : made Bf ps = true) : meanT ps ≠ 0 := by
  cases ps with
  | nil => simp [made] at hm
  | cons p ps => simp only [meanT, List.foldl, Nat.zero_xor]; exact madeT_ne Bf alt ps p (h0 p (List.mem_cons_self p ps)) hm
theorem foldl_xor (qs : List Nat) : ∀ a, qs.foldl (· ^^^ ·) a = a ^^^ qs.foldl (· ^^^ ·) 0 := by
  induction qs with
  | nil => intro a; simp
  | cons q qs ih => intro a; simp only [List.foldl]; rw [ih (a ^^^ q), ih (0 ^^^ q)]; simp [Nat.xor_assoc]
theorem meanT_append (ps qs : List Nat) : meanT (ps ++ qs) = meanT ps ^^^ meanT qs := by
  unfold meanT; rw [List.foldl_append, foldl_xor]
/-- **A pair of ways of one meaning is never made.** -/
theorem pair_is_unmade (Bf : Nat → Nat → Bool) (alt : ∀ u, Bf u u = false) (ps qs : List Nat) (h0 : ∀ p ∈ ps ++ qs, p ≠ 0)
    (same : meanT ps = meanT qs) : made Bf (ps ++ qs) = false := by
  by_contra h
  have := made_never_nothing Bf alt (ps ++ qs) h0 (by simpa using h)
  rw [meanT_append, same, Nat.xor_self] at this; exact this rfl
/-! ## 2 to 4. Readings that add over pairs -/
theorem pairs_square (l : List ℤ) : (l.map fun a => (l.map fun b => a * b).sum).sum = l.sum ^ 2 := by
  have h : ∀ a : ℤ, (l.map fun b => a * b).sum = a * l.sum := by
    intro a; induction l with
    | nil => simp
    | cons x xs ih => simp [List.sum_cons, mul_add, ih]
  have h2 : ∀ (m : List ℤ) (c : ℤ), (m.map fun a => a * c).sum = m.sum * c := by
    intro m c; induction m with
    | nil => simp
    | cons x xs ih => simp [List.sum_cons, add_mul, ih]
  simp only [h]; rw [h2]; ring
def sgn (b : Bool) : ℤ := if b then 1 else -1
theorem sum_over_signs (H : ℤ → ℤ) (l : List Bool) :
    (l.map fun a => H (sgn a)).sum = l.count true * H 1 + l.count false * H (-1) := by
  induction l with
  | nil => simp
  | cons b l ih => rw [List.map_cons, List.sum_cons, ih]; cases b <;> simp [List.count_cons, sgn] <;> ring
theorem pair_reading (g : ℤ → ℤ) (l : List Bool) :
    (l.map fun a => (l.map fun b => g (sgn a * sgn b)).sum).sum
      = g 1 * ((l.count true : ℤ) ^ 2 + (l.count false : ℤ) ^ 2) + 2 * g (-1) * l.count true * l.count false := by
  have inner : ∀ a : Bool, (l.map fun b => g (sgn a * sgn b)).sum = l.count true * g (sgn a) + l.count false * g (-sgn a) := by
    intro a; have := sum_over_signs (fun s => g (sgn a * s)) l; simpa [mul_one, mul_neg] using this
  simp only [inner]
  have := sum_over_signs (fun s => (l.count true : ℤ) * g s + l.count false * g (-s)) l
  simp only [neg_neg] at this
  rw [this]; ring
theorem square_needs_minus (g : ℤ → ℤ) (g1 : g 1 = 1)
    (sq : ∀ l : List Bool, (l.map fun a => (l.map fun b => g (sgn a * sgn b)).sum).sum = ((l.map sgn).sum) ^ 2) : g (-1) = -1 := by
  have := sq [true, false]; simp [sgn, g1] at this; linarith
theorem counts_alike (g : ℤ → ℤ) (h : g (-1) = g 1) (l : List Bool) :
    (l.map fun a => (l.map fun b => g (sgn a * sgn b)).sum).sum = g 1 * ((l.count true : ℤ) + l.count false) ^ 2 := by
  rw [pair_reading, h]; ring
end RuleOfSums
#print axioms RuleOfSums.pair_is_unmade
#print axioms RuleOfSums.pairs_square
#print axioms RuleOfSums.pair_reading
#print axioms RuleOfSums.square_needs_minus
#print axioms RuleOfSums.counts_alike
