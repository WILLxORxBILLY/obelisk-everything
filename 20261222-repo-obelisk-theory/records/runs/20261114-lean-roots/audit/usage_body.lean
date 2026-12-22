
open Lean

namespace Obelisk.UsageScan

def modOf (env : Environment) (c : Name) : Option Name :=
  (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!

def directDeps (env : Environment) (c : Name) : Array Name :=
  match env.find? c with
  | none => #[]
  | some ci =>
    let v := match ci with
      | .thmInfo v => v.value.getUsedConstants
      | .defnInfo v => v.value.getUsedConstants
      | .opaqueInfo v => v.value.getUsedConstants
      | _ => #[]
    ci.type.getUsedConstants ++ v

def isAux (n : Name) : Bool :=
  n.components.any fun c => match c with
    | .str _ s => s.startsWith "_proof_" || s.startsWith "_simp_" || s.startsWith "_auxLemma"
    | _ => false

#eval show CoreM Unit from do
  let env ← getEnv
  for idx in [0:env.header.moduleNames.size] do
    let m := env.header.moduleNames[idx]!
    if !(`Obelisk).isPrefixOf m then continue
    let names := env.header.moduleData[idx]!.constNames
    let mut seen : NameSet := {}
    let mut used : NameSet := {}
    let mut stack : Array Name := names
    while !stack.isEmpty do
      let c := stack.back!
      stack := stack.pop
      if seen.contains c then continue
      seen := seen.insert c
      match modOf env c with
      | some cm =>
        if (`Obelisk).isPrefixOf cm then
          if cm != m && !isAux c then used := used.insert cm
          for d in directDeps env c do
            if !seen.contains d then stack := stack.push d
      | none => pure ()
    let usedList := used.toList.map toString |>.toArray.qsort (· < ·)
    IO.println s!"USES {m} : {String.intercalate " " usedList.toList}"

end Obelisk.UsageScan
