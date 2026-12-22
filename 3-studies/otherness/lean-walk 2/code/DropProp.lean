-- Adapted from axiom-backend/Drop.lean to include instances whose types are propositions.
import Lean
import Obelisk
import ObeliskV6

/-!
# Replay a proof after deleting unused premises

DROP_INPUT lists one guarded theorem name per line. DROP_OUTPUT receives one JSON
object per input theorem after all checks succeed. Only the matched outer ∀/λ
prefix is examined, just as in Extract.lean. The two occurrence checks include
the domains of all later binders. Terms below the prefix, including lets, remain
intact except for the shift in bound variable indices.

Run with Lean on this file, without emitting an olean. The strengthened
declarations live only in the checking process.
-/

open Lean Meta
namespace Walk.Drop

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option pp.maxSteps 100000
set_option pp.fullNames true
set_option pp.proofs true

private def premiseFlags (type : Expr) : MetaM (List Bool) :=
  forallTelescope type fun xs _ => do
    let flags ← xs.mapM fun x => do
      let d ← x.fvarId!.getDecl
      if d.type.isSort then return false
      isProp d.type
    return flags.toList

private def removeUnused (flags : List Bool) (i : Nat) (type proof : Expr) :
    Expr × Expr × List Nat :=
  match flags, type, proof with
  | premise :: rest, .forallE n d t bi, .lam m e v bj =>
    let (t', v', removed) := removeUnused rest (i + 1) t v
    if premise && !t.hasLooseBVar 0 && !v.hasLooseBVar 0 then
      (t'.lowerLooseBVars 1 1, v'.lowerLooseBVars 1 1, i :: removed)
    else
      (.forallE n d t' bi, .lam m e v' bj, removed)
  | _, _, _ => (type, proof, [])

private def replay (id : String) : MetaM String := do
  let n := id.toName
  let .thmInfo th ← getConstInfo n | throwError "Expected theorem: {id}"
  let before ← collectAxioms n
  let (type, proof, dropped) := removeUnused (← premiseFlags th.type) 0 th.type th.value
  let fresh := `Walk.Replayed ++ n
  if type.hasLooseBVars || proof.hasLooseBVars then throwError "Open term for {id}"
  addDecl (.thmDecl { name := fresh, levelParams := th.levelParams, type, value := proof })
  let after ← collectAxioms fresh
  for ax in after do
    unless before.contains ax do throwError "Unexpected axiom {ax} in {id}"
  let pretty := (← ppExpr type).pretty
  return (Json.mkObj [("id", toJson id), ("dropped", toJson dropped),
    ("type", toJson pretty), ("axioms", toJson (after.map Name.toString))]).compress

run_meta do
  let some input ← IO.getEnv "DROP_INPUT" | throwError "Set DROP_INPUT"
  let some output ← IO.getEnv "DROP_OUTPUT" | throwError "Set DROP_OUTPUT"
  if input == output then throwError "Choose separate input and output paths"
  if debug.skipKernelTC.get (← getOptions) || Elab.async.get (← getOptions) then
    throwError "Replay requires synchronous kernel checks"
  let mut lines := #[]
  for line in ← IO.FS.lines input do
    let id := line.trimAscii.toString
    unless id.isEmpty do lines := lines.push (← replay id)
  IO.FS.writeFile output (String.join (lines.toList.map (· ++ "\n")))

end Walk.Drop
