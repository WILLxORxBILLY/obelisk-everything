import EulerSeries
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
open scoped Classical
variable {d : ℕ}

theorem segLe (i j : Site d) (m : Multi d) (p : ℕ) :
    p • seg i j ≤ m ↔
      ∀ a : Fin d, min i.val j.val ≤ a.val → a.val < max i.val j.val → p ≤ m a := by
  simp only [Pi.le_def,Pi.smul_apply,smul_eq_mul,seg]
  constructor
  · intro h a b c
    simpa [b,c] using h a
  · intro h a
    split
    next b => simpa using h a b.1 b.2
    · simp

theorem dropSeg (i j : Site d) (m : Multi d) (p : ℕ) :
    m - p • seg i j = interval i j p m := by
  ext a
  simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul,seg,interval]
  split <;> simp

def shift (i j : Site d) (m : Multi d) (p : ℕ) (f : Series d) :=
  if hits i j p m then f (interval i j p m) else 0

theorem shiftAt {i j : Site d} (ne : i ≠ j) (m : Multi d) (p : ℕ) (f : Series d) :
    (move (seg i j) ^ p) f m = shift i j m p f + if p = 0 then f m else 0 := by
  by_cases z : p = 0
  · simp [z,shift,hits]
  simp only [movePow,moveAt,segLe,dropSeg]
  simp [shift,hits,ne,z]

theorem seriesGeo {i j : Site d} (ne : i ≠ j) (m : Multi d) (f : Series d) :
    geom (seg i j) f m = (∑ p ∈ range (wt m+1), shift i j m p f) + f m := by
  rw [geomAt]
  simp [shiftAt ne,sum_add_distrib]

theorem seriesMom {i j : Site d} (ne : i ≠ j) (m : Multi d) (f : Series d) :
    moment (seg i j) f m = ∑ p ∈ range (wt m+1), (p:ℚ)*shift i j m p f := by
  rw [momAt]
  apply sum_congr rfl
  intro p _
  rw [shiftAt ne]
  by_cases z : p = 0 <;> simp [z]

theorem seriesRatio {i j : Site d} (ne : i ≠ j) (m : Multi d) (f : Series d) :
    (ratio i j • f) m =
      if j < i then (∑ p ∈ range (wt m+1), shift i j m p f) + f m
      else -(∑ p ∈ range (wt m+1), shift i j m p f) := by
  rw [act]
  unfold ratio
  split
  · rw [opGeo _ (segNe ne),seriesGeo ne]
  · rw [map_sub (op d),map_one,LinearMap.sub_apply,one_apply_eq_self,
      Pi.sub_apply,opGeo _ (segNe ne),seriesGeo ne]
    ring

def off (eps : ℕ → Bool) (l : ℕ) (i j : Site d) (f : Series d) (m : Multi d) :=
  ∑ p ∈ range (wt m+1), if hits i j p m then
      ((if j < i then weight eps l j (interval i j p m) - (p+1:ℚ)/5
        else (1-(p:ℚ))/5 - weight eps l j (interval i j p m)) * f (interval i j p m))
    else 0

theorem poleAt {i j : Site d} (ne : i ≠ j) (eps : ℕ → Bool) (l : ℕ)
    (f : Series d) (m : Multi d) :
    Weyl.pole (ratio i j) (E eps l j) f m =
    (if j < i then (2-10*weight eps l j m)*f m else 0) - 10*off eps l i j f m := by
  have a : ratio i j • ratio i j • f = ratio i j • f + moment (seg i j) f := by
    have := mulRatio ne f
    exact sub_eq_iff_eq_add'.mp (by rw [← neg_sub, this, neg_neg] :
      ratio i j • ratio i j • f - ratio i j • f = moment (seg i j) f)
  unfold Weyl.pole
  rw [a]
  simp only [Pi.sub_apply,Pi.smul_apply,Pi.add_apply]
  simp only [nsmul_eq_mul,Nat.cast_ofNat,
    seriesRatio ne,seriesMom ne,eAt]
  unfold off
  by_cases h : j < i
  · simp only [ite_eq_left h]
    rw [show ∀ x y z u v : ℚ, 2*(x+y+z)-10*(u+v) =
      2*y-10*v+(2*x+2*z-10*u) by intros; ring]
    rw [show ∀ a b c : ℚ, (2-10*a)*b-10*c = 2*b-10*(a*b)+ -(10*c) by intros; ring]
    congr 1
    simp only [mul_sum,← sum_add_distrib,← sum_sub_distrib,← sum_neg_distrib]
    apply sum_congr rfl
    intro p _
    unfold shift
    simp only [eAt]
    split <;> ring
  · simp only [ite_eq_right h,zero_sub,mul_add,mul_neg,mul_sum,← sum_neg_distrib,
      ← sum_add_distrib,← sum_sub_distrib]
    apply sum_congr rfl
    intro p _
    unfold shift
    simp only [eAt]
    split <;> ring


