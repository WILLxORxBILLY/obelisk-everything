import Size16
/-! # Why only the Gaussian: a weight that reads each coordinate on its own and sees only length -/
namespace GhostParity

/-- **Maxwell (1860), proved here.** Let `φ` be the logarithm of a weight on one coordinate, continuous. If the weight of two
coordinates together depends only on their squared length, `φ x + φ y = G (x² + y²)`, then `φ` is a quadratic:
the weight is a Gaussian. -/
theorem maxwell (φ G : ℝ → ℝ) (hφ : Continuous φ) (h : ∀ x y, φ x + φ y = G (x ^ 2 + y ^ 2)) :
    ∃ a b : ℝ, ∀ x, φ x = a * x ^ 2 + b := by
  set K : ℝ → ℝ := fun s => φ (Real.sqrt s) - φ 0 with hK
  have hGs : ∀ s, 0 ≤ s → G s = φ (Real.sqrt s) + φ 0 := by
    intro s hs; have := h (Real.sqrt s) 0; rw [Real.sq_sqrt hs] at this; simpa using this.symm
  have hneg : ∀ u, u ≤ 0 → K u = 0 := by intro u hu; simp [hK, Real.sqrt_eq_zero'.2 hu]
  have hadd : ∀ s t, 0 ≤ s → 0 ≤ t → K (s + t) = K s + K t := by
    intro s t hs ht
    have e := h (Real.sqrt s) (Real.sqrt t)
    rw [Real.sq_sqrt hs, Real.sq_sqrt ht, hGs _ (add_nonneg hs ht)] at e
    simp only [hK]; linarith
  have hKc : Continuous K := (hφ.comp Real.continuous_sqrt).sub continuous_const
  -- the odd extension is additive and continuous
  set L : ℝ → ℝ := fun s => K s - K (-s) with hL
  have hLadd : ∀ s t, L (s + t) = L s + L t := by
    have key : ∀ s t, 0 ≤ s → t ≤ 0 → L (s + t) = L s + L t := by
      intro s t hs ht
      rcases le_total 0 (s + t) with hst | hst
      · have e := hadd (s + t) (-t) hst (by linarith)
        rw [show s + t + -t = s by ring] at e
        simp only [hL, hneg (-s) (by linarith), hneg t ht, hneg (-(s + t)) (by linarith)]; linarith
      · have e := hadd (-(s + t)) s (by linarith) hs
        rw [show -(s + t) + s = -t by ring] at e
        simp only [hL, hneg (-s) (by linarith), hneg t ht, hneg (s + t) hst]; linarith
    intro s t
    rcases le_total 0 s with hs | hs <;> rcases le_total 0 t with ht | ht
    · simp only [hL, hneg (-s) (by linarith), hneg (-t) (by linarith), hneg (-(s + t)) (by linarith), hadd s t hs ht]; ring
    · exact key s t hs ht
    · rw [add_comm, key t s ht hs, add_comm]
    · have e := hadd (-s) (-t) (by linarith) (by linarith)
      rw [show -s + -t = -(s + t) by ring] at e
      simp only [hL, hneg s hs, hneg t ht, hneg (s + t) (by linarith)]; linarith
  let f : ℝ →+ ℝ := AddMonoidHom.mk' L hLadd
  have hf : Continuous f := hKc.sub (hKc.comp continuous_neg)
  have hlin : ∀ s, L s = s * L 1 := by
    intro s; have := map_real_smul f hf s 1; simpa [f] using this
  refine ⟨K 1, φ 0, fun x => ?_⟩
  have hx : φ x = K (x ^ 2) + φ 0 := by
    have e1 := h x 0; have e2 := hGs (x ^ 2) (sq_nonneg x)
    have e3 : φ x + φ 0 = G (x ^ 2) := by simpa using e1
    simp only [hK]; rw [e2] at e3; linarith
  have hL1 : L 1 = K 1 := by simp [hL, hneg (-1) (by norm_num)]
  have hLx : L (x ^ 2) = K (x ^ 2) := by simp [hL, hneg (-(x ^ 2)) (by nlinarith [sq_nonneg x])]
  rw [hx, ← hLx, hlin, hL1]; ring

/-- The converse: a Gaussian product weight depends only on the squared length. -/
theorem gaussian_sees_length (a b x y : ℝ) : (a * x ^ 2 + b) + (a * y ^ 2 + b) = a * (x ^ 2 + y ^ 2) + 2 * b := by ring
end GhostParity
#print axioms GhostParity.maxwell
