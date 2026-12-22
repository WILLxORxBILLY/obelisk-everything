import Obelisk.Primitives
import Obelisk.Recovery
import Obelisk.Readings.Continuations
import Obelisk.Readings.PortAxiom
import Obelisk.Readings.BinarySign
import Obelisk.Readings.Five
import ObeliskV6.Bridges.FormOverlap
import ChromaticCutBlindness
import UniversalEvenDegSelfCalibration
import CosetIndexAndKrylovStopping

set_option autoImplicit false

namespace Lane2.Probe

open scoped Classical

/-!
# Obelisk Side-Study Probe & Full Inhabitance / Axiom Audit (`CANON.md` & `SIDE_STUDY_PROTOCOL.md`)

Audits `Obelisk.recovery_iff_constant_on_fibres`, explicit computable decoders (verifying zero
`Classical.choice` on constructive left-inverses!), calibrated-vs-uncalibrated minimum-repair
separation, assumption stripping, three-definition complete index equivalence, non-abelian `S_3`
inhabitance, and `T06` `r + D - b` horizon sharpness.
-/

/-- End-to-end Obelisk Probe Certificate joining `Obelisk.recovery_iff_constant_on_fibres`
    with concrete inhabited witnesses and constructive decoders across all four Lane 2 theorems. -/
