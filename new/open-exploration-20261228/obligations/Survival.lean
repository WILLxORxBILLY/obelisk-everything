import Antichain
set_option autoImplicit false

namespace Survival
open Enacted Persistence Antichain
variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}

def visible (add : V → V → V) (B : V → V → Bool) (all : List V)
    (h : List (V × V)) (y : V) :=
  Q add B all h ≠ Q add B all (h ++ batch B all y)

theorem legal (y : V) : live B (batch B all y) := by
  intro p hp
  obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hp
  exact (List.mem_filter.mp hu).2

theorem produces (y : V) : made add (batch B all y) = added add B all y := by
  simp [made,batch,added,Function.comp_def]

theorem band (W : World add B all zero) (h0 : ∀ x, B x zero = false)
    {h : List (V × V)} (a : live B h) {y : V} (hy : y ≠ zero) :
    visible add B all h y ↔ score add B h y ≤ 0 ∧
      0 < score add B h y + ((batch B all y).length : Int) := by
  have mag : score add B (batch B all y) y = ((batch B all y).length : Int) := by
    have b := len (B := B) (added add B all y) y
    rw [added_self W] at b
    have e := congrArg List.length (produces (add := add) (B := B) (all := all) y)
    unfold score margin
    rw [produces,added_self W]
    simp only [made,List.length_map] at e
    omega
  have pos : 0 < score add B (batch B all y) y := by
    have b := (balance W y hy [y]).2.mp (by simp)
    simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil] at b
    unfold score margin
    rw [produces]
    omega
  have flat : ∀ z, z ≠ zero → z ≠ y → score add B (batch B all y) z = 0 := by
    intro z nz ne
    unfold score margin
    rw [produces,added_other W y z ne nz]
    omega
  have e := splits W h0 hy (legal y) pos flat a (s:=[]) (by simp [live])
  have empty : score add B [] y = 0 := rfl
  simpa only [visible,List.append_nil,List.nil_append,empty,Int.add_zero,mag] using e

theorem first (W : World add B all zero) (h0 : ∀ x, B x zero = false)
    {p : V × V} (pos : B p.1 p.2 = true) {y : V} (hy : y ≠ zero)
    (size : 2 ≤ (batch B all y).length) :
    visible add B all [p] y ↔ B (add p.2 p.1) y = false := by
  have a : live B [p] := by simpa [live] using pos
  rw [band W h0 a hy]
  cases e : B (add p.2 p.1) y <;>
    simp [score,made,margin,others,silents,e] <;> omega

#print axioms band
#print axioms first
