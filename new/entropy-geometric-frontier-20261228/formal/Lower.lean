import Refinement

/-! Lower entropy envelope under refinement of an existing record. -/
set_option autoImplicit false
noncomputable section
namespace EntropyFrontier
open Real Set
variable {ι : Type*} [Fintype ι] {w b : ι → ℝ} {d q c : ℝ}

def localMoment (d c : ℝ) := d - (1-d) * min d c
def localLower (d c : ℝ) := (1-d) * H (min d c)

theorem lowerDual (p : Law w b d q) (hc : c ∈ Ioo (0 : ℝ) 1) :
    (1-d) * H c + B c * (d - (1-d)*c) ≤ (∑ i, w i * G (b i)) + B c * q ∧
    ((1-d) * H c + B c * (d - (1-d)*c) = (∑ i, w i * G (b i)) + B c * q ↔
      ∀ i, b i = c ∨ b i = 1) := by
  let f := fun x => (1-x) * (H c + B c * (x-c))
  have h : ∀ i ∈ Finset.univ, w i * f (b i) ≤ w i * G (b i) :=
    fun i _ => mul_le_mul_of_nonneg_left (support hc.1 hc.2 (p.range i)).1 (p.pos i).le
  have he := Finset.sum_eq_sum_iff_of_le h
  simp only [Finset.mem_univ, forall_true_left] at he
  have he' := he.trans (forall_congr' fun i =>
    (mul_right_inj' (p.pos i).ne').trans (support hc.1 hc.2 (p.range i)).2)
  have hs : (1-d)*H c + B c*(d-(1-d)*c) = (∑ i, w i * f (b i)) + B c*q := by
    have hf : (∑ i, w i * f (b i)) = (∑ i, ((w i - w i * b i) * H c +
            ((w i * b i - w i * b i ^ 2) - c * (w i - w i * b i)) * B c)) := by
      apply Finset.sum_congr rfl
      intro i _
      unfold f
      ring
    rw [hf, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
      Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum, Finset.sum_sub_distrib, p.mass, p.first, p.second]
    ring
  rw [hs, add_le_add_iff_right, add_left_inj]
  exact ⟨Finset.sum_le_sum h, he'⟩