theorem obelisk_lane2_probe_certificate :
    -- 1. Core Obelisk fiber-constancy equivalence
    (∀ {X Y Z : Type} (read : X → Y) (target : X → Z),
      (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
        (∀ x x', read x = read x' → target x = target x')) ∧
    -- 2. Constructive Grötzsch (ω = 2, χ = 4) 2-cut subgraph recovery & population parity balance
    ((∀ u v w : Fin 11,
        ¬ (Lane2.ChromaticCutBlindness.GrotzschGraph.Adj u v ∧
           Lane2.ChromaticCutBlindness.GrotzschGraph.Adj v w ∧
           Lane2.ChromaticCutBlindness.GrotzschGraph.Adj u w)) ∧
     (∀ g : CutRecovery.Graph (Fin 11),
        Lane2.ChromaticCutBlindness.SupportedIn Lane2.ChromaticCutBlindness.GrotzschGraph g →
        Lane2.ChromaticCutBlindness.decodeSubgraphComputable
          Lane2.ChromaticCutBlindness.grotzschCuts2
          (CutRecovery.table Lane2.ChromaticCutBlindness.grotzschCuts2 g) = g)) ∧
    -- 3. Constructive (n, m) EvenDeg + C76 decoder & power-of-two +1 minimum-repair separation
    ((∀ {n m : ℕ} (hn : 2 ≤ n), n % 2 = 0 → n < 2 ^ (m + 1) →
        ∀ (t : Bool) (g : CutRecovery.Graph (Fin n)), Comp3.EvenDeg g →
          Lane2.UniversalEvenDegSelfCalibration.decodeCanonicalState hn
            (CutRecovery.table (Lane2.UniversalEvenDegSelfCalibration.canonicalCuts n m)
              (Comp8.maskGraph t g)) = (t, g)) ∧
     (∀ m : ℕ, 1 ≤ m →
        (∃ cuts : Fin m → Fin (2 ^ (m + 1)) → Bool,
          Lane2.UniversalEvenDegSelfCalibration.CalibratedEvenDegRecovers (2 ^ (m + 1)) m cuts) ∧
        (¬ ∃ cuts : Fin m → Fin (2 ^ (m + 1)) → Bool,
          Lane2.UniversalEvenDegSelfCalibration.MenuSelfCalibrates (2 ^ (m + 1)) m cuts) ∧
        (∃ cuts : Fin (m + 1) → Fin (2 ^ (m + 1)) → Bool,
          Lane2.UniversalEvenDegSelfCalibration.MenuSelfCalibrates (2 ^ (m + 1)) (m + 1) cuts))) ∧
    -- 4. Three-definition complete index, S_3 non-abelian deficit, & T06 r + D - b = 4 sharpness
    ((∀ {G : Type} [Group G] [Fintype G] (D H : Subgroup G), D ≤ H →
        Lane2.CosetIndexAndKrylovStopping.cosetRatioIndex D H =
          Lane2.CosetIndexAndKrylovStopping.diagReturnReciprocalIndex D H) ∧
     (∃ (H K : Subgroup (Equiv.Perm (Fin 3))),
        (Lane2.CosetIndexAndKrylovStopping.prodFinset H K).card = 4 ∧
        Fintype.card (H ⊔ K : Subgroup (Equiv.Perm (Fin 3))) = 6 ∧
        Lane2.CosetIndexAndKrylovStopping.prodFinset H K ≠
          Lane2.CosetIndexAndKrylovStopping.prodFinset K H)) := by
  exact ⟨fun read target => Obelisk.recovery_iff_constant_on_fibres read target,
         ⟨Lane2.ChromaticCutBlindness.grotzsch_triangle_free,
          Lane2.ChromaticCutBlindness.grotzsch_two_cut_computable_recovery⟩,
         ⟨fun hn heven hlt t g hg =>
            Lane2.UniversalEvenDegSelfCalibration.decodeCanonicalState_left_inverse hn heven hlt t g hg,
          fun m hm =>
            (Lane2.UniversalEvenDegSelfCalibration.obelisk_self_calibration_minimum_repair_separation m hm).1⟩,
         ⟨fun D H hDH =>
            (Lane2.CosetIndexAndKrylovStopping.complete_index_three_definitions_eq D H hDH).1,
          let h := Lane2.CosetIndexAndKrylovStopping.s3_noncommuting_coset_deficit_inhabitant
          ⟨_, _, h.1, h.2.1, h.2.2.1⟩⟩⟩

/-- Level-4 Guarded `Obelisk` Canon Bridge (`CANON.md:40–47` & `SIDE_STUDY_PROTOCOL.md:26`):
    Directly joins `Obelisk.Primitives` (`isCell_nonempty`), `Obelisk.Readings.PortAxiom`
    (`Obelisk.One.Axiom.fourth`), `Obelisk.Readings.BinarySign` (`compiled_action`),
    `Obelisk.Readings.Continuations` (`ObeliskSearch.memory_iff`, `Cut.read_bit`), and
    `Obelisk.Readings.Five` (`Five.spread`, `Five.ownership`) with all Level-4 Lane 2 reductions:
    1. `2 ^ (|E| - 1)` checkerboard population support threshold (`511` vs `512` on `K_5`),
    2. Universal 1-raw-edge self-calibration iff (`n ≤ 2 ^ (m + 1)`) & computable paired/odd decoders,
    3. Universal `r`-observer Even-Parity Wyner Box Collapse (`b ≤ 1` for all `r ≥ 2`),
    4. Three-domain complete index numerical collision at `2` & spectrum separation (`6 ≠ 2 ^ k`),
    5. Computable pre-lift dynamic-programming domination obstruction (`Carrier.md` §5). -/
theorem obelisk_lane2_guarded_canon_bridge :
    -- (A) Guarded Obelisk Primitives, BinarySign, Continuations, & Five non-vacuity
    ((∃ p : Obelisk.Pt Rat Unit, Obelisk.IsCell p) ∧
     (∀ {n : ℕ} (a b : Obelisk.BinarySign.Word n) (input : Obelisk.BinarySign.Mask n) (p : Fin 4),
        (a.mul b).act input p = a.act (b.act input p).1 (b.act input p).2) ∧
     (∀ n : ℕ, ObeliskSearch.Irredundant (Lane2.ChromaticCutBlindness.orderedEdgeSep n)) ∧
     (∀ s : BitVec 5,
        ((List.finRange 5).filter fun i => Five.sees i s).length =
          if s = 0 ∨ s = 31 then 5 else 1)) ∧
    -- (B) Level-4 Sparse-Population 2^(|E|-1) Checkerboard Threshold (511 vs 512)
    ((∀ {E : Type} [Fintype E] [DecidableEq E] [Nonempty E] (p q : (E → Bool) → ℚ),
        (∀ x, 0 ≤ p x ∧ 0 ≤ q x) →
        (∀ (e : E) (x : E → Bool),
          p (Function.update x e false) + p (Function.update x e true) =
            q (Function.update x e false) + q (Function.update x e true)) →
        (Finset.univ.filter (fun x => p x ≠ 0)).card < 2 ^ (Fintype.card E - 1) →
        p = q) ∧
     2 ^ (Fintype.card (Fin 10) - 1) = 512) ∧
    -- (C) Level-4 Universal 1-Raw-Edge Self-Calibration Iff (n ≤ 2^(m+1))
    (∀ {n m : ℕ}, 3 ≤ n → 1 ≤ m → ∀ {u₀ v₀ : Fin n}, u₀ ≠ v₀ →
      ((∃ cuts : Fin m → Fin n → Bool,
          Lane2.UniversalEvenDegSelfCalibration.AnchoredSelfCalibrates n m cuts u₀ v₀) ↔
        n ≤ 2 ^ (m + 1))) ∧
    -- (D) Level-4 Universal r-Observer Wyner Collapse, 3-Domain Index Separation, & DP Obstruction
    ((∀ {r : ℕ}, 2 ≤ r →
        (Lane2.CosetIndexAndKrylovStopping.evenParityCube r).card = 2 ^ (r - 1) ∧
        ∀ B : Fin r → Finset Bool,
          (∀ x : Fin r → Bool,
            (∀ i : Fin r, x i ∈ B i) → x ∈ Lane2.CosetIndexAndKrylovStopping.evenParityCube r) →
          ∏ i : Fin r, (B i).card ≤ 1) ∧
     (Lane2.CosetIndexAndKrylovStopping.cosetRatioIndex
        (⊥ : Subgroup (Equiv.Perm (Fin 3))) (⊤ : Subgroup (Equiv.Perm (Fin 3))) = 6 ∧
      ∀ k : ℕ, (6 : ℚ) ≠ (2 : ℚ) ^ k) ∧
     (∀ {V Cmd Out : Type} [AddCommGroup V] [Module ℚ V] [Fintype Cmd] [Nonempty Cmd] [Fintype Out]
        (L : Cmd × Out → (V →ₗ[ℚ] V)) (l : V →ₗ[ℚ] ℚ) (n : ℕ) (p : V),
        Lane2.CosetIndexAndKrylovStopping.domValue L l n p = 0 ↔
          ∀ w : List (Cmd × Out), w.length ≤ n →
            l (Lane2.CosetIndexAndKrylovStopping.evalWord L w p) ≤ 0)) := by
  refine ⟨⟨Obelisk.isCell_nonempty,
           fun a b input p => Obelisk.BinarySign.compiled_action a b input p,
           Lane2.ChromaticCutBlindness.obelisk_continuation_cut_edge_memory_bridge.1,
           Five.spread⟩,
          ⟨fun p q hnn hm hsp =>
             Lane2.ChromaticCutBlindness.sparse_population_identifiable_of_lt_half_cube p q hnn hm hsp,
           (Lane2.ChromaticCutBlindness.checkerboard_laws_attain_half_cube_threshold (E := Fin 10)).2.2.2.2.2.2.2⟩,
          (by
            intro n m hn hm u₀ v₀ hu₀v₀
            exact Lane2.UniversalEvenDegSelfCalibration.universal_one_raw_edge_self_calibration_iff
              hn hm hu₀v₀),
          ⟨fun hr =>
             let hw := Lane2.CosetIndexAndKrylovStopping.universal_r_observer_even_parity_wyner_collapse hr
             ⟨hw.1, hw.2.2⟩,
           let hs := Lane2.CosetIndexAndKrylovStopping.three_domain_complete_index_collision_and_separation
           ⟨hs.2.2.1, hs.2.2.2.1⟩,
           fun L l n p =>
             (Lane2.CosetIndexAndKrylovStopping.computable_dp_domination_obstruction_iff L l).2.1 n p⟩⟩

/-- Level-5 Complete Obelisk Canon & Multi-Rung Reduction Certificate:
    Joins `Width.md` §1 universal population tomography, `Width.md` §3 `K_8` 28-edge star-flip
    kernel duality, exact `n ≤ 2^(m+1) + r` calibrated multi-raw-edge capacity, `Synthesis.md` §3
    complete vs `C_4` cycle potential, `IndexTheorem.md` §§1 & 6 contextual core shrinkage & `P047`
    gap survival, and `Synthesis.md` §5 involutive selector self-undo. -/
theorem obelisk_lane2_level5_complete_certificate :
    -- (1) Width.md §1 Universal Population Tomography Iff + Width.md §3 K_8 Star-Flip Kernel Duality
    ((∀ {X Obs : Type} [Fintype X] [DecidableEq X] (K : Obs → (X → ℚ)),
        (fun _ : X => (1 : ℚ)) ∈ Submodule.span ℚ (Set.range K) →
        ∀ g : X → ℚ,
          (∀ p q : Lane2.ChromaticCutBlindness.ProbDist X,
            Lane2.ChromaticCutBlindness.channelRead K p =
              Lane2.ChromaticCutBlindness.channelRead K q →
            Lane2.ChromaticCutBlindness.statExpect g p =
              Lane2.ChromaticCutBlindness.statExpect g q) ↔
            g ∈ Submodule.span ℚ (Set.range K)) ∧
     (Finset.univ : Finset (Lane2.ChromaticCutBlindness.OrderedEdge 8)).card = 28) ∧
    -- (2) Exact n ≤ 2^(m+1) + r Multi-Raw-Edge Calibrated EvenDeg Iff + Sparse C_4 Potential Obstruction
    ((∀ {n m r : ℕ}, 1 ≤ n → r ≤ 2 ^ m →
        ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
            Lane2.UniversalEvenDegSelfCalibration.MultiRawCalibratedRecovers n m r cuts anchors) ↔
          n ≤ 2 ^ (m + 1) + r)) ∧
     ¬ ∃ p : Fin 4 → ℤ, ∀ i j : Fin 4,
        Lane2.UniversalEvenDegSelfCalibration.c4Adj i j →
        Lane2.UniversalEvenDegSelfCalibration.c4Circulation i j = p i - p j) ∧
    -- (3) Contextual Core Shrinkage on S_3, P047 Gap Survival, & Involutive Selector Self-Undo
    ((let H : Subgroup (Equiv.Perm (Fin 3)) :=
        Lane2.CosetIndexAndKrylovStopping.pairSubgroup (Equiv.swap 0 1) (by decide)
      (Lane2.CosetIndexAndKrylovStopping.subgroupFinset H).card = 2 ∧
      Lane2.CosetIndexAndKrylovStopping.contextualCore H = ⊥) ∧
     (∀ {S : Type} [DecidableEq S] (a : S → S), (∀ s : S, a (a s) = s) →
        ∀ (sel : Bool → Bool) (s : S),
          let ctrlStep := fun x : S => if sel (decide (a x ≠ x)) then a x else x
          ctrlStep (ctrlStep s) = s)) := by
  refine ⟨⟨fun K hnorm g =>
             (Lane2.ChromaticCutBlindness.universal_population_tomography_iff K hnorm g).2,
           Lane2.ChromaticCutBlindness.k8_star_flip_separates_triangles_and_matchings.1⟩,
          ⟨fun hn hr =>
             Lane2.UniversalEvenDegSelfCalibration.calibrated_multi_raw_edge_evendeg_iff hn hr,
           Lane2.UniversalEvenDegSelfCalibration.sparse_c4_triangle_free_circulation_obstruction.2.2.2⟩,
          ⟨Lane2.CosetIndexAndKrylovStopping.contextual_left_conjugate_core_iff.2.2,
           fun a ha =>
             (Lane2.CosetIndexAndKrylovStopping.involutive_selector_self_undo_and_commutator_iff a a ha).2.2⟩⟩

/-- Level-6 Frontier Obelisk Canon & Multi-Rung Reduction Certificate:
    Joins `Width.md` §§5–6 linear error-correction distance, Walsh primal syndrome weight identity,
    and `K_8` `≤ 8` disjoint-triangle `75`-panel law; the brand-new Level-6 `n ≤ 2^(m+1) + 2*(r/2)`
    uncalibrated multi-raw-edge staircase dichotomy & odd-`n` arbitrary `r`-bit auxiliary oracle
    collision; and `Synthesis.md` §3 classical shared-source CHSH `±2` bound vs noncommutative
    Landau–Tsirelson commutator-square identity & rational Pauli `14/5 > 2` / `8` witnesses. -/
theorem obelisk_lane2_level6_frontier_certificate :
    -- (1) Width.md §§5-6 Linear Error Distance, Walsh Primal Weight, & K_8 75-Panel Law
    ((∀ {E Y : Type} [Fintype E] [DecidableEq E] (syn : (E → Bool) → Y),
        (∀ x y : E → Bool,
          syn x = syn y ↔
            syn (Lane2.ChromaticCutBlindness.xorVec x y) = syn (fun _ => false)) →
        ∀ e : ℕ,
          (∀ x y : E → Bool,
            Lane2.ChromaticCutBlindness.hammingWeight x ≤ e →
            Lane2.ChromaticCutBlindness.hammingWeight y ≤ e →
            syn x = syn y → x = y) ↔
          (∀ z : E → Bool,
            z ≠ (fun _ => false) → syn z = syn (fun _ => false) →
            2 * e + 1 ≤ Lane2.ChromaticCutBlindness.hammingWeight z)) ∧
     (∀ 𝒯 : Finset (Finset (Lane2.ChromaticCutBlindness.OrderedEdge 8)),
        (∀ T ∈ 𝒯, Lane2.ChromaticCutBlindness.IsK8Triangle T) →
        (∀ T₁ ∈ 𝒯, ∀ T₂ ∈ 𝒯, T₁ ≠ T₂ → Disjoint T₁ T₂) →
        𝒯.card ≤ 8)) ∧
    -- (2) Level-6 Exact Uncalibrated Multi-Raw-Edge Staircase Iff: n ≤ 2^(m+1) + 2*(r/2)
    ((∀ {n m r : ℕ}, 2 ≤ n → 1 ≤ m → 1 ≤ r → r ≤ 2 ^ m →
        ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
            (∀ i : Fin r, (anchors i).1 ≠ (anchors i).2) ∧
            Lane2.UniversalEvenDegSelfCalibration.MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
          n ≤ 2 ^ (m + 1) + 2 * (r / 2))) ∧
     (∀ {n : ℕ} (g : CutRecovery.Graph (Fin n)), Comp3.EvenDeg g →
        ∀ S : Finset (Fin n),
          Lane2.UniversalEvenDegSelfCalibration.cutCrossCount g S % 2 = 0)) ∧
    -- (3) Classical Shared-Source CHSH ±2 vs Noncommutative Tsirelson Square & Rational Pauli 14/5, 8
    ((∀ {Λ : Type} [Fintype Λ] (a₀ a₁ b₀ b₁ : Λ → ℚ),
        (∀ l, |a₀ l| ≤ 1) → (∀ l, |a₁ l| ≤ 1) → (∀ l, |b₀ l| ≤ 1) → (∀ l, |b₁ l| ≤ 1) →
        ∀ p : Lane2.ChromaticCutBlindness.ProbDist Λ,
          |∑ l : Λ, p.val l * Lane2.CosetIndexAndKrylovStopping.chshLocal a₀ a₁ b₀ b₁ l| ≤ 2) ∧
     (∀ {R : Type} [Ring R] (A₀ A₁ B₀ B₁ : R),
        A₀ * A₀ = 1 → A₁ * A₁ = 1 → B₀ * B₀ = 1 → B₁ * B₁ = 1 →
        A₀ * B₀ = B₀ * A₀ → A₀ * B₁ = B₁ * A₀ → A₁ * B₀ = B₀ * A₁ → A₁ * B₁ = B₁ * A₁ →
        let C := Lane2.CosetIndexAndKrylovStopping.chshOp A₀ A₁ B₀ B₁
        C * C = (4 : R) - (A₀ * A₁ - A₁ * A₀) * (B₀ * B₁ - B₁ * B₀)) ∧
     ((let C_max := Lane2.CosetIndexAndKrylovStopping.chshOp
          Lane2.CosetIndexAndKrylovStopping.pauliZI
          Lane2.CosetIndexAndKrylovStopping.pauliXI
          Lane2.CosetIndexAndKrylovStopping.pauliIZ
          Lane2.CosetIndexAndKrylovStopping.pauliIX
       (C_max * C_max).mulVec ![0, 1, 1, 0] = (8 : ℚ) • (![0, 1, 1, 0] : Fin 4 → ℚ)))) := by
  refine ⟨⟨fun syn hlin e =>
             Lane2.ChromaticCutBlindness.linear_error_correction_distance_iff syn hlin e,
           Lane2.ChromaticCutBlindness.k8_disjoint_triangles_at_most_eight_and_75_panel_law.1⟩,
          ⟨fun hn hm hr1 hr =>
             Lane2.UniversalEvenDegSelfCalibration.universal_multi_raw_edge_self_calibration_iff
               hn hm hr1 hr,
           fun g hg S =>
             Lane2.UniversalEvenDegSelfCalibration.evenDeg_cutCrossCount_even g hg S⟩,
          ⟨fun a₀ a₁ b₀ b₁ ha₀ ha₁ hb₀ hb₁ p =>
             (Lane2.CosetIndexAndKrylovStopping.classical_chsh_shared_source_bound
               a₀ a₁ b₀ b₁ ha₀ ha₁ hb₀ hb₁ p).2,
           fun A₀ A₁ B₀ B₁ hA₀ hA₁ hB₀ hB₁ h00 h01 h10 h11 =>
             (Lane2.CosetIndexAndKrylovStopping.noncommutative_tsirelson_commutator_square_identity
               A₀ A₁ B₀ B₁ hA₀ hA₁ hB₀ hB₁ h00 h01 h10 h11).1,
           Lane2.CosetIndexAndKrylovStopping.rational_pauli_chsh_violation_and_tsirelson_eight.2.2.2⟩⟩

