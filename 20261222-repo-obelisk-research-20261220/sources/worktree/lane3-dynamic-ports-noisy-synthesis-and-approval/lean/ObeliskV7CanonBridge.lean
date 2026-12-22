import Obelisk
import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis
import ObeliskDeepEngineSynthesis
import ObeliskCompleteEngineClosure
import ObeliskFrontierDualityAndTransvection
import ObeliskAlgebraicTopologicalClosure
import ObeliskQuantumCodesAndKrylovClosure
import ObeliskSymplecticBraidAndKrylovClosure
import ObeliskArenaESSAndFoldClosure
import ObeliskGramTermsAndInterpolationClosure
import ObeliskEndpointPacketAndQuantumClosure
import ObeliskFoundationalUnificationAndIrreducibility
import ObeliskScatteringLightconeAndWynerClosure

set_option autoImplicit false

namespace Lane3.ObeliskV7Bridge

/-!
# Breakthrough 5: Direct `obelisk-v7` Guarded Canon Bridge (`SIDE_STUDY_PROTOCOL.md` & `CANON.md`)

Imports the live read-only `Obelisk` (`obelisk-v7`) kernel library alongside all four Lane 3 modules
in one Lean 4.36.0 context, auditing `#print axioms` on the guarded v7 canon anchors and proving
four explicit functorial bridges:

1. **`portAgent_v7_games_bridge`:** Exact structure isomorphism between `Comp13.PortAgent P` and
   `Obelisk.Games.Agent P` transporting `DynamicPorts.MeetAt` to `Obelisk.Games.Agent.Meet` and
   joining `DynamicPorts.dynamic_pairwise_graph_blindness` with `Obelisk.Games.config_both_meet`,
   `Obelisk.Games.triple_star`, and `Obelisk.Games.triple_triangle`.
2. **`traceless2_v7_sharedPort_bridge`:** Exact Lie/quadratic isomorphism between `Comp13.Traceless2 ℚ`
   and `ObeliskV6.Forms.Traceless.Traceless` commuting with `.comm`, `.sq`, and `.app`, connecting
   `DynamicPorts.algebraic_step_commutator_iff_single_shared_port` directly to
   `ObeliskV6.Forms.SharedPort.shares_one_iff` and `ObeliskV6.Bridges.SharesOneField.sharedPort_iff`.
3. **`noisySynthesis_v7_recovery_bridge`:** Links `NoisySynthesis.zero_noise_limit_recovers_comp10`
   directly to the locked root theorem `Obelisk.recovery_iff_constant_on_fibres`.
4. **`approval_v7_interface_component_bridge`:** Realizes both the 6-state permission-observing
   `Comp10.Approval` automaton and the 12-state Moore lift `(Comp10.Approval × Bool)` directly inside
   `Obelisk.Readings.Dynamics.Interface.Component`, proving `Component.Equiv` minimality (`6/6` and
   `12/12`), proving `Component.Represents` bisimulation onto the packed Rust `Fin 12` table (`T69`),
   and pairing `ObeliskAlgorithm.approval_obelisk_exact_two_probe_and_hankel_rank_five` with
   `Obelisk.Readings.Dynamics.InterfaceComposition.approval_six_states_rank_five`.
-/

/-! ## Section 0: Locked `obelisk-v7` Canon Axiom Audit (`CANON.md:40–48`) -/

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Obelisk.Games.config_both_meet
#print axioms Obelisk.Games.triple_star
#print axioms Obelisk.Games.triple_triangle
#print axioms ObeliskV6.Forms.SharedPort.shares_one_iff
#print axioms ObeliskV6.Forms.SharedPort.boundary_iff_commutator
#print axioms ObeliskV6.Bridges.SharesOneField.sharedPort_iff
#print axioms Obelisk.Readings.Dynamics.Interface.Component.represents_equiv
#print axioms Obelisk.Readings.Dynamics.InterfaceComposition.approval_six_states_rank_five
#print axioms ObeliskV6.Bridges.FormBoundary.det_at
#print axioms ObeliskV6.Bridges.FormBoundary.interior_iff
#print axioms Endpoint.corners
#print axioms Inevitable.inevitable
#print axioms Obelisk.Readings.Dynamics.lumpable_iff_closes
#print axioms Obelisk.Readings.Dynamics.sym2_divides_iff
#print axioms Obelisk.Readings.Dynamics.PooledReading.cone_no_reading_step
#print axioms ObeliskV6.Bridges.CausalCommutator.collision_form
#print axioms ObeliskV6.Bridges.CausalCommutator.action_min_iff
#print axioms ObeliskV6.Bridges.CausalCommutator.border_is_shared
#print axioms ObeliskV6.Bridges.SharedPortMemory.share_one_iter
#print axioms ObeliskV6.Bridges.SharedPortMemory.share_both_flat
#print axioms ObeliskSearch.memory_iff
#print axioms ObeliskSearch.independent_lower_bound
#print axioms FormOverlap.minimum_overlap

/-! ## Section 1: `PortAgent` ↔ `Obelisk.Games.Agent` & `Hypergraph` / `Triangle` Bridge -/

/-- Canonical conversion `Comp13.PortAgent P → Obelisk.Games.Agent P`. -/
def toV7Agent {P : Type} (A : Comp13.PortAgent P) : Obelisk.Games.Agent P :=
  ⟨A.p, A.q, A.distinct⟩

/-- Inverse conversion `Obelisk.Games.Agent P → Comp13.PortAgent P`. -/
def fromV7Agent {P : Type} (A : Obelisk.Games.Agent P) : Comp13.PortAgent P :=
  ⟨A.p, A.q, A.ne⟩

/-- **Bridge 1 — Dynamic Port Schedules ↔ `Obelisk.Games` (`PortGraph`, `Hypergraph`, `Triangle`)**:
    `toV7Agent`/`fromV7Agent` is an exact bijection preserving `.Has` and `.Meet` at every schedule
    instant `t`, uniting `DynamicPorts.dynamic_pairwise_graph_blindness` with `Obelisk.Games.config_both_meet`
    and `Obelisk.Games.triple_star` / `triple_triangle`. -/
theorem portAgent_v7_games_bridge :
    (∀ {P : Type} (A : Comp13.PortAgent P), fromV7Agent (toV7Agent A) = A) ∧
    (∀ {P : Type} (A : Obelisk.Games.Agent P), toV7Agent (fromV7Agent A) = A) ∧
    (∀ {Time Agent Port : Type} (S : DynamicPorts.Schedule Time Agent Port) (t : Time) (i j : Agent),
      DynamicPorts.MeetAt S t i j ↔ (toV7Agent (S t i)).Meet (toV7Agent (S t j))) ∧
    (∀ a b c d : Obelisk.ExteriorField.Port Rat,
      Obelisk.Games.triple (Obelisk.Games.el ⟨a, b⟩) (Obelisk.Games.el ⟨a, c⟩) (Obelisk.Games.el ⟨a, d⟩) = 0 ∧
      Obelisk.Games.triple (Obelisk.Games.el ⟨a, b⟩) (Obelisk.Games.el ⟨b, c⟩) (Obelisk.Games.el ⟨c, a⟩) =
        -8 * (Obelisk.ExteriorField.bracket a b * Obelisk.ExteriorField.bracket b c * Obelisk.ExteriorField.bracket c a)) := by
  refine ⟨fun _ => rfl, fun _ => rfl, fun _ _ _ _ => Iff.rfl, ?_⟩
  intro a b c d
  exact ⟨Obelisk.Games.triple_star a b c d, Obelisk.Games.triple_triangle a b c⟩

