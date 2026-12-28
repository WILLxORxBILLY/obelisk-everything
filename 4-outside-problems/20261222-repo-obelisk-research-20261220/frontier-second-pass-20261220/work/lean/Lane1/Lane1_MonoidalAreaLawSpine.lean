import PauliAreaLawN_Closed
import HexagonCohomologyIff
import Comp1_OthernessBraidRulio
import Comp5_C76MonoidalClockBoundaries

/-!
# Breakthrough Lane 1 · Unified Monoidal Hexagon, Symplectic Braid & Pauli Area-Law Spine

Composes the four kernel-verified pillars into one unified mathematical spine:

1. **General-`N` Pauli Stabiliser Reduction & Area Law (`PauliAreaLawN_Closed`):**
   - `pauliWord_trace_eq_zero`, `partialTrace_pauliWord_mem`, `partialTrace_pauliWord_not_mem`,
   - Constructive `isotropicSignedStabiliser` and `isotropic_nonempty_signedStabiliser` for every
     `n : ℕ` and every isotropic subspace `L ≤ V n = Fin n → ZMod 2 × ZMod 2`,
   - `stabiliser_proj_idem_trace`, `stabiliser_reduced_proj`, and `stabiliser_cut_ranks_eq`
     (`|A| − dim L_A = |Aᶜ| − dim L_{Aᶜ}` and `tr(P_{L_A}) = tr(P_{L_{Aᶜ}}) = 2 ^ (|A| − dim L_A)`).
2. **Functorial Symplectic Yang–Baxter Bridge (`pauliSymplectic`, `pauli_yang_baxter`,
   `isotropic_trivial_pauli_braid`):**
   - `(V n, decide (omega n · · = 1))` canonically instantiates `Comp1.Symplectic (V n)` for every
     `n : ℕ`, inducing the Yang–Baxter factor-passage braid `R12 ∘ R23 ∘ R12 = R23 ∘ R12 ∘ R23` on
     `n`-cell Pauli phase space,
   - On any isotropic subspace `L ≤ V n`, `Comp1.R (pauliSymplectic n)` collapses to the trivial
     symmetric swap `(u, v) ↦ (v, u)` while `pauliWord n u` and `pauliWord n v` commute.
3. **Complete Monoidal Hexagon & 3-Cocycle Braiding Cohomology on `ℤ/n` (`HexagonCohomologyIff`):**
   - `w_three_cocycle_mod_int`, `braids_iff` (`Braids n k ↔ (n : ℤ) ∣ 2 * k`), `no_braiding`
     (`∀ n ≥ 3, ¬ Braids n 1`), and `braids_iff_of_cohomologous`,
   -Separates binary `ℤ/2` (`Braids 2 1`, admitting quarter-turn braiding `-1/4`) from ternary
     `ℤ/3` (`¬ Braids 3 1`), where non-abelian factor-passage crossings `P3 = LRR` and `Q3 = RRL`
     on `𝔽₃³` generate `Q₈` (`Comp1.f3_braid_q8_relations`).
4. **`C₇₆` Monoidal 3-Cup Detector & Confined Retry Dichotomy (`Comp5`):**
   - `Comp5.monoidal_three_cup_phase` (`(-1)^(t · (ab ⊕ bc ⊕ ca))` single-shot boundary separation)
     and `Comp5.c76_confined_retry_dichotomy` (`u = RepeatCap.reject` and `4095 * hit u = 1 - 1`).
-/

set_option autoImplicit false

namespace Lane1

open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN

/-! ## 1. Functorial Bridge: `n`-Cell Pauli Phase Space as a `Comp1.Symplectic` Yang–Baxter Module -/

lemma zmod2_add_self (a : ZMod 2) : a + a = 0 := by
  rcases zmod2_cases a with rfl | rfl <;> decide

lemma zmod2_decide_add (a b : ZMod 2) :
    decide (a + b = 1) = xor (decide (a = 1)) (decide (b = 1)) := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;> decide

