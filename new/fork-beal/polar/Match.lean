import BalancedCert
import EightCert
import SplitCert

/- The 37 native rows contain all the corners used below.
   The three formulas take raw 8-bit masks in little-endian order. -/
namespace ForkBeal.Match
set_option autoImplicit false

def labels : List Nat :=
  [0,1,2,4,8,16,32,64,128,3,5,9,17,33,65,129,6,10,18,34,66,130,12,20,36,68,
   132,24,40,72,136,48,80,144,96,160,192]

def b (x i : Nat) : Bool := x.testBit i

def chain (x : Nat) : Bool :=
  (b x 0 ^^ b x 3 ^^ b x 5 ^^ b x 7) &&
  (b x 1 ^^ b x 2 ^^ b x 5 ^^ b x 7) &&
  (b x 1 ^^ b x 3 ^^ b x 4 ^^ b x 7) &&
  (b x 1 ^^ b x 3 ^^ b x 5 ^^ b x 6)

def q (x : Nat) : Bool :=
  ((b x 0 ^^ b x 3) && (b x 1 ^^ b x 2)) ^^
  ((b x 4 ^^ b x 7) && (b x 5 ^^ b x 6))

def e (x : Nat) : Bool := b x 1 ^^ b x 3 ^^ b x 5 ^^ b x 7

def split (x : Nat) : Bool := q x && e x

def balanced (x : Nat) : Bool := (q x ^^ b x 0 ^^ b x 2) && e x

def P (f : Nat → Bool) (i j : Fin 8) : Bool :=
  f 0 ^^ f (2^i.val) ^^ f (2^j.val) ^^ f ((2^i.val) ^^^ (2^j.val))

def matching (i j : Fin 8) : Bool := ((i.val ^^^ 1) == j.val)

theorem backing : ∀ k : Fin 37,
    Cert_Eight.tgt_6_0 k = chain (labels.getD k.val 0) ∧
    Cert_Split.tgt_8_0 k = split (labels.getD k.val 0) ∧
    Cert_Balanced.tgt_9_0 k = balanced (labels.getD k.val 0) := by decide +kernel

theorem contains : 0 ∈ labels ∧ ∀ i j : Fin 8,
    2^i.val ∈ labels ∧ (2^i.val ^^^ 2^j.val) ∈ labels := by decide +kernel

theorem pairTable : ∀ i j : Fin 8, P chain i j = matching i j ∧
    P split i j = matching i j := by decide +kernel

def dot (a b : Fin 8 → Bool) : Bool :=
  (List.finRange 8).foldr (fun j v => ((a j && b j) ^^ v)) false

theorem gram : ∀ i j : Fin 8, dot (matching i) (matching j) = (i == j) := by decide +kernel

def maskRow (rows : List Nat) (i j : Fin 8) : Bool := (rows.getD i.val 0).testBit j.val

def matrix := maskRow [168,4,162,1,32,21,128,69]
def inverse := maskRow [8,84,2,81,42,16,138,64]

theorem balanceTable : ∀ i j : Fin 8, P balanced i j = matrix i j := by decide +kernel

theorem invertible : ∀ i j : Fin 8, dot (matrix i) (inverse j) = (i == j) := by
  decide +kernel

def hit (a b d e : Bool) : Bool := ((a && b) ^^ d) && e
def pair (x y X Y : Bool) : Bool := (x && Y) ^^ (X && y)
def aux (a b x y z : Bool) : Bool := (x && y) ^^ z ^^ (a && y) ^^ (b && x)

/-- The four-corner table of (AB+D)E is a sum of three alternating pairs.
    Inputs a,b,d,e are the values at the origin, x,y,z,t and X,Y,Z,T the two increments. -/
theorem oneGate : ∀ a b d e x y z t X Y Z T : Bool,
    (hit a b d e ^^ hit (a ^^ x) (b ^^ y) (d ^^ z) (e ^^ t) ^^
     hit (a ^^ X) (b ^^ Y) (d ^^ Z) (e ^^ T) ^^
     hit (a ^^ x ^^ X) (b ^^ y ^^ Y) (d ^^ z ^^ Z) (e ^^ t ^^ T)) =
    (pair x (y && (t ^^ e)) X (Y && (T ^^ e)) ^^
     pair y (x && t) Y (X && T) ^^
     pair t (aux a b x y z) T (aux a b X Y Z)) := by
  decide +kernel

#print axioms oneGate
#print axioms balanceTable
#print axioms invertible
#print axioms backing
#print axioms contains
#print axioms pairTable
#print axioms gram

end ForkBeal.Match
