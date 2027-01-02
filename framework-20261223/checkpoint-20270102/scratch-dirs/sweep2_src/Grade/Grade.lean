import Std
namespace Grade
set_option maxHeartbeats 12000000
set_option maxRecDepth 4096
def masks : List Nat := [59,107,110,147,156,181,206,213]
def dual : List Nat := [234,22,137,13,7,85,122,165]
def dot (x y : Nat) : Bool :=
  (List.range 8).foldl (fun a i => a ^^ (x.testBit i && y.testBit i)) false
theorem inverse : (List.range 8).all (fun i => (List.range 8).all fun j =>
    dot masks[i]! dual[j]! == (i == j)) = true := by decide +kernel
theorem unique : ((List.range 256).filter fun x => masks.all (dot x)) = [245] := by decide +kernel
theorem odd {X : Type} (g : X → Bool) (a : X → X → Int)
    (edge : ∀ x y, a x y ≠ 0 → g x ≠ g y) (x y : X) :
    (if g x then -a x y else a x y) + (if g y then -a x y else a x y) = 0 := by
  by_cases h : a x y = 0
  · simp [h]
  · have ne := edge x y h
    cases hx : g x <;> cases hy : g y <;> simp_all <;> omega
#print axioms inverse
#print axioms unique
#print axioms odd
end Grade
