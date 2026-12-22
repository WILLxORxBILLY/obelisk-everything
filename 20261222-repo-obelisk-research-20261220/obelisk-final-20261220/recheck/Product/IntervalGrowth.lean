import Product.Interval
import Main
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card

/-! Unconditional family from the frame factor and an interval. -/
namespace Phantom.Product.Interval
noncomputable section
open Matrix
open FrameCode (Site Row G check marks)
set_option maxHeartbeats 1400000
variable {k : ℕ}

def D (k : ℕ) := Fintype.card (Site k) / 2

def N (k : ℕ) := Fintype.card (Site k) * D k + Fintype.card (Row k) * (D k - 1)

theorem frame_word_weight (c : Vec (Site k)) (hc : check *ᵥ c = 0) (hne : c ≠ 0) :
    2 * wt c = Fintype.card (Site k) := by
  have he : c ∈ LinearMap.ker check.mulVecLin := hc
  rw [FrameCode.kernel] at he
  obtain ⟨L,rfl⟩ := he
  have hL : L ≠ 0 := by
    rintro rfl
    exact hne (map_zero _)
  rw [← nn_eq]
  exact FrameCode.distance L hL

theorem frame_word (hk : 1 ≤ k) :
    ∃ c : Vec (Site k), check *ᵥ c = 0 ∧ c ≠ 0 := by
  let x : FrameCode.V k := fun _ => 1
  let c := FrameCode.bits k x
  refine ⟨c.val, c.property, ?_⟩
  intro h
  have hx : x = 0 := (FrameCode.bits k).injective ((Subtype.ext h).trans (map_zero _).symm)
  exact one_ne_zero (congrFun hx ⟨0,hk⟩)

theorem double_D (hk : 1 ≤ k) : 2 * D k = Fintype.card (Site k) := by
  obtain ⟨c,hc,hn⟩ := frame_word hk
  unfold D
  rw [← frame_word_weight c hc hn, Nat.mul_div_cancel_left _ (by decide : 0 < 2)]

theorem pos_D (hk : 1 ≤ k) : 1 ≤ D k := by
  have h1 := double_D hk
  have h2 := FrameCode.lower_size (k:=k)
  have h3 : 0 < (2:ℕ)^(k^2) := by positivity
  omega

theorem interval_certified (n : ℕ) (h : n+1 = D k) :
    Certified (code n) check (marks k) k (D k) := by
  refine ⟨sparse _ _ _ (light n) ⟨FrameCode.row_degree,FrameCode.col_degree,
    FrameCode.marks_degree⟩, FrameCode.mark_test,
    full_of_action _ _ _ (FrameCode.bits k) FrameCode.all_actions, ?_, ?_⟩
  · intro p hp
    have hd (c : Vec (Site k)) (hc : check *ᵥ c = 0) (hn : c ≠ 0) : D k ≤ wt c := by
      unfold D
      rw [← frame_word_weight c hc hn, Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
    simpa only [mul_one] using x_lower (code n) check hd (dx n) hp
  · intro z hz
    rw [← h]
    exact z_lower (code n) check (dz n) hz

theorem exact_witnesses (hk : 1 ≤ k) :
    (∃ p, XLogical (code (D k - 1)) (check (k:=k)) p ∧ weight p = D k) ∧
    (∃ z, ZLogical (code (D k - 1)) (check (k:=k)) z ∧ weight z = D k) := by
  obtain ⟨c,hc,hn⟩ := frame_word hk
  have hw : wt c = D k := by
    exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
      ((frame_word_weight c hc hn).trans (double_D hk).symm)
  constructor
  · simpa only [x_weight, hw, mul_one] using x_upper (code (D k - 1)) check hc hn
  · simpa only [z_weight, Nat.sub_add_cancel (pos_D hk)] using
      z_upper (code (D k - 1)) check hc hn

theorem interval_realized (hk : 1 ≤ k) : Realized k (N k) (D k) := by
  refine ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,?_,
    interval_certified (D k - 1) (Nat.sub_add_cancel (pos_D hk))⟩
  simp only [N,Sites,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,
    Nat.sub_add_cancel (pos_D hk)]

theorem interval_growth (hk : 1 ≤ k) :
    Realized k (N k) (D k) ∧ Rate.Band 1 14 k (N k) ∧
    2^(k^2) ≤ 2 * D k ∧ 2 * D k ^ 2 ≤ N k ∧ N k ≤ 6 * D k ^ 2 := by
  have hq := FrameCode.lower_size (k:=k)
  have he := double_D hk
  have hr := FrameCode.rows_le (k:=k)
  have hu := FrameCode.upper_size hk
  have hp := pos_D hk
  have hl : Fintype.card (Site k) ≤ N k :=
    le_trans (Nat.le_mul_of_pos_right _ hp) (Nat.le_add_right _ _)
  have hn : N k ≤ (Fintype.card (Site k) + Fintype.card (Row k)) * D k := by
    rw [add_mul]
    exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.sub_le _ _)) _
  refine ⟨interval_realized hk, ⟨by simpa only [one_mul] using hq.trans hl,?_⟩,
    by rw [he]; exact hq, ?_, ?_⟩
  · rw [show 14*k^2 = 7*k^2+7*k^2 by ring, pow_add]
    exact hn.trans (Nat.mul_le_mul hu (by omega))
  · rw [sq, ← mul_assoc,he]
    exact Nat.le_add_right _ _
  · rw [show 6*D k^2 = (6*D k)*D k by ring]
    exact hn.trans (Nat.mul_le_mul_right _ (by omega))

