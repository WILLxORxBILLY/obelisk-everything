import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Int.Order.Basic
import Mathlib.Tactic
/-! # Compare each way with each way. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 454)
Signed words in any group, e the minus sign. K: the facts, closed under products, and never a word with both signs. To compare two words is to read what lies between them: 1 on a fact, -1 on the opposite of a fact, 0 on a name.
A thing has come about in n ways, f 0, f 1 and so on. Nothing is added up but how many pairs compare to plus and how many to minus.
1. `read_mul`      what is read of a product of two that are not names is the product.
2. `squares`       each way compared with each way: that is a sum of squares, one for each kind of ways. Ways are of one kind if they compare to a fact or its opposite, and the number squared is how many of a kind there are, plus less minus. So it is never below 0 (`never_below`). n alike ways count n times n.
3. `plus_and_minus` t is asked, a word that squares to 1. Plus: each way left alone or with t done. Minus: with the opposite of t done. The pairs in the two together are four times the pairs without t. So the share of plus is the pairs in plus over the pairs in both, and it lies between 0 and 1 (`a_share`).
4. `no_three`      comparing is between two. So three lists of ways do nothing together that they do not do by two and by one.
5. `told_apart`    a record that tells the ways apart leaves only each way with itself. For what is other to something held is a name (`other_to_held`).
6. `any_names`     names drop out one by one. `all_turned`    turn the sign of all ways at once: nothing changes. `both_orders` : put the opposite of each way on the list as well: nothing is left, and there is no share. -/
open Finset BigOperators
set_option linter.unusedSectionVars false
namespace EachWithEach
variable {G : Type*} [Group G] (K : Subgroup G) (e : G)
open Classical in
noncomputable def read (w : G) : ℤ := if w ∈ K then 1 else if e * w ∈ K then -1 else 0
variable (ec : ∀ g, e * g = g * e) (ee : e * e = 1) (two : e ∉ K)
include ec ee two
theorem both (w : G) (h : w ∈ K) : e * w ∉ K := fun h' => two (by simpa using K.mul_mem h' (K.inv_mem h))
theorem read_e (w : G) : read K e (e * w) = -read K e w := by
  unfold read
  by_cases h : w ∈ K
  · rw [if_neg (both K e ec ee two w h), if_pos (by rwa [← mul_assoc, ee, one_mul]), if_pos h]
  · by_cases h' : e * w ∈ K
    · rw [if_pos h', if_neg h, if_pos h']; rfl
    · rw [if_neg h', if_neg (by rwa [← mul_assoc, ee, one_mul]), if_neg h, if_neg h']; rfl
