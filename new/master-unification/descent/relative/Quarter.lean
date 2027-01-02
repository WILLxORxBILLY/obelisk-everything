import Std
set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace Quarter

-- Cup-one cross term. a,b,c are e12,e13,e23 and u,v,w are f12,f13,f23.
def swap (a b c u _v w : Bool) : Bool :=
  ((b ^^ c) && u) ^^ ((a ^^ b) && w)
theorem crossBoundary (a b c d e f u v w x y z : Bool) :
    (swap d e f x y z ^^
     swap (b ^^ d) (c ^^ e) f (v ^^ x) (w ^^ y) z ^^
     swap (a ^^ b) c (e ^^ f) (u ^^ v) w (y ^^ z) ^^
     swap a (b ^^ c) (d ^^ e) u (v ^^ w) (x ^^ y) ^^
     swap a b d u v x) = ((a && z) ^^ (u && f)) := by
  revert a b c d e f u v w x y z
  decide +kernel

-- Adjacent switch between e_i e_i and X_i X_i Y_i Y_i.
def adjacent (a b u v : Bool) : Bool := a && b && u && v
theorem adjacentBoundary (a b c u v w : Bool) :
    (adjacent b c v w ^^ adjacent (a ^^ b) c v w ^^
     adjacent a (b ^^ c) (u ^^ v) w ^^ adjacent a b u (v ^^ w) ^^
     adjacent a b u v) =
    ((a && b && v && w) ^^ (a && u && c && w)) := by
  revert a b c u v w
  decide +kernel

-- Centralizer obstruction to expressing the Pontryagin square by QL/2.
theorem noPontryagin (lx ly ld lxd crossxd : Bool)
    (d : ld = true) (silent : crossxd = false)
    (polar : lxd = (lx ^^ ld ^^ crossxd))
    (hot : lx = ly) (hot' : lxd = ly) : False := by
  simp_all
  <;> cases ly <;> simp_all

-- Minimum cardinalities of the two cliques at the frame bound.
theorem fiveFive (m n : Nat) (left : 1 < m) (right : 1 < n)
    (a : m%4 = 1) (b : n%4 = 1) (s : m+n = 10) :
    m = 5 ∧ n = 5 := by omega

-- Trivialization on two moving positions, integer carry at level four.
theorem carry (i j s : Nat) :
    ((j+s)%2+i)/2 + (j+s)/2 = 2*((i+j)/4) + ((i+j)%4+s)/2 := by
  omega

#print axioms crossBoundary
#print axioms adjacentBoundary
#print axioms noPontryagin
#print axioms fiveFive
#print axioms carry
end Quarter

namespace Quarter
-- Swap of cup-one is a coboundary of pointwise product.
theorem swappedBoundary (a b c u v w : Bool) :
    (swap a b c u v w ^^ swap u v w a b c) =
    ((c && w) ^^ ((b ^^ c) && (v ^^ w)) ^^ ((a ^^ b) && (u ^^ v)) ^^ (a && u)) := by
  revert a b c u v w
  decide +kernel

-- x,y denote the exchange bits in the first and second factors.
-- D0 through D3 are the half-valued correction numerators on the four faces.
theorem extension (x y : Bool) (n nt t d0 d1 d2 d3 : Int)
    (closed : (n+t)%4 = 0)
    (change : (nt+n-2*(d0-d1+d2-d3))%4 = 0) :
    let a := if y then 2*d0 else 0
    let b := if x ^^ y then 2*d0 else 0
    let c := if x then 2*(d1-d2+d3) else 0
    ((if x then -(nt+a) else n+a) + t - b + c)%4 = 0 := by
  cases x <;> cases y <;> simp <;> omega
#print axioms swappedBoundary
#print axioms extension
end Quarter
