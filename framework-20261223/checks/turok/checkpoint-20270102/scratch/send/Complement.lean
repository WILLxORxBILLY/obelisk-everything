import Vacuum
/-! # Two protections, and exactly one of them is available

`G` has exactly one negative direction. `v` is the vacuum.
* `v†Gv > 0`: some ghost parity leaves the vacuum unchanged.
* `v†Gv < 0`: every direction at right angles to the vacuum is positive. The vacuum itself is the only ghost. -/
open Matrix Filter Topology
open scoped ComplexConjugate ComplexOrder
namespace GhostParity
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- the comparison `x†Gy` -/
noncomputable def len (G : Matrix n n ℂ) (x y : n → ℂ) : ℂ := star x ⬝ᵥ (G *ᵥ y)

omit [DecidableEq n] in
theorem len_conj {G : Matrix n n ℂ} (hG : G.IsHermitian) (x y : n → ℂ) : conj (len G x y) = len G y x :=
  gform_herm hG x y
omit [DecidableEq n] in
theorem len_real {G : Matrix n n ℂ} (hG : G.IsHermitian) (x : n → ℂ) : len G x x = ((len G x x).re : ℂ) :=
  (Complex.conj_eq_iff_re.1 (len_conj hG x x)).symm
omit [DecidableEq n] in
theorem len_expand (G : Matrix n n ℂ) (x y : n → ℂ) (c : ℂ) :
    len G (x - c • y) (x - c • y) = len G x x - c * len G x y - conj c * len G y x + conj c * c * len G y y := by
  simp only [len, star_sub, star_smul, mulVec_sub, mulVec_smul, sub_dotProduct, dotProduct_sub, smul_dotProduct,
    dotProduct_smul, smul_eq_mul, Complex.star_def]
  ring

/-- exactly one negative direction -/
def OneGhost (G : Matrix n n ℂ) : Prop :=
  ∃ e, (len G e e).re < 0 ∧ ∀ w, len G e w = 0 → w ≠ 0 → 0 < (len G w w).re

omit [DecidableEq n] in
/-- **Attraction hides the only ghost in the vacuum.** If the vacuum has negative length, everything at right
angles to it has positive length. -/
theorem rest_is_positive {G : Matrix n n ℂ} (hG : G.IsHermitian) (h1 : OneGhost G) {v : n → ℂ}
    (hv : (len G v v).re < 0) {w : n → ℂ} (hw : len G v w = 0) (hw0 : w ≠ 0) : 0 < (len G w w).re := by
  obtain ⟨e, he, hpos⟩ := h1
  by_contra hcon
  push Not at hcon
  -- some combination of v and w is at right angles to e, but has length ≤ 0
  have hwv : len G w v = 0 := by rw [← len_conj hG v w, hw, map_zero]
  by_cases hev : len G e v = 0
  · have := hpos v hev (by rintro rfl; simp [len] at hv)
    linarith
  · set c := len G e w / len G e v with hc
    have h0 : len G e (w - c • v) = 0 := by
      have : len G e (w - c • v) = len G e w - c * len G e v := by
        simp [len, mulVec_sub, mulVec_smul, dotProduct_sub, dotProduct_smul]
      rw [this, hc, div_mul_cancel₀ _ hev, sub_self]
    have hL : (len G (w - c • v) (w - c • v)).re = (len G w w).re + Complex.normSq c * (len G v v).re := by
      rw [len_expand, hw, hwv, mul_zero, mul_zero, sub_zero, sub_zero, len_real hG v, ← Complex.normSq_eq_conj_mul_self,
        ← Complex.ofReal_mul, Complex.add_re, Complex.ofReal_re, Complex.ofReal_re]
    by_cases hz : w - c • v = 0
    · have hwc : w = c • v := sub_eq_zero.1 hz
      have hc0 : c ≠ 0 := by rintro h; rw [h, zero_smul] at hwc; exact hw0 hwc
      have : len G v w = c * len G v v := by rw [hwc]; simp [len, mulVec_smul, dotProduct_smul]
      rw [this] at hw
      have := (mul_eq_zero.1 hw).resolve_left hc0
      rw [this] at hv; simp at hv
    · have := hpos _ h0 hz
      rw [hL] at this
      have := mul_nonpos_of_nonneg_of_nonpos (Complex.normSq_nonneg c) hv.le
      linarith

