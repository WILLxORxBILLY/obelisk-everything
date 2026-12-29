import Activity
import Past
import Retained
import Origins
import Parents
import Residual
open WhatIsCounted ObeliskUnified ObeliskBridge ObeliskDictionary Preservation
namespace Bridge
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
-- Specialization for testing the existing positive-pair formulation.
-- This uses the actual dictionary operation, including its silent case.
def meaning : Item → P n
  | .start i => seed i
  | .made u v => produceProfile D (meaning u) (meaning v)
def positive (p : Act) := pairD D (meaning D seed p.1) (meaning D seed p.2) = true

include sym diag
theorem available : Past.Returns (positive D seed) := by
  intro u v e
  let a := meaning D seed u
  let b := meaning D seed v
  have pos : pairD D a b = true := e
  change pairD D a (produceProfile D a b) = true
  rw [produceProfile,ite_eq_left pos,Routing.addR,pairD_self D sym diag,pos]; rfl

theorem seen {S h} (r : Allowed S (positive D seed) h) (u v : Item) :
    Allowed S (positive D seed) (h ++ [(u,.made u v)]) ↔ (u,v) ∈ h := by
  rw [Past.next_iff r,Past.detect (available D sym diag seed) r]

theorem future {S h k} (r : Allowed S (positive D seed) h) (s : Allowed S (positive D seed) k) :
    Past.SameFuture S (positive D seed) h k ↔ ∀ p, p ∈ h ↔ p ∈ k :=
  Past.same_iff (available D sym diag seed) r s

theorem after_one {S p} (r : Allowed S (positive D seed) [p]) (q : Act) :
    (Allowed S (positive D seed) [p,q] ∧ Past.SameFuture S (positive D seed) [p] [p,q]) ↔ q = p := by
  exact (Past.preserve_one (available D sym diag seed) r q).trans List.mem_singleton

omit sym diag in
theorem can_end {S h} (r : Allowed S (positive D seed) h) (i : Item) (e : present S h i) :
    Allowed S (positive D seed) (h ++ []) ∧ present S (h ++ []) i := by
  simpa only [List.append_nil] using And.intro r e

end Bridge
namespace Exhibits
open Bridge
abbrev a : Item := .start 0
abbrev b : Item := .start 1
abbrev p : Item := .made a b
abbrev again : Item := .made p b
def start (i : Nat) := i < 2
def anchor (i : Nat) := atomProfile (⟨i % 2,Nat.mod_lt _ (by decide)⟩ : Fin 2)
abbrev act := positive Cert_Retained.modelD anchor
abbrev val := meaning Cert_Retained.modelD anchor
def h : List Act := [(a,b)]
def k : List Act := [(a,b),(p,b)]

-- Same first step in both histories. The longer history produces a copy of a.
theorem actual :
    Allowed start act h ∧ Allowed start act k ∧
    present start h a ∧ ¬ present start h again ∧ present start k again := by
  have one : ready start act [] (a,b) := ⟨Nat.zero_lt_succ _,Nat.lt_succ_self _,by unfold act positive; decide⟩
  have two : ready start act [(a,b)] (p,b) := ⟨by simp [present],Nat.lt_succ_self _,by unfold act positive; decide⟩
  refine ⟨?_,?_,Nat.zero_lt_succ _,?_,?_⟩
  · exact (runs_cons _ _ _).mpr ⟨one,Past.nilRuns _⟩
  · exact (runs_cons _ _ _).mpr ⟨one,(runs_cons _ _ _).mpr ⟨two,Past.nilRuns _⟩⟩
  · simp [present,h,p,a,b]
  · simp [present,k]

theorem agrees :
    val p = Cert_Retained.alg_p ∧ val again = Cert_Retained.alg_again ∧
    val again = val a ∧ val (.made b a) = val p := by
  refine ⟨rfl,rfl,?_,?_⟩ <;> funext i <;> revert i <;> decide

theorem different :
    ¬ Past.SameFuture start act h k := by
  intro s
  have e := (future _ Cert_Retained.modelD_valid.1 Cert_Retained.modelD_valid.2 anchor
      actual.1 actual.2.1).mp s (p,b)
  simp [k,h,p,a,b] at e

theorem direct_or_composed :
    Cert_Origins.case_lines = [⟨0,2,by decide⟩,⟨0,2,by decide⟩,⟨0,2,by decide⟩] ∧
    Cert_Origins.alg_x = Cert_Origins.alg_y ∧
    pairD Cert_Origins.modelD (atomProfile 0) (atomProfile 2) = false ∧
    pairD Cert_Origins.modelD Cert_Origins.alg_x (atomProfile 1) = true := by
  refine ⟨by decide,?_,by decide,by decide⟩
  funext i; revert i; decide

theorem all_parents :
    let bits := fun x : P 4 => [x 0,x 1,x 2,x 3]
    let X := Cert_Parents.alg_x
    let D := Cert_Parents.modelD
    (∀ i j k l : Bool, let y := fun n : Fin 4 => [i,j,k,l].getD n.val false
      pairD D X y = true ↔ bits y ∈ Cert_Parents.case_u.map bits) ∧
    Cert_Parents.case_turned.map bits = Cert_Parents.case_v.map bits ∧
    Cert_Parents.case_result.map bits = List.replicate 8 (bits X) ∧
    (Cert_Parents.case_u.map bits).Nodup := by decide

theorem all_returns :
    let r : P 2 := atomProfile 0
    Cert_Residual.alg_two = r ∧ Cert_Residual.alg_three = r ∧
    Cert_Residual.mach_cm_0.run 0 [1,1] = 0 ∧
    Cert_Residual.mach_cm_0.run 0 [1,0,2] = 0 := by
  refine ⟨?_,?_,by decide,by decide⟩ <;> funext i <;> revert i <;> decide
end Exhibits
#print axioms Bridge.available
#print axioms Bridge.seen
#print axioms Bridge.future
#print axioms Bridge.after_one
#print axioms Bridge.can_end
#print axioms Exhibits.actual
#print axioms Exhibits.agrees
#print axioms Exhibits.different
#print axioms Exhibits.direct_or_composed
#print axioms Exhibits.all_parents
#print axioms Exhibits.all_returns
