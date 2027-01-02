import Std
namespace Joint
def bx (u v : Bool) := u != v
def flag (x y z : Bool) := bx (bx z x) (x && y)
theorem switched (x y z : Bool) :
    flag x y z = bx (if x then bx z y else z) x := by
  cases x <;> cases y <;> cases z <;> decide
theorem cancel (x y z : Bool) :
    bx ((!x) && y) (flag (!x) y z) = !(bx (x && y) (flag x y z)) := by
  cases x <;> cases y <;> cases z <;> decide
theorem rescue (q z : Bool) : bx (bx q z) z = q := by
  cases q <;> cases z <;> decide

-- Each row holds its true charge and the probability that the test outputs one.
def error : Bool × Rat → Rat
  | (true,a) => 1 - a
  | (false,a) => a
def score : Bool × Rat → Rat
  | (q,a) => (if q then 1 else 0) + (if q then -1 else 1) * a
theorem sumScore (l : List (Bool × Rat)) :
    (l.map score).sum = (l.map error).sum := by
  induction l with
  | nil => rfl
  | cons h l ih =>
    rcases h with ⟨q,a⟩
    cases q <;> simp [score,error,ih] <;> grind
theorem nineZero (zero : Rat) (l : List (Bool × Rat)) :
    17 * zero + (l.map score).sum =
    (zero + (l.map error).sum) + 16 * zero := by
  rw [sumScore]; grind
theorem condition (z rest : Rat) (a : 0 ≤ z) (b : 0 ≤ rest) :
    z+rest ≤ 17*z+rest ∧ 17*z+rest ≤ 17*(z+rest) := by grind
theorem distortion (zero sum low : Rat)
    (h : sum = 16*zero) (j : 255*low ≤ sum-zero) : 17*low ≤ zero := by grind
theorem allSilent (t : Rat) (eq : 16*t=0) : t=0 := by grind
theorem leakage (n h w : Nat) (a : n≤15*h) (b : w=4*n) : w≤60*h := by omega
theorem depth (r h : Nat) (a : r ≤ h/2) : 2*r ≤ h := by omega
theorem fixed (r t a : Nat) (cap : r ≤ t)
    (tight : r=t → 0<a) : 2*r+1 ≤ 2*t+a := by omega
theorem signedMinimum (u v : Nat) (h : u+v=8) : u≠v+1 := by omega
theorem outputPreimages (p n : Nat) (h : p+n=32) (c : p=n+2) :
    p=17 ∧ n=15 := by omega
theorem shortfall (a b : Rat) :
    (if a ≤ b then a else b) ≤ a := by split <;> grind
#print axioms switched
#print axioms cancel
#print axioms rescue
#print axioms sumScore
#print axioms nineZero
#print axioms condition
#print axioms distortion
#print axioms allSilent
#print axioms leakage
#print axioms depth
#print axioms fixed
#print axioms signedMinimum
#print axioms outputPreimages
#print axioms shortfall
end Joint
