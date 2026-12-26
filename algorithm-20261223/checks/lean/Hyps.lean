import Chain
import Lean
/-! Prints, for each of my theorems, the hypotheses (the assumptions that are propositions) in its statement, as Lean
    elaborates them. This is the supplied structure each result needs. Dec 26, mine. -/
open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  let generated : Name → Bool := fun n => match n with
    | .str _ s => s.startsWith "eq_" || s.startsWith "proof_" || s.startsWith "_" ||
        ["induct", "inj", "injEq", "sizeOf_spec", "brecOn", "below"].contains s
    | _ => true
  let ours : Array Name := env.constants.fold (init := #[]) fun acc n ci =>
    if (`ObeliskChain).isPrefixOf n && !n.isInternal && !generated n &&
      (match ci with | .thmInfo _ => true | _ => false) then acc.push n else acc
  for n in (ours.qsort (fun a b => a.toString < b.toString)).toList do
    let some ci := env.find? n | continue
    let hs ← forallTelescope ci.type fun xs _ => do
      let mut out : Array String := #[]
      for x in xs do
        let t ← inferType x
        if (← isProp t) then
          let s := toString (← ppExpr t)
          out := out.push (s.replace "\n" " ")
      return out
    IO.println s!"{n.replacePrefix `ObeliskChain .anonymous} :: {" ;; ".intercalate hs.toList}"