theorem pauli_two_torsion (n : ℕ) (x : V n) : x + x = 0 := by
  funext i
  exact Prod.ext (zmod2_add_self (x i).1) (zmod2_add_self (x i).2)

theorem pauli_omega_self (n : ℕ) (x : V n) : omega n x x = 0 := by
  rw [omega_apply]
  refine Finset.sum_eq_zero fun i _ => ?_
  rw [mul_comm (x i).2 (x i).1]
  exact zmod2_add_self _

theorem pauli_omega_symm (n : ℕ) (x y : V n) : omega n x y = omega n y x := by
  rw [omega_apply, omega_apply]
  exact Finset.sum_congr rfl fun _ _ => by ring

/-- Canonical `Comp1.Symplectic` structure on the `n`-cell Pauli phase space `V n`. -/
def pauliSymplectic (n : ℕ) : Comp1.Symplectic (V n) where
  two_torsion := pauli_two_torsion n
  B x y := decide (omega n x y = 1)
  alt x := by simp [pauli_omega_self]
  sym x y := by simp [pauli_omega_symm]
  linL x y z := by
    rw [map_add, LinearMap.add_apply]
    exact zmod2_decide_add _ _

/-- The symplectic transvection braid `R(u, v) = (T_u v, u)` satisfies the Yang–Baxter equation on
`n`-cell Pauli words for every `n : ℕ`. -/
theorem pauli_yang_baxter (n : ℕ) (u v w : V n) :
    Comp1.R12 (pauliSymplectic n)
      (Comp1.R23 (pauliSymplectic n) (Comp1.R12 (pauliSymplectic n) (u, v, w))) =
    Comp1.R23 (pauliSymplectic n)
      (Comp1.R12 (pauliSymplectic n) (Comp1.R23 (pauliSymplectic n) (u, v, w))) :=
  Comp1.braid_yang_baxter (pauliSymplectic n) u v w

