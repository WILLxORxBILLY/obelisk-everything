import Lean
import P9_QuadraticBellRigidity
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  if let some idx := env.getModuleIdx? `P9_QuadraticBellRigidity then
    let modData := env.header.moduleData[idx]!
    for name in modData.constNames do
      if let some cinfo := env.find? name then
        if cinfo matches .thmInfo _ then
          if !name.isInternal then
            let axs ← collectAxioms name
            IO.println s!"CHECKED {name} {axs}"
