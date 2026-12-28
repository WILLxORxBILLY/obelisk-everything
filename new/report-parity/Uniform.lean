import AttainmentEntropy

/-!
The equality criterion for a specified law and its application to
minimum XOR covers. The existence conclusion supplies no preferred law.
-/
namespace ReportParity
open CriticalCover Finset
variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W] [Nonempty W]
variable (m : I → W → Bool) (p : W → ℝ)

omit [Nonempty W] in
theorem bias_by_report (s : Finset I) :
    bias m p s = ∑ v, reportMass m p v * chi v s := by
  unfold bias reportMass
  simp_rw [sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro w _
  change p w * chi (col m w) s = _
  simp [ite_mul]

omit [Nonempty W] in
theorem uniform_bias (h : Covers m)
    (uniform : ∀ v : I → Bool, v ≠ blank I →
      reportMass m p v = 1 / ((2:ℝ)^Fintype.card I - 1))
    (s : Finset I) (hs : s ≠ ∅) :
    bias m p s = -1 / ((2:ℝ)^Fintype.card I - 1) := by
  have zero : reportMass m p (blank I) = 0 :=
    sum_eq_zero fun w _ => ite_eq_right (h w)
  rw [bias_by_report, ← sum_erase_add _ _ (mem_univ (blank I)), zero, zero_mul, add_zero]
  rw [← sum_nonblank s hs, sum_div]
  apply sum_congr rfl
  intro v hv
  rw [uniform v (mem_erase.mp hv).1]
  ring

/-- Equality depends on aggregate masses on the report fibres. -/
theorem entropy_iff_uniform (h : Covers m) (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w) :
    (∀ s : Finset I, s ≠ ∅ → bits (oddThreshold I) ≤ bits (oddProb m p s)) ↔
    (∀ v : I → Bool, v ≠ blank I → reportMass m p v = 1 / ((2:ℝ)^Fintype.card I - 1)) := by
  constructor
  · exact fun he => (entropy_sharp m p h hp hw he).2
  · intro uniform
    apply (entropy_iff_bias m p h hp hw).mpr
    exact fun s hs => (uniform_bias m p h uniform s hs).ge

/-- A minimum cover for an XOR-closed family admits a common probability
law giving every nonempty parity exactly the sharp entropy. -/
theorem minimum_attains {U : (W → Bool) → Prop} (closed : Closed U)
    (lo : Lower U (Fintype.card I)) (valid : Valid U m) (h : Covers m) :
    ∃ p : W → ℝ, (∀ w, 0 ≤ p w) ∧ (∑ w, p w) = 1 ∧
      ∀ s : Finset I, s ≠ ∅ → bits (oddProb m p s) = bits (oddThreshold I) := by
  obtain ⟨p,hw,hp,he⟩ := (entropy_attainment m h).mp (saturation closed lo valid h)
  exact ⟨p,hw,hp,fun s hs => congrArg bits ((entropy_sharp m p h hp hw he).1 s hs)⟩

#print axioms bias_by_report
#print axioms uniform_bias
#print axioms entropy_iff_uniform
#print axioms minimum_attains
end ReportParity
