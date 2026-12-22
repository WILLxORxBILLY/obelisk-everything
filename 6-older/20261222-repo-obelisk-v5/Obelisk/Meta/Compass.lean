import Lean
import Obelisk

/-!
# Compass

Reads the compiled `Obelisk` library and prints one JSON line per constant declared in it:
its kind, its module, the axioms its proof rests on, the Obelisk constants its statement or body
mentions directly (`uses`), its elaborated signature, and its *statement cone*: the Obelisk
definitions that fix what the statement means. The cone follows a theorem's statement only,
and follows definitions through their bodies. Source declarations also carry Lean's positions.
The `typeTree` of each source theorem is the input to its independent statement pin.

`lake exe compass` exits with status 1 if any constant rests on an axiom other than `propext`,
`Classical.choice` and `Quot.sound`. A `sorry` appears as `sorryAx` and fails it.

The axiom walk is written out here (every constant reachable through types and bodies) so that it
does not depend on data cached in the compiled files.
-/
open Lean

namespace Obelisk.Compass

def allowedAxioms : List Name := [``propext, ``Classical.choice, ``Quot.sound]

def moduleOf (env : Environment) (n : Name) : Option Name :=
  (env.getModuleIdxFor? n).bind fun i => env.header.moduleNames[i.toNat]?

