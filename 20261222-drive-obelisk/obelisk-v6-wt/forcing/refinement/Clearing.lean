import Cover

/-!
The rational classification supplies a finite integral certificate after
clearing denominators. The two-shift moves used in that classification
already hold in the integral quotient by single-shift moves.
-/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

private def includeWords : Words →+ Ledger :=
  Finsupp.mapRange.addMonoidHom (Int.castRingHom ℚ).toAddMonoidHom

private theorem evaluate (d : Words) (v : Bag) :
    includeWords d v = (d v : ℚ) := rfl

private theorem faithful : Function.Injective includeWords := by
  intro d e h
  ext v
  exact Int.cast_injective (α := ℚ) (by rw [← evaluate,← evaluate,h])

private theorem include_atom (v : Bag) : includeWords (atom v) = token v := by
  ext w
  simp [evaluate,atom,token,Finsupp.single_apply]

private theorem totals (z : Bag) (d : Words) :
    size (includeWords d) = (total d : ℚ) ∧ value z (includeWords d) = (score z d : ℚ) := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add,Int.cast_add,hx.1,hx.2,hy.1,hy.2,and_self]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    simp [map_zsmul,include_atom,size_token,value_token,score_atom,total_atom]

private theorem two_shift (z x y : Bag) :
    atom (x+y) + atom (x-y) - (atom (z+H x) + atom (z+H y)) ∈ rel z := by
  let π := (rel z).mkQ
  let f (v : Bag) := π (atom v)
  have rule (u v : Bag) :
      f (u+v)+f (u-v)=f (z+H u)+f (H v) := by
    let w := atom (u+v) + atom (u-v) - (atom (z+H u) + atom (H v))
    have mem : w ∈ rel z := Submodule.subset_span ⟨u,v,rfl⟩
    have k : π w = 0 := (Submodule.Quotient.mk_eq_zero _).mpr mem
    unfold w at k
    rw [map_sub,map_add,map_add,sub_eq_zero] at k
    exact k
  apply (Submodule.Quotient.mk_eq_zero (rel z)).mp
  rw [← Submodule.mkQ_apply,map_sub,map_add,map_add,sub_eq_zero]
  change f (x+y)+f (x-y)=f (z+H x)+f (z+H y)
  rw [right_shift rule y,rule]

private theorem denominator {z : Bag} {t : Ledger} (h : t ∈ relations z) :
    ∃ k : ℤ, 0 < k ∧ ∃ e ∈ rel z, includeWords e = k • t := by
  unfold relations at h
  induction h using Submodule.span_induction with
  | mem t ht =>
    obtain ⟨⟨x,y⟩,rfl⟩ := ht
    exact ⟨1,one_pos,_,two_shift z x y,by simp [move,include_atom]⟩
  | zero => exact ⟨1,one_pos,0,(rel z).zero_mem,by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨m,hm,a,ha,ea⟩ := hx
    obtain ⟨n,hn,b,hb,eb⟩ := hy
    refine ⟨m*n,mul_pos hm hn,_,(rel z).add_mem ((rel z).smul_mem n ha)
      ((rel z).smul_mem m hb),?_⟩
    rw [map_add,map_zsmul,map_zsmul,ea,eb,smul_add,← mul_smul,← mul_smul,mul_comm n m]
  | smul q x _ hx =>
    obtain ⟨m,hm,a,ha,ea⟩ := hx
    refine ⟨m*q.den,mul_pos hm (by exact_mod_cast q.den_pos),_,
      (rel z).smul_mem q.num ha,?_⟩
    rw [map_zsmul,ea,smul_comm,mul_smul]
    rw [← Int.cast_smul_eq_zsmul ℚ q.num,← Int.cast_smul_eq_zsmul ℚ (q.den : ℤ),
      Int.cast_natCast,smul_smul,Rat.den_mul_eq_num]

/-- Vanishing total and score imply that a positive number of copies
is an integer combination of the original single-shift exchanges. -/
theorem clear {z : Bag} (nz : z ≠ 0) {d : Words} (t : total d = 0) (s : score z d = 0) :
    ∃ k : ℤ, 0 < k ∧ k • d ∈ rel z := by
  have h := totals z d
  have mem : includeWords d ∈ relations z := (complete nz _).mpr
    ⟨by rw [h.1,t,Int.cast_zero],by rw [h.2,s,Int.cast_zero]⟩
  obtain ⟨k,hk,e,he,p⟩ := denominator mem
  have eq : e = k • d := faithful (by rw [map_zsmul,p])
  exact ⟨k,hk,eq ▸ he⟩

end
end Forcing.Reconstruction.Copies.Cover
#print axioms Forcing.Reconstruction.Copies.Cover.clear