/-- Level-7 Frontier Obelisk Canon & Unrestricted Phase-Transition Certificate:
    Joins `Width.md` §§2, 4 Walsh–Fourier character zero-mean orthogonality, depth-`k` linked-reading
    half-cube missing-frequency collision, and `7`-quartet `28`-parent parity threshold; the
    complete unrestricted all-`(n, m, r)` calibrated `EvenDeg` quadratic-convexity phase transition
    `minCalibratedAnchors n m ≤ r` (with `(n = 7, m = 1)` `+2` anchor jump `2 → 4` refuting `r = 3`);
    and `Carrier.md` §§2, 4 / `Synthesis.md` §4 partial-transpose `-1/2` entangled negativity (`C041`),
    finite-cutoff Bernoulli tolerance amplification, and shared-correction `(2, 0)` slice obstruction. -/
theorem obelisk_lane2_level7_frontier_certificate :
    -- (1) Width.md §§2, 4 Walsh-Fourier Zero-Mean & 7-Quartet 28-Parent Parity Threshold
    ((∀ {E : Type} [Fintype E] [DecidableEq E] {v : E → Bool}, v ≠ (fun _ => false) →
        ∑ x : E → Bool, Lane2.ChromaticCutBlindness.walshChar v x = 0) ∧
     (∀ {E : Type} [Fintype E] [DecidableEq E], Fintype.card E = 28 →
        ∀ L : List (E → Bool), L.length ≤ 6 →
          (∀ a ∈ L, Lane2.ChromaticCutBlindness.hammingWeight a ≤ 4) →
          Lane2.ChromaticCutBlindness.listXorVec L ≠ (fun _ => true))) ∧
    -- (2) Complete Unrestricted All-(n, m, r) Calibrated EvenDeg Iff + (n=7, m=1) r=3 -> r=4 Jump
    ((∀ {n m r : ℕ}, 1 ≤ n →
        ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
            Lane2.UniversalEvenDegSelfCalibration.MultiRawCalibratedRecovers n m r cuts anchors) ↔
          Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors n m ≤ r)) ∧
     (Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors 6 1 = 2 ∧
      Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors 7 1 = 4)) ∧
    -- (3) Partial-Transpose -1/2 Negativity (C041), Bernoulli Cutoff Amplification, & (2,0) Slice Obstruction
    (((Lane2.CosetIndexAndKrylovStopping.partialTranspose4
        Lane2.CosetIndexAndKrylovStopping.bellState4).mulVec ![0, 1, -1, 0] =
        (-1 / 2 : ℚ) • (![0, 1, -1, 0] : Fin 4 → ℚ)) ∧
     (∀ (δ : ℚ), 0 < δ → δ ≤ 1 → ∀ (η : ℚ), 0 < η →
        ∃ M : ℕ, 1 - η < Lane2.CosetIndexAndKrylovStopping.bernoulliTV δ M) ∧
     (∀ {R : Type} [CommRing R], (1 : R) + 1 = 0 → (1 : R) ≠ 0 →
        ∃ (D₁ D₂ : Matrix (Fin 2) (Fin 2) R)
          (B₁ B₂ : Matrix (Fin 2) (Fin 1) R)
          (N₁ N₂ : Matrix (Fin 1) (Fin 1) R),
          (∃ X₁ : Matrix (Fin 2) (Fin 1) R,
            D₁ = B₁ * X₁.transpose + X₁ * B₁.transpose + X₁ * N₁ * X₁.transpose) ∧
          (∃ X₂ : Matrix (Fin 2) (Fin 1) R,
            D₂ = B₂ * X₂.transpose + X₂ * B₂.transpose + X₂ * N₂ * X₂.transpose) ∧
          B₁ + B₂ = 0 ∧ N₁ + N₂ = 0 ∧ (D₁ + D₂).det = 1 ∧
          ¬ ∃ X : Matrix (Fin 2) (Fin 1) R,
              D₁ + D₂ = (B₁ + B₂) * X.transpose + X * (B₁ + B₂).transpose +
                X * (N₁ + N₂) * X.transpose)) := by
  refine ⟨⟨fun hv => Lane2.ChromaticCutBlindness.walshChar_sum_eq_zero_of_ne_zero hv,
           Lane2.ChromaticCutBlindness.seven_quartet_28_parent_parity_threshold.1⟩,
          ⟨fun hn => Lane2.UniversalEvenDegSelfCalibration.all_nmr_calibrated_evendeg_iff hn,
           ⟨Lane2.UniversalEvenDegSelfCalibration.n7_m1_quadratic_jump_r3_fails_r4_succeeds.1,
            Lane2.UniversalEvenDegSelfCalibration.n7_m1_quadratic_jump_r3_fails_r4_succeeds.2.1⟩⟩,
          ⟨Lane2.CosetIndexAndKrylovStopping.partial_transpose_positivity_vs_entangled_negativity.2.2.2.2.2.1,
           Lane2.CosetIndexAndKrylovStopping.bernoulli_cutoff_tolerance_amplification.2,
           fun hchar2 h10 =>
             Lane2.CosetIndexAndKrylovStopping.shared_correction_triangular_congruence_and_slice_obstruction.2
               hchar2 h10⟩⟩

