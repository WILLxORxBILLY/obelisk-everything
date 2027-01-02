import Reconstruct

/-! A nonnegative response with a null direction is a transition weight
up to an overall scale. The exchanges alone recover that scale from the
four scores of one orbit. -/
namespace Forcing.Reconstruction
noncomputable section

theorem trace_pair (p q x y : ℝ) (v : V) :
    score (obs p q x y) v + score (obs p q x y) (antipode v) = (p+q)*n v := by
  simp only [score,obs,antipode,dot,n]; ring

theorem trace_twirl (p q x y : ℝ) (v : V) :
    score (obs p q x y) v + score (obs p q x y) (X v) +
      score (obs p q x y) (Z v) + score (obs p q x y) (X (Z v)) = 2*(p+q)*n v := by
  simp only [score,obs,X,Z,dot,n]; ring

variable {p q x y : ℝ} {u : V}

theorem positive_trace (pos : ∀ v, 0 ≤ score (obs p q x y) v)
    (nonzero : ∃ v, score (obs p q x y) v ≠ 0) : 0 < p + q := by
  obtain ⟨v,hv⟩ := nonzero
  have t : 0 < (p+q)*n v := by
    rw [← trace_pair p q x y v]
    exact add_pos_of_pos_of_nonneg (lt_of_le_of_ne (pos v) (Ne.symm hv)) (pos _)
  have m : 0 ≤ n v := by
    simp only [n,dot,← sq]
    positivity
  exact pos_of_mul_pos_left t m

theorem sharp_ray (pos : ∀ v, 0 ≤ score (obs p q x y) v) (hu : n u = 1)
    (hz : score (obs p q x y) u = 0) (v : V) :
    score (obs p q x y) v = (p+q)*transition (antipode u) v := by
  have hit := trace_pair p q x y u
  rw [hu,hz,zero_add,mul_one] at hit
  rcases (show 0 ≤ p+q by rw [← hit]; exact pos _).eq_or_lt with zero | t
  · have sum := trace_pair p q x y v
    rw [← zero,zero_mul] at sum ⊢
    linarith only [sum,pos v,pos (antipode v)]
  let A := obs (p/(p+q)) (q/(p+q)) (x/(p+q)) (y/(p+q))
  have s : Sym A := sym_obs _ _ _ _
  have ord : NoOrder A := (complex_iff s).mpr ⟨_,_,_,_,rfl⟩
  have div (r : V) : score A r = score (obs p q x y) r / (p+q) := by
    simp only [score,A,obs,dot,div_eq_mul_inv]; ring
  have cal : Calibrated (antipode u) (score A) := by
    refine ⟨fun r => ?_,?_,?_⟩
    · rw [div r]
      refine ⟨div_nonneg (pos r) t.le,(div_le_iff₀ t).mpr ?_⟩
      rw [mul_comm,← trace_pair p q x y r]
      exact le_add_of_nonneg_right (pos _)
    · rw [div,hit,div_self t.ne']
    · have flip : score (obs p q x y) (antipode (antipode u)) = score (obs p q x y) u := by
        simp only [score,obs,dot,antipode]; ring
      rw [div,flip,hz,zero_div]
  have eq := unique_weight s ord ((antipode_values u).1.trans hu) cal
  rw [← eq,div,mul_div_cancel₀ _ t.ne']

theorem sharp_trace_pos (pos : ∀ v, 0 ≤ score (obs p q x y) v) (hu : n u = 1)
    (hz : score (obs p q x y) u = 0) (nonzero : ∃ v, score (obs p q x y) v ≠ 0) :
    0 < p+q := by
  obtain ⟨v,hv⟩ := nonzero
  have h := lt_of_le_of_ne (pos v) (Ne.symm hv)
  rw [sharp_ray pos hu hz] at h
  exact pos_of_mul_pos_left h (by unfold transition; positivity)

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.trace_pair
#print axioms Forcing.Reconstruction.trace_twirl
#print axioms Forcing.Reconstruction.positive_trace
#print axioms Forcing.Reconstruction.sharp_ray
#print axioms Forcing.Reconstruction.sharp_trace_pos
