import Std
namespace Echo
variable {A X S : Type}
-- Test the outcome of a common prefix and the reversal of one candidate.
def returns (read : A → X → Int) (z : A) (p : Int) (reference w : X) :=
  p + read z w - read z reference - p = 0

theorem pullback (read : A → X → Int) (p : A → Int) (w v : X) :
    (∀ z r, returns read z (p z) r w ↔ returns read z (p z) r v) ↔
    (∀ z, read z w = read z v) := by
  constructor
  · intro h z
    have e := (h z w).mp (by unfold returns; omega)
    unfold returns at e
    omega
  · intro h z r
    unfold returns
    rw [h]

-- The Gram calculation gives 2 times a second probe sum minus the row total.
theorem incidence (q : Int) (pos : q ≠ 0) (u : X → A → Int)
    (read : A → X → Int) (rebuild : (A → Int) → A → Int)
    (gram : ∀ w i, rebuild (fun z => read z w) i = q * u w i)
    (p : A → Int) (w v : X)
    (tests : ∀ z r, returns read z (p z) r w ↔ returns read z (p z) r v) :
    u w = u v := by
  have e := funext ((pullback read p w v).mp tests)
  funext i
  have h := congrArg (fun f => rebuild f i) e
  simp only [gram] at h
  exact Int.eq_of_mul_eq_mul_left pos h

-- A row of the quadratic kernel, after removing its constant component.
theorem square (r : Int) (d b : Int)
    (h : 5*b = 4*d) (g : 5*(r*d) = 4*b) : d=0 := by
  have m : 25*(r*d) = 16*d := by omega
  have a : (25*r-16)*d = 0 := by rw [Int.sub_mul,Int.mul_assoc]; omega
  rcases Int.mul_eq_zero.mp a with t|t
  · omega
  · exact t

def it (f : S → S) : Nat → S → S
  | 0,x => x
  | n+1,x => f (it f n x)
theorem orbit (f : S → S) (inj : ∀ x y, f x = f y → x = y) (s : S)
    (cut : ∀ n, it f (n+1) s ≠ s) :
    ∀ n m, it f n s = it f m s → n=m := by
  intro n
  induction n with
  | zero =>
    intro m h
    cases m with
    | zero => rfl
    | succ k => exact False.elim (cut k h.symm)
  | succ n ih =>
    intro m h
    cases m with
    | zero => exact False.elim (cut n h)
    | succ m => exact congrArg Nat.succ (ih m (inj _ _ h))
#print axioms pullback
#print axioms incidence
#print axioms square
#print axioms orbit
end Echo