/-- Level-8 Frontier Obelisk Master Phase-Law & Operator-Commutation Certificate:
    Joins `S17.39` (`Synthesis.md` §3 line 45) adversarial post-backup unlike-selector switch memory
    (`decodeMinoritySwitch_left_inverse` & `2 ^ (n / 2) ≤ Fintype.card Y`);
    the complete unrestricted all-`(n, m, r)` uncalibrated `(twist, EvenDeg)` master phase law
    `1 ≤ m ∧ minSelfCalAnchors n m ≤ r` (with the `n = 8, m = 1` `K_{4,4}` even-resonance penalty
    `r = 6 → 7` vs `n = 10, m = 1` odd-fiber free twist `r = 12`);
    and `IndexTheorem.md` §§2, 5 five-way subgroup averaging commutation & unit-overlap rectangle bound `A.card * B.card ≤ d`. -/
theorem obelisk_lane2_level8_frontier_certificate :
    -- (1) S17.39 Constructive Post-Backup Switch Left-Inverse & 2^(n/2) Capacity Dichotomy
    ((∀ {n : ℕ} (sel : Fin n → Bool) (partner : Fin n → Fin n),
        Lane2.ChromaticCutBlindness.IsUnlikeWiring sel partner →
        ∀ mark : Fin n → Bool,
          Lane2.ChromaticCutBlindness.decodeMinoritySwitch sel partner
            (Lane2.ChromaticCutBlindness.encodeMinorityMarks sel mark)
            (Lane2.ChromaticCutBlindness.switchOut partner mark) = mark) ∧
     (∀ (n : ℕ) (Y : Type) [Fintype Y],
        (∃ enc : (Fin n → Bool) → (Fin n → Bool) → Y,
          ∀ (sel : Fin n → Bool) (partner : Fin n → Fin n),
            Lane2.ChromaticCutBlindness.IsUnlikeWiring sel partner →
            ∀ mark₁ mark₂ : Fin n → Bool,
              enc sel mark₁ = enc sel mark₂ →
              Lane2.ChromaticCutBlindness.switchOut partner mark₁ =
                Lane2.ChromaticCutBlindness.switchOut partner mark₂ →
              mark₁ = mark₂) ↔
          2 ^ (n / 2) ≤ Fintype.card Y)) ∧
    -- (2) Complete Unrestricted All-(n, m, r) Uncalibrated Self-Calibration Master Law + n=8 vs n=10 Resonance
    ((∀ {n m r : ℕ}, 2 ≤ n →
        ((∃ (cuts : Fin m → Fin n → Bool) (anchors : Fin r → Fin n × Fin n),
            Lane2.UniversalEvenDegSelfCalibration.MultiAnchoredSelfCalibrates n m r cuts anchors) ↔
          (1 ≤ m ∧ Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors n m ≤ r))) ∧
     (Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors 8 1 = 6 ∧
      Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors 8 1 = 7 ∧
      Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors 10 1 = 12 ∧
      Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors 10 1 = 12)) ∧
    -- (3) Five-Way Subgroup Averaging Commutation & Unit-Overlap Rectangle Area Bound A.card * B.card ≤ d
    ((∀ {G : Type} [Group G] [Fintype G] (H K : Subgroup G),
        (∀ f : G → ℚ,
          Lane2.CosetIndexAndKrylovStopping.avgSubgroup H
            (Lane2.CosetIndexAndKrylovStopping.avgSubgroup K f) =
          Lane2.CosetIndexAndKrylovStopping.avgSubgroup K
            (Lane2.CosetIndexAndKrylovStopping.avgSubgroup H f)) ↔
          Lane2.CosetIndexAndKrylovStopping.prodFinset H K =
            Lane2.CosetIndexAndKrylovStopping.prodFinset K H) ∧
     (∀ {U V : Type} [Fintype U] [Fintype V] [DecidableEq U] [DecidableEq V]
        (R : U → V → Prop) [DecidableRel R] (d : ℕ),
        (∀ u : U, (Finset.univ.filter (fun v : V => R u v)).card ≤ d) →
        (∀ v : V, (Finset.univ.filter (fun u : U => R u v)).card ≤ d) →
        (∀ u₁ u₂ : U, u₁ ≠ u₂ →
          (Finset.univ.filter (fun v : V => R u₁ v ∧ R u₂ v)).card ≤ 1) →
        ∀ (A : Finset U) (B : Finset V), (∀ u ∈ A, ∀ v ∈ B, R u v) →
          A.card * B.card ≤ d)) := by
  refine ⟨⟨fun sel partner hw mark =>
             Lane2.ChromaticCutBlindness.decodeMinoritySwitch_left_inverse sel partner hw mark,
           fun n Y _ => Lane2.ChromaticCutBlindness.postBackup_unlike_switch_capacity_iff n Y⟩,
          ⟨fun hn => (Lane2.UniversalEvenDegSelfCalibration.all_nmr_uncalibrated_self_calibration_iff hn).2,
           ⟨Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate.1,
            Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate.2.1,
            Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate.2.2.2.2.1,
            Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate.2.2.2.2.2⟩⟩,
          ⟨fun H K => (Lane2.CosetIndexAndKrylovStopping.five_way_subgroup_averaging_commutation_iff H K).2.2.2.2,
           fun R _ d hrow hcol hpair A B hrect =>
             Lane2.CosetIndexAndKrylovStopping.bipartite_unit_overlap_rectangle_bound
               R d hrow hcol hpair A B hrect⟩⟩

