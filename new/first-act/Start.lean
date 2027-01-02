import Std
namespace First
-- The one-bit join with two retained differences, applied bitwise in the realization.
def join (u v w : Bool) := (xor (xor u v) w, xor u v, xor u w)
def back (t d e : Bool) := (xor (xor t d) e, xor t e, xor t d)

theorem recovers (a b c : Bool) :
    let r := join a b c
    back r.1 r.2.1 r.2.2 = (a,b,c) := by decide +revert

theorem diagonal (a b c : Bool) :
    join (!a) (!b) (!c) = (!((join a b c).1), (join a b c).2) := by decide +revert

theorem no_pair (h : Bool → Bool → Bool)
    (sign : ∀ a b, h a b = xor a b)
    (flip : ∀ a b, h (!a) (!b) = !(h a b)) : False := by
  have t := flip false false
  simp [sign] at t

-- Coefficients in any common integer scale, or formal addends after clearing denominators.
theorem cubic (c0 c1 c2 c3 scale : Int)
    (plus : c0+c1+c2+c3 = scale) (minus : c0-c1+c2-c3 = -scale)
    (zero : c1 = 0) : c3 = scale := by omega

theorem saturated (n ss corr : Int) (bound : ss ≤ n) (unit : corr = n)
    (sq : 0 ≤ ss-2*corr+n) : ss-2*corr+n = 0 := by omega

theorem four (a b c d n : Nat) (h : a+b+c+d < n) :
    4*a<n ∨ 4*b<n ∨ 4*c<n ∨ 4*d<n := by omega

-- A sign reversal or a nonzero direction needs an additional choice of law.
theorem sign_obstruction (x : Int) (flip : x = -x) : x=0 := by omega

-- A globally equivariant map evaluated at an input fixed by g also has fixed output.
theorem stabilizer {X Y : Type} (f : X → Y) (g : X → X) (h : Y → Y)
    (comm : ∀ x, f (g x) = h (f x)) (x : X) (fix : g x = x) : h (f x) = f x := by
  rw [← comm, fix]

-- The no-first-act obstruction applies to any history semantics with a silent completion.
theorem silence {H S : Type} (admitted : H → Prop) (obs : H → S)
    (fired : H → Prop) (a b : H) (ha : admitted a) (hb : admitted b)
    (same : obs a = obs b) (quiet : ¬ fired a) (hit : fired b) :
    (¬ ∀ h, admitted h → obs h = obs a → fired h) ∧
    (¬ ∀ h, admitted h → obs h = obs a → ¬ fired h) := by
  exact ⟨fun p => quiet (p a ha rfl), fun p => p b hb same.symm hit⟩

-- Finite unrolling with no incoming supply and a quiet-preserving local update.
theorem no_source {X : Type} (zero : X) (run : Nat → X)
    (initial : run 0 = zero) (step : ∀ n, run n = zero → run (n+1) = zero) :
    ∀ n, run n = zero := by
  intro n
  induction n with
  | zero => exact initial
  | succ n ih => exact step n ih

#print axioms recovers
#print axioms diagonal
#print axioms no_pair
#print axioms cubic
#print axioms saturated
#print axioms four
#print axioms sign_obstruction
#print axioms stabilizer
#print axioms silence
#print axioms no_source
end First
