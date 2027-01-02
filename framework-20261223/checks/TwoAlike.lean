import Mathlib.Algebra.Module.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic
/-! # Two things that are alike lead out of the words. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 450)
s is a thing, and m things mean w, all with one sign, w other to s. Nothing is used up: s stays, and each w makes w s of it. Each way counts once, with its sign. What all ways come to is a s + b w s, kept here as (a, b). w done twice is -1.
Let c be what the ways after the first act come to. Then all ways together are 1 + m w c, that is (1 - m b, m a): s left alone, or one of the m acts first. (`more`)
1. `leaves_the_words`   m at least 2, and a not 0. Then (1 - m b, m a) is no word: neither number is 0, and they are not alike in size.
2. `every_depth`        so with at least two alike all ways of any depth, acts again allowed, are no word. `every_order` : the same when each of the m acts at most once, in every order.
3. `one_stays`          with one only, all ways of any depth are a word or nothing.
4. `pairs_cancel`       a thing made both ways, a b and b a, adds nothing, for these two are opposite. So m is fixed by the start.
5. `asked_by_rounds`    an asking at a port is a round with counts, the two acts for a word, and a round back.
6. `two_alike`          one asks x or z, the other x or z after a round with two alike, or with two of the other sign. Three agreements less the fourth are 14/5.
7. `every_port`         rounds with any number of alike things, one after the other, reach every port. -/
namespace TwoAlike
/-- all ways: left alone, or first one of the m acts and then any of the ways c -/
def more (m : ℤ) (c : ℤ × ℤ) : ℤ × ℤ := (1 - m * c.2, m * c.1)
/-- is it a word: one number is 0, or both are alike in size -/
def isWord (c : ℤ × ℤ) : Prop := c.1 = 0 ∨ c.2 = 0 ∨ c.1 = c.2 ∨ c.1 = -c.2
theorem leaves_the_words (m : ℤ) (big : 2 ≤ |m|) (c : ℤ × ℤ) (a : c.1 ≠ 0) : ¬ isWord (more m c) ∧ (more m c).1 ≠ 0 := by
  have m0 : m ≠ 0 := by rintro rfl; norm_num at big
  have no (k : ℤ) (h : m * k = 1) : False := by
    have := Int.isUnit_iff.1 (isUnit_of_mul_eq_one m k h); rcases this with rfl | rfl <;> norm_num at big
  have f : 1 - m * c.2 ≠ 0 := fun h => no c.2 (by linarith)
  refine ⟨?_, f⟩
  rintro (h | h | h | h) <;> simp only [more] at h
  · exact f h
  · exact (mul_ne_zero m0 a) h
  · exact no (c.1 + c.2) (by linarith)
  · exact no (c.2 - c.1) (by linarith)
/-- all ways up to depth d, where a thing may act again -/
def depth (m : ℤ) : ℕ → ℤ × ℤ | 0 => (1, 0) | d + 1 => more m (depth m d)
theorem every_depth (m : ℤ) (big : 2 ≤ |m|) (d : ℕ) : ¬ isWord (depth m (d + 1)) := by
  have f : ∀ d, (depth m d).1 ≠ 0 := fun d => by
    induction d with
    | zero => exact one_ne_zero
    | succ d ih => exact (leaves_the_words m big _ ih).2
  exact (leaves_the_words m big _ (f d)).1
/-- all ways in which each of m alike acts at most once, in every order -/
def order : ℕ → ℤ × ℤ | 0 => (1, 0) | m + 1 => more (m + 1) (order m)
theorem every_order (m : ℕ) : ¬ isWord (order (m + 2)) := by
  have big (k : ℕ) : (2 : ℤ) ≤ |((k + 1 : ℕ) : ℤ) + 1| := by rw [abs_of_nonneg (by positivity)]; push_cast; linarith [Int.ofNat_nonneg k]
  have f : ∀ m, (order (m + 1)).1 ≠ 0 := fun m => by
    induction m with
    | zero => decide
    | succ m ih => exact (leaves_the_words _ (big m) _ ih).2
  exact (leaves_the_words _ (big m) _ (f m)).1
