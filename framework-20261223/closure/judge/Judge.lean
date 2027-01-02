import Mathlib
/-! # The judge is outside the place. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 95.
A complete place of k cells: every question about it is carried by a thing of it (the Finster session's demand). Up to what is silent to all, its meanings are k pairs side by side: V k. Each meaning but nothing is made.
By run 94 things can share an open answer just when one made thing is other to all of them. -/
open Finset
set_option linter.unusedSectionVars false
namespace Judge
/-- the meanings of k cells: for each cell, is x in it, is y in it -/
abbrev V (k : ℕ) := (Fin k → ZMod 2) × (Fin k → ZMod 2)
/-- other, by twos: cell by cell, x against y -/
def B (k : ℕ) : V k →ₗ[ZMod 2] V k →ₗ[ZMod 2] ZMod 2 := LinearMap.mk₂ (ZMod 2) (fun u v => ∑ i, (u.1 i * v.2 i + u.2 i * v.1 i))
  (fun u u' v => by rw [← sum_add_distrib]; exact sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
  (fun c u v => by rw [smul_eq_mul, mul_sum]; exact sum_congr rfl fun i _ => by simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)
  (fun u v v' => by rw [← sum_add_distrib]; exact sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
  (fun c u v => by rw [smul_eq_mul, mul_sum]; exact sum_congr rfl fun i _ => by simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)
theorem B_apply (k : ℕ) (u v : V k) : B k u v = ∑ i, (u.1 i * v.2 i + u.2 i * v.1 i) := rfl
/-- r things can share an open answer at the place: they are silent to each other, each can be told alone, and one thing is other to all of them -/
def CanShare (k r : ℕ) : Prop := ∃ (a t : Fin r → V k) (c : V k), (∀ i j, B k (a i) (a j) = 0) ∧ (∀ i j, B k (t i) (a j) = if i = j then 1 else 0) ∧ ∀ i, B k c (a i) = 1
theorem size (k : ℕ) : Module.finrank (ZMod 2) (V k) = 2 * k := by
  rw [Module.finrank_prod, Module.finrank_fin_fun]; ring
/-- **1. At a complete place of k cells just k can share an answer,** and no more. -/
theorem just_k (k r : ℕ) : CanShare k r ↔ r ≤ k := by
  constructor
  · rintro ⟨a, t, _, sil, alone, _⟩
    have li : LinearIndependent (ZMod 2) (Sum.elim a t) := by
      rw [Fintype.linearIndependent_iff]
      intro g h
      rw [Fintype.sum_sum_type] at h
      simp only [Sum.elim_inl, Sum.elim_inr] at h
      have ht : ∀ j, g (Sum.inr j) = 0 := fun j => by
        have := congrArg (fun v => B k v (a j)) h
        simpa [map_add, map_sum, LinearMap.add_apply, LinearMap.sum_apply, sil, alone] using this
      have ha : ∀ j, g (Sum.inl j) = 0 := fun j => by
        have h' : ∑ i, g (Sum.inl i) • a i = 0 := by simpa [ht] using h
        have := congrArg (fun v => B k (t j) v) h'
        simpa [map_sum, alone] using this
      rintro (j | j); exacts [ha j, ht j]
    have := li.fintype_card_le_finrank
    rw [size, Fintype.card_sum, Fintype.card_fin] at this; omega
  · intro h
    let f : Fin r → Fin k := Fin.castLE h
    have fi : Function.Injective f := Fin.castLE_injective h
    refine ⟨fun i => (Pi.single (f i) 1, 0), fun i => (0, Pi.single (f i) 1), (0, fun _ => 1), fun i j => ?_, fun i j => ?_, fun i => ?_⟩
    · simp [B_apply]
    · simp [B_apply, Pi.single_apply, fi.eq_iff, eq_comm]
    · simp [B_apply, Pi.single_apply]
/-- **2. The record at the place, the judge outside: two cells.** D7: recover(record, query) is external. Say it of a complete place. The thing and its record are there, so two can share. The judge is not, so three can not. Then the place has just two cells. -/
theorem record_in_judge_out (k : ℕ) : (CanShare k 2 ∧ ¬ CanShare k 3) ↔ k = 2 := by
  rw [just_k, just_k]; omega
/-- **3. Each two other: at most 2 k + 1 things.** -/
theorem at_most {k m : ℕ} (v : Fin m → V k) (o : ∀ i j, i ≠ j → B k (v i) (v j) = 1) : m ≤ 2 * k + 1 := by
  by_contra big
  -- leave one out: 2 k + 1 of them and the last; then all but one of the first are independent
  have self : ∀ u : V k, B k u u = 0 := fun u => by
    rw [B_apply]; refine sum_eq_zero fun i _ => ?_
    have : (2 : ZMod 2) = 0 := rfl
    linear_combination (u.1 i * u.2 i) * this
  let φ : (Fin m → ZMod 2) →ₗ[ZMod 2] V k := Fintype.linearCombination (ZMod 2) (ZMod 2) v
  have hφ : ∀ g, φ g = ∑ i, g i • v i := fun g => Fintype.linearCombination_apply _ _ _
  -- a sum that is nothing takes all of them alike
  have alike : ∀ g ∈ LinearMap.ker φ, ∀ j, g j = ∑ i, g i := fun g hg j => by
    have h : ∑ i, g i * B k (v i) (v j) = 0 := by
      have := congrArg (fun u => B k u (v j)) (show ∑ i, g i • v i = 0 by rw [← hφ]; exact hg)
      simpa [map_sum, LinearMap.sum_apply] using this
    have h2 : ∑ i, g i * B k (v i) (v j) = ∑ i, g i - g j := by
      rw [eq_sub_iff_add_eq, ← sum_erase_add _ _ (mem_univ j), self, mul_zero, add_zero, ← sum_erase_add univ g (mem_univ j)]
      congr 1; exact sum_congr rfl fun i hi => by rw [o i j (ne_of_mem_erase hi), mul_one]
    rw [h2] at h; exact (sub_eq_zero.1 h).symm
  have small : Module.finrank (ZMod 2) (LinearMap.ker φ) ≤ 1 := by
    refine finrank_le_one_iff.2 ?_ |>.trans le_rfl
    by_cases z : ∃ g ∈ LinearMap.ker φ, g ≠ 0
    · obtain ⟨g, hg, g0⟩ := z
      refine ⟨⟨g, hg⟩, fun ⟨h, hh⟩ => ?_⟩
      have bit : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
      have gs : ∑ i, g i = 1 := (bit _).resolve_left fun q => g0 (funext fun j => by rw [alike g hg j, q]; rfl)
      exact ⟨∑ i, h i, Subtype.ext (funext fun j => by simp [alike g hg j, gs, alike h hh j])⟩
    · push_neg at z
      exact ⟨0, fun ⟨h, hh⟩ => ⟨0, Subtype.ext (by simp [z h hh])⟩⟩
  have rn := LinearMap.finrank_range_add_finrank_ker φ
  rw [Module.finrank_fin_fun] at rn
  have le := Submodule.finrank_le (LinearMap.range φ)
  rw [size] at le; omega
/-- five things at a place of two cells -/
def five : Fin 5 → V 2 := ![(![1, 0], ![0, 0]), (![0, 0], ![1, 0]), (![1, 1], ![1, 0]), (![1, 0], ![1, 1]), (![1, 1], ![1, 1])]
/-- **4. At two cells five can be had,** each two other. They and what each two make are all that the place can ask: 15 meanings, each just once. So five things and one act carry every question. -/
theorem five_there : (∀ i j, i ≠ j → B 2 (five i) (five j) = 1) ∧ ∀ v : V 2, v ≠ 0 → (∃ i, v = five i) ∨ ∃ i j, i < j ∧ v = five i + five j := by
  constructor
  · simp only [B_apply]; decide
  · decide
/-- **5. So four.** A complete place that holds a thing and its record, with the judge outside: the most things there that are each two other are five, and from each of them four ways lead on. -/
theorem four_ways (k : ℕ) (d7 : CanShare k 2 ∧ ¬ CanShare k 3) : (∃ v : Fin 5 → V k, ∀ i j, i ≠ j → B k (v i) (v j) = 1) ∧ ∀ m, (∃ v : Fin m → V k, ∀ i j, i ≠ j → B k (v i) (v j) = 1) → m - 1 ≤ 4 := by
  obtain rfl := (record_in_judge_out k).1 d7
  exact ⟨⟨five, five_there.1⟩, fun m ⟨v, h⟩ => by have := at_most v h; omega⟩
/-- **6. Writing works at the place** (the Pusey session). h is asked. p is ready, and is to be the record. p' is other to p, and both are silent to h. First p' acts on p, then h + p' acts on what came. p has become p + h, and h stays. At a complete place a thing carries h + p' and one carries p + h. Between places something third has to do that (r in step 438). -/
theorem writes (k : ℕ) (h p p' : V k) (o : B k p p' = 1) (hp : B k h p = 0) (hp' : B k h p' = 0) (self : ∀ u, B k u u = 0) (sym : ∀ u v, B k u v = B k v u) : B k (h + p') (p + p') = 1 ∧ p + p' + (h + p') = p + h ∧ B k (h + p') h = 0 := by
  refine ⟨by simp [hp, hp', self, sym p' p, o], ?_, by simp [self, sym p' h, hp']⟩
  have t : p' + p' = 0 := by ext i <;> simp [CharTwo.add_self_eq_zero]
  rw [show p + p' + (h + p') = p + h + (p' + p') by abel, t, add_zero]
/-- **7. And it takes two cells.** With one cell nothing but h itself is silent to h, so there is nobody to write. -/
theorem writes_from_two (k : ℕ) : (∃ h p p' : V k, h ≠ 0 ∧ B k p p' = 1 ∧ B k h p = 0 ∧ B k h p' = 0) ↔ 2 ≤ k := by
  constructor
  · intro e
    by_contra s
    interval_cases k
    · obtain ⟨h, _, _, h0, _⟩ := e; exact h0 (Subsingleton.elim _ _)
    · revert e; simp only [B_apply]; decide
  · intro two
    let i : Fin k := ⟨0, by omega⟩
    let j : Fin k := ⟨1, by omega⟩
    have ij : i ≠ j := by simp [i, j]
    refine ⟨(Pi.single i 1, 0), (Pi.single j 1, 0), (0, Pi.single j 1), fun e => ?_, ?_, ?_, ?_⟩
    · have := congrFun (congrArg Prod.fst e) i; simp at this
    · simp [B_apply, Pi.single_apply]
    · simp [B_apply]
    · simp [B_apply, Pi.single_apply, ij, ij.symm]
end Judge
#print axioms Judge.just_k
#print axioms Judge.record_in_judge_out
#print axioms Judge.at_most
#print axioms Judge.five_there
#print axioms Judge.four_ways
#print axioms Judge.writes
#print axioms Judge.writes_from_two
