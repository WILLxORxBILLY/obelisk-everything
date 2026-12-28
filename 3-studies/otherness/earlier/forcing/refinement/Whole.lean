import Upper

/-! This part of the proof uses only integral exchange identities.
In particular the cancellation theorem also works at label zero. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section


theorem weaker (n : ℤ) (z : Bag) : rel (n • z) ≤ rel z := by
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  have a : residue (val z) z (H x) = 0 := by
    rw [residue,shifted,dark,sub_zero,sub_self]
  have b : val z (n • z + H x) = val z (H x) := by
    have c := linear z z (H x) n
    rw [a,smul_zero,residue,hom,dark,smul_zero,sub_zero,sub_eq_zero] at c
    exact c
  have e := rule z x y
  rw [shifted,← b] at e
  unfold val at e
  rw [sub_add_sub_comm,sub_add_sub_comm (proj z (atom (n • z + H x))),sub_left_inj] at e
  apply gone.mp
  rw [map_sub,map_add,map_add,e,sub_self]

theorem descend {z : Bag} {d : Words} {n : ℤ} (mem : lift n d ∈ rel (n • z)) :
    n^2 • d ∈ rel z := by
  have a := gone.mpr (weaker n z mem)
  have t := (conserved mem).1
  rw [(lift_values n z d).1] at t
  have e := lifted n z d
  rw [t,zero_smul,sub_zero,sub_zero,a] at e
  rw [← gone,map_smul,← e]

def Stable (z : Bag) (d : Words) : Prop :=
  ∃ n : ℤ, 0 < n ∧ lift n d ∈ rel (n • z)

theorem integral_iff (z : Bag) (d : Words) :
    Stable z d ↔ ∃ k : ℤ, 0 < k ∧ k • d ∈ rel z := by
  constructor
  · rintro ⟨n,hn,mem⟩
    exact ⟨n^2,pow_pos hn 2,descend mem⟩
  · rintro ⟨k,hk,mem⟩
    exact ⟨2*k,by omega,twice_works hk z d mem⟩

theorem cancel (z : Bag) (d : Words) {k : ℤ} (hk : 0 < k) :
    Stable z (k • d) ↔ Stable z d := by
  rw [integral_iff,integral_iff]
  constructor
  · rintro ⟨n,hn,h⟩
    exact ⟨n*k,mul_pos hn hk,by rwa [mul_smul]⟩
  · rintro ⟨n,hn,h⟩
    exact ⟨n,hn,by rw [smul_comm]; exact Submodule.smul_mem _ k h⟩

/-- Among relations containing the moves, this is the least that allows
common repetitions to be cancelled, by inclusion, with no output type fixed. -/
theorem least (z : Bag) (P : Words → Prop) (moves : ∀ d ∈ rel z, P d)
    (strip : ∀ k : ℤ, 0 < k → ∀ d, P (k • d) → P d) (d : Words) :
    Stable z d → P d := by
  rintro ⟨n,hn,mem⟩
  exact strip (n^2) (pow_pos hn 2) d (moves _ (descend mem))

theorem contains_moves {z : Bag} {d : Words} (h : d ∈ rel z) : Stable z d :=
  (integral_iff z d).mpr ⟨1,by decide,by rwa [one_smul]⟩

theorem reflect (z : Bag) (d : Words) {n : ℤ} (hn : 0 < n) :
    Stable (n • z) (lift n d) ↔ Stable z d := by
  constructor
  · rintro ⟨m,hm,h⟩
    rw [lift_twice,← mul_smul] at h
    exact ⟨m*n,mul_pos hm hn,h⟩
  · rintro ⟨m,hm,h⟩
    refine ⟨m,hm,?_⟩
    have e := lift_rel n h
    rw [lift_twice,← mul_smul,mul_comm n m] at e
    rw [lift_twice,← mul_smul]
    exact e

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.descend
#print axioms Forcing.Reconstruction.Copies.Cover.integral_iff
#print axioms Forcing.Reconstruction.Copies.Cover.cancel
#print axioms Forcing.Reconstruction.Copies.Cover.least
#print axioms Forcing.Reconstruction.Copies.Cover.reflect
