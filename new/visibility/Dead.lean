import Copies
namespace Copies

theorem monotone (d r : Nat) : cap d r ≤ cap d (r+1) := by
  cases d with
  | zero => simp [cap]
  | succ d =>
    rw [cap]
    have := positive (d+1) (r+1)
    cases r with
    | zero => exact this
    | succ r =>
      have h := monotone d (r+1)
      have k := monotone d r
      rw [cap]
      omega

theorem jumps (d t r : Nat) : cap d r ≤ cap (d+t) r := by
  induction t with
  | zero => exact Nat.le_refl _
  | succ t ih =>
    cases r with
    | zero => cases d <;> simp [cap]
    | succ r => rw [← Nat.add_assoc,cap];omega

theorem truncated (s t r : Nat) : cap s (r-t) ≤ cap (s+t) r := by
  have h (a b : Nat) (p : a ≤ b) : cap s a ≤ cap s b := by
    induction p with
    | refl => exact Nat.le_refl _
    | step _ ih => exact Nat.le_trans ih (monotone s _)
  exact Nat.le_trans (h _ _ (Nat.sub_le _ _)) (jumps s t r)

-- Number of leaves disjoint from an exceptional affine subspace in an
-- adaptive test. s = exceptional dimension, t = codimension, r = budget.
-- At each genuine split, the exceptional subset either lies entirely in
-- one half, or splits equally. Ordinary halves use the previous bound.
inductive Ordinary : Nat → Nat → Nat → Nat → Prop where
  | stop {s t r} : Ordinary s t r 0
  | onMiss {s t r i j} (hit : i ≤ cap (s+t) (r+1))
      (miss : Ordinary s t r j) : Ordinary s (t+1) (r+1) (i+j)
  | onHit {s t r i j} (hit : Ordinary s t (r+1) i)
      (miss : j ≤ cap (s+t) r) : Ordinary s (t+1) (r+1) (i+j)
  | both {s t r i j} (hit : Ordinary s t (r+1) i)
      (miss : Ordinary s t r j) : Ordinary (s+1) t (r+1) (i+j)

theorem residual {s t r m} (p : Ordinary s t r m) :
    m + cap s (r-t) ≤ cap (s+t) r := by
  induction p with
  | stop => rw [Nat.zero_add];apply truncated
  | @onMiss s t r i j h _ ih =>
    rw [← Nat.add_assoc,cap,Nat.succ_sub_succ_eq_sub]
    omega
  | @onHit s t r i j _ h ih =>
    rw [← Nat.add_assoc,cap,Nat.succ_sub_succ_eq_sub]
    by_cases e : t ≤ r
    · rw [show r+1-t = r-t+1 by omega] at ih
      have := monotone s (r-t)
      omega
    · rw [show r+1-t = r-t by omega] at ih
      omega
  | @both s t r i j _ _ ih ik =>
    rw [show s+1+t = s+t+1 by omega,show cap (s+t+1) (r+1) = cap (s+t) (r+1) + cap (s+t) r by rfl]
    by_cases e : t ≤ r
    · rw [show r+1-t = r-t+1 by omega] at ih ⊢
      rw [cap]
      omega
    · rw [show r+1-t = 0 by omega,cap]
      have := positive s (r-t)
      omega

-- Successive independent tests zero on the exceptional subspace attain
-- the ordinary-leaf bound if the nonexceptional children are saturated.
theorem attained (s t r : Nat) :
    Ordinary s t r (cap (s+t) r - cap s (r-t)) := by
  induction t generalizing r with
  | zero => simp;exact Ordinary.stop
  | succ t ih =>
    cases r with
    | zero =>
      have z (d : Nat) : cap d 0 = 1 := by cases d <;> rfl
      simp only [Nat.zero_sub,z,Nat.sub_self]
      exact Ordinary.stop
    | succ r =>
      rw [← Nat.add_assoc,cap,Nat.succ_sub_succ_eq_sub,
          Nat.add_sub_assoc (truncated s t r)]
      exact Ordinary.onMiss (Nat.le_refl _) (ih r)

end Copies
#print axioms Copies.monotone
#print axioms Copies.jumps
#print axioms Copies.truncated
#print axioms Copies.residual
#print axioms Copies.attained
