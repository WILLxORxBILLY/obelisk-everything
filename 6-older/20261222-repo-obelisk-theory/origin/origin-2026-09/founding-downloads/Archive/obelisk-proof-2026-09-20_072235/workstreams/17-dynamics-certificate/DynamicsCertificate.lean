import Mathlib

/-!
Kernel-checked dynamical restrictions for the Obelisk model.
All conclusions follow from explicit analytic hypotheses.  In particular,
`autonomous_equilibrium_rigidity` invokes Mathlib's ODE uniqueness theorem;
positivity is derived by an integrating factor rather than assumed.
-/

open Filter Set
open scoped Topology

namespace ObeliskDynamics

/-- A globally Lipschitz scalar autonomous trajectory that reaches an equilibrium is
identically equal to that equilibrium.  Global Lipschitz continuity is stronger than
the local Lipschitz hypothesis in the prose theorem, and is the exact certified scope. -/
theorem autonomous_equilibrium_rigidity {K : NNReal} {f q : ℝ → ℝ}
    (hf : LipschitzWith K f)
    (hq : ∀ t : ℝ, HasDerivAt q (f (q t)) t)
    {t₀ : ℝ} (heq : f (q t₀) = 0) :
    ∀ t : ℝ, q t = q t₀ := by
  intro t
  let c : ℝ → ℝ := fun _ => q t₀
  have hc : ∀ u : ℝ, HasDerivAt c (f (c u)) u := by
    intro u
    simpa [c, heq] using (hasDerivAt_const u (q t₀))
  rcases le_total t₀ t with hforward | hbackward
  · have hu := ODE_solution_unique_of_mem_Icc_right
      (v := fun _ => f) (s := fun _ => Set.univ) (K := K)
      (a := t₀) (b := t) (f := q) (g := c)
      (fun _ _ => hf.lipschitzOnWith)
      (HasDerivAt.continuousOn fun u _ => hq u)
      (fun u _ => (hq u).hasDerivWithinAt)
      (fun _ _ => Set.mem_univ _)
      (HasDerivAt.continuousOn fun u _ => hc u)
      (fun u _ => (hc u).hasDerivWithinAt)
      (fun _ _ => Set.mem_univ _)
      (by simp [c])
    exact hu ⟨hforward, le_rfl⟩
  · have hu := ODE_solution_unique_of_mem_Icc_left
      (v := fun _ => f) (s := fun _ => Set.univ) (K := K)
      (a := t) (b := t₀) (f := q) (g := c)
      (fun _ _ => hf.lipschitzOnWith)
      (HasDerivAt.continuousOn fun u _ => hq u)
      (fun u _ => (hq u).hasDerivWithinAt)
      (fun _ _ => Set.mem_univ _)
      (HasDerivAt.continuousOn fun u _ => hc u)
      (fun u _ => (hc u).hasDerivWithinAt)
      (fun _ _ => Set.mem_univ _)
      (by simp [c])
    exact hu ⟨le_rfl, hbackward⟩

/-- Consequently a nonstationary globally-Lipschitz autonomous scalar solution has no
critical point/equilibrium at any finite time. -/
theorem autonomous_no_critical_point {K : NNReal} {f q : ℝ → ℝ}
    (hf : LipschitzWith K f)
    (hq : ∀ t : ℝ, HasDerivAt q (f (q t)) t)
    (hnonstationary : ∃ u v : ℝ, q u ≠ q v) :
    ∀ t : ℝ, f (q t) ≠ 0 := by
  intro t ht
  obtain ⟨u, v, huv⟩ := hnonstationary
  have hconst := autonomous_equilibrium_rigidity hf hq ht
  exact huv ((hconst u).trans (hconst v).symm)

/-- Strong no-reversal form: along a nonstationary solution, two ordered times cannot
have autonomous velocities of opposite signs.  Continuity supplies an intervening
equilibrium and ODE uniqueness then forces stationarity. -/
theorem autonomous_no_reversal {K : NNReal} {f q : ℝ → ℝ}
    (hf : LipschitzWith K f)
    (hq : ∀ t : ℝ, HasDerivAt q (f (q t)) t)
    (hnonstationary : ∃ u v : ℝ, q u ≠ q v) :
    ¬ ∃ a b : ℝ, a ≤ b ∧ f (q a) < 0 ∧ 0 < f (q b) := by
  rintro ⟨a, b, hab, ha, hb⟩
  have hqcont : Continuous q := continuous_iff_continuousAt.mpr fun x => (hq x).continuousAt
  have hcont : ContinuousOn (fun t => f (q t)) (Icc a b) :=
    (hf.continuous.comp hqcont).continuousOn
  have hzmem : (0 : ℝ) ∈ Icc (f (q a)) (f (q b)) := ⟨ha.le, hb.le⟩
  obtain ⟨z, hzI, hz⟩ := (intermediate_value_Icc hab hcont hzmem)
  exact autonomous_no_critical_point hf hq hnonstationary z hz

