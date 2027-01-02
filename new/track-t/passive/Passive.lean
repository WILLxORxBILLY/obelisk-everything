import Std

namespace TrackT.Passive

-- Interior identity from the face currents, with both cut substitutions cleared.
theorem localFace (i a d l r lam : Rat)
    (u : (2*i+1)*2*l = (2*i+1)*d - 2*a)
    (v : (2*i+1)*2*r = (2*i+1)*d + 2*a)
    (e : lam*a = 4*i*l - 4*(i+1)*r) (h : 2*i+1 ≠ 0) :
    (lam+4)*a = -2*d := by
  have z : (2*i+1)*((lam+4)*a+2*d)=0 := by grind
  have z' := (Rat.mul_eq_zero.mp z).resolve_left h
  grind

theorem profile (k c x y : Rat) (h : (k+c)*y=(k-c)*x) :
    k*(y-x) = -c*(y+x) := by grind

theorem telescope (k c : Rat) :
    k*(k-c)-(k-1)*(k-1+c)=(1-c)*(2*k-1) := by grind

theorem baseline (k c : Rat) :
    -2*k^3*(1-2*c)+2*k*(k-c)*(k+c)=2*k*c*(2*k^2-c) := by grind

theorem wall (n c : Rat) :
    (2*(2*n-1)*(1-c)+(n-1)*(2*c-1))*(n-1-c)-(2*n-1)^2*(1-c)
      = 2*c^2*n+2*c*n^2-5*c*n+2*c-n^2 := by grind

theorem diagonal (i : Rat) :
    2*(4*(i+1)+4*i)=8*(2*i+1) := by grind

-- Equality of the two leading cuts forces the surviving residue to vanish.
theorem pairCancel (x y z : Rat) (a : x = y - z) (b : y = z) : x=0 := by grind

-- M_K = -t + K z_K with the interior contribution subtracted once.
theorem finalSum (k m t d z a : Rat)
    (hm : 2*m = 2*a-z-d) (hd : d = 2*t+2*a-(2*k+1)*z) :
    m = -t+k*z := by grind

-- If a prefix kernel stays equal to its successor, it is invariant under further steps.
theorem stall {V Y : Type} (L : V → V) (R : V → Y) (zero : Y)
    (m : Nat)
    (stop : ∀ x, (∀ j ≤ m, R (Nat.repeat L j x) = zero) →
      R (Nat.repeat L (m+1) x) = zero)
    (x : V) (hx : ∀ j ≤ m, R (Nat.repeat L j x) = zero)
    (k : Nat) : R (Nat.repeat L k x) = zero := by
  induction k generalizing x with
  | zero => exact hx 0 (Nat.zero_le m)
  | succ k ih =>
    have step (n : Nat) (v : V) : Nat.repeat L (n+1) v = Nat.repeat L n (L v) := by
      induction n with
      | zero => rfl
      | succ n h => exact congrArg L h
    rw [step]
    apply ih
    intro j hj
    rw [← step]
    by_cases h : j=m
    · subst j
      exact stop x hx
    · exact hx (j+1) (by omega)

#print axioms localFace
#print axioms profile
#print axioms telescope
#print axioms baseline
#print axioms wall
#print axioms diagonal
#print axioms pairCancel
#print axioms finalSum
#print axioms stall
end TrackT.Passive
