import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # What is sure stays sure, and so an opposite pair counts minus one. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 462)
Signed words, e the minus sign, K the facts, as in EachWithEach.lean. A thing has come about in the ways f. To ask t: plus is a round in which each way is left alone or has t done, minus the same with the opposite of t. Each way is compared with each way. Nothing is said of how much a pair counts: p for a fact, m for the opposite of a fact, n for a name.
1. `minus_one`   let t be sure, a fact, and one way only. If minus never comes, its pairs count nothing together, and then m = -p.
2. `name_nothing` let two ways have a name between them, and t be sure, and silent to both. If minus never comes here either, then n = 0.
3. `sure_stays`  and with p, -p and 0 it is so for every list of ways in which t is sure: minus has no pairs left, plus less minus. So the demand is met, and by these numbers only. -/
open Finset BigOperators
set_option linter.unusedSectionVars false
namespace SureIsSure
variable {G : Type*} [Group G] (K : Subgroup G) (e : G) (p m n : ℝ)
open Classical in
/-- what a pair counts -/
noncomputable def worth (w : G) : ℝ := if w ∈ K then p else if e * w ∈ K then m else n
/-- all pairs of a list of ways -/
noncomputable def pairs {ι : Type*} [Fintype ι] (f : ι → G) : ℝ := ∑ i, ∑ j, worth K e p m n ((f i)⁻¹ * f j)
/-- each way left alone, or with t done -/
def done {ι : Type*} (f : ι → G) (t : G) : Bool × ι → G := fun q => if q.1 then t * f q.2 else f q.2
variable (ec : ∀ g, e * g = g * e) (ee : e * e = 1) (two : e ∉ K)
include ec ee two
theorem opp (w : G) (h : w ∈ K) : worth K e p m n (e * w) = m := by
  have no : e * w ∉ K := fun h' => two (by simpa using K.mul_mem h' (K.inv_mem h))
  unfold worth; rw [if_neg no, if_pos (by rwa [← mul_assoc, ee, one_mul])]
