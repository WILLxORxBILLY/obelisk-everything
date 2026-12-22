import Distinguish
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def Stable (B : LinearMap.BilinForm F V) (C : Set V) (q : V) :=
  ∀ u, turn B q u ∈ C ↔ u ∈ C

theorem obstruction (a : B.IsAlt) {C : Set V} {x y : V} (h : B x y = 1)
    (s : Stable B C (x+y)) (R : V → V → Prop)
    (cov : ∀ q, Stable B C q → ∀ u v, R (turn B q u) (turn B q v) ↔ R u v) :
    R x y ↔ R y x := by
  have k : turn B (x+y) y = x := by
    rw [add_comm x y]
    exact Separation.swapEdge a ((Otherness.Return.symm a y x).trans h)
  have e := cov _ s x y
  rw [Separation.swapEdge a h,k] at e
  exact e.symm

theorem closedStable (a : B.IsAlt) {C : Set V}
    (cl : ∀ u ∈ C, ∀ v ∈ C, turn B u v ∈ C)
    {x y : V} (hx : x ∈ C) (hy : y ∈ C) (h : B x y = 1) :
    Stable B C (x+y) := by
  have m := cl y hy x hx
  rw [hit h] at m
  intro u
  exact ⟨fun hu => (involutive a (x+y) u) ▸ cl _ m _ hu,cl _ m _⟩

theorem preserveSwap
    {A D : Type} (g : A → A) (k : D → D) (f : A → D)
    (cov : ∀ z, f (g z) = k (f z)) {z : A} (fixed : g z = z) :
    k (f z) = f z := (cov z).symm.trans (congrArg f fixed)

def total (C : Finset V) := ∑ v ∈ C, v

theorem totalFixed (a : B.IsAlt) {C : Finset V} {q : V}
    (s : Stable B (↑C) q) : turn B q (total C) = total C := by
  let T : V →+ V := ⟨⟨turn B q,Otherness.Return.zero B q⟩,Memory.linearTurn B q⟩
  change T (∑ v ∈ C, v) = ∑ v ∈ C, v
  rw [map_sum]
  exact Finset.sum_bij' (fun v _ => turn B q v) (fun v _ => turn B q v)
    (fun v h => (s v).mpr h) (fun v h => (s v).mpr h)
    (fun v _ => involutive a q v) (fun v _ => involutive a q v) (fun _ _ => rfl)

theorem parity (B : LinearMap.BilinForm F V) (C : Finset V) (x : V) :
    B x (total C) = ∑ v ∈ C, B x v := map_sum (B x) _ _

theorem splitBreaksSwap (a : B.IsAlt) {C : Finset V} {x y : V}
    (diff : B x (total C) ≠ B y (total C)) : ¬ Stable B (↑C) (x+y) :=
  fun s => (probeTurn a diff).2 (totalFixed a s)

theorem triple [DecidableEq V] (a : B.IsAlt) {x y : V} (e : B x y = 1) :
    total ({x,y,x+y} : Finset V) = 0 := by
  obtain ⟨nx,ny,ne⟩ := edge_nonzero a e
  have u : x ≠ x+y := fun h => ny (add_eq_left.mp h.symm)
  have v : y ≠ x+y := fun h => nx (add_eq_right.mp h.symm)
  simp [total,ne,u,v,← add_assoc]
  rw [add_assoc (x+y),double]

theorem invariantRead (a : B.IsAlt) {C : Finset V} {q : V}
    (s : Stable B (↑C) q) (x : V) :
    B (turn B q x) (total C) = B x (total C) := by
  have h := isometry a q x (total C)
  rw [totalFixed a s] at h
  exact h

theorem overlap [DecidableEq V] (A D : Finset V) (x : V)
    (ha : total A = 0) (hd : total D = 0) (hx : A ∩ D = {x}) :
    total (A ∪ D) = x := by
  have h : (∑ v ∈ A ∪ D, v) + (∑ v ∈ A ∩ D, v) = total A + total D := Finset.sum_union_inter
  rw [hx,Finset.sum_singleton] at h
  change total (A ∪ D) + x = total A + total D at h
  rw [ha,hd,zero_add] at h
  exact sum_zero.mp h

theorem hub [DecidableEq V] (a : B.IsAlt) (A D : Finset V) (x : V)
    (ha : total A = 0) (hd : total D = 0) (hx : A ∩ D = {x})
    {y : V} (edge : B x y = 1) :
    B x (total (A ∪ D)) = 0 ∧ B y (total (A ∪ D)) = 1 := by
  rw [overlap A D x ha hd hx,a.self_eq_zero,Otherness.Return.symm a y x,edge]
  exact ⟨rfl,rfl⟩
end Otherness.Actuality
