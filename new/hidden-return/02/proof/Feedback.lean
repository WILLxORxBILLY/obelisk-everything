import Std
namespace Service

/-- Symmetric bound after clearing a common positive denominator. -/
def band (x M : Int) := -M ≤ x ∧ x ≤ M

-- Entries of a signed column in lexicographic order. y,z,w are the three pair cuts.
theorem inversion (a b c d y z w : Int) (h : a+b+c+d = 0)
    (u : y=c+d) (v : z=b+d) (q : w=b+c) :
    2*a = -y-z-w ∧ 2*b = -y+z+w ∧ 2*c = y-z+w ∧ 2*d = y+z-w := by omega

theorem upper (a b c d A B C : Int) (h : a+b+c+d=0)
    (u : band (c+d) A) (v : band (b+d) B) (q : band (b+c) C) :
    band (2*a) (A+B+C) ∧ band (2*b) (A+B+C) ∧
    band (2*c) (A+B+C) ∧ band (2*d) (A+B+C) := by
  unfold band at *
  omega

theorem equality (A B C : Int) :
    let a := -A-B-C
    let b := -A+B+C
    let c := A-B+C
    let d := A+B-C
    a+b+c+d=0 ∧ c+d=2*A ∧ b+d=2*B ∧ b+c=2*C ∧ -a=A+B+C := by
  dsimp
  omega

-- One absent pair U and one absent singleton a. Both are arbitrary up to relabelling.
theorem two_lower (m r : Int) (lo : m ≤ r) (hi : r ≤ 2*m) :
    let a := -r-m-m
    let b := -r+m+m
    let c := r
    let d := r
    a+b+c+d=0 ∧ c+d=2*r ∧ b+d=2*m ∧ b+c=2*m ∧ -a=2*m+r ∧
    band b (2*m) ∧ band c (2*m) ∧ band d (2*m) := by
  dsimp [band]
  omega

theorem omitted (m : Int) (h : 0 < m) :
    let a := -3*m
    let b := m
    let c := m
    let d := m
    a+b+c+d=0 ∧ -2*a=3*(2*m) ∧
    band (b+c) (2*m) ∧ band (b+d) (2*m) ∧ band (c+d) (2*m) ∧
    band b (2*m) ∧ band c (2*m) ∧ band d (2*m) := by
  dsimp [band]
  omega

theorem collision (a b c d : Int) :
    a+b+c+d=0 ∧ c+d=0 ∧ b+d=0 ↔ b = -a ∧ c = -a ∧ d = a := by omega

theorem forgotten (a b c d : Int) (h : a+b+c+d=0) (u : c+d=0) (v : b+d=0)
    (nz : a ≠ 0) : b+c ≠ 0 := by omega

-- Total trial mass n, matching mass p per held sign, fair visits, y0 and y1 are
-- unconditional masses of matching AND returning one, e0,e1 are matching errors.
theorem retention (n p s y0 y1 e0 e1 : Int)
    (pn : p ≤ n) (a : band (2*y0-p) (2*e0)) (b : band (2*y1-p) (2*e1))
    (u : s ≤ p-e0) (v : s ≤ p-e1) (c : 0 ≤ y0) (d : y0 ≤ p)
    (e : 0 ≤ y1) (f : y1 ≤ p) :
    band ((n-p+y1)-y0) (min n (n+p-2*s)) := by
  unfold band at *
  omega

def rotor (u v : Bool) := (v, xor u v)
theorem period : ∀ u v : Bool,
    let x := rotor u v
    let y := rotor x.1 x.2
    rotor y.1 y.2 = (u,v) := by decide

def serve (k same visit : Bool) := xor k (same && xor k visit)
theorem receipt : ∀ k same visit : Bool,
    serve k same visit = (if same then visit else k) ∧
    xor (serve k same visit) (same && xor k visit) = k := by decide

theorem loss : serve false true true = serve true true true := rfl

#print axioms inversion
#print axioms upper
#print axioms equality
#print axioms two_lower
#print axioms omitted
#print axioms collision
#print axioms forgotten
#print axioms retention
#print axioms period
#print axioms receipt
#print axioms loss
end Service

namespace Service

def parity : List Bool → Bool
  | [] => false
  | b :: bs => xor b (parity bs)

theorem cumulative (moves : List Bool) (k : Bool) :
    moves.foldl xor k = xor k (parity moves) := by
  induction moves generalizing k with
  | nil => cases k <;> rfl
  | cons a l ih =>
    rw [List.foldl_cons, ih, parity]
    cases a <;> cases k <;> cases parity l <;> rfl

theorem restored (moves : List Bool) (k : Bool) :
    xor (moves.foldl xor k) (parity moves) = k := by
  rw [cumulative]
  cases k <;> cases parity moves <;> rfl
#print axioms cumulative
#print axioms restored
end Service
