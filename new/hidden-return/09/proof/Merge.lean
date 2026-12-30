import OneWait
namespace Merge
open OneWait

-- On a finite preparation nonnegative defects of total zero vanish on support.
theorem strict (w h : Nat → Rat) (n : Nat) (pos : ∀ i, i<n → 0 < w i)
    (nn : ∀ i, i<n → 0 ≤ h i) (zero : total w h n ≤ 0) :
    ∀ i, i<n → h i = 0 := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    rw [total] at zero
    have p := pos n (by omega)
    have a := nn n (by omega)
    have := Rat.mul_nonneg (show 0 ≤ w n by grind) a
    have old := ih (fun i hi => pos i (by omega)) (fun i hi => nn i (by omega)) (by grind)
    have z : ∀ j, j ≤ n → total w h j = 0 := by
      intro j; induction j with
      | zero => simp [total]
      | succ j h1 =>
        intro hj
        rw [total,old j (by omega),h1 (by omega)]
        grind
    have := z n (by omega)
    intro i hi
    by_cases e : i=n
    · subst i
      by_cases g : 0 < h n
      · have := Rat.mul_pos p g; grind
      · grind
    · exact old i (by omega)

-- t,x,y are 0/1 indicators. k is a common lower event.
theorem gate (t x y k : Rat)
    (d : t*x-k=0) (e : t*y-k=0) (yes : t=1) : x=y := by grind

-- b,w are signs relative to R. t is the selected event and k is t*(b+1)/2.
theorem switched (b w t k : Rat) (ks : 2*k=t*(b+1))
    (eq : w = 4*k-2*t-b) : w=(2*t-1)*b := by grind

-- The selected half already has zero mismatch. The all-lag pin transfers
-- the same correlation to the complement. No independence assumption.
theorem transfer (p a b z : Nat → Rat) (n : Nat)
    (unit : ∀ i, a i*a i=1)
    (selected : ∀ i, z i=1 → a i=b i)
    (sign : ∀ i, z i=1 ∨ z i= -1) :
    total p (fun i => 1-a i*b i) n =
      total p (fun i => a i*(z i*b i)) n - total p z n := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih =>
    simp only [total]
    have h := unit n
    rcases sign n with e|e
    · have k := selected n e
      grind
    · grind

theorem restored (p a b z : Nat → Rat) (n : Nat)
    (pos : ∀ i, i<n → 0 < p i)
    (ax : ∀ i, a i=1 ∨ a i= -1) (bx : ∀ i, b i=1 ∨ b i= -1)
    (selected : ∀ i, z i=1 → a i=b i) (sgn : ∀ i, z i=1 ∨ z i= -1)
    (mask : total p (fun i => a i*(z i*b i)) n=0)
    (balance : total p z n=0) : ∀ i, i<n → a i=b i := by
  have h := transfer p a b z n (by intro i; have := ax i; grind) selected sgn
  rw [mask,balance] at h
  have k := strict p (fun i => 1-a i*b i) n pos
    (by intro i _; rcases ax i with e|e <;> rcases bx i with g|g <;> rw [e,g] <;> grind only) (by rw [h]; grind only)
  intro i hi
  have hit := k i hi
  rcases ax i with e|e <;> rcases bx i with g|g <;> rw [e,g] at hit ⊢ <;> first | rfl | exact absurd hit (by grind only)
#print axioms strict
#print axioms gate
#print axioms switched
#print axioms transfer
#print axioms restored
end Merge
