import Std
namespace OrderedRead

-- Given a single hit on y and z, the update sends y to z.
theorem mapPoint (y z : Bool) :
    (y ^^ (y ^^ z)) = z := by
  cases y <;> cases z <;> decide

-- An odd triple cannot share a single right direction.
theorem obstruct (a b c : Bool) (odd : (a ^^ b) = c)
    (ha : a = true) (hb : b = true) (hc : c = true) : False := by
  subst a; subst b; subst c
  contradiction

-- Parity cancellation in projection. Nonzero z is incompatible with
-- the same color on every occurrence of a single odd run.
theorem toggle (left right color : Bool) :
    ((left ^^ color) ^^ (color ^^ right)) = (left ^^ right) := by
  cases left <;> cases right <;> cases color <;> decide

-- If a new question annihilates every previous direction and every
-- newly added direction, the read frame would identify two covectors.
theorem forcedGrowth {X : Type} (F : X → X) (a b : X) (different : a ≠ b)
    (injective : Function.Injective F) (read : F b = a)
    (fixed : F a = a) : False :=
  different (injective (fixed.trans read.symm))

-- A triangular family of evaluations is independent over the binary
-- field. In any nonempty relation, test its largest index.
theorem topWitness (w : Nat → Nat → Bool) (i : Nat)
    (prior : ∀ j, j < i → w i j = false) (diagonal : w i i = true)
    (xs : List Nat) (old : ∀ j ∈ xs, j < i) :
    ((xs.map (w i)).foldr Bool.xor (w i i)) = true := by
  induction xs with
  | nil => exact diagonal
  | cons j rest ih =>
    have h := prior j (old j (by simp))
    have e := ih (by intro x hx; exact old x (by simp [hx]))
    simp [h, e]

-- Dimension count at the next disjoint release interval.
theorem room (n m batches done shown columns restricted : Nat)
    (space : m+1 ≤ n) (remaining : shown + batches ≤ m + done)
    (small : columns < batches) (triangular : done ≤ restricted) :
    1+shown+columns < n+restricted := by omega

theorem budget (turns updates rows columns m batches : Nat)
    (rankCharge : 2*updates ≤ turns)
    (closure : rows+columns ≤ updates)
    (questions : m ≤ rows) (disclosure : batches ≤ columns) :
    2*(m+batches) ≤ turns := by omega

-- A single clock time cannot stab two strictly separated intervals.
theorem disjoint (time firstEnd nextStart : Nat)
    (late : firstEnd < nextStart) (left : time ≤ firstEnd)
    (right : nextStart ≤ time) : False := by omega

#print axioms mapPoint
#print axioms obstruct
#print axioms toggle
#print axioms forcedGrowth
#print axioms topWitness
#print axioms room
#print axioms budget
#print axioms disjoint
end OrderedRead
