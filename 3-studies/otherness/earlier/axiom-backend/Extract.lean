import Lean

/- Offline reader for the checked project. No change to any theorem or environment.
   Stop at the next guarded declaration. Inline intermediate project helpers,
   including generated recursors, via their types and values. -/
open Lean Meta

def localModule (env : Environment) (n : Name) : Option Name := do
  let idx ← env.getModuleIdxFor? n
  let m := env.header.moduleNames[idx.toNat]!
  guard (m.getRoot == `Obelisk || m.getRoot == `ObeliskV6)
  return m

def namesJSON (s : NameSet) : Json := toJson ((s.toList.map Name.toString).toArray.qsort (· < ·))

partial def nearest (env : Environment) (keep : NameSet) (todo : List Name)
    (seen found : NameSet) : NameSet := Id.run do
  let n :: more := todo | return found
  if seen.contains n then return nearest env keep more seen found
  let seen := seen.insert n
  if keep.contains n then return nearest env keep more seen (found.insert n)
  if (localModule env n).isNone then return nearest env keep more seen found
  let some c := env.find? n | return nearest env keep more seen found
  let deps := c.getUsedConstantsAsSet.toList
  return nearest env keep (deps ++ more) seen found

def inspectBinders (ci : ConstantInfo) : MetaM Json := do
  forallTelescope ci.type fun xs _ => do
    let mut out := #[]
    let mut body := ci.value? (allowOpaque := true)
    for x in xs do
      let decl ← x.fvarId!.getDecl
      let ty := decl.type
      let kind ← if decl.binderInfo.isInstImplicit then pure "instance"
        else if ← isProp ty then pure "premise"
        else if ty.isSort then pure "sort" else pure "data"
      let mut used := Json.null
      match body with
      | some (.lam _ _ b _) =>
        used := toJson (b.hasLooseBVar 0)
        body := some b
      | _ => body := none
      out := out.push (Json.mkObj [("name", toJson decl.userName.toString),
        ("kind", toJson kind), ("type", toJson (← ppExpr ty).pretty),
        ("occursUnderLambda", used)])
    return Json.arr out

def emitAll (env : Environment) (ids : Array String) : CoreM Unit := do
  let keep := ids.foldl (fun (s : NameSet) id => s.insert id.toName) {}
  let mut sameType : Std.HashMap Expr String := {}
  for id in ids do
    let n := id.toName
    let some ci := env.find? n | throwError "missing {id}"
    let some m := localModule env n | throwError "foreign {id}"
    let mut typeRefs := ci.type.getUsedConstants.toList
    if let .inductInfo t := ci then
      for ctor in t.ctors do
        if let some c := env.find? ctor then typeRefs := c.type.getUsedConstants.toList ++ typeRefs
    let ty := nearest env keep typeRefs (({} : NameSet).insert n) {}
    let body := ci.value? (allowOpaque := true)
    let vs := nearest env keep ((body.map (·.getUsedConstants.toList)).getD []) (({} : NameSet).insert n) {}
    let line := (declRangeExt.find? env n).map (·.range.pos.line)
    let mut data := [("id", toJson id), ("module", toJson m.toString), ("line", toJson line),
      ("typeDeps", namesJSON ty), ("bodyDeps", namesJSON vs),
      ("axioms", toJson ((← collectAxioms n).map Name.toString))]
    if let .thmInfo _ := ci then
      if body.isNone then throwError "missing proof for {id}"
      let args ← (inspectBinders ci).run'
      let key := ci.type
      let representative := sameType.getD key id
      sameType := sameType.insert key representative
      data := ("binders",args) :: ("typeRepresentative",toJson representative) :: data
    IO.println (Json.mkObj data).compress

unsafe def main (args : List String) : IO Unit := do
  let [input] := args | throw (IO.userError "pass the list of guarded names")
  let ids := (← IO.FS.lines input).filter (· != "")
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let env ← importModules #[`Obelisk, `ObeliskV6] {} (loadExts := true)
  let ctx : Core.Context := {
      fileName := "audit", fileMap := FileMap.ofString "", maxHeartbeats := 0,
      options := ({} : Options).set `pp.maxSteps (100000 : Nat) }
  let state : Core.State := { env }
  match ← ((emitAll env ids).run ctx state).toBaseIO with
  | .ok _ => pure ()
  | .error e => throw (IO.userError (← e.toMessageData.toString))
