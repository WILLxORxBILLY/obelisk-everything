import Std
set_option autoImplicit false
namespace Charge

-- Two settings differ in just one query. The prefix and suffix can
-- vary across pairs, but on the first pair cover all incoming marker states.
theorem singleton {X : Type} (L R T M U : X → X)
    (onto : ∀ v, ∃ x, R x = v)
    (inj : ∀ x y, L x = L y → x = y)
    (same : ∀ x, L (U (R x)) = L (R x)) :
    ∀ x, T (U (M x)) = T (M x) := by
  have pointwise : ∀ v, U v = v := by
    intro v
    obtain ⟨x,rfl⟩ := onto v
    exact inj _ _ (same x)
  intro x
  rw [pointwise]

-- A dirty marker with coordinates (t,e).
def step (x : Bool × Bool) : Bool × Bool := (!x.1, x.2 ^^ x.1)
theorem twice (t e : Bool) :
    step (step (t,e)) = (t,!e) := by
  cases t <;> cases e <;> decide

def play (x : Bool × Bool) : Nat → Bool × Bool
  | 0 => x
  | n+1 => step (play x n)
theorem halfWeight (n : Nat) (t e : Bool) :
    play (t,e) (2*n) = (t,e ^^ decide (n%2 = 1)) := by
  induction n with
  | zero => simp [play]
  | succ k h =>
    rw [Nat.mul_succ, show 2*k+2 = 2*k+1+1 by omega, play, play, h, twice]
    by_cases hk : k%2 = 1
    · have h' : (k+1)%2 ≠ 1 := by omega
      simp [hk,h']
    · have h' : (k+1)%2 = 1 := by omega
      simp [hk,h']

#print axioms singleton
#print axioms twice
#print axioms halfWeight
end Charge