theorem one_stays (d : ℕ) : depth 1 (4 * d) = (1, 0) ∧ depth 1 (4 * d + 1) = (1, 1) ∧ depth 1 (4 * d + 2) = (0, 1) ∧ depth 1 (4 * d + 3) = (0, 0) := by
  have step (n : ℕ) : depth 1 (n + 1) = more 1 (depth 1 n) := rfl
  have h : depth 1 (4 * d) = (1, 0) := by
    induction d with
    | zero => rfl
    | succ d ih => rw [show 4 * (d + 1) = 4 * d + 1 + 1 + 1 + 1 by ring, step, step, step, step, ih]; decide
  refine ⟨h, ?_, ?_, ?_⟩
  · rw [step, h]; decide
  · rw [show 4 * d + 2 = 4 * d + 1 + 1 by ring, step, step, h]; decide
  · rw [show 4 * d + 3 = 4 * d + 1 + 1 + 1 by ring, step, step, step, h]; decide
theorem pairs_cancel {R : Type*} [Ring R] (a b : R) (o : a * b = -(b * a)) : a * b + b * a = 0 := by rw [o]; exact neg_add_cancel _
theorem asked_by_rounds {R : Type*} [Ring R] (w q y : R) (ww : w * w = -1) (wq : w * q = q * w) (u v : ℤ) :
    (u • 1 + v • w) * ((1 - q) * (1 - y)) * (u • 1 - v • w) = (1 - q) * ((u ^ 2 + v ^ 2 : ℤ) • 1 - (u • 1 + v • w) * y * (u • 1 - v • w)) := by
  have c : (u • 1 + v • w) * (1 - q) = (1 - q) * (u • 1 + v • w) := by
    simp only [add_mul, mul_sub, mul_add, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, wq]; abel
  have n : (u • 1 + v • w) * (u • 1 - v • w) = (u ^ 2 + v ^ 2 : ℤ) • (1 : R) := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, smul_add, smul_smul, ww, smul_neg]
    rw [show (u ^ 2 + v ^ 2 : ℤ) = u * u + v * v by ring, add_smul, mul_comm u v]; abel
  rw [← mul_assoc, c, mul_assoc, mul_assoc]; congr 1
  rw [← mul_assoc, mul_sub _ 1 y, mul_one, sub_mul, n]
/-- how much two ports agree, as a share: the whole less twice the count of step 78 -/
def agree (q w : ℤ × ℤ) : ℚ := ((q.1 ^ 2 + q.2 ^ 2) * (w.1 ^ 2 + w.2 ^ 2) - 2 * (q.1 * w.2 - q.2 * w.1) ^ 2 : ℤ) / ((q.1 ^ 2 + q.2 ^ 2) * (w.1 ^ 2 + w.2 ^ 2) : ℤ)
theorem two_alike : depth 2 1 = (1, 2) ∧ depth (-2) 1 = (1, -2) ∧ |agree (1, 0) (1, 2) + agree (1, 0) (1, -2) + agree (1, 1) (1, -2) - agree (1, 1) (1, 2)| = 14 / 5 := by
  refine ⟨by decide, by decide, ?_⟩; unfold agree; norm_num [abs_of_neg]
/-- rounds with m alike, one after the other; k p is the same port as p -/
inductive Reached : ℤ × ℤ → Prop
  | start : Reached (1, 0)
  | round (m : ℤ) {a b : ℤ} : Reached (a, b) → Reached (a - m * b, b + m * a)
  | same {k a b : ℤ} : k ≠ 0 → Reached (k * a, k * b) → Reached (a, b)
  | size (k : ℤ) {a b : ℤ} : k ≠ 0 → Reached (a, b) → Reached (k * a, k * b)
