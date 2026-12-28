/-! Chain steps 29–34: language and identity forced through the test. Framework session, Dec 24. -/
-- A column on N cases is an N-bit mask. Closure of a set of columns under XOR and/or AND.
def closeUnder (N : Nat) (useX useA : Bool) (gens : List Nat) : List Nat :=
  let rec go (fuel : Nat) (s : List Nat) : List Nat :=
    match fuel with
    | 0 => s
    | f + 1 =>
      let new := (s.flatMap fun a => s.flatMap fun b =>
        (if useX then [a ^^^ b] else []) ++ (if useA then [a &&& b] else [])).eraseDups.filter (!s.contains ·)
      if new.isEmpty then s else go f (s ++ new).eraseDups
  go 64 gens.eraseDups
def inputs (n : Nat) : List Nat :=   -- input column i over the 2^n cases
  (List.range n).map fun i => (List.range (2^n)).foldl (fun m c => if c.testBit i then m ||| (1 <<< c) else m) 0
def ones (N : Nat) : Nat := 2^N - 1

/-! STEP 29. What D7's grammar can say. q ::= input | other(q,q) | change(q,q).
other alone: the linear functions (2^n). other and change: exactly the functions that are 0 on the
all-zero case, 2^(2^n − 1) of them: self-silence (other(q,q) = 0) at the level of the language.
Add the constant (step 2) and every function is expressible. -/
#eval [2, 3].map fun n =>
  let N := 2^n
  ((closeUnder N true false (inputs n)).length,
   (closeUnder N true true (inputs n)).length,
   (closeUnder N true true (inputs n)).all (fun f => !f.testBit 0),
   (closeUnder N true true (ones N :: inputs n)).length)

/-! STEP 30. Meaning is derivation (F17, in full on finite banks). On a bank of N cases, a record is
a list of columns R and a question is a column q. covers(R, q) — q is a function of R — holds
exactly when q is derivable from R's columns and the constant by other and change.
Checked for every R of two columns and every q on 4 cases, and on 8 cases with one column.
Without the constant it fails exactly when q is 1 somewhere R is all 0. -/
def covers (N : Nat) (R : List Nat) (q : Nat) : Bool :=
  (List.range N).all fun x => (List.range N).all fun y =>
    !(R.all fun c => c.testBit x == c.testBit y) || q.testBit x == q.testBit y
def derives (N : Nat) (withOne : Bool) (R : List Nat) (q : Nat) : Bool :=
  (closeUnder N true true ((if withOne then [ones N] else []) ++ R ++ [0])).contains q
def silentBad (N : Nat) (R : List Nat) (q : Nat) : Bool :=   -- q = 1 on a case where every column is 0
  (List.range N).any fun x => q.testBit x && R.all fun c => !c.testBit x
#eval (List.range 16).all fun a => (List.range 16).all fun b => (List.range 16).all fun q =>
  covers 4 [a, b] q == derives 4 true [a, b] q &&
  (derives 4 false [a, b] q == (covers 4 [a, b] q && !silentBad 4 [a, b] q))
#eval (List.range 256).all fun a => ((List.range 256).filter (· % 7 == 0)).all fun q =>
  covers 8 [a] q == derives 8 true [a] q

/-! STEP 31. Identity is recovery of the name. Ports i ≠ j have equal comparison rows exactly
when they are silent to each other and swapping them is a symmetry of D. So a name is
recoverable from comparisons exactly when no such swap exists. All graphs on 4 and 5 nodes. -/
def adj (n : Nat) (G : Nat) (i j : Nat) : Bool :=     -- G encodes the edges i<j in order
  if i == j then false else
  let (a, b) := if i < j then (i, j) else (j, i)
  let idx := ((List.range n).filter (· < a)).foldl (fun s k => s + (n - 1 - k)) 0 + (b - a - 1)
  G.testBit idx
def row (n G i : Nat) : List Bool := (List.range n).map (adj n G i)
def swapAut (n G i j : Nat) : Bool :=
  let sw := fun k => if k == i then j else if k == j then i else k
  (List.range n).all fun a => (List.range n).all fun b => adj n G (sw a) (sw b) == adj n G a b
#eval [4, 5].map fun n => (List.range (2^(n*(n-1)/2))).all fun G =>
  (List.range n).all fun i => (List.range n).all fun j => i == j ||
    (row n G i == row n G j) == (!adj n G i j && swapAut n G i j)

/-! STEP 32. Two remain two. A turn keeps the comparison of actor and partner, and never merges
two distinct nonzero profiles: B(a, T_a x) = B(a, x), T_a a = a, and T_a x ∉ {0, a} for x ∉ {0, a}. -/
def Bf (a b : Nat) : Bool := (List.range 2).foldl (fun acc i =>
  xor acc (xor (a.testBit (2*i) && b.testBit (2*i+1)) (a.testBit (2*i+1) && b.testBit (2*i)))) false
def turn (a x : Nat) : Nat := if Bf a x then x ^^^ a else x
#eval ((List.range 16).drop 1).all fun a => (turn a a == a) && (List.range 16).all fun x =>
  Bf a (turn a x) == Bf a x && (x == 0 || x == a || (turn a x != 0 && turn a x != a))

/-! STEP 33. Sovereignty. An expression's own turns reach at most one other value of a partner:
{x, x ⊕ B(a,x)·a}. It fixes itself. To move a partner to an arbitrary profile needs other actors. -/
def reachBy (acts : List Nat) (x : Nat) : List Nat :=
  let rec go (fuel : Nat) (s : List Nat) : List Nat :=
    match fuel with
    | 0 => s
    | f + 1 => let s' := (s ++ s.flatMap fun y => acts.map (turn · y)).eraseDups
               if s'.length == s.length then s else go f s'
  go 20 [x]
#eval (((List.range 16).drop 1).all fun a => (List.range 16).all fun x => (reachBy [a] x).length ≤ 2,
       ((List.range 16).drop 1).all fun x => (reachBy ((List.range 16).drop 1) x).length == 15)

/-! STEP 34. Addressability cannot be certified locally. Colour refinement (every node repeatedly
reads the multiset of its neighbours' colours) is the most any local operation can learn.
On the 6-cycle and on two disjoint triangles it gives every node the same colour: no local
procedure can tell a node which of the two organizations it is in. -/
def refine (n : Nat) (nbrs : Nat → List Nat) : List Nat :=
  let rec go (fuel : Nat) (col : List Nat) : List Nat :=
    match fuel with
    | 0 => col
    | f + 1 =>
      let sig := (List.range n).map fun v => (col[v]!, ((nbrs v).map (col[·]!)).mergeSort (· ≤ ·))
      let keys := sig.eraseDups
      let col' := sig.map fun s => keys.findIdx (· == s)
      if keys.length == col.eraseDups.length then col else go f col'
  go 10 (List.replicate n 0)
def c6 (v : Nat) : List Nat := [(v + 1) % 6, (v + 5) % 6]
def twoK3 (v : Nat) : List Nat := let b := (v / 3) * 3; [b + (v + 1) % 3, b + (v + 2) % 3]
#eval (refine 6 c6, refine 6 twoK3)