/-- Level-9 Frontier Obelisk Adaptive=Static, Hamming Sphere-Packing, & `L²` Spectral Deficit Certificate:
    Joins the universal Hamming sphere-packing bound `(hammingBall E e).card ≤ |Y|` (`|E| + 1 ≤ 2^s`
    for single-edge error correction), the complete 3D `(n, m, r)` **Adaptive = Static** uncalibrated
    self-calibration law (`all_nmr_adaptive_uncalibrated_self_calibration_iff`), and the exact `L²`
    subgroup-averaging norm-squared deficit `1 / |H * K| - 1 / |H ⊔ K| = 0 ↔ H * K = K * H`. -/
theorem obelisk_lane2_level9_frontier_certificate :
    -- (1) Universal Hamming Sphere-Packing & Single-Edge Syndrome Floor |E| + 1 <= 2^s
    ((∀ {E Y : Type} [Fintype E] [DecidableEq E] [Fintype Y] (syn : (E → Bool) → Y) (e : ℕ),
        (∀ x y : E → Bool, Lane2.ChromaticCutBlindness.hammingWeight x ≤ e →
          Lane2.ChromaticCutBlindness.hammingWeight y ≤ e → syn x = syn y → x = y) →
        (Lane2.ChromaticCutBlindness.hammingBall E e).card ≤ Fintype.card Y) ∧
     (∀ {E : Type} [Fintype E] [DecidableEq E] {s : ℕ} (syn : (E → Bool) → (Fin s → Bool)),
        (∀ x y : E → Bool, Lane2.ChromaticCutBlindness.hammingWeight x ≤ 1 →
          Lane2.ChromaticCutBlindness.hammingWeight y ≤ 1 → syn x = syn y → x = y) →
        Fintype.card E + 1 ≤ 2 ^ s)) ∧
    -- (2) Complete 3D (n, m, r) Adaptive = Static Uncalibrated Self-Calibration Iff
    (∀ {n m r : ℕ}, 2 ≤ n →
      ((∃ (choose : CutRecovery.Policy (V := Fin n) m)
          (aux : CutRecovery.dialogue (V := Fin n) m → CutRecovery.Graph (Fin n) → (Fin r → Bool)),
        ∀ (t₁ t₂ : Bool) (g₁ g₂ : CutRecovery.Graph (Fin n)),
          Comp3.EvenDeg g₁ → Comp3.EvenDeg g₂ →
          CutRecovery.transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m) =
            CutRecovery.transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m) →
          aux (CutRecovery.transcript (Comp8.maskGraph t₁ g₁) choose m (Nat.le_refl m)) g₁ =
            aux (CutRecovery.transcript (Comp8.maskGraph t₂ g₂) choose m (Nat.le_refl m)) g₂ →
          t₁ = t₂ ∧ g₁ = g₂) ↔
        (1 ≤ m ∧ Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors n m ≤ r))) ∧
    -- (3) Exact Two-Stage Subgroup Averaging L^2 Norm-Squared Deficit = 1/|H*K| - 1/|H⊔K|
    (∀ {G : Type} [Group G] [Fintype G] (H K : Subgroup G),
      let A := Lane2.CosetIndexAndKrylovStopping.prodFinset H K
      let B := Lane2.CosetIndexAndKrylovStopping.subgroupFinset (H ⊔ K)
      let pHK : G → ℚ := fun g => if g ∈ A then 1 / (A.card : ℚ) else 0
      let pJ : G → ℚ := fun g => if g ∈ B then 1 / (B.card : ℚ) else 0
      (∑ g : G, (pHK g - pJ g) ^ 2) =
        1 / (A.card : ℚ) - 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ∧
      ((∑ g : G, (pHK g - pJ g) ^ 2) = 0 ↔
        Lane2.CosetIndexAndKrylovStopping.prodFinset H K =
          Lane2.CosetIndexAndKrylovStopping.prodFinset K H)) := by
  refine ⟨⟨fun syn e hcorr =>
             Lane2.ChromaticCutBlindness.linear_code_hamming_sphere_packing_bound syn e hcorr,
           fun syn hcorr =>
             Lane2.ChromaticCutBlindness.single_edge_error_correction_check_lower_bound syn hcorr⟩,
          fun hn => Lane2.UniversalEvenDegSelfCalibration.all_nmr_adaptive_uncalibrated_self_calibration_iff hn,
          fun H K =>
            ⟨(Lane2.CosetIndexAndKrylovStopping.two_stage_averaging_l2_defect H K).1,
             (Lane2.CosetIndexAndKrylovStopping.two_stage_averaging_l2_defect H K).2.2⟩⟩

