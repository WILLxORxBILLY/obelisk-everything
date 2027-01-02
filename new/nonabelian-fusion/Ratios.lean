import Shifts
noncomputable section
set_option autoImplicit false
namespace Radial
open Finset
variable {d : ℕ}
def seg (i j : Site d) : Multi d :=
  fun k => if min i.val j.val ≤ k.val ∧ k.val < max i.val j.val then 1 else 0
theorem symSeg (i j : Site d) : seg i j = seg j i := by unfold seg; rw [min_comm,max_comm]
theorem segNe {i j : Site d} (h : i ≠ j) : seg i j ≠ 0 := by
  have ne : i.val ≠ j.val := fun e => h (Fin.ext e)
  let z : Fin d := ⟨min i.val j.val,by omega⟩
  have a : min i.val j.val ≤ z.val ∧ z.val < max i.val j.val := ⟨le_rfl,by dsimp [z]; omega⟩
  intro g
  have t := congrFun g z
  simp [seg,a] at t
theorem segAdd {i j k : Site d} (a : i < j) (b : j < k) :
    seg i k = seg i j + seg j k := by
  ext n
  have x : i.val ≤ j.val := a.le
  have y : j.val ≤ k.val := b.le
  simp only [seg,Pi.add_apply,min_eq_left x,min_eq_left y,min_eq_left (x.trans y),
    max_eq_right x,max_eq_right y,max_eq_right (x.trans y)]
  split_ifs <;> omega

def ratio (i j : Site d) : Scalars d :=
  if j < i then geo (seg i j) else 1 - geo (seg i j)
theorem flipR {i j : Site d} (h : i ≠ j) : ratio j i = 1 - ratio i j := by
  unfold ratio
  rw [symSeg j i]
  rcases lt_or_gt_of_ne h with a|a <;> simp [a,not_lt_of_ge a.le]

theorem orderedTriangle {i j k : Site d} (a : i < j) (b : j < k) :
    ratio i j*ratio i k - ratio i j*ratio j k + ratio i k*ratio j k - ratio i k = 0 := by
  have c := lt_trans a b
  simp only [ratio,ite_eq_right (not_lt_of_ge a.le),ite_eq_right (not_lt_of_ge b.le),
    ite_eq_right (not_lt_of_ge c.le)]
  have x := invGeo _ (segNe a.ne)
  have y := invGeo _ (segNe b.ne)
  have z := invGeo _ (segNe c.ne)
  rw [segAdd a b,monSum] at z
  rw [segAdd a b]
  generalize mon (seg i j) = A, mon (seg j k) = B, geo (seg i j) = U,
    geo (seg j k) = V, geo (seg i j+seg j k) = W at *
  have g : U*V = V*W+U*W-W := by
    calc
      U*V = U*V*((1-A*B)*W) := by rw [z,mul_one]
      _ = V*W*((1-A)*U)+U*W*((1-B)*V)-W*((1-A)*U)*((1-B)*V) := by ring
      _ = _ := by rw [x,y]; ring
  linear_combination -g

theorem allTriangles {i j k : Site d} (a : i ≠ j) (b : i ≠ k) (c : j ≠ k) :
    ratio i j*ratio i k - ratio i j*ratio j k + ratio i k*ratio j k - ratio i k = 0 := by
  have s := flipR a
  have t := flipR b
  have u := flipR c
  rcases lt_or_gt_of_ne a with x|x
  · rcases lt_or_gt_of_ne c with y|y
    · exact orderedTriangle x y
    rcases lt_or_gt_of_ne b with z|z
    · have g := orderedTriangle z y
      rw [u] at g
      linear_combination g
    · have g := orderedTriangle z x
      rw [t,u] at g
      linear_combination g
  · rcases lt_or_gt_of_ne b with y|y
    · have g := orderedTriangle x y
      rw [s] at g
      linear_combination g
    rcases lt_or_gt_of_ne c with z|z
    · have g := orderedTriangle z y
      rw [s,t] at g
      linear_combination g
    · have g := orderedTriangle z x
      rw [s,t,u] at g
      linear_combination g

theorem factorR {i j : Site d} (h : i ≠ j) :
    op d (ratio i j ^ 2 - ratio i j) = moment (seg i j) := by
  rw [momentEq _ (segNe h)]
  unfold ratio
  split
  · rw [map_sub (op d),map_pow,opGeo _ (segNe h)]
  · rw [show ∀ x : Scalars d, (1-x)^2-(1-x) = x^2-x by intro x; ring,
      map_sub (op d),map_pow,opGeo _ (segNe h)]

#print axioms allTriangles
#print axioms factorR
end Radial
