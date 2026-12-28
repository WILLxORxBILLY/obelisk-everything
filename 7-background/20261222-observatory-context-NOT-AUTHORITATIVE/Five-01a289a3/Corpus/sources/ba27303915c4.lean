import Score
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
noncomputable def twice (x y : V) :=
  A.ins h g x * (A.edge x y * (del h g y * del h g (A.add x y)))

set_option maxHeartbeats 4000000 in
theorem overCost (hu : UnitS h) (gu : UnitS g) (cl : A.Clean g) :
    tot (A.twice h g) + tot (A.score h g) ≤ 2*triples (A.Full h) := by
  let G := fun x y z => A.ins h g x * (A.edge x y * (del h g y * del h g z)) +
    A.ins h g x * (A.edge x y * (bits g y - del h g y - del h g z))
  have loc (x y : V) : A.orbit G x y ≤ 2*A.Full h x y := by
    have b1 := A.radd x y
    have b2 : A.b y (A.add x y) = A.b x y := by rw [A.comm,A.radd,A.sym]
    have b3 := (A.sym (A.add x y) x).trans b1
    have b4 := (A.sym (A.add x y) y).trans b2
    by_cases e : A.b x y = -1
    · obtain ⟨_,_,_,i,j,k⟩ := A.distinct e
      have v := A.law g gu cl x y e
      rcases hu x with p|p <;> rcases hu y with r|r <;> rcases hu (A.add x y) with s|s <;>
        rcases gu x with a|a <;> rcases gu y with b|b <;>
        norm_num [G,orbit,Full,line,allBit,edge,ins,del,bits,b1,b2,b3,b4,A.sym y x,
          i,j,k,e,p,r,s,v,a,b]
    · simp [G,orbit,Full,line,allBit,edge,b1,b2,b3,b4,A.sym y x,e]
  have l := sum_le_sum (s := univ) (fun x _ => sum_le_sum (s := univ) (fun y _ => loc x y))
  simp only [←mul_sum] at l
  change tot (A.orbit G) ≤ 2*tot (A.Full h) at l
  rw [A.orbitSum G,A.six _ (A.reg h).2] at l
  change 6*tot (fun x y => A.twice h g x y + A.score h g x y) ≤ _ at l
  simp only [tot,sum_add_distrib] at l ⊢
  omega
end QB.Space
#print axioms QB.Space.overCost