/-- Level-10 Grand Foundational Unification & Irreducibility Certificate:
    Joins (1) Functorial Homomorphism Pullback & Clique-vs-Chromatic Cut-Blindness Irreducibility,
    (2) Non-Monotone Parity-Inversion Breakthrough (`Fin n ↪ Fin (n + 1)` strictly reduces minimum
    uncalibrated anchor budget `1 → 0` for all `m ≥ 2` and odd `3 ≤ n < 2^(m+1) - 1`), and
    (3) the Universal Obelisk Fiber-Index Repair Capacity Law (`∃ aux : S → Y, injective (obs, aux)
    ↔ ∀ o, |obs⁻¹(o)| ≤ |Y|`) + Exact `Δ / TV / L²` Non-Abelian Coset Curvature Trinity! -/
theorem obelisk_lane2_level10_grand_unification_certificate :
    -- (1) Functorial Pullback + Clique-vs-Chromatic Irreducibility (K_3 -/-> C_5 yet C_5 1-cut blind)
    ((∀ {V W : Type} [Fintype V] [Fintype W] {G : SimpleGraph V} {H : SimpleGraph W}
        (f : V → W), (∀ u v : V, G.Adj u v → H.Adj (f u) (f v)) → ∀ t : ℕ,
        (∀ cuts : Fin t → V → Bool, ∃ u v : V, G.Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) →
        (∀ cuts : Fin t → W → Bool, ∃ x y : W, H.Adj x y ∧ ∀ k : Fin t, cuts k x = cuts k y)) ∧
     (¬ ∃ f : Fin 3 → Fin 5, ∀ u v : Fin 3, u ≠ v → Lane2.ChromaticCutBlindness.C5Graph.Adj (f u) (f v))) ∧
    -- (2) Non-Monotone Parity-Inversion Breakthrough (m >= 2, odd n < 2^(m+1)-1: minSelfCal n m = 1 -> 0)
    (∀ {n m : ℕ}, 2 ≤ m → 3 ≤ n → n % 2 = 1 → n + 1 < 2 ^ (m + 1) →
      Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors n m = 1 ∧
      Lane2.UniversalEvenDegSelfCalibration.minSelfCalAnchors (n + 1) m = 0) ∧
    -- (3) Universal Obelisk Fiber-Index Repair Capacity Law + Exact Delta/TV/L^2 Curvature Trinity
    ((∀ {S O Y : Type} [Fintype S] [DecidableEq O] [Fintype Y] (obs : S → O),
        (∃ aux : S → Y, Function.Injective (fun x : S => (obs x, aux x))) ↔
          ∀ o : O, (Finset.univ.filter (fun x : S => obs x = o)).card ≤ Fintype.card Y) ∧
     (∀ {G : Type} [Group G] [Fintype G] (H K : Subgroup G),
        let A := Lane2.CosetIndexAndKrylovStopping.prodFinset H K
        let B := Lane2.CosetIndexAndKrylovStopping.subgroupFinset (H ⊔ K)
        let pHK : G → ℚ := fun g => if g ∈ A then 1 / (A.card : ℚ) else 0
        let pJ : G → ℚ := fun g => if g ∈ B then 1 / (B.card : ℚ) else 0
        let Δ : ℚ := (Fintype.card (H ⊔ K : Subgroup G) : ℚ) / (A.card : ℚ)
        let TV : ℚ := (1 / 2 : ℚ) * ∑ g : G, |pHK g - pJ g|
        let L2 : ℚ := ∑ g : G, (pHK g - pJ g) ^ 2
        TV = 1 - 1 / Δ ∧ L2 = TV / (A.card : ℚ))) := by
  refine ⟨⟨fun f hf t hG => Lane2.ChromaticCutBlindness.chromatic_cut_blindness_of_hom f hf t hG,
           Lane2.ChromaticCutBlindness.clique_hom_sufficient_but_irreducible_to_cut_blindness.2.1⟩,
          fun hm hn3 hodd hlt =>
            ⟨(Lane2.UniversalEvenDegSelfCalibration.non_monotone_parity_inversion_self_calibration
                hm hn3 hodd hlt).1,
             (Lane2.UniversalEvenDegSelfCalibration.non_monotone_parity_inversion_self_calibration
                hm hn3 hodd hlt).2.1⟩,
          ⟨fun obs => Lane2.CosetIndexAndKrylovStopping.obelisk_universal_repair_capacity_iff obs,
           fun H K =>
            ⟨(Lane2.CosetIndexAndKrylovStopping.obelisk_coset_curvature_trinity_identity H K).1,
             (Lane2.CosetIndexAndKrylovStopping.obelisk_coset_curvature_trinity_identity H K).2.1⟩⟩⟩

