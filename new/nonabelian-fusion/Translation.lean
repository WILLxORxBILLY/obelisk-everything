import Bracket
import Modes
noncomputable section
set_option autoImplicit false
namespace Radial
open Finset
variable {d : ℕ}
def coord (i : Site d) := mon (seg 0 i)
theorem orderedCoord {i j : Site d} (a : i < j) :
    ratio i j * (coord j-coord i) = coord j := by
  have s : seg 0 j = seg 0 i + seg i j := by
    rcases (show (0 : Site d) ≤ i from Fin.zero_le i).eq_or_lt with rfl|h
    · have g : seg (0 : Site d) 0 = 0 := by ext; simp [seg]
      rw [g,zero_add]
    exact segAdd h a
  unfold coord ratio
  rw [ite_eq_right (not_lt_of_ge a.le),s,monSum]
  have h := invGeo _ (segNe a.ne)
  linear_combination mon (seg 0 i)*h

theorem coordEq (i j : Site d) (h : i ≠ j) :
    ratio i j * (coord j-coord i) = coord j := by
  rcases lt_or_gt_of_ne h with a|a
  · exact orderedCoord a
  · rw [flipR h.symm]
    linear_combination orderedCoord a

theorem lowerWt (eps : ℕ → Bool) (l n : ℕ) (k : Site d) (m : Multi d) :
    weight eps (l+n) k m = weight eps l k m - if k = 0 then (n:ℚ) else 0 := by
  unfold weight
  by_cases h : k = 0
  · subst k; simp [cut]; ring
  · have g : k.val ≠ 0 := fun e => h (Fin.ext e)
    simp [cut,g,h]

theorem shiftWt (eps : ℕ → Bool) (l n : ℕ) (k j : Site d) (m : Multi d)
    (a : n • seg 0 j ≤ m) :
    weight eps (l+n) k m =
      weight eps l k (m-n • seg 0 j) - if k = j then (n:ℚ) else 0 := by
  rw [lowerWt]
  rcases (Fin.zero_le j).eq_or_lt with b|b
  · subst j
    have s : seg (0 : Site d) 0 = 0 := by ext; simp [seg]
    rw [s,smul_zero,show m - (0 : Multi d) = m by ext; simp]
  have e := weightDelta b eps l n k m a
  unfold jumpAt at e
  by_cases h : k = 0
  · subst k
    simp only [ite_true,ite_eq_right b.ne,one_mul] at e ⊢
    linear_combination e
  by_cases g : k = j
  · simp only [ite_eq_right h,ite_eq_left g] at e ⊢
    linear_combination e
  · simp only [ite_eq_right h,ite_eq_right g] at e ⊢
    linear_combination e

theorem monAct (j : Site d) (n : ℕ) (f : Series d) :
    coord j ^ n • f = move (n • seg 0 j) f := by
  rw [act,map_pow,← movePow]
  rfl

theorem pull (eps : ℕ → Bool) (l n : ℕ) (k j : Site d) (f : Series d) :
    E eps (l+n) k (coord j^n • f) =
      coord j^n • (E eps l k f - if k = j then n • f else 0) := by
  rw [monAct,monAct]
  ext m
  rw [eAt,moveAt,moveAt]
  split
  next a =>
    rw [shiftWt eps l n k j m a,Pi.sub_apply,eAt]
    split
    · rw [Pi.smul_apply,nsmul_eq_mul]
      ring
    · simp
  · ring

theorem transition (eps : ℕ → Bool) (l n : ℕ) :
    (action eps l).Shift (action eps (l+n)) (@coord d) n where
  ratio := rfl
  coordinate := coordEq
  same := by
    intro i f
    simpa only [ite_true] using! pull eps l n i i f
  diff := by
    intro i j h f
    simpa only [ite_eq_right h,sub_zero] using! pull eps l n i j f

def Z (eps : ℕ → Bool) (l n : ℕ) (f : Series d) :=
  (action eps l).Z coord n f

theorem Zadd (eps : ℕ → Bool) (l n : ℕ) (f g : Series d) :
    Z eps l n (f+g) = Z eps l n f + Z eps l n g := by
  simp only [Z,Weyl.Euler.Z,Weyl.hop,map_add,smul_add,sum_add_distrib]
  abel

theorem Zcoord (eps : ℕ → Bool) (l n : ℕ) (i : Site d) (f : Series d) :
    Z eps (l+1) n (coord i • f) =
      coord i • Z eps l n f - (5:ℕ) • coord i^(n+1) • f := by
  have p (j : Site d) :
      Weyl.hop n (coord j) (E eps (l+1) j) (coord i • f) =
        coord i • Weyl.hop n (coord j) (E eps l j) f -
        if j = i then (5:ℕ) • coord i^(n+1) • f else 0 := by
    have t := pull eps l 1 j i f
    rw [pow_one] at t
    unfold Weyl.hop
    rw [t]
    by_cases h : j = i
    · subst j; simp only [ite_true,pow_succ]; module
    · simp only [ite_eq_right h]; module
  change (∑ j, Weyl.hop n (coord j) (E eps (l+1) j) (coord i • f)) =
      coord i • (∑ j, Weyl.hop n (coord j) (E eps l j) f) - _
  simp only [p,sum_sub_distrib,smul_sum,sum_ite_eq',mem_univ,ite_true]

#print axioms coordEq
#print axioms transition
#print axioms Zcoord
end Radial
