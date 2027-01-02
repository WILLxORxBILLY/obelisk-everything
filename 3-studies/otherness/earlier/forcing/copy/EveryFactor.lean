import Passage

/-! One fixed pair of brackets detects every possible obstruction to a
uniform copying factor. Only the label changes. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

def singlePair : Words := atom (isMark+bothMark) - atom (isMark-bothMark)

theorem singlePair_value (z : Bag) :
    proj z singlePair = (2:ℤ) • proj z mixed := by
  have e := pool z isMark bothMark
  unfold val at e
  rw [singlePair,mixed,gap,map_sub,map_sub,map_sub,map_sub,two_smul]
  rw [← sub_eq_zero]
  calc
    _ = -(proj z (atom (isMark+bothMark)) - proj z (atom 0) +
        (proj z (atom (isMark-bothMark)) - proj z (atom 0))) +
        ((proj z (atom isMark) - proj z (atom 0) +
          (proj z (atom isMark) - proj z (atom 0))) +
          (proj z (atom bothMark) - proj z (atom 0) +
          (proj z (atom bothMark) - proj z (atom 0)))) := by abel
    _ = 0 := by rw [e,neg_add_cancel]

theorem singlePair_mem (m : ℤ) : singlePair ∈ rel (label m) ↔ m ∣ 1 := by
  rw [← gone,singlePair_value,← map_smul,gone,at_label,exact_once]
  simpa only [mul_one] using (mul_dvd_mul_iff_left (b:=m) (c:=1) (by decide : (2:ℤ) ≠ 0))

theorem singlePair_lift (m n : ℤ) (hn : 0 < n) :
    lift n singlePair ∈ rel (n • label m) ↔ m ∣ n := by
  have a := lifted n (n • label m) singlePair
  have b := lifted n (n • label m) ((2:ℤ) • mixed)
  have u : total singlePair = 0 := by simp [singlePair,total_atom]
  have v : total ((2:ℤ) • mixed) = 0 := by simp [mixed,gap,total_atom]
  rw [u,zero_smul,sub_zero,sub_zero,singlePair_value,← map_smul] at a
  rw [v,zero_smul,sub_zero,sub_zero] at b
  rw [← gone,a,← b,gone,witness m n hn]

theorem no_uniform_factor (n : ℤ) (hn : 1 < n) :
    ∃ z a b : Bag, z ≠ 0 ∧ a ≠ b ∧ atom a - atom b ∉ rel z ∧
      lift n (atom a - atom b) ∈ rel (n • z) := by
  refine ⟨label n,isMark+bothMark,isMark-bothMark,?_,by decide,?_,?_⟩
  · intro e
    have h : n = 0 := congrFun e 0
    omega
  · intro mem
    have h := Int.le_of_dvd (by decide : (0:ℤ) < 1) ((singlePair_mem n).mp mem)
    omega
  · exact (singlePair_lift n n (by omega)).mpr dvd_rfl

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.singlePair_value
#print axioms Forcing.Reconstruction.Copies.Cover.singlePair_mem
#print axioms Forcing.Reconstruction.Copies.Cover.singlePair_lift
#print axioms Forcing.Reconstruction.Copies.Cover.no_uniform_factor

