import Std

namespace PhasePool

-- r=2k changed columns, n=2j+1 terminals.
-- A balanced change has n*k negatives in those signed columns.
-- The oriented columns have even parity. Thus old negatives u on
-- the changed coordinates have the parity of n*k.
theorem modFour (j k u w w' : Nat)
    (parity : ((2*j+1)*k)%2 = u%2)
    (change : w'+2*u = w+2*k) :
    w%4 = w'%4 := by
  have e : (2*j+1)*k = 2*(j*k)+k := by
    rw [Nat.add_mul, Nat.mul_assoc, Nat.one_mul]
  rw [e] at parity
  omega

theorem underFour (m w w' : Nat) (hm : m < 4)
    (hw : w ≤ m) (hw' : w' ≤ m) (h : w%4 = w'%4) : w = w' := by omega

theorem onlyEndpoints (w w' : Nat)
    (hw : w ≤ 4) (hw' : w' ≤ 4) (h : w%4 = w'%4) (diff : w ≠ w') :
    (w = 0 ∧ w' = 4) ∨ (w = 4 ∧ w' = 0) := by omega

def second (x y z t : Bool) : Bool :=
  ((x && y) ^^ (x && z) ^^ (x && t) ^^ (y && z) ^^ (y && t) ^^ (z && t))

def block (x y z t : Bool) : Bool :=
  (second x y z t) && !(x ^^ y ^^ z ^^ t)

theorem blockIff : ∀ x y z t : Bool, block x y z t = true ↔
    x.toNat + y.toNat + z.toNat + t.toNat = 2 := by decide +kernel

-- On three terminals the third oriented row is the XOR of the first two.
def wt (x : Nat) := (x%2) + ((x/2)%2) + ((x/4)%2) + ((x/8)%2)
def good (x : Nat) : Bool := wt x == 2 && wt (x/16) == 2 && wt (x ^^^ (x/16)) == 2

set_option maxHeartbeats 4000000 in
theorem countBalanced : ((List.range 256).filter good).length = 24 := by decide +kernel

-- On a projected first-quadrant orbit the two magnitudes are reduced by the
-- same amount. Their sum after projection is one, in scaled integer units.
theorem projection (c s u v d : Int)
    (x : c ≤ d) (y : s ≤ d) (xc : 0 ≤ c) (ys : 0 ≤ s)
    (p : 2*u = c-s+d) (q : 2*v = s-c+d) :
    0 ≤ u ∧ 0 ≤ v ∧ u+v=d ∧ c-u=s-v := by omega

#print axioms modFour
#print axioms underFour
#print axioms onlyEndpoints
#print axioms blockIff
#print axioms countBalanced
#print axioms projection
end PhasePool
