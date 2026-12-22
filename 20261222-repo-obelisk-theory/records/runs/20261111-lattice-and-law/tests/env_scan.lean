import Obelisk.FieldReadings
open Lean
def scanModules : List Name := [`Obelisk.DriftDiffusion, `Obelisk.PlaceLattice, `Obelisk.LatticeDynamics, `Obelisk.FieldReadings]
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
