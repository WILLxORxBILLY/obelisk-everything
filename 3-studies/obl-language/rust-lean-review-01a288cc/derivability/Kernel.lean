import Lean
import Lean.Replay
open Lean

def kind (c : ConstantInfo) : String := match c with
  | .thmInfo _ => "thm"
  | .defnInfo _ => "def"
  | .axiomInfo _ => "axiom"
  | .opaqueInfo _ => "opaque"
  | .inductInfo _ => "induct"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "rec"
  | .quotInfo _ => "quot"

def audit (tag : String) : IO Unit := do
  initSearchPath (← findSysroot)
  let lines ← IO.FS.lines (tag ++ ".modules")
  let mut internal : NameSet := {}
  for l in lines do internal := internal.insert l.toName
  let mut modules : NameSet := {}
  let mut data := #[]
  let mut decls : Std.HashMap Name ConstantInfo := {}
  for l in lines do
    let f ← findOLean l.toName
    let parts ← readModuleDataParts #[f]
    let some (md,_) := parts[0]? | throw <| IO.userError l
    for imp in md.imports do
      unless internal.contains imp.module do modules := modules.insert imp.module
    data := data.push (l,md)
    for ci in md.constants do
      if let some old := decls[ci.name]? then
        if old.type != ci.type then throw <| IO.userError s!"duplicate {ci.name}"
      decls := decls.insert ci.name ci
  IO.println s!"{tag} {lines.size} modules, {decls.size} constants, {modules.size} external roots"
  let roots := modules.toList.toArray.map fun n => ({module := n} : Import)
  IO.FS.writeFile (tag ++ ".external") (String.intercalate "\n" (modules.toList.map toString))
  let env ← importModules roots {} 0
  for l in lines do
    if env.header.moduleNames.contains l.toName then throw <| IO.userError s!"already trusted {l}"
  IO.println "Checking with the Lean kernel"
  let fresh ← env.toKernelEnv.replay decls
  let out ← IO.FS.Handle.mk (tag ++ ".tsv") .write
  let mut checked := 0
  let mut skipped := 0
  let mut coreState : Core.State := {env := Environment.ofKernelEnv fresh}
  for (m,md) in data do
    for ci in md.constants do
      if ci.isUnsafe || ci.isPartial then
        skipped := skipped + 1
        continue
      let some val := fresh.find? ci.name | throw <| IO.userError s!"missing {ci.name}"
      if ci.type != val.type then throw <| IO.userError s!"type mismatch {ci.name}"
      checked := checked + 1
      let mut ax := ""
      if kind ci == "thm" || kind ci == "axiom" then
        let (axs,st) ← (Lean.collectAxioms ci.name : CoreM (Array Name)).toIO
          {fileName := "audit", fileMap := default, maxHeartbeats := 0} coreState
        coreState := st
        ax := String.intercalate "," (axs.toList.map toString)
      let deps := ci.getUsedConstantsAsSet.toList.filter (fun n => decls.contains n)
      let typ := ci.type.getUsedConstants.toList.filter (fun n => decls.contains n)
      let sep (s : List Name) := String.intercalate "|" (s.map toString)
      out.putStrLn s!"{m}\t{ci.name}\t{kind ci}\t{ax}\t{sep deps}\t{sep typ}"
  out.flush
  IO.println s!"KERNEL PASS {checked} checked entries / {skipped} unsafe or partial skipped"

def main (args : List String) : IO Unit := do
  for tag in args do audit tag
