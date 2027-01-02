import Ways
/-! # Are the pieces the signs of rings? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 82.
S = the held things. Each is there in both orders, and the two have opposite signs: twins. A way = which twin of each thing one holds. A ring = a set of held things that adds up to nothing. Its sign = the product of the signs of its things. `Ways` is closure/ways/Ways.lean (run 81). -/
open Finset Matrix Ways
namespace Rings
variable {S : Type*} [Fintype S] [DecidableEq S]
/-- the sign of the ring A in the way s -/
def sign (A : Finset S) (s : S → Bool) : ℝ := ∏ x ∈ A, piece (s x)
omit [Fintype S] in
theorem sign_mul (A B : Finset S) (s : S → Bool) : sign A s * sign B s = sign (symmDiff A B) s := by
  have hA : sign A s = sign (A \ B) s * sign (A ∩ B) s := by unfold sign; rw [← prod_union (disjoint_sdiff_inter A B), sdiff_union_inter]
  have hB : sign B s = sign (B \ A) s * sign (A ∩ B) s := by unfold sign; rw [inter_comm, ← prod_union (disjoint_sdiff_inter B A), sdiff_union_inter]
  have hh : sign (A ∩ B) s * sign (A ∩ B) s = 1 := by unfold sign; rw [← prod_mul_distrib]; exact prod_eq_one fun x _ => piece_sq (s x)
  have hS : sign (symmDiff A B) s = sign (A \ B) s * sign (B \ A) s := by unfold sign; exact prod_union disjoint_sdiff_sdiff
  rw [hA, hB, hS]; calc _ = sign (A \ B) s * sign (B \ A) s * (sign (A ∩ B) s * sign (A ∩ B) s) := by ring
    _ = _ := by rw [hh, mul_one]
/-- **1. If all twins are there, each once, every ring comes out even:** as often plus as minus. So "all of it" by itself has no gap anywhere. -/
theorem all_is_even (A : Finset S) (h : A.Nonempty) : ∑ s : S → Bool, sign A s = 0 := by
  obtain ⟨a, ha⟩ := h
  let flip : (S → Bool) ≃ (S → Bool) := Function.Involutive.toPerm (fun s => Function.update s a (!(s a))) (by intro s; ext x; by_cases e : x = a <;> simp [Function.update, e])
  have t : ∀ s, sign A (flip s) = - sign A s := by
    intro s; unfold sign
    rw [← mul_prod_erase A _ ha, ← mul_prod_erase A (fun x => piece (s x)) ha]
    have h1 : flip s a = !(s a) := by simp [flip, Function.Involutive.toPerm]
    have h2 : ∏ x ∈ A.erase a, piece (flip s x) = ∏ x ∈ A.erase a, piece (s x) := prod_congr rfl fun x hx => by
      have : x ≠ a := (mem_erase.1 hx).1
      simp [flip, Function.Involutive.toPerm, Function.update, this]
    rw [h1, h2, piece_not]; ring
  have e := Equiv.sum_comp flip fun s => sign A s
  rw [sum_congr rfl fun s _ => t s, sum_neg_distrib] at e; linarith
/-- **2. Two different rings have nothing to do with each other, also if they share things.** -/
theorem two_rings (A B : Finset S) : ∑ s : S → Bool, sign A s * sign B s = if A = B then (Fintype.card (S → Bool) : ℝ) else 0 := by
  rw [sum_congr rfl fun s _ => sign_mul A B s]
  by_cases h : A = B
  · subst h; rw [if_pos rfl, symmDiff_self]; simp [sign]
  · rw [if_neg h]; exact all_is_even _ (nonempty_iff_ne_empty.2 fun e => h (symmDiff_eq_bot.1 (by simpa using e)))
omit [Fintype S] in
/-- **3. The sign of a ring is no name.** To rename a place turns the signs of all things at it (the set V). A ring that has an even number of them keeps its sign. -/
theorem no_name (A V : Finset S) (s : S → Bool) (even : Even (A ∩ V).card) : sign A (fun x => if x ∈ V then !(s x) else s x) = sign A s := by
  have e : ∀ x, piece (if x ∈ V then !(s x) else s x) = (if x ∈ V then -1 else 1) * piece (s x) := fun x => by by_cases h : x ∈ V <;> simp [h, piece_not]
  unfold sign; rw [prod_congr rfl fun x _ => e x, prod_mul_distrib, prod_ite, prod_const_one, mul_one, prod_const, filter_mem_eq_inter, even.neg_one_pow, one_mul]
