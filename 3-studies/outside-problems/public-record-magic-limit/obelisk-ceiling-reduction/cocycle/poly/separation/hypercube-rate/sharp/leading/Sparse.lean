import Energy
open Finset Filter Topology
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
def loss (bad : X D → Finset (X D)) : ℝ := ∑ y, ((bad y).card : ℝ)

def repeated (mates : X D → Finset (X D)) (y : X D) :=
  (hood y).filter fun x => ∃ z ∈ mates x, z ∈ hood y

lemma hoodOverlap (x z : X D) (h : x ≠ z) : (hood x ∩ hood z).card ≤ 2 := by
  let pair := fun a : X D => (true,a)
  have e : (hood x ∩ hood z).image pair ⊆ nb (false,x) ∩ nb (false,z) := by
    intro i hi
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hi
    rw [mem_inter, support,support]
    obtain ⟨hx,hz⟩ := mem_inter.mp ha
    exact ⟨⟨by simp,(incSym _ _).mp ((near _ _).mp hx)⟩,
      ⟨by simp,(incSym _ _).mp ((near _ _).mp hz)⟩⟩
  rw [← card_image_of_injective _ (show Function.Injective pair from fun _ _ e => congrArg Prod.snd e)]
  exact (card_le_card e).trans (codegree _ _ (fun t => h (congrArg Prod.snd t)))

theorem countRepeat (mates : X D → Finset (X D)) (k : ℕ)
    (noSelf : ∀ x, x ∉ mates x) (cap : ∀ x, (mates x).card ≤ k) :
    loss (repeated mates) ≤ 2*(k:ℝ)*Fintype.card (X D) := by
  have pt (x y : X D) : (if x ∈ repeated mates y then (1:ℕ) else 0) ≤
      ∑ z ∈ mates x, if y ∈ hood x ∩ hood z then 1 else 0 := by
    split_ifs with h
    · obtain ⟨a,z,b,c⟩ := mem_filter.mp h
      have t : y ∈ hood x ∩ hood z := by
        rw [mem_inter,near,near]
        exact ⟨(incSym _ _).mp ((near _ _).mp a),(incSym _ _).mp ((near _ _).mp c)⟩
      have l := single_le_sum (f := fun z => if y ∈ hood x ∩ hood z then (1:ℕ) else 0)
        (fun _ _ => Nat.zero_le _) b
      rwa [ite_eq_left t] at l
    · omega
  have e : (∑ y, (repeated mates y).card) ≤ 2*k*Fintype.card (X D) := by
    have v := sum_le_sum (s := univ) (fun y _ => sum_le_sum (s := univ) (fun x _ => pt x y))
    conv_lhs at v => simp only [sum_boole,filter_mem_eq_inter,univ_inter,Nat.cast_id]
    refine v.trans ?_
    rw [sum_comm]
    calc
      _ ≤ ∑ _x : X D, 2*k := by
        refine sum_le_sum fun x _ => ?_
        rw [sum_comm]
        simp only [sum_boole,filter_mem_eq_inter,univ_inter,Nat.cast_id]
        have t := sum_le_card_nsmul (mates x) (fun z => (hood x ∩ hood z).card) 2
          (fun z hz => hoodOverlap x z (by rintro rfl; exact noSelf x hz))
        simp only [smul_eq_mul] at t
        exact t.trans (by rw [mul_comm]; exact Nat.mul_le_mul_left _ (cap x))
      _ = _ := by simp [mul_comm]
  unfold loss
  exact_mod_cast e

theorem exceptionBound (u : Ket D) (hu : ‖u‖ = 1) (bad : X D → Finset (X D))
    (sub : ∀ y, bad y ⊆ hood y) :
    (∑ y, ∑ x ∈ bad y, corr u (false,x) (true,y))^2 ≤
      loss bad * (24 * Fintype.card (X D)) := by
  let E := univ.sigma bad
  let f := fun z : Σ _ : X D, X D => corr u (false,z.2) (true,z.1)
  have e := sum_mul_sq_le_sq_mul_sq E (fun _ => (1:ℝ)) f
  simp only [E,f,sum_sigma,one_mul,one_pow,sum_const,nsmul_eq_mul,mul_one] at e
  rw [card_sigma,Nat.cast_sum] at e
  have nn : (0:ℝ) ≤ loss bad := by unfold loss; positivity
  refine e.trans (mul_le_mul_of_nonneg_left ?_ nn)
  refine le_trans ?_ (incidentEnergy u hu)
  exact sum_le_sum fun y _ => sum_le_sum_of_subset_of_nonneg (sub y) (fun _ _ _ => sq_nonneg _)

def good (u : Ket D) (bad : X D → Finset (X D)) : Prop :=
  ∀ y, ∃ s t : X D → ℝ, (∀ i, s i ^ 2 + t i ^ 2 ≤ 1) ∧
    (∀ i, 0 ≤ s i) ∧ (∀ i, 0 ≤ t i) ∧
    ∀ i ∈ hood y, i ∉ bad y → corr u (false,i) (true,y) ≤ t i * ∏ j ∈ (hood y).erase i, s j

