import ObeliskV6.Bridges.Games.ThreeCellBoundaries
namespace ExchangeCheck
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
set_option maxRecDepth 14000
set_option maxHeartbeats 8000000

def E := (List.range 64).filter q3
def B (x y : Nat) := xor (xor (q3 x) (q3 y)) (q3 (x ^^^ y))
def ordered := E.flatMap fun x => (E.filter (B x)).map fun y => (x,y)
def lines := ordered.filter fun (x,y) => x < y && y < (x ^^^ y)
def chain := [39,18,38,26,37,50,36]
def chainTest := chain.zipIdx
theorem chain_edges :
    chain.all (fun x => E.contains x) = true ∧
    chainTest.all (fun (x,i) => chainTest.all fun (y,j) =>
      B x y == (i+1 == j || j+1 == i)) = true ∧
    (39 ^^^ 18 : Nat) = 53 ∧ B 39 53 = true ∧ B 18 53 = true := by
  decide +kernel

theorem all_thirds :
    E.length = 28 ∧ ordered.length = 336 ∧ lines.length = 56 ∧
    ordered.all (fun (x,y) =>
      let z := x ^^^ y
      E.contains z && B z x && B z y) = true := by decide +kernel

#print axioms chain_edges
#print axioms all_thirds
end ExchangeCheck
