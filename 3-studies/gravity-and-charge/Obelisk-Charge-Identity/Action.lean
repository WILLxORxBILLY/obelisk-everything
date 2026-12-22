import Cone
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith

namespace Persistence
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def keeps (B : LinearMap.BilinForm F V) (H : Set V) (q : V) :=
  ∀ x, turn B q x ∈ H ↔ x ∈ H

theorem conjugate (alt : B.IsAlt) (q v x : V) :
    turn B q (turn B v x) = turn B (turn B q v) (turn B q x) := by
  have lin (a b : V) : turn B q (a+b) = turn B q a + turn B q b := by
    simp only [turn,map_add,LinearMap.add_apply,add_smul]
    rw [← add_assoc, add_right_comm a b, add_assoc]
  rcases binary (B x v) with e|e
  · rw [miss e,miss ((isometry alt q x v).trans e)]
  rw [hit e,hit ((isometry alt q x v).trans e),lin]

theorem preserving (alt : B.IsAlt) {H : Set V} {q : V} (hq : keeps B H q) (v : V) :
    keeps B H (turn B q v) ↔ keeps B H v := by
  constructor
  · intro h x
    rw [← hq,conjugate alt,h,hq]
  · intro h x
    rw [← hq (turn B (turn B q v) x),conjugate alt,involutive alt,h,hq]

theorem crossing (alt : B.IsAlt) (nd : B.Nondegenerate) {H : Set V}
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) (xin : x ∈ H) (yout : y ∉ H) :
    ∃ q, q ≠ 0 ∧ ¬ keeps B H q := by
  by_contra! h
  have allq (q : V) : keeps B H q := by
    by_cases eq : q = 0
    · intro a
      simp [eq,turn]
    exact h q eq
  obtain ⟨u,v,e⟩ := Separation.transitive alt nd hx hy
  apply yout
  rw [← e,allq,allq]
  exact xin

theorem retained (alt : B.IsAlt) (x q : V) :
    (turn B q (turn B q x),q) = (x,q) := by rw [involutive alt]

#print axioms preserving
#print axioms crossing
#print axioms retained
end
end Persistence