theorem withExceptions (n : ℕ) (u : Ket (Dim n)) (hu : ‖u‖ = 1)
    (bad : X (Dim n) → Finset (X (Dim n))) (sub : ∀ y, bad y ⊆ hood y)
    (model : good u bad) (δ : ℝ) (hδ : 0 ≤ δ)
    (h : loss bad ≤ δ * (root n)^2 * Fintype.card (X (Dim n))) :
    root n * payoff (edges (Dim n)) u ≤ productValue n + Real.sqrt (24*δ) := by
  let m := (Fintype.card (X (Dim n)):ℝ)
  have hm : 0 < m := by unfold m; positivity
  have hp : 0 < root n := by unfold root; positivity
  have one (y : X (Dim n)) : (∑ x ∈ hood y, corr u (false,x) (true,y)) ≤
      root n * productValue n + ∑ x ∈ bad y, corr u (false,x) (true,y) := by
    obtain ⟨s,t,st,hs,ht,b⟩ := model y
    have r := Star.envelope (hood y) n (by rw [deg]; simp [Dim]) s t st
    have z : 0 ≤ 1-1/((n:ℝ)+1) := sub_nonneg.mpr ((div_le_iff₀ (by positivity)).mpr (by simp))
    have q : (root n * productValue n)^2 = ((n:ℝ)+1) * (1-1/((n:ℝ)+1))^n := by
      rw [mul_pow,root,productValue,Real.sq_sqrt (by positivity),← pow_mul,mul_comm n 2,pow_mul,
        Real.sq_sqrt z]
      simp [Dim]
    rw [← sum_sdiff (sub y)]
    apply add_le_add_left
    refine (sum_le_sum (fun i hi => b i (mem_sdiff.mp hi).1 (mem_sdiff.mp hi).2)).trans ?_
    refine (sum_le_sum_of_subset_of_nonneg sdiff_subset (fun i _ _ =>
      mul_nonneg (ht i) (prod_nonneg fun j _ => hs j))).trans ?_
    have nn : 0 ≤ root n * productValue n := by unfold root productValue; positivity
    nlinarith
  have ub := sum_le_sum (s := univ) fun y _ => one y
  rw [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul] at ub
  have p : (∑ y, ∑ x ∈ bad y, corr u (false,x) (true,y)) ≤ m*root n*Real.sqrt (24*δ) := by
    have v := (exceptionBound u hu bad sub).trans
      (mul_le_mul_of_nonneg_right h (by positivity))
    have e : (m*root n*Real.sqrt (24*δ))^2 =
        δ * (root n)^2 * m * (24*m) := by
      rw [mul_pow,Real.sq_sqrt (by positivity)]; ring
    have nn : 0 ≤ m*root n*Real.sqrt (24*δ) := by positivity
    nlinarith only [v,e,nn]
  rw [payoffEdges,profileByStar,← mul_div_assoc,div_le_iff₀ (by positivity)]
  have k : (Fintype.card (Dim n):ℝ) = (root n)^2 := (Real.sq_sqrt (by positivity)).symm
  rw [k]
  apply le_trans (mul_le_mul_of_nonneg_left (ub.trans (add_le_add_right p _)) hp.le)
  unfold m
  exact le_of_eq (by ring)

#print axioms hoodOverlap
#print axioms countRepeat
#print axioms exceptionBound
#print axioms withExceptions
end Cube

namespace Cube
open Filter Topology
theorem limited (n : ℕ) (u : Ket (Dim n)) (hu : ‖u‖ = 1)
    (mates : X (Dim n) → Finset (X (Dim n))) (k : ℕ)
    (noSelf : ∀ x, x ∉ mates x) (cap : ∀ x, (mates x).card ≤ k)
    (model : good u (repeated mates)) :
    root n * payoff (edges (Dim n)) u ≤ productValue n + Real.sqrt (24*(2*(k:ℝ)/(n+1:ℝ))) := by
  refine withExceptions n u hu _ (fun y => filter_subset _ _) model _ (by positivity) ?_
  refine (countRepeat mates k noSelf cap).trans (le_of_eq ?_)
  have e : (root n)^2 = (n:ℝ)+1 := by
    rw [root,Real.sq_sqrt (by positivity)]
    simp [Dim]
  rw [e]
  field_simp

theorem necessaryDepth (n : ℕ) (u : Ket (Dim n)) (hu : ‖u‖ = 1)
    (mates : X (Dim n) → Finset (X (Dim n))) (k : ℕ)
    (noSelf : ∀ x, x ∉ mates x) (cap : ∀ x, (mates x).card ≤ k)
    (model : good u (repeated mates)) (ε : ℝ) (ep : 0 ≤ ε)
    (gap : productValue n + ε ≤ root n * payoff (edges (Dim n)) u) :
    ε^2 * ((n:ℝ)+1) ≤ 48 * k := by
  have h := limited n u hu mates k noSelf cap model
  have a := pow_le_pow_left₀ ep (le_of_add_le_add_left (gap.trans h)) 2
  rw [Real.sq_sqrt (by positivity),← mul_div_assoc,le_div_iff₀ (by positivity)] at a
  linarith

theorem sublinear (k : ℕ → ℕ) (hk : Tendsto (fun n => (k n:ℝ)/((n:ℝ)+1)) atTop (𝓝 0)) :
    Tendsto (fun n => productValue n + Real.sqrt (24*(2*(k n:ℝ)/(n+1:ℝ))))
      atTop (𝓝 (Real.sqrt (Real.exp (-1)))) := by
  have e := ((hk.const_mul 2).const_mul 24).sqrt
  simpa only [mul_zero,Real.sqrt_zero,add_zero,← mul_div_assoc] using productLimit.add e
#print axioms limited
#print axioms necessaryDepth
#print axioms sublinear
end Cube
