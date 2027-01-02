module
import all Lean.Util.CollectAxioms
public import Lean

open Lean

/-- Read the export table of this exact module, even if another module also
generated a theorem such as an equation lemma under the same name. -/
public meta def obeliskAuditEntries (env : Environment) (i : ModuleIdx) :
    Array (Name × Array Name) :=
  Lean.exportedAxiomsExt.getModuleEntries env i

/-- Re-run Lean's axiom collector from a clean state for one root. Ignore all
cached exports of study modules, preserve exports of external dependencies. -/
public meta def obeliskAuditFresh (env : Environment) (studies : NameSet)
    (decl : Name) : Array Name :=
  let exported := Lean.exportedAxiomsExt.getState (asyncMode := .mainOnly) env
  let lookup := fun e name => if studies.contains name then none else exported.find? e name
  Lean.CollectAxioms.runM (env.setExporting false) do
    Lean.CollectAxioms.collectAndGet lookup decl
