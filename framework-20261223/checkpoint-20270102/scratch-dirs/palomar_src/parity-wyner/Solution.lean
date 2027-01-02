module

public import ParityWynerTangent

/-! Proofs of the NoisyParity statements. -/

@[expose] public section
noncomputable section

open Filter Topology ParityWyner
namespace NoisyParity
variable {n : ℕ} {lam : ℝ}

/-- Every allowed parity law admits a finite independent mixture. -/
theorem decomp_nonempty (hn : 0 < n) (hl : |lam| ≤ 1) : Nonempty (Decomp n lam) :=
  ParityWyner.decomp_nonempty hn hl

/-- Reduction to the one-dimensional lower convex envelope. -/
theorem wyner_eq (hn : 0 < n) (hl : |lam| ≤ 1) :
    wyner n lam = env n lam - fN lam :=
  ParityWyner.wyner_eq hn hl

/-- For two signs there is no linear segment to insert. -/
theorem wyner_pair (hl : |lam| ≤ 1) : wyner 2 lam = g 2 lam - fN lam :=
  ParityWyner.wyner_pair hl

/-- There is exactly one positive interior root. -/
theorem unique_tangent (hn : 3 ≤ n) :
    ∃! a ∈ Set.Ioo (0 : ℝ) 1, H n a = 0 :=
  ParityWyner.unique_tangent hn

/-- The two formulas meet at the unique transition, including its endpoints. -/
theorem wyner_explicit_unique (hn : 3 ≤ n) :
    ∃! a : ℝ, a ∈ Set.Ioo (0 : ℝ) 1 ∧ H n a = 0 ∧
      (∀ z, |z| ≤ a ^ n → wyner n z = n * fN a / a ^ n * |z| - fN z) ∧
      (∀ z, a ^ n ≤ |z| → |z| ≤ 1 → wyner n z = g n z - fN z) :=
  ParityWyner.wyner_explicit_unique hn

/-- Some finite mixture attains the infimum, and no other mixture is cheaper. -/
theorem finite_attainment (hn : 2 ≤ n) (hl : |lam| ≤ 1) :
    ∃ D : Decomp n lam, info D = wyner n lam ∧ ∀ D' : Decomp n lam, info D ≤ info D' := by
  obtain ⟨D, hD⟩ := ParityWyner.finite_attainment hn hl
  refine ⟨D, hD, fun D' => ?_⟩
  have hn0 : 0 < n := lt_of_lt_of_le (Nat.succ_pos 1) hn
  rw [hD]
  exact ciInf_le (info_bdd hn0 lam) D'

/-- Asymptotic slope per sign. -/
theorem kappa_div_tendsto :
    Tendsto (fun m : ℕ => NoisyParity.kappa m / m) atTop (𝓝 (Real.log 2)) := by
  refine ParityWyner.kappa_div_tendsto.congr' ?_
  filter_upwards [eventually_ge_atTop 3] with m hm
  have ht := (exists_tangent hm).choose_spec
  have ha : (exists_tangent hm).choose ∈ Set.Ioo (0 : ℝ) 1 ∧
      H m (exists_tangent hm).choose = 0 :=
    ⟨⟨(a1_nonneg m).trans_lt ht.1, ht.2.1⟩,ht.2.2⟩
  have eq : {x : ℝ | x ∈ Set.Ioo (0 : ℝ) 1 ∧ H m x = 0} = {(exists_tangent hm).choose} := by
    ext x
    exact ⟨fun hx => (ParityWyner.unique_tangent hm).unique hx ha, fun hx =>
      (Set.mem_singleton_iff.mp hx).symm ▸ ha⟩
  simp only [NoisyParity.kappa, ParityWyner.kappa, tangentPt, dite_eq_left hm, r, eq, csInf_singleton]

end NoisyParity
