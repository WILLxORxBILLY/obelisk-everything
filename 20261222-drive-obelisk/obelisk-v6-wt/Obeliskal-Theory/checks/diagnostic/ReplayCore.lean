import Lean.CoreM
import Lean.Replay

open Lean

def localObject (n : Name) : Bool := (`Obelisk).isPrefixOf n || (`ObeliskV6).isPrefixOf n

def emitLine (xs : List String) : IO Unit := do
  let out ← IO.getStdout
  out.putStrLn (String.intercalate "\t" xs)
  out.flush

/-- Replay a topologically ordered sequence of local legacy objects above the
external import base. Record kernel-ineligible entries and prior names explicitly. -/
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let start ← IO.monoMsNow
  let input ← importModules #[{module := `Obelisk}] {}
  let mut roots : NameSet := {}
  let mut objects : Array (Name × ModuleData) := #[]
  let mut n := 0
  let mut t := 0
  for name in input.header.moduleNames, data in input.header.moduleData do
    if !localObject name then continue
    if data.isModule then throw (IO.userError s!"unexpected module-system object {name}")
    for dep in data.imports do
      unless localObject dep.module do roots := roots.insert dep.module
    objects := objects.push (name,data)
    n := n + data.constants.size
    for ci in data.constants do
      if let .thmInfo _ := ci then t := t + 1
  emitLine ["scope", toString objects.size,toString n,toString t,String.intercalate "," (roots.toList.map (·.toString))]
  let base ← importModules (roots.toArray.map fun name => ({module := name} : Import)) {}
  for baseName in base.header.moduleNames do
    if localObject baseName then throw (IO.userError s!"base contains local module {baseName}")
  let mut done : NameSet := {}
  let mut kernel := base.toKernelEnv
  for (name, data) in objects do
    for dep in data.imports do
      if localObject dep.module && !done.contains dep.module then
        throw (IO.userError s!"order mismatch {name} imports {dep.module}")
    let beginObject ← IO.monoMsNow
    let mut decls : Std.HashMap Name ConstantInfo := {}
    let mut thms := 0
    let mut skipped := 0
    let mut existing := 0
    for ci in data.constants do
      if ci.isUnsafe || ci.isPartial then
        skipped := skipped + 1
        if let .thmInfo _ := ci then throw (IO.userError s!"ineligible theorem {ci.name}")
        emitLine ["skipped",name.toString,ci.name.toString]
      else if (kernel.find? ci.name).isSome then
        existing := existing + 1
        emitLine ["prior",name.toString,ci.name.toString]
      if let .thmInfo _ := ci then thms := thms + 1
      decls := decls.insert ci.name ci
    unless decls.size == data.constants.size do throw (IO.userError s!"duplicate key {name}")
    emitLine ["start",name.toString,toString decls.size,toString thms,toString (beginObject-start)]
    kernel ← kernel.replay decls
    for ci in data.constants do
      unless ci.isUnsafe || ci.isPartial do
        unless (kernel.find? ci.name).isSome do throw (IO.userError s!"missing {ci.name}")
    let finish ← IO.monoMsNow
    done := done.insert name
    emitLine ["pass",name.toString,toString decls.size,toString thms,toString skipped,toString existing,
              toString (finish-beginObject),toString (finish-start)]
  unless done.contains `Obelisk do throw (IO.userError "root missing")
  emitLine ["complete", toString objects.size,toString n,toString t,toString ((← IO.monoMsNow)-start)]
