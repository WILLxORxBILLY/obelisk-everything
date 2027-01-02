import Mathlib
import Lean.Elab.Frontend
open Lean Elab Command in
run_cmd do
  let base ← getEnv
  let opts := ((← getOptions).setBool `Elab.async false).set `maxHeartbeats (1000000 : Nat)
  let input ← IO.FS.Handle.mk "queue" .read
  let out ← IO.FS.Handle.mk "report" .write
  repeat
    let path ← input.getLine
    if path.isEmpty then break
    out.putStrLn ("@F " ++ path.trimAscii.toString)
    out.flush
    let src ← IO.FS.readFile path.trimAscii.toString
    let (env, msgs) ← Lean.Elab.process src base opts (some "Case.lean")
    if !msgs.hasErrors then
      withEnv env do
        for (n, ci) in env.constants.map₂.toList do
          if let .thmInfo _ := ci then
            let ax ← Lean.collectAxioms n
            let used := ci.getUsedConstantsAsSet.toList.filter (fun k => env.constants.map₂.contains k)
            out.putStrLn ("@P " ++ (toJson (toString n, toString ci.type, ax.map toString, used.map toString)).compress)
    else
      for msg in msgs.toList do
        if msg.severity == .error then
          out.putStrLn s!"@E {msg.pos.line} {(← msg.data.toString).take 110}"
          break
    out.putStrLn "@DONE"
    out.flush
