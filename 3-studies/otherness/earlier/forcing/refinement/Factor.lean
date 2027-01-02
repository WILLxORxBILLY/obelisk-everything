import Cover

/-! At label 2 is, the single-copy difference is killed by four repetitions,
but eliminating it by subdivision requires a multiple of eight. Its double
is killed by two repetitions and requires a multiple of four. -/
namespace Forcing.Reconstruction.Copies.Cover
noncomputable section
open Forcing.Reconstruction.Copies.Repeat

def exampleWord : Words := (2 : ℤ) • (atom isMark - atom 0)

theorem double_vanishes : (2 : ℤ) • exampleWord ∈ rel (label 2) := by
  let π := (rel (label 2)).mkQ
  let f (v : Bag) := π (atom v)
  have exchange (x y : Bag) :
      f (x+y) + f (x-y) = f (label 2 + H x) + f (H y) := by
    have mem : atom (x+y) + atom (x-y) -
        (atom (label 2 + H x) + atom (H y)) ∈ rel (label 2) :=
      Submodule.subset_span ⟨x, y, rfl⟩
    have e : π _ = 0 := (Submodule.Quotient.mk_eq_zero _).mpr mem
    rw [map_sub,map_add,map_add,sub_eq_zero] at e
    exact e
  have dark := exchange 0 0
  rw [hz,add_zero,sub_zero,add_zero] at dark
  have zero : f (label 2) = f 0 := (add_right_cancel dark).symm
  have half := exchange isMark 0
  rw [add_zero,sub_zero,hz,right_shift exchange] at half
  have twice := exchange isMark isMark
  rw [show isMark + isMark = label 2 by decide,sub_self,zero,right_shift exchange] at twice
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change π ((2 : ℤ) • exampleWord) = 0
  rw [exampleWord,map_smul,map_smul,map_sub,two_smul,two_smul]
  change (f isMark - f 0 + (f isMark - f 0)) + (f isMark - f 0 + (f isMark - f 0)) = 0
  rw [sub_add_sub_comm,half,add_sub_add_right_eq_sub,sub_add_sub_comm,← twice,sub_self]

theorem four_vanishes :
    (4 : ℤ) • (atom isMark - atom 0) ∈ rel (label 2) := by
  rw [show (4 : ℤ) = 2 * 2 by decide,mul_smul]
  exact double_vanishes

private def radial (v : Bag) : ℤ := (v 0 - v 1)^2 + 2*(v 3)^2
private def witness : Words →ₗ[ℤ] ℤ := Finsupp.linearCombination ℤ radial

private theorem value (v : Bag) : witness (atom v) = radial v := by
  simp [witness,atom,Finsupp.linearCombination_single]

private theorem preserved {w : Words} {n t : ℤ} (ht : t ∣ 8) (hd : t ∣ 4*n)
    (h : w ∈ rel (n • label 2)) : n*t ∣ witness w := by
  unfold rel at h
  induction h using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨x,y,rfl⟩ := hw
    rw [map_sub,map_add,map_add,value,value,value,value]
    have e : radial (x+y) + radial (x-y) - (radial (n • label 2 + H x) + radial (H y)) =
        n * (8 * x 3 - 4*n) := by
      simp [radial,H,label]
      ring
    rw [e]
    exact mul_dvd_mul_left _ (dvd_sub (dvd_mul_of_dvd_left ht _) hd)
  | zero => rw [map_zero]; exact dvd_zero _
  | add _ _ _ _ a b => rw [map_add]; exact dvd_add a b
  | smul a _ _ h => rw [map_smul,smul_eq_mul]; exact dvd_mul_of_dvd_right h a

private theorem obstruction {n t d : ℤ} (ht : t ∣ 8) (hd : t ∣ 4*n)
    (h : lift n (d • (atom isMark - atom 0)) ∈ rel (n • label 2)) : t ∣ d*n := by
  by_cases nz : n = 0
  · simp [nz]
  have e := preserved ht hd h
  rw [map_smul,map_sub,lift_atom,lift_atom,map_smul,map_sub,value,value,smul_eq_mul] at e
  have val : d * (radial (n • isMark) - radial (n • 0)) = n * (d*n) := by
    simp [radial,isMark]
    ring
  rw [val] at e
  exact Int.dvd_of_mul_dvd_mul_left nz e

theorem need_four (n : ℤ) (h : lift n exampleWord ∈ rel (n • label 2)) : 4 ∣ n := by
  have a : (4 : ℤ) ∣ 2*n := obstruction (by decide) (dvd_mul_right _ _) h
  have b : (8 : ℤ) ∣ 2*n := obstruction (by decide) (by omega) h
  omega

theorem need_eight (n : ℤ)
    (h : lift n (atom isMark - atom 0) ∈ rel (n • label 2)) : 8 ∣ n := by
  have e : lift n ((1 : ℤ) • (atom isMark - atom 0)) ∈ rel (n • label 2) := by
    rw [one_smul]
    exact h
  have a : (4 : ℤ) ∣ 1*n := obstruction (by decide) (dvd_mul_right _ _) e
  have b : (8 : ℤ) ∣ 1*n := obstruction (by decide) (by omega) e
  omega

theorem double_survives : lift 2 exampleWord ∉ rel (label 4) := by
  rw [show label 4 = (2 : ℤ) • label 2 by decide]
  exact fun h => (by decide : ¬ (4 : ℤ) ∣ 2) (need_four 2 h)

theorem factor_two_required :
    ∃ (z : Bag) (w : Words), z ≠ 0 ∧ (2 : ℤ) • w ∈ rel z ∧
      lift 2 w ∉ rel ((2 : ℤ) • z) := by
  refine ⟨label 2,exampleWord,by decide,double_vanishes,?_⟩
  rw [show (2 : ℤ) • label 2 = label 4 by decide]
  exact double_survives

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.four_vanishes
#print axioms Forcing.Reconstruction.Copies.Cover.need_four
#print axioms Forcing.Reconstruction.Copies.Cover.need_eight
#print axioms Forcing.Reconstruction.Copies.Cover.factor_two_required
