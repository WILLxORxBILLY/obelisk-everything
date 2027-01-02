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
-- every turn preserves comparison: B(T x, T y) = B(x, y)
def dynamics_val_1 :=
   (List.range 16).all fun a => (List.range 16).all fun x => (List.range 16).all fun y => Bf (turn a x) (turn a y) == Bf x y

theorem dynamics_eval_1 : dynamics_val_1 = (true) := by decide +kernel
