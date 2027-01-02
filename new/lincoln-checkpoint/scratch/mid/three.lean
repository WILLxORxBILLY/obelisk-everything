/- three cases 0, 1, 2. q = false asks "is it 0?", q = true asks "is it 1?". A is sure of case 0, so it forces both. As yes/no tables 100 and 010 they are independent, also up to turning an answer over: rank 2.
   But whoever shares case 0 with A and forces the first question has only case 0 left, and so forces the second. So the labels "send the first" and "stop" are enough: 2, and not rank + 1 = 3. -/
def ask (q : Bool) (x : Fin 3) : Bool := if q then x == 1 else x == 0
def forces (B : Fin 3 → Bool) (q : Bool) : Bool := [true, false].any fun v => [0, 1, 2].all fun x => !B x || ask q x == v
theorem two_labels_do : ∀ b1 b2 : Bool, let B : Fin 3 → Bool := fun x => if x = 0 then true else if x = 1 then b1 else b2
    (forces B false = false) ∨ (forces B false = true ∧ forces B true = true) := by decide
theorem one_does_not : (forces (fun x => x == 0) false = true) ∧ ∃ b1 b2 : Bool, forces (fun x => if x = 0 then true else if x = 1 then b1 else b2) false = false := by decide
#print axioms two_labels_do
#print axioms one_does_not
