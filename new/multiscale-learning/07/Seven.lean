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
