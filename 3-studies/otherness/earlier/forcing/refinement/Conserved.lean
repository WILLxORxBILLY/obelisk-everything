import Cover

namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

theorem hscale (n : ℤ) (x : Bag) : H (n • x) = n • H x := by
  funext i
  fin_cases i <;> simp [H] <;> ring

theorem count_shift (z x : Bag) : count z (z + H x) = count z (H x) := by
  simp [count, dot_raw, flipPair, H]
  ring

theorem conserved {z : Bag} {d : Words} (mem : d ∈ rel z) :
    total d = 0 ∧ score z d = 0 := by
  suffices rel z ≤ LinearMap.ker total ⊓ LinearMap.ker (score z) from this mem
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  constructor
  · apply LinearMap.mem_ker.mpr
    simp [total_atom]
  · apply LinearMap.mem_ker.mpr
    simp only [map_add,map_sub,score_atom,sub_eq_zero]
    rw [count_law,count_shift z y]

theorem count_scaled (n : ℤ) (z v : Bag) : count (n • z) (n • v) = n^4 * count z v := by
  have scale (a b : Bag) : dot_raw (n • a) (n • b) = n^2 * dot_raw a b := by
    simp [dot_raw]
    ring
  have flip : flipPair (n • z) = n • flipPair z := by
    funext i
    fin_cases i <;> simp [flipPair]
  rw [count,flip,hscale,scale,scale,count]
  ring

theorem lift_values (n : ℤ) (z : Bag) (d : Words) :
    total (lift n d) = total d ∧ score (n • z) (lift n d) = n^4 * score z d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => simp only [map_add,hu.1,hu.2,hv.1,hv.2,mul_add,and_self]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    simp only [map_smul,lift_atom,total_atom,score_atom,count_scaled,smul_eq_mul]
    exact ⟨trivial, by ring⟩

theorem lift_rel (n : ℤ) {z : Bag} {d : Words} (mem : d ∈ rel z) :
    lift n d ∈ rel (n • z) := by
  suffices rel z ≤ (rel (n • z)).comap (lift n) from this mem
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  apply Submodule.subset_span (s := {e | ∃ x y : Bag,
    e = atom (x+y) + atom (x-y) - (atom (n • z+H x) + atom (H y))})
  exact ⟨n • x, n • y, by simp only [map_add,map_sub,lift_atom,smul_add,smul_sub,hscale]⟩

theorem lift_twice (m n : ℤ) (d : Words) : lift m (lift n d) = lift (m*n) d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [map_add,map_add,map_add,hu,hv]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    simp only [map_smul,lift_atom,mul_smul]

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.conserved
#print axioms Forcing.Reconstruction.Copies.Cover.lift_values
