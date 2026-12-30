import Std
namespace Growth

-- A single failed reverse fold, and chaining two such distances.
theorem fold (e r x y z : Nat) (h : x ≤ e+r)
    (k : y ≤ e+r) (m : z ≤ x+y) : z ≤ 2*e+2*r := by omega

theorem clock (d : Nat) (h : 72 ≤ d*(d-1)) : 9 ≤ d := by
  by_cases h' : 9 ≤ d
  · exact h'
  have h₁ : d ≤ 8 := by omega
  have h₂ : d-1 ≤ 7 := by omega
  have := Nat.mul_le_mul h₁ h₂
  omega

def D : List Nat := [0,1,3,7,15,31,36,54,63]
def offsets := D.flatMap fun i => D.map fun j => (i+73-j)%73
set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem singer : offsets.count 0 = 9 ∧
    (List.range 72).all (fun i => offsets.count (i+1) == 1) = true := by decide

-- H has columns 001,010,...,111, bits indexed from the low end.
abbrev Bits := Bool × Bool × Bool × Bool × Bool × Bool × Bool
abbrev Syn := Bool × Bool × Bool
def parity : Bits → Syn
 | (a,b,c,d,e,f,g) => (a ^^ c ^^ e ^^ g, b ^^ c ^^ f ^^ g, d ^^ e ^^ f ^^ g)
def leader : Syn → Bits
 | (a,b,c) => (a && !b && !c, !a && b && !c, a && b && !c, !a && !b && c,
    a && !b && c, !a && b && c, a && b && c)
def add : Bits → Bits → Bits
 | (a,b,c,d,e,f,g),(h,i,j,k,l,m,n) =>
     (a ^^ h,b ^^ i,c ^^ j,d ^^ k,e ^^ l,f ^^ m,g ^^ n)
def mask : Syn → Syn → Syn
 | (a,b,c),(d,e,f) => (a ^^ d,b ^^ e,c ^^ f)
theorem sectionH : ∀ a b c : Bool, parity (leader (a,b,c)) = (a,b,c) := by decide
theorem translation : ∀ a b c d e f : Bool, mask (mask (a,b,c) (d,e,f)) (d,e,f) = (a,b,c) := by decide
set_option maxRecDepth 8192 in
set_option maxHeartbeats 4000000 in
theorem recycle : ∀ a b c d e f g h i j : Bool,
    let s := (a,b,c)
    let x := (d,e,f,g,h,i,j)
    parity (add (leader s) x) = mask s (parity x) := by decide
theorem alternating : ∀ p q r s : Bool, p ≠ q → p ≠ r → q ≠ s →
    q = (!p) ∧ r = (!p) ∧ s = p := by decide
#print axioms fold
#print axioms clock
#print axioms singer
#print axioms sectionH
#print axioms translation
#print axioms recycle
#print axioms alternating
end Growth
