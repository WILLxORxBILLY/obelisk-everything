import Std
namespace Boundary
def E := [22,41,73,134,97,146,148,104]
def U := [230,217,185,118,110,157,155,103]
def parity (a : Nat) := ((a ^^^ (a >>> 1) ^^^ (a >>> 2) ^^^ (a >>> 3) ^^^
   (a >>> 4) ^^^ (a >>> 5) ^^^ (a >>> 6) ^^^ (a >>> 7)) &&& 1)
def mult (x : Nat) (r : List Nat) : Nat :=
  ((x%2)*r[0]!) ^^^ ((x/2%2)*r[1]!) ^^^ ((x/4%2)*r[2]!) ^^^ ((x/8%2)*r[3]!) ^^^
  ((x/16%2)*r[4]!) ^^^ ((x/32%2)*r[5]!) ^^^ ((x/64%2)*r[6]!) ^^^ ((x/128%2)*r[7]!)
def eta (g : List Nat) (a b : Nat) : Nat :=
  let row := (List.range 8).map fun i => 2^i ||| (g[i]! &&& (2^i-1))
  parity (mult a row &&& b)
def hit (g : List Nat) (a b : Nat) := parity (mult a g &&& b)
def good (g : List Nat) : Bool :=
  (eta g 5 64 == 0 && hit g 5 64 == 1 && eta g 69 128 == 0 &&
   eta g 128 69 == 1 && hit g 128 69 == 1 && hit g 3 197 == 0 &&
   eta g 197 197 == 1 && eta g 69 69 == 1 && eta g 128 128 == 1)
theorem signs : (good E && good U) = true := by decide +kernel
def turn (a x : Nat) := x ^^^ (((parity (x &&& a)) ^^^ ((x &&& a) >>> 8)) * a)
def lost (word : List Nat) := ((List.range 9).filter fun i =>
    let x := word.foldl (fun v a => turn a v) (2^i)
    x &&& (x-1) != 0).length
theorem cost : lost [427] = 6 ∧ lost [399,36,399] = 6 ∧
    lost [36,399,36] = 6 ∧ lost [427,427] = 0 := by decide +kernel
-- Clean idle, same continuation, left cancellation. A and B here are the turns.
theorem echo {I O Z : Type} (W : I → O) (V : O → Z) (L : I → Z)
    (A : O → O) (B : I → I) (back : ∀ i, V (W i) = L i)
    (inj : ∀ a b, V a = V b → a = b) :
    (∀ i, V (A (W i)) = L (B i)) ↔ ∀ i, A (W i) = W (B i) := by
  constructor
  · intro h i
    exact inj _ _ ((h i).trans (back (B i)).symm)
  · intro h i
    rw [h, back]
theorem retained {I O : Type} (W : I → O) (L : O → I)
    (back : ∀ x, L (W x) = x) {x y : I} (h : W x = W y) : x = y :=
  (back x).symm.trans ((congrArg L h).trans (back y))
theorem blind {S T : Type} (readout : S → T) (claim : S → Bool) (x y : S)
    (same : readout x = readout y) (diff : claim x ≠ claim y) :
    ¬ ∃ f : T → Bool, ∀ s, f (readout s) = claim s := by
  rintro ⟨f,h⟩
  exact diff ((h x).symm.trans ((congrArg f same).trans (h y)))
#print axioms signs
#print axioms cost
#print axioms echo
#print axioms retained
#print axioms blind
end Boundary