theorem tel (i : Site d) (F : ℕ → ℚ) :
    (∑ j : Site d, if j < i then F j.val - F (j.val+1) else 0) = F 0 - F i.val := by
  rw [← sum_filter,← sum_range_sub' F i.val]
  apply sum_bij (fun j _ => j.val)
  · intro a h
    exact mem_range.mpr (mem_filter.mp h).2
  · intro a _ b _ e
    exact Fin.ext e
  · intro n h
    have l := mem_range.mp h
    exact ⟨⟨n,by omega⟩,mem_filter.mpr ⟨mem_univ _,l⟩,rfl⟩
  · intro j _
    rfl

def reg (eps : ℕ → Bool) (l : ℕ) (m : Multi d) (n : ℕ) : ℚ :=
  2*bit eps n + 10*cut l m n
theorem regEq (eps : ℕ → Bool) (l : ℕ) (m : Multi d) (j : Site d) :
    2-10*weight eps l j m = reg eps l m j - reg eps l m (j.val+1) := by
  unfold weight reg Pivot.inc bit
  split_ifs <;> push_cast <;> ring

def adjust (eps : ℕ → Bool) (l i : ℕ) : ℚ := 2*bit eps 0 + 10*l - 2*edge eps i

theorem diagonal (eps : ℕ → Bool) (l : ℕ) (i : Site d) (m : Multi d) :
    25*weight eps l i m^2 - 15*weight eps l i m + 2 +
      (reg eps l m 0 - reg eps l m i) = 10*D eps l i m + adjust eps l i := by
  unfold weight reg adjust D edge bit Pivot.inc Pivot.diag
  have g : cut l m 0 = l := by simp [cut]
  simp only [g]
  split_ifs <;> push_cast <;> ring

theorem totalPole (eps : ℕ → Bool) (l : ℕ) (i : Site d) (m : Multi d) (f : Series d) :
    (∑ j ∈ univ.erase i, Weyl.pole (ratio i j) (E eps l j) f m) =
      (reg eps l m 0 - reg eps l m i) * f m - 10*(∑ j, off eps l i j f m) := by
  rw [← tel i,Finset.sum_mul,Finset.mul_sum,← sum_sub_distrib,
      ← sum_erase_add _ _ (mem_univ i)]
  have vanish : off eps l i i f m = 0 := by simp [off,hits]
  rw [vanish]
  simp only [lt_self_iff_false,ite_false,zero_mul,mul_zero,sub_zero,add_zero]
  apply sum_congr rfl
  intro j h
  rw [poleAt (mem_erase.mp h).1.symm,regEq,ite_mul,zero_mul]

theorem readout (eps : ℕ → Bool) (l : ℕ) (i : Site d) (f : Series d) (m : Multi d) :
    (action eps l).scaledD i f m = 10 * L eps l i f m + adjust eps l i * f m := by
  change (Weyl.free (E eps l i) f + ∑ j ∈ univ.erase i,
    Weyl.pole (ratio i j) (E eps l j) f) m = _
  rw [Pi.add_apply,Finset.sum_apply,totalPole]
  unfold Weyl.free
  simp only [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,eAt]
  simp only [nsmul_eq_mul,Nat.cast_ofNat]
  change _ = 10*(D eps l i m*f m - ∑ j, off eps l i j f m) + _
  linear_combination (f m) * diagonal eps l i m

#print axioms seriesRatio
#print axioms seriesMom
#print axioms poleAt
#print axioms diagonal
#print axioms readout
end Radial
