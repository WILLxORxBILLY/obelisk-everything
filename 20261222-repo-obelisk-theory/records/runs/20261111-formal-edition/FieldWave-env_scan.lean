-- Agent-written (Claude Code, alpha-trion, 2026-11-11), tracker #160. Environment scan of Obelisk.FieldWave
-- used to list every declaration in check/FieldWaveAxioms.lean. Run: lake env lean <this file>.
import Obelisk.FieldWave
open Lean
def scanModules : List Name := [`Obelisk.FieldWave]
#eval show CoreM Unit from do
  let env ← getEnv
  for m in scanModules do
    let some idx := env.header.moduleNames.idxOf? m | throwError "module not found {m}"
    let names := env.header.moduleData[idx]!.constNames
    let sorted := names.qsort (fun a b => a.toString < b.toString)
    IO.println s!"MODULE {m} {names.size}"
    for n in sorted do
      if (privateToUserName? n).isSome || n.isInternal && (n.toString.splitOn "_private").length > 1 then
        IO.println s!"PRIVATE {n}"
      else
        IO.println s!"NAME {n.toString (escape := true)}"