/-- Integrating-factor differential-inequality barrier.  `Kfun` is an explicit
antiderivative of the (not necessarily nonnegative) coefficient `k`; nonnegativity of
`k` is unnecessary for the finite-interval positivity conclusion. -/
theorem positive_gap_barrier
    {q dq k Kfun : ℝ → ℝ} {a t : ℝ} (hat : a ≤ t)
    (hq : ∀ x ∈ Icc a t, HasDerivAt q (dq x) x)
    (hK : ∀ x ∈ Icc a t, HasDerivAt Kfun (k x) x)
    (hineq : ∀ x ∈ Icc a t, -k x * q x ≤ dq x)
    (hqa : 0 < q a) :
    q a * Real.exp (Kfun a - Kfun t) ≤ q t ∧ 0 < q t := by
  let w : ℝ → ℝ := fun x => Real.exp (Kfun x) * q x
  have hwderiv : ∀ x ∈ Icc a t,
      HasDerivAt w (Real.exp (Kfun x) * (k x * q x + dq x)) x := by
    intro x hx
    dsimp [w]
    convert ((hK x hx).exp.mul (hq x hx)) using 1 <;> ring
  have hwmono : MonotoneOn w (Icc a t) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc a t)
    · exact HasDerivAt.continuousOn hwderiv
    · intro x hx
      exact (hwderiv x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      have hi := hineq x (interior_subset hx)
      have hs : 0 ≤ k x * q x + dq x := by linarith
      rw [(hwderiv x (interior_subset hx)).deriv]
      exact mul_nonneg (Real.exp_pos _).le hs
  have hwle : Real.exp (Kfun a) * q a ≤ Real.exp (Kfun t) * q t :=
    hwmono ⟨le_rfl, hat⟩ ⟨hat, le_rfl⟩ hat
  have hscaled : q a * Real.exp (Kfun a - Kfun t) ≤ q t := by
    apply le_of_mul_le_mul_left ?_ (Real.exp_pos (Kfun t))
    calc
      Real.exp (Kfun t) * (q a * Real.exp (Kfun a - Kfun t)) =
          (Real.exp (Kfun t) * Real.exp (Kfun a - Kfun t)) * q a := by ring
      _ = Real.exp (Kfun t + (Kfun a - Kfun t)) * q a := by rw [Real.exp_add]
      _ = Real.exp (Kfun a) * q a := by ring_nf
      _ ≤ Real.exp (Kfun t) * q t := hwle
  exact ⟨hscaled, lt_of_lt_of_le (mul_pos hqa (Real.exp_pos _)) hscaled⟩

/-! Nonvacuous witnesses. -/

/-- `q(t)=exp t`, `f(x)=x` is a nonstationary autonomous solution and has no reversal. -/
example :
    let f : ℝ → ℝ := fun x => x
    let q : ℝ → ℝ := Real.exp
    (∀ t, HasDerivAt q (f (q t)) t) ∧
      (∃ u v, q u ≠ q v) ∧
      ¬ ∃ a b, a ≤ b ∧ f (q a) < 0 ∧ 0 < f (q b) := by
  dsimp
  refine ⟨fun t => Real.hasDerivAt_exp t, ⟨0, 1, ?_⟩, ?_⟩
  · exact ne_of_lt (by simpa using (Real.one_lt_exp_iff.mpr (by norm_num : (0 : ℝ) < 1)))
  · apply autonomous_no_reversal (K := 1) (f := fun x : ℝ => x) (q := Real.exp)
      LipschitzWith.id
      (fun t => Real.hasDerivAt_exp t)
    exact ⟨0, 1, ne_of_lt (by
      simpa using (Real.one_lt_exp_iff.mpr (by norm_num : (0 : ℝ) < 1)))⟩

/-- The barrier is active for `q(t)=2 exp(-3t)`, `k=3`, `K(t)=3t`. -/
example (t : ℝ) (ht : 0 ≤ t) :
    (2 : ℝ) * Real.exp (-3 * t) ≤ 2 * Real.exp (-3 * t) ∧
      0 < 2 * Real.exp (-3 * t) := by
  simpa [sub_eq_add_neg, mul_comm, mul_left_comm, mul_assoc] using
    (positive_gap_barrier (q := fun x => 2 * Real.exp (-3 * x))
      (dq := fun x => -3 * (2 * Real.exp (-3 * x)))
      (k := fun _ => 3) (Kfun := fun x => 3 * x)
      (a := 0) (t := t) ht
      (fun x _ => by
        convert (((hasDerivAt_id x).const_mul (-3)).exp.const_mul 2) using 1 <;>
          simp <;> ring)
      (fun x _ => by convert (hasDerivAt_id x).const_mul 3 using 1 <;> simp)
      (fun _ _ => le_rfl) (by norm_num))

#check @ODE_solution_unique_of_mem_Icc_right
#check @ODE_solution_unique_of_mem_Icc_left
#check @intermediate_value_Icc
#check @monotoneOn_of_deriv_nonneg
#check @autonomous_equilibrium_rigidity
#check @autonomous_no_critical_point
#check @autonomous_no_reversal
#check @positive_gap_barrier

#print axioms autonomous_equilibrium_rigidity
#print axioms autonomous_no_critical_point
#print axioms autonomous_no_reversal
#print axioms positive_gap_barrier

end ObeliskDynamics
