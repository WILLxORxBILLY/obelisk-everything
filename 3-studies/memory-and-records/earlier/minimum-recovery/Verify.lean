import Lean
import Lean.Replay
open Lean

-- This verification path reads the exported data, never imports Obelisk.
def main (args : List String) : IO Unit := do
  let [file, manifest] := args | throw <| IO.userError "expected a proof file and a manifest"
  initSearchPath (← findSysroot)
  let base ← importModules #[`Init] {}
  let (data, _) ← readModuleData file
  let expected := (← IO.FS.lines manifest).filterMap fun l =>
    if l.startsWith "#print axioms " then some (l.drop 14).toString.toName else none
  let mut pool : Std.HashMap Name ConstantInfo := {}
  let mut proofs : NameSet := {}
  for c in data.constants do
    let n := c.name
    if pool.contains n || (base.find? n).isSome || c.isUnsafe || c.isPartial then
      throw <| IO.userError s!"disallowed declaration {n}"
    match c with
    | .axiomInfo _ | .quotInfo _ => throw <| IO.userError s!"unexpected primitive {n}"
    | .thmInfo _ => proofs := proofs.insert n
    | _ => pure ()
    pool := pool.insert n c
  unless proofs.toList.length == expected.size && expected.all proofs.contains &&
      !expected.isEmpty do throw <| IO.userError "theorem list mismatch"
  for c in data.constants do
    for n in c.getUsedConstantsAsSet do
      if proofs.contains n then throw <| IO.userError s!"residual reference {c.name} -> {n}"
  let env ← base.toKernelEnv.replay pool
  for n in expected do
    unless (env.find? n).isSome do throw <| IO.userError s!"missing {n}"
  IO.println s!"Kernel replay passed over Init for {expected.size} outputs, {pool.size - expected.size} non-theorem declarations, 0 additional theorem declarations and 0 new axioms."
