import Std
namespace ReturningAudit

theorem cutMinority (a b : Rat) (ha : 0 ≤ a) (h : a ≤ b) :
    a * (a+b) ≤ 2 * a * b := by
  have := Rat.mul_nonneg ha (show 0 ≤ b - a by grind)
  grind

theorem monotonePeel (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a*a + b*b ≤ (a+b)*(a+b) := by
  have := Rat.mul_nonneg ha hb
  grind

theorem branchCharge (small w f : Rat) (h : small ≤ w) (hf : 0 ≤ f) :
    small*f ≤ w*f := by
  have := Rat.mul_nonneg (show 0 ≤ w - small by grind) hf
  grind

theorem oneStep (m loss lam : Rat) (h : m ≤ loss) (hl : 0 ≤ lam) :
    1 + lam * (m - loss) ≤ 1 := by
  have := Rat.mul_nonneg hl (show 0 ≤ loss - m by grind)
  grind

theorem robustThreshold (raw observed b r : Nat) (h : observed ≤ raw + b)
    (trigger : r + b ≤ observed) : r ≤ raw := by omega

theorem pathCut (n : Nat) (c : Nat → Bool) (h : c n ≠ c 0) :
    ∃ j, j < n ∧ c (j+1) ≠ c j := by
  induction n with
  | zero => exact (h rfl).elim
  | succ n ih =>
    by_cases a : c (n+1) = c n
    · obtain ⟨j, hj, hv⟩ := ih (a ▸ h)
      exact ⟨j, by omega, hv⟩
    · exact ⟨n, by omega, a⟩

#print axioms cutMinority
#print axioms monotonePeel
#print axioms branchCharge
#print axioms oneStep
#print axioms robustThreshold
#print axioms pathCut
end ReturningAudit
