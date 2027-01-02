abbrev W := Bool × Bool × Nat
def mul (a b : W) : W := (xor a.1 b.1, xor a.2.1 b.2.1, (a.2.2 + b.2.2 + (if a.2.1 && b.1 then 2 else 0)) % 4)
def other (a b : W) : Bool := xor (a.1 && b.2.1) (a.2.1 && b.1)
def j : W := (false, true, 0)
def x : W := (true, false, 0)
def turn (k : Nat) (w : W) : W := if other j w then mul (false, false, k) (mul j w) else w
def fwd := turn 1
def bwd := turn 3
theorem there_and_back : fwd (fwd x) = (true, false, 2) ∧ bwd (fwd x) = x ∧ fwd (fwd (fwd (fwd x))) = x := by decide
#print axioms there_and_back
