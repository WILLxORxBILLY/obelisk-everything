import Std
namespace Return
set_option synthInstance.maxSize 8192
set_option synthInstance.maxHeartbeats 2000000
set_option maxRecDepth 10000
set_option maxHeartbeats 16000000

-- Pair-gauge terms at (a,b,c), (b,c,a), (c,a,b), with ab=c, bc=a, ca=b.
theorem close (ab bc ca aa bb cc : Int) :
    (bc - cc + aa - ab) + (ca - aa + bb - bc) + (ab - bb + cc - ca) = 0 := by
  omega

def triple (b u v x y X A B Y : Bool) :=
  (b && x && X && Y) ^^ (u && x && A && B) ^^ (v && y && A && B)

theorem cyclic (b u v p q : Bool) :
    (triple b u v true false false q (p ^^ q) true ^^
     triple b u v false true true (p ^^ q) p false ^^
     triple b u v true true true p q true) =
    (b ^^ (u && q) ^^ (v && p)) := by
  decide +revert +kernel

-- One Pauli cell, representing signed Hermitian X and Z and their real products.
abbrev Word := Bool × Bool × Bool
def dual (a : Word) : Word := (a.2.1,a.1,a.2.2 ^^ (a.1 && a.2.1))
def mul (a b : Word) : Word :=
  (a.1 ^^ b.1, a.2.1 ^^ b.2.1, a.2.2 ^^ b.2.2 ^^ (a.2.1 && b.1))
def z (s : Bool) : Word := (false,true,s)
def pulse (r : Bool) (a : Word) : Word :=
  let d := (false,r,false)
  dual (mul (mul d (dual a)) d)
theorem read_restore (r s : Bool) :
    pulse r (z s) = z (s ^^ r) ∧ pulse r (pulse r (z s)) = z s := by
  decide +revert +kernel

-- Strategy can choose the next letter using the full common state.
def play {X A : Type} (step : X → A → X) (select : X → A) (x : X) : Nat → X
  | 0 => x
  | k+1 => let y := play step select x k; step y (select y)
theorem blind {X A : Type} (f g : X → A → X) (select : X → A) (x : X)
    (agree : ∀ y a, f y a = g y a) (k : Nat) :
    play f select x k = play g select x k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [play, ih, agree]

-- An eight-cycle incidence schedule. The active pair has weight two.
def pair (a b c d : Bool) :=
  (a ^^ b ^^ c ^^ d) == false && ((a != b) || (b != c) || (c != d))
def answer (s t u v x y z : Bool) :=
  let w := x ^^ y ^^ z
  (s && x, s && y, t && x, t && z, u && y, u && w, v && z, v && w)
theorem scan (s t u v x y z S T U V X Y Z : Bool)
    (a : pair s t u v) (b : pair S T U V)
    (eq : answer s t u v x y z = answer S T U V X Y Z) :
    (x,y,z) = (X,Y,Z) ∧ ((x || y || z) = true → (s,t,u,v) = (S,T,U,V)) := by
  decide +revert +kernel
#print axioms close
#print axioms cyclic
#print axioms read_restore
#print axioms blind
#print axioms scan
end Return

namespace Return
-- Bilinear expansion for s = w+p+q+r after the three linear tests.
theorem complete (pq pr qr wp wq wr : Bool)
    (h : pq && pr && qr && wp && wq && wr) :
    (wp ^^ pq ^^ pr) && (wq ^^ pq ^^ qr) && (wr ^^ pr ^^ qr) := by
  decide +revert +kernel
-- The same signed axis exchange is used twice. A blank cancels both unknown signs.
theorem unframe (a b r : Bool) :
    ((a ^^ r ^^ b) ^^ (a ^^ false ^^ b)) = r := by
  decide +revert +kernel
-- Arbitrary parent signs cancel from the coefficient ratios in the two orders.
theorem cross (a b c d ac ad bc bd phase : Bool) :
    (((a ^^ c ^^ ac) = (a ^^ c ^^ phase)) ∧ ((a ^^ d ^^ ad) = (a ^^ d ^^ phase)) ∧
    ((b ^^ c ^^ bc) = (b ^^ c ^^ phase)) ∧ ((b ^^ d ^^ bd) = (b ^^ d ^^ phase))) ↔
    (ac = phase ∧ ad = phase ∧ bc = phase ∧ bd = phase) := by
  decide +revert +kernel
#print axioms complete
#print axioms unframe
#print axioms cross
end Return