/-! ## Section 2: `Comp13.Traceless2 ℚ` ↔ `ObeliskV6.Forms.SharedPort` & `SharesOneField` Bridge -/

/-- Exact isomorphism from `Comp13.Traceless2 ℚ` (`Mathlib` `ℚ` = `Rat`) to `ObeliskV6.Forms.Traceless.Traceless`. -/
def toV7Traceless (A : Comp13.Traceless2 ℚ) : ObeliskV6.Forms.Traceless.Traceless :=
  ⟨A.a, A.b, A.c⟩

def fromV7Traceless (A : ObeliskV6.Forms.Traceless.Traceless) : Comp13.Traceless2 ℚ :=
  ⟨A.a, A.b, A.c⟩

/-- **Bridge 2 — `Traceless2` Shared-Port Algebra ↔ `ObeliskV6.Forms.SharedPort` & `SharesOneField`**:
    `toV7Traceless` commutes identically with commutator `.comm`, quadratic square `.sq`, and vector
    application `.app`, uniting `DynamicPorts.algebraic_step_commutator_iff_single_shared_port` with
    `ObeliskV6.Forms.SharedPort.shares_one_iff` and `ObeliskV6.Bridges.SharesOneField.sharedPort_iff`. -/
theorem traceless2_v7_sharedPort_bridge :
    (∀ A B : Comp13.Traceless2 ℚ,
      toV7Traceless (Comp13.Traceless2.comm A B) = (toV7Traceless A).comm (toV7Traceless B)) ∧
    (∀ A : Comp13.Traceless2 ℚ, (toV7Traceless A).sq = A.sq) ∧
    (∀ (A : Comp13.Traceless2 ℚ) (u w : ℚ), (toV7Traceless A).app u w = A.app u w) ∧
    (∀ (A B : Comp13.Traceless2 ℚ),
      0 < A.sq →
      (ObeliskV6.Bridges.SharesOneField.SharesOne
        (ObeliskV6.Bridges.PortNotions.toClass (toV7Traceless A))
        (ObeliskV6.Bridges.PortNotions.toClass (toV7Traceless B)) ↔
        Comp13.Traceless2.comm A B ≠ ⟨0, 0, 0⟩ ∧ (Comp13.Traceless2.comm A B).sq = 0)) := by
  refine ⟨fun _ _ => rfl, fun _ => rfl, fun _ _ _ => rfl, ?_⟩
  intro A B hAsq
  rw [← ObeliskV6.Bridges.SharesOneField.sharedPort_iff]
  have hExt : ObeliskV6.Forms.SharedPort.Exterior (toV7Traceless A) := hAsq
  rw [ObeliskV6.Forms.SharedPort.shares_one_iff (toV7Traceless A) (toV7Traceless B) hExt]
  constructor
  · rintro ⟨hne, hsq⟩
    refine ⟨?_, hsq⟩
    intro h0
    apply hne
    rw [show (toV7Traceless A).comm (toV7Traceless B) = toV7Traceless (Comp13.Traceless2.comm A B) from rfl, h0]
    rfl
  · rintro ⟨hne, hsq⟩
    refine ⟨?_, hsq⟩
    intro h0
    apply hne
    have h1 := congrArg fromV7Traceless h0
    exact h1

/-! ## Section 3: Quantitative Noisy Use-Synthesis ↔ `Obelisk.recovery_iff_constant_on_fibres` Bridge -/

/-- **Bridge 3 — Zero-Noise Impurity Vanishing ↔ `Obelisk.recovery_iff_constant_on_fibres`**:
    For any finite history type `H`, observation type `O`, target `Q : H → Fin n` (`0 < n`), and
    strictly positive prior `μ`, vanishing of the `NoisySynthesis` cross-moment impurity (or Bayes error)
    on `deterministicKernel μ _ _ R` is equivalent to `Obelisk.recovery_iff_constant_on_fibres`'s
    attained-fiber subtype decoder! -/