/-- Children below the threshold must keep their parent bias exactly.
Above the threshold their only possible values are the threshold and 1. -/
theorem lowerClipped (p : Law w b d q) (hd : 0 ≤ d) (hc : c ∈ Ioo (0 : ℝ) 1) :
    localLower d c + B c * localMoment d c ≤ (∑ i, w i * G (b i)) + B c * q ∧
    (localLower d c + B c * localMoment d c = (∑ i, w i * G (b i)) + B c * q ↔
      ∀ i, b i = min d c ∨ (c ≤ d ∧ b i = 1)) := by
  unfold localLower localMoment
  rcases le_or_gt c d with h | h
  · simp only [min_eq_right h, h, true_and]
    exact lowerDual p hc
  simp only [min_eq_left h.le, not_le.mpr h, false_and, or_false]
  rw [show d - (1-d)*d = d^2 by ring]
  have hh : (1-d) * H d = G d := mul_div_cancel₀ _ (sub_ne_zero.mpr (h.trans hc.2).ne')
  rw [hh]
  have hp : B d < B c := B_strict ⟨hd, h.trans hc.2⟩ ⟨hc.1.le, hc.2⟩ h
  have hu : G d + B d * d^2 ≤ (∑ i, w i * G (b i)) + B d * q := by
    rcases hd.eq_or_lt with hd0 | hd0
    · have hf := (floorFlat p).1
      rw [bits, le_div_iff₀ (log_pos (by norm_num : (1 : ℝ) < 2))] at hf
      rw [← hd0, G_zero, B_zero]
      linarith
    · have hf := (lowerDual p ⟨hd0, h.trans hc.2⟩).1
      rw [hh, show d-(1-d)*d = d^2 by ring] at hf
      exact hf
  rcases (momentFloor p).1.eq_or_lt with he | he
  · have hf := (momentFloor p).2.mp he
    have hg : (∑ i, w i * G (b i)) = G d := by
      simp_rw [hf, ← Finset.sum_mul, p.mass, one_mul]
    rw [hg, he]
    exact ⟨le_rfl, iff_of_true rfl hf⟩
  · have hs : G d + B c*d^2 < (∑ i, w i * G (b i)) + B c*q := by
      linarith [mul_pos (sub_pos.mpr hp) (sub_pos.mpr he)]
    exact ⟨hs.le, iff_of_false hs.ne (fun hf => he.ne ((momentFloor p).2.mpr hf))⟩

/-- Explicit weights on the clipped parameter and 1. Omit zero weights. -/
theorem attainClipped (hd : d ∈ Icc (0 : ℝ) 1) (hc : c ∈ Ioo (0 : ℝ) 1) :
    let x := min d c
    let t := (1-d)/(1-x)
    0 ≤ t ∧ 0 ≤ 1-t ∧ t*x + (1-t) = d ∧ t*x^2 + (1-t) = localMoment d c ∧
    t * G x + (1-t) * G 1 = localLower d c := by
  have hx : min d c < 1 := (min_le_right _ _).trans_lt hc.2
  have hp := sub_pos.mpr hx
  have he := div_mul_cancel₀ (1-d) hp.ne'
  refine ⟨div_nonneg (sub_nonneg.mpr hd.2) hp.le,
    sub_nonneg.mpr ((div_le_one hp).mpr (sub_le_sub_left (min_le_left _ _) 1)), ?_, ?_, ?_⟩
  · linarith
  · unfold localMoment
    linarith [congrArg (fun x => min d c * x) he]
  · rw [localLower, H, G_one]; ring

section FiniteParents
variable {I : Type} [Fintype I] {J : I → Type} [∀ i, Fintype (J i)]
  {w : I → ℝ} {u b : ∀ i, J i → ℝ} {d q : I → ℝ}

theorem lowerThreshold
    (hd : ∀ i, d i ∈ Icc (0 : ℝ) 1)
    (lo : (∑ i, w i * d i ^ 2) < ∑ i, w i * q i)
    (hi : (∑ i, w i * q i) < ∑ i, w i * d i) :
    ∃ c ∈ Ioo (0 : ℝ) 1, ∑ i, w i * localMoment (d i) c = ∑ i, w i * q i := by
  let F := fun c : ℝ => ∑ i, w i * localMoment (d i) c
  have hc : Continuous F := by unfold F localMoment; fun_prop
  have h0 : F 0 = ∑ i, w i * d i := by
    apply Finset.sum_congr rfl
    intro i _
    simp [localMoment, min_eq_right (hd i).1]
  have h1 : F 1 = ∑ i, w i * d i ^ 2 := by
    apply Finset.sum_congr rfl
    intro i _
    rw [localMoment, min_eq_left (hd i).2]
    ring
  obtain ⟨a, ha, he⟩ := intermediate_value_Icc' (by norm_num : (0 : ℝ) ≤ 1) hc.continuousOn
    (show (∑ i, w i * q i) ∈ Icc (F 1) (F 0) from ⟨h1.trans_le lo.le, hi.le.trans_eq h0.symm⟩)
  exact ⟨a, ⟨lt_of_le_of_ne ha.1 (by rintro rfl; linarith),
      lt_of_le_of_ne ha.2 (by rintro rfl; linarith)⟩, he⟩

/-- Interior region strictly below the weighted parent absolute bias. -/
theorem refinementFloor (hw : ∀ i, 0 < w i)
    (p : ∀ i, Law (u i) (b i) (d i) (q i))
    (hd : ∀ i, 0 ≤ d i) (hc : c ∈ Ioo (0 : ℝ) 1)
    (budget : ∑ i, w i * localMoment (d i) c = ∑ i, w i * q i) :
    (∑ i, w i * (localLower (d i) c / log 2)) ≤ (∑ i, w i * bits (u i) (b i)) ∧
    ((∑ i, w i * (localLower (d i) c / log 2)) = (∑ i, w i * bits (u i) (b i)) ↔
      ∀ i j, b i j = min (d i) c ∨ (c ≤ d i ∧ b i j = 1)) := by
  let total := fun i => ∑ j, u i j * G (b i j)
  have h : ∀ i ∈ Finset.univ, w i * (localLower (d i) c + B c * localMoment (d i) c) ≤
      w i * (total i + B c * q i) := fun i _ =>
    mul_le_mul_of_nonneg_left (lowerClipped (p i) (hd i) hc).1 (hw i).le
  have hs := Finset.sum_le_sum h
  have he := Finset.sum_eq_sum_iff_of_le h
  simp only [Finset.mem_univ, forall_true_left] at he
  have he' := he.trans (forall_congr' fun i =>
    (mul_right_inj' (hw i).ne').trans (lowerClipped (p i) (hd i) hc).2)
  have hsum (f g : I → ℝ) :
      ∑ i, w i * (f i + B c * g i) = (∑ i, w i * f i) + B c * ∑ i, w i * g i := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [hsum total q, hsum (fun i => localLower (d i) c) (fun i => localMoment (d i) c),
    budget, add_le_add_iff_right] at hs
  rw [hsum total q, hsum (fun i => localLower (d i) c) (fun i => localMoment (d i) c),
    budget, add_left_inj] at he'
  have hl : 0 < log 2 := log_pos (by norm_num)
  simp only [bits, div_eq_mul_inv, ← mul_assoc, ← Finset.sum_mul]
  rw [mul_le_mul_iff_left₀ (inv_pos.mpr hl), mul_left_inj' (inv_pos.mpr hl).ne']
  exact ⟨hs, he'⟩