theorem count_frames (k : ℕ) :
    Fintype.card (G k) = ∏ i : Fin k, (2^k - 2^(i:ℕ)) := by
  let e := (Matrix.GeneralLinearGroup.toLin (n:=Fin k) (R:=F)).trans
    (LinearMap.GeneralLinearGroup.generalLinearEquiv F (FrameCode.V k))
  rw [← Nat.card_eq_fintype_card, ← Nat.card_congr e.toEquiv, Matrix.card_GL_field]
  simp [F, ZMod.card]

theorem example_two : Realized 2 1035600 480 := by
  have h := interval_realized (k:=2) (by decide)
  norm_num [N,D,FrameCode.count_sites,FrameCode.count_rows,FrameCode.slots,count_frames,
    Fin.prod_univ_succ, Fin.val_succ, Fin.val_zero, Fin.prod_univ_zero] at h
  exact h

theorem example_three : Realized 3 1512118583808 585984 := by
  have h := interval_realized (k:=3) (by decide)
  norm_num [N,D,FrameCode.count_sites,FrameCode.count_rows,FrameCode.slots,count_frames,
    Fin.prod_univ_succ, Fin.val_succ, Fin.val_zero, Fin.prod_univ_zero] at h
  exact h

structure Five {Q M S R T : Type} [Fintype Q] [Fintype M] [Fintype S] [Fintype R] [Fintype T]
    (C : Base S R T) (B : Matrix M Q F) (P : Set Q) : Prop where
  x : ∀ i, nn (xrow C B i) ≤ 5
  z : ∀ j, nn (zrow C B P j) ≤ 5
  total : ∀ s, nn (fun i => xrow C B i s) + nn (fun j => zrow C B P j s) ≤ 5

theorem five (k n : ℕ) : Five (code n) check (marks k) := by
  let C := code n
  let B := check (k:=k)
  let P := marks k
  constructor
  · rintro ⟨q,r⟩
    have eq : nn (xrow C B (q,r)) = nn (fun s => C.A s r) + nn (fun j => B j q) := by
      simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,xrow,hit_ite,sie]
      simp
    exact eq.le.trans (Nat.add_le_add (col r) (FrameCode.col_degree q))
  · rintro (⟨q,t⟩|⟨j,s⟩)
    · exact Empty.elim t
    · have eq : nn (zrow C B P (.inr (j,s))) = nn (B j) + nn (C.A s) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite,sie]
        simp
      exact eq.le.trans (Nat.add_le_add (FrameCode.row_degree j) (row s))
  · rintro (⟨q,s⟩|⟨j,r⟩)
    · have ex : nn (fun i => xrow C B i (.inl (q,s))) = nn (C.A s) := by
        simp only [nn_hit,Fintype.sum_prod_type,xrow,hit_ite,sei]
      have ez : nn (fun i => zrow C B P i (.inl (q,s))) = nn (fun j => B j q) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite]
        simp
      exact (Nat.add_le_add ex.le ez.le).trans (Nat.add_le_add (row s) (FrameCode.col_degree q))
    · have ex : nn (fun i => xrow C B i (.inr (j,r))) = nn (B j) := by
        simp only [nn_hit,Fintype.sum_prod_type,xrow,hit_ite]
        simp
      have ez : nn (fun i => zrow C B P i (.inr (j,r))) = nn (fun s => C.A s r) := by
        simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,hit_ite,sei]
        simp
      exact (Nat.add_le_add ex.le ez.le).trans (Nat.add_le_add (FrameCode.row_degree j) (col r))

end
end Phantom.Product.Interval
