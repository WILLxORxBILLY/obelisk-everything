import Std
namespace Seven

def store (n d h : Bool) : List Bool :=
  [n,d,n ^^ d,n ^^ h,d ^^ h,n ^^ d ^^ h,h]

def scan (q : Bool) : List Bool → List Bool
  | [] => []
  | b :: bs => (q ^^ b) :: scan (q ^^ b) bs

def recover (q : Bool) : List Bool → List Bool
  | [] => []
  | b :: bs => (q ^^ b) :: recover b bs

theorem restore (q : Bool) (w : List Bool) : recover q (scan q w) = w := by
  induction w generalizing q with
  | nil => rfl
  | cons b bs ih =>
    have hc : (q ^^ (q ^^ b)) = b := by cases b <;> cases q <;> rfl
    simp only [scan,recover,hc,ih]

theorem taps (n d h : Bool) :
    scan false (store n d h) = [n,n ^^ d,false,n ^^ h,n ^^ d,h,false] := by
  decide +revert

theorem delayed (x y t : Bool) :
    let n := x && y
    let pending := store n n true
    let d := (scan t pending).headD false
    let r := (scan false [n,d])[1]!
    d = (t ^^ (x && y)) ∧ r = t := by decide +revert

def dist : List Bool → List Bool → Nat
  | a::as', b::bs => (if a=b then 0 else 1) + dist as' bs
  | _,_ => 0

set_option maxRecDepth 8000 in
theorem exact (a b c d e f : Bool) :
   dist (store a b c) (store d e f) =
     (if a=d ∧ b=e ∧ c=f then 0 else 4) := by decide +revert

theorem cut7 (ones : Nat) (h : ones ≤ 7) : ones*(7-ones) ≤ 12 := by
  match ones with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 => decide
  | n+8 => omega

theorem saturated (n : Nat) (h : 21*4 ≤ n*12) : 7 ≤ n := by omega
theorem evenSix (n : Nat) (h : 15*4 ≤ n*9) : 7 ≤ n := by omega

theorem oneOrTwo (a b c : Nat) (sep : 4 ≤ c) (tri : c ≤ a+b) (one : a ≤ 1) :
    3 ≤ b := by omega

#print axioms restore
#print axioms taps
#print axioms delayed
#print axioms exact
#print axioms cut7
#print axioms saturated
#print axioms evenSix
#print axioms oneOrTwo
end Seven

namespace Stars
def u (b : Bool) : Nat := if b then 1 else 0
def through (a b c d e f g : Bool) : Bool :=
  (a ^^ b ^^ c) && (a ^^ d ^^ e) && (a ^^ f ^^ g)

-- Error coordinates with the other six partitioned into three lines.
theorem locate (a b c d e f g : Bool) :
    let w := u a + u b + u c + u d + u e + u f + u g
    w ≤ 2 → through a b c d e f g = (a && decide (w = 1)) := by decide +revert

theorem delete :
    through true false false false false false false = true ∧
    through false true false true false false false = false ∧
    (true ^^ false ^^ false) = (false ^^ true ^^ false) := by decide

theorem threshold (k t : Nat) :
    t+1 < k+1-t ↔ 2*t+1 ≤ k := by omega

def pulse (a w v : Bool) := if w = v then w else a
theorem two (a w v : Bool) :
    pulse (!a) (pulse a w v) v = v := by decide +revert
theorem lapCost (a w : Bool) :
    u (pulse a w (!w) != (!w)) + u (pulse a (!w) w != w) = 1 := by decide +revert

def auto (n j b : Bool) : Bool × Bool × Bool :=
    if !b && (n ^^ j) then (n,true,true) else (!n,n,false)
def next (q : Bool × Bool × Bool) := auto q.1 q.2.1 q.2.2
theorem tour (n j b : Bool) :
    let x := auto n j b
    next (next (next (next x))) = x ∧ next (next x) ≠ x := by decide +revert

#print axioms locate
#print axioms delete
#print axioms threshold
#print axioms two
#print axioms lapCost
#print axioms tour
end Stars