def isOurs (env : Environment) (n : Name) : Bool :=
  match moduleOf env n with
  | some m => m.getRoot == `Obelisk
  | none => false

def kindOf : ConstantInfo → String
  | .thmInfo _ => "theorem"
  | .defnInfo _ => "def"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .axiomInfo _ => "axiom"
  | .opaqueInfo _ => "opaque"
  | _ => "other"

/-- Constants a declaration mentions: in its statement, and in its body when `body` is set. -/
def refs (ci : ConstantInfo) (body : Bool) : Array Name :=
  let fromType := ci.type.getUsedConstants
  let fromBody := if body then
      match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstants
      | none => #[]
    else #[]
  let fromCtors := match ci with
    | .inductInfo v => v.ctors.toArray
    | _ => #[]
  fromType ++ fromBody ++ fromCtors

/-- Every axiom reachable from `root` through statements and bodies. -/
def axiomsOf (env : Environment) (root : Name) : Array Name := Id.run do
  let mut seen : NameSet := {}
  let mut stack : Array Name := #[root]
  let mut found : Array Name := #[]
  while !stack.isEmpty do
    let n := stack.back!
    stack := stack.pop
    if seen.contains n then continue
    seen := seen.insert n
    if let some ci := env.find? n then
      if ci matches .axiomInfo _ then found := found.push n
      for c in refs ci true do
        if !seen.contains c then stack := stack.push c
  return found.qsort Name.lt

/-- The Obelisk constants that fix the meaning of `root`'s statement. -/
def coneOf (env : Environment) (root : Name) : Array Name := Id.run do
  let some rootInfo := env.find? root | return #[]
  let mut seen : NameSet := {}
  let mut stack : Array Name := refs rootInfo (!(rootInfo matches .thmInfo _))
  let mut found : Array Name := #[]
  while !stack.isEmpty do
    let n := stack.back!
    stack := stack.pop
    if n == root || seen.contains n || !isOurs env n then continue
    seen := seen.insert n
    found := found.push n
    if let some ci := env.find? n then
      for c in refs ci (!(ci matches .thmInfo _)) do
        if !seen.contains c then stack := stack.push c
  return found.qsort Name.lt

/-- Encode kernel names structurally, distinguishing string and numeric components. -/
private def nameParts : Name → List Json
  | .anonymous => []
  | .str p s => toJson s :: nameParts p
  | .num p n => toJson n :: nameParts p

private def levelTree (params : List Name) : Level → Json
  | .zero => "zero"
  | .succ u => .arr #["succ", levelTree params u]
  | .max u v => .arr #["max", levelTree params u, levelTree params v]
  | .imax u v => .arr #["imax", levelTree params u, levelTree params v]
  | .param n => .arr #["param", toJson (params.idxOf n)]
  | .mvar m => .arr #["mvar", toJson (nameParts m.name)]

/-- All arguments, binder modes, universe arguments and projection indices survive.
Bound variables already use de Bruijn indices. Binder spellings and pretty-printer hints
do not affect the statement. The expression is closed in a compiled declaration. -/
def typeTree (params : List Name) : Expr → Json
  | .bvar i => .arr #["bound", toJson i]
  | .fvar f => .arr #["free", toJson (nameParts f.name)]
  | .mvar m => .arr #["meta", toJson (nameParts m.name)]
  | .sort u => .arr #["sort", levelTree params u]
  | .const n us => .arr #["const", toJson (nameParts n), toJson (us.map (levelTree params))]
  | .app f a => .arr #["app", typeTree params f, typeTree params a]
  | .lam _ t b i => .arr #["lambda", toJson i.ctorIdx, typeTree params t, typeTree params b]
  | .forallE _ t b i => .arr #["forall", toJson i.ctorIdx, typeTree params t, typeTree params b]
  | .letE _ t v b d => .arr #["let", toJson d, typeTree params t, typeTree params v, typeTree params b]
  | .lit (.natVal v) => .arr #["nat", toJson v]
  | .lit (.strVal v) => .arr #["string", toJson v]
  | .mdata _ e => typeTree params e
  | .proj n i e => .arr #["proj", toJson (nameParts n), toJson i, typeTree params e]

private def positions (r : DeclarationRange) : Json :=
  toJson #[r.pos.line, r.pos.column, r.endPos.line, r.endPos.column]

def statementTree (ci : ConstantInfo) : Json :=
  .arr #[toJson ci.levelParams.length, typeTree ci.levelParams ci.type]

/-- A declaration has its own source command when Lean recorded both a command range and
a distinct selection (usually the declared identifier). Projections may point into the
command for their parent structure. Derived helpers commonly point at a single token. -/
def declarationRow (n : Name) (ci : ConstantInfo) (ax : Array Name) : MetaM Json := do
  let env ← getEnv
  let mod := (moduleOf env n).getD env.mainModule
  let row := Json.mkObj [("name", toJson n), ("kind", toJson (kindOf ci)),
    ("module", toJson mod), ("axioms", toJson ax), ("cone", toJson (coneOf env n)),
    ("uses", toJson ((refs ci true).filter (isOurs env)))]
  let sig ← PrettyPrinter.ppSignature n
  let row := row.setObjVal! "signature" (toJson sig.fmt.pretty)
  let some ranges ← findDeclarationRangesCore? n | return row
  if ranges.range == ranges.selectionRange || (← isProjectionFn n) then return row
  let kind := if isClass env n then "class" else if isStructure env n then "structure"
    else if Meta.isInstanceCore env n then "instance" else kindOf ci
  let row := row.mergeObj <| Json.mkObj [("sourceKind", toJson kind),
    ("sourceRange", positions ranges.range), ("selectionRange", positions ranges.selectionRange)]
  return if ci matches .thmInfo _ then row.setObjVal! "typeTree" (statementTree ci) else row

end Obelisk.Compass

open Obelisk.Compass in
unsafe def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let env ← importModules #[{ module := `Obelisk }] {} (loadExts := true)
  let ours := env.constants.fold (init := #[]) fun acc n ci =>
    if isOurs env n then acc.push (n, ci) else acc
  let ctx : Core.Context := { fileName := "<compass>", fileMap := default }
  let mut bad := 0
  for (n, ci) in ours.qsort (fun a b => Name.lt a.1 b.1) do
    let ax := axiomsOf env n
    if ax.any (fun a => !allowedAxioms.contains a) then bad := bad + 1
    let row ← (declarationRow n ci ax).run'.toIO' ctx { env }
    IO.println row.compress
  if bad > 0 then
    IO.eprintln s!"compass: {bad} constant(s) rest on an axiom outside the allowed three"
    return 1
  return 0
