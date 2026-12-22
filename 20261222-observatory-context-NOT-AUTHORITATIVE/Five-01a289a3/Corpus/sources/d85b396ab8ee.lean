import Transvection
namespace Otherness.Boundary
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V}
variable {I : Type} [Fintype I]

omit [Module F V] in
/-- Only the target changes. The new sum equals the actor for a balanced start. -/
theorem total [DecidableEq I] (s : I → V) (bal : ∑ i, s i = 0)
    (a : V) (j : I) :
    ∑ i, (s i + if i = j then a else 0) = a := by
  rw [Finset.sum_add_distrib,bal,zero_add]
  simp

/-- The sum of adjacency rows identifies the actor's profile. -/
theorem parity (t : I → V) (a : V) (h : ∑ i, t i = a) (x : V) :
    ∑ i, B (t i) x = B a x := by
  rw [← h,map_sum,LinearMap.sum_apply]

/-- Deleting one label cannot merge distinct rows when the missing label
    is the sum of the still present actor and duplicate. -/
theorem recover (nd : B.Nondegenerate) (a b x y : V) (ne : a ≠ b)
    (nz : a ≠ 0) (rows : ∀ z, z ≠ 0 → z ≠ b → B x z = B y z) : x = y := by
  apply sub_eq_zero.mp
  apply nd.1
  intro z
  rw [map_sub,LinearMap.sub_apply,sub_eq_zero]
  by_cases e : z = 0
  · simp [e]
  by_cases k : z = b
  · have ab : a+b ≠ 0 := fun h => ne (sum_zero.mp h)
    have d : a+b ≠ b := fun h => nz (add_right_cancel (h.trans (zero_add b).symm))
    have l := rows (a+b) ab d
    rw [map_add,map_add,rows a nz ne] at l
    rw [k]
    exact add_left_cancel l
  · exact rows z e k

theorem silent (x a b : V) :
    B x a = 0 ∧ B x (a+b) = 0 ↔ B x a = 0 ∧ B x b = 0 := by
  rw [map_add]
  constructor
  · rintro ⟨u,v⟩
    exact ⟨u,by simpa [u] using v⟩
  · rintro ⟨u,v⟩
    exact ⟨u,by rw [u,v,zero_add]⟩

#print axioms total
#print axioms parity
#print axioms recover
#print axioms silent
end Otherness.Boundary
