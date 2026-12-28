import ChargeRefinements
import Obelisk
import ObeliskV6
import Criterion
import Otherness
import Rules
import Contrast
import Exchanges
import Forest
import Admissible
import Square
import Ten
import TenExamples
import Result
import Fibers
import Cycles
import Born
import Balance
import Closure
import Transport
import Returns
import Named
import Height
import Relative
import Sharp
import Device
import Tail
import TwoSides
import Join
import FormOverlap
import Lean

open Lean
namespace Walk
def side : List String := ["Invariant","TunedDevice","Criterion","Alignment","Population","Erasure","Fan", "Otherness", "Rules", "Contrast", "Exchanges", "Forest", "Admissible", "Square", "Ten", "TenExamples", "Result", "Fibers", "Cycles", "Born", "Balance", "Closure", "Transport", "Returns", "Named","ChargeRefinements","Cohen","Lift","Quantum","RecoveryForcing","Context","Minimal","Pooled","Calibrated","Pairs","Endpoint","Overlap","Height","Relative","Linked","Mix","Sharp","Bound","Device","Tail","FormOverlap","Inevitable","OneSite","TwoSides","Triality","Phase","Join"]
def includeModule (m : Name) := m.getRoot == `Obelisk || m.getRoot == `ObeliskV6 || side.contains m.toString

def classOf : ConstantInfo → String
 | .thmInfo _ => "theorem"
 | .defnInfo _ => "def"
 | .axiomInfo _ => "axiom"
 | .ctorInfo _ => "ctor"
 | .inductInfo _ => "inductive"
 | .opaqueInfo _ => "opaque"
 | .quotInfo _ => "quot"
 | .recInfo _ => "rec"

def neg (e : Expr) : Array String :=
  e.getUsedConstants.filterMap fun n =>
   if [``Not,``Ne,``False,``Bool.not].contains n then some n.toString else none

partial def spine (e : Expr) (acc : Array String := #[]) : Array String × Array String :=
  match e with
  | .forallE _ t b _ => spine b (acc ++ neg t)
  | _ => (acc,neg e)

open Meta in
def assumptions (ci : ConstantInfo) : MetaM Json := do
  forallTelescope ci.type fun xs _ => do
    let mut args := #[]
    let mut body := ci.value? (allowOpaque := true)
    let mut ty := ci.type
    for x in xs, index in [:xs.size] do
      let decl ← x.fvarId!.getDecl
      let mut proofUses := Json.null
      let mut restUses := Json.null
      match body with
      | some (.lam _ _ v _) =>
        proofUses := toJson (v.hasLooseBVar 0)
        body := some v
      | _ => body := none
      match ty with
      | .forallE _ _ t _ =>
        restUses := toJson (t.hasLooseBVar 0)
        ty := t
      | _ => pure ()
      let premise ← isProp decl.type
      let attrs := neg decl.type
      if premise || !attrs.isEmpty then
        args := args.push <| Json.mkObj [("index",toJson index),("instance",toJson decl.binderInfo.isInstImplicit),("arg",toJson decl.userName.toString),("premise",toJson premise),
           ("text",toJson (← ppExpr decl.type).pretty),("proof",proofUses),
           ("negative",toJson attrs),("later",restUses)]
    return Json.arr args

set_option maxRecDepth 8192
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let wall := (← IO.FS.lines "data/live-names.txt").foldl (fun (a : Std.HashSet String) n => a.insert n) {}
  let mut selected : Std.HashSet Name := {}
  for m in env.header.moduleNames do
    if includeModule m then selected := selected.insert m
  let localName := fun (n : Name) =>
    match env.getModuleIdxFor? n with
    | none => false
    | some idx => selected.contains env.header.moduleNames[idx]!
  let out ← IO.FS.Handle.mk "data/kernel.ndjson" .write
  let mut count := 0
  for i in [:env.header.moduleNames.size] do
    let m := env.header.moduleNames[i]!
    unless selected.contains m do continue
    for c in env.header.moduleData[i]!.constants do
      let n := c.name
      let ax ← collectAxioms n
      let loc ← findDeclarationRanges? n
      let line := loc.map (·.selectionRange.pos.line) |>.getD 0
      let stop := loc.map (·.range.endPos.line) |>.getD 0
      let deps := c.getUsedConstantsAsSet.toArray.filter localName
      let t := c.type.getUsedConstants.filter localName
      let (hyp,goal) := spine c.type
      let sig ← if side.contains m.toString && line > 0 && (classOf c == "theorem" || classOf c == "def") then do
                   pure (← Elab.Command.liftTermElabM (Meta.ppExpr c.type)).pretty
                 else pure ""
      let args ← if classOf c == "theorem" && (wall.contains n.toString || (side.contains m.toString && line > 0 && (!n.isInternal || n.toString.startsWith "_private."))) then
                    Elab.Command.liftTermElabM (assumptions c)
                  else pure Json.null
      let obj := Json.mkObj [("module",toJson m.toString),("name",toJson n.toString),
        ("kind",toJson (classOf c)),("line",toJson line),("end",toJson stop),
        ("axioms",toJson (ax.map Name.toString)),("hyp",toJson hyp),("result",toJson goal),
        ("deps",toJson (deps.map Name.toString)),("typeDeps",toJson (t.map Name.toString)),
        ("sig",toJson sig),("args",args)]
      out.putStrLn obj.compress
      count := count + 1
  out.flush
  logInfo m!"{count} constants in {selected.size} modules"
end Walk
