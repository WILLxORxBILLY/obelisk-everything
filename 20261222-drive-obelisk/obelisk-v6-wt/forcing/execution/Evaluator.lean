import Diagonal
import Replacement

/-! Compiling any particular term and executing all terms by varying
one program port of a fixed circuit have different quantifier orders. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine

variable {P I : Type} [DecidableEq I] {H : Op P} {A : P → Prop} {i o e : P}
variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

/-- U may leave arbitrary workspace. Even the diagonal input wiring can
be an arbitrary expression in the single data value. -/
theorem missed_by_circuit {f : (I → P) → (I → P)} (hf : Built H A f)
    (U : P → P → P) (load : I → Term P Unit) (out : I)
    (diag : ∀ p, f (fun k => eval H (load k) (fun _ => p)) out = U p p) :
    ∃ d : Term P Unit, (∀ x, eval H d (fun _ => x) = i ∨ eval H d (fun _ => x) = o) ∧
      ∀ p, eval H d (fun _ => p) ≠ U p p := by
  obtain ⟨answers,agreement⟩ := reify hf load
  exact Diagonal.binary_diagonal h io ie oe U (answers out)
    (fun p => (agreement _ _).trans (diag p))

/-- Explicit program and data ports. The differing expression can be
implemented as its own clean circuit in exactly the same catalog. -/
theorem separate_program (yes : ∃ a, A a) {f : (I → P) → (I → P)} (hf : Built H A f)
    (code data out : I) (background : I → P) :
    let U := fun p x => f (fun j => if j = code then p else if j = data then x else background j) out
    ∃ d : Term P Unit, Clean H A i o e (eval H d) ∧
      (∀ x, eval H d (fun _ => x) = i ∨ eval H d (fun _ => x) = o) ∧
      ∀ p, eval H d (fun _ => p) ≠ U p p := by
  intro U
  let load : I → Term P Unit := fun j =>
    if j = code then .var () else if j = data then .var () else .fixed (background j)
  have diag (p : P) : f (fun k => eval H (load k) (fun _ => p)) out = U p p := by
    unfold U
    have eq : (fun k => eval H (load k) (fun _ => p)) =
        (fun j => if j = code then p else if j = data then p else background j) := by
      funext k
      by_cases hc : k = code
      · simp [load,hc,eval]
      by_cases hd : k = data <;> simp [load,hc,hd,eval]
    rw [eq]
  obtain ⟨d,binary,miss⟩ := missed_by_circuit h io ie oe hf U load out diag
  exact ⟨d,(complete h io ie oe yes _).mpr ⟨d,rfl⟩,binary,miss⟩

end Obelisk.Execution
#print axioms Obelisk.Execution.missed_by_circuit
#print axioms Obelisk.Execution.separate_program