/-- On any isotropic subspace `L ≤ V n`, the Yang–Baxter transvection crossing reduces to the
trivial symmetric swap `(u, v) ↦ (v, u)` and the corresponding Hermitian Pauli matrices commute. -/
theorem isotropic_trivial_pauli_braid {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (hiso : ∀ u ∈ L, ∀ v ∈ L, omega n u v = 0) {u v : V n} (hu : u ∈ L) (hv : v ∈ L) :
    Comp1.R (pauliSymplectic n) (u, v) = (v, u) ∧
      pauliWord n u * pauliWord n v = pauliWord n v * pauliWord n u := by
  refine ⟨?_, pauliWord_comm_of_omega_eq_zero (hiso u hu v hv)⟩
  have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
  unfold Comp1.R Comp1.T pauliSymplectic
  simp [hiso u hu v hv, h01]

/-! ## 2. Parity Dichotomy: `ℤ/2` Abelian Braiding vs `ℤ/3` Obstruction & `𝔽₃` `Q₈` Braid -/

theorem z2_fundamental_braids : HexagonCohomology.Braids 2 1 :=
  (HexagonCohomology.braids_iff 2 (by decide) 1).mpr ⟨1, by decide⟩

theorem z3_fundamental_obstructed : ¬ HexagonCohomology.Braids 3 1 :=
  HexagonCohomology.no_braiding 3 (by decide)

theorem f3_q8_braid_vs_abelian_obstruction :
    HexagonCohomology.Braids 2 1 ∧
    ¬ HexagonCohomology.Braids 3 1 ∧
    (∀ t : Comp1.Triple3,
      Comp1.P3 (Comp1.P3 (Comp1.P3 (Comp1.P3 t))) = t ∧
      Comp1.P3 (Comp1.P3 t) = Comp1.Q3 (Comp1.Q3 t) ∧
      Comp1.P3 (Comp1.Q3 t) = Comp1.P3 (Comp1.P3 (Comp1.Q3 (Comp1.P3 t)))) :=
  ⟨z2_fundamental_braids, z3_fundamental_obstructed, Comp1.f3_braid_q8_relations⟩

/-! ## 3. Unified Breakthrough Lane 1 Spine Theorem -/

/-- **Unified Breakthrough Lane 1 Spine:** simultaneously exports
1. All-`n` Pauli word trace & partial trace laws (`pauliWord_trace_eq_zero`,
   `partialTrace_pauliWord_mem`, `partialTrace_pauliWord_not_mem`),
2. Constructive `isotropic_nonempty_signedStabiliser` and `pauli_yang_baxter` for every `n : ℕ`
   and every isotropic subspace `L ≤ V n`,
3. All-`n` stabiliser projector idempotence, partial-trace reduction, and symmetric Lagrangian
   cut-rank / reduced-trace area law (`stabiliser_proj_idem_trace`, `stabiliser_reduced_proj`,
   `stabiliser_cut_ranks_eq`),
4. Complete monoidal hexagon & 3-cocycle braiding cohomology iff theorems on `ℤ/n`
   (`w_three_cocycle_mod_int`, `braids_iff`, `no_braiding`, `braids_iff_of_cohomologous`),
5. Abstract symplectic Yang–Baxter braid & `𝔽₃` `Q₈` braid relations (`Comp1.braid_yang_baxter`,
   `Comp1.f3_braid_q8_relations`),
6. `MONOIDAL` 3-cup reversible phase detector & `C₇₆` confined retry dichotomy
   (`Comp5.monoidal_three_cup_phase`, `Comp5.c76_confined_retry_dichotomy`). -/
theorem lane1_monoidal_area_law_spine :
    -- (1) All-n Pauli word trace and partial-trace dichotomy
    (∀ (n : ℕ) (v : V n), v ≠ 0 → (pauliWord n v).trace = 0) ∧
    (∀ (n : ℕ) (A : Finset (Fin n)) (v : V n),
      (v ∈ U n A → partialTrace n A (pauliWord n v) = ((2 : ℂ) ^ (Aᶜ).card) • pauliSubWord A v) ∧
      (v ∉ U n A → partialTrace n A (pauliWord n v) = 0)) ∧
    -- (2) Constructive SignedStabiliser & Pauli symplectic Yang-Baxter braid for all n
    (∀ (n : ℕ) (L : Submodule (ZMod 2) (V n)),
      (∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) → Nonempty (SignedStabiliser n L)) ∧
    (∀ (n : ℕ) (u v w : V n),
      Comp1.R12 (pauliSymplectic n)
        (Comp1.R23 (pauliSymplectic n) (Comp1.R12 (pauliSymplectic n) (u, v, w))) =
      Comp1.R23 (pauliSymplectic n)
        (Comp1.R12 (pauliSymplectic n) (Comp1.R23 (pauliSymplectic n) (u, v, w)))) ∧
    -- (3) End-to-end stabiliser reduction & symmetric cut-rank area law for all n
    (∀ (n : ℕ) (L : Submodule (ZMod 2) (V n)) [Fintype L]
        (S : SignedStabiliser n L) (A : Finset (Fin n))
        [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)],
      (proj S.rep * proj S.rep = proj S.rep ∧
        (proj S.rep).trace = ((2 : ℂ) ^ n) / (Fintype.card L : ℂ)) ∧
      (partialTrace n A (proj S.rep) =
        (((2 : ℂ) ^ (Aᶜ).card) * (Fintype.card (subGroupOn L A) : ℂ) /
          (Fintype.card L : ℂ)) • proj (subRepOn S A)) ∧
      ((∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) → Module.finrank (ZMod 2) L = n →
        ((A.card : ℤ) - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) =
          ((Aᶜ).card : ℤ) - Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) ∧
        (proj (subRepOn S A)).trace = (proj (subRepOn S Aᶜ)).trace)) ∧
    -- (4) Monoidal hexagon & 3-cocycle braiding cohomology iff theorems on Z/n
    (∀ (n : ℕ), 0 < n → ∀ (k : ℤ),
      (∀ a b c d : Fin n, ∃ m : ℤ,
        HexagonCohomology.w k b c d - HexagonCohomology.w k (a + b) c d +
          HexagonCohomology.w k a (b + c) d - HexagonCohomology.w k a b (c + d) +
          HexagonCohomology.w k a b c = m) ∧
      (HexagonCohomology.Braids n k ↔ (n : ℤ) ∣ 2 * k)) ∧
    (∀ (n : ℕ), 3 ≤ n → ¬ HexagonCohomology.Braids n 1) ∧
    (∀ {n : ℕ} (ω ω' : Fin n → Fin n → Fin n → ℚ) (β : Fin n → Fin n → ℚ),
      (∀ a b c, ∃ m : ℤ, ω' a b c - ω a b c - HexagonCohomology.cob β a b c = m) →
      (HexagonCohomology.BraidsCocycle ω ↔ HexagonCohomology.BraidsCocycle ω')) ∧
    -- (5) Comp1 abstract Yang-Baxter braid & F3 Q8 relations
    (∀ {W : Type} [AddCommGroup W] (S : Comp1.Symplectic W) (a b c : W),
      Comp1.R12 S (Comp1.R23 S (Comp1.R12 S (a, b, c))) =
        Comp1.R23 S (Comp1.R12 S (Comp1.R23 S (a, b, c)))) ∧
    (∀ t : Comp1.Triple3,
      Comp1.P3 (Comp1.P3 (Comp1.P3 (Comp1.P3 t))) = t ∧
      Comp1.P3 (Comp1.P3 t) = Comp1.Q3 (Comp1.Q3 t) ∧
      Comp1.P3 (Comp1.Q3 t) = Comp1.P3 (Comp1.P3 (Comp1.Q3 (Comp1.P3 t)))) ∧
    -- (6) Comp5 MONOIDAL 3-cup phase detector & C76 confined retry dichotomy
    (∀ a b c : Bool,
      Comp5.phaseBit false a b c = false ∧
      Comp5.phaseBit true true true false = true ∧
      Comp5.phaseBit true false false false = false) ∧
    (∀ (u : Overlap.Form), RepeatCap.legal u →
      RetrySpectator.preserved 1 (RepeatCap.hit u) →
      u = RepeatCap.reject ∧ RetrySpectator.preserved 1 (RepeatCap.hit u) ∧
        4095 * RepeatCap.hit u = 1 - 1) :=
  ⟨fun _ _ hv => pauliWord_trace_eq_zero hv,
   fun n A _ => ⟨partialTrace_pauliWord_mem n A, partialTrace_pauliWord_not_mem n A⟩,
   fun _ _ hiso => isotropic_nonempty_signedStabiliser hiso,
   pauli_yang_baxter,
   fun _ _ _ S A _ _ =>
     ⟨stabiliser_proj_idem_trace S,
      (stabiliser_reduced_proj S A).1,
      fun hiso hdim =>
        let hcut := stabiliser_cut_ranks_eq hiso hdim S A
        ⟨hcut.1, hcut.2.2.1⟩⟩,
   fun n hn k => ⟨HexagonCohomology.w_three_cocycle_mod_int hn k, HexagonCohomology.braids_iff n hn k⟩,
   HexagonCohomology.no_braiding,
   fun ω ω' β hβ => HexagonCohomology.braids_iff_of_cohomologous ω ω' β hβ,
   fun S a b c => Comp1.braid_yang_baxter S a b c,
   Comp1.f3_braid_q8_relations,
   Comp5.monoidal_three_cup_phase,
   Comp5.c76_confined_retry_dichotomy⟩

end Lane1

#print axioms Lane1.pauli_yang_baxter
#print axioms Lane1.isotropic_trivial_pauli_braid
#print axioms Lane1.f3_q8_braid_vs_abelian_obstruction
#print axioms Lane1.lane1_monoidal_area_law_spine
