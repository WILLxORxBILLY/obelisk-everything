import Lean.CoreM
import Lean.Replay
open Lean

/-! Replay the local Obelisk and ObeliskV6 declarations into a new kernel
environment importing just the external dependencies. Separate from the
stock command that replays even the dependency libraries from the empty kernel. -/
def owned (n : Name) : Bool :=
  ["Obelisk","ObeliskV6"].contains (n.toString.splitOn ".").head!

unsafe def main : IO Unit := do
  initSearchPath (← findSysroot)
  Lean.withImportModules #[{module := `Obelisk},{module := `ObeliskV6}] {} fun env => do
    let mut needed : NameSet := {}
    let mut files := 0
    let mut entries := 0
    let mut thms := 0
    let mut decls := {}
    for name in env.header.moduleNames, data in env.header.moduleData do
      if !owned name then continue
      files := files + 1
      for m in data.imports do
        unless owned m.module do needed := needed.insert m.module
      for ci in data.constants do
        entries := entries + 1
        if let .thmInfo _ := ci then thms := thms + 1
        decls := decls.insert ci.name ci
    IO.println s!"Objects in the two root closures: {files}. Constant records: {entries}. Theorem records: {thms}."
    let imports := needed.toList.toArray.map fun n => ({module := n} : Import)
    Lean.withImportModules imports {} fun base => do
      for n in base.header.moduleNames do
        if owned n then throw (IO.userError s!"local import in external base {n}")
      IO.println s!"External imports: {imports.size}. No project module in external closure."
      discard <| base.toKernelEnv.replay decls
      IO.println "PASS: project declarations replayed in the Lean kernel"
