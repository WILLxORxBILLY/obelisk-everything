/-! Kernel-checked form of `Dynamics.lean` (framework session, Dec 25): each `#eval` that the kernel can decide
in 10 minutes is followed by a theorem `… = value := by decide +kernel`. No `native_decide`. -/
/-! Chain steps 22–24: dynamics forced through the test. Framework session, Dec 24. -/
-- profiles of 2 other pairs: bits (x1 z1 x2 z2) = bits 0..3 of 0..15
def Bf (a b : Nat) : Bool := (List.range 2).foldl (fun acc i =>
  xor acc (xor (a.testBit (2*i) && b.testBit (2*i+1)) (a.testBit (2*i+1) && b.testBit (2*i)))) false
def turn (a x : Nat) : Nat := if Bf a x then x ^^^ a else x
def asPerm (f : Nat → Nat) : List Nat := (List.range 16).map f
def comp (p q : List Nat) : List Nat := q.map fun i => p[i]!     -- p ∘ q
def closure (gens : List (List Nat)) : Nat :=
  let rec go (fuel : Nat) (seen frontier : List (List Nat)) : Nat :=
    match fuel with
    | 0 => seen.length
    | f + 1 =>
      let new := (frontier.flatMap fun p => gens.map fun g => comp g p).eraseDups.filter (!seen.contains ·)
      if new.isEmpty then seen.length else go f (seen ++ new) new
  let id := List.range 16
  go 64 [id] [id]
def orbits (gens : List (List Nat)) : Nat :=
  let rec grow (fuel : Nat) (o : List Nat) : List Nat :=
    match fuel with
    | 0 => o
    | f + 1 => let o' := (o ++ o.flatMap fun x => gens.map fun g => g[x]!).eraseDups
               if o'.length == o.length then o else grow f o'
  ((List.range 16).map fun x => (grow 20 [x]).mergeSort (· ≤ ·)).eraseDups.length

/-! STEP 22. The dynamics is the group of turns, and it is forced. In one other pair the turns
generate a group of order 6 (Sp(2,2)); in two pairs, 720 (Sp(4,2)): every map that preserves
comparison. Its orbits on profiles are exactly two: zero, and everything else. So the only
quantity every turn conserves is whether there is a distinction at all. -/
def allTurns : List (List Nat) := ((List.range 16).drop 1).map fun a => asPerm (turn a)
def pairTurns : List (List Nat) := [1, 2, 3].map fun a => asPerm (fun x => if x < 4 then turn a x else x)
#eval (closure pairTurns, closure allTurns, orbits allTurns)
-- every turn preserves comparison: B(T x, T y) = B(x, y)
#eval (List.range 16).all fun a => (List.range 16).all fun x => (List.range 16).all fun y => Bf (turn a x) (turn a y) == Bf x y

def dynamics_val_1 :=
   (List.range 16).all fun a => (List.range 16).all fun x => (List.range 16).all fun y => Bf (turn a x) (turn a y) == Bf x y

theorem dynamics_eval_1 : dynamics_val_1 = (true) := by decide +kernel


/-! STEP 23. Charge conservation is forced for exactly the charged actors. A charge is a
quadratic refinement q of B: q(x ⊕ y) = q(x) ⊕ q(y) ⊕ B(x,y). The turn by a conserves q
(q(T_a x) = q(x) for all x) exactly when a = 0 or q(a) = 1. The conserving turns generate the
charge-preserving group: order 72 for the 6-charge form (Arf 0), 120 for the 10-charge form
(Arf 1). Their orbits are the charge levels: zero, uncharged, charged. -/
def q0 (x : Nat) : Bool := xor (x.testBit 0 && x.testBit 1) (x.testBit 2 && x.testBit 3)
def qOf (l : Nat) (x : Nat) : Bool := xor (q0 x) (Bf l x)       -- every refinement is q0 + B(l, ·)
def isRefinement (q : Nat → Bool) : Bool := (List.range 16).all fun x => (List.range 16).all fun y =>
  q (x ^^^ y) == xor (xor (q x) (q y)) (Bf x y)
def conserves (q : Nat → Bool) (a : Nat) : Bool := (List.range 16).all fun x => q (turn a x) == q x
#eval (List.range 16).all fun l => isRefinement (qOf l) &&
  (List.range 16).all fun a => conserves (qOf l) a == (a == 0 || qOf l a)

def dynamics_val_2 :=
   (List.range 16).all fun l => isRefinement (qOf l) &&
  (List.range 16).all fun a => conserves (qOf l) a == (a == 0 || qOf l a)

theorem dynamics_eval_2 : dynamics_val_2 = (true) := by decide +kernel

def charged (l : Nat) : Nat := ((List.range 16).filter (qOf l)).length
def chargeGroup (l : Nat) : List (List Nat) := ((List.range 16).filter (qOf l)).map fun a => asPerm (turn a)
#eval ((List.range 16).map fun l => (charged l, closure (chargeGroup l), orbits (chargeGroup l))).eraseDups

/-! STEP 24. What the turns do not decide: the order. Turns by other actors do not commute;
silent ones do. So the dynamics is a word in the group, and the group does not choose the word. -/
#eval (List.range 16).all fun a => (List.range 16).all fun b =>
  (comp (asPerm (turn a)) (asPerm (turn b)) == comp (asPerm (turn b)) (asPerm (turn a))) == (!Bf a b || a == b)

def dynamics_val_4 :=
   (List.range 16).all fun a => (List.range 16).all fun b =>
  (comp (asPerm (turn a)) (asPerm (turn b)) == comp (asPerm (turn b)) (asPerm (turn a))) == (!Bf a b || a == b)

theorem dynamics_eval_4 : dynamics_val_4 = (true) := by decide +kernel

#print axioms dynamics_eval_1
#print axioms dynamics_eval_2
#print axioms dynamics_eval_4
