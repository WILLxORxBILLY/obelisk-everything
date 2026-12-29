import Eliminate
import ParentPaths
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge
namespace Participation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {i j k u v : Item} {q : Act} {x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed
variable {a b w z : P n}
local notation "Z" => (fun _ : Fin n => false)

include sym
-- Total native profile identity, distinct from the positive trace construction.
theorem jacobi (g : B a b = true) (w : P n) :
    F (F a b) w = (F b (F a w)) +ₒ (F a (F b w)) := by
  have r := (pairD_symm D sym b a).trans g
  cases i : B a w <;> cases j : B b w <;>
    simp [produceProfile,Routing.add,Routing.addR,g,r,i,j,zero_read] <;>
    funext t <;> simp only [otherProfile] <;>
    cases a t <;> cases b t <;> cases w t <;> rfl

include diag
theorem conjugate (g : B a b = true) (w : P n) :
    T (F a b) w = T a (T b (T a w)) := by
  have r := (pairD_symm D sym b a).trans g
  cases i : B a w <;> cases j : B b w <;>
    simp [turnProfile,produceProfile,Routing.add,Routing.addR,g,r,i,j,pairD_self D sym diag] <;>
    funext t <;> simp only [otherProfile] <;>
    cases a t <;> cases b t <;> cases w t <;> rfl

-- Both parental routes can be evaluated in the total dictionary.
-- Choosing the first *positive* parent is impossible from a view
-- identifying w with its mate. This is about two named parents.
theorem toggle (g : B a b = true) (e : B (F a b) w = true) :
    B a (T (F a b) w) = !(B a w) ∧ B b (T (F a b) w) = !(B b w) := by
  have i := incident D sym diag g
  rw [turnProfile,ite_eq_left e,Routing.addR,Routing.addR,i.1,i.2]
  cases B a w <;> cases B b w <;> decide

theorem noParent {C : Type} (record : P n → C) (pickA : C → Bool)
    (g : B a b = true) (e : B (F a b) w = true)
    (same : record w = record (T (F a b) w)) :
    ¬ (pickA (record w) = B a w ∧
       pickA (record (T (F a b) w)) = B a (T (F a b) w)) := by
  rintro ⟨x,y⟩
  rw [← same,x,(toggle D sym diag g e).1] at y
  cases i : B a w <;> simp [i] at y

-- All outputs in this class hit z, while the intermediate misses it.
theorem leaves (g : B a b = true) (e : B (F a b) w = true) (hit : B a w = true) :
    B (F a b) (F a w) = false := by
  have i := (pairD_symm D sym (F a b) a).trans (incident D sym diag g).1
  have h : F a w = a +ₒ w := by simp [produceProfile,hit]
  rw [h,Routing.addR,i,e];rfl

omit sym diag
open Cert_ParentPaths
theorem table :
    case_direct = case_targets.map (produceProfile modelD alg_q) ∧
    case_aThenB = case_targets.map (fun x => produceProfile modelD (atomProfile 1)
      (produceProfile modelD (atomProfile 0) x)) ∧
    case_bThenA = case_targets.map (fun x => produceProfile modelD (atomProfile 0)
      (produceProfile modelD (atomProfile 1) x)) ∧
    case_directTurn = case_targets.map (turnProfile modelD alg_q) ∧
    case_conjugate = case_targets.map (fun x => turnProfile modelD (atomProfile 0)
      (turnProfile modelD (atomProfile 1) (turnProfile modelD (atomProfile 0) x))) := by
  exact ⟨rfl,rfl,rfl,rfl,rfl⟩

end Participation
#print axioms Participation.jacobi
#print axioms Participation.conjugate
#print axioms Participation.toggle
#print axioms Participation.noParent
#print axioms Participation.leaves
#print axioms Participation.table
