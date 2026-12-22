-- Copyright 2026 lean-vacuity-guard contributors
-- SPDX-License-Identifier: Apache-2.0
--
-- Walk the imported environment and print one declaration per line:
--   name|kind|typeHash|file
--
-- Invocation (also what `audit --olean-export` runs):
--   lean --run lean/ExportDecls.lean <Module.Name | path/File.lean> ...
--
-- A `.lean` argument is turned into a module name by dropping the suffix and
-- replacing `/` with `.`. Those modules must be on Lean's search path.
-- Tests do not execute this file; they feed fixture exports to the Python
-- checker and use a fake `lean` to check the subprocess contract.

import Lean

open Lean

namespace VacuityExport

def kindOf : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor"
  | .recInfo _ => "recursor"

def moduleOfArg (arg : String) : Name :=
  if arg.endsWith ".lean" then
    let core := (arg.dropSuffix ".lean").replace "/" "."
    core.toName
  else
    arg.toName

def fileOf (env : Environment) (name : Name) : String := Id.run do
  match env.getModuleIdxFor? name with
  | none => return "<none>"
  | some idx =>
    let names := env.header.moduleNames
    let i := idx.toNat
    if h : i < names.size then
      return toString (names[i]'h)
    return "<none>"

def lineOf (env : Environment) (name : Name) (info : ConstantInfo) : String :=
  s!"{name}|{kindOf info}|{info.type.hash}|{fileOf env name}"

end VacuityExport

open VacuityExport

unsafe def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let modules := args.toArray.map moduleOfArg
  if modules.isEmpty then
    IO.eprintln "usage: lean --run ExportDecls.lean <Module.Name | file.lean>..."
    return 2
  let imports := modules.map fun m => { module := m : Import }
  let env ← importModules imports {}
  let lines := env.constants.fold (init := (#[] : Array String)) fun acc name info =>
    if name.isInternal then
      acc
    else
      acc.push (lineOf env name info)
  for line in lines.qsort (· < ·) do
    IO.println line
  return 0
