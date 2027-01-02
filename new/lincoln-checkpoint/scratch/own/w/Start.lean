/-
Start.lean -- must the one who reads know the start? Lean 4.15.0, core only. No `sorry`. Imports AuditSure.
`AuditSure.sure_without_the_start`: if z knows that the acts go in step, and not which start items there are, it is sure of just the less deep things made of start items that went into it.
`all_went_in`: so a thing into which every start item went is sure of all that is less deep, as if it knew the start. It can not tell that there is no further start item.
(Added after `AuditInside`: `used` here runs over every start item that there COULD be. For those that there ARE, which is what the page means: `AuditInside.all_there_went_in`.)
-/
import AuditSure
namespace Start
open Audit44 Th Happen OneLine Sure AuditSure
variable {S K : Type}
theorem all_went_in (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {u v : Th S} (r : Right N (two u v)) (used : ∀ x, uses (two u v) x) (e : Act S) :
    Sure (Somewhere N) (two u v) e ↔ (Right N (two e.1 e.2) ∧ deep e < deep (u, v)) ∨ e = (u, v) := by
  rw [sure_without_the_start N all every r e]
  exact or_congr ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, fun x _ => used x, h.2⟩⟩ Iff.rfl
end Start
#print axioms Start.all_went_in
