import Mathlib
/-! # Does the one store say where a thing goes next? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
A thing goes from the place x₀ to x₁ to x₂, with T ticks and then S ticks between. Its line has the length √(T² - |x₁ - x₀|²) + √(S² - |x₂ - x₁|²), for ticks count with the opposite sign (`Tick`). A place may be cut in anywhere (`Empty.content_adds`), so x₁ can be moved by a little. -/
open scoped InnerProductSpace
namespace Move
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- how the length of one piece changes, if one end is moved by s in the direction u -/
theorem piece (a u : E) (T : ℝ) (h : 0 < T ^ 2 - ‖a‖ ^ 2) : HasDerivAt (fun s : ℝ => Real.sqrt (T ^ 2 - ‖a + s • u‖ ^ 2)) (-⟪a, u⟫_ℝ / Real.sqrt (T ^ 2 - ‖a‖ ^ 2)) 0 := by
  have e : (fun s : ℝ => T ^ 2 - ‖a + s • u‖ ^ 2) = fun s => T ^ 2 - (‖a‖ ^ 2 + 2 * ⟪a, u⟫_ℝ * s + ‖u‖ ^ 2 * s ^ 2) := by
    funext s; rw [norm_add_sq_real, inner_smul_right, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]; ring
  have p : HasDerivAt (fun s : ℝ => T ^ 2 - ‖a + s • u‖ ^ 2) (-(2 * ⟪a, u⟫_ℝ)) 0 := by
    rw [e]
    have := ((((hasDerivAt_id (0 : ℝ)).const_mul (2 * ⟪a, u⟫_ℝ)).const_add (‖a‖ ^ 2)).add ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (‖u‖ ^ 2))).const_sub (T ^ 2)
    convert this using 1; simp
  have q := p.sqrt (by simpa using h.ne')
  convert q using 1
  simp only [zero_smul, add_zero]
  rw [neg_div, neg_div, mul_div_mul_left _ _ two_ne_zero]
/-- **1. If a small change of the way costs nothing, the thing goes straight on.** Where it is at two ticks fixes where it is at any later one. -/
theorem straight (x₀ x₁ x₂ : E) (T S : ℝ) (hT : 0 < T) (hS : 0 < S) (h1 : 0 < T ^ 2 - ‖x₁ - x₀‖ ^ 2) (h2 : 0 < S ^ 2 - ‖x₂ - x₁‖ ^ 2)
    (rest : ∀ u : E, HasDerivAt (fun s : ℝ => Real.sqrt (T ^ 2 - ‖(x₁ + s • u) - x₀‖ ^ 2) + Real.sqrt (S ^ 2 - ‖x₂ - (x₁ + s • u)‖ ^ 2)) 0 0) : x₂ - x₁ = (S / T) • (x₁ - x₀) := by
  set a := x₁ - x₀ with ha; set b := x₂ - x₁ with hb
  set L := Real.sqrt (T ^ 2 - ‖a‖ ^ 2) with hL; set K := Real.sqrt (S ^ 2 - ‖b‖ ^ 2) with hK
  have Lp : 0 < L := Real.sqrt_pos.2 h1; have Kp : 0 < K := Real.sqrt_pos.2 h2
  have each : ∀ u : E, ⟪K⁻¹ • b - L⁻¹ • a, u⟫_ℝ = 0 := by
    intro u
    have d := (piece a u T h1).add (piece b (-u) S h2)
    have e : (fun s : ℝ => Real.sqrt (T ^ 2 - ‖(x₁ + s • u) - x₀‖ ^ 2) + Real.sqrt (S ^ 2 - ‖x₂ - (x₁ + s • u)‖ ^ 2)) = fun s => Real.sqrt (T ^ 2 - ‖a + s • u‖ ^ 2) + Real.sqrt (S ^ 2 - ‖b + s • -u‖ ^ 2) := by
      funext s; rw [show x₁ + s • u - x₀ = a + s • u by rw [ha]; abel, show x₂ - (x₁ + s • u) = b + s • -u by rw [hb, smul_neg]; abel]
    have r := rest u; rw [e] at r
    have z := d.unique r
    rw [inner_sub_left, inner_smul_left, inner_smul_left]; simp only [conj_trivial]
    rw [inner_neg_right, ← hL, ← hK] at z
    rw [inv_mul_eq_div, inv_mul_eq_div]; rw [neg_neg, neg_div] at z; linarith
  have same : K⁻¹ • b = L⁻¹ • a := sub_eq_zero.1 (inner_self_eq_zero.1 (each _))
  have hb2 : b = (K / L) • a := by rw [div_eq_mul_inv, mul_smul, ← same, smul_smul, mul_inv_cancel₀ Kp.ne', one_smul]
  have L2 : L ^ 2 = T ^ 2 - ‖a‖ ^ 2 := Real.sq_sqrt h1.le
  have K2 : K ^ 2 = S ^ 2 - ‖b‖ ^ 2 := Real.sq_sqrt h2.le
  have nb : ‖b‖ ^ 2 = (K / L) ^ 2 * ‖a‖ ^ 2 := by rw [hb2, norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
  have sq : (K * T) ^ 2 = (S * L) ^ 2 := by
    rw [nb, div_pow] at K2; have l0 : L ^ 2 ≠ 0 := (pow_pos Lp 2).ne'
    field_simp at K2; have : ‖a‖ ^ 2 = T ^ 2 - L ^ 2 := by linarith
    rw [this] at K2; nlinarith
  have eq : K * T = S * L := by
    rcases sq_eq_sq_iff_abs_eq_abs _ _ |>.1 sq with h
    rwa [abs_of_pos (mul_pos Kp hT), abs_of_pos (mul_pos hS Lp)] at h
  rw [hb2, show K / L = S / T by rw [div_eq_div_iff Lp.ne' hT.ne']; exact eq]
/-- **2. So there is only one next place.** -/
theorem one_next (x₀ x₁ y z : E) (T S : ℝ) (hT : 0 < T) (hS : 0 < S) (h1 : 0 < T ^ 2 - ‖x₁ - x₀‖ ^ 2) (hy : 0 < S ^ 2 - ‖y - x₁‖ ^ 2) (hz : 0 < S ^ 2 - ‖z - x₁‖ ^ 2)
    (ry : ∀ u : E, HasDerivAt (fun s : ℝ => Real.sqrt (T ^ 2 - ‖(x₁ + s • u) - x₀‖ ^ 2) + Real.sqrt (S ^ 2 - ‖y - (x₁ + s • u)‖ ^ 2)) 0 0)
    (rz : ∀ u : E, HasDerivAt (fun s : ℝ => Real.sqrt (T ^ 2 - ‖(x₁ + s • u) - x₀‖ ^ 2) + Real.sqrt (S ^ 2 - ‖z - (x₁ + s • u)‖ ^ 2)) 0 0) : y = z :=
  sub_left_injective ((straight x₀ x₁ y T S hT hS h1 hy ry).trans (straight x₀ x₁ z T S hT hS h1 hz rz).symm)
/-- **3. Near matter it falls.** Ticks at x are shorter by F x. For slow things the length of the line is, but for what does not change, - F(x₁) T - (x₁ - x₀)² / 2T - (x₂ - x₁)² / 2T, in each direction. If a small change of x₁ costs nothing, the thing speeds up by the slope of F: toward where ticks are shorter. What it weighs is not in it. -/
theorem falls (F : ℝ → ℝ) (x₀ x₁ x₂ T g : ℝ) (hT : T ≠ 0) (hF : HasDerivAt F g x₁)
    (rest : HasDerivAt (fun x => -(F x) * T - (x - x₀) ^ 2 / (2 * T) - (x₂ - x) ^ 2 / (2 * T)) 0 x₁) : x₂ - 2 * x₁ + x₀ = T ^ 2 * g := by
  have d := ((hF.neg.mul_const T).sub ((((hasDerivAt_id x₁).sub_const x₀).pow 2).div_const (2 * T))).sub ((((hasDerivAt_id x₁).const_sub x₂).pow 2).div_const (2 * T))
  have e := d.unique rest
  simp only [id, Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, mul_one] at e
  field_simp at e; nlinarith
/-- **4. The lengths alone force it.** S = the store of the lengths, B its part linear in each. d = the change of the lengths that nobody sees, when the place x₁ is moved. T u = the change of the length of the thing's line under u. If the lengths obey their rule, B H u = T u, then T d = 0: to move x₁ costs the thing nothing. So "a small change of the way costs nothing" need not be asked for. -/
theorem by_the_lengths {X : Type*} [AddCommGroup X] (S : X → ℝ) (B : X → X → ℝ) (zero : S 0 = 0) (two : ∀ H u, S (H + u) = S H + B H u + S u) (T : X → ℝ) (H d : X)
    (unseen : ∀ G, S (G + d) = S G) (rule : ∀ u, B H u = T u) : T d = 0 := by
  have a := unseen 0; rw [zero_add, zero] at a
  have b := unseen H; rw [two, a] at b; rw [← rule d]; linarith
/-- **5. Without the cut it says nothing.** On a net where a thing can stand only at the places, there is no small change; and two ways round a square of links that are alike have the same length. -/
theorem tie (len : ℝ → ℝ → ℝ) (l t : ℝ) (pq qr ps sr : ℝ) (h : pq = l ∧ qr = l ∧ ps = l ∧ sr = l) : len pq t + len qr t = len ps t + len sr t := by
  obtain ⟨a, b, c, d⟩ := h; rw [a, b, c, d]
end Move
#print axioms Move.straight
#print axioms Move.one_next
#print axioms Move.falls
#print axioms Move.by_the_lengths
#print axioms Move.tie
