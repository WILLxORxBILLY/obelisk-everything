import Ratios
import EulerWeyl
noncomputable section
set_option autoImplicit false
namespace Radial
open Finset
variable {d : ℕ}
def E (eps : ℕ → Bool) (l : ℕ) (k : Site d) : Op d where
  toFun x m := weight eps l k m * x m
  map_add' f g := by ext m; simp [mul_add]
  map_smul' a f := by ext m; simp [mul_left_comm]
theorem eAt (eps : ℕ → Bool) (l : ℕ) (k : Site d) (f : Series d) (m : Multi d) :
    E eps l k f m = weight eps l k m * f m := rfl
theorem eComm (eps : ℕ → Bool) (l : ℕ) (i j : Site d) (f : Series d) :
    E eps l i (E eps l j f) = E eps l j (E eps l i f) := by
  ext m
  simp only [eAt]
  ring

theorem cutDelta {i j : Site d} (ij : i < j) (l p n : ℕ) (m : Multi d) (le : p • seg i j ≤ m) :
    (cut l m n : ℚ) - cut l (m - p • seg i j) n =
      if i.val < n ∧ n ≤ j.val then (p : ℚ) else 0 := by
  unfold cut
  split
  next h => subst n; simp
  split
  next h =>
    let z : Fin d := ⟨n-1,by omega⟩
    have t := le z
    have w : i.val ≤ j.val := ij.le
    simp only [Pi.smul_apply,smul_eq_mul,seg,min_eq_left w,max_eq_right w,z] at t
    simp only [Pi.sub_apply,Pi.smul_apply,smul_eq_mul,seg,min_eq_left w,max_eq_right w,
      Nat.cast_sub t]
    split_ifs <;> first | omega | simp
  next => rw [ite_eq_right (by omega : ¬(i.val < n ∧ n ≤ j.val))]; ring

def jumpAt (i j k : Site d) : ℚ := if k = i then 1 else if k = j then -1 else 0

theorem weightDelta {i j : Site d} (ij : i < j) (eps : ℕ → Bool) (l p : ℕ) (k : Site d)
    (m : Multi d) (le : p • seg i j ≤ m) :
    weight eps l k m - weight eps l k (m-p • seg i j) = jumpAt i j k * p := by
  have a := cutDelta ij l p k.val m le
  have b := cutDelta ij l p (k.val+1) m le
  have c : weight eps l k m - weight eps l k (m-p • seg i j) =
      ((cut l m (k.val+1):ℚ)-cut l (m-p • seg i j) (k.val+1)) -
      ((cut l m k.val:ℚ)-cut l (m-p • seg i j) k.val) := by unfold weight; ring
  rw [c,a,b]
  unfold jumpAt
  have u : i.val < j.val := ij
  by_cases g : k = i
  · subst k; simp [u]
  by_cases z : k = j
  · subst k; simp [g,u]
  have y : k.val ≠ j.val := fun e => z (Fin.ext e)
  have x : k.val ≠ i.val := fun e => g (Fin.ext e)
  have t : (i.val < k.val+1 ∧ k.val+1 ≤ j.val) ↔ (i.val < k.val ∧ k.val ≤ j.val) := by omega
  simp only [t,sub_self,g,z,ite_false,zero_mul]

theorem eGeom {i j : Site d} (ij : i < j) (eps : ℕ → Bool) (l : ℕ)
    (k : Site d) (f : Series d) (m : Multi d) :
    E eps l k (geom (seg i j) f) m =
      geom (seg i j) (E eps l k f) m + jumpAt i j k * moment (seg i j) f m := by
  rw [eAt,geomAt,geomAt,momAt,mul_sum,mul_sum,← sum_add_distrib]
  apply sum_congr rfl
  intro p _
  simp only [movePow,moveAt]
  split
  next a =>
    rw [eAt]
    linear_combination (f (m-p • seg i j)) * weightDelta ij eps l p k m a
  · ring

theorem eRatio {i j : Site d} (h : i ≠ j) (eps : ℕ → Bool) (l : ℕ) (k : Site d)
    (f : Series d) (m : Multi d) :
    E eps l k (ratio i j • f) m = (ratio i j • E eps l k f) m -
       jumpAt i j k * moment (seg i j) f m := by
  rw [act,act]
  unfold ratio
  split
  next a =>
    rw [opGeo _ (segNe h),symSeg,eGeom a]
    have eq : jumpAt j i k = -jumpAt i j k := by
      unfold jumpAt
      split_ifs <;> norm_num; grind
    rw [eq]
    ring
  next a =>
    rw [map_sub (op d),map_one,opGeo _ (segNe h)]
    simp only [LinearMap.sub_apply,one_apply_eq_self,map_sub,Pi.sub_apply,
      eGeom (lt_of_le_of_ne (le_of_not_gt a) h)]
    ring

theorem mulRatio {i j : Site d} (h : i ≠ j) (f : Series d) :
    ratio i j • f - ratio i j • ratio i j • f = -moment (seg i j) f := by
  rw [← factorR h,map_sub (op d),map_pow,pow_two,LinearMap.sub_apply,mul_apply_eq_comp,
    act,act,neg_sub]

def action (eps : ℕ → Bool) (l : ℕ) : Weyl.Euler (Site d) (Scalars d) (Series d) where
  E := E eps l
  r := ratio
  commute := eComm eps l
  flip := flipR
  triangle := allTriangles
  left := by
    intro i j h f
    rw [mulRatio h]
    ext m
    simp [eRatio h,jumpAt,sub_eq_add_neg]
  right := by
    intro i j h f
    rw [mulRatio h]
    ext m
    simp [eRatio h,jumpAt,h.symm]
  other := by
    intro i j k h a b f
    ext m
    simp [eRatio h,jumpAt,a,b]

#print axioms weightDelta
#print axioms eGeom
#print axioms eRatio
#print axioms action
end Radial
