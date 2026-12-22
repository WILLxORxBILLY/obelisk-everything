import ObeliskV6.Bridges.Games.ThreeCellBoundaries
namespace Eleven
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
set_option maxRecDepth 14000
set_option maxHeartbeats 8000000

def B (x y : Nat) := xor (xor (q3 x) (q3 y)) (q3 (x ^^^ y))
def T (d t : Nat) := if B t d then t ^^^ d else t
def path := [39,9,19,13,1,41,19,63,1,9,53,39]
def steps := path.zip path.tail
def dirs := steps.map (fun (x,y) => x ^^^ y)
def transport (xs : List Nat) (u : Nat) := xs.foldl (fun p d => T d p) u
def internalParity : List Nat → Bool
  | [] => false
  | d::ds => xor (ds.foldl (fun b u => xor b (B d u)) false) (internalParity ds)
theorem closed :
    steps.length = 11 ∧ path.head? = path.getLast? ∧
    steps.all (fun (x,y) => B x y) = true ∧
    path.all (fun u => q3 u || u == 1) = true ∧
    q3 1 = false ∧ q3 39 = true ∧ q3 38 = true ∧
    (39 ^^^ 38 : Nat) = 1 ∧ B 39 38 = false ∧
    (List.range 64).all (fun t => transport dirs t == t) = true ∧
    dirs.foldl (fun p d => p ^^^ d) 0 = 0 ∧
    internalParity dirs = true := by decide +kernel

#print axioms closed
end Eleven