/-- **The other protection.** If the vacuum has positive length, some ghost parity leaves it unchanged. -/
theorem positive_vacuum_has_parity {G : Matrix n n ℂ} (hG : G.IsHermitian) (h1 : OneGhost G) {v : n → ℂ}
    (hv : 0 < (len G v v).re) : ∃ κ, IsGhostParity G κ ∧ κ *ᵥ v = v := by
  obtain ⟨e, he, hpos⟩ := id h1
  have hvv : len G v v ≠ 0 := by intro h; rw [h] at hv; simp at hv
  -- the part of e at right angles to v is still negative
  set c := len G v e / len G v v with hc
  set f := e - c • v with hf
  have hvf : len G v f = 0 := by
    have : len G v f = len G v e - c * len G v v := by
      simp [hf, len, mulVec_sub, mulVec_smul, dotProduct_sub, dotProduct_smul]
    rw [this, hc, div_mul_cancel₀ _ hvv, sub_self]
  have hfv : len G f v = 0 := by rw [← len_conj hG v f, hvf, map_zero]
  have hff : (len G f f).re < 0 := by
    have e1 : e = f - (-c) • v := by rw [hf]; simp
    have : (len G e e).re = (len G f f).re + Complex.normSq c * (len G v v).re := by
      rw [e1, len_expand, hfv, hvf, mul_zero, mul_zero, sub_zero, sub_zero, len_real hG v,
        ← Complex.normSq_eq_conj_mul_self, ← Complex.ofReal_mul, Complex.add_re, Complex.ofReal_re, Complex.ofReal_re,
        Complex.normSq_neg]
    have h2 := mul_nonneg (Complex.normSq_nonneg c) hv.le
    linarith
  set r := (len G f f).re with hr
  have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hff.ne
  have hfr : len G f f = (r : ℂ) := len_real hG f
  -- reflect f
  let κ : Matrix n n ℂ := 1 - (2 / (r : ℂ)) • vecMulVec f (star f ᵥ* G)
  have act : ∀ w, κ *ᵥ w = w - (2 / (r : ℂ) * len G f w) • f := by
    intro w
    have : vecMulVec f (star f ᵥ* G) *ᵥ w = len G f w • f := by
      rw [vecMulVec_mulVec, ← dotProduct_mulVec]; ext i; simp [len, mul_comm]
    change (1 - (2 / (r : ℂ)) • vecMulVec f (star f ᵥ* G)) *ᵥ w = _
    rw [sub_mulVec, one_mulVec, smul_mulVec, this, smul_smul]
  have ff : κ *ᵥ f = -f := by
    rw [act, hfr, div_mul_cancel₀ _ hr0]; ext i; simp; ring
  have fix : κ *ᵥ v = v := by rw [act, hfv, mul_zero, zero_smul, sub_zero]
  have lf : ∀ w, len G f (κ *ᵥ w) = - len G f w := by
    intro w
    have : len G f (κ *ᵥ w) = len G f w - (2 / (r : ℂ) * len G f w) * len G f f := by
      rw [act]; simp [len, mulVec_sub, mulVec_smul, dotProduct_sub, dotProduct_smul]
    rw [this, hfr]; field_simp; ring
  refine ⟨κ, ⟨?_, ?_⟩, fix⟩
  · refine Matrix.toLin'.injective (LinearMap.ext fun w => ?_)
    rw [Matrix.toLin'_apply, Matrix.toLin'_apply, ← mulVec_mulVec, one_mulVec, act (κ *ᵥ w), lf, act w]
    ext i; simp
  · have herm : (G * κ).IsHermitian := by
      change (G * (1 - (2 / (r : ℂ)) • vecMulVec f (star f ᵥ* G))).IsHermitian
      have hs : star f ᵥ* G = star (G *ᵥ f) := by rw [star_mulVec, hG.eq]
      have : G * (1 - (2 / (r : ℂ)) • vecMulVec f (star f ᵥ* G)) = G - (2 / (r : ℂ)) • vecMulVec (G *ᵥ f) (star (G *ᵥ f)) := by
        rw [Matrix.mul_sub, Matrix.mul_one, Matrix.mul_smul, Matrix.mul_vecMulVec, hs]
      rw [this]
      refine hG.sub ?_
      rw [IsHermitian, conjTranspose_smul, conjTranspose_vecMulVec, star_star]
      congr 1; simp
    refine Matrix.PosDef.of_dotProduct_mulVec_pos herm (fun w hw => ?_)
    -- split w = a f + u with u at right angles to f
    set a := len G f w / (r : ℂ) with ha
    set u := w - a • f with hu
    have hfu : len G f u = 0 := by
      have : len G f u = len G f w - a * len G f f := by
        simp [hu, len, mulVec_sub, mulVec_smul, dotProduct_sub, dotProduct_smul]
      rw [this, hfr, ha, div_mul_cancel₀ _ hr0, sub_self]
    have huf : len G u f = 0 := by rw [← len_conj hG f u, hfu, map_zero]
    have hval : star w ⬝ᵥ ((G * κ) *ᵥ w) = (((len G u u).re + Complex.normSq a * (-r) : ℝ) : ℂ) := by
      have k1 : κ *ᵥ w = u - a • f := by
        rw [act, hu, ha]; ext i; simp; ring
      have w1 : w = u + a • f := by rw [hu]; simp
      rw [← mulVec_mulVec, k1]
      have : star w ⬝ᵥ (G *ᵥ (u - a • f)) = len G u u - a * len G u f + conj a * len G f u - conj a * a * len G f f := by
        conv_lhs => rw [w1]
        simp only [len, star_add, star_smul, mulVec_sub, mulVec_smul, add_dotProduct, dotProduct_sub, smul_dotProduct,
          dotProduct_smul, smul_eq_mul, Complex.star_def]
        ring
      rw [this, huf, hfu, hfr, ← Complex.normSq_eq_conj_mul_self, Complex.ofReal_add, ← len_real hG u]; push_cast; ring
    rw [hval]
    have : 0 < (len G u u).re + Complex.normSq a * (-r) := by
      by_cases hu0 : u = 0
      · have ha0 : a ≠ 0 := by
          rintro h; apply hw
          have : w = u + a • f := by rw [hu]; simp
          rw [this, hu0, h]; simp
        have := mul_pos (Complex.normSq_pos.2 ha0) (neg_pos.2 hff)
        rw [hu0]; simpa [len] using this
      · have p1 := rest_is_positive hG h1 hff hfu hu0
        have := mul_nonneg (Complex.normSq_nonneg a) (neg_pos.2 hff).le
        linarith
    exact_mod_cast this