theorem fact (w : G) (h : w ∈ K) : worth K e p m n w = p := by unfold worth; rw [if_pos h]
theorem name (w : G) (h : w ∉ K) (h' : e * w ∉ K) : worth K e p m n w = n ∧ worth K e p m n (e * w) = n := by
  refine ⟨by unfold worth; rw [if_neg h, if_neg h'], ?_⟩
  unfold worth; rw [if_neg h', if_neg (by rwa [← mul_assoc, ee, one_mul])]
theorem minus_one (t : G) (sure : t ∈ K) (tt : t * t = 1) (never : pairs K e p m n (done (fun _ : Fin 1 => (1 : G)) (e * t)) = 0) : m = -p := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  have ti : t⁻¹ = t := inv_eq_of_mul_eq_one_right tt
  unfold pairs done at never
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, if_true, if_false, Bool.false_eq_true, univ_unique, sum_singleton, mul_one, inv_one, one_mul, inv_mul_cancel, mul_inv_rev, ei, ti] at never
  have c : e * t * (e * t) = 1 := by rw [show e * t * (e * t) = e * (t * e) * t by group, ← ec, show e * (e * t) * t = (e * e) * (t * t) by group, ee, tt, one_mul]
  rw [fact K e p m n ec ee two 1 K.one_mem, ← ec, c, fact K e p m n ec ee two 1 K.one_mem, opp K e p m n ec ee two t sure] at never; linarith
theorem name_nothing (t w : G) (sure : t ∈ K) (tt : t * t = 1) (tw : t * w = w * t) (h : w ∉ K) (h' : e * w ∉ K) (mp : m = -p) (never : pairs K e p m n (done (fun i : Fin 2 => if i = 0 then (1 : G) else w) (e * t)) = 0) : n = 0 := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  have ti : t⁻¹ = t := inv_eq_of_mul_eq_one_right tt
  have wi : w⁻¹ ∉ K := fun x => h (by simpa using K.inv_mem x)
  have wi' : e * w⁻¹ ∉ K := fun x => h' (by have := K.inv_mem x; rwa [mul_inv_rev, inv_inv, ei, ← ec] at this)
  have a1 := name K e p m n ec ee two w h h'
  have a2 := name K e p m n ec ee two w⁻¹ wi wi'
  have tK (v : G) : v * t ∈ K ↔ v ∈ K := K.mul_mem_cancel_right sure
  have b1 := name K e p m n ec ee two (w * t) (by rwa [tK]) (by rwa [← mul_assoc, tK])
  have b2 := name K e p m n ec ee two (w⁻¹ * t) (by rwa [tK]) (by rwa [← mul_assoc, tK])
  have o1 := fact K e p m n ec ee two 1 K.one_mem
  have o2 := opp K e p m n ec ee two t sure
  have tw' : t * w⁻¹ = w⁻¹ * t := by rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, ← tw, mul_inv_cancel_right]
  unfold pairs done at never
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, if_true, if_false, Bool.false_eq_true, Fin.sum_univ_two, Fin.isValue, one_ne_zero, mul_one, inv_one, one_mul, mul_inv_rev, ei, ti] at never
  have c1 : t * e * (e * t) = 1 := by rw [show t * e * (e * t) = t * (e * e) * t by group, ee, mul_one, tt]
  have c2 : t * e * (e * t * w) = w := by rw [← mul_assoc, c1, one_mul]
  have c3 : w⁻¹ * (t * e) * (e * t) = w⁻¹ := by rw [mul_assoc, c1, mul_one]
  have c4 : w⁻¹ * (t * e) * (e * t * w) = 1 := by rw [← mul_assoc, c3, inv_mul_cancel]
  have c5 : t * e = e * t := (ec t).symm
  have c6 : t * e * w = e * (w * t) := by rw [← tw, ← mul_assoc, c5]
  have c7 : w⁻¹ * (t * e) = e * (w⁻¹ * t) := by rw [← mul_assoc, ← ec]
  have c8 : w⁻¹ * (t * e) * w = e * t := by rw [c7, mul_assoc, ← tw', mul_assoc, inv_mul_cancel, mul_one]
  have c9 : e * t * w = e * (w * t) := by rw [mul_assoc, tw]
  have c10 : w⁻¹ * (e * t) = e * (w⁻¹ * t) := by rw [← c5, c7]
  have c11 : w⁻¹ * (e * t * w) = e * t := by rw [← mul_assoc, c10, ← c7, c8]
  rw [c1, c2, c3, c4, c8, c11, c6, c7, c9, c10, c5, inv_mul_cancel, o1, o2, a1.1, a2.1, b1.2, b2.2, mp] at never; linarith
theorem sure_stays {ι : Type*} [Fintype ι] (f : ι → G) (t : G) (tt : t * t = 1) (sure : ∀ i, (f i)⁻¹ * t * f i ∈ K) : pairs K e p (-p) 0 (done f (e * t)) = 0 := by
  have ei : e⁻¹ = e := inv_eq_of_mul_eq_one_right ee
  have ti : t⁻¹ = t := inv_eq_of_mul_eq_one_right tt
  have right (v k : G) (hk : k ∈ K) : worth K e p (-p) 0 (e * (v * k)) = -worth K e p (-p) 0 v := by
    have h1 : v * k ∈ K ↔ v ∈ K := K.mul_mem_cancel_right hk
    have h2 : e * (v * k) ∈ K ↔ e * v ∈ K := by rw [← mul_assoc]; exact K.mul_mem_cancel_right hk
    have h3 : e * (e * (v * k)) ∈ K ↔ v ∈ K := by rw [← mul_assoc, ee, one_mul, h1]
    unfold worth
    by_cases b1 : v ∈ K
    · have b2 : e * v ∉ K := fun x => two (by simpa using K.mul_mem x (K.inv_mem b1))
      rw [if_neg (mt h2.1 b2), if_pos (h3.2 b1), if_pos b1]
    · by_cases b2 : e * v ∈ K
      · rw [if_pos (h2.2 b2), if_neg b1, if_pos b2, neg_neg]
      · rw [if_neg (mt h2.1 b2), if_neg (mt h3.1 b1), if_neg b1, if_neg b2, neg_zero]
  unfold pairs done
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, if_true, if_false, Bool.false_eq_true]
  rw [← sum_add_distrib]; refine sum_eq_zero fun i _ => ?_
  rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]; refine sum_eq_zero fun j _ => ?_
  have a : (e * t * f i)⁻¹ * (e * t * f j) = (f i)⁻¹ * f j := by group
  have b : (f i)⁻¹ * (e * t * f j) = e * ((f i)⁻¹ * f j * ((f j)⁻¹ * t * f j)) := by rw [show (f i)⁻¹ * f j * ((f j)⁻¹ * t * f j) = (f i)⁻¹ * t * f j by group, ← mul_assoc, ← mul_assoc, ← mul_assoc, ← mul_assoc, ← ec]
  have c : (e * t * f i)⁻¹ * f j = e * ((f i)⁻¹ * f j * ((f j)⁻¹ * t * f j)) := by rw [← b, mul_inv_rev, mul_inv_rev, ei, ti, ← ec t]; group
  rw [a, b, c, right _ _ (sure j)]; ring
end SureIsSure
#print axioms SureIsSure.minus_one
#print axioms SureIsSure.name_nothing
#print axioms SureIsSure.sure_stays
