import Sharp
import Obelisk.Recovery

/-!
A refinement is viewed behind one attained old record at a time. The child biases
must average back to the parent. The sign can be reversed within a parent to put the
parent mean in [0,1]. The theorem permits nonuniform and unequal child lists.
-/
set_option autoImplicit false
noncomputable section
namespace EntropyFrontier
open Real Set
variable {ι : Type*} [Fintype ι] {w b : ι → ℝ} {d q c : ℝ}

theorem residual (p : Law w b d q) :
    q - d^2 = ∑ i, w i * (b i - d)^2 := by
  calc
    q - d^2 = ∑ i, ((w i * b i^2 - (w i * b i) * (2*d)) + w i * d^2) := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.sum_mul,
        p.second, p.first, p.mass]
      ring
    _ = _ := by apply Finset.sum_congr rfl; intro i _; ring

theorem momentFloor (p : Law w b d q) :
    d^2 ≤ q ∧ (d^2 = q ↔ ∀ i, b i = d) := by
  have hw : ∀ i ∈ Finset.univ, (0 : ℝ) ≤ w i * (b i - d)^2 :=
    fun i _ => mul_nonneg (p.pos i).le (sq_nonneg _)
  have hf := Finset.sum_eq_sum_iff_of_le hw
  simp only [Finset.sum_const_zero, ← residual p, Finset.mem_univ, forall_true_left] at hf
  have h0 : 0 ≤ q-d^2 := by rw [residual p]; exact Finset.sum_nonneg hw
  refine ⟨by linarith, ?_⟩
  rw [show d^2 = q ↔ 0 = q - d^2 by constructor <;> intro h <;> linarith, hf]
  apply forall_congr'
  intro i
  rw [eq_comm, mul_eq_zero, or_iff_right (p.pos i).ne', sq_eq_zero_iff, sub_eq_zero]

theorem momentTop (p : Law w b d q) :
    q ≤ 1 ∧ (q = 1 ↔ ∀ i, |b i| = 1) := by
  have hw : ∀ i ∈ Finset.univ, w i * b i ^ 2 ≤ w i := by
    intro i _
    exact mul_le_of_le_one_right (p.pos i).le (by nlinarith [(p.range i).1, (p.range i).2])
  have hs := Finset.sum_le_sum hw
  have he := Finset.sum_eq_sum_iff_of_le hw
  rw [p.second, p.mass] at hs he
  simp only [Finset.mem_univ, forall_true_left] at he
  refine ⟨hs, he.trans (forall_congr' fun i => ?_)⟩
  calc
    _ ↔ b i ^ 2 = 1 := by
      conv_rhs => rw [← mul_right_inj' (p.pos i).ne', mul_one]
    _ ↔ |b i| = 1 := by rw [← sq_abs]; constructor <;> intro h <;> nlinarith [abs_nonneg (b i)]

theorem fixedSecond (p : Law w b d q) {a : ℝ} (hf : ∀ i, |b i| = a) :
    q = a^2 ∧ ∑ i, w i * G (b i) = G a := by
  have hg := fixedMagnitude p hf
  rw [bits, div_left_inj₀ (log_pos (by norm_num : (1 : ℝ) < 2)).ne'] at hg
  refine ⟨?_, hg⟩
  have he : ∀ i, b i^2 = a^2 := fun i => by rw [← sq_abs, hf]
  simp_rw [← p.second, he, ← Finset.sum_mul, p.mass, one_mul]

private theorem priceNonneg (hd : d ∈ Ico (0 : ℝ) 1) : 0 ≤ price d := by
  have h := log_le_log (show 0 < 1-(1+d)/2 by linarith [hd.2])
    (show 1-(1+d)/2 ≤ (1+d)/2 by linarith [hd.1])
  exact div_nonneg (sub_nonneg.mpr h) (by linarith [hd.1])

private theorem zeroPrice (p : Law w b d q) :
    (∑ i, w i * G (b i)) ≤ G 0 ∧
    ((∑ i, w i * G (b i)) = G 0 ↔ ∀ i, |b i| = 0) := by
  have hw : ∀ i ∈ Finset.univ, w i * G (b i) ≤ w i * log 2 :=
    fun i _ => mul_le_mul_of_nonneg_left binEntropy_le_log_two (p.pos i).le
  have hs := Finset.sum_le_sum hw
  have he := Finset.sum_eq_sum_iff_of_le hw
  rw [← Finset.sum_mul, p.mass, one_mul] at hs he
  simp only [Finset.mem_univ, forall_true_left] at he
  rw [G_zero]
  refine ⟨hs, he.trans (forall_congr' fun i => ?_)⟩
  rw [mul_right_inj' (p.pos i).ne', G, binEntropy_eq_log_two, abs_eq_zero]
  constructor <;> intro h <;> linarith

/-- Parent-level dual certificate. The convention price 0 = 0 suffices at zero. -/
theorem clippedSupport (p : Law w b d q) (hd : d ∈ Icc (0 : ℝ) 1)
    (hc : c ∈ Ico (0 : ℝ) 1) :
    (∑ i, w i * G (b i)) + price c * q ≤ objective c (max d c) ∧
    ((∑ i, w i * G (b i)) + price c * q = objective c (max d c) ↔
     ∀ i, |b i| = max d c) := by
  rcases le_or_gt d c with h | h
  · rw [max_eq_right h]
    rcases hc.1.eq_or_lt with h0 | h0
    · rw [← h0, objective, show price 0 = 0 by simp [price], zero_mul, zero_mul, add_zero, add_zero]
      exact zeroPrice p
    · exact upperSum p ⟨h0, hc.2⟩
  rw [max_eq_left h.le]
  rcases hd.2.eq_or_lt with h1 | h1
  · have hq : q = 1 := le_antisymm (momentTop p).1 (by simpa [h1] using (momentFloor p).1)
    have hf := (momentTop p).2.mp hq
    rw [h1, objective, (fixedSecond p hf).2, hq, one_pow]
    exact ⟨le_rfl, iff_of_true rfl hf⟩
  have hd' : d ∈ Ioo (0 : ℝ) 1 := ⟨hc.1.trans_lt h, h1⟩
  have hp : price c ≤ price d := by
    rcases hc.1.eq_or_lt with h0 | h0
    · rw [← h0, show price 0 = 0 by simp [price]]
      exact priceNonneg ⟨hd'.1.le, h1⟩
    · exact (price_strict ⟨h0, hc.2⟩ hd' h).le
  have hs := mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr (momentFloor p).1)
  obtain ⟨hu, hu'⟩ := upperSum p hd'
  unfold objective at *
  refine ⟨by linarith, fun h' => hu'.mp (by linarith), fun hf => ?_⟩
  rw [(fixedSecond p hf).1, (fixedSecond p hf).2]

/-- The threshold can be attained when each parent may split into at most two
positive weighted child records with any admissible biases. -/
theorem realizeChildren {a : ℝ} (hd : 0 ≤ d) (h : d ≤ a) (ha : a ≤ 1) :
    ∃ (J : Type) (_ : Fintype J) (v x : J → ℝ),
      Fintype.card J ≤ 2 ∧ Law v x d (a^2) ∧ (∀ j, |x j| = a) ∧
      (Fintype.card J = 1 ↔ d = a) := by
  rcases h.eq_or_lt with h | h
  · subst d
    refine ⟨Unit, inferInstance, fun _ => 1, fun _ => a, by simp, ?_, ?_, by simp⟩
    · exact ⟨fun _ => by norm_num, fun _ => ⟨by linarith, ha⟩, by simp, by simp, by simp⟩
    · exact fun _ => abs_of_nonneg hd
  have hp := hd.trans_lt h
  let t := (a-d)/(2*a)
  obtain ⟨_, _, he, hs, _⟩ := attainCeiling hp hd h.le
  have h0 : 0 < t := div_pos (sub_pos.mpr h) (by linarith)
  have h1 : 0 < 1-t := sub_pos.mpr ((div_lt_one (by linarith : 0 < 2*a)).mpr (by linarith))
  refine ⟨Bool, inferInstance, fun j => if j then t else 1-t, fun j => if j then -a else a,
    by simp, ?_, ?_, by simp [h.ne]⟩
  · constructor
    · intro i
      cases i
      · exact h1
      · exact h0
    · intro i
      cases i
      · change a ∈ Icc (-1 : ℝ) 1; exact ⟨by linarith, ha⟩
      · change -a ∈ Icc (-1 : ℝ) 1; exact ⟨by linarith, by linarith⟩
    · simp
    · simpa [t, Fintype.sum_bool, add_comm] using he
    · simpa [t, Fintype.sum_bool, add_comm] using hs
  · intro i; cases i <;> simp [abs_of_pos hp]

section FiniteParents

variable {I : Type} [Fintype I] {J : I → Type} [∀ i, Fintype (J i)]
  {w : I → ℝ} {u b : ∀ i, J i → ℝ} {d q : I → ℝ}

/-- Equality in refinement is exactly v6 recovery of the child bias from the parent. -/
theorem refinementRecovery (hw : ∀ i, 0 < w i)
    (p : ∀ i, Law (u i) (b i) (d i) (q i)) :
    (∑ i, w i * d i ^ 2) ≤ ∑ i, w i * q i ∧
    ((∑ i, w i * d i ^ 2) = ∑ i, w i * q i ↔
      ∃ decode : {r // ∃ x : Sigma J, x.fst = r} → ℝ,
        ∀ x : Sigma J, decode ⟨x.fst, x, rfl⟩ = b x.fst x.snd) := by
  have h : ∀ i ∈ Finset.univ, w i * d i ^ 2 ≤ w i * q i :=
    fun i _ => mul_le_mul_of_nonneg_left (momentFloor (p i)).1 (hw i).le
  refine ⟨Finset.sum_le_sum h, ?_⟩
  rw [Finset.sum_eq_sum_iff_of_le h, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro hs ⟨i, j⟩ ⟨k, l⟩ e
    change i = k at e
    subst k
    have he := (momentFloor (p i)).2.mp ((mul_right_inj' (hw i).ne').mp (hs i (Finset.mem_univ i)))
    exact (he j).trans (he l).symm
  · intro hc i _
    apply congrArg (fun y => w i * y)
    apply (momentFloor (p i)).2.mpr
    intro j
    have he : ∀ l, b i l = b i j := fun l => hc ⟨i, l⟩ ⟨i, j⟩ rfl
    calc
      b i j = ∑ l, u i l * b i j := by rw [← Finset.sum_mul, (p i).mass, one_mul]
      _ = ∑ l, u i l * b i l := by
        apply Finset.sum_congr rfl
        intro l _
        rw [he l]
      _ = d i := (p i).first

/-- A threshold exists for every refined second moment. -/
theorem thresholdExists (hw : ∀ i, 0 < w i)
    (p : ∀ i, Law (u i) (b i) (d i) (q i))
    (hd : ∀ i, d i ∈ Icc (0 : ℝ) 1) :
    ∃ c ∈ Icc (0 : ℝ) 1, ∑ i, w i * (max (d i) c)^2 = ∑ i, w i * q i := by
  let F := fun c : ℝ => ∑ i, w i * (max (d i) c)^2
  have hc : Continuous F := by unfold F; fun_prop
  have h0 : F 0 ≤ ∑ i, w i * q i := by
    apply Finset.sum_le_sum
    intro i _
    rw [max_eq_left (hd i).1]
    exact mul_le_mul_of_nonneg_left (momentFloor (p i)).1 (hw i).le
  have h1 : (∑ i, w i * q i) ≤ F 1 := by
    apply Finset.sum_le_sum
    intro i _
    rw [max_eq_right (hd i).2, one_pow]
    exact mul_le_mul_of_nonneg_left (momentTop (p i)).1 (hw i).le
  exact intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hc.continuousOn ⟨h0,h1⟩

/-- Sharp entropy ceiling with the old record frozen. The threshold equation is
a budget equality in second moments. Equality is classified for every child.
No availability of a splitter for given input atoms is inferred. -/
theorem refinementCeiling (hw : ∀ i, 0 < w i)
    (p : ∀ i, Law (u i) (b i) (d i) (q i))
    (hd : ∀ i, d i ∈ Icc (0 : ℝ) 1)
    (hc : c ∈ Icc (0 : ℝ) 1)
    (budget : ∑ i, w i * (max (d i) c)^2 = ∑ i, w i * q i) :
    (∑ i, w i * bits (u i) (b i)) ≤ (∑ i, w i * (G (max (d i) c) / log 2)) ∧
    ((∑ i, w i * bits (u i) (b i)) = (∑ i, w i * (G (max (d i) c) / log 2)) ↔
      ∀ i j, |b i j| = max (d i) c) := by
  rcases hc.2.eq_or_lt with h1 | h1
  · have hu : ∀ i ∈ Finset.univ, w i * q i ≤ w i * (max (d i) c)^2 := by
      intro i _
      rw [h1, max_eq_right (hd i).2, one_pow]
      exact mul_le_mul_of_nonneg_left (momentTop (p i)).1 (hw i).le
    have he := (Finset.sum_eq_sum_iff_of_le hu).mp budget.symm
    have hf : ∀ i j, |b i j| = max (d i) c := by
      intro i
      have hq := (mul_right_inj' (hw i).ne').mp (he i (Finset.mem_univ i))
      rw [h1, max_eq_right (hd i).2, one_pow] at hq
      rw [h1, max_eq_right (hd i).2]
      exact (momentTop (p i)).2.mp hq
    have hs := Finset.sum_congr (s₁ := Finset.univ) rfl
      (fun i _ => congrArg (fun x => w i * x) (fixedMagnitude (p i) (hf i)))
    exact ⟨hs.le, iff_of_true hs hf⟩
  let total := fun i => ∑ j, u i j * G (b i j)
  have h : ∀ i ∈ Finset.univ, w i * (total i + price c * q i) ≤
      w i * objective c (max (d i) c) := fun i _ =>
    mul_le_mul_of_nonneg_left (clippedSupport (p i) (hd i) ⟨hc.1, h1⟩).1 (hw i).le
  have hs := Finset.sum_le_sum h
  have he := Finset.sum_eq_sum_iff_of_le h
  simp only [Finset.mem_univ, forall_true_left] at he
  have he' := he.trans (forall_congr' fun i =>
    (mul_right_inj' (hw i).ne').trans (clippedSupport (p i) (hd i) ⟨hc.1, h1⟩).2)
  have hsum (f g : I → ℝ) :
      ∑ i, w i * (f i + price c * g i) = (∑ i, w i * f i) + price c * ∑ i, w i * g i := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  unfold objective at hs he'
  rw [hsum total q, hsum (fun i => G (max (d i) c)) (fun i => (max (d i) c)^2),
    budget, add_le_add_iff_right] at hs
  rw [hsum total q, hsum (fun i => G (max (d i) c)) (fun i => (max (d i) c)^2),
    budget, add_left_inj] at he'
  have hl : 0 < log 2 := log_pos (by norm_num)
  simp only [bits, div_eq_mul_inv, ← mul_assoc, ← Finset.sum_mul]
  rw [mul_le_mul_iff_left₀ (inv_pos.mpr hl), mul_left_inj' (inv_pos.mpr hl).ne']
  exact ⟨hs, he'⟩

end FiniteParents

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms momentFloor
#print axioms momentTop
#print axioms realizeChildren
#print axioms refinementRecovery
#print axioms thresholdExists
#print axioms refinementCeiling
end EntropyFrontier
