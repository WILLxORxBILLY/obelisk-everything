import Lean.CoreM
import Lean.Replay
open Lean

/-- Import only the dependencies of these legacy single-file objects. Then replay
each object's declarations, in dependency order, in the standard Lean kernel. -/
def main (args : List String) : IO Unit := do
  initSearchPath (← findSysroot)
  let modules := args.map String.toName
  let mut external : NameSet := {}
  let mut rows : Array (Name × ModuleData) := #[]
  for name in modules do
    let file ← findOLean name
    let (data, _) ← readModuleData file
    if data.isModule then throw (IO.userError s!"unexpected module-system object {name}")
    for dep in data.imports do
      unless modules.contains dep.module do external := external.insert dep.module
    rows := rows.push (name, data)
  let deps := external.toArray.map fun n => ({module := n} : Import)
  let base ← importModules deps {}
  for name in modules do
    if (base.getModuleIdx? name).isSome then
      throw (IO.userError s!"target already imported {name}")
  let mut kernel := base.toKernelEnv
  for (name, data) in rows do
    let mut decls : Std.HashMap Name ConstantInfo := {}
    let mut thms := 0
    let mut skipped := 0
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then
        unless (ci.name.toString.endsWith ".ctorIdx._impl" || ci.name.toString.endsWith "._unsafe_rec") do
          throw (IO.userError s!"unexpected skipped declaration {ci.name}")
        unless ci matches .defnInfo _ do throw (IO.userError "nondefinition")
        IO.println s!"EXCLUDED {name} {ci.name}"
        skipped := skipped + 1
        continue
      if let some old := kernel.find? ci.name then
        let .thmInfo before := old | throw (IO.userError s!"conflicting definition {ci.name}")
        let .thmInfo after := ci | throw (IO.userError s!"conflicting kind {ci.name}")
        unless before.type == after.type && before.levelParams == after.levelParams &&
          before.all == after.all && before.value == after.value do
          throw (IO.userError s!"duplicate with different body {ci.name}")
        IO.println s!"IDENTICAL {name} {ci.name}"
      if let .thmInfo _ := ci then thms := thms + 1
      decls := decls.insert ci.name ci
    unless decls.size + skipped == data.constants.size do throw (IO.userError s!"duplicate in {name}")
    kernel ← kernel.replay decls
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then continue
      unless (kernel.find? ci.name).isSome do throw (IO.userError s!"missing {ci.name}")
    IO.println s!"PASS {name} {decls.size} {thms}"