theorem read_mul (a b : G) (ha : read K e a ≠ 0) : read K e (a * b) = read K e a * read K e b := by
  have fact (a b : G) (ha : a ∈ K) : read K e (a * b) = read K e b := by
    have h1 : a * b ∈ K ↔ b ∈ K := K.mul_mem_cancel_left ha
    have h2 : e * (a * b) ∈ K ↔ e * b ∈ K := by rw [show e * (a * b) = a * (e * b) by rw [← mul_assoc, ec, mul_assoc]]; exact K.mul_mem_cancel_left ha
    unfold read
    by_cases b1 : b ∈ K
    · rw [if_pos b1, if_pos (h1.2 b1)]
    · by_cases b2 : e * b ∈ K
      · rw [if_neg b1, if_pos b2, if_neg (mt h1.1 b1), if_pos (h2.2 b2)]
      · rw [if_neg b1, if_neg b2, if_neg (mt h1.1 b1), if_neg (mt h2.1 b2)]
  by_cases h : a ∈ K
  · rw [fact a b h, show read K e a = 1 by unfold read; rw [if_pos h], one_mul]
  · have h' : e * a ∈ K := by by_contra n; exact ha (by unfold read; rw [if_neg h, if_neg n])
    have := fact (e * a) b h'
    rw [mul_assoc, read_e K e ec ee two] at this
    rw [show read K e a = -1 by unfold read; rw [if_neg h, if_pos h']]; linarith
theorem read_inv (a : G) : read K e a⁻¹ = read K e a := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  have h1 : a⁻¹ ∈ K ↔ a ∈ K := K.inv_mem_iff
  have h2 : e * a⁻¹ ∈ K ↔ e * a ∈ K := by rw [← K.inv_mem_iff, mul_inv_rev, inv_inv, ei, ← ec]
  unfold read
  by_cases b1 : a ∈ K
  · rw [if_pos b1, if_pos (h1.2 b1)]
  · by_cases b2 : e * a ∈ K
    · rw [if_neg b1, if_pos b2, if_neg (mt h1.1 b1), if_pos (h2.2 b2)]
    · rw [if_neg b1, if_neg b2, if_neg (mt h1.1 b1), if_neg (mt h2.1 b2)]
theorem read_one : read K e 1 = 1 := by unfold read; rw [if_pos K.one_mem]
omit ec ee two in
theorem read_sq (a : G) (h : read K e a ≠ 0) : read K e a * read K e a = 1 := by unfold read at *; split_ifs at * <;> simp_all
/-- t is read between each way and each way -/
noncomputable def pairs {ι : Type*} [Fintype ι] (f : ι → G) (t : G) : ℤ := ∑ i, ∑ j, read K e ((f i)⁻¹ * t * f j)
/-- two ways are of one kind -/
def kind {ι : Type*} (f : ι → G) : Setoid ι where
  r i j := read K e ((f i)⁻¹ * f j) ≠ 0
  iseqv := by
    refine ⟨fun i => by rw [inv_mul_cancel, read_one K e ec ee two]; exact one_ne_zero, fun {i j} h => ?_, fun {i j k} h h' => ?_⟩
    · rw [← read_inv K e ec ee two, mul_inv_rev, inv_inv]; exact h
    · rw [show (f i)⁻¹ * f k = ((f i)⁻¹ * f j) * ((f j)⁻¹ * f k) by group, read_mul K e ec ee two _ _ h]; exact mul_ne_zero h h'
open Classical in
theorem squares {ι : Type*} [Fintype ι] (f : ι → G) :
    pairs K e f 1 = ∑ c : Quotient (kind K e ec ee two f), (∑ i ∈ univ.filter fun i => Quotient.mk (kind K e ec ee two f) i = c, read K e ((f c.out)⁻¹ * f i)) ^ 2 := by
  have key (i j : ι) : read K e ((f i)⁻¹ * 1 * f j) = ∑ c : Quotient (kind K e ec ee two f), (if Quotient.mk (kind K e ec ee two f) i = c then read K e ((f c.out)⁻¹ * f i) else 0) * (if Quotient.mk (kind K e ec ee two f) j = c then read K e ((f c.out)⁻¹ * f j) else 0) := by
    rw [Finset.sum_eq_single (Quotient.mk (kind K e ec ee two f) i) (fun c _ n => by rw [if_neg (Ne.symm n), zero_mul]) (fun n => absurd (mem_univ _) n), if_pos rfl, mul_one]
    set r := (Quotient.mk (kind K e ec ee two f) i).out with hr
    have ri : read K e ((f r)⁻¹ * f i) ≠ 0 := Quotient.exact (s := kind K e ec ee two f) (Quotient.out_eq _)
    by_cases h : Quotient.mk (kind K e ec ee two f) j = Quotient.mk (kind K e ec ee two f) i
    · rw [if_pos h, show (f r)⁻¹ * f j = ((f r)⁻¹ * f i) * ((f i)⁻¹ * f j) by group, read_mul K e ec ee two _ _ ri, ← mul_assoc, read_sq K e _ ri, one_mul]
    · rw [if_neg h, mul_zero]; by_contra n; exact h (Quotient.sound (s := kind K e ec ee two f) n).symm
  unfold pairs
  simp only [key, sq, sum_filter, sum_mul_sum]
  exact (sum_congr rfl fun i _ => sum_comm).trans sum_comm
theorem never_below {ι : Type*} [Fintype ι] (f : ι → G) : 0 ≤ pairs K e f 1 := by
  classical
  rw [squares K e ec ee two]; exact sum_nonneg fun c _ => sq_nonneg _
/-- each way left alone, or with t done -/
def done {ι : Type*} (f : ι → G) (t : G) : Bool × ι → G := fun p => if p.1 then t * f p.2 else f p.2
theorem round_pairs {ι : Type*} [Fintype ι] (f : ι → G) (t : G) (tt : t * t = 1) : pairs K e (done f t) 1 = 2 * pairs K e f 1 + 2 * pairs K e f t := by
  have ti : t⁻¹ = t := inv_eq_of_mul_eq_one_right tt
  unfold pairs done
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, if_true, if_false, Bool.false_eq_true, sum_add_distrib]
  have a (i j : ι) : (t * f i)⁻¹ * 1 * (t * f j) = (f i)⁻¹ * 1 * f j := by group
  have b (i j : ι) : (t * f i)⁻¹ * 1 * f j = (f i)⁻¹ * t * f j := by rw [mul_inv_rev, ti, mul_one]
  have c (i j : ι) : (f i)⁻¹ * 1 * (t * f j) = (f i)⁻¹ * t * f j := by group
  simp only [a, b, c]; ring
theorem opposite {ι : Type*} [Fintype ι] (f : ι → G) (t : G) : pairs K e f (e * t) = -pairs K e f t := by
  unfold pairs; rw [← sum_neg_distrib]; refine sum_congr rfl fun i _ => ?_
  rw [← sum_neg_distrib]; refine sum_congr rfl fun j _ => ?_
  rw [← read_e K e ec ee two]; congr 1; rw [← mul_assoc (f i)⁻¹, ← ec]; group
theorem plus_and_minus {ι : Type*} [Fintype ι] (f : ι → G) (t : G) (tt : t * t = 1) :
    pairs K e (done f t) 1 + pairs K e (done f (e * t)) 1 = 4 * pairs K e f 1 ∧ pairs K e (done f t) 1 - pairs K e (done f (e * t)) 1 = 4 * pairs K e f t := by
  have t' : e * t * (e * t) = 1 := by rw [show e * t * (e * t) = e * (t * e) * t by group, ← ec, show e * (e * t) * t = (e * e) * (t * t) by group, ee, tt, one_mul]
  rw [round_pairs K e ec ee two f t tt, round_pairs K e ec ee two f _ t', opposite K e ec ee two]; constructor <;> ring
/-- so what is read of t, over the pairs without t, lies between -1 and 1 -/
theorem a_share {ι : Type*} [Fintype ι] (f : ι → G) (t : G) (tt : t * t = 1) : -pairs K e f 1 ≤ pairs K e f t ∧ pairs K e f t ≤ pairs K e f 1 := by
  have t' : e * t * (e * t) = 1 := by rw [show e * t * (e * t) = e * (t * e) * t by group, ← ec, show e * (e * t) * t = (e * e) * (t * t) by group, ee, tt, one_mul]
  have h1 := never_below K e ec ee two (done f t); have h2 := never_below K e ec ee two (done f (e * t))
  rw [round_pairs K e ec ee two f _ tt] at h1; rw [round_pairs K e ec ee two f _ t', opposite K e ec ee two] at h2; constructor <;> linarith
/-- n ways that are all alike: n times n pairs -/
theorem alike_ways (n : ℕ) (g : G) : pairs K e (fun _ : Fin n => g) 1 = n * n := by
  unfold pairs; simp only [mul_one, inv_mul_cancel, read_one K e ec ee two, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
/-- pairs only: with three lists of ways there is nothing that the lists by two and by one do not have -/
theorem no_three {ι κ μ : Type*} [Fintype ι] [Fintype κ] [Fintype μ] (f : ι → G) (g : κ → G) (h : μ → G) (t : G) :
    pairs K e (Sum.elim f (Sum.elim g h)) t = pairs K e (Sum.elim f g) t + pairs K e (Sum.elim g h) t + pairs K e (Sum.elim f h) t - pairs K e f t - pairs K e g t - pairs K e h t := by
  unfold pairs; simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, sum_add_distrib]; ring
/-- what is other to something held is a name -/
theorem other_to_held (c w : G) (hc : c ∈ K) (o : c * w = e * (w * c)) : read K e w = 0 := by
  have no (v : G) (hv : v ∈ K) (o : c * v = e * (v * c)) : False := by
    apply two
    have h := K.mul_mem (K.mul_mem hc hv) (K.inv_mem (K.mul_mem hv hc))
    rwa [o, mul_assoc, mul_inv_cancel, mul_one] at h
  unfold read
  rw [if_neg fun h => no w h o, if_neg fun h => no (e * w) h (by rw [← mul_assoc, ← ec, mul_assoc, o, mul_assoc e w c])]
/-- a record tells the ways apart: between each two lies something that is other to what is held. Then only each way with itself is left. -/
theorem told_apart {ι : Type*} [Fintype ι] [DecidableEq ι] (f : ι → G) (t : G) (c : ι → ι → G) (hc : ∀ i j, i ≠ j → c i j ∈ K) (o : ∀ i j, i ≠ j → c i j * ((f i)⁻¹ * t * f j) = e * ((f i)⁻¹ * t * f j * c i j)) : pairs K e f t = ∑ i, read K e ((f i)⁻¹ * t * f i) := by
  unfold pairs; refine sum_congr rfl fun i _ => ?_
  exact sum_eq_single i (fun j _ n => other_to_held K e ec ee two _ _ (hc i j n.symm) (o i j n.symm)) fun n => absurd (mem_univ _) n
/-- the sign of the ways, all turned at once, is no part of it -/
theorem all_turned {ι : Type*} [Fintype ι] (f : ι → G) (t : G) : pairs K e (fun i => e * f i) t = pairs K e f t := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  unfold pairs; refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  congr 1; rw [mul_inv_rev, ei, ← ec, show e * (f i)⁻¹ * t * (e * f j) = e * ((f i)⁻¹ * t * e) * f j by group, ← ec, show e * (e * ((f i)⁻¹ * t)) * f j = (e * e) * ((f i)⁻¹ * t * f j) by group, ee, one_mul]
omit ec ee two in
/-- any change of names that keeps the minus sign, such as calling one start thing's plus its minus, done to the ways, to t and to what is held: no count changes -/
theorem any_names {ι : Type*} [Fintype ι] (φ : G ≃* G) (he : φ e = e) (f : ι → G) (t : G) : pairs (K.map φ.toMonoidHom) e (fun i => φ (f i)) (φ t) = pairs K e f t := by
  have m (w : G) : φ w ∈ K.map φ.toMonoidHom ↔ w ∈ K := ⟨fun ⟨v, hv, h⟩ => by rwa [← φ.injective h], fun h => ⟨w, h, rfl⟩⟩
  have r (w : G) : read (K.map φ.toMonoidHom) e (φ w) = read K e w := by
    have m2 : e * φ w ∈ K.map φ.toMonoidHom ↔ e * w ∈ K := by rw [← m, map_mul, he]
    unfold read
    by_cases h1 : w ∈ K
    · rw [if_pos h1, if_pos ((m w).2 h1)]
    · by_cases h2 : e * w ∈ K
      · rw [if_neg h1, if_pos h2, if_neg (mt (m w).1 h1), if_pos (m2.2 h2)]
      · rw [if_neg h1, if_neg h2, if_neg (mt (m w).1 h1), if_neg (mt m2.1 h2)]
  unfold pairs; simp only [← map_inv, ← map_mul, r]
/-- each way with its opposite as well: nothing is left, and there is no share -/
theorem both_orders {ι : Type*} [Fintype ι] (f : ι → G) (t : G) : pairs K e (Sum.elim f fun i => e * f i) t = 0 := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  have a (i j : ι) : read K e ((f i)⁻¹ * t * (e * f j)) = -read K e ((f i)⁻¹ * t * f j) := by
    rw [← read_e K e ec ee two]; congr 1; rw [← mul_assoc _ e, ← ec]; group
  have b (i j : ι) : read K e ((e * f i)⁻¹ * t * f j) = -read K e ((f i)⁻¹ * t * f j) := by
    rw [← read_e K e ec ee two]; congr 1; rw [mul_inv_rev, ei, ← ec]; group
  have c := all_turned K e ec ee two f t
  unfold pairs at *
  simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, sum_add_distrib, a, b, sum_neg_distrib]; rw [c]; ring
end EachWithEach
#print axioms EachWithEach.read_mul
#print axioms EachWithEach.squares
#print axioms EachWithEach.never_below
#print axioms EachWithEach.round_pairs
#print axioms EachWithEach.plus_and_minus
#print axioms EachWithEach.a_share
#print axioms EachWithEach.alike_ways
#print axioms EachWithEach.no_three
#print axioms EachWithEach.other_to_held
#print axioms EachWithEach.told_apart
#print axioms EachWithEach.all_turned
#print axioms EachWithEach.any_names
#print axioms EachWithEach.both_orders