theorem every_port (u v : ℤ) (h : ¬ (u = 0 ∧ v = 0)) : Reached (u, v) := by
  have prime : ∀ n : ℕ, ∀ u v : ℤ, (u ^ 2 + v ^ 2).natAbs ≤ n → IsCoprime u v → Reached (u, v) := fun n => by
    induction n with
    | zero =>
      intro u v h co
      have z : u ^ 2 + v ^ 2 = 0 := by simpa using h
      have hu : u = 0 := by nlinarith [sq_nonneg u, sq_nonneg v]
      have hv : v = 0 := by nlinarith [sq_nonneg u, sq_nonneg v]
      subst hu; subst hv; obtain ⟨a, b, ab⟩ := co; simp at ab
    | succ n ih =>
      intro u v h co
      by_cases v0 : v = 0
      · subst v0
        have un := (isCoprime_zero_right.1 co); rcases Int.isUnit_iff.1 un with rfl | rfl
        · exact .start
        · simpa using Reached.size (-1) (by norm_num) .start
      by_cases u0 : u = 0
      · subst u0
        have un := (isCoprime_zero_left.1 co)
        have two : Reached (1 - 1 * 0 - 1 * (0 + 1 * 1), 0 + 1 * 1 + 1 * (1 - 1 * 0)) := .round 1 (.round 1 .start)
        norm_num at two
        have one : Reached (0, 1) := by
          have t : Reached ((2 : ℤ) * 0, (2 : ℤ) * 1) := by simpa using two
          exact .same two_ne_zero t
        rcases Int.isUnit_iff.1 un with rfl | rfl
        · exact one
        · simpa using Reached.size (-1) (by norm_num) one
      -- c u - d v = 1 with c between 0 and |v|; then (u, v) is (1, m) done on (c, -d), up to size, and (c, -d) is smaller
      obtain ⟨s, t, st⟩ := co
      have vp : 0 < |v| := abs_pos.2 v0
      set c := s % v with hc
      set d := -(t + (s / v) * u) with hd
      have e : u * c - v * d = 1 := by have := Int.emod_add_ediv s v; rw [hc, hd]; linear_combination st + u * this
      have c0 : 0 ≤ c := Int.emod_nonneg _ v0
      have c1 : c < |v| := Int.emod_lt _ v0
      have up : 0 < |u| := abs_pos.2 u0
      have smaller : c ^ 2 + d ^ 2 < u ^ 2 + v ^ 2 := by
        have cs : c ^ 2 ≤ (|v| - 1) ^ 2 := by nlinarith
        have dv : |v| * |d| ≤ |u| * (|v| - 1) + 1 := by
          rw [← abs_mul, show v * d = u * c - 1 by linarith]
          calc |u * c - 1| ≤ |u * c| + |(1 : ℤ)| := abs_sub _ _
            _ = |u| * c + 1 := by rw [abs_mul, abs_of_nonneg c0, abs_one]
            _ ≤ |u| * (|v| - 1) + 1 := by nlinarith
        have du : |d| ≤ |u| := by
          by_contra no; push_neg at no; nlinarith
        have := sq_abs v; have := sq_abs u; have := sq_abs d; nlinarith [abs_nonneg d]
      have co' : IsCoprime c (-d) := ⟨u, v, by linarith⟩
      have small : (c ^ 2 + (-d) ^ 2).natAbs ≤ n := by
        have : c ^ 2 + (-d) ^ 2 < u ^ 2 + v ^ 2 := by rw [neg_sq]; exact smaller
        have := Int.natAbs_lt_natAbs_of_nonneg_of_lt (by positivity) this; omega
      have r := Reached.round (u * d + v * c) (ih c (-d) small co')
      have sz : c ^ 2 + d ^ 2 ≠ 0 := by
        intro z
        have hc0 : c = 0 := by nlinarith [sq_nonneg c, sq_nonneg d]
        have hd0 : d = 0 := by nlinarith [sq_nonneg c, sq_nonneg d]
        rw [hc0, hd0] at e; simp at e
      refine .same sz ?_
      have e1 : (c ^ 2 + d ^ 2) * u = c - (u * d + v * c) * -d := by linear_combination c * e
      have e2 : (c ^ 2 + d ^ 2) * v = -d + (u * d + v * c) * c := by linear_combination (-d) * e
      rw [e1, e2]; exact r
  have g0 : (Int.gcd u v : ℤ) ≠ 0 := by simpa [Int.gcd_eq_zero_iff] using h
  obtain ⟨a, ha⟩ := Int.gcd_dvd_left (a := u) (b := v); obtain ⟨b, hb⟩ := Int.gcd_dvd_right (a := u) (b := v)
  have co : IsCoprime a b := by
    refine ⟨Int.gcdA u v, Int.gcdB u v, mul_left_cancel₀ g0 ?_⟩
    linear_combination -(Int.gcd_eq_gcd_ab u v) - Int.gcdA u v * ha - Int.gcdB u v * hb
  have done := Reached.size _ g0 (prime _ a b le_rfl co)
  rwa [← ha, ← hb] at done
end TwoAlike
#print axioms TwoAlike.leaves_the_words
#print axioms TwoAlike.every_depth
#print axioms TwoAlike.every_order
#print axioms TwoAlike.one_stays
#print axioms TwoAlike.pairs_cancel
#print axioms TwoAlike.asked_by_rounds
#print axioms TwoAlike.two_alike
#print axioms TwoAlike.every_port
