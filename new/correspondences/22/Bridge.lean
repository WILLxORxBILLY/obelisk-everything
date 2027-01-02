import Std
namespace Boundary
def E := [22,41,73,134,97,146,148,104]
def U := [230,217,185,118,110,157,155,103]
def parity (a : Nat) := ((a ^^^ (a >>> 1) ^^^ (a >>> 2) ^^^ (a >>> 3) ^^^
   (a >>> 4) ^^^ (a >>> 5) ^^^ (a >>> 6) ^^^ (a >>> 7)) &&& 1)
def mult (x : Nat) (r : List Nat) : Nat :=
  ((x%2)*r[0]!) ^^^ ((x/2%2)*r[1]!) ^^^ ((x/4%2)*r[2]!) ^^^ ((x/8%2)*r[3]!) ^^^
  ((x/16%2)*r[4]!) ^^^ ((x/32%2)*r[5]!) ^^^ ((x/64%2)*r[6]!) ^^^ ((x/128%2)*r[7]!)
def F := [363,235,366,249,129,144,33,399]
def G := [252,380,249,366,318,303,33,399]
def pop9 (x : Nat) := ((List.range 9).filter fun j => (x >>> j) % 2 == 1).length
def check (f g : List Nat) :=
  ((List.range 8).all fun i => pop9 f[i]! % 4 == 2 &&
    ((List.range 8).all fun j => pop9 (f[i]! &&& f[j]!) % 2 == (g[i]! >>> j) % 2))
set_option maxHeartbeats 4000000
theorem forms : (check F E && check G U) = true := by decide +kernel
def S := [5,48,58,64,104,252,197]
def ends (f : List Nat) := S.map fun a =>
  let x := mult a f
  if pop9 x == 2 then x else 1023 ^^^ x
theorem panel :
    ends F = [5,17,3,33,72,40,596] ∧ ends G = [5,17,3,33,96,40,596] ∧
    mult 3 F = 384 ∧ mult 3 G = 384 := by decide +kernel
def hit (g : List Nat) (a b : Nat) := parity (mult a g &&& b)
theorem one :
  (S.all fun a => S.all fun b =>
    ((hit E a b != hit U a b) == ((a == 64 && b == 104) || (a == 104 && b == 64)))) = true := by
  decide +kernel
def act (g : List Nat) (x a : Nat) := x ^^^ (hit g a x * a)
def longest := [64,252,104,197,48,58,5,104,252,197,48,64,5]
theorem examplePair :
    longest.foldl (act E) 5 = 53 ∧ longest.foldl (act U) 5 = 235 ∧
    longest.reverse.foldl (act E) 53 = 5 ∧ longest.reverse.foldl (act U) 235 = 5 := by
  decide +kernel
-- Formal algebraic split  in the ordinary endomorphism case.
theorem split {X : Type} (f : X → X) (h : ∀ x, f (f x) = f x) :
    ∃ r : X → {x // f x = x}, (∀ x, (r x).val = f x) ∧
      ∀ y : {x // f x = x}, r y.val = y := by
  exact ⟨fun x => ⟨f x,h x⟩,fun _ => rfl,fun y => Subtype.ext y.property⟩
#print axioms forms
#print axioms panel
#print axioms one
#print axioms examplePair
#print axioms split
end Boundary
