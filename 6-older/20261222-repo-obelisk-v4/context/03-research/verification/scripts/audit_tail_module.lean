open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut total := 0
  let mut thms := 0
  let mut free := 0
  let mut bad := 0
  let mut used : Array Name := #[]
  -- `map₂` holds exactly the constants declared in this file (nothing imported).
  for (n, ci) in env.constants.map₂.toList do
    if !n.isInternal then
      total := total + 1
      let ax ← Lean.collectAxioms n
      if ci matches .thmInfo _ then
        thms := thms + 1
        if ax.isEmpty then free := free + 1
      for a in ax do
        if !used.contains a then used := used.push a
      if ax.any fun a => a != ``propext then
        bad := bad + 1
        logInfo m!"BAD {n} {ax}"
  logInfo m!"constants {total}; theorems {thms}; axiom-free theorems {free}; bad {bad}; axioms used anywhere: {used}"
