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
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then
        throw (IO.userError s!"kernel replay would skip {ci.name}")
      if (kernel.find? ci.name).isSome then
        throw (IO.userError s!"name already present {ci.name}")
      if let .thmInfo _ := ci then thms := thms + 1
      decls := decls.insert ci.name ci
    unless decls.size == data.constants.size do throw (IO.userError s!"duplicate in {name}")
    kernel ← kernel.replay decls
    for ci in data.constants do
      unless (kernel.find? ci.name).isSome do throw (IO.userError s!"missing {ci.name}")
    IO.println s!"PASS {name} {decls.size} {thms}"
