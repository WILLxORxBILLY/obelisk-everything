import Sum

/-!
The coefficient line of a coherent combination is unchanged by interchanging
two inputs. No coefficient, preferred branch or ordering is specified.
-/
namespace Obelisk.Bisection
open scoped Quaternion
noncomputable section

def SwapStable (a b : ℝ) : Prop :=
  (a ≠ 0 ∨ b ≠ 0) ∧ ∃ c : ℝ, b = c*a ∧ a = c*b

theorem swap_iff (a b : ℝ) :
    SwapStable a b ↔ a ≠ 0 ∧ (b = a ∨ b = -a) := by
  constructor
  · rintro ⟨hne,c,hb,ha⟩
    have nz : a ≠ 0 := by
      intro h
      rw [h,mul_zero] at hb
      exact hne.elim (fun k => k h) (fun k => k hb)
    have h : a^2 = b^2 := by
      linear_combination a * ha - b * hb
    exact ⟨nz,sq_eq_sq_iff_eq_or_eq_neg.mp h.symm⟩
  · rintro ⟨hn,h|h⟩
    · exact ⟨Or.inl hn,1,by simp [h]⟩
    · exact ⟨Or.inl hn,-1,by simp [h]⟩

/-- A representative of the coefficient line can be chosen with stay
coefficient one. Its normalized square acts as the original control on
the response frame, since conjugation ignores the central sign. -/
theorem swap_half {a b : ℝ} (h : SwapStable a b)
    {u : ℍ} (hu : ‖u‖ = 1) (hp : u ≠ 1) (hn : u ≠ -1) :
    ∃ v : ℍ, ‖v‖ = 1 ∧ (v^2 = u ∨ v^2 = -u) ∧
      ∃ t : ℝ, t ≠ 0 ∧ a • (1 : ℍ) + b • u = t • v := by
  obtain ⟨nz,alt⟩ := (swap_iff a b).mp h
  have line (w : ℍ) (hw : w ≠ -1) :
      ∃ t : ℝ, t ≠ 0 ∧ a • (1 : ℍ) + a • w = t • bisect w := by
    have ne : 1 + w ≠ 0 := by
      intro e
      exact hw (eq_neg_of_add_eq_zero_left ((add_comm w 1).trans e))
    refine ⟨a * ‖1+w‖, mul_ne_zero nz (norm_ne_zero_iff.mpr ne), ?_⟩
    rw [bisect, NormedSpace.normalize, mul_smul, smul_inv_smul₀ (norm_ne_zero_iff.mpr ne), smul_add]
  rcases alt with rfl|e
  · obtain ⟨unit,root,_⟩ := bisect_spec hu hn
    exact ⟨bisect u,unit,Or.inl root,line u hn⟩
  · have ne : -u ≠ -1 := fun eq => hp (neg_injective eq)
    obtain ⟨unit,root,_⟩ := bisect_spec (show ‖-u‖ = 1 by rwa [norm_neg]) ne
    refine ⟨bisect (-u),unit,Or.inr root,?_⟩
    simpa only [e,neg_smul,smul_neg] using line (-u) ne
end
end Obelisk.Bisection
#print axioms Obelisk.Bisection.swap_iff
#print axioms Obelisk.Bisection.swap_half