/-- Flat region, with exact equality including the transition budget. -/
theorem refinementFlat (hw : ∀ i, 0 < w i) (h1 : ∑ i, w i = 1)
    (p : ∀ i, Law (u i) (b i) (d i) (q i)) :
    1 - (∑ i, w i * q i) ≤ (∑ i, w i * bits (u i) (b i)) ∧
    (1 - (∑ i, w i * q i) = (∑ i, w i * bits (u i) (b i)) ↔
      ∀ i j, b i j = -1 ∨ b i j = 0 ∨ b i j = 1) := by
  have h : ∀ i ∈ Finset.univ, w i * (1-q i) ≤ w i * bits (u i) (b i) :=
    fun i _ => mul_le_mul_of_nonneg_left (floorFlat (p i)).1 (hw i).le
  have hs : ∑ i, w i * (1-q i) = 1 - (∑ i, w i * q i) := by
    simp_rw [mul_sub, mul_one, Finset.sum_sub_distrib, h1]
  rw [← hs, Finset.sum_eq_sum_iff_of_le h]
  simp only [Finset.mem_univ, forall_true_left]
  exact ⟨Finset.sum_le_sum h, forall_congr' fun i =>
    (mul_right_inj' (hw i).ne').trans (floorFlat (p i)).2⟩

/-- At the minimum second moment every child has the parent's bias. -/
theorem refinementInitial (hw : ∀ i, 0 < w i)
    (p : ∀ i, Law (u i) (b i) (d i) (q i))
    (budget : ∑ i, w i * d i ^ 2 = ∑ i, w i * q i) :
    (∀ i j, b i j = d i) ∧ (∑ i, w i * bits (u i) (b i)) =
      ∑ i, w i * (G (d i) / log 2) := by
  have h : ∀ i ∈ Finset.univ, w i * d i ^ 2 ≤ w i * q i :=
    fun i _ => mul_le_mul_of_nonneg_left (momentFloor (p i)).1 (hw i).le
  have hs := (Finset.sum_eq_sum_iff_of_le h).mp budget
  have he : ∀ i j, b i j = d i := fun i =>
    (momentFloor (p i)).2.mp ((mul_right_inj' (hw i).ne').mp (hs i (Finset.mem_univ i)))
  refine ⟨he, Finset.sum_congr rfl ?_⟩
  intro i _
  simp_rw [bits, he, ← Finset.sum_mul, (p i).mass, one_mul]

/-- At every budget above the transition there is an allocation to
which Sharp.attainFlat applies parent by parent. -/
theorem flatAllocation {Q : ℝ} (h1 : ∑ i, w i = 1)
    (hd : ∀ i, d i ∈ Icc (0 : ℝ) 1)
    (lo : (∑ i, w i * d i) ≤ Q) (hi : Q ≤ 1) :
    ∃ v : I → ℝ, (∀ i, d i ≤ v i ∧ v i ≤ 1) ∧ ∑ i, w i * v i = Q := by
  let F := fun t : ℝ => ∑ i, w i * (d i + t * (1-d i))
  have hf : Continuous F := by unfold F; fun_prop
  have h0 : F 0 = ∑ i, w i * d i := by simp [F]
  have he : F 1 = 1 := by simp [F, h1]
  obtain ⟨t, ht, hq⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hf.continuousOn
    (show Q ∈ Icc (F 0) (F 1) from ⟨h0.trans_le lo, hi.trans_eq he.symm⟩)
  refine ⟨fun i => d i + t * (1-d i), ?_, hq⟩
  intro i
  have hp := sub_nonneg.mpr (hd i).2
  exact ⟨le_add_of_nonneg_right (mul_nonneg ht.1 hp),
    by linarith [mul_le_of_le_one_left hp ht.2]⟩

end FiniteParents

#print axioms attainClipped
#print axioms flatAllocation
#print axioms lowerDual
#print axioms lowerClipped
#print axioms lowerThreshold
#print axioms refinementFloor
#print axioms refinementFlat
#print axioms refinementInitial
end EntropyFrontier
