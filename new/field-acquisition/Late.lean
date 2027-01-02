import Std
namespace Late

-- Unseen inverse constraints spend at most two dimensions.
theorem overlap (c r next loss : Nat)
    (fit : c + r ≤ next + loss) (h : loss ≤ 2) :
    c + r ≤ next + 2 := by omega

-- s - min(c,H) increases by at most one. Inner steps use the margin C ≥ H+2.
theorem amortize (s t c d h r : Nat)
    (dim : c + r ≤ d + 2)
    (rule : (r = 0 ∧ h+2 ≤ c ∧ t = s) ∨
            (1 ≤ r ∧ r ≤ 3 ∧ t+1 = s+r ∧ (r = 3 → c < h))) :
    t + min c h ≤ s + 1 + min d h := by omega

theorem cap (s t c d h j : Nat)
    (cum : t + min c h ≤ s + j + min d h) :
    t ≤ s + j + (h-c) := by omega

theorem pad (n s j h r l : Nat)
    (reserve : 2*j + (5*r+h+12) ≤ s+2)
    (start : 2*s ≤ n+2*r+4) (rs : 1 ≤ r) (early : s+l=n) :
    s+j+h ≤ n-j := by omega

theorem anchor (x y : Bool) :
    x = false ∨ y = false ∨ (x ^^ y) = false := by
  cases x <;> cases y <;> decide

theorem lift (p a : Bool) :
    (p ^^ ((true ^^ p) && true)) = true ∧
    (a ^^ (a && true)) = false := by cases p <;> cases a <;> decide

theorem cancel (selection lambda : Bool)
    (sel : selection = true) : (lambda ^^ selection ^^ (!lambda)) = false := by
  cases lambda <;> simp [sel]

theorem cost (s j h c : Nat) (cap : c ≤ s+j+h)
    (lag : s ≤ 2*j+h) : c + 5*j + 3 ≤ 8*j+2*h+3 := by omega

theorem baseCost (n l first e : Nat) (price : first ≤ 2*n+5*l+e)
    (reserve : n ≤ 2*l+e) : first ≤ 9*l+3*e := by omega

theorem totalCost (n l j tail first rest ending e f g : Nat)
    (clock : n = l+j+tail) (half : 2*l ≤ n)
    (p : first ≤ 9*l+e) (q : rest ≤ 8*j+f)
    (t : ending ≤ 9*tail+g) :
    2*(first+rest+ending) ≤ 17*n+2*(tail+e+f+g) := by omega

theorem debit (s j n a : Nat)
    (bound : a ≤ j) (excess : a ≤ s - n/2) :
    a + (s-j-n/2) ≤ s-n/2 := by omega

theorem chain (n l total sweeps : Nat)
    (initial : 2*l ≤ n) (progress : l ≤ total) (full : total ≤ n)
    (pay : 3*(total-l)+l ≤ sweeps+(n+1)/2) :
    17*total ≤ 2*(2*n+1+5*total+sweeps) := by omega

#print axioms debit
#print axioms chain
#print axioms overlap
#print axioms amortize
#print axioms cap
#print axioms pad
#print axioms anchor
#print axioms lift
#print axioms cancel
#print axioms cost
#print axioms baseCost
#print axioms totalCost
end Late