/-- **Exactly one protection.** With one negative direction and a nonzero vacuum `v`:
ghost parity can fix the vacuum iff its length is positive; the rest is ghost-free iff its length is negative. -/
theorem two_protections {G : Matrix n n ℂ} (hG : G.IsHermitian) (h1 : OneGhost G) {v : n → ℂ} (hv : v ≠ 0) :
    ((∃ κ, IsGhostParity G κ ∧ κ *ᵥ v = v) ↔ 0 < (len G v v).re) ∧
      ((∀ w, len G v w = 0 → w ≠ 0 → 0 < (len G w w).re) ↔ (len G v v).re < 0) := by
  refine ⟨⟨fun ⟨κ, hκ, hf⟩ => fixed_state_is_positive hκ hv hf, positive_vacuum_has_parity hG h1⟩,
    ⟨fun h => ?_, fun h w hw hw0 => rest_is_positive hG h1 h hw hw0⟩⟩
  by_contra hcon
  push Not at hcon
  rcases hcon.lt_or_eq with hp | h0
  · -- positive: the reflected direction is a ghost at right angles to v
    obtain ⟨e, he, -⟩ := h1
    have hvv : len G v v ≠ 0 := by intro h'; rw [h'] at hp; simp at hp
    set c := len G v e / len G v v with hc
    have hvf : len G v (e - c • v) = 0 := by
      have : len G v (e - c • v) = len G v e - c * len G v v := by
        simp [len, mulVec_sub, mulVec_smul, dotProduct_sub, dotProduct_smul]
      rw [this, hc, div_mul_cancel₀ _ hvv, sub_self]
    have hne : e - c • v ≠ 0 := by
      intro h'
      have e1 : e = c • v := sub_eq_zero.1 h'
      have : (len G e e).re = Complex.normSq c * (len G v v).re := by
        have : len G e e = conj c * c * len G v v := by
          rw [e1]; simp [len, star_smul, mulVec_smul, smul_dotProduct, dotProduct_smul]; ring
        rw [this, len_real hG v, ← Complex.normSq_eq_conj_mul_self, ← Complex.ofReal_mul, Complex.ofReal_re, Complex.ofReal_re]
      have := mul_nonneg (Complex.normSq_nonneg c) hp.le
      linarith
    have hpos := h _ hvf hne
    have hfv : len G (e - c • v) v = 0 := by rw [← len_conj hG v, hvf, map_zero]
    have e1 : e = (e - c • v) - (-c) • v := by simp
    have : (len G e e).re = (len G (e - c • v) (e - c • v)).re + Complex.normSq c * (len G v v).re := by
      conv_lhs => rw [e1]
      rw [len_expand, hfv, hvf, mul_zero, mul_zero, sub_zero, sub_zero, len_real hG v,
        ← Complex.normSq_eq_conj_mul_self, ← Complex.ofReal_mul, Complex.add_re, Complex.ofReal_re, Complex.ofReal_re,
        Complex.normSq_neg]
    have := mul_nonneg (Complex.normSq_nonneg c) hp.le
    linarith
  · have hvv : len G v v = 0 := by rw [len_real hG v, ← h0]; simp
    have := h v hvv hv
    linarith

