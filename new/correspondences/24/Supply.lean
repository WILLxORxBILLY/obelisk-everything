import Std
namespace Supply
-- The hidden endomorphisms are the powers on one answer block.
theorem balanced {M : Type} (A B : M → M) :
    (∀ m, B (A m) = A (B m)) ↔
    (fun m => B (A m)) = (fun m => A (B m)) := by
  constructor
  · exact fun h => funext h
  · exact fun h m => congrFun h m

-- Exact count after choosing pivots on the kernel.
theorem shortening (sumW sumD e w d calls : Nat)
    (weight : sumW = w + 2*e) (constraints : sumD ≤ d + e)
    (localBound : sumW ≤ 2*sumD + 2*calls) :
    w ≤ 2*d + 2*calls := by omega
-- Complementary transversals control the extra shortened words.
theorem converse (m t c d b extra alt cost remaining : Nat)
    (enough : d ≤ b) (order : alt ≤ d)
    (complement : extra+t ≤ c+alt)
    (weight : cost+b ≤ m+d+extra)
    (discard : remaining+c+b ≤ cost+t) :
    remaining ≤ m := by omega

theorem localEight (w d : Nat) (len : w ≤ 8)
    (small : 0 < w → 4 ≤ w ∧ 1 ≤ d)
    (five : w = 5 → 2 ≤ d) (short : w ≤ 4 + d) :
    w ≤ 2*d+2 := by omega

theorem uniformCap (q m : Nat) (i : Nat) (overlap : 2*q ≤ 15+i)
    (bill : 4*q + 2*(i-10) + 2*(i-12) ≤ 2*m) :
    2*q + (2*q-25) + (2*q-27) ≤ m := by omega

theorem tree (a b c : Bool) :
    ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem twin (a b c : Bool) :
    (a ^^ b, b ^^ c) = ((!a) ^^ (!b), (!b) ^^ (!c)) ∧ a ≠ !a := by
  cases a <;> cases b <;> cases c <;> decide

theorem ambiguity {X Y : Type} (f : X → Y) (t : X → Bool) {x y : X}
    (hf : f x = f y) (ht : t x ≠ t y) :
    ¬ ∃ g : Y → Bool, ∀ a, g (f a) = t a := by
  rintro ⟨g,h⟩
  exact ht ((h x).symm.trans ((congrArg g hf).trans (h y)))
#print axioms balanced
#print axioms shortening
#print axioms converse
#print axioms localEight
#print axioms uniformCap
#print axioms tree
#print axioms twin
#print axioms ambiguity
end Supply
