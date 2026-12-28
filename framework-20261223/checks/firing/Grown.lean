import Init
set_option autoImplicit false
/-!
Section 15b: after the forced record bit is read as a comparison with a new anchor W (D1, F3, F2),
the comparison on the items u, v, t, W (t the trace of performing u against v) has the Gram
matrix below.  Checked by kernel evaluation over all 16 meanings:
* `nondegenerate`: every nonzero meaning compares positively with some meaning (two charge planes);
* `quarter_turn_from_witness`: the word of turns by u, v, t (right to left) returns every
  meaning after four steps, and the reading by W along the orbit of u is 0, 1, 1, 0, obeying
  s(n+2) = not s(n).
Meanings are 4-bit numbers over the basis u, v, t, W.
-/
namespace Grown

def G (i j : Nat) : Bool :=
  match i, j with
  | 0, 1 => true | 1, 0 => true | 0, 2 => true | 2, 0 => true
  | 1, 2 => true | 2, 1 => true | 2, 3 => true | 3, 2 => true
  | _, _ => false

def bit (x i : Nat) : Bool := (x >>> i) % 2 == 1

def B (x y : Nat) : Bool :=
  (List.range 4).foldl (fun acc i => (List.range 4).foldl (fun acc' j =>
    acc' ^^ (bit x i && bit y j && G i j)) acc) false

def T (a x : Nat) : Nat := if B a x then x ^^^ a else x

def u : Nat := 1
def v : Nat := 2
def t : Nat := 4
def W : Nat := 8

def w (x : Nat) : Nat := T u (T v (T t x))

def pow : Nat → Nat → Nat
  | 0, x => x
  | k + 1, x => w (pow k x)

theorem nondegenerate : (List.range 15).all (fun k => (List.range 16).any fun y => B (k + 1) y) = true := by
  decide +kernel

theorem quarter_turn_from_witness :
    (List.range 16).all (fun x => pow 4 x == x) = true ∧
    ((List.range 4).map fun n => B W (pow n u)) = [false, true, true, false] ∧
    (List.range 6).all (fun n => B W (pow (n + 2) u) == !(B W (pow n u))) = true := by
  decide +kernel

end Grown
#print axioms Grown.nondegenerate
#print axioms Grown.quarter_turn_from_witness
