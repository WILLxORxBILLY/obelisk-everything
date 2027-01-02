import Init
set_option autoImplicit false
/-!
Section 8 in Lean: which words of one to three F18 turns can make a reading that obeys the
quarter-turn law of `QuarterTurn.lean` (s (i+2) = not s i).

Profiles are 6-bit numbers (three charge planes, GF(2)^6); `B` is the F8 comparison;
`T a x = x + B(a,x) a` is F18.  A word acts right to left.  The 21 words are one representative
per type (comparisons and linear relations of the actors), as in `rooted/Orders.obl`.
Checked by kernel evaluation over all 64 profiles and all 64 readings:
* `orders`: each word's order, with no smaller period (identity check on every profile).
* `no_law`: for the 17 types that are not three independent connected actors, no start x and
  no reading l give a sequence obeying the law.
* `law_made`: each of the 4 connected types (chain or triangle, independent actors) gives a
  start x and a reading l whose sequence obeys the law, and w^4 x = x.
That the 21 types stand for every word of at most three turns, in every dimension, rests on
Witt's theorem and the span argument of section 8 (prose).
-/
namespace Orders

def bit (x i : Nat) : Bool := (x >>> i) % 2 == 1

def B (x y : Nat) : Bool :=
  ((bit x 0 && bit y 1) ^^ (bit x 1 && bit y 0)) ^^
  ((bit x 2 && bit y 3) ^^ (bit x 3 && bit y 2)) ^^
  ((bit x 4 && bit y 5) ^^ (bit x 5 && bit y 4))

def T (a x : Nat) : Nat := if B a x then x ^^^ a else x

def act (w : List Nat) (x : Nat) : Nat := w.foldr (fun a acc => T a acc) x

def pow (w : List Nat) : Nat → Nat → Nat
  | 0, x => x
  | k + 1, x => act w (pow w k x)

def allX : List Nat := List.range 64

def isId (w : List Nat) (k : Nat) : Bool := allX.all fun x => pow w k x == x

def hasOrder (w : List Nat) (k : Nat) : Bool :=
  isId w k && (List.range k).all fun d => d == 0 || k % d != 0 || !(isId w d)

/-- the reading by l along the orbit of x obeys s(i+2) = not s(i) for i < 4 -/
def lawOn (w : List Nat) (x l : Nat) : Bool :=
  (List.range 4).all fun i => B l (pow w (i + 2) x) == !(B l (pow w i x))

def table : List (List Nat × Nat) :=
  [([1],2), ([1,4],2), ([1,1],1), ([1,2],3), ([1,4,16],2), ([1,1,4],2), ([1,1,1],2), ([1,4,1],2),
   ([1,4,4],2), ([1,4,5],2), ([1,4,8],6), ([1,4,2],6), ([1,4,10],4), ([1,1,2],2), ([1,2,4],6),
   ([1,2,5],4), ([1,2,1],2), ([1,2,6],4), ([1,2,2],2), ([1,2,7],4), ([1,2,3],2)]

def connected : List (List Nat) := [[1,4,10], [1,2,5], [1,2,6], [1,2,7]]

theorem orders : table.all (fun p => hasOrder p.1 p.2) = true := by decide +kernel

theorem no_law : (table.filter (fun p => !(connected.contains p.1))).all
    (fun p => allX.all fun x => allX.all fun l => !(lawOn p.1 x l)) = true := by decide +kernel

theorem law_made : connected.all
    (fun w => allX.any fun x => allX.any fun l => lawOn w x l && pow w 4 x == x) = true := by
  decide +kernel

end Orders
#print axioms Orders.orders
#print axioms Orders.no_law
#print axioms Orders.law_made
