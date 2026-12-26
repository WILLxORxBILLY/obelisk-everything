import Chain
import Lean
/-! Reads the proof terms of `Chain.lean` (compiled to a module) and prints, for each of my theorems, the other
    theorems of mine its proof uses directly. Lemmas that Lean generates itself (equations, injectivity, sizes) are left
    out; the axioms of the `Comparison` structure stay in, as roots. Dec 26, mine. -/
open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  let generated : Name → Bool := fun n => match n with
    | .str _ s => s.startsWith "eq_" || s.startsWith "proof_" || s.startsWith "_" ||
        ["induct", "inj", "injEq", "sizeOf_spec", "brecOn", "below"].contains s
    | _ => true
  let ours : Array Name := env.constants.fold (init := #[]) fun acc n ci =>
    if (`ObeliskChain).isPrefixOf n && !n.isInternal && !generated n &&
      (match ci with | .thmInfo _ => true | _ => false) then acc.push n else acc
  IO.println s!"{ours.size} theorems"
  for n in (ours.qsort (fun a b => a.toString < b.toString)).toList do
    let some ci := env.find? n | continue
    let used := (ci.value?.map Expr.getUsedConstants).getD #[]
    let deps := (used.filter (fun m => ours.contains m && m != n)).qsort (fun a b => a.toString < b.toString)
    IO.println s!"{n.replacePrefix `ObeliskChain .anonymous} <- {(deps.map (·.replacePrefix `ObeliskChain .anonymous)).toList}"
