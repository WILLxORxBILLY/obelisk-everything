import Std
namespace Boundary

theorem bankStep (s t w : Nat) (reset : 2*s ≤ t+w) (gate : 2*w ≤ t) :
    4*s ≤ 3*t := by omega

theorem slots (n : Nat) :
    4*n ≤ 3*((4*n+2)/3) ∧ 3*((4*n+2)/3) < 4*n+3 := by omega

theorem discount (m h n : Nat) (top : 0 < m) (resets : 4*m ≤ 3*(m+h))
    (exitCap : 2*h ≤ 3*n) (both : 4*n ≤ 3*n) : False := by omega

theorem pricePair (a b : Nat) (bound : 2*270718400000 + 2*270422090000
    ≤ 4*270541306944 + 2343*(a+b)) : 49403 < a+b := by omega

-- Four branches, signed displacement in arbitrary integer coordinates.
theorem cancel (x u : Int) : 3*(x+u)+(x-3*u)=4*x := by omega

def gate (side pos : Bool) := side == pos
def answer (side bank : Bool) := side == bank
theorem promised : ∀ b s : Bool,
    gate s false ≠ gate s true ∧
    answer s b ≠ answer (!s) b ∧ answer s b ≠ answer s (!b) := by decide

def code (a b : Bool) := (a,b)
def branch (a b i j : Bool) := (a == i) && (b == j)
theorem oneOwner : ∀ a b : Bool,
    (branch a b false false).toNat + (branch a b false true).toNat +
    (branch a b true false).toNat + (branch a b true true).toNat = 1 := by decide

-- k = 2, one bank's four input slots, two all-position and one per position.
def dest (bank full pos : Bool) :=
   if full then (0,bank,pos) else (if pos then 2 else 1,bank,false)
theorem gateInj : ∀ b f i c g j : Bool, dest b f i = dest c g j →
    b = c ∧ f = g ∧ i = j := by decide

#print axioms bankStep
#print axioms slots
#print axioms discount
#print axioms pricePair
#print axioms cancel
#print axioms promised
#print axioms oneOwner
#print axioms gateInj
theorem crossed (a b c d : Int) :
    (a-d)^2+(b-c)^2-((a-c)^2+(b-d)^2) + ((a-b)-(c-d))^2 =
    (a-b)^2+(c-d)^2 := by grind
theorem paired (p q f o h g : Nat) (weight : q + 2*p = 100)
    (cross : f + o ≤ 2*h + g) :
    p*f+p*o+q*h ≤ 100*h+p*g := by
  have ht := Nat.mul_le_mul_left p cross
  have he := congrArg (fun a : Nat => a*h) weight
  grind
#print axioms crossed
#print axioms paired
end Boundary
