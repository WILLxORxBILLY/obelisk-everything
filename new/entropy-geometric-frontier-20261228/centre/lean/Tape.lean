import Cycle
namespace C42
set_option maxHeartbeats 3500000
set_option maxRecDepth 4000
open Finset
def tape : ℕ := 600564776509527625224841799245054289534612492922208589835546435675925182633332270186275938582967998492386565468769185218880912951386551238242716023971295
def bit (i : Fin (2^9)) : Bool := tape / 2^i.val % 2 == 0
def census (a : ℕ) (b : Bool) :=
  (univ.filter (fun i : Fin (2^9) => residue 9 i = a ∧ bit i = b)).card

theorem totals :
    census 0 true = 118 ∧ census 0 false = 138 ∧
    census 1 true = 138 ∧ census 1 false = 118 := by
  decide +kernel

end C42

#print axioms C42.totals
