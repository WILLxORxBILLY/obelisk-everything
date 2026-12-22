import Obelisk
import Boundary
import Unbounded
import Concrete
import Mathlib.Data.Fintype.Option

namespace Encounter
open Obelisk.One
noncomputable section
open scoped Classical
variable {P : Type} {H : Op P}

def start (h : Axiom H) {p q : P} (pq : p ≠ q) (x : P) (px : p ≠ x) (qx : q ≠ x) :
    Fibre H p q := ⟨make H p q x,forward h p q x pq px qx⟩

theorem abundant (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) :
    Infinite (Fibre H p q) := by
  obtain ⟨a,pa,qa⟩ := m p q pq
  have : Infinite P := h.infinite pq pa qa
  let f : Option (Fibre H p q) → P := fun t =>
    match t with
    | none => q
    | some w => w.val.1
  have onto : Function.Surjective f := by
    intro x
    by_cases px : p = x
    · exact ⟨some ⟨paired p q,fixed h m p q⟩,px⟩
    by_cases qx : q = x
    · exact ⟨none,qx⟩
    exact ⟨some (start h pq x px qx),rfl⟩
  have many := Infinite.of_surjective f onto
  by_contra nf
  let _ : Finite (Fibre H p q) := not_infinite_iff_finite.mp nf
  exact many.not_finite (by infer_instance)

theorem no_finite (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q)
    {K : Type} [Finite K] (tag : Fibre H p q → K) :
    ¬ Rec (fun w => (square H w.val,tag w)) (fun w => control H w.val) := by
  intro ok
  exact (abundant h m pq).not_finite (Finite.of_injective tag ((exactTag h m pq tag).mp ok))

theorem genuine (h : Axiom H) (m : Room P) {p q : P} (pq : p ≠ q) :
    ∃ r s : Quad P, active r ∧ active s ∧
      square H r = paired p q ∧ square H s = paired p q ∧
      control H r p ≠ control H s p := by
  obtain ⟨x,px,qx⟩ := m p q pq
  obtain ⟨yp,yq,yx,_⟩ := h.fourth p q x pq px qx
  let r := start h pq x px qx
  let s := start h pq _ yp.symm yq.symm
  refine ⟨r.val,s.val,fresh h p q x pq px qx,fresh h p q _ pq yp.symm yq.symm,
    r.property,s.property,?_⟩
  rw [echo h r,echo h s]
  exact yx.symm

open PortPairs.Line in
theorem concrete :
    ∃ r s : Quad Pt, active r ∧ active s ∧
      square table r = paired (some 1) (some (-3)) ∧ square table s = paired (some 1) (some (-3)) ∧
      control table r (some 1) ≠ control table s (some 1) := by
  have pq : (some (1 : ℚ) : Pt) ≠ some (-3) := by norm_num
  exact genuine rational_model (of_triple pq (by decide : (some (1 : ℚ) : Pt) ≠ none)
    (by decide : (some (-3 : ℚ) : Pt) ≠ none)) pq

#print axioms start
#print axioms abundant
#print axioms no_finite
#print axioms genuine
#print axioms concrete
#print axioms PortPairs.Line.rational_model
#print axioms Obelisk.One.Axiom.infinite
#print axioms Obelisk.recovery_iff_constant_on_fibres
end
end Encounter