/-- **4. Rings that close up multiply to plus.** If each thing is in an even number of the rings of a family, the product of their signs is + 1, in every way. -/
theorem closed_is_plus {ι : Type*} [DecidableEq ι] (F : Finset ι) (A : ι → Finset S) (s : S → Bool) (closed : ∀ x, Even (F.filter fun i => x ∈ A i).card) : ∏ i ∈ F, sign (A i) s = 1 := by
  have e : ∀ i, sign (A i) s = ∏ x, if x ∈ A i then piece (s x) else 1 := fun i => by unfold sign; rw [prod_ite_mem, univ_inter]
  rw [prod_congr rfl fun i _ => e i, prod_comm]
  refine prod_eq_one fun x _ => ?_
  rw [prod_ite, prod_const_one, mul_one, prod_const]
  obtain ⟨k, hk⟩ := closed x
  rw [hk, ← two_mul, pow_mul, sq, piece_sq, one_pow]
/-- **4b. No ring of a closed family turns alone.** (Lincoln's question.) If the family closes up, and in two picks all its other rings have the same sign, then so has this one. -/
theorem not_alone {ι : Type*} [DecidableEq ι] (F : Finset ι) (A : ι → Finset S) (closed : ∀ x, Even (F.filter fun i => x ∈ A i).card) (i : ι) (hi : i ∈ F) (s t : S → Bool) (others : ∀ k ∈ F, k ≠ i → sign (A k) s = sign (A k) t) : sign (A i) s = sign (A i) t := by
  have a := closed_is_plus F A s closed; have b := closed_is_plus F A t closed
  rw [← mul_prod_erase F _ hi] at a b
  rw [prod_congr rfl fun k hk => others k (mem_erase.1 hk).2 (mem_erase.1 hk).1] at a
  have n : ∏ k ∈ F.erase i, sign (A k) t ≠ 0 := fun h => by rw [h, mul_zero] at b; exact zero_ne_one b
  exact mul_right_cancel₀ n (a.trans b.symm)
/-- **5. So counts of ring signs are such gaps as run 81 needs.** Each link i has N rings round it, and all these rings are different. Its gap is the sum of their signs. If the mean of all ways that tell t is a sum in t, it is the way with the least squares. No measure on ways is put in but "each twin is there once". -/
theorem ring_gaps_are_least {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (N : ℕ) (hN : 0 < N) (ring : ι → Fin N → Finset S) (different : ∀ i n j m, ring i n = ring j m → i = j ∧ n = m)
    (A : Matrix κ ι ℝ) (R : Matrix ι κ ℝ) (mean : ∀ t i, ∑ s ∈ univ.filter (fun s : S → Bool => A *ᵥ (fun i => ∑ n, sign (ring i n) s) = t), ((∑ n, sign (ring i n) s) - (R *ᵥ t) i) = 0) (y : ι → ℝ) :
    A *ᵥ (R *ᵥ (A *ᵥ y)) = A *ᵥ y ∧ ∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 ≤ ∑ i, y i ^ 2 ∧ (∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 = ∑ i, y i ^ 2 → R *ᵥ (A *ᵥ y) = y) := by
  refine mean_is_least (fun (s : S → Bool) i => ∑ n, sign (ring i n) s) (N * Fintype.card (S → Bool)) (by have : 0 < Fintype.card (S → Bool) := Fintype.card_pos; positivity) ?_ A R mean y
  intro i j
  have e : ∀ s : S → Bool, (∑ n, sign (ring i n) s) * (∑ m, sign (ring j m) s) = ∑ n, ∑ m, sign (ring i n) s * sign (ring j m) s := fun s => sum_mul_sum _ _ _ _
  rw [sum_congr rfl fun s _ => e s, sum_comm, sum_congr rfl fun n _ => sum_comm, sum_congr rfl fun n _ => sum_congr rfl fun m _ => two_rings (ring i n) (ring j m)]
  by_cases h : i = j
  · subst h
    rw [if_pos rfl, sum_congr rfl fun n _ => by rw [sum_eq_single n (fun m _ hm => if_neg fun k => hm (different _ _ _ _ k).2.symm) fun h => absurd (mem_univ n) h, if_pos rfl]]
    simp
  · rw [if_neg h]; exact sum_eq_zero fun n _ => sum_eq_zero fun m _ => if_neg fun k => h (different _ _ _ _ k).1
end Rings
#print axioms Rings.all_is_even
#print axioms Rings.two_rings
#print axioms Rings.no_name
#print axioms Rings.closed_is_plus
#print axioms Rings.not_alone
#print axioms Rings.ring_gaps_are_least