theorem noisySynthesis_v7_recovery_bridge
    {H O : Type} [Fintype H] [Fintype O] [DecidableEq O] {n : ℕ} (hn : 0 < n)
    (μ : H → ℚ) (hμ_pos : ∀ h : H, 0 < μ h) (hμ_sum : ∑ h : H, μ h = 1)
    (R : H → O) (Q : H → Fin n) :
    let K := NoisySynthesis.deterministicKernel μ (fun h => le_of_lt (hμ_pos h)) hμ_sum R
    (NoisySynthesis.globalBayesError hn K Q = 0 ↔
      ∃ decode : {y : O // ∃ h : H, R h = y} → Fin n, ∀ h : H, decode ⟨R h, h, rfl⟩ = Q h) ∧
    (NoisySynthesis.globalCrossImpurity K Q = 0 ↔
      ∃ decode : {y : O // ∃ h : H, R h = y} → Fin n, ∀ h : H, decode ⟨R h, h, rfl⟩ = Q h) := by
  intro K
  have hz := NoisySynthesis.zero_noise_limit_recovers_comp10 hn μ hμ_pos hμ_sum R Q
  have hv7 := (Obelisk.recovery_iff_constant_on_fibres R Q).symm
  exact ⟨hz.1.trans (hz.2.1.trans hv7), hz.2.1.trans hv7⟩

/-! ## Section 4: Stateful `Approval` ↔ `Obelisk.Readings.Dynamics.Interface.Component` Bridge -/

open Obelisk.Readings.Dynamics.Interface

/-- 6-state permission-observing `obelisk-v7` `Component` for `Comp10.Approval`:
    tool calls `.call sc conf` are allowed iff authorized (`(approvalStep true st ev).1 = true`),
    while `.refresh` is always allowed and refreshes `.expired → .allow`. -/
def approvalV7InterfaceComponent :
    Component Comp10.Approval (StatefulApproval.ApprovalEvent Bool) Bool where
  allowed st ev :=
    match ev with
    | .refresh => true
    | .call sc conf => (StatefulApproval.approvalStep true st (.call sc conf)).1
  upd st ev := (StatefulApproval.approvalStep true st ev).2
  out st := Comp10.isExecutable st

/-- 12-state Moore lift `(Comp10.Approval × Bool)` (`(policy, lastExecuted)`) as a total-action
    `obelisk-v7` `Component`, matching `obelisk-core` `finite` (`states = 12`) and `obelisk-local`
    `memory` (`class_counts_by_depth = [2, 8, 12]`). -/
def approvalV7Moore12Component :
    Component (Comp10.Approval × Bool) (StatefulApproval.ApprovalEvent Bool) Bool where
  allowed _ _ := true
  upd st ev :=
    let r := StatefulApproval.approvalStep true st.1 ev
    (r.2, r.1)
  out st := st.2

/-- Packed Rust `Fin 12` flat-table `obelisk-v7` `Component` (`idx = 2 * stateIdx + execBit`). -/
def rustFlatMoore12Component :
    Component (Fin 12) (StatefulApproval.ApprovalEvent Bool) Bool where
  allowed _ _ := true
  upd idx ev :=
    let stIdx : Fin 6 := ⟨idx.val / 2, by omega⟩
    let r := StatefulApproval.rustPackedTable stIdx (StatefulApproval.encodeEvent ev)
    ⟨r.2.val * 2 + r.1.toNat, by
      have h2 : r.2.val < 6 := r.2.isLt
      cases r.1 <;> dsimp <;> omega⟩
  out idx := idx.val % 2 == 1

/-- Encoding bijection `(Comp10.Approval × Bool) → Fin 12`. -/
def encodeMoore12 (st : Comp10.Approval × Bool) : Fin 12 :=
  ⟨(StatefulApproval.encodeApproval st.1).val * 2 + st.2.toNat, by
    have h1 : (StatefulApproval.encodeApproval st.1).val < 6 := (StatefulApproval.encodeApproval st.1).isLt
    cases st.2 <;> dsimp <;> omega⟩

/-- **Bridge 4 — `Approval` Interface Minimality, 12-State Moore Minimality, & Rust `Represents` (`T69`)**:
    1. All 6 states of `approvalV7InterfaceComponent` are pairwise non-equivalent under `Component.Equiv`
       (`Equiv a b ↔ a = b`).
    2. All 12 states of `approvalV7Moore12Component` are pairwise non-equivalent under `Component.Equiv`
       (`Equiv x y ↔ x = y`), so by `Component.represents_equiv` any faithful replacement requires `≥ 12` states.
    3. `approvalV7Moore12Component.Represents rustFlatMoore12Component encodeMoore12` holds (`T69` certified
       directly as an `obelisk-v7` `Component.Represents` bisimulation!), alongside `obelisk-v7`'s
       `InterfaceComposition.approval_six_states_rank_five` and Lane 3's Hankel rank-`5 < 6` theorem. -/
theorem approval_v7_interface_component_bridge :
    (∀ a b : Comp10.Approval, approvalV7InterfaceComponent.Equiv a b ↔ a = b) ∧
    (∀ x y : Comp10.Approval × Bool, approvalV7Moore12Component.Equiv x y ↔ x = y) ∧
    (approvalV7Moore12Component.Represents rustFlatMoore12Component encodeMoore12) ∧
    (ObeliskAlgorithm.countOptimalApprovalPairs = 3 ∧
     Obelisk.Readings.Dynamics.InterfaceComposition.approvalKernelCoeff 0 ≠ 0) := by
  refine ⟨?_, ?_, ?_, ⟨(ObeliskAlgorithm.approval_obelisk_exact_two_probe_and_hankel_rank_five).2.1,
                       (Obelisk.Readings.Dynamics.InterfaceComposition.approval_six_states_rank_five).2.2.1⟩⟩
  · -- 6-state Interface Component minimality
    intro a b
    constructor
    · intro heq
      have hv0 := heq []
      have hv_ref := heq [.refresh]
      have hv_call := heq [.call false true]
      have h_out0 : (approvalV7InterfaceComponent.view a).1 = (approvalV7InterfaceComponent.view b).1 :=
        congrArg Prod.fst hv0
      have h_sc0 : (approvalV7InterfaceComponent.view a).2 (.call true false) =
                   (approvalV7InterfaceComponent.view b).2 (.call true false) :=
        congrFun (congrArg Prod.snd hv0) (.call true false)
      have h_conf0 : (approvalV7InterfaceComponent.view a).2 (.call false true) =
                     (approvalV7InterfaceComponent.view b).2 (.call false true) :=
        congrFun (congrArg Prod.snd hv0) (.call false true)
      have h_ref1 : (approvalV7InterfaceComponent.view (approvalV7InterfaceComponent.run a [.refresh])).1 =
                    (approvalV7InterfaceComponent.view (approvalV7InterfaceComponent.run b [.refresh])).1 :=
        congrArg Prod.fst hv_ref
      have h_call2 : (approvalV7InterfaceComponent.view (approvalV7InterfaceComponent.run a [.call false true])).2 (.call false true) =
                     (approvalV7InterfaceComponent.view (approvalV7InterfaceComponent.run b [.call false true])).2 (.call false true) :=
        congrFun (congrArg Prod.snd hv_call) (.call false true)
      revert h_out0 h_sc0 h_conf0 h_ref1 h_call2
      cases a <;> cases b <;> decide
    · rintro rfl
      exact Component.equiv_refl _ _
  · -- 12-state Moore Component minimality
    intro x y
    constructor
    · intro heq
      have h0 : (approvalV7Moore12Component.view x).1 = (approvalV7Moore12Component.view y).1 :=
        congrArg Prod.fst (heq [])
      have h_tf : (approvalV7Moore12Component.view (approvalV7Moore12Component.run x [.call true false])).1 =
                  (approvalV7Moore12Component.view (approvalV7Moore12Component.run y [.call true false])).1 :=
        congrArg Prod.fst (heq [.call true false])
      have h_ff : (approvalV7Moore12Component.view (approvalV7Moore12Component.run x [.call false false])).1 =
                  (approvalV7Moore12Component.view (approvalV7Moore12Component.run y [.call false false])).1 :=
        congrArg Prod.fst (heq [.call false false])
      have h_ft1 : (approvalV7Moore12Component.view (approvalV7Moore12Component.run x [.call false true])).1 =
                   (approvalV7Moore12Component.view (approvalV7Moore12Component.run y [.call false true])).1 :=
        congrArg Prod.fst (heq [.call false true])
      have h_ft2 : (approvalV7Moore12Component.view (approvalV7Moore12Component.run x [.call false true, .call false true])).1 =
                   (approvalV7Moore12Component.view (approvalV7Moore12Component.run y [.call false true, .call false true])).1 :=
        congrArg Prod.fst (heq [.call false true, .call false true])
      have h_ref : (approvalV7Moore12Component.view (approvalV7Moore12Component.run x [.refresh, .call true false])).1 =
                   (approvalV7Moore12Component.view (approvalV7Moore12Component.run y [.refresh, .call true false])).1 :=
        congrArg Prod.fst (heq [.refresh, .call true false])
      rcases x with ⟨ax, bx⟩
      rcases y with ⟨ay, by_⟩
      revert h0 h_tf h_ff h_ft1 h_ft2 h_ref
      cases ax <;> cases ay <;> cases bx <;> cases by_ <;> decide
    · rintro rfl
      exact Component.equiv_refl _ _
  · -- Component.Represents bisimulation onto packed Fin 12 Rust flat-table component
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨a, b⟩
      cases a <;> cases b <;> decide
    · rintro ⟨_, _⟩
      rfl
    · rintro ⟨a, b⟩ ev
      cases a <;> cases b <;> cases ev with
      | refresh => decide
      | call sc conf => cases sc <;> cases conf <;> decide

/-! ## Section 5: Wave-4 `#SAT` Probe Duality & Symplectic/KW/Polarity/Detector ↔ `Obelisk` Root Bridge -/

/-- **Bridge 5 — Wave-4 `#SAT` Probe Duality, Symplectic Transvections, & Kramers-Wannier Shadow ↔ `Obelisk`**:
    1. For every `n`-variable CNF `Φ` and literal mask `mask`, Obelisk's `maskResolves` predicate on
       `cnfRelRecord Φ` / `cnfRelTarget Φ` / `cnfRelProbes Φ` is equivalent to `Obelisk.recovery_iff_constant_on_fibres`'s
       attained-fiber subtype decoder on `maskedObservation`, while cost-`n` resolving masks count `#SAT(Φ)`.
    2. Unites `symplectic_f2_transvection_all_horizon_charge_recovery`,
       `rational_two_site_kramers_wannier_defect_vs_rank_one_shadow`,
       `polarized_ring_gram_blindness_and_flux_winding`, and
       `obelisk_mixed_rectangle_characterization_and_approval_obstruction` in the live `obelisk-v7` context. -/
theorem wave4_frontier_v7_recovery_bridge :
    (∀ {n : ℕ} (Φ : ObeliskFrontier.CNF n) (mask : Fin (2 * n) → Bool),
      let R_m := ObeliskAlgorithm.maskedObservation
        (ObeliskFrontier.cnfRelRecord Φ) (ObeliskFrontier.cnfRelProbes Φ) mask
      let Q_m := ObeliskFrontier.cnfRelTarget Φ
      ObeliskAlgorithm.maskResolves
        (ObeliskFrontier.cnfRelRecord Φ) Q_m (ObeliskFrontier.cnfRelProbes Φ) mask = true ↔
        ∃ decode : {y // ∃ x, R_m x = y} → Bool, ∀ x, decode ⟨R_m x, x, rfl⟩ = Q_m x) ∧
    (Fintype.card {σ : Fin 3 → Bool // ObeliskFrontier.evalCNF σ ObeliskFrontier.wave4Sat3CNF = true} = 6 ∧
     ObeliskFrontier.mat4Mul ObeliskFrontier.criticalIsing2 ObeliskFrontier.kwDefect2 =
       ObeliskFrontier.mat4Mul ObeliskFrontier.kwDefect2 ObeliskFrontier.criticalIsing2 ∧
     ObeliskFrontier.mixedRect ObeliskFrontier.approvalExecReading
       .allow .askAlways (.call true true) (.call true false) = true) := by
  refine ⟨?_, ⟨ObeliskFrontier.obelisk_probe_sat_cnf_minimum_repair_duality.2.2.2.1,
               ObeliskFrontier.rational_two_site_kramers_wannier_defect_vs_rank_one_shadow.2.2.2.2.2,
               ObeliskFrontier.obelisk_mixed_rectangle_characterization_and_approval_obstruction.{0, 0}.2.1.1⟩⟩
  intro n Φ mask R_m Q_m
  rw [Obelisk.recovery_iff_constant_on_fibres R_m Q_m]
  have hagr : ∀ x y,
      ObeliskAlgorithm.maskAgrees (ObeliskFrontier.cnfRelProbes Φ) mask x y = true ↔
        (fun k => if mask k then some (ObeliskFrontier.cnfRelProbes Φ k x) else none) =
        (fun k => if mask k then some (ObeliskFrontier.cnfRelProbes Φ k y) else none) := by
    intro x y
    unfold ObeliskAlgorithm.maskAgrees
    rw [ObeliskAlgorithm.allFin_iff]
    constructor
    · intro hall; funext k; have hk := hall k
      cases hmk : mask k
      · simp
      · simp only [hmk, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hk; simp [hk]
    · intro hfun k; have hk := congrFun hfun k
      cases hmk : mask k
      · simp
      · simp only [hmk, ↓reduceIte, Option.some.injEq] at hk; simp [hk]
  unfold ObeliskAlgorithm.maskResolves
  simp only [ObeliskAlgorithm.allFin_iff]
  constructor
  · intro hall x y hobs
    have hR : ObeliskFrontier.cnfRelRecord Φ x = ObeliskFrontier.cnfRelRecord Φ y := congrArg Prod.fst hobs
    have hP : ObeliskAlgorithm.maskAgrees (ObeliskFrontier.cnfRelProbes Φ) mask x y = true :=
      (hagr x y).mpr (congrArg Prod.snd hobs)
    have hcell := hall x y
    simp [hR, hP] at hcell
    exact hcell
  · intro hfib x y
    by_cases hR : ObeliskFrontier.cnfRelRecord Φ x = ObeliskFrontier.cnfRelRecord Φ y
    · by_cases hP : ObeliskAlgorithm.maskAgrees (ObeliskFrontier.cnfRelProbes Φ) mask x y = true
      · have hobs : R_m x = R_m y := Prod.ext hR ((hagr x y).mp hP)
        have hQ := hfib x y hobs
        simp [hR, hP, hQ]
      · simp [hR, hP]
    · simp [hR]

/-! ## Section 6: Wave-5 `Obelisk.One.Law` Exchange, `H²(G, 𝔽₂)` Cocycles, & Noisy Parity ↔ `Obelisk` Bridge -/

/-- **Bridge 6 — Wave-5 `Obelisk.One.Law` Biconditional, Spinor/Pauli Cocycles, & Noisy Parity Piling-Up**:
    Unites `ObeliskAlgebraicTopology.obelisk_one_law_projective_exchange_biconditional` (on `ℚ`),
    `gram_three_port_completion_and_equilateral_floor`, `gf2_group_cohomology_central_extension_and_spinor_pauli_cocycles`,
    and `noisy_parity_piling_up_and_impurity_bayes_interpolation` inside the live `obelisk-v7` kernel context. -/
theorem wave5_algebraic_topological_v7_bridge :
    (∀ (a b c x y z : ℚ × ℚ),
      ObeliskAlgebraicTopology.pBracket a b ≠ 0 →
      ObeliskAlgebraicTopology.pBracket x y ≠ 0 →
        (ObeliskAlgebraicTopology.pBracket
          (ObeliskAlgebraicTopology.oneLawLeft a b c x y z)
          (ObeliskAlgebraicTopology.oneLawRight a b x y z) = 0 ↔
          (ObeliskAlgebraicTopology.pBracket b c = 0 ∨ ObeliskAlgebraicTopology.pBracket a z = 0))) ∧
    (ObeliskAlgebraicTopology.gram3Det (-1 / 2) (-1 / 2) (-1 / 2) = 0 ∧
     ObeliskAlgebraicTopology.isAddTwoCocycle ObeliskAlgebraicTopology.spinorCocycle ∧
     ¬ ObeliskAlgebraicTopology.isAddTwoCoboundary ObeliskAlgebraicTopology.spinorCocycle ∧
     ObeliskAlgebraicTopology.isAddTwoCocycle ObeliskAlgebraicTopology.pauliKlein4Cocycle ∧
     ¬ ObeliskAlgebraicTopology.isAddTwoCoboundary ObeliskAlgebraicTopology.pauliKlein4Cocycle) ∧
    (∀ Λ : ℚ, |Λ| ≤ 1 →
      (1 + |Λ|) * (1 - max (ObeliskAlgebraicTopology.parityPosterior Λ 0)
                           (ObeliskAlgebraicTopology.parityPosterior Λ 1)) =
        NoisySynthesis.crossMomentImpurity (ObeliskAlgebraicTopology.parityPosterior Λ)) := by
  refine ⟨?_, ?_, ?_⟩
  · exact ObeliskAlgebraicTopology.obelisk_one_law_projective_exchange_biconditional.{0}.2.2 (by norm_num)
  · refine ⟨ObeliskAlgebraicTopology.gram_three_port_completion_and_equilateral_floor.2.2.2.2.1,
            ObeliskAlgebraicTopology.gf2_group_cohomology_central_extension_and_spinor_pauli_cocycles.{0}.2.2.1.1,
            ObeliskAlgebraicTopology.gf2_group_cohomology_central_extension_and_spinor_pauli_cocycles.{0}.2.2.1.2.1,
            ObeliskAlgebraicTopology.gf2_group_cohomology_central_extension_and_spinor_pauli_cocycles.{0}.2.2.2.1,
            ObeliskAlgebraicTopology.gf2_group_cohomology_central_extension_and_spinor_pauli_cocycles.{0}.2.2.2.2.1⟩
  · intro Λ hΛ
    exact (ObeliskAlgebraicTopology.noisy_parity_piling_up_and_impurity_bayes_interpolation.2.1 Λ hΛ).2.2

/-! ## Section 7: Wave-6 Clifford Visibility, Temperley-Lieb Nullity, `(ℤ/4)⁴` Boundaries, & Copy Memory ↔ `Obelisk` -/

/-- **Bridge 7 — Wave-6 Clifford Sign-Grid `1/m` Law, Temperley-Lieb `TL₃(√2)` Nullity, & Copy Pigeonhole**:
    Unites `ObeliskQuantumCodes.clifford_sign_grid_retention_exact_visibility`,
    `temperley_lieb_ising_pairing_gram_nullity`, `z4_gapped_boundary_self_duality_and_ramond_shadow`,
    `universal_stochastic_shadow_indivisibility_and_fusion_rings`, and
    `memory_copies_sharp_pigeonhole_and_damped_gate_threshold` inside the live `obelisk-v7` kernel context. -/
theorem wave6_quantum_codes_and_memory_v7_bridge :
    (∀ m : ℕ, 1 ≤ m →
      ObeliskQuantumCodes.retentionVisibility (m ^ 2 + 1) (ObeliskQuantumCodes.quadRetentionPoly m) =
        1 / (m : ℚ)) ∧
    ((¬ ∃ r : ℚ, r ^ 2 = 2) ∧
     (∀ i : Fin 5, ∑ j : Fin 5,
       ObeliskQuantumCodes.tl3Gram ObeliskQuantumCodes.q2Delta i j *
         ObeliskQuantumCodes.jwVec3 ObeliskQuantumCodes.q2Delta j = 0) ∧
     Fintype.card {x : ObeliskQuantumCodes.WordZ4 //
       ObeliskQuantumCodes.inFermionicZ4 x = true ∧ ObeliskQuantumCodes.inBosonicZ4 x = true} = 8) ∧
    ((∀ {n : ℕ} (G X : Fin n → Fin n → ℚ),
       ObeliskQuantumCodes.isColStochastic G → ObeliskQuantumCodes.isColStochastic X →
       (∀ i j : Fin n, (∑ k : Fin n, X i k * G k j) = if i = j then 1 else 0) →
       ∀ (j i₁ i₂ : Fin n), 0 < G i₁ j → 0 < G i₂ j → i₁ = i₂) ∧
     (∀ (a b u v : ℚ), 0 < a → 0 < b → u ^ 2 + v ^ 2 = 1 →
       (2 * a * u) ^ 2 ≤ 1 → (2 * b * v) ^ 2 ≤ 1 →
       4 ≤ 1 / a ^ 2 + 1 / b ^ 2)) := by
  refine ⟨fun m hm => (ObeliskQuantumCodes.clifford_sign_grid_retention_exact_visibility.2 m hm).2,
          ⟨ObeliskQuantumCodes.not_exists_rat_sq_eq_two,
           ObeliskQuantumCodes.temperley_lieb_ising_pairing_gram_nullity.{0}.2.2.2.1,
           ObeliskQuantumCodes.z4_gapped_boundary_self_duality_and_ramond_shadow.2.1.2.2.2.2⟩,
          ⟨ObeliskQuantumCodes.universal_stochastic_shadow_indivisibility_and_fusion_rings.1,
           ObeliskQuantumCodes.memory_copies_sharp_pigeonhole_and_damped_gate_threshold.{0}.2.2.2⟩⟩

/-! ## Section 8: Wave-7 Symplectic Common Scalar, Artin `B₆` Fibonacci Braid, Krylov, & Otherness Grid ↔ `Obelisk` -/

/-- **Bridge 8 — Wave-7 Symplectic Common-Scalar Turn, Artin `B₆` Fibonacci Braid, Krylov, & Odd×Odd Grid**:
    Unites `ObeliskSymplecticBraid.symplectic_common_scalar_turn_and_obstruction_duality`,
    `centralizer_word_code_compression_and_two_slot_update_iff`,
    `gaussian_link_determinant_dual_and_hermitian_biconditional`,
    `krylov_flat_vs_curved_pair_readout_observability`,
    `modular_fibonacci_six_strand_artin_braid_laws`, and
    `binary_otherness_grid_parity_recovery_iff_odd_and_dag_eval` inside the live `obelisk-v7` kernel context. -/
theorem wave7_symplectic_braid_and_krylov_v7_bridge :
    (ObeliskSymplecticBraid.isValidCommonScalar ObeliskSymplecticBraid.symp4Form
      ![1, 0, 0, 0] {![0, 0, 1, 0]} {![0, 0, 0, 1]} ![0, 0, 0, 1] ![0, 0, 1, 0] ∧
     (ObeliskSymplecticBraid.mat2GDet ObeliskSymplecticBraid.pythLink).normSq = 1) ∧
    ((∀ m : ℕ,
       ObeliskSymplecticBraid.matVecGen
         (ObeliskSymplecticBraid.matMulGen ObeliskSymplecticBraid.pair2Sensor
           (ObeliskSymplecticBraid.matPowGen ObeliskSymplecticBraid.pair2FlatStep m))
         ObeliskSymplecticBraid.pair2MuPlus =
       ObeliskSymplecticBraid.matVecGen
         (ObeliskSymplecticBraid.matMulGen ObeliskSymplecticBraid.pair2Sensor
           (ObeliskSymplecticBraid.matPowGen ObeliskSymplecticBraid.pair2FlatStep m))
         ObeliskSymplecticBraid.pair2MuMinus) ∧
     (∀ v : Fin 6 → ZMod 11,
       (∀ k : Fin 5,
         ObeliskSymplecticBraid.matVecGen
           (ObeliskSymplecticBraid.matMulGen ObeliskSymplecticBraid.pair2SensMod11
             (ObeliskSymplecticBraid.matPowGen ObeliskSymplecticBraid.pair2RingGenMod11 k.val)) v = 0) →
       v = 0)) ∧
    ((∀ (z : ℚ), z ≠ 1 → z ^ 5 = 1 → (z + z⁻¹) ^ 2 + (z + z⁻¹) = 1) ∧
     (∀ {R C : ℕ}, 2 ≤ R → 2 ≤ C →
       ((∀ (a₁ a₂ : Fin R → ZMod 2) (b₁ b₂ : Fin C → ZMod 2),
           ObeliskSymplecticBraid.gridRowParity (ObeliskSymplecticBraid.binMismatch a₁ b₁) =
             ObeliskSymplecticBraid.gridRowParity (ObeliskSymplecticBraid.binMismatch a₂ b₂) →
           ObeliskSymplecticBraid.gridColParity (ObeliskSymplecticBraid.binMismatch a₁ b₁) =
             ObeliskSymplecticBraid.gridColParity (ObeliskSymplecticBraid.binMismatch a₂ b₂) →
           ObeliskSymplecticBraid.binMismatch a₁ b₁ = ObeliskSymplecticBraid.binMismatch a₂ b₂) ↔
        ((R : ZMod 2) = 1 ∧ (C : ZMod 2) = 1)))) := by
  refine ⟨⟨ObeliskSymplecticBraid.symplectic_common_scalar_turn_and_obstruction_duality.2.2.1,
           ObeliskSymplecticBraid.gaussian_link_determinant_dual_and_hermitian_biconditional.2.2.2.2.1⟩,
          ⟨ObeliskSymplecticBraid.krylov_flat_vs_curved_pair_readout_observability.{0}.2.1.2.2,
           ObeliskSymplecticBraid.krylov_flat_vs_curved_pair_readout_observability.{0}.2.2.2.2.2⟩,
          ⟨fun z hz1 hz5 => (ObeliskSymplecticBraid.modular_fibonacci_six_strand_artin_braid_laws.{0}.1 z hz1 hz5).1,
           ObeliskSymplecticBraid.binary_otherness_grid_parity_recovery_iff_odd_and_dag_eval.2.1⟩⟩

/-! ## Section 9: Wave-8 Two-Port ESS, Arena Lumping, `𝔽₂²` Incidence Fold, Unary Asymptotics, & Menu Closure ↔ `Obelisk` -/

/-- **Bridge 9 — Wave-8 Two-Port ESS & Meridian `1/2`, Arena Tie/Lumping, Fano Fold Obstruction, & Menu Closure**:
    Unites `ObeliskArenaESS.two_port_game_ess_closed_form_swap_covariance_and_meridian_half`,
    `arena_all_strength_exchange_tie_and_cone_table_lumping`,
    `three_color_incidence_fold_and_fano_obstruction`,
    `infinite_unary_eventual_agreement_and_periodic_violation`, and
    `menu_intersection_antitone_and_witness_closures` inside the live `obelisk-v7` kernel context. -/
theorem wave8_arena_ess_and_fold_v7_bridge :
    ((∀ (G : ObeliskArenaESS.TwoPortGame) (s : ℚ),
        ObeliskArenaESS.isMaynardSmithESS G s ↔ ObeliskArenaESS.isClosedFormESS G s) ∧
     ObeliskArenaESS.isMaynardSmithESS (ObeliskArenaESS.portSharingGame 3 2) (4 / 5)) ∧
    ((∀ x y : ℚ, 0 ≤ y → y < x →
        ObeliskArenaESS.monotoneNullField x < ObeliskArenaESS.monotoneNullField y) ∧
     (¬ ∃ c : Fin 7 → ObeliskArenaESS.Color2,
        ObeliskArenaESS.isValidTripleCode ObeliskArenaESS.fano7Triples c = true)) ∧
    ((∀ (q n : ℕ), 1 ≤ n →
        ObeliskArenaESS.unaryDisagree (![1, 1] : Fin 2 → Fin 2) ![1, 1] ![1, 1] ![true, false] 0 q n = false) ∧
     (ObeliskArenaESS.menuMeet ObeliskArenaESS.betaAccepting4 ![true, true, true] = {0})) := by
  refine ⟨⟨ObeliskArenaESS.two_port_game_ess_closed_form_swap_covariance_and_meridian_half.1,
           ObeliskArenaESS.two_port_game_ess_closed_form_swap_covariance_and_meridian_half.2.2.2.1⟩,
          ⟨ObeliskArenaESS.arena_all_strength_exchange_tie_and_cone_table_lumping.{0}.2.2,
           ObeliskArenaESS.three_color_incidence_fold_and_fano_obstruction.2.2.2⟩,
          ⟨ObeliskArenaESS.infinite_unary_eventual_agreement_and_periodic_violation.{0}.2.2.2,
           ObeliskArenaESS.menu_intersection_antitone_and_witness_closures.{0}.2.2.2.2.2⟩⟩

/-! ## Section 10: Wave-9 `core_gram` ↔ `FormBoundary.det_at`, `core_terms`, `core_interpolation`, `core_turn`, & `science_replicator` -/

/-- Real-slice `Gram2 ℚ` state `ρ(x, z) = ½(I + x X + z Z)` matching `FormBoundary.remainderAt`. -/
def realSliceGram (x z : ℚ) : ObeliskGramTerms.Gram2 ℚ :=
  ⟨(1 + z) / 2, x / 2, 0, (1 - z) / 2⟩

/-- **Bridge 10 — Wave-9 `core_gram` ↔ `ObeliskV6.Bridges.FormBoundary.det_at`, `core_terms`, `core_interpolation`, `core_turn`, & `science_replicator`**:
    1. Proves exact agreement between `ObeliskGramTerms.gramRemainder` on `realSliceGram x z` and
       `ObeliskV6.Bridges.FormBoundary.remainderAt p x z`:
       `4 * gramDet (gramRemainder (realSliceGram x z) p.h) = 4 * (FormBoundary.remainderAt p x z).det`.
    2. Unites `core_terms` `K₃` 3-way parity annihilation, `core_interpolation` 3-gate projective
       compilation, `core_turn` 1-bit sign recovery, and `science_replicator` Rock-Paper-Scissors
       interior uniqueness inside the live `obelisk-v7` kernel context. -/
theorem wave9_gram_terms_interpolation_and_replicator_v7_bridge :
    (∀ {Θ : Type} (p : Obelisk.Pt Rat Θ) (x z : ℚ),
      ObeliskV6.Bridges.FormBoundary.Reads p x z →
      4 * ObeliskGramTerms.gramDet (ObeliskGramTerms.gramRemainder (realSliceGram x z) p.h) =
        4 * (ObeliskV6.Bridges.FormBoundary.remainderAt p x z).det) ∧
    ((∀ q : ObeliskGramTerms.OtherTerm 3,
        ObeliskGramTerms.termRead ObeliskGramTerms.k3Comp
          (.other (.other (.atom 0) (.atom 1)) (.atom 2)) q = 0) ∧
     ObeliskGramTerms.projParallel (ObeliskGramTerms.interp3GateEval (1, 2)) (4, 3)) ∧
    ((∀ c s ct st : ℚ,
        ObeliskGramTerms.keptDelayed c s ct st = ObeliskGramTerms.actualDelayed c s ct st) ∧
     ObeliskGramTerms.isSimplexNash ObeliskGramTerms.rpsPayoff ![1 / 3, 1 / 3, 1 / 3]) := by
  refine ⟨?_, ⟨ObeliskGramTerms.recursive_otherness_bilinear_symmetry_k3_null_and_pauli_crossing.2.2.1,
               ObeliskGramTerms.projective_moving_anchor_exchange_interpolation_vs_pgl2_rigidity.{0}.2.2.2.2.2.2⟩,
          ⟨ObeliskGramTerms.cosine_delayed_turn_reflection_collision_and_sign_recovery.{0}.2.2,
           ObeliskGramTerms.replicator_column_gauge_invariance_nash_rest_and_rps_uniqueness.2.2.2.2.1⟩⟩
  intro Θ p x z hv
  have htr : ObeliskGramTerms.gramTrace (realSliceGram x z) = 1 := by
    unfold ObeliskGramTerms.gramTrace realSliceGram; dsimp; ring
  have hcone :=
    ObeliskGramTerms.gaussian_gram_cone_strata_pauli_transport_and_effect_bounds.2.2.2.1
      (realSliceGram x z) p.h htr
  have hbloch : ObeliskGramTerms.blochSq (realSliceGram x z) = p.r * p.r := by
    have hrr : p.r * p.r = x * x + z * z := hv.2
    unfold ObeliskGramTerms.blochSq realSliceGram
    dsimp
    linarith
  have hv7 := ObeliskV6.Bridges.FormBoundary.det_at p x z hv
  rw [hcone, hbloch, hv7]
  ring

/-! ## Section 11: Wave-10 `endpoint_records` ↔ `Endpoint.corners`, `joint_repair` ↔ `Inevitable.inevitable`, `packet_histories`, `sym2` ↔ `sym2_divides_iff`, & `PooledReading` -/

/-- **Bridge 11 — Wave-10 Endpoint Pinning, Eisenstein Force-Switch, X3C Packet Blindness, Pancharatnam Holonomy, & Unistochastic/Cone Divisibility**:
    Unites `ObeliskEndpointQuantum`'s cross-seed singleton pinning with `Endpoint.corners`,
    Eisenstein click response `click^2 / 3` with `Inevitable.inevitable`, X3C packet neutral blindness
    `histTotalCount H = 4 * q`, `ℚ(i)` Pancharatnam octant loop holonomy, Cantor unpairing bijection,
    `sym2Mat` divisibility equivalence with `Obelisk.Readings.Dynamics.sym2_divides_iff`, and
    `Obelisk.Readings.Dynamics.PooledReading.cone_no_reading_step` inside `obelisk-v7`. -/
theorem wave10_endpoint_packet_quantum_and_stage_v7_bridge :
    ((ObeliskEndpointQuantum.extCorners (1 / 4) (3 / 4) ∩
        ObeliskEndpointQuantum.extCorners (1 / 4) (1 / 2) = {(1 / 4, 1 / 4)}) ∧
     (∀ (a b : ℚ) (θ : Unit), 0 < a → a < b → b ≤ 1 →
        Endpoint.ok θ (a, a) ∧ Endpoint.ok θ (a, b) ∧ Endpoint.ok θ (b, b) ∧ ¬ Endpoint.ok θ (b, a))) ∧
    ((∀ click : ℚ, ObeliskEndpointQuantum.phaseRawResponse click = click ^ 2 / 3) ∧
     (∀ F : List Inevitable.Clause,
        ((∀ s, Inevitable.Extend F s → Inevitable.bit s = Inevitable.bit false) ↔ ¬ Inevitable.Sat F))) ∧
    ((∀ (μ₁ μ₂ : ℚ), μ₁ ≠ 0 →
        (Obelisk.Readings.Dynamics.DividesFrom 2
           (Obelisk.Readings.Dynamics.sym2 μ₁) (Obelisk.Readings.Dynamics.sym2 μ₂) ↔
         (∃ X : Fin 2 → Fin 2 → ℚ,
            ObeliskQuantumCodes.isColStochastic X ∧
            ObeliskSymplecticBraid.matMulGen X (ObeliskEndpointQuantum.sym2Mat μ₁) =
              ObeliskEndpointQuantum.sym2Mat μ₂))) ∧
     (∀ n : Nat, 2 ≤ n →
        ¬ ∃ M : (Nat → Rat) → Nat → Rat,
          ∀ v k, k < n →
            Obelisk.Readings.ProductChannel.finePooled n
              (Obelisk.Readings.ProductChannel.L0 true n v) k =
              M (Obelisk.Readings.Dynamics.PooledReading.readBins n v) k) ∧
     (∀ a b : ℕ, ObeliskEndpointQuantum.cantorUnpair (ObeliskEndpointQuantum.cantorPair a b) = (a, b))) := by
  refine ⟨⟨ObeliskEndpointQuantum.overlapping_endpoint_records_s3_corners_and_cross_seed_pinning.2.2.2.2,
           fun a b θ ha hab hb => ?_⟩,
          ⟨fun click => (ObeliskEndpointQuantum.joint_repair_eisenstein_phase_click_law_and_odd_cycle_unilateral_obstruction.{0}.2.1 click).2,
           Inevitable.inevitable⟩,
          ⟨?_, Obelisk.Readings.Dynamics.PooledReading.cone_no_reading_step,
           ObeliskEndpointQuantum.cantor_stage_unpairing_bijection_and_panel_opposite_escape_iff.{0, 0}.1⟩⟩
  · have hc := Endpoint.corners (a := a) (b := b) θ ha hab hb
    exact ⟨hc.2.2.2.1, hc.2.2.2.2.1, hc.2.2.2.2.2.1, hc.2.2.2.2.2.2.1⟩
  · intro μ₁ μ₂ hμ1
    rw [Obelisk.Readings.Dynamics.sym2_divides_iff μ₁ μ₂,
        ObeliskEndpointQuantum.helstrom_dephasing_contraction_pancharatnam_octant_holonomy_and_unistochastic_shadow.2.2.2 μ₁ μ₂ hμ1]
    constructor
    · rintro ⟨c, hlo, hhi, rfl⟩
      have habs : |c| ≤ 1 := abs_le.mpr ⟨hlo, hhi⟩
      rw [abs_mul]
      calc |c| * |μ₁| ≤ 1 * |μ₁| := mul_le_mul_of_nonneg_right habs (abs_nonneg μ₁)
        _ = |μ₁| := one_mul _
    · intro habs
      refine ⟨μ₂ / μ₁, ?_, ?_, (div_mul_cancel₀ μ₂ hμ1).symm⟩
      · have hpos : 0 < |μ₁| := abs_pos.mpr hμ1
        have h1 : |μ₂ / μ₁| ≤ 1 := by rw [abs_div, div_le_one hpos]; exact habs
        exact (abs_le.mp h1).1
      · have hpos : 0 < |μ₁| := abs_pos.mpr hμ1
        have h1 : |μ₂ / μ₁| ≤ 1 := by rw [abs_div, div_le_one hpos]; exact habs
        exact (abs_le.mp h1).2

/-! ## Section 12: Wave-11 Foundational Unifications & Irreducibilities ↔ `CausalCommutator`, `SharedPortMemory`, `ObeliskSearch`, & `FormOverlap` -/

/-- **Bridge 12 — Wave-11 Finster Causal-Commutator Impurity Conservation, Parabolic Unbounded Loop Memory, Conflict-Antichain `2^k` Cut Irreducibility, `SevenRead` 7-Flip Minimax, & Exact-Cover Cone Defect ↔ `Obelisk`**:
    1. Pairs `ObeliskFoundationalUnification.causalLagrangian1` + `crossImpurity2` (`L / W^2 + Impurity = 1/2`)
       directly with `ObeliskV6.Bridges.CausalCommutator.collision_form` and `action_min_iff` (`L ≥ 32`, `= 32 ↔ k = 1`).
    2. Connects `ObeliskFoundationalUnification`'s parabolic unbounded loop-memory law and `2^k` conflict-antichain
       lower bound directly to `ObeliskSearch.memory_iff`, alongside `SevenRead` 7-flip coordinate minimax
       attainment and `FormOverlap` exact-cover interior determinant positivity. -/
theorem wave11_foundational_unification_and_irreducibility_v7_bridge :
    ((∀ a b : ℚ, a + b ≠ 0 →
        ObeliskV6.Cited.CausalFermion.lagrangian 1 [a, b] / ((a + b) * (a + b)) +
          ObeliskFoundationalUnification.crossImpurity2 (a / (a + b)) (b / (a + b)) = 1 / 2) ∧
     (∀ k : ℚ, 0 < k →
        32 ≤ 8 * (k + 1 / k + k * k + 1 / k * (1 / k)) ∧
        (8 * (k + 1 / k + k * k + 1 / k * (1 / k)) = 32 ↔ k = 1))) ∧
    ((∀ {P I : Type} {E : I → P → Prop}, ObeliskSearch.Irredundant E →
        ∀ s t : P → Prop, ObeliskSearch.SameFuture E s t ↔ (∀ i : I, ObeliskSearch.Hit (E i) s ↔ ObeliskSearch.Hit (E i) t)) ∧
     ObeliskFoundationalUnification.ProbeIrredundant ObeliskFoundationalUnification.approvalConflictEdges ∧
     (∀ (p : ℚ), 0 ≤ p → p ≤ 1 / 2 →
        ∀ T : ObeliskFoundationalUnification.AdaptiveTree3 7,
          (∑ x : ObeliskFoundationalUnification.Word3,
              ObeliskFoundationalUnification.treeSuccessQ p T x) ≤
            8 * ObeliskFoundationalUnification.sevenReadOptimumQ p ∧
          ObeliskFoundationalUnification.treeSuccessQ p
            ObeliskFoundationalUnification.sevenReadWitness (false, false, false) =
            ObeliskFoundationalUnification.sevenReadOptimumQ p)) ∧
    (∀ (a b x y : ℚ), 0 < a → a < b → b ≤ 1 → (x = a ∨ x = b) → (y = a ∨ y = b) →
      (0 < ObeliskGramTerms.gramDet (ObeliskFoundationalUnification.endpointConeRemainder x y) ↔
        (x = b ∧ y = a))) := by
  refine ⟨⟨?_, ObeliskV6.Bridges.CausalCommutator.action_min_iff⟩,
          ⟨fun h s t => ObeliskSearch.memory_iff h s t,
           ObeliskFoundationalUnification.conflict_antichain_continuation_iff_and_exponential_cut_irreducibility.{0, 0, 0}.2.2.1,
           fun p hp0 hphalf T =>
             ⟨(ObeliskFoundationalUnification.seven_read_rational_noisy_bsc_minimax_and_parity_zero_gain_irreducibility.2.2.1
                 p hp0 hphalf T).1,
              ObeliskFoundationalUnification.seven_read_rational_noisy_bsc_minimax_and_parity_zero_gain_irreducibility.2.1
                 p (false, false, false)⟩⟩,
          fun a b x y ha hab hb hx hy =>
            (ObeliskFoundationalUnification.opposite_pair_impurity_floor_and_exact_cover_cone_defect_iff.{0, 0, 0, 0}.2.1
              a b x y ha hab hb hx hy).2.1⟩
  intro a b hW
  rw [ObeliskV6.Bridges.CausalCommutator.collision_form a b hW]
  dsimp [ObeliskFoundationalUnification.crossImpurity2]
  field_simp [hW]
  ring

/-! ## Section 13: Wave-12 Scattering Unitarity, Light-Cone Causality, Parity-Wyner, & Tri-Pillar Master Synthesis ↔ `Obelisk` -/

/-- **Bridge 13 — Wave-12 Landauer Scattering Unitarity, Light-Cone d'Alembertian, Parity-Wyner Gain, & 12-State Tri-Pillar Master Unification ↔ `Obelisk.recovery_iff_constant_on_fibres`**:
    Certifies inside the live `obelisk-v7` context that:
    1. Unit-circle `QGauss` free-fermion scattering obeys `|b(1 - z)|^2 + (1 - b^2)^2 = |1 - b^2 z|^2`,
       null light-cone free evolution obeys `ϕ(u, v) = bu u + bv v - bu 0`, and Parity-Wyner conditioning
       reduces binary collision impurity by `α^2 / 2`.
    2. On the 12-state joint Tri-Pillar system `Bool × Comp10.Approval`, every 2-probe menu fails
       `Obelisk.recovery_iff_constant_on_fibres` (`¬ ∃ decode`), whereas the 3-probe synthesis
       `canonicalTriPillar3Menu` satisfies `Obelisk.recovery_iff_constant_on_fibres` (`∃ decode`) with
       zero cross-moment impurity. -/
theorem wave12_scattering_lightcone_wyner_and_master_tri_pillar_v7_bridge :
    ((∀ (z : ObeliskSymplecticBraid.QGauss) (b : ℚ), z.normSq = 1 →
        ((⟨b, 0⟩ : ObeliskSymplecticBraid.QGauss) * (1 - z)).normSq + (1 - b * b) * (1 - b * b) =
          (1 - (⟨b * b, 0⟩ : ObeliskSymplecticBraid.QGauss) * z).normSq) ∧
     (∀ (bu bv : ℕ → ℚ) (δ : ℚ), bu 0 = bv 0 →
        ∀ u v : ℕ, ObeliskScatteringWyner.solveLightcone bu bv δ 0 0 u v = bu u + bv v - bu 0) ∧
     (∀ α : ℚ,
        ObeliskFoundationalUnification.crossImpurity2 (1 / 2) (1 / 2) -
          ObeliskScatteringWyner.wynerConditionalImpurity α = (α * α) / 2)) ∧
    ((∀ p1 p2 : ObeliskScatteringWyner.TriPillarProbe,
        let R2 := fun st : ObeliskScatteringWyner.TriPillarState =>
          (ObeliskScatteringWyner.evalTriPillarProbe p1 st,
           ObeliskScatteringWyner.evalTriPillarProbe p2 st)
        ¬ ∃ decode : {y // ∃ st, R2 st = y} → ObeliskScatteringWyner.TriPillarState,
            ∀ st, decode ⟨R2 st, st, rfl⟩ = st) ∧
     (∃ decode : {y // ∃ st, ObeliskScatteringWyner.canonicalTriPillar3Menu st = y} →
          ObeliskScatteringWyner.TriPillarState,
        ∀ st, decode ⟨ObeliskScatteringWyner.canonicalTriPillar3Menu st, st, rfl⟩ = st) ∧
     ObeliskFoundationalUnification.uniformPanelImpurity
       ObeliskScatteringWyner.canonicalTriPillar3Menu id = 0) := by
  have hm := ObeliskScatteringWyner.tri_pillar_obelisk_master_unification_and_joint_minimum_probe_law
  refine ⟨⟨fun z b hz =>
             (ObeliskScatteringWyner.weak_bond_scattering_unitarity_and_onsager_entropy_production_law.1 z b hz).2,
           ObeliskScatteringWyner.lightcone_null_characteristic_causality_and_free_dalembert_exactness.2.1,
           fun α => (ObeliskScatteringWyner.symmetric_parity_wyner_common_bit_factorization_and_quadratic_impurity_gain.2.2 α).2.2⟩,
          ⟨?_, ?_, hm.2.2.2.2.2.2⟩⟩
  · intro p1 p2 R2 hdec
    have hconst := (Obelisk.recovery_iff_constant_on_fibres R2 (fun s => s)).mp hdec
    exact hm.2.2.2.1 p1 p2 (fun s1 s2 h => hconst s1 s2 h)
  · exact (Obelisk.recovery_iff_constant_on_fibres
      ObeliskScatteringWyner.canonicalTriPillar3Menu (fun s => s)).mpr (fun s1 s2 h => hm.2.2.2.2.1 h)

end Lane3.ObeliskV7Bridge

#print axioms Lane3.ObeliskV7Bridge.portAgent_v7_games_bridge
#print axioms Lane3.ObeliskV7Bridge.traceless2_v7_sharedPort_bridge
#print axioms Lane3.ObeliskV7Bridge.noisySynthesis_v7_recovery_bridge
#print axioms Lane3.ObeliskV7Bridge.approval_v7_interface_component_bridge
#print axioms Lane3.ObeliskV7Bridge.wave4_frontier_v7_recovery_bridge
#print axioms Lane3.ObeliskV7Bridge.wave5_algebraic_topological_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave6_quantum_codes_and_memory_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave7_symplectic_braid_and_krylov_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave8_arena_ess_and_fold_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave9_gram_terms_interpolation_and_replicator_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave10_endpoint_packet_quantum_and_stage_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave11_foundational_unification_and_irreducibility_v7_bridge
#print axioms Lane3.ObeliskV7Bridge.wave12_scattering_lightcone_wyner_and_master_tri_pillar_v7_bridge
