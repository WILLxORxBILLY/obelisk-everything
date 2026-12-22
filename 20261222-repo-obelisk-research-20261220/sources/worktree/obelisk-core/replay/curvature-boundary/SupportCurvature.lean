import ObeliskV6.Analysis.Information.OneBitBarrier

/- The normalized positive reading is always attainable. The flat reading
   contributes a second term to the partition function exactly when attainable. -/
namespace ObeliskSupportCurvature

open Real

noncomputable def potential (flat : Bool) (s : ℝ) : ℝ :=
  if flat then log (1 + exp s) else s

theorem hessian (flat : Bool) :
    deriv (deriv (potential flat)) 0 = if flat then (1 / 4 : ℝ) else 0 := by
  cases flat
  · change deriv (deriv (fun s : ℝ => s)) 0 = 0
    have slope : deriv (fun s : ℝ => s) = fun _ => 1 :=
      funext fun s => (hasDerivAt_id s).deriv
    rw [slope]
    simp
  · have slope : deriv (potential true) = fun s => exp s / (1 + exp s) := by
      funext s
      have h : HasDerivAt (fun x : ℝ => 1 + exp x) (exp s) s :=
        (Real.hasDerivAt_exp s).const_add 1
      change deriv (fun x : ℝ => log (1 + exp x)) s = _
      exact (h.log (by positivity)).deriv
    have hden : HasDerivAt (fun x : ℝ => 1 + exp x) (exp 0) (0 : ℝ) :=
      (Real.hasDerivAt_exp 0).const_add 1
    have hquot := ((Real.hasDerivAt_exp 0).div hden (by positivity)).deriv
    rw [slope]
    norm_num at hquot ⊢

noncomputable def positiveProbability (flat : Bool) : ℝ :=
  if flat then 1 / 2 else 1

theorem one_bit (flat : Bool) :
    Real.binEntropy (positiveProbability flat) = if flat then log 2 else 0 := by
  cases flat
  · simp [positiveProbability]
  · simp [positiveProbability, one_div]

theorem hessian_detects_flat (flat : Bool) :
    0 < deriv (deriv (potential flat)) 0 ↔ flat = true := by
  rw [hessian]
  cases flat <;> norm_num

theorem approximate_hessian_detects_flat (flat : Bool) (estimate : ℝ)
    (close : |estimate - deriv (deriv (potential flat)) 0| < 1 / 8) :
    1 / 8 < estimate ↔ flat = true := by
  rw [hessian, abs_lt] at close
  cases flat
  · simp at close ⊢
    linarith [close.2]
  · simp at close ⊢
    linarith [close.1]

#print axioms hessian
#print axioms one_bit
#print axioms hessian_detects_flat
#print axioms approximate_hessian_detects_flat

end ObeliskSupportCurvature
