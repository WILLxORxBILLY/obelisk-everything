import Std
namespace Junction
-- Integer Gram bookkeeping, on any common fixed point scale n.
theorem routed (n z h h0 h1 g : Int)
    (mean : n*h = (n-z)*h0+z*h1)
    (weight : 2*z*(n-h0) = n*(g-h+2*(h-h0))) :
    (n-z)*(n-h0)-z*(n-h1)=n*(n-g) := by grind
theorem equalPosition (n z h h0 h1 : Int)
    (mean : n*h=(n-z)*h0+z*h1) :
    (n-z)*(n-h0)+z*(n-h1)=n*(n-h) := by grind
theorem growth (a b c : Nat) (h : 100*a ≤ 76*b+3*c)
    (hb : 5*b < 6*a) (hc : 100*c < 100*a) : False := by omega
theorem unionCost (l r x y n : Nat) (lo : 2*(l+r) ≤ n)
    (up : x+y ≤ 2*n) : 8*(l+r)+x+y ≤ 6*n := by omega

def joint (x y : Bool) := (x != y)
def lift (x y : Bool) := (joint x y, y)
theorem identify : ∀ x y : Bool, lift (lift x y).1 (lift x y).2 = (x,y) := by decide
theorem hidden : ∀ x y : Bool, joint x y = joint (!x) (!y) := by decide
def bindPort (x y : Bool) := (x && y, !x && y)
theorem partition : ∀ x y : Bool, ((bindPort x y).1 != (bindPort x y).2) = y := by decide
theorem degree (k : Nat) : 2*(k+1)-k = k+2 := by omega
theorem feedback (a b c d : Nat) (h : a+b ≤ c+d)
    (i : c ≤ a) (j : d ≤ b) : c = a ∧ d = b := by omega
theorem loss (a b c : Nat) (x : a+2*b ≤ c) (y : c ≤ a+b) : b=0 := by omega
theorem cropped (v y u a b : Nat) :
    min v u - (a+b) ≤ (min v u - (a+y)) + (min y u - b) := by omega
theorem allowance (a b c d : Nat) (h : a+b ≤ c) (k : c+d ≤ a+b) :
    d = 0 := by omega
theorem roundPair (n m h g : Int) (hyp : m*(n-g) = n*(n-h)) :
    m*g+(n-m)*n = n*h := by grind
theorem commonSlot (x y t : Nat) :
    t ≤ max x y ↔ t ≤ x ∨ t ≤ y := by omega
#print axioms cropped
#print axioms allowance
#print axioms roundPair
#print axioms commonSlot
#print axioms routed
#print axioms equalPosition
#print axioms growth
#print axioms unionCost
#print axioms identify
#print axioms hidden
#print axioms partition
#print axioms degree
#print axioms feedback
#print axioms loss
end Junction
