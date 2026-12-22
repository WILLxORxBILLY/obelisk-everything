import Whole
import Clearing

/-! An individual equality is stable when some uniform finite refinement
has an integral proof. The definition uses no measurement values. -/
namespace Forcing.Reconstruction.Copies.Cover
open Forcing.Reconstruction.Copies.Repeat
noncomputable section

theorem stable_necessary {z : Bag} {d : Words} (h : Stable z d) :
    total d = 0 ∧ score z d = 0 := by
  obtain ⟨n,hn,m⟩ := h
  obtain ⟨t,s⟩ := conserved m
  obtain ⟨a,b⟩ := lift_values n z d
  rw [a] at t
  rw [b] at s
  exact ⟨t,(mul_eq_zero.mp s).resolve_left (pow_ne_zero _ hn.ne')⟩

theorem stable_iff {z : Bag} (nz : z ≠ 0) (d : Words) :
    (∃ n : ℤ, 0 < n ∧ lift n d ∈ rel (n • z)) ↔ total d = 0 ∧ score z d = 0 := by
  refine ⟨stable_necessary,?_⟩
  rintro ⟨t,s⟩
  obtain ⟨k,hk,mem⟩ := clear nz t s
  exact ⟨2*k,by omega,twice_works hk z d mem⟩

theorem distinguish_stable {z : Bag} (nz : z ≠ 0) (a b : Bag) :
    Stable z (atom a - atom b) ↔ count z a = count z b := by
  unfold Stable
  rw [stable_iff nz]
  simp [total_atom,score_atom,sub_eq_zero]

end
end Forcing.Reconstruction.Copies.Cover

#print axioms Forcing.Reconstruction.Copies.Cover.stable_iff
#print axioms Forcing.Reconstruction.Copies.Cover.distinguish_stable
