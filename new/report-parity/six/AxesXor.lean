import AxesCounts

/-!
XOR on binary coordinate spaces, with the collision event kept explicit.
The noncentral mass can then be conditioned on a nonzero gap.
-/
set_option autoImplicit false
namespace Axes
open Finset

section General
variable {U V : Type} [AddCommGroup U] [AddCommGroup V] [Fintype U] [Fintype V]
variable (p : U × V → ℝ)

/-- Flat nonzero sums and a positive probability that the sum is nonzero. -/
def Law : Prop :=
  OnAxes p ∧ (∀ z, 0 ≤ p z) ∧ (∑ z, p z) = 1 ∧ conv p 0 < 1 ∧
    ∃ t : ℝ, ∀ z : U × V, z ≠ 0 → conv p z = t

theorem total_conv (hp : ∑ z, p z = 1) : (∑ z, conv p z) = 1 := by
  have shift (w : U × V) : (∑ z, p (z-w)) = 1 :=
    (Equiv.sum_comp (Equiv.subRight w) p).trans hp
  unfold conv
  rw [sum_comm]
  simp_rw [← Finset.mul_sum,shift,mul_one,hp]

theorem law_iff_good [Nontrivial U] : Law p ↔ Good p := by
  classical
  let S := (univ : Finset (U × V)).erase 0
  obtain ⟨w,hw⟩ := exists_ne (0 : U × V)
  have pos : 0 < (S.card:ℝ) :=
    Nat.cast_pos.mpr (Finset.card_pos.mpr ⟨w,mem_erase.mpr ⟨hw,mem_univ _⟩⟩)
  have key (hp : ∑ z, p z = 1) (t : ℝ) (ht : ∀ z : U × V, z ≠ 0 → conv p z = t) :
      conv p 0 < 1 ↔ 0 < t := by
    have tally : (∑ z ∈ S, conv p z) = S.card * t := by
      rw [sum_congr rfl (fun z hz => ht z (mem_erase.mp hz).1),sum_const,nsmul_eq_mul]
    have eq := total_conv p hp
    rw [← sum_erase_add _ _ (mem_univ 0),tally] at eq
    rw [← mul_pos_iff_of_pos_left pos]
    constructor <;> intro <;> linarith
  constructor
  · rintro ⟨supp,nn,hp,hC,t,ht⟩
    exact ⟨supp,nn,hp,t,(key hp t ht).mp hC,ht⟩
  · rintro ⟨supp,nn,hp,t,pt,ht⟩
    exact ⟨supp,nn,hp,(key hp t ht).mpr pt,t,ht⟩

/-- Every mass is forced by the two cardinalities. -/
theorem law_shape [Nontrivial U] [Nontrivial V] (hp : Law p) :
    Shape p (2/(3*Fintype.card U) + 2/(3*Fintype.card V) - 1/3)
      (2/(3*Fintype.card U)) (2/(3*Fintype.card V)) := by
  obtain ⟨c,x,y,shape,h⟩ := (good_iff p).mp ((law_iff_good p).mp hp)
  have hu : (2:ℝ) ≤ Fintype.card U := by exact_mod_cast (show 2 ≤ Fintype.card U from Fintype.one_lt_card)
  have hv : (2:ℝ) ≤ Fintype.card V := by exact_mod_cast (show 2 ≤ Fintype.card V from Fintype.one_lt_card)
  obtain ⟨_,rfl,rfl,rfl⟩ := (feasible_iff hu hv).mp h
  exact shape

theorem law_unique [Nontrivial U] [Nontrivial V] (q : U × V → ℝ)
    (hp : Law p) (hq : Law q) : p = q := by
  obtain ⟨sp,cp,lp,rp⟩ := law_shape p hp
  obtain ⟨sq,cq,lq,rq⟩ := law_shape q hq
  funext z
  obtain ⟨a,b⟩ := z
  by_cases ha : a = 0
  · subst a
    by_cases hb : b = 0
    · subst b; exact cp.trans cq.symm
    · exact (rp b hb).trans (rq b hb).symm
  by_cases hb : b = 0
  · subst b; exact (lp a ha).trans (lq a ha).symm
  · exact (sp a b ha hb).trans (sq a b ha hb).symm

end General

abbrev Binary (a : ℕ) := Fin a → ZMod 2
variable {a b : ℕ}

theorem binary_card (d : ℕ) : Fintype.card (Binary d) = 2^d := by
  simp [Binary,ZMod.card]

/-- Coordinate addition is Boolean XOR under the reading 1 = true. -/
theorem coordinate_xor (u v : Binary a) (i : Fin a) :
    decide ((u+v) i = 1) = xor (decide (u i = 1)) (decide (v i = 1)) := by
  have bit : ∀ r s : ZMod 2,
      decide (r+s = 1) = xor (decide (r = 1)) (decide (s = 1)) := by decide +kernel
  exact bit (u i) (v i)

/-- In binary spaces the zero sum is exactly the collision event. -/
theorem xor_collision (p : Binary a × Binary b → ℝ) :
    conv p 0 = ∑ z, p z ^ 2 := by
  have bit : ∀ r : ZMod 2, r+r = 0 := by decide +kernel
  have diag (x y : Binary a × Binary b) : x+y = 0 ↔ x = y := by
    have yy : y+y = 0 := by
      apply Prod.ext <;> funext i <;> exact bit _
    exact ⟨fun h => add_right_cancel (h.trans yy.symm),fun h => h.symm ▸ yy⟩
  rw [ordered]
  conv_lhs => rw [Fintype.sum_prod_type]
  simp [diag,pow_two]

/-- Exact existence test for nontrivial binary axes, with uniqueness. -/
theorem xor_laws (ha : 0 < a) (hb : 0 < b) :
    (∃! p : Binary a × Binary b → ℝ, Law p) ↔
      a = 1 ∨ b = 1 ∨ (a = 2 ∧ b = 2) := by
  have : Nonempty (Fin a) := ⟨⟨0,ha⟩⟩
  have : Nonempty (Fin b) := ⟨⟨0,hb⟩⟩
  rw [← binary_laws ha hb (binary_card a) (binary_card b)]
  constructor
  · rintro ⟨p,hp,_⟩
    exact ⟨p,(law_iff_good p).mp hp⟩
  · rintro ⟨p,hp⟩
    have h := (law_iff_good p).mpr hp
    exact ⟨p,h,fun q hq => law_unique q p hq h⟩

theorem xor_centre_zero (ha : 0 < a) (hb : 0 < b)
    (p : Binary a × Binary b → ℝ) (hp : Law p) :
    p (0,0) = 0 ↔ a = 2 ∧ b = 2 := by
  have : Nonempty (Fin a) := ⟨⟨0,ha⟩⟩
  have : Nonempty (Fin b) := ⟨⟨0,hb⟩⟩
  obtain ⟨c,x,y,shape,h⟩ := (good_iff p).mp ((law_iff_good p).mp hp)
  rw [binary_card,binary_card] at h
  push_cast at h
  rw [shape.2.1]
  exact centre_zero_iff ha hb h

#print axioms total_conv
#print axioms law_iff_good
#print axioms law_shape
#print axioms law_unique
#print axioms coordinate_xor
#print axioms xor_collision
#print axioms xor_laws
#print axioms xor_centre_zero
end Axes
