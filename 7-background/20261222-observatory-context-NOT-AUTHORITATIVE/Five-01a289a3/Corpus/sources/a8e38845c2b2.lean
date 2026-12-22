import Obelisk
namespace Availability

def seed : List Nat := [1,2,4,8,16,32,64,128]
def turn (g : List Nat) (a b : Nat) := g.set b ((g.getD a 0) ^^^ (g.getD b 0))
def fork := turn (turn seed 0 1) 1 2

theorem fork_values : fork = [1,3,7,8,16,32,64,128] := by decide

theorem targets : (8 ∈ fork) ∧ (15 ∉ fork) ∧ (241 ∉ fork) ∧ (246 ∉ fork) := by decide

-- A reversal of target orientation permits either remaining charge as the target.
def enabled (g : List Nat) (actor left right : Nat) :=
  actor ∈ g ∧ (left ∈ g ∨ right ∈ g)
theorem immediate : enabled fork 7 8 15 ∧ ¬ enabled fork 7 241 246 := by
  unfold enabled fork turn seed
  decide

theorem two_available : enabled fork 7 8 15 ∧ enabled fork 7 16 23 := by
  unfold enabled fork turn seed
  decide
#print axioms two_available
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms fork_values
#print axioms immediate
#check Obelisk.One.Axiom.fourth
#check Obelisk.BinarySign.compiled_action