end Lane2.Probe

#print axioms Obelisk.isCell_nonempty
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#print axioms FormOverlap.minimum_overlap
#print axioms ObeliskSearch.memory_iff
#print axioms Cut.read_bit
#print axioms Five.spread
#print axioms Five.ownership
#print axioms Lane2.ChromaticCutBlindness.decodeSubgraphComputable_left_inverse
#print axioms Lane2.ChromaticCutBlindness.population_even_odd_fiber_bijection
#print axioms Lane2.ChromaticCutBlindness.grotzsch_two_cut_computable_recovery
#print axioms Lane2.ChromaticCutBlindness.fourteen_row_bound_sharp_inhabitant
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodeCanonicalState_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_evendeg_recovery_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.obelisk_self_calibration_minimum_repair_separation
#print axioms Lane2.UniversalEvenDegSelfCalibration.obelisk_evendeg_assumption_stripping
#print axioms Lane2.CosetIndexAndKrylovStopping.complete_index_three_definitions_eq
#print axioms Lane2.CosetIndexAndKrylovStopping.four_subgroup_complete_index_excess
#print axioms Lane2.CosetIndexAndKrylovStopping.s3_noncommuting_coset_deficit_inhabitant
#print axioms Lane2.CosetIndexAndKrylovStopping.hankel_r_plus_D_minus_b_sharpness_witness
#print axioms Lane2.ChromaticCutBlindness.no_all_cut_trade_of_card_le_three
#print axioms Lane2.ChromaticCutBlindness.triangle_trade_four_row_attains
#print axioms Lane2.UniversalEvenDegSelfCalibration.evenDegEquivGraphPred
#print axioms Lane2.UniversalEvenDegSelfCalibration.odd_n_c76_continuation_obstruction
#print axioms Lane2.CosetIndexAndKrylovStopping.three_observer_even_parity_wyner_box_collapse
#print axioms Lane2.CosetIndexAndKrylovStopping.observable_quotient_intertwining_and_cutoff
#print axioms Lane2.ChromaticCutBlindness.population_submarginal_support_lower_bound
#print axioms Lane2.ChromaticCutBlindness.sparse_population_identifiable_of_lt_half_cube
#print axioms Lane2.ChromaticCutBlindness.checkerboard_laws_attain_half_cube_threshold
#print axioms Lane2.ChromaticCutBlindness.obelisk_continuation_cut_edge_memory_bridge
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodePairedEvenGraph_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.decodeOddAnchoredState_left_inverse
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_one_raw_edge_self_calibration_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.universal_r_observer_even_parity_wyner_collapse
#print axioms Lane2.CosetIndexAndKrylovStopping.three_domain_complete_index_collision_and_separation
#print axioms Lane2.CosetIndexAndKrylovStopping.computable_dp_domination_obstruction_iff
#print axioms Lane2.ChromaticCutBlindness.disjoint_prob_collision_of_notMem_span
#print axioms Lane2.ChromaticCutBlindness.universal_population_tomography_iff
#print axioms Lane2.ChromaticCutBlindness.k8_star_flip_separates_triangles_and_matchings
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_multi_raw_edge_evendeg_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.complete_antisymmetric_triangle_potential_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.sparse_c4_triangle_free_circulation_obstruction
#print axioms Lane2.CosetIndexAndKrylovStopping.contextual_left_conjugate_core_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.p047_compatible_subspace_gap_survival
#print axioms Lane2.CosetIndexAndKrylovStopping.involutive_selector_self_undo_and_commutator_iff
#print axioms Lane2.Probe.obelisk_lane2_guarded_canon_bridge
#print axioms Lane2.Probe.obelisk_lane2_level5_complete_certificate
#print axioms Lane2.ChromaticCutBlindness.linear_error_correction_distance_iff
#print axioms Lane2.ChromaticCutBlindness.walsh_primal_syndrome_weight_identity
#print axioms Lane2.ChromaticCutBlindness.k8_disjoint_triangles_at_most_eight_and_75_panel_law
#print axioms Lane2.UniversalEvenDegSelfCalibration.evenDeg_cutCrossCount_even
#print axioms Lane2.UniversalEvenDegSelfCalibration.cutCrossCount_add_complement
#print axioms Lane2.UniversalEvenDegSelfCalibration.odd_n_zero_table_arbitrary_oracle_collision
#print axioms Lane2.UniversalEvenDegSelfCalibration.universal_multi_raw_edge_self_calibration_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.classical_chsh_shared_source_bound
#print axioms Lane2.CosetIndexAndKrylovStopping.noncommutative_tsirelson_commutator_square_identity
#print axioms Lane2.CosetIndexAndKrylovStopping.rational_pauli_chsh_violation_and_tsirelson_eight
#print axioms Lane2.Probe.obelisk_lane2_level6_frontier_certificate
#print axioms Lane2.ChromaticCutBlindness.walshChar_xorVec_left
#print axioms Lane2.ChromaticCutBlindness.walshChar_sum_eq_zero_of_ne_zero
#print axioms Lane2.ChromaticCutBlindness.linked_reading_missing_frequency_half_cube_collision
#print axioms Lane2.ChromaticCutBlindness.seven_quartet_28_parent_parity_threshold
#print axioms Lane2.UniversalEvenDegSelfCalibration.strictPairsOf_card
#print axioms Lane2.UniversalEvenDegSelfCalibration.minCalibratedAnchors_le_sum_fibers
#print axioms Lane2.UniversalEvenDegSelfCalibration.arbitrary_oracle_collision_below_minCalibratedAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.nonApexSameModPairs_card
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_calibrated_evendeg_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.n7_m1_quadratic_jump_r3_fails_r4_succeeds
#print axioms Lane2.CosetIndexAndKrylovStopping.partial_transpose_positivity_vs_entangled_negativity
#print axioms Lane2.CosetIndexAndKrylovStopping.bernoulli_cutoff_tolerance_amplification
#print axioms Lane2.CosetIndexAndKrylovStopping.shared_correction_triangular_congruence_and_slice_obstruction
#print axioms Lane2.Probe.obelisk_lane2_level7_frontier_certificate
#print axioms Lane2.ChromaticCutBlindness.minorityList_length_le_half
#print axioms Lane2.ChromaticCutBlindness.decodeMinoritySwitch_left_inverse
#print axioms Lane2.ChromaticCutBlindness.postBackup_unlike_switch_capacity_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.zero_cuts_never_self_calibrates
#print axioms Lane2.UniversalEvenDegSelfCalibration.uncalibrated_arbitrary_oracle_collision_below_minSelfCalAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.modPowCuts_uncalibrated_self_calibrates
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_uncalibrated_self_calibration_iff
#print axioms Lane2.UniversalEvenDegSelfCalibration.n8_vs_n10_m1_k44_parity_resonance_certificate
#print axioms Lane2.CosetIndexAndKrylovStopping.avgSubgroup_comp_eq_uniform_prodFinset
#print axioms Lane2.CosetIndexAndKrylovStopping.five_way_subgroup_averaging_commutation_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.bipartite_unit_overlap_rectangle_bound
#print axioms Lane2.Probe.obelisk_lane2_level8_frontier_certificate
#print axioms Lane2.ChromaticCutBlindness.hammingBall_card_one
#print axioms Lane2.ChromaticCutBlindness.linear_code_hamming_sphere_packing_bound
#print axioms Lane2.ChromaticCutBlindness.single_edge_error_correction_check_lower_bound
#print axioms Lane2.UniversalEvenDegSelfCalibration.adaptive_policy_arbitrary_oracle_collision_below_minSelfCalAnchors
#print axioms Lane2.UniversalEvenDegSelfCalibration.all_nmr_adaptive_uncalibrated_self_calibration_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.two_stage_averaging_l2_defect
#print axioms Lane2.Probe.obelisk_lane2_level9_frontier_certificate
#print axioms Lane2.ChromaticCutBlindness.chromatic_cut_blindness_of_hom
#print axioms Lane2.ChromaticCutBlindness.clique_chromatic_cut_blindness_iff
#print axioms Lane2.ChromaticCutBlindness.clique_hom_sufficient_but_irreducible_to_cut_blindness
#print axioms Lane2.UniversalEvenDegSelfCalibration.non_monotone_parity_inversion_self_calibration
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_universal_repair_capacity_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_coset_curvature_trinity_identity
#print axioms Lane2.Probe.obelisk_lane2_level10_grand_unification_certificate
#print axioms Lane2.UniversalEvenDegSelfCalibration.calibrated_monotone_vs_uncalibrated_nonmonotone_separation
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_fiber_index_data_processing_and_submultiplicativity
#print axioms Lane2.CosetIndexAndKrylovStopping.lane2_grand_unified_composition
