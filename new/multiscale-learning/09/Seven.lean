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

namespace Travel

def edge (n r b : Bool) :=
  [n,r,b,n ^^ r,n ^^ b,r ^^ b,b,n ^^ r]

theorem separation (n r b x y z : Bool) :
  (n=x ∧ r=y ∧ b=z) ∨ 4 ≤ Seven.dist (edge n r b) (edge x y z) := by
  decide +revert

theorem cutCost (v e t : Nat) (h : v*(2*t+2) ≤ 2*e) :
    v*(t+1) ≤ e := by
  rw [show 2*t+2 = (t+1)*2 by omega, ← Nat.mul_assoc] at h
  omega

def travel (x y t : Bool) :=
  let n := x && y
  let p := edge n true false
  let f := edge p[0]! t true
  (p,f)

theorem returned (x y t : Bool) :
    let (p,f) := travel x y t
    p[0]! = (x && y) ∧ f[3]! = (t ^^ (x && y)) ∧
    (f[0]! ^^ f[3]!) = t ∧ f[1]! = t := by decide +revert

-- In a one-sided push, subdividing a rising stroke never changes its endpoint.
theorem split (a b c : Nat) (h : b ≤ c) :
    max (max a b) c = max a c := by omega

def push (x : Nat) : List Nat → Nat
  | [] => x
  | a::as => push (max a x) as

theorem pushMax (a b : Nat) (l : List Nat) :
    max b (push a l) = push (max b a) l := by
  induction l generalizing a with
  | nil => rfl
  | cons c cs ih =>
    simp only [push,ih]
    congr 1 <;> omega

theorem bounds (a b : Nat) (l : List Nat) (h : a ≤ b)
    (hl : ∀ c ∈ l, c ≤ b) : push a l ≤ b := by
  induction l generalizing a with
  | nil => exact h
  | cons c cs ih =>
    have hc := hl c (by simp)
    exact ih (max c a) (by omega) (fun d hd => hl d (by simp [hd]))

theorem stroke (a b : Nat) (l : List Nat) (h : a ≤ b)
    (hl : ∀ c ∈ l, c ≤ b) : push a (l ++ [b]) = b := by
  induction l generalizing a with
  | nil => simp [push,h]
  | cons c cs ih =>
    have hc := hl c (by simp)
    exact ih (max c a) (by omega) (fun d hd => hl d (by simp [hd]))

theorem noPassive (f : Nat → Nat) (a b c d : Nat) (w : Nat)
    (h : 0 < w) (s₁ : f b + w ≤ f a) (s₂ : f c + w ≤ f b)
    (s₃ : f d + w ≤ f c) (s₄ : f a + w ≤ f d) : False := by omega

#print axioms separation
#print axioms cutCost
#print axioms returned
#print axioms split
#print axioms pushMax
#print axioms bounds
#print axioms stroke
#print axioms noPassive
end Travel

namespace Limits
-- Hundredths of a millimetre. Min/max with outward interval end stops.
def stop (l h v : Int) := max l (min h v)
def low (l h v e d : Int) := stop l h (min v e + d)
def high (l h v e d : Int) := stop l h (max v (800+e) + d)

theorem ends (l h v e d : Int)
    (L : -120 ≤ l ∧ l ≤ -80) (H : 880 ≤ h ∧ h ≤ 920)
    (E : -42 ≤ e ∧ e ≤ 42) (D : -16 ≤ d ∧ d ≤ 16) :
    -120 ≤ low l h v e d ∧ low l h v e d ≤ 58 ∧
    742 ≤ high l h v e d ∧ high l h v e d ≤ 920 := by
  unfold low high stop
  omega

theorem idle (l h v d : Int)
    (L : -120 ≤ l ∧ l ≤ -80) (H : 880 ≤ h ∧ h ≤ 920)
    (D : -16 ≤ d ∧ d ≤ 16) :
    -120 ≤ stop l h (v+d) ∧ stop l h (v+d) ≤ 920 ∧
    (v ≤ 74 → stop l h (v+d) ≤ 90) ∧
    (742 ≤ v → 726 ≤ stop l h (v+d)) := by
  unfold stop
  omega

theorem margin (x y : Int) (hx : -150 ≤ x ∧ x ≤ 150) (hy : -150 ≤ y ∧ y ≤ 150) :
    -300 ≤ x-y ∧ x-y ≤ 300 ∧ 500 ≤ 800 + x-y := by omega

#print axioms ends
#print axioms idle
#print axioms margin
end Limits

namespace Reuse
def constrain (a b z : Int) := min b (max a z)

theorem addFloor (a b c z : Int) :
    max c (constrain a b z) = constrain (max c a) (max c b) z := by
  unfold constrain
  omega

theorem addCeiling (a b c z : Int) :
    min c (constrain a b z) = constrain (min c a) (min c b) z := by
  unfold constrain
  omega

theorem fixedLap (a b z : Int) :
    constrain a b (constrain a b z) = constrain a b z := by
  unfold constrain
  omega

theorem intervention (x y t : Bool) :
    (((x && y) ^^ t) ^^ t) = (x && y) ∧
    ((false ^^ t) ≠ (true ^^ t)) := by decide +revert

theorem carryBudget (count drift : Nat) (h : count ≤ 12) (g : drift ≤ 65) :
    420 + count * drift ≤ 1200 := by
  have w := Nat.mul_le_mul h g
  omega
#print axioms addFloor
#print axioms addCeiling
#print axioms fixedLap
#print axioms intervention
#print axioms carryBudget
end Reuse