/-- **Falling too fast needs a ghost.** A response `Σ rᵢ/(z - sᵢ)` that falls faster than `1/z`, and has one
positive part, has a negative part. -/
theorem fast_fall_needs_ghost {ι : Type*} [Fintype ι] (r s : ι → ℝ)
    (h : Tendsto (fun z : ℝ => z * ∑ i, r i / (z - s i)) atTop (𝓝 0)) (hp : ∃ i, 0 < r i) : ∃ j, r j < 0 := by
  have lim : Tendsto (fun z : ℝ => z * ∑ i, r i / (z - s i)) atTop (𝓝 (∑ i, r i)) := by
    have : (fun z : ℝ => z * ∑ i, r i / (z - s i)) = fun z => ∑ i, r i * (z / (z - s i)) := by
      funext z; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [this]
    refine tendsto_finsetSum _ fun i _ => ?_
    have h1 : Tendsto (fun z : ℝ => z / (z - s i)) atTop (𝓝 1) := by
      have h2 : Tendsto (fun z : ℝ => 1 + s i * (z - s i)⁻¹) atTop (𝓝 (1 + s i * 0)) :=
        tendsto_const_nhds.add (tendsto_const_nhds.mul (tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right _ (-s i) tendsto_id)))
      rw [mul_zero, add_zero] at h2
      refine h2.congr' ?_
      filter_upwards [eventually_gt_atTop (s i)] with z hz
      have : z - s i ≠ 0 := sub_ne_zero.2 hz.ne'
      field_simp; ring
    simpa using h1.const_mul (r i)
  have h0 := tendsto_nhds_unique lim h
  by_contra hcon
  push Not at hcon
  obtain ⟨i, hi⟩ := hp
  have := Finset.sum_pos' (fun j _ => hcon j) ⟨i, Finset.mem_univ i, hi⟩
  linarith
end GhostParity
#print axioms GhostParity.two_protections
#print axioms GhostParity.fast_fall_needs_ghost
