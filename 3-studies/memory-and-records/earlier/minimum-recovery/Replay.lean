import Lean
import Lean.Replay
open Lean

abbrev Pool := Std.HashMap Name ConstantInfo
structure Work where
  memo : Std.HashMap Name Expr := {}
  keep : Pool := {}

-- Replace references to all non-Init theorem constants by their actual proofs.
partial def expand (env base : Environment) (e : Expr) : StateT Work IO Expr := do
  for n in e.getUsedConstants do
    if (base.find? n).isSome || (← get).memo.contains n then continue
    let some ci := env.find? n | throw <| IO.userError s!"missing {n}"
    if let .thmInfo t := ci then
      let proof ← expand env base t.value
      modify fun s => {s with memo := s.memo.insert n proof}
  let mem := (← get).memo
  return e.replace fun a => do
    let .const n ls := a | none
    let proof ← mem[n]?
    let ci ← env.find? n
    return proof.instantiateLevelParams ci.levelParams ls

partial def addData (env base : Environment) (n : Name) : StateT Work IO Unit := do
  if (base.find? n).isSome || (← get).keep.contains n then return
  let some ci := env.find? n | throw <| IO.userError s!"missing {n}"
  if ci.isUnsafe || ci.isPartial then throw <| IO.userError s!"unsupported {n}"
  let ci ← match ci with
    | .thmInfo _ => throw <| IO.userError s!"theorem survived {n}"
    | .axiomInfo _ => throw <| IO.userError s!"new axiom {n}"
    | .defnInfo d => pure (ConstantInfo.defnInfo {d with type := ← expand env base d.type, value := ← expand env base d.value})
    | _ => pure ci
  modify fun s => {s with keep := s.keep.insert n ci}
  if let .inductInfo i := ci then
    for t in i.all ++ i.ctors do addData env base t
  for t in ci.getUsedConstantsAsSet do addData env base t

def check (env base : Environment) (targets : Array Name) : StateT Work IO Unit := do
  for n in targets do
    let some (.thmInfo t) := env.find? n | throw <| IO.userError s!"no theorem {n}"
    let proof ← expand env base t.value
    let ci := ConstantInfo.thmInfo {t with type := ← expand env base t.type, value := proof}
    for k in ci.getUsedConstantsAsSet do addData env base k
    modify fun s => {s with keep := s.keep.insert n ci}
  let pool := (← get).keep
  if targets.isEmpty then throw <| IO.userError "no targets"
  for (n,c) in pool.toList do
    for k in c.getUsedConstantsAsSet do
      if let some (.thmInfo _) := pool[k]? then
        throw <| IO.userError s!"{n} still refers to {k}"
  let kenv ← base.toKernelEnv.replay pool
  let mut altered := 0
  for n in targets do
    let some ci := kenv.find? n | throw <| IO.userError s!"not replayed {n}"
    let old := (env.find? n).get!.type
    unless ci.type == old do
      unless Kernel.isDefEqGuarded env {} ci.type old do throw <| IO.userError s!"type changed {n}"
      altered := altered + 1
      IO.println s!"definitionally equal after proof expansion in type {n}"
    IO.println s!"checked {n}"
  IO.println s!"{altered} types required proof expansion"
  if let some file ← IO.getEnv "RECOVERY_FILE" then
    let cs := pool.toList.toArray.map Prod.snd
    saveModuleData file `ObeliskRecovery {
      isModule := false, imports := #[{module := `Init}], constants := cs,
      constNames := cs.map (·.name), extraConstNames := #[], entries := #[] }
  IO.println s!"{targets.size} targets, {pool.size - targets.size} data declarations, {(← get).memo.size} distinct theorem bodies substituted"

def main (args : List String) : IO Unit := do
  let [input] := args | throw <| IO.userError "expected Targets.lean"
  let lines ← IO.FS.lines input
  let modules := lines.filterMap fun l =>
    if l.startsWith "import " then some ({module := (l.drop 7).toString.toName} : Import) else none
  let targets := lines.filterMap fun l =>
    if l.startsWith "#print axioms " then some (l.drop 14).toString.toName else none
  initSearchPath (← findSysroot)
  let base ← importModules #[`Init] {}
  let env ← importModules modules {}
  let _ ← (check env base targets).run {}
