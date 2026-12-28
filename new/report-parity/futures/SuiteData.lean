import Signature

-- Generated from suite.tsv by suite.py.
namespace SuiteData
open Turns Signs
set_option autoImplicit false
structure Test where
  x : G
  y : G
  a : G
  depth : Nat

def checks : List Test := [
  ⟨edge 0 2, edge 1 2, edge 0 1, 0⟩,
  ⟨edge 0 2, edge 1 2, edge 2 3, 0⟩,
  ⟨edge 0 2, edge 1 2, edge 2 4, 0⟩,
  ⟨edge 0 2, edge 1 2, edge 2 5, 0⟩,
  ⟨edge 0 2, edge 2 3, edge 1 3, 0⟩,
  ⟨edge 0 2, edge 2 4, edge 1 4, 0⟩,
  ⟨edge 0 2, edge 2 5, edge 1 5, 0⟩,
  ⟨edge 0 3, edge 1 3, edge 0 1, 0⟩,
  ⟨edge 0 3, edge 1 3, edge 2 3, 0⟩,
  ⟨edge 0 3, edge 1 3, edge 3 4, 0⟩,
  ⟨edge 0 3, edge 1 3, edge 3 5, 0⟩,
  ⟨edge 0 3, edge 3 4, edge 1 4, 0⟩,
  ⟨edge 0 3, edge 3 5, edge 1 5, 0⟩,
  ⟨edge 0 4, edge 1 4, edge 0 1, 0⟩,
  ⟨edge 0 4, edge 1 4, edge 2 4, 0⟩,
  ⟨edge 0 4, edge 1 4, edge 3 4, 0⟩,
  ⟨edge 0 4, edge 1 4, edge 4 5, 0⟩,
  ⟨edge 0 4, edge 4 5, edge 1 5, 0⟩,
  ⟨edge 0 5, edge 1 5, edge 0 1, 0⟩,
  ⟨edge 0 5, edge 1 5, edge 2 5, 0⟩,
  ⟨edge 0 5, edge 1 5, edge 3 5, 0⟩,
  ⟨edge 0 5, edge 1 5, edge 4 5, 0⟩,
  ⟨edge 0 1, edge 0 2, edge 0 3, 1⟩,
  ⟨edge 0 1, edge 0 2, edge 0 4, 1⟩,
  ⟨edge 0 1, edge 0 2, edge 0 5, 1⟩,
  ⟨edge 0 1, edge 0 2, edge 1 2, 1⟩,
  ⟨edge 0 1, edge 0 3, edge 2 3, 1⟩,
  ⟨edge 0 1, edge 0 4, edge 2 4, 1⟩,
  ⟨edge 0 1, edge 0 5, edge 2 5, 1⟩,
  ⟨edge 1 3, edge 2 3, edge 1 2, 1⟩,
  ⟨edge 1 3, edge 2 3, edge 3 4, 1⟩,
  ⟨edge 1 3, edge 2 3, edge 3 5, 1⟩,
  ⟨edge 1 3, edge 3 4, edge 2 4, 1⟩,
  ⟨edge 1 3, edge 3 5, edge 2 5, 1⟩,
  ⟨edge 1 4, edge 2 4, edge 1 2, 1⟩,
  ⟨edge 1 4, edge 2 4, edge 4 5, 1⟩,
  ⟨edge 1 4, edge 4 5, edge 2 5, 1⟩,
  ⟨edge 1 5, edge 2 5, edge 1 2, 1⟩,
  ⟨edge 0 1, edge 0 3, edge 0 4, 2⟩,
  ⟨edge 0 1, edge 0 3, edge 0 5, 2⟩,
  ⟨edge 1 2, edge 2 3, edge 2 4, 2⟩,
  ⟨edge 1 2, edge 2 3, edge 2 5, 2⟩,
  ⟨edge 1 4, edge 3 4, edge 1 3, 2⟩,
  ⟨edge 1 4, edge 3 4, edge 4 5, 2⟩,
  ⟨edge 1 4, edge 4 5, edge 3 5, 2⟩,
  ⟨edge 1 5, edge 3 5, edge 1 3, 2⟩,
  ⟨edge 0 1, edge 0 4, edge 0 5, 3⟩,
  ⟨edge 1 2, edge 2 4, edge 2 5, 3⟩,
  ⟨edge 1 3, edge 3 4, edge 3 5, 3⟩,
  ⟨edge 1 5, edge 4 5, edge 1 4, 3⟩]

theorem size : checks.length = 50 := by decide +kernel
#print axioms size
end SuiteData
