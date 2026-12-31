import Std

namespace Panel18

/-- One output bit on a line. vw is the last actor's pairing on
    the once-turned signal. t hits the first actor. -/
theorem subtract (b c vw wt t w y : Bool) :
    ((y ^^ ((c ^^ b) && t)) ^^ ((vw ^^ ((c ^^ b) && wt)) && w)) ^^
       (y ^^ (vw && w)) = ((b ^^ c) && (t ^^ (wt && w))) := by
  cases b <;> cases c <;> cases vw <;> cases wt <;>
    cases t <;> cases w <;> cases y <;> decide

theorem compensate (b c : Bool) :
    ((b ^^ c) ^^ c) = b := by cases b <;> cases c <;> decide

/-- If the next bit is a thinned copy, a one needs a one behind it. -/
theorem thin (a b x : Bool) (h : b = (x && a)) (hb : b = true) : a = true := by
  rw [hb] at h
  exact (Bool.and_eq_true_iff.mp h.symm).2

def back {X : Type} (f : X → X) : Nat → X → X
  | 0, i => i
  | n+1, i => f (back f n i)

/-- Abstract cyclic proof. Every predecessor of an occupied index is
    occupied, so transitivity forces constant one. -/
theorem cycle {X : Type} (prev : X → X) (v mask : X → Bool)
    (eq : ∀ i, v i = (mask i && v (prev i)))
    (i : X) (on : v i = true) (j : X)
    (reach : ∃ n : Nat, back prev n i = j) : v j = true := by
  obtain ⟨n, rfl⟩ := reach
  induction n with
  | zero => exact on
  | succ n ih =>
    rw [back]
    exact thin _ _ _ (eq _) ih

theorem maskedColumn {X : Type} (f : X → Bool) (odd : ∃ x, f x = true)
    (w : X → Bool) (hit : Bool) (pass : ∀ i, (hit && w i) = f i) : w = f := by
  cases hit with
  | false =>
    obtain ⟨x,h⟩ := odd
    have a := pass x
    simp [h] at a
  | true => funext i; simpa using pass i

theorem missed (r s : Nat) (hr : 2 ≤ r) (hs : s < r) : s*(r-1) < r*(r-1) :=
  Nat.mul_lt_mul_of_pos_right hs (by omega)

#print axioms subtract
#print axioms cycle
#print axioms maskedColumn
end Panel18
