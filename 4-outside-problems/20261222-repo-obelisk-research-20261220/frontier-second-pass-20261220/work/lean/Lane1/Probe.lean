import Obelisk
import Lane1_Rung6_AllCodimGriesmer2BraidingQuillenAndLHS

/-!
# Breakthrough Lane 1 · Canonical Obelisk Collision-and-Minimum-Repair Probe (`Probe.lean`)

Drives all Breakthrough Lane 1 structures through the frozen Obelisk kernel theorem
`Obelisk.recovery_iff_constant_on_fibres` (`core/Obelisk/Recovery.lean`) and geometric cell
invariants `Obelisk.IsCell` (`core/Obelisk/Primitives.lean`):

1. **Infinite `Obelisk.IsCell` Family Indexed by Cut Entanglement Rank `e : ℕ`
   (`cellOfEbits_isCell`, `cellOfEbits_zero`, `cellOfEbits_injective`):**
   Every cut rank `e : ℕ` maps to a distinct two-setpoint admissible cell
   `cellOfEbits e = ⟨1 - 1 / 2^(e+2), (), 1 / 2^(e+1)⟩`, matching `Obelisk.sampleCell` at `e = 0`.
2. **All-`N` Stabiliser Marginal Collision, Universal Lower Bound & Attaining Crossing Repair
   (`stabiliser_marginal_repair_iff`, `stabiliser_marginal_repair_card_lower`,
   `attainingCrossingRepair`, `stabiliser_marginal_repair_attained`, `bell_four_state_collision`):**
   Through `Obelisk.recovery_iff_constant_on_fibres`, recovering global twisted stabiliser projectors
   from `(ρ_A, ρ_{Aᶜ}, repair)` requires `|T| ≥ 2 ^ (dim L - dim L_A - dim L_{Aᶜ})` for every
   finite rival `T`, attained with equality by `attainingCrossingRepair`, and inhabited explicitly by
   the 4 orthogonal 2-cell Bell projectors colliding on `(I/2, I/2)`.
3. **All-`m` `ℤ/(2m)` Braided Cohomology Collision & 1-Bit Gauge-Invariant Ribbon-Spin Repair
   (`even_zn_braiding_spin_repair_iff`, `even_zn_ribbon_spin_attains`):**
   Both `[w 0]` and `[w m]` satisfy `Braids (2*m) k`, colliding on braiding existence; the
   1-bit denominator sensor `ribbonSpinHalfBit` on `(2m) · c(1, 1)` attains exact recovery across
   every gauge-shifted 3-cocycle representative and every braiding solution.
4. **`𝔽₃` `Q₈` Orbit Permanent Unanchored Collision, Universal 3-Bit Horizon Lower Bound &
   Exact 4-Bit / 2-Slot Dynamic Anchor Repairs
   (`f3_q8_unanchored_permanent_collision`, `f3_q8_three_binary_anchor_impossible`,
   `f3_q8_four_binary_anchor_attains`, `f3_q8_two_step_fin3_anchor_attains`).**
5. **`MONOIDAL` 3-Cup Single-Excitation Collision & Closed-Pair 1-Bit Repair
   (`c76_three_cup_single_excitation_collision`, `c76_three_cup_repair_iff`,
   `c76_three_cup_closed_repair_attains`).**
6. **Rung-2 Live `Obelisk` Core Join & Higher-Obstruction Repairs (`cutRank_bitProbe_trichotomy`,
   `ghz_proper_marginal_repair_attains`, `chiralHypergraph_css_collision_and_y0_repair`,
   `cyclic_bulk_half_square_braiding_collision_repair`, `c76_four_cocycle_gauge_repair_attains`).**
7. **Rung-3 Live `Obelisk.BinarySign.Word n` Bridge, 3-Way 16-Element Central Group Classification,
   All-`N` Non-Clifford Chiral/Bipodal Repairs, Split-vs-NonSplit Bulk Carry Repair & Postnikov
   5-Cocycle All-Gauge Repair (`binarySign_wordToMatrix_mul`, `binarySign_comm_iff_omega_eq_zero`,
   `pauliWord1_c76_not_coboundary`, `three_central16_groups_repair_attains`,
   `chiralProjN_allN_repair_attains`, `bipodalProjN_allN_single_site_and_evenY_repair_attains`,
   `split_vs_nonsplit_bulk_carry_repair_attains`, `c76_postnikov_five_cocycle_gauge_repair_attains`).**
8. **Rung-4 All-`N` `Obelisk.BinarySign.Word n` Center & `H⁴` 28-Simplex Repair, Live `Obelisk.Ceiling`
   & `SeamCells` Kernel Joins, All-`(n, k)` `k`-Uniform Tomographic Repair (`∓1/2`), Non-Abelian
   Order-24 Carry Repair & Infinite Postnikov `H^(4+r)` All-Degree Repair (`binarySign_mem_center_iff`,
   `pauliWordN_c76_allN_not_coboundary_and_repair`, `q8_ceiling_intertwined_antipodal_quotient`,
   `ghz_seamCells_non_markov_and_no_endpoint_sum`, `kUniform_all_nk_tomographic_repair_attains`,
   `order24_nonabelian_carry_repair_attains`, `infinite_postnikov_tower_all_degree_repair_attains`).**
9. **Rung-5 Exact Binary Griesmer `⌈3(k+1)/2⌉` Threshold Duality & `∓1/2` Repair, Crossed-Module
   2-Group Bockstein Carry Repair, All-`N` `Obelisk.BinarySign.Word n` Exact Squaring Count (`2^(2n+1)`)
   & 3-Way Frobenius–Schur Classification (`n ≥ 2` Phase Transition), and Order-32 Non-Split Central
   Pullback & Infinite `C₄`-Postnikov All-Degree Repairs
   (`griesmer_all_nk_threshold_and_tomographic_repair_attains`,
   `crossedModule_twoGroup_carry_repair_attains`, `card_sq_eq_one_binarySignWord`,
   `extraspecial_allN_three_way_repair_attains`, `nonsplit_central_pullback_repair_attains`,
   `infinite_nonsplit_c4_tower_all_degree_repair_attains`).**
10. **Rung-6 All-Codimension Griesmer-over-Plotkin Strict Gap (`n = 9` Impossible → `n = 10`
    `[7,3,4] ⊕ I₃` `±1/4` Repair), Anomalous `n = 4` Crossed-Module Global 1-Braiding Parity
    Recovery, All-`N` Purely Cohomological Symplectic Arf `H⁴` 3-Way Classification (Zero `n = 2`
    Phase Transition on Live `Obelisk.BinarySign.Word n`), and Steenrod `d₃` Order-4 Carry Collision
    & Lifted-Commutator 1-Bit Repair (`codim3_griesmer_10_4_plotkin_gap_and_repair_attains`,
    `anomalous_order4_vs_all_other_orders_1braiding_probe`,
    `allN_pure_h4_arf_mix_three_way_repair_attains`,
    `steenrod_d3_c4_carry_collision_and_commutator_repair_attains`).**
-/

set_option autoImplicit false

#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Obelisk.Ceiling.intertwined_recovers
#print axioms Obelisk.Readings.Information.SeamCells.far_cells_zero_iff
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Lane1.ObeliskProbe

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open Lane1.Forcing

/-- Canonical `Type 0` Obelisk recovery predicate matching `Obelisk.recovery_iff_constant_on_fibres`. -/
def Rec {X Y Z : Type} (read : X → Y) (target : X → Z) : Prop :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

/-! ## 1. Infinite `Obelisk.IsCell` Family Indexed by Cut Entanglement Rank `e : ℕ` -/

/-- Exterior site indexed by entanglement cut rank `e : ℕ`, refining `Obelisk.sampleCell` at `e = 0`. -/
def cellOfEbits (e : ℕ) : Obelisk.Pt ℚ Unit :=
  ⟨1 - 1 / (2 : ℚ) ^ (e + 2), (), 1 / (2 : ℚ) ^ (e + 1)⟩

theorem cellOfEbits_zero : cellOfEbits 0 = Obelisk.sampleCell := by
  unfold cellOfEbits Obelisk.sampleCell
  norm_num

theorem cellOfEbits_isCell (e : ℕ) : Obelisk.IsCell (cellOfEbits e) := by
  have hpow : (1 : ℚ) ≤ (2 : ℚ) ^ e := by
    induction e with
    | zero => norm_num
    | succ k ih =>
      rw [pow_succ]
      linarith
  have hp2 : (4 : ℚ) ≤ (2 : ℚ) ^ (e + 2) := by
    rw [pow_add]
    norm_num
    linarith
  have hp2_pos : (0 : ℚ) < (2 : ℚ) ^ (e + 2) := by linarith
  have hδ_pos : (0 : ℚ) < 1 / (2 : ℚ) ^ (e + 2) := div_pos one_pos hp2_pos
  have hδ_le : 1 / (2 : ℚ) ^ (e + 2) ≤ 1 / 4 := by
    rw [div_le_div_iff₀ hp2_pos (by norm_num)]
    linarith
  have h_double : 1 / (2 : ℚ) ^ (e + 1) = 2 * (1 / (2 : ℚ) ^ (e + 2)) := by
    have hp1_ne : (2 : ℚ) ^ (e + 1) ≠ 0 := pow_ne_zero _ (by norm_num)
    rw [pow_succ (2 : ℚ) (e + 1)]
    field_simp [hp1_ne]
  simp only [Obelisk.IsCell, Obelisk.IsExteriorSite, Obelisk.TwoSetpointAdmissible,
    Obelisk.InCone, Obelisk.radialSetpoint, Obelisk.verticalSetpoint, cellOfEbits]
  rw [h_double]
  refine ⟨⟨by linarith, by linarith, by linarith⟩,
    ⟨by linarith, by linarith, by linarith, le_rfl⟩,
    ⟨by linarith, by linarith, by linarith, by linarith⟩⟩

theorem cellOfEbits_injective : Function.Injective cellOfEbits := by
  intro e₁ e₂ heq
  have hh : (1 : ℚ) / (2 : ℚ) ^ (e₁ + 1) = 1 / (2 : ℚ) ^ (e₂ + 1) :=
    congrArg Obelisk.Pt.h heq
  have hp1 : (2 : ℚ) ^ (e₁ + 1) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hp2 : (2 : ℚ) ^ (e₂ + 1) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hpow_eq : (2 : ℚ) ^ (e₁ + 1) = (2 : ℚ) ^ (e₂ + 1) := by
    field_simp [hp1, hp2] at hh
    linarith
  have hnat_eq : (2 : ℕ) ^ (e₁ + 1) = (2 : ℕ) ^ (e₂ + 1) := by
    exact_mod_cast hpow_eq
  have hlt_imp : ∀ a b : ℕ, a < b → (2 : ℕ) ^ a < (2 : ℕ) ^ b := by
    intro a b hab
    exact Nat.pow_lt_pow_right (by decide : 1 < 2) hab
  by_contra hne
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · exact Nat.ne_of_lt (hlt_imp (e₁ + 1) (e₂ + 1) (by omega)) hnat_eq
  · exact Nat.ne_of_gt (hlt_imp (e₂ + 1) (e₁ + 1) (by omega)) hnat_eq

/-! ## 2. All-`N` Stabiliser Marginal Collision, Universal Lower Bound & Attaining Repair -/

section StabiliserCollisionRepair

/-- Combined local reduced-state reading `(ρ_A, ρ_{Aᶜ})` across bipartition `(A, Aᶜ)`. -/
noncomputable def marginalRead {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    (φ : L →ₗ[ZMod 2] ZMod 2) :
    Matrix (A → Bool) (A → Bool) ℂ ×
      Matrix ((Aᶜ : Finset (Fin n)) → Bool) ((Aᶜ : Finset (Fin n)) → Bool) ℂ :=
  (partialTrace n A (proj (twistSignedStabiliser S φ).rep),
   partialTrace n Aᶜ (proj (twistSignedStabiliser S φ).rep))

theorem marginalRead_eq_iff {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)]
    (φ₁ φ₂ : L →ₗ[ZMod 2] ZMod 2) :
    marginalRead S A φ₁ = marginalRead S A φ₂ ↔
      φ₁ - φ₂ ∈ MarginalCollisionTwists L A := by
  unfold marginalRead
  rw [Prod.mk.injEq, partialTrace_twist_eq_iff, partialTrace_twist_eq_iff]
  change ((∀ x : L, x.1 ∈ U n A → φ₁ x = φ₂ x) ∧ (∀ x : L, x.1 ∈ U n Aᶜ → φ₁ x = φ₂ x)) ↔
    locSub L A ⊔ locSub L Aᶜ ≤ LinearMap.ker (φ₁ - φ₂)
  rw [sup_le_iff]
  constructor
  · rintro ⟨hA, hAc⟩
    refine ⟨fun x hx => ?_, fun x hx => ?_⟩
    · rw [LinearMap.mem_ker, LinearMap.sub_apply, hA x hx, sub_self]
    · rw [LinearMap.mem_ker, LinearMap.sub_apply, hAc x hx, sub_self]
  · rintro ⟨hA, hAc⟩
    refine ⟨fun x hx => ?_, fun x hx => ?_⟩
    · have hk : (φ₁ - φ₂) x = 0 := hA hx
      rw [LinearMap.sub_apply, sub_eq_zero] at hk
      exact hk
    · have hk : (φ₁ - φ₂) x = 0 := hAc hx
      rw [LinearMap.sub_apply, sub_eq_zero] at hk
      exact hk

/-- **All-`N` Stabiliser Marginal Repair Criterion (via `Obelisk.recovery_iff_constant_on_fibres`):**
a supplementary observable `repair` recovers the global projector `proj (twistSignedStabiliser S φ).rep`
from `(ρ_A, ρ_{Aᶜ}, repair φ)` if and only if `repair` separates every pair of characters differing
by a `MarginalCollisionTwists L A` element. -/
theorem stabiliser_marginal_repair_iff {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)]
    {T : Type} (repair : (L →ₗ[ZMod 2] ZMod 2) → T) :
    Rec (fun φ => (marginalRead S A φ, repair φ))
      (fun φ => proj (twistSignedStabiliser S φ).rep) ↔
      (∀ φ₁ φ₂ : L →ₗ[ZMod 2] ZMod 2,
        φ₁ - φ₂ ∈ MarginalCollisionTwists L A → repair φ₁ = repair φ₂ → φ₁ = φ₂) := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h φ₁ φ₂ hmem hrep
    exact (proj_twist_eq_iff S φ₁ φ₂).mp
      (h φ₁ φ₂ (Prod.ext ((marginalRead_eq_iff S A φ₁ φ₂).mpr hmem) hrep))
  · intro h φ₁ φ₂ heq
    exact (proj_twist_eq_iff S φ₁ φ₂).mpr
      (h φ₁ φ₂ ((marginalRead_eq_iff S A φ₁ φ₂).mp (congrArg Prod.fst heq))
        (congrArg Prod.snd heq))

/-- **Universal Minimum-Alphabet Lower Bound (all `N`, all finite rivals `T`):**
every finite repair alphabet `T` that recovers the global twisted stabiliser state from
`(ρ_A, ρ_{Aᶜ})` satisfies `2 ^ (dim L - dim L_A - dim L_{Aᶜ}) ≤ |T|`. -/
theorem stabiliser_marginal_repair_card_lower {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)]
    [Fintype (MarginalCollisionTwists L A)]
    {T : Type} [Fintype T] (repair : (L →ₗ[ZMod 2] ZMod 2) → T)
    (hrec : Rec (fun φ => (marginalRead S A φ, repair φ))
      (fun φ => proj (twistSignedStabiliser S φ).rep)) :
    2 ^ (Module.finrank (ZMod 2) L -
      Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
      Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) ≤ Fintype.card T := by
  have hsep := (stabiliser_marginal_repair_iff S A repair).mp hrec
  have hinj : Function.Injective (fun ψ : MarginalCollisionTwists L A => repair ψ.1) := by
    intro ψ₁ ψ₂ hrep
    apply Subtype.ext
    exact hsep ψ₁.1 ψ₂.1 (Submodule.sub_mem _ ψ₁.2 ψ₂.2) hrep
  rw [← card_marginalCollisionTwists L A]
  exact Fintype.card_le_of_injective _ hinj

/-- **Attaining Crossing-Generator Repair (`d_Q = dim L - dim L_A - dim L_{Aᶜ}` bits):**
evaluates `φ` on lifted basis representatives of `CrossingQuot L A`. -/
noncomputable def attainingCrossingRepair {n : ℕ} (L : Submodule (ZMod 2) (V n))
    (A : Finset (Fin n)) (φ : L →ₗ[ZMod 2] ZMod 2) :
    Fin (Module.finrank (ZMod 2) (CrossingQuot L A)) → ZMod 2 :=
  let bQ := Module.finBasis (ZMod 2) (CrossingQuot L A)
  fun i =>
    φ (Classical.choose (Submodule.Quotient.mk_surjective (locSub L A ⊔ locSub L Aᶜ) (bQ i)))

/-- **Exact Attainment Theorem (all `N`):** `attainingCrossingRepair L A` recovers the global
stabiliser state from `(ρ_A, ρ_{Aᶜ})` and attains the exact universal cardinality lower bound
`2 ^ (dim L - dim L_A - dim L_{Aᶜ})` with equality. -/
theorem stabiliser_marginal_repair_attained {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)] :
    Rec (fun φ => (marginalRead S A φ, attainingCrossingRepair L A φ))
      (fun φ => proj (twistSignedStabiliser S φ).rep) ∧
    Fintype.card (Fin (Module.finrank (ZMod 2) (CrossingQuot L A)) → ZMod 2) =
      2 ^ (Module.finrank (ZMod 2) L -
        Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
        Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) := by
  refine ⟨(stabiliser_marginal_repair_iff S A (attainingCrossingRepair L A)).mpr ?_, ?_⟩
  · intro φ₁ φ₂ hmem hrep
    let bQ := Module.finBasis (ZMod 2) (CrossingQuot L A)
    let ψ : CrossingQuot L A →ₗ[ZMod 2] ZMod 2 :=
      (locSub L A ⊔ locSub L Aᶜ).liftQ (φ₁ - φ₂) hmem
    have hψ_zero : ψ = 0 := by
      apply bQ.ext
      intro i
      let xi :=
        Classical.choose (Submodule.Quotient.mk_surjective (locSub L A ⊔ locSub L Aᶜ) (bQ i))
      have hxi : Submodule.Quotient.mk xi = bQ i :=
        Classical.choose_spec (Submodule.Quotient.mk_surjective (locSub L A ⊔ locSub L Aᶜ) (bQ i))
      have hri : φ₁ xi = φ₂ xi := congrFun hrep i
      rw [← hxi]
      change (φ₁ - φ₂) xi = 0
      rw [LinearMap.sub_apply, hri, sub_self]
    ext x
    have hx0 : ψ (Submodule.Quotient.mk x) = 0 := by rw [hψ_zero]; rfl
    change (φ₁ - φ₂) x = 0 at hx0
    rw [LinearMap.sub_apply, sub_eq_zero] at hx0
    exact hx0
  · simp [Fintype.card_pi, finrank_crossingQuot]

/-! ### Concrete 2-Cell Bell Inhabitant (`n = 2`, `L = span{XX, ZZ}`, 4 Orthogonal Bell States) -/

def bellSubmodule : Submodule (ZMod 2) (V 2) where
  carrier := {v : V 2 | v 0 = v 1}
  add_mem' {v w} hv hw := by change v 0 + w 0 = v 1 + w 1; rw [hv, hw]
  zero_mem' := rfl
  smul_mem' c {v} hv := by change c • v 0 = c • v 1; rw [hv]

instance : DecidablePred (· ∈ bellSubmodule) :=
  fun v => inferInstanceAs (Decidable (v 0 = v 1))

theorem bellSubmodule_isotropic :
    ∀ v ∈ bellSubmodule, ∀ w ∈ bellSubmodule, omega 2 v w = 0 := by
  intro v hv w hw
  have hv01 : v 0 = v 1 := hv
  have hw01 : w 0 = w 1 := hw
  rw [omega_apply, Fin.sum_univ_two, hv01, hw01]
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  exact htwo _

def bellChar (b : Bool × Bool) : bellSubmodule →ₗ[ZMod 2] ZMod 2 where
  toFun x := (if b.1 then (x.1 0).1 else 0) + (if b.2 then (x.1 0).2 else 0)
  map_add' x y := by
    cases b.1 <;> cases b.2 <;> dsimp <;> ring
  map_smul' c x := by
    rcases zmod2_cases c with rfl | rfl <;> cases b.1 <;> cases b.2 <;> simp

/-- **Concrete 4-Bell-State Collision & 2-Bit Crossing Repair Witness:**
all four 2-cell Bell twists `b ∈ Bool × Bool` produce pairwise orthogonal global projectors
yet have **identical** single-cell reduced states `(ρ_{0}, ρ_{1})`, and the 2-bit crossing readout
`(φ(XX), φ(ZZ))` recovers all 4 Bell states. -/
theorem bell_four_state_collision :
    ∃ S₀ : SignedStabiliser 2 bellSubmodule,
      (∀ b₁ b₂ : Bool × Bool, b₁ ≠ b₂ →
        proj (twistSignedStabiliser S₀ (bellChar b₁)).rep *
          proj (twistSignedStabiliser S₀ (bellChar b₂)).rep = 0) ∧
      (∀ b : Bool × Bool,
        marginalRead S₀ ({0} : Finset (Fin 2)) (bellChar b) =
          marginalRead S₀ ({0} : Finset (Fin 2)) (bellChar (false, false))) ∧
      (let vXX : bellSubmodule := ⟨fun _ => (1, 0), rfl⟩
       let vZZ : bellSubmodule := ⟨fun _ => (0, 1), rfl⟩
       Rec (fun b : Bool × Bool =>
         (marginalRead S₀ ({0} : Finset (Fin 2)) (bellChar b),
           ((bellChar b) vXX, (bellChar b) vZZ))) id) := by
  obtain ⟨S₀⟩ := isotropic_nonempty_signedStabiliser bellSubmodule_isotropic
  refine ⟨S₀, ?_, ?_, ?_⟩
  · intro b₁ b₂ hne
    apply proj_mul_proj_eq_zero_of_sign_ne
    intro hsign
    have hchar : bellChar b₁ = bellChar b₂ :=
      (twistSignedStabiliser_sign_eq_iff S₀ _ _).mp hsign
    have hX := congrArg (fun φ : bellSubmodule →ₗ[ZMod 2] ZMod 2 =>
      φ ⟨fun _ => (1, 0), rfl⟩) hchar
    have hZ := congrArg (fun φ : bellSubmodule →ₗ[ZMod 2] ZMod 2 =>
      φ ⟨fun _ => (0, 1), rfl⟩) hchar
    apply hne
    rcases b₁ with ⟨x1, z1⟩
    rcases b₂ with ⟨x2, z2⟩
    cases x1 <;> cases z1 <;> cases x2 <;> cases z2 <;>
      simp [bellChar] at hX hZ <;> rfl
  · intro b
    classical
    rw [marginalRead_eq_iff]
    intro x hx
    have hx0 : x = 0 := by
      have hsub : locSub bellSubmodule ({0} : Finset (Fin 2)) ⊔
          locSub bellSubmodule (({0} : Finset (Fin 2))ᶜ) = ⊥ := by
        rw [eq_bot_iff]
        refine sup_le (fun y hy => ?_) (fun y hy => ?_)
        · apply Subtype.ext; funext i
          have h1 : y.1 1 = 0 := hy 1 (by decide)
          have h01 : y.1 0 = y.1 1 := y.2
          fin_cases i
          · exact h01.trans h1
          · exact h1
        · apply Subtype.ext; funext i
          have h0 : y.1 0 = 0 := hy 0 (by decide)
          have h01 : y.1 0 = y.1 1 := y.2
          fin_cases i
          · exact h0
          · exact h01.symm.trans h0
      rw [hsub] at hx
      exact hx
    rw [hx0]
    exact Submodule.zero_mem _
  · intro vXX vZZ
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro b₁ b₂ heq
    have hp := congrArg Prod.snd heq
    have hX := congrArg Prod.fst hp
    have hZ := congrArg Prod.snd hp
    rcases b₁ with ⟨x1, z1⟩
    rcases b₂ with ⟨x2, z2⟩
    cases x1 <;> cases z1 <;> cases x2 <;> cases z2 <;>
      simp [bellChar, vXX, vZZ] at hX hZ <;> rfl

end StabiliserCollisionRepair

/-! ## 3. All-`m` `ℤ/(2m)` Braided Cohomology Collision & 1-Bit Gauge-Invariant Ribbon-Spin Repair -/

section EvenCohomologyRepair

open HexagonCohomology

lemma rat_den_eq_one_iff_exists_int (q : ℚ) : q.den = 1 ↔ ∃ z : ℤ, q = z := by
  constructor
  · intro hden
    refine ⟨q.num, ?_⟩
    have hnd := Rat.num_div_den q
    rw [hden, Nat.cast_one, div_one] at hnd
    exact hnd.symm
  · rintro ⟨z, rfl⟩
    exact Rat.den_intCast z

/-- Computable 1-bit gauge-invariant ribbon-spin sensor on `ℤ/(2m)` (`false` for integer spin,
`true` for half-integer spin). -/
def ribbonSpinHalfBit (m : ℕ) (hm : 1 ≤ m)
    (c : Bool → Fin (2 * m) → Fin (2 * m) → ℚ) (b : Bool) : Bool :=
  !decide ((((2 * m : ℕ) : ℚ) * c b ⟨1, by omega⟩ ⟨1, by omega⟩).den = 1)

/-- **Obelisk 1-Bit Repair Equivalence on `ℤ/(2m)` Braided Classes:**
since both `[w 0]` (`false`) and `[w m]` (`true`) possess braidings (`Braids (2*m) _ = true`),
recovering the cohomology class from `(true, repair b)` holds iff `repair false ≠ repair true`. -/
theorem even_zn_braiding_spin_repair_iff {T : Type} (repair : Bool → T) :
    Rec (fun b : Bool => (true, repair b)) id ↔ repair false ≠ repair true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h heq
    have hf := h false true (Prod.ext rfl heq)
    exact Bool.false_ne_true hf
  · intro hne b₁ b₂ heq
    have hr : repair b₁ = repair b₂ := congrArg Prod.snd heq
    cases b₁ <;> cases b₂
    · rfl
    · exact False.elim (hne hr)
    · exact False.elim (hne hr.symm)
    · rfl

/-- **All-`m` Gauge-Invariant 1-Bit Attainment Theorem (`ℤ/(2m)`, `m ≥ 1`):**
for **any** 2-cochain gauge-shifted representatives `ω false ∈ [w 0]` and `ω true ∈ [w m]` and
**any** braiding solutions `c false`, `c true`, `ribbonSpinHalfBit m hm c` equals `id` and attains
exact 1-bit recovery through `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem even_zn_ribbon_spin_attains (m : ℕ) (hm : 1 ≤ m)
    (ω : Bool → Fin (2 * m) → Fin (2 * m) → Fin (2 * m) → ℚ)
    (c : Bool → Fin (2 * m) → Fin (2 * m) → ℚ)
    (hω0 : CohomologousModInt (w 0) (ω false))
    (hωm : CohomologousModInt (w (m : ℤ)) (ω true))
    (hc : ∀ b a x d, ∃ z : ℤ, H1ω (ω b) (c b) a x d = z) :
    (∀ b : Bool, ribbonSpinHalfBit m hm c b = b) ∧
    Rec (fun b : Bool => (true, ribbonSpinHalfBit m hm c b)) id := by
  have hdich := even_order_braided_spin_dichotomy m hm
  have hint0 : ∃ z : ℤ, ((2 * m : ℕ) : ℚ) * c false ⟨1, by omega⟩ ⟨1, by omega⟩ = z :=
    hdich.2.2.2.1 (ω false) (c false) hω0 (hc false)
  have hnotm : ¬ ∃ z : ℤ, ((2 * m : ℕ) : ℚ) * c true ⟨1, by omega⟩ ⟨1, by omega⟩ = z :=
    (hdich.2.2.2.2 (ω true) (c true) hωm (hc true)).2
  have hden0 : (((2 * m : ℕ) : ℚ) * c false ⟨1, by omega⟩ ⟨1, by omega⟩).den = 1 :=
    (rat_den_eq_one_iff_exists_int _).mpr hint0
  have hdenm : (((2 * m : ℕ) : ℚ) * c true ⟨1, by omega⟩ ⟨1, by omega⟩).den ≠ 1 :=
    fun hd => hnotm ((rat_den_eq_one_iff_exists_int _).mp hd)
  have hval : ∀ b : Bool, ribbonSpinHalfBit m hm c b = b := by
    intro b
    cases b
    · unfold ribbonSpinHalfBit
      rw [hden0]
      rfl
    · unfold ribbonSpinHalfBit
      rw [Bool.not_eq_true', decide_eq_false_iff_not]
      exact hdenm
  refine ⟨hval, (even_zn_braiding_spin_repair_iff _).mpr ?_⟩
  rw [hval false, hval true]
  exact Bool.false_ne_true

end EvenCohomologyRepair

/-! ## 4. `𝔽₃` `Q₈` Orbit Permanent Unanchored Collision, 3-Bit Lower Bound & 4-Bit Dynamic Repair -/

section F3Q8HorizonRepair

/-- The 8-state `Q₈` braid orbit in `𝔽₃³` generated from `(0, 0, 1)` by `P3` and `Q3`, paired into
four antipodal pairs `(2k, 2k+1)` (`±1, ±i, ±j, ±k`). -/
def orbitQ8 : Fin 8 → Comp1.Triple3
  | 0 => (0, 0, 1)
  | 1 => (2, 2, 1)
  | 2 => (0, 1, 2)
  | 3 => (2, 1, 0)
  | 4 => (2, 0, 2)
  | 5 => (0, 2, 0)
  | 6 => (1, 2, 2)
  | 7 => (1, 0, 0)

/-- Affine `0 ↔ 2` involution on `𝔽₃³` representing central `-1 ∈ Q₈`. -/
def swap02 (t : Comp1.Triple3) : Comp1.Triple3 :=
  (2 - t.1, 2 - t.2.1, 2 - t.2.2)

/-- Unanchored internal pairwise-equality signature on `𝔽₃³`. -/
def internalEq (t : Comp1.Triple3) : Bool × Bool × Bool :=
  (decide (t.1 = t.2.1), decide (t.2.1 = t.2.2), decide (t.1 = t.2.2))

def stepQ8 (i : Bool) (t : Comp1.Triple3) : Comp1.Triple3 :=
  if i then Comp1.Q3 t else Comp1.P3 t

def runQ8 : List Bool → Comp1.Triple3 → Comp1.Triple3
  | [], t => t
  | i :: w, t => runQ8 w (stepQ8 i t)

theorem swap02_comm_stepQ8 (i : Bool) (t : Comp1.Triple3) :
    stepQ8 i (swap02 t) = swap02 (stepQ8 i t) := by
  revert i t; decide

theorem swap02_comm_runQ8 (w : List Bool) (t : Comp1.Triple3) :
    runQ8 w (swap02 t) = swap02 (runQ8 w t) := by
  induction w generalizing t with
  | nil => rfl
  | cons i w ih =>
    simp only [runQ8, swap02_comm_stepQ8]
    exact ih (stepQ8 i t)

theorem internalEq_swap02 (t : Comp1.Triple3) :
    internalEq (swap02 t) = internalEq t := by
  revert t; decide

/-- **Permanent Unanchored Collision Theorem (all words `w ∈ {P3, Q3}*`):**
every antipodal pair `(2k, 2k+1)` in `orbitQ8` has identical `internalEq` reading after **every**
braid word `w : List Bool` of arbitrary length, so unanchored internal equality can never recover
`Fin 8` at any finite or infinite horizon. -/
theorem f3_q8_unanchored_permanent_collision (w : List Bool) :
    (∀ k : Fin 4,
      internalEq (runQ8 w (orbitQ8 ⟨2 * k.val, by omega⟩)) =
        internalEq (runQ8 w (orbitQ8 ⟨2 * k.val + 1, by omega⟩))) ∧
    ¬ Rec (fun s : Fin 8 => internalEq (runQ8 w (orbitQ8 s))) id := by
  have hpair : ∀ k : Fin 4,
      orbitQ8 ⟨2 * k.val + 1, by omega⟩ = swap02 (orbitQ8 ⟨2 * k.val, by omega⟩) := by
    decide
  have hcol : ∀ k : Fin 4,
      internalEq (runQ8 w (orbitQ8 ⟨2 * k.val, by omega⟩)) =
        internalEq (runQ8 w (orbitQ8 ⟨2 * k.val + 1, by omega⟩)) := by
    intro k
    rw [hpair k, swap02_comm_runQ8, internalEq_swap02]
  refine ⟨hcol, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hrec
  have h01 := hrec 0 1 (hcol 0)
  exact (by decide : (0 : Fin 8) ≠ 1) h01

/-- Explicit `Fin 8` index action of `stepQ8` on `orbitQ8`. -/
def actIdxQ8 (i : Bool) : Fin 8 → Fin 8 :=
  if i then
    ![4, 5, 7, 6, 1, 0, 2, 3]
  else
    ![2, 3, 1, 0, 6, 7, 5, 4]

theorem orbitQ8_actIdxQ8 (i : Bool) (k : Fin 8) :
    orbitQ8 (actIdxQ8 i k) = stepQ8 i (orbitQ8 k) := by
  revert i k; decide

def permStepQ8 (i : Bool) : Equiv.Perm (Fin 8) where
  toFun := actIdxQ8 i
  invFun k := actIdxQ8 i (actIdxQ8 i (actIdxQ8 i k))
  left_inv := by revert i; decide
  right_inv := by revert i; decide

def permRunQ8 : List Bool → Equiv.Perm (Fin 8)
  | [] => Equiv.refl (Fin 8)
  | i :: w => (permStepQ8 i).trans (permRunQ8 w)

theorem orbitQ8_permRunQ8 (w : List Bool) (k : Fin 8) :
    orbitQ8 (permRunQ8 w k) = runQ8 w (orbitQ8 k) := by
  induction w generalizing k with
  | nil => rfl
  | cons i w ih =>
    simp only [permRunQ8, Equiv.trans_apply, runQ8]
    rw [ih (permStepQ8 i k)]
    change runQ8 w (orbitQ8 (actIdxQ8 i k)) = runQ8 w (stepQ8 i (orbitQ8 k))
    rw [orbitQ8_actIdxQ8]

/-- Single-slot binary external-anchor sensor `t.1 = 0`. -/
def anchor0 (t : Comp1.Triple3) : Bool :=
  decide (t.1 = 0)

/-- **Universal 3-Query Binary-Anchor Impossibility Theorem (all `w₁, w₂, w₃ ∈ {P3, Q3}*`):**
even though `2^3 = 8 = |Q₈|`, **no** 3-word schedule `(w₁, w₂, w₃)` of the 1-bit external anchor
`anchor0` can recover `Fin 8`, because `anchor0` splits `orbitQ8` into fibers of sizes `3` and `5`
(`5 > 2^2 = 4`). -/
theorem f3_q8_three_binary_anchor_impossible (w₁ w₂ w₃ : List Bool) :
    ¬ Rec (fun k : Fin 8 =>
      (anchor0 (runQ8 w₁ (orbitQ8 k)),
       anchor0 (runQ8 w₂ (orbitQ8 k)),
       anchor0 (runQ8 w₃ (orbitQ8 k)))) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hinj
  let f : Fin 8 → Bool × Bool × Bool := fun k =>
    (anchor0 (runQ8 w₁ (orbitQ8 k)),
     anchor0 (runQ8 w₂ (orbitQ8 k)),
     anchor0 (runQ8 w₃ (orbitQ8 k)))
  let g : Fin 8 → Bool × Bool × Bool := fun m => f ((permRunQ8 w₁).symm m)
  have hg_inj : Function.Injective g := fun m₁ m₂ hgm =>
    (permRunQ8 w₁).symm.injective (hinj _ _ hgm)
  have hg1 : ∀ m : Fin 8, (g m).1 = anchor0 (orbitQ8 m) := by
    intro m
    dsimp [g, f]
    rw [← orbitQ8_permRunQ8 w₁ ((permRunQ8 w₁).symm m), Equiv.apply_symm_apply]
  let F5 := {m : Fin 8 // anchor0 (orbitQ8 m) = false}
  have hcard5 : Fintype.card F5 = 5 := by decide
  have hsub_inj : Function.Injective (fun m : F5 => (g m.1).2) := by
    intro m₁ m₂ h2
    apply Subtype.ext
    apply hg_inj
    apply Prod.ext
    · rw [hg1 m₁.1, hg1 m₂.1, m₁.2, m₂.2]
    · exact h2
  have hle : Fintype.card F5 ≤ Fintype.card (Bool × Bool) :=
    Fintype.card_le_of_injective _ hsub_inj
  have hcard4 : Fintype.card (Bool × Bool) = 4 := by decide
  omega

/-- **Exact Minimum 4-Query Binary-Anchor Attainment (`{[], [Q3], [P3], [P3, Q3]}`):**
4 binary readings of the single-slot sensor `anchor0` recover all 8 `Q₈` states. -/
theorem f3_q8_four_binary_anchor_attains :
    Rec (fun k : Fin 8 =>
      (anchor0 (runQ8 [] (orbitQ8 k)),
       anchor0 (runQ8 [true] (orbitQ8 k)),
       anchor0 (runQ8 [false] (orbitQ8 k)),
       anchor0 (runQ8 [false, true] (orbitQ8 k)))) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  decide

/-- **Exact Minimum 2-Step `Fin 3` Single-Slot Attainment (`{[], [Q3]}`):**
whereas a static 1-slot `Fin 3` reading `t.1` collides (`3 < 8`), observing `t.1 : Fin 3` at
`{[], [Q3]}` recovers all 8 `Q₈` states in a single `Q3` step. -/
theorem f3_q8_two_step_fin3_anchor_attains :
    ¬ Rec (fun k : Fin 8 => (orbitQ8 k).1) id ∧
    Rec (fun k : Fin 8 => ((orbitQ8 k).1, (Comp1.Q3 (orbitQ8 k)).1)) id := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres, Obelisk.recovery_iff_constant_on_fibres]
  decide

end F3Q8HorizonRepair

/-! ## 5. `MONOIDAL` 3-Cup Single-Excitation Collision & Closed-Pair 1-Bit Repair -/

section MonoidalThreeCupRepair

/-- Combined 0- and 1-excitation probe reading of `Comp5.phaseBit`. -/
def singleExcitationRead (t : Bool) : Bool × Bool × Bool × Bool :=
  (Comp5.phaseBit t false false false,
   Comp5.phaseBit t true false false,
   Comp5.phaseBit t false true false,
   Comp5.phaseBit t false false true)

theorem c76_three_cup_single_excitation_collision :
    (∀ a b c : Bool,
      ((!a || !b) && (!b || !c) && (!c || !a)) = true →
      Comp5.phaseBit false a b c = Comp5.phaseBit true a b c) ∧
    singleExcitationRead false = singleExcitationRead true ∧
    ¬ Rec singleExcitationRead id := by
  refine ⟨by decide, rfl, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hrec
  exact Bool.false_ne_true (hrec false true rfl)

theorem c76_three_cup_repair_iff {T : Type} (repair : Bool → T) :
    Rec (fun t : Bool => (singleExcitationRead t, repair t)) id ↔
      repair false ≠ repair true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h heq
    exact Bool.false_ne_true (h false true (Prod.ext rfl heq))
  · intro hne t₁ t₂ heq
    have hr : repair t₁ = repair t₂ := congrArg Prod.snd heq
    cases t₁ <;> cases t₂
    · rfl
    · exact False.elim (hne hr)
    · exact False.elim (hne hr.symm)
    · rfl

theorem c76_three_cup_closed_repair_attains :
    Rec (fun t : Bool => (singleExcitationRead t, Comp5.phaseBit t true true false)) id := by
  rw [c76_three_cup_repair_iff]
  decide

end MonoidalThreeCupRepair

/-! ## 6. Live `Obelisk` Core Join: Cut Rank `e` → `InformationJoins.bitProbe` & Diagonal Escape -/

section LiveObeliskSquareClassJoin

open Lane1.Rung2

/-- Exact rational cut purity `2^(-e)` matching `lagrangian_cut_purity_eq`. -/
def cutPurityRat (e : ℕ) : ℚ :=
  1 / (2 : ℚ) ^ e

/-- **Live `Obelisk` Core Join (`InformationJoins.bitProbe` × `SquareClass` × `Diagonal.Escape`):**
feeding the all-`N` Lagrangian cut purity `cutPurityRat e = 1 / 2^e` into `Obelisk`'s live
`ObeliskV6.Bridges.InformationJoins.bitProbe` stratifies all cut ranks `e : ℕ` into:
1. `e = 0` (`C = 1`, product cut): `sq = 1` with two distinct rational ports `(1, 1)` and `(1, -1)`,
2. `e = 1` (`C = 1/2`, 1-ebit Bell/nappe cut): `sq = 0` with null boundary port `(1, 0)`,
3. `∀ e ≥ 2` (`C = 1 / 2^e ≤ 1/4`, multi-ebit cut): `sq < 0`, **no rational port**, and
   **Lawvere projective diagonal escape** (`Diagonal.Escape SameDir (act (bitProbe C))`). -/
theorem cutRank_bitProbe_trichotomy :
    ((ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat 0)).sq = 1 ∧
      ObeliskV6.Forms.SquareClass.IsPort
        (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat 0)) 1 1 ∧
      ObeliskV6.Forms.SquareClass.IsPort
        (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat 0)) 1 (-1)) ∧
    ((ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat 1)).sq = 0 ∧
      ObeliskV6.Forms.SquareClass.IsPort
        (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat 1)) 1 0) ∧
    (∀ e : ℕ, 2 ≤ e →
      (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat e)).sq < 0 ∧
      (¬ ∃ u w : ℚ, ObeliskV6.Forms.SquareClass.IsPort
        (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat e)) u w) ∧
      ObeliskV6.Forms.Diagonal.Escape ObeliskV6.Forms.SquareClass.SameDir
        (ObeliskV6.Forms.SquareClass.act
          (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat e)))) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [cutPurityRat, ObeliskV6.Bridges.InformationJoins.bitProbe,
      ObeliskV6.Forms.SquareClass.T.sq, ObeliskV6.Forms.SquareClass.IsPort,
      ObeliskV6.Forms.SquareClass.T.fixPoly]
    norm_num
  · simp only [cutPurityRat, ObeliskV6.Bridges.InformationJoins.bitProbe,
      ObeliskV6.Forms.SquareClass.T.sq, ObeliskV6.Forms.SquareClass.IsPort,
      ObeliskV6.Forms.SquareClass.T.fixPoly]
    norm_num
  · intro e he
    have hpow_ge4 : (4 : ℚ) ≤ (2 : ℚ) ^ e := by
      obtain ⟨k, rfl⟩ : ∃ k : ℕ, e = k + 2 := ⟨e - 2, by omega⟩
      clear he
      have hk : (1 : ℚ) ≤ (2 : ℚ) ^ k := by
        induction k with
        | zero => norm_num
        | succ m ih => rw [pow_succ]; linarith
      rw [pow_add]
      norm_num
      linarith
    have hpos : (0 : ℚ) < (2 : ℚ) ^ e := by linarith
    have hle_quarter : cutPurityRat e ≤ 1 / 4 := by
      unfold cutPurityRat
      rw [div_le_div_iff₀ hpos (by norm_num)]
      linarith
    have hsq_neg : (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat e)).sq < 0 := by
      simp only [ObeliskV6.Bridges.InformationJoins.bitProbe, ObeliskV6.Forms.SquareClass.T.sq]
      linarith
    have hesc := ObeliskV6.Forms.SquareClass.rat_instance
      (ObeliskV6.Bridges.InformationJoins.bitProbe (cutPurityRat e)) hsq_neg
    exact ⟨hsq_neg, hesc.1, hesc.2⟩

end LiveObeliskSquareClassJoin

/-! ## 7. Rung-2 Multipartite `(N-1)`-Marginal GHZ Blindness & 1-Bit Global-`X^⊗N` Repair -/

section MultipartiteGHZRepair

open Lane1.Rung2

/-- Simultaneous reduced-state reading across **all `2^n - 1` proper subsets `A ≠ Finset.univ`**. -/
noncomputable def allProperMarginalsRead {n : ℕ} (hn : 2 ≤ n)
    (S₀ : SignedStabiliser n (ghzSubmodule n)) (b : Bool) :
    (A : {A : Finset (Fin n) // A ≠ Finset.univ}) → Matrix (A.1 → Bool) (A.1 → Bool) ℂ :=
  fun A =>
    partialTrace n A.1
      (proj (if b then (twistSignedStabiliser S₀ (ghzXChar hn)).rep else S₀.rep))

/-- **All-`N` Multipartite Proper-Subset Collision & 1-Bit Global Parity Repair (`n ≥ 2`):**
observing **every** proper-subset reduced density matrix (`2^n - 1` marginals, including all
`(n-1)`-cell marginals) fails to recover `|GHZ_n⁺⟩` vs `|GHZ_n⁻⟩`, whereas appending the single
1-bit global character `φ(X^⊗n)` attains exact recovery via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem ghz_proper_marginal_repair_attains {n : ℕ} (hn : 2 ≤ n) :
    ∃ S₀ : SignedStabiliser n (ghzSubmodule n),
      proj S₀.rep * proj (twistSignedStabiliser S₀ (ghzXChar hn)).rep = 0 ∧
      ¬ Rec (allProperMarginalsRead hn S₀) id ∧
      Rec (fun b : Bool =>
        (allProperMarginalsRead hn S₀ b,
          (if b then ghzXChar hn else (0 : ghzSubmodule n →ₗ[ZMod 2] ZMod 2)) (ghzAllX n))) id := by
  obtain ⟨S₀, horth, hcol⟩ := ghz_all_proper_marginals_collide hn
  have hread_eq : allProperMarginalsRead hn S₀ false = allProperMarginalsRead hn S₀ true := by
    funext A
    simp only [allProperMarginalsRead, Bool.false_eq_true, ↓reduceIte]
    exact hcol A.1 A.2
  refine ⟨S₀, horth, ?_, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact Bool.false_ne_true (hrec false true hread_eq)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro b₁ b₂ heq
    have hbit := congrArg Prod.snd heq
    cases b₁ <;> cases b₂
    · rfl
    · simp [ghzXChar, ghzAllX] at hbit
    · simp [ghzXChar, ghzAllX] at hbit
    · rfl

end MultipartiteGHZRepair

/-! ## 8. Rung-2 Non-Clifford Chiral Hypergraph 36-Observable CSS Collision & 1-Bit `Y₀` Repair -/

section NonCliffordChiralRepair

open Lane1.Rung2

/-- Simultaneous expectation reading across all 36 even-`Y` (CSS / real) 3-cell Pauli words. -/
noncomputable def evenYPauliRead (s : Bool) : {v : V 3 // yCount v % 2 = 0} → ℂ :=
  fun v => (chiralHypergraphProj s * pauliWord 3 v.1).trace

/-- Computable 1-bit chiral `Y ⊗ I ⊗ I` sign repair (`true` iff expectation is `+1/4`). -/
noncomputable def chiralY0SignBit (s : Bool) : Bool := by
  classical
  exact decide ((chiralHypergraphProj s * pauliWord 3 vY0).trace = (1 : ℂ) / 4)

/-- **Non-Clifford Chiral Hypergraph Collision & 1-Bit Repair (`Obelisk.recovery_iff_constant_on_fibres`):**
1. Neither `chiralHypergraphProj false` nor `chiralHypergraphProj true` can be realized by any
   `SignedStabiliser 3 L`,
2. All 36 even-`Y` Pauli expectations collide identically (`¬ Rec evenYPauliRead id`),
3. Appending the 1-bit chiral `Y ⊗ I ⊗ I` probe attains exact recovery. -/
theorem chiralHypergraph_css_collision_and_y0_repair :
    (∀ (s : Bool) (L : Submodule (ZMod 2) (V 3)) [Fintype L] (S : SignedStabiliser 3 L),
      chiralHypergraphProj s ≠ normProj S) ∧
    evenYPauliRead false = evenYPauliRead true ∧
    ¬ Rec evenYPauliRead id ∧
    Rec (fun s : Bool => (evenYPauliRead s, chiralY0SignBit s)) id := by
  have hy0 := chiralHypergraph_y0_trace_and_not_stabiliser
  have heq_even : evenYPauliRead false = evenYPauliRead true := by
    funext v
    exact chiralHypergraph_evenY_collision v.1 v.2
  refine ⟨hy0.2.2, heq_even, ?_, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact Bool.false_ne_true (hrec false true heq_even)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hbit_f : chiralY0SignBit false = false := by
      classical
      unfold chiralY0SignBit
      rw [hy0.1]
      have hne : (-((1 : ℂ) / 4)) ≠ (1 : ℂ) / 4 := by norm_num
      exact decide_eq_false hne
    have hbit_t : chiralY0SignBit true = true := by
      classical
      unfold chiralY0SignBit
      rw [hy0.2.1]
      exact decide_eq_true rfl
    intro s₁ s₂ heq
    have hb := congrArg Prod.snd heq
    cases s₁ <;> cases s₂
    · rfl
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rfl

end NonCliffordChiralRepair

/-! ## 9. Rung-2 Half-Square Cyclic Bulk Lift (`ℤ/(2r) → ℤ/(2r²)`) Braiding Collision & Spin Repair -/

section HalfSquareBulkRepair

open HexagonCohomology
open Lane1.Rung2

lemma cohomologous_fin_cast {N₁ N₂ : ℕ} (hN : N₁ = N₂) (K : ℤ)
    (ω : Fin N₂ → Fin N₂ → Fin N₂ → ℚ)
    (hcoh : CohomologousModInt (w (n := N₂) K) ω) :
    CohomologousModInt (w (n := N₁) K)
      (fun a b d => ω (Fin.cast hN a) (Fin.cast hN b) (Fin.cast hN d)) := by
  subst hN
  exact hcoh

/-- Pulled-back cocycle from `ℤ/(2r)` to the half-square cyclic bulk `ℤ/(2r²)`. -/
def halfSquarePullback (r : ℕ) (hr : 2 ≤ r) (k : ℤ)
    (a b d : Fin (2 * (r * r))) : ℚ :=
  let hN : 2 * (r * r) = r * (2 * r) := by ring
  pullbackCocycle r (2 * r) (by omega) k (Fin.cast hN a) (Fin.cast hN b) (Fin.cast hN d)

/-- **Half-Square Cyclic Bulk-Lift Collision & 1-Bit Ribbon-Spin Repair (`r ≥ 2`):**
on `ℤ/(2r)` (`r ≥ 2`, e.g. `ℤ/4`), `w 1` has no braiding (`¬ Braids (2*r) 1`), whereas pulling back
`w 0` and `w 1` along `π_{r, 2r} : ℤ/(2r²) ↠ ℤ/(2r)` makes **both** pulled-back cocycles braid on
`ℤ/(2r²)` (colliding on braiding existence in the half-square bulk!), and the 1-bit gauge-invariant
sensor `ribbonSpinHalfBit (r * r)` separates them across **all** gauge-shifted representatives and
**all** braidings on `ℤ/(2r²)`. -/
theorem cyclic_bulk_half_square_braiding_collision_repair (r : ℕ) (hr : 2 ≤ r)
    (ω : Bool → Fin (2 * (r * r)) → Fin (2 * (r * r)) → Fin (2 * (r * r)) → ℚ)
    (c : Bool → Fin (2 * (r * r)) → Fin (2 * (r * r)) → ℚ)
    (hω0 : CohomologousModInt (halfSquarePullback r hr 0) (ω false))
    (hω1 : CohomologousModInt (halfSquarePullback r hr 1) (ω true))
    (hc : ∀ b a x d, ∃ z : ℤ, H1ω (ω b) (c b) a x d = z) :
    ¬ Braids (2 * r) 1 ∧
    BraidsCocycle (pullbackCocycle r (2 * r) (by omega) 0) ∧
    BraidsCocycle (pullbackCocycle r (2 * r) (by omega) 1) ∧
    Rec (fun b : Bool => (true, ribbonSpinHalfBit (r * r) (by nlinarith) c b)) id := by
  have hno : ¬ Braids (2 * r) 1 := no_braiding (2 * r) (by omega)
  have hbr0 : BraidsCocycle (pullbackCocycle r (2 * r) (by omega) 0) :=
    (pullback_w_braids_iff r (2 * r) (by omega) (by omega) 0).mpr ⟨0, by ring⟩
  have hbr1 : BraidsCocycle (pullbackCocycle r (2 * r) (by omega) 1) :=
    (pullback_w_braids_iff r (2 * r) (by omega) (by omega) 1).mpr
      ⟨1, by push_cast; ring⟩
  have hrr_pos : 1 ≤ r * r := by nlinarith
  have hN_eq : 2 * (r * r) = r * (2 * r) := by ring
  have hpull0 : CohomologousModInt (w (n := 2 * (r * r)) 0) (ω false) := by
    have hp0 := pullback_w_cohomologous_m_sq r (2 * r) (by omega) (by omega) 0
    simp only [mul_zero] at hp0
    exact cohomologousModInt_trans (cohomologous_fin_cast hN_eq 0 _ hp0) hω0
  have hpull1 : CohomologousModInt (w (n := 2 * (r * r)) ((r * r : ℕ) : ℤ)) (ω true) := by
    have hp1 := pullback_w_cohomologous_m_sq r (2 * r) (by omega) (by omega) 1
    have hr_sq : (r : ℤ) ^ 2 * 1 = ((r * r : ℕ) : ℤ) := by push_cast; ring
    rw [hr_sq] at hp1
    exact cohomologousModInt_trans (cohomologous_fin_cast hN_eq ((r * r : ℕ) : ℤ) _ hp1) hω1
  exact ⟨hno, hbr0, hbr1, (even_zn_ribbon_spin_attains (r * r) hrr_pos ω c hpull0 hpull1 hc).2⟩

end HalfSquareBulkRepair

/-! ## 10. Rung-2 `C₇₆` 4-Cocycle Gauge-Orbit Collision & 1-Bit 48-Simplex Shuffle Repair -/

section C76FourCocycleGaugeRepair

open Lane1.Rung2

/-- **All-Gauge `C₇₆` 4-Cocycle 1-Bit Holonomy Repair (`Obelisk.recovery_iff_constant_on_fibres`):**
for **any** pair of 3-cochains `ψ false`, `ψ true : Q8xC2 → Q8xC2 → Q8xC2 → Bool`, let
`ω false = δ(ψ false)` and `ω true = c76CocycleBit ⊕ δ(ψ true)`. Both satisfy the 5-cocycle
pentagon law (colliding on 4-cocycle validity), while the computable 1-bit 48-simplex sensor
`cycle48HolonomyBit` evaluates identically to `id` and attains exact 1-bit recovery. -/
theorem c76_four_cocycle_gauge_repair_attains
    (ψ : Bool → Q8xC2 → Q8xC2 → Q8xC2 → Bool) :
    let ω : Bool → Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool
      | false => coboundary4Bit mulQ8xC2 (ψ false)
      | true => fun g h k l => xor (c76CocycleBit g h k l) (coboundary4Bit mulQ8xC2 (ψ true) g h k l)
    (∀ b : Bool, cycle48HolonomyBit (ω b) = b) ∧
    Rec (fun b : Bool => (true, cycle48HolonomyBit (ω b))) id := by
  intro ω
  have hval : ∀ b : Bool, cycle48HolonomyBit (ω b) = b := by
    intro b
    cases b
    · dsimp only [ω]
      unfold cycle48HolonomyBit
      rw [cycle48HolonomyZ2_coboundary_eq_zero]
      decide
    · dsimp only [ω]
      rw [q8xC2_c76_not_coboundary.2 c76CocycleBit (ψ true)]
      unfold cycle48HolonomyBit
      rw [cycle48HolonomyZ2_c76_eq_one]
      decide
  refine ⟨hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end C76FourCocycleGaugeRepair

/-! ## 11. Live `Obelisk.BinarySign.Word n` All-`N` Matrix Homomorphism & Symplectic Bridge -/

section LiveBinarySignBridge

open Lane1.Rung2

/-- Unitary `2^n × 2^n` Pauli matrix representation of `Obelisk.BinarySign.Word n` built directly
from `Obelisk.BinarySign.Word.act`. -/
noncomputable def wordToMatrix {n : ℕ} (w : Obelisk.BinarySign.Word n) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun r c =>
    if r = (Obelisk.BinarySign.Word.act w c 0).1 then
      Complex.I ^ ((Obelisk.BinarySign.Word.act w c 0).2).val
    else 0

/-- Symplectic `𝔽₂²ⁿ` phase-space projection `Obelisk.BinarySign.Word n → V n`. -/
def wordToV {n : ℕ} (w : Obelisk.BinarySign.Word n) : V n :=
  fun i => (b2z (w.x i), b2z (w.z i))

lemma complex_I_pow_fin4_add (p q : Fin 4) :
    Complex.I ^ ((p + q).val) = Complex.I ^ p.val * Complex.I ^ q.val := by
  have hI4 : Complex.I ^ 4 = 1 := by
    rw [show (4 : ℕ) = 2 + 2 from rfl, pow_add, Complex.I_sq]
    norm_num
  rw [← pow_add, Fin.val_add]
  have hdiv := Nat.mod_add_div (p.val + q.val) 4
  conv_rhs => rw [← hdiv, pow_add, pow_mul, hI4, one_pow, mul_one]

/-- **All-`N` Live `Obelisk.BinarySign` Matrix Representation Theorem:**
`wordToMatrix` intertwines `Obelisk.BinarySign.Word.mul` with exact `2^n × 2^n` complex matrix
multiplication for every `n : ℕ`, driven directly by `Obelisk.BinarySign.compiled_action`. -/
theorem binarySign_wordToMatrix_mul {n : ℕ} (a b : Obelisk.BinarySign.Word n) :
    wordToMatrix (Obelisk.BinarySign.Word.mul a b) = wordToMatrix a * wordToMatrix b := by
  ext r c
  simp only [wordToMatrix, Matrix.mul_apply, Matrix.of_apply]
  rw [Obelisk.BinarySign.compiled_action a b c 0]
  let k₀ : Fin n → Bool := (Obelisk.BinarySign.Word.act b c 0).1
  let pb : Fin 4 := (Obelisk.BinarySign.Word.act b c 0).2
  rw [Finset.sum_eq_single k₀]
  · have hfst : (Obelisk.BinarySign.Word.act a k₀ pb).1 =
        (Obelisk.BinarySign.Word.act a k₀ 0).1 := rfl
    have hsnd : (Obelisk.BinarySign.Word.act a k₀ pb).2 =
        (Obelisk.BinarySign.Word.act a k₀ 0).2 + pb := by
      simp only [Obelisk.BinarySign.Word.act, add_zero]
    dsimp only [k₀, pb] at hfst hsnd ⊢
    rw [hfst, hsnd]
    simp only [↓reduceIte]
    by_cases hr : r = (Obelisk.BinarySign.Word.act a (Obelisk.BinarySign.Word.act b c 0).1 0).1
    · simp only [hr, ↓reduceIte, complex_I_pow_fin4_add]
    · simp only [hr, ↓reduceIte, zero_mul]
  · intro k _ hk
    dsimp only [k₀] at hk
    simp only [hk, ↓reduceIte, mul_zero]
  · intro hnot
    exact False.elim (hnot (Finset.mem_univ _))

lemma b2z_binarySign_dot {n : ℕ} (u v : Obelisk.BinarySign.Mask n) :
    b2z (Obelisk.BinarySign.dot u v) = ∑ i : Fin n, b2z (u i) * b2z (v i) := by
  induction n with
  | zero =>
    simp [Obelisk.BinarySign.dot, b2z]
  | succ m ih =>
    simp only [Obelisk.BinarySign.dot]
    have hxor : ∀ p q : Bool, b2z (p ^^ q) = b2z p + b2z q := by
      intro p q; cases p <;> cases q <;> decide
    have hand : ∀ p q : Bool, b2z (p && q) = b2z p * b2z q := by
      intro p q; cases p <;> cases q <;> decide
    rw [hxor, Obelisk.BinarySign.crossing_eq_and, hand,
      ih (fun i => u i.succ) (fun i => v i.succ), Fin.sum_univ_succ]

lemma fin4_add_phase_eq_iff (p q : Fin 4) (u v : Bool) :
    p + q + Obelisk.BinarySign.phase u = q + p + Obelisk.BinarySign.phase v ↔ u = v := by
  revert p q u v
  decide

/-- **All-`N` Live `Obelisk.BinarySign` ↔ `AreaLawN.omega` Commutator Equivalence:**
two signed words `a, b : Obelisk.BinarySign.Word n` commute under `Obelisk.BinarySign.Word.mul`
if and only if their symplectic projections are orthogonal under `AreaLawN.omega n`. -/
theorem binarySign_comm_iff_omega_eq_zero {n : ℕ} (a b : Obelisk.BinarySign.Word n) :
    Obelisk.BinarySign.Word.mul a b = Obelisk.BinarySign.Word.mul b a ↔
      omega n (wordToV a) (wordToV b) = 0 := by
  unfold Obelisk.BinarySign.Word.mul
  rw [Obelisk.BinarySign.SignedWord.mk.injEq]
  have hx : Obelisk.BinarySign.xor a.x b.x = Obelisk.BinarySign.xor b.x a.x := by
    funext i; exact Bool.xor_comm (a.x i) (b.x i)
  have hz : Obelisk.BinarySign.xor a.z b.z = Obelisk.BinarySign.xor b.z a.z := by
    funext i; exact Bool.xor_comm (a.z i) (b.z i)
  simp only [hx, hz, true_and, fin4_add_phase_eq_iff]
  rw [omega_apply]
  have hsum : (∑ i : Fin n,
      ((wordToV a i).1 * (wordToV b i).2 + (wordToV a i).2 * (wordToV b i).1)) =
      b2z (Obelisk.BinarySign.dot b.z a.x) + b2z (Obelisk.BinarySign.dot a.z b.x) := by
    rw [Finset.sum_add_distrib, b2z_binarySign_dot, b2z_binarySign_dot]
    congr 1
    · refine Finset.sum_congr rfl fun i _ => ?_
      dsimp [wordToV]
      ring
  rw [hsum]
  have hb2z_eq : ∀ u v : Bool, (u = v ↔ b2z v + b2z u = 0) := by
    intro u v; cases u <;> cases v <;> decide
  exact hb2z_eq _ _

end LiveBinarySignBridge

/-! ## 12. 3-Way 16-Element Central Group Classification (`D₈ × C₂` vs `Obelisk.BinarySign.Word 1` vs `Q₈ × C₂`) -/

section Central16ThreeWayClassification

open Lane1.Rung2

def oneWord1 : Obelisk.BinarySign.Word 1 :=
  ⟨fun _ => false, fun _ => false, 0⟩

def word1OfFin16 (i : Fin 16) : Obelisk.BinarySign.Word 1 :=
  ⟨fun _ => decide (i.val / 8 % 2 = 1),
   fun _ => decide (i.val / 4 % 2 = 1),
   ⟨i.val % 4, Nat.mod_lt _ (by decide)⟩⟩

def fin16OfWord1 (w : Obelisk.BinarySign.Word 1) : Fin 16 :=
  ⟨(if w.x 0 then 8 else 0) + (if w.z 0 then 4 else 0) + w.p.val, by
    have := w.p.isLt
    cases w.x 0 <;> cases w.z 0 <;> dsimp <;> omega⟩

lemma word1OfFin16_fin16OfWord1 (w : Obelisk.BinarySign.Word 1) :
    word1OfFin16 (fin16OfWord1 w) = w := by
  rcases w with ⟨x, z, p⟩
  unfold word1OfFin16 fin16OfWord1
  dsimp only
  rw [Obelisk.BinarySign.SignedWord.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · funext k; fin_cases k
    change decide (((if x 0 then 8 else 0) + (if z 0 then 4 else 0) + p.val) / 8 % 2 = 1) = x 0
    generalize x 0 = x0; generalize z 0 = z0; revert x0 z0 p; decide
  · funext k; fin_cases k
    change decide (((if x 0 then 8 else 0) + (if z 0 then 4 else 0) + p.val) / 4 % 2 = 1) = z 0
    generalize x 0 = x0; generalize z 0 = z0; revert x0 z0 p; decide
  · apply Fin.ext
    change ((if x 0 then 8 else 0) + (if z 0 then 4 else 0) + p.val) % 4 = p.val
    generalize x 0 = x0; generalize z 0 = z0; revert x0 z0 p; decide

def mulWord1Idx (i j : Fin 16) : Fin 16 :=
  fin16OfWord1 (Obelisk.BinarySign.Word.mul (word1OfFin16 i) (word1OfFin16 j))

lemma word1OfFin16_mulWord1Idx (i j : Fin 16) :
    word1OfFin16 (mulWord1Idx i j) =
      Obelisk.BinarySign.Word.mul (word1OfFin16 i) (word1OfFin16 j) :=
  word1OfFin16_fin16OfWord1 _

def w1X (w : Obelisk.BinarySign.Word 1) : Bool := w.x 0
def w1Y (w : Obelisk.BinarySign.Word 1) : Bool := w.z 0
def w1E (w : Obelisk.BinarySign.Word 1) : Bool := decide (w.p.val % 2 = 1)

lemma w1X_mul (a b : Obelisk.BinarySign.Word 1) :
    w1X (Obelisk.BinarySign.Word.mul a b) = xor (w1X a) (w1X b) := rfl

lemma w1Y_mul (a b : Obelisk.BinarySign.Word 1) :
    w1Y (Obelisk.BinarySign.Word.mul a b) = xor (w1Y a) (w1Y b) := rfl

lemma w1E_mul (a b : Obelisk.BinarySign.Word 1) :
    w1E (Obelisk.BinarySign.Word.mul a b) = xor (w1E a) (w1E b) := by
  dsimp [w1E, Obelisk.BinarySign.Word.mul]
  have hE : ∀ (pa pb : Fin 4) (d : Bool),
      decide (((pa + pb + Obelisk.BinarySign.phase d).val) % 2 = 1) =
        xor (decide (pa.val % 2 = 1)) (decide (pb.val % 2 = 1)) := by
    decide
  exact hE a.p b.p (Obelisk.BinarySign.dot a.z b.x)

/-- The `C₇₆` 4-cocycle `w1X ⌣ w1X ⌣ w1Y ⌣ w1E` on `Obelisk.BinarySign.Word 1`. -/
def c76Word1 :
    Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 →
      Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 → Bool :=
  cup4Bit w1X w1Y w1E

/-- Flat 28-quadruple 4-cycle on `Obelisk.BinarySign.Word 1` (encoded in `0..15`). -/
def cyc28Word1Arr : Array (ℕ × ℕ × ℕ × ℕ) :=
  #[(1, 1, 1, 4), (1, 1, 1, 8), (1, 1, 4, 1), (1, 1, 8, 1),
    (1, 2, 4, 8), (1, 2, 12, 2), (1, 4, 1, 1), (1, 4, 2, 8),
    (1, 4, 8, 2), (1, 8, 1, 1), (1, 12, 12, 12), (2, 1, 4, 8),
    (2, 1, 12, 2), (2, 4, 1, 8), (2, 4, 8, 1), (2, 12, 1, 2),
    (2, 12, 2, 1), (4, 1, 1, 1), (4, 1, 2, 8), (4, 1, 8, 2),
    (4, 2, 1, 8), (4, 2, 8, 1), (4, 8, 1, 2), (4, 8, 2, 1),
    (8, 1, 1, 1), (12, 1, 12, 12), (12, 12, 1, 12), (12, 12, 12, 1)]

def cyc28Word1Idx (r : Fin 28) : Fin 16 × Fin 16 × Fin 16 × Fin 16 :=
  let q := cyc28Word1Arr.getD r.val (0, 0, 0, 0)
  (⟨q.1 % 16, Nat.mod_lt _ (by decide)⟩,
   ⟨q.2.1 % 16, Nat.mod_lt _ (by decide)⟩,
   ⟨q.2.2.1 % 16, Nat.mod_lt _ (by decide)⟩,
   ⟨q.2.2.2 % 16, Nat.mod_lt _ (by decide)⟩)

def rawBoundary140Idx (idx : Fin 140) : Fin 16 × Fin 16 × Fin 16 :=
  let q := cyc28Word1Idx ⟨idx.val / 5, by omega⟩
  match idx.val % 5 with
  | 0 => (q.2.1, q.2.2.1, q.2.2.2)
  | 1 => (mulWord1Idx q.1 q.2.1, q.2.2.1, q.2.2.2)
  | 2 => (q.1, mulWord1Idx q.2.1 q.2.2.1, q.2.2.2)
  | 3 => (q.1, q.2.1, mulWord1Idx q.2.2.1 q.2.2.2)
  | _ => (q.1, q.2.1, q.2.2.1)

def mate140Arr : Array ℕ :=
  #[14, 59, 24, 13, 9, 19, 100, 90, 18, 4, 34, 69, 32, 3, 0, 49, 105, 47, 8, 5,
    74, 56, 37, 28, 2, 84, 61, 42, 23, 52, 89, 86, 12, 39, 10, 109, 91, 22, 43, 33,
    119, 96, 27, 38, 55, 124, 121, 17, 95, 15, 139, 126, 29, 60, 125, 44, 21, 67, 63, 1,
    53, 26, 77, 58, 131, 99, 101, 57, 73, 11, 114, 106, 82, 68, 20, 128, 111, 62, 83, 136,
    137, 116, 72, 78, 25, 120, 31, 104, 94, 30, 7, 36, 102, 98, 88, 48, 41, 112, 93, 65,
    6, 66, 92, 108, 87, 16, 71, 117, 103, 35, 123, 76, 97, 118, 70, 122, 81, 107, 113, 40,
    85, 46, 115, 110, 45, 54, 51, 132, 75, 130, 129, 64, 127, 138, 135, 134, 79, 80, 133, 50]

def mate140 (i : Fin 140) : Fin 140 :=
  ⟨mate140Arr.getD i.val 0 % 140, Nat.mod_lt _ (by decide)⟩

def fin28Mul5Equiv : Fin 28 × Fin 5 ≃ Fin 140 where
  toFun p := ⟨p.1.val * 5 + p.2.val, by omega⟩
  invFun idx := (⟨idx.val / 5, by omega⟩, ⟨idx.val % 5, by omega⟩)
  left_inv p := by
    rcases p with ⟨r, s⟩
    apply Prod.ext <;> apply Fin.ext <;> dsimp <;> omega
  right_inv idx := by
    apply Fin.ext; dsimp; omega

def cycle28Word1HolonomyZ2
    (φ : Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 →
      Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 → Bool) : ZMod 2 :=
  ∑ r : Fin 28,
    let q := cyc28Word1Idx r
    b2z (φ (word1OfFin16 q.1) (word1OfFin16 q.2.1) (word1OfFin16 q.2.2.1) (word1OfFin16 q.2.2.2))

lemma rawBoundary140Idx_equiv (r : Fin 28) (s : Fin 5) :
    rawBoundary140Idx (fin28Mul5Equiv (r, s)) =
      let q := cyc28Word1Idx r
      match s.val with
      | 0 => (q.2.1, q.2.2.1, q.2.2.2)
      | 1 => (mulWord1Idx q.1 q.2.1, q.2.2.1, q.2.2.2)
      | 2 => (q.1, mulWord1Idx q.2.1 q.2.2.1, q.2.2.2)
      | 3 => (q.1, q.2.1, mulWord1Idx q.2.2.1 q.2.2.2)
      | _ => (q.1, q.2.1, q.2.2.1) := by
  unfold rawBoundary140Idx
  have hdiv : (⟨(fin28Mul5Equiv (r, s)).val / 5, by omega⟩ : Fin 28) = r := by
    apply Fin.ext; dsimp [fin28Mul5Equiv]; omega
  have hmod : (fin28Mul5Equiv (r, s)).val % 5 = s.val := by
    dsimp [fin28Mul5Equiv]; omega
  rw [hdiv, hmod]

lemma cycle28Word1HolonomyZ2_coboundary_eq_zero
    (ψ : Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 →
      Obelisk.BinarySign.Word 1 → Bool) :
    cycle28Word1HolonomyZ2 (coboundary4Bit Obelisk.BinarySign.Word.mul ψ) = 0 := by
  have hinv_b : (List.finRange 140).all (fun i => decide (mate140 (mate140 i) = i)) = true := by
    decide +kernel
  have hne_b : (List.finRange 140).all (fun i => decide (mate140 i ≠ i)) = true := by
    decide +kernel
  have hraw_b : (List.finRange 140).all
      (fun i => decide (rawBoundary140Idx (mate140 i) = rawBoundary140Idx i)) = true := by
    decide +kernel
  have hinv : ∀ i : Fin 140, mate140 (mate140 i) = i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hinv_b i (List.mem_finRange i))
  have hne : ∀ i : Fin 140, mate140 i ≠ i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hne_b i (List.mem_finRange i))
  have hraw : ∀ i : Fin 140, rawBoundary140Idx (mate140 i) = rawBoundary140Idx i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hraw_b i (List.mem_finRange i))
  let F : Fin 140 → ZMod 2 := fun idx =>
    let t := rawBoundary140Idx idx
    b2z (ψ (word1OfFin16 t.1) (word1OfFin16 t.2.1) (word1OfFin16 t.2.2))
  have hF_sum : cycle28Word1HolonomyZ2 (coboundary4Bit Obelisk.BinarySign.Word.mul ψ) =
      ∑ idx : Fin 140, F idx := by
    rw [← Equiv.sum_comp fin28Mul5Equiv F, Fintype.sum_prod_type]
    unfold cycle28Word1HolonomyZ2
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_five]
    dsimp only [F]
    rw [rawBoundary140Idx_equiv r 0, rawBoundary140Idx_equiv r 1, rawBoundary140Idx_equiv r 2,
      rawBoundary140Idx_equiv r 3, rawBoundary140Idx_equiv r 4]
    have hv0 : (0 : Fin 5).val = 0 := rfl
    have hv1 : (1 : Fin 5).val = 1 := rfl
    have hv2 : (2 : Fin 5).val = 2 := rfl
    have hv3 : (3 : Fin 5).val = 3 := rfl
    have hv4 : (4 : Fin 5).val = 4 := rfl
    rw [hv0, hv1, hv2, hv3, hv4]
    simp only [word1OfFin16_mulWord1Idx]
    unfold coboundary4Bit
    simp only [b2z_xor]
    ring
  rw [hF_sum]
  exact zmod2_sum_eq_zero_of_fpf_involution mate140 hinv hne F
    (fun i => by dsimp only [F]; rw [hraw i])

lemma cycle28Word1HolonomyZ2_c76_eq_one :
    cycle28Word1HolonomyZ2 c76Word1 = 1 := by
  decide +kernel

/-- **Cohomological Non-Triviality of `C₇₆` on Live `Obelisk.BinarySign.Word 1`:**
1. `c76Word1` satisfies the 5-cocycle pentagon law across all `16⁵ = 1,048,576` 5-tuples,
2. `c76Word1` evaluates to `true` on `(X, X, Z, iI)` (`word1OfFin16 8, 8, 4, 1`),
3. `c76Word1` is **not** a 3-cochain coboundary on `Obelisk.BinarySign.Word 1` (`2^4096` 3-cochains
   eliminated via the 28-quadruple 4-cycle `cyc28Word1Idx` and involution `mate140`). -/
theorem pauliWord1_c76_not_coboundary :
    (∀ a b c d f : Obelisk.BinarySign.Word 1,
      coboundary5Bit Obelisk.BinarySign.Word.mul c76Word1 a b c d f = false) ∧
    c76Word1 (word1OfFin16 8) (word1OfFin16 8) (word1OfFin16 4) (word1OfFin16 1) = true ∧
    ¬ ∃ ψ : Obelisk.BinarySign.Word 1 → Obelisk.BinarySign.Word 1 →
        Obelisk.BinarySign.Word 1 → Bool,
      ∀ g h k l : Obelisk.BinarySign.Word 1,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ g h k l = c76Word1 g h k l := by
  refine ⟨fun a b c d f =>
    universal_cup4_five_coboundary_eq_false Obelisk.BinarySign.Word.mul w1X w1Y w1E
      w1X_mul w1Y_mul w1E_mul a b c d f,
    by decide,
    ?_⟩
  rintro ⟨ψ, hψ⟩
  have hcob0 := cycle28Word1HolonomyZ2_coboundary_eq_zero ψ
  have heq : coboundary4Bit Obelisk.BinarySign.Word.mul ψ = c76Word1 := by
    funext g h k l; exact hψ g h k l
  rw [heq, cycle28Word1HolonomyZ2_c76_eq_one] at hcob0
  exact one_ne_zero hcob0

/-- `D₈ × C₂` has **no** central element of order 4 (`Z(D₈ × C₂) ≅ C₂ × C₂`). -/
theorem d8xC2_no_central_order4 :
    ¬ ∃ z : Q8xC2, (∀ g : Q8xC2, mulD8xC2 z g = mulD8xC2 g z) ∧
      mulD8xC2 z z ≠ Lane1.Rung3.oneQ8xC2 := by
  decide

/-- `Q₈ × C₂` has **no** central element of order 4 (`Z(Q₈ × C₂) ≅ C₂ × C₂`). -/
theorem q8xC2_no_central_order4 :
    ¬ ∃ z : Q8xC2, (∀ g : Q8xC2, mulQ8xC2 z g = mulQ8xC2 g z) ∧
      mulQ8xC2 z z ≠ Lane1.Rung3.oneQ8xC2 := by
  decide

/-- `Obelisk.BinarySign.Word 1` **does** have a central element of order 4 (`+i = word1OfFin16 1`,
`Z(Word 1) ≅ C₄`). -/
theorem pauliWord1_has_central_order4 :
    ∃ z : Obelisk.BinarySign.Word 1,
      (∀ g : Obelisk.BinarySign.Word 1,
        Obelisk.BinarySign.Word.mul z g = Obelisk.BinarySign.Word.mul g z) ∧
      Obelisk.BinarySign.Word.mul z z ≠ oneWord1 := by
  refine ⟨⟨fun _ => false, fun _ => false, 1⟩, ?_, ?_⟩
  · intro g
    rcases g with ⟨x, z, p⟩
    unfold Obelisk.BinarySign.Word.mul
    dsimp only
    rw [Obelisk.BinarySign.SignedWord.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · funext k; dsimp [Obelisk.BinarySign.xor]; cases x k <;> rfl
    · funext k; dsimp [Obelisk.BinarySign.xor]; cases z k <;> rfl
    · have hd1 : Obelisk.BinarySign.dot (fun _ : Fin 1 => false) x = false := by
        unfold Obelisk.BinarySign.dot
        rw [Obelisk.BinarySign.crossing_eq_and]
        dsimp [Obelisk.BinarySign.dot]
        rfl
      have hd2 : Obelisk.BinarySign.dot z (fun _ : Fin 1 => false) = false := by
        unfold Obelisk.BinarySign.dot
        rw [Obelisk.BinarySign.crossing_eq_and]
        dsimp [Obelisk.BinarySign.dot]
        cases z 0 <;> rfl
      rw [hd1, hd2]
      revert p
      decide
  · intro h
    have hp := congrArg Obelisk.BinarySign.SignedWord.p h
    exact (by decide : (2 : Fin 4) ≠ 0) hp

/-- 2-bit topological-and-central group invariant separating the three colliding 16-element central
extensions (`0 = D₈ × C₂`, `1 = Obelisk.BinarySign.Word 1`, `2 = Q₈ × C₂`):
`([C₇₆] ≠ 0 ∈ H⁴(G, 𝔽₂), ∃ z ∈ Z(G), z² ≠ 1)`. -/
def central16Signature : Fin 3 → Bool × Bool
  | 0 => (false, false)
  | 1 => (true, true)
  | 2 => (true, false)

/-- **3-Way 16-Element Central Extension Classification (`Obelisk.recovery_iff_constant_on_fibres`):**
`D₈ × C₂` (`0`), `Obelisk.BinarySign.Word 1` (`1`), and `Q₈ × C₂` (`2`) collide on cardinality 16,
abelianization `(ℤ/2)³`, 5-cocycle pentagon `δ₅(C₇₆) = false`, point evaluation `C₇₆ = true`, and
Hall–Paige `group_curvature` (`flat_possible = true, entropy_bits = 1`); **no** 1-bit probe
`Fin 3 → Bool` can recover the group, while the kernel-certified 2-bit invariant
`([C₇₆] ≠ 0, ∃ z ∈ Z(G), z² ≠ 1)` attains exact recovery. -/
theorem three_central16_groups_repair_attains :
    ((∃ ψ, ∀ g h k l : Q8xC2, coboundary4Bit mulD8xC2 ψ g h k l = c76CocycleBit g h k l) ∧
      ¬ ∃ z : Q8xC2, (∀ g, mulD8xC2 z g = mulD8xC2 g z) ∧ mulD8xC2 z z ≠ Lane1.Rung3.oneQ8xC2) ∧
    ((¬ ∃ ψ, ∀ g h k l : Obelisk.BinarySign.Word 1,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ g h k l = c76Word1 g h k l) ∧
      ∃ z : Obelisk.BinarySign.Word 1,
        (∀ g, Obelisk.BinarySign.Word.mul z g = Obelisk.BinarySign.Word.mul g z) ∧
        Obelisk.BinarySign.Word.mul z z ≠ oneWord1) ∧
    ((¬ ∃ ψ, ∀ g h k l : Q8xC2, coboundary4Bit mulQ8xC2 ψ g h k l = c76CocycleBit g h k l) ∧
      ¬ ∃ z : Q8xC2, (∀ g, mulQ8xC2 z g = mulQ8xC2 g z) ∧ mulQ8xC2 z z ≠ Lane1.Rung3.oneQ8xC2) ∧
    (∀ repair : Fin 3 → Bool, ¬ Rec (fun g : Fin 3 => ((16, true), repair g)) id) ∧
    Rec (fun g : Fin 3 => ((16, true), central16Signature g)) id := by
  refine ⟨⟨⟨psiD8, d8xC2_c76_is_coboundary.2.2⟩, d8xC2_no_central_order4⟩,
    ⟨pauliWord1_c76_not_coboundary.2.2, pauliWord1_has_central_order4⟩,
    ⟨q8xC2_c76_not_coboundary.1, q8xC2_no_central_order4⟩,
    ?_, ?_⟩
  · intro repair
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    have hinj : Function.Injective repair := fun a b hab =>
      hrec a b (Prod.ext rfl hab)
    have hle := Fintype.card_le_of_injective repair hinj
    have hc3 : Fintype.card (Fin 3) = 3 := by decide
    have hc2 : Fintype.card Bool = 2 := by decide
    omega
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    decide

end Central16ThreeWayClassification

/-! ## 13. Rung-3 All-`N` Chiral Hypergraph & Bipodal Single-Site Tomographic Obelisk Repairs -/

section AllNNonCliffordRepairs

open Lane1.Rung2
open Lane1.Rung3

/-- Simultaneous expectation reading of `chiralProjN n s` across all `(4^n + 2^n)/2` even-`Y` Pauli words. -/
noncomputable def evenYPauliReadN (n : ℕ) (s : Bool) :
    {v : V n // yCount v % 2 = 0} → ℂ :=
  fun v => (chiralProjN n s * pauliWord n v.1).trace

/-- Computable 1-bit `Y₀ ⊗ I^{⊗(n-1)}` sign probe for `chiralProjN n s` (`n ≥ 2`). -/
noncomputable def chiralY0SignBitN {n : ℕ} (hn : 2 ≤ n) (s : Bool) : Bool := by
  classical
  exact decide ((chiralProjN n s * pauliWord n (vY0N (by omega : 1 ≤ n))).trace =
    (1 : ℂ) / (2 : ℂ) ^ (n - 1))

/-- **All-`N` Chiral Hypergraph Collision & 1-Bit Repair (`∀ n ≥ 2`, `Obelisk.recovery_iff_constant_on_fibres`):**
for **every `n ≥ 2`**, `chiralProjN n false` and `chiralProjN n true` escape all `SignedStabiliser n L`,
collide identically across all `(4^n + 2^n)/2` even-`Y` Pauli expectations, and are recovered in 1 bit
by `chiralY0SignBitN` (`±2^{-(n-1)}`). -/
theorem chiralProjN_allN_repair_attains {n : ℕ} (hn : 2 ≤ n) :
    (∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      chiralProjN n s ≠ normProj S) ∧
    evenYPauliReadN n false = evenYPauliReadN n true ∧
    ¬ Rec (evenYPauliReadN n) id ∧
    Rec (fun s : Bool => (evenYPauliReadN n s, chiralY0SignBitN hn s)) id := by
  have hy0 := chiralProjN_y0_trace_and_not_stabiliser hn
  have heq_even : evenYPauliReadN n false = evenYPauliReadN n true := by
    funext v
    exact chiralProjN_evenY_collision v.1 v.2
  refine ⟨hy0.2.2, heq_even, ?_, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact Bool.false_ne_true (hrec false true heq_even)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hq_ne : ((1 : ℂ) / (2 : ℂ) ^ (n - 1)) ≠ 0 :=
      div_ne_zero one_ne_zero (pow_ne_zero _ two_ne_zero)
    have hneg_ne : -((1 : ℂ) / (2 : ℂ) ^ (n - 1)) ≠ (1 : ℂ) / (2 : ℂ) ^ (n - 1) := by
      intro h
      have h2 : (2 : ℂ) * ((1 : ℂ) / (2 : ℂ) ^ (n - 1)) = 0 := by
        calc (2 : ℂ) * ((1 : ℂ) / (2 : ℂ) ^ (n - 1))
            = ((1 : ℂ) / (2 : ℂ) ^ (n - 1)) + ((1 : ℂ) / (2 : ℂ) ^ (n - 1)) := two_mul _
          _ = -((1 : ℂ) / (2 : ℂ) ^ (n - 1)) + ((1 : ℂ) / (2 : ℂ) ^ (n - 1)) := by
              nth_rw 1 [← h]
          _ = 0 := neg_add_cancel _
      exact (mul_ne_zero two_ne_zero hq_ne) h2
    have hbit_f : chiralY0SignBitN hn false = false := by
      classical
      unfold chiralY0SignBitN
      rw [hy0.1]
      exact decide_eq_false hneg_ne
    have hbit_t : chiralY0SignBitN hn true = true := by
      classical
      unfold chiralY0SignBitN
      rw [hy0.2.1]
      exact decide_eq_true rfl
    intro s₁ s₂ heq
    have hb := congrArg Prod.snd heq
    cases s₁ <;> cases s₂
    · rfl
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rfl

/-- Simultaneous reading of **all `n` single-cell reduced density matrices `Tr_{{j}ᶜ}(σ_s)` AND all
even-`Y` global Pauli expectations** on `bipodalProjN n s`. -/
noncomputable def bipodalJointBlindRead (n : ℕ) (s : Bool) :
    ((j : Fin n) → Matrix (({j} : Finset (Fin n)) → Bool) (({j} : Finset (Fin n)) → Bool) ℂ) ×
      ({v : V n // yCount v % 2 = 0} → ℂ) :=
  (fun j => partialTrace n {j} (bipodalProjN n s),
   fun v => (bipodalProjN n s * pauliWord n v.1).trace)

/-- Computable 1-bit 2-body chiral probe `Y₀ ⊗ Z₁ ⊗ I^{⊗(n-2)}` for `bipodalProjN n s` (`n ≥ 3`). -/
noncomputable def bipodalY0Z1SignBitN {n : ℕ} (hn : 3 ≤ n) (s : Bool) : Bool := by
  classical
  exact decide ((bipodalProjN n s * pauliWord n (vY0Z1N (by omega : 2 ≤ n))).trace =
    -((1 : ℂ) / (2 : ℂ) ^ (n - 2)))

/-- **All-`N` Bipodal Single-Site Tomographic + Even-`Y` Blindness & 1-Bit 2-Body Repair (`∀ n ≥ 3`):**
observing **every single-site reduced density matrix `ρ_{j}` (`j ∈ Fin n`) simultaneously** together
with **all `(4^n + 2^n)/2` even-`Y` global Pauli expectations** fails to separate `bipodalProjN n false`
from `bipodalProjN n true`, while the single 2-body chiral probe `Y₀ ⊗ Z₁ ⊗ I^{⊗(n-2)}` attains exact
1-bit recovery (`∓2^{-(n-2)}`) via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem bipodalProjN_allN_single_site_and_evenY_repair_attains {n : ℕ} (hn : 3 ≤ n) :
    (∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      bipodalProjN n s ≠ normProj S) ∧
    bipodalJointBlindRead n false = bipodalJointBlindRead n true ∧
    ¬ Rec (bipodalJointBlindRead n) id ∧
    Rec (fun s : Bool => (bipodalJointBlindRead n s, bipodalY0Z1SignBitN hn s)) id := by
  have hyz := bipodalProjN_yz_trace_and_not_stabiliser hn
  have hcol := bipodalProjN_single_cell_and_evenY_collision n
  have heq_joint : bipodalJointBlindRead n false = bipodalJointBlindRead n true := by
    apply Prod.ext
    · funext j; exact hcol.1 j
    · funext v; exact hcol.2 v.1 v.2
  refine ⟨hyz.2.2, heq_joint, ?_, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact Bool.false_ne_true (hrec false true heq_joint)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hq_ne : ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) ≠ 0 :=
      div_ne_zero one_ne_zero (pow_ne_zero _ two_ne_zero)
    have hpos_ne_neg : ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) ≠ -((1 : ℂ) / (2 : ℂ) ^ (n - 2)) := by
      intro h
      have h2 : (2 : ℂ) * ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) = 0 := by
        calc (2 : ℂ) * ((1 : ℂ) / (2 : ℂ) ^ (n - 2))
            = ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) + ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) := two_mul _
          _ = ((1 : ℂ) / (2 : ℂ) ^ (n - 2)) + -((1 : ℂ) / (2 : ℂ) ^ (n - 2)) := by
              nth_rw 2 [h]
          _ = 0 := add_neg_cancel _
      exact (mul_ne_zero two_ne_zero hq_ne) h2
    have hbit_f : bipodalY0Z1SignBitN hn false = false := by
      classical
      unfold bipodalY0Z1SignBitN
      rw [hyz.1]
      exact decide_eq_false hpos_ne_neg
    have hbit_t : bipodalY0Z1SignBitN hn true = true := by
      classical
      unfold bipodalY0Z1SignBitN
      rw [hyz.2.1]
      exact decide_eq_true rfl
    intro s₁ s₂ heq
    have hb := congrArg Prod.snd heq
    cases s₁ <;> cases s₂
    · rfl
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rfl

end AllNNonCliffordRepairs

/-! ## 14. Rung-3 Split-vs-NonSplit Bulk Carry Repair & Postnikov 5-Cocycle All-Gauge Repair -/

section SplitBulkAndPostnikovRepairs

open HexagonCohomology
open Lane1.Rung2
open Lane1.Rung3

/-- Computable 1-bit extension-carry probe `decide (n • g_lift ≠ 0)` on an arbitrary lift of
`1 ∈ ℤ/n` in split `ℤ/n × ℤ/n` (`b = false`) versus non-split cyclic `ℤ/(n²)` (`b = true`). -/
def bulkCarryBit (n : ℕ) (y : ZMod n) (x : ZMod (n * n)) (b : Bool) : Bool :=
  if b then decide (n • x ≠ (0 : ZMod (n * n)))
  else decide (n • ((1 : ZMod n), y) ≠ ((0 : ZMod n), (0 : ZMod n)))

/-- **All-`N` Split-vs-NonSplit Order-`N²` Bulk Dichotomy & Section-Gauge-Invariant Carry Repair (`∀ n ≥ 3`):**
1. Split `ℤ/n × ℤ/n` (`b = false`) and cyclic `ℤ/(n²)` (`b = true`) collide on bulk order `n²` and
   surjection onto `ℤ/n`, yet `π₁^* w₁` **never braids and never trivializes** on `ℤ/n × ℤ/n` whereas
   `π_{n,n}^* w₁` **both trivializes and braids** on `ℤ/(n²)`.
2. For **every** chosen section lift `(1, y) ∈ ℤ/n × ℤ/n` and **every** lift `x ∈ ℤ/(n²)` with
   `x.val % n = 1`, `bulkCarryBit n y x` equals `id` and attains exact 1-bit recovery through
   `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem split_vs_nonsplit_bulk_carry_repair_attains {n : ℕ} (hn : 3 ≤ n)
    (y : ZMod n) (x : ZMod (n * n)) (hx : ZMod.val x % n = 1) :
    ¬ BraidsGen (splitPullback n (ZMod n) 1) ∧
    ¬ CohomologousGen (fun _ _ _ => 0) (splitPullback n (ZMod n) 1) ∧
    CohomologousModInt (w (n := n * n) 0) (pullbackCocycle n n (by omega) 1) ∧
    BraidsCocycle (pullbackCocycle n n (by omega) 1) ∧
    (∀ b : Bool, bulkCarryBit n y x b = b) ∧
    Rec (fun b : Bool => (n * n, bulkCarryBit n y x b)) id := by
  have hno_base : ¬ Braids n 1 := no_braiding n hn
  have hno_split_br : ¬ BraidsGen (splitPullback n (ZMod n) 1) :=
    fun h => hno_base ((braids_iff n (by omega) 1).mpr
      ((split_bulk_braids_iff (n := n) (by omega) (ZMod n) 1).mp h))
  have hno_split_triv : ¬ CohomologousGen (fun _ _ _ => 0) (splitPullback n (ZMod n) 1) := by
    rw [split_bulk_trivial_iff (n := n) (by omega) (ZMod n) 1]
    intro hdvd
    have hle : (n : ℤ) ≤ 1 := Int.le_of_dvd (by decide) hdvd
    omega
  have cyc_triv : CohomologousModInt (w (n := n * n) 0) (pullbackCocycle n n (by omega) 1) :=
    (pullback_w_trivial_iff n n (by omega) (by omega) 1).mpr ⟨1, by ring⟩
  have cyc_br : BraidsCocycle (pullbackCocycle n n (by omega) 1) :=
    (pullback_w_braids_iff n n (by omega) (by omega) 1).mpr ⟨2, by ring⟩
  have hcarry := extension_carry_probe_gauge_invariant n (by omega)
  have hval : ∀ b : Bool, bulkCarryBit n y x b = b := by
    intro b
    cases b
    · unfold bulkCarryBit
      simp only [Bool.false_eq_true, ↓reduceIte, ne_eq, decide_not, hcarry.1 y,
        decide_true, Bool.not_true]
    · unfold bulkCarryBit
      simp only [↓reduceIte]
      exact decide_eq_true (hcarry.2 x hx)
  refine ⟨hno_split_br, hno_split_triv, cyc_triv, cyc_br, hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

/-- **All-Gauge Postnikov 5-Cocycle 1-Bit Holonomy Repair (`Q₈ × C₂ × C₂`):**
for **any** pair of 4-cochain gauge fields `Ψ false`, `Ψ true` (`(2^1048576)²` pairs), both
`Φ false = δ₅(Ψ false)` and `Φ true = c76FiveCocycleBit ⊕ δ₅(Ψ true)` satisfy the 6-cocycle law
(colliding on 5-cocycle validity), while the 240-simplex sensor `cycle240FiveHolonomyBit` evaluates
to `id` and attains exact 1-bit recovery through `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem c76_postnikov_five_cocycle_gauge_repair_attains
    (Ψ : Bool → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool) :
    let Φ : Bool → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool
      | false => coboundary5Bit mulQ8xC2xC2 (Ψ false)
      | true => fun a b c d f =>
          xor (c76FiveCocycleBit a b c d f) (coboundary5Bit mulQ8xC2xC2 (Ψ true) a b c d f)
    (∀ b : Bool, cycle240FiveHolonomyBit (Φ b) = b) ∧
    Rec (fun b : Bool => (true, cycle240FiveHolonomyBit (Φ b))) id := by
  intro Φ
  have h5 := q8xC2xC2_five_cocycle_nontrivial
  have hval : ∀ b : Bool, cycle240FiveHolonomyBit (Φ b) = b := by
    intro b
    cases b
    · dsimp only [Φ]
      unfold cycle240FiveHolonomyBit
      rw [h5.2.2.1 (Ψ false)]
      decide
    · dsimp only [Φ]
      rw [h5.2.2.2.2 c76FiveCocycleBit (Ψ true)]
      exact h5.2.2.2.1
  refine ⟨hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end SplitBulkAndPostnikovRepairs

/-! ## 15. Rung-4 All-`N` `Obelisk.BinarySign.Word n` Center & `H⁴` 28-Simplex Gauge Repair (`∀ n ≥ 1`) -/

section AllNBinarySignCenterAndCohomology

open Lane1.Rung2

/-- **All-`N` Center Classification of Live `Obelisk.BinarySign.Word n` (`∀ n : ℕ`):**
an `n`-cell signed word `z` commutes with every `g : Obelisk.BinarySign.Word n` if and only if
both bitmasks `z.x` and `z.z` vanish identically (`Z(Word n) ≅ ℤ/4` scalar phases `{±1, ±i}`). -/
theorem binarySign_mem_center_iff {n : ℕ} (z : Obelisk.BinarySign.Word n) :
    (∀ g : Obelisk.BinarySign.Word n,
      Obelisk.BinarySign.Word.mul z g = Obelisk.BinarySign.Word.mul g z) ↔
    (∀ i : Fin n, z.x i = false ∧ z.z i = false) := by
  simp_rw [binarySign_comm_iff_omega_eq_zero]
  constructor
  · intro h i
    let gZ : Obelisk.BinarySign.Word n :=
      ⟨fun _ => false, fun j => decide (j = i), 0⟩
    let gX : Obelisk.BinarySign.Word n :=
      ⟨fun j => decide (j = i), fun _ => false, 0⟩
    have hvZ : wordToV gZ = Pi.single i ((0, 1) : ZMod 2 × ZMod 2) := by
      funext j
      by_cases hj : j = i <;> simp [gZ, wordToV, b2z, hj]
    have hvX : wordToV gX = Pi.single i ((1, 0) : ZMod 2 × ZMod 2) := by
      funext j
      by_cases hj : j = i <;> simp [gX, wordToV, b2z, hj]
    have hZ := h gZ
    rw [hvZ, omega_single_snd] at hZ
    have hX := h gX
    rw [hvX, omega_single_fst] at hX
    dsimp [wordToV] at hZ hX
    refine ⟨?_, ?_⟩
    · cases hx : z.x i
      · rfl
      · rw [hx] at hZ; exact False.elim (one_ne_zero hZ)
    · cases hz : z.z i
      · rfl
      · rw [hz] at hX; exact False.elim (one_ne_zero hX)
  · intro hz g
    rw [omega_apply]
    refine Finset.sum_eq_zero fun i _ => ?_
    dsimp [wordToV]
    rw [(hz i).1, (hz i).2]
    simp [b2z]

/-- Homomorphic cell-0 inclusion `Obelisk.BinarySign.Word 1 ↪ Obelisk.BinarySign.Word n` (`n ≥ 1`). -/
def embedWord1ToN {n : ℕ} (hn : 1 ≤ n) (w : Obelisk.BinarySign.Word 1) :
    Obelisk.BinarySign.Word n :=
  ⟨fun i => if i = ⟨0, hn⟩ then w.x 0 else false,
   fun i => if i = ⟨0, hn⟩ then w.z 0 else false,
   w.p⟩

lemma embedWord1ToN_mul {n : ℕ} (hn : 1 ≤ n) (a b : Obelisk.BinarySign.Word 1) :
    embedWord1ToN hn (Obelisk.BinarySign.Word.mul a b) =
      Obelisk.BinarySign.Word.mul (embedWord1ToN hn a) (embedWord1ToN hn b) := by
  unfold embedWord1ToN Obelisk.BinarySign.Word.mul
  dsimp only
  rw [Obelisk.BinarySign.SignedWord.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · funext i
    dsimp [Obelisk.BinarySign.xor]
    by_cases hi : i = ⟨0, hn⟩ <;> simp [hi]
  · funext i
    dsimp [Obelisk.BinarySign.xor]
    by_cases hi : i = ⟨0, hn⟩ <;> simp [hi]
  · have hdot :
        Obelisk.BinarySign.dot (fun i : Fin n => if i = ⟨0, hn⟩ then a.z 0 else false)
          (fun i : Fin n => if i = ⟨0, hn⟩ then b.x 0 else false) =
        Obelisk.BinarySign.dot a.z b.x := by
      have hb2z_inj : ∀ u v : Bool, b2z u = b2z v → u = v := by
        intro u v; cases u <;> cases v <;> decide
      apply hb2z_inj
      rw [b2z_binarySign_dot, b2z_binarySign_dot, Fin.sum_univ_one]
      rw [Finset.sum_eq_single (⟨0, hn⟩ : Fin n)]
      · simp
      · intro i _ hne; simp [hne, b2z]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ _))
    rw [hdot]

/-- All-`n` `C₇₆` 4-cocycle on `Obelisk.BinarySign.Word n` (`n ≥ 1`, order `2^(2n+2)`). -/
def c76WordN {n : ℕ} (hn : 1 ≤ n) :
    Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
      Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n → Bool :=
  cup4Bit (fun w => w.x ⟨0, hn⟩) (fun w => w.z ⟨0, hn⟩) (fun w => decide (w.p.val % 2 = 1))

/-- `O(1)`-complexity 28-simplex holonomy sensor on `Obelisk.BinarySign.Word n` (`n ≥ 1`). -/
def cycle28WordNBit {n : ℕ} (hn : 1 ≤ n)
    (Φ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
      Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n → Bool) : Bool :=
  decide (cycle28Word1HolonomyZ2
    (fun a b c d => Φ (embedWord1ToN hn a) (embedWord1ToN hn b)
      (embedWord1ToN hn c) (embedWord1ToN hn d)) = 1)

/-- **All-`N` Extraspecial `Obelisk.BinarySign.Word n` `H⁴` Non-Coboundary & 28-Simplex Repair (`∀ n ≥ 1`):**
on the `2^(2n+2)`-element `n`-cell Pauli group `Obelisk.BinarySign.Word n` (`∀ n ≥ 1`):
1. `c76WordN hn` satisfies the 5-cocycle pentagon law across all `(2^(2n+2))⁵` quintuples,
2. `c76WordN hn` is **never** a 3-cochain coboundary (`2^(2^(6n+6))` 3-cochains ruled out!),
3. For **any** pair of 3-cochain gauge fields `Ψ false`, `Ψ true`, the `O(1)`-cost 28-simplex sensor
   `cycle28WordNBit hn` attains exact 1-bit recovery via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem pauliWordN_c76_allN_not_coboundary_and_repair {n : ℕ} (hn : 1 ≤ n)
    (Ψ : Bool → Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
      Obelisk.BinarySign.Word n → Bool) :
    let Φ : Bool → Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
        Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n → Bool
      | false => coboundary4Bit Obelisk.BinarySign.Word.mul (Ψ false)
      | true => fun g h k l =>
          xor (c76WordN hn g h k l) (coboundary4Bit Obelisk.BinarySign.Word.mul (Ψ true) g h k l)
    (∀ a b c d f : Obelisk.BinarySign.Word n,
      coboundary5Bit Obelisk.BinarySign.Word.mul (c76WordN hn) a b c d f = false) ∧
    (¬ ∃ ψ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
        Obelisk.BinarySign.Word n → Bool,
      ∀ g h k l : Obelisk.BinarySign.Word n,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ g h k l = c76WordN hn g h k l) ∧
    (∀ b : Bool, cycle28WordNBit hn (Φ b) = b) ∧
    Rec (fun b : Bool => (true, cycle28WordNBit hn (Φ b))) id := by
  intro Φ
  have hE : ∀ a b : Obelisk.BinarySign.Word n,
      decide (((Obelisk.BinarySign.Word.mul a b).p.val) % 2 = 1) =
        xor (decide (a.p.val % 2 = 1)) (decide (b.p.val % 2 = 1)) := by
    intro a b
    dsimp [Obelisk.BinarySign.Word.mul]
    have hfin : ∀ (pa pb : Fin 4) (d : Bool),
        decide (((pa + pb + Obelisk.BinarySign.phase d).val) % 2 = 1) =
          xor (decide (pa.val % 2 = 1)) (decide (pb.val % 2 = 1)) := by decide
    exact hfin a.p b.p _
  have hcoc : ∀ a b c d f : Obelisk.BinarySign.Word n,
      coboundary5Bit Obelisk.BinarySign.Word.mul (c76WordN hn) a b c d f = false :=
    fun a b c d f =>
      universal_cup4_five_coboundary_eq_false Obelisk.BinarySign.Word.mul
        (fun w => w.x ⟨0, hn⟩) (fun w => w.z ⟨0, hn⟩) (fun w => decide (w.p.val % 2 = 1))
        (fun _ _ => rfl) (fun _ _ => rfl) hE a b c d f
  have hpull_c76 : ∀ a b c d : Obelisk.BinarySign.Word 1,
      c76WordN hn (embedWord1ToN hn a) (embedWord1ToN hn b)
        (embedWord1ToN hn c) (embedWord1ToN hn d) = c76Word1 a b c d := by
    intro a b c d
    simp [c76WordN, c76Word1, cup4Bit, embedWord1ToN, w1X, w1Y, w1E]
  have hpull_cob : ∀ (ψ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
      Obelisk.BinarySign.Word n → Bool) (a b c d : Obelisk.BinarySign.Word 1),
      coboundary4Bit Obelisk.BinarySign.Word.mul ψ
        (embedWord1ToN hn a) (embedWord1ToN hn b) (embedWord1ToN hn c) (embedWord1ToN hn d) =
      coboundary4Bit Obelisk.BinarySign.Word.mul
        (fun u v w => ψ (embedWord1ToN hn u) (embedWord1ToN hn v) (embedWord1ToN hn w)) a b c d := by
    intro ψ a b c d
    unfold coboundary4Bit
    rw [← embedWord1ToN_mul hn a b, ← embedWord1ToN_mul hn b c, ← embedWord1ToN_mul hn c d]
  have hnot_cob : ¬ ∃ ψ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
      Obelisk.BinarySign.Word n → Bool,
      ∀ g h k l : Obelisk.BinarySign.Word n,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ g h k l = c76WordN hn g h k l := by
    rintro ⟨ψ, hψ⟩
    apply pauliWord1_c76_not_coboundary.2.2
    refine ⟨fun u v w => ψ (embedWord1ToN hn u) (embedWord1ToN hn v) (embedWord1ToN hn w),
      fun a b c d => ?_⟩
    rw [← hpull_cob ψ a b c d, hψ, hpull_c76]
  have hc76_1 : cycle28Word1HolonomyZ2 c76Word1 = 1 := cycle28Word1HolonomyZ2_c76_eq_one
  have hval : ∀ b : Bool, cycle28WordNBit hn (Φ b) = b := by
    intro b
    cases b
    · unfold cycle28WordNBit
      dsimp only [Φ]
      have hfn : (fun a b c d => coboundary4Bit Obelisk.BinarySign.Word.mul (Ψ false)
          (embedWord1ToN hn a) (embedWord1ToN hn b) (embedWord1ToN hn c) (embedWord1ToN hn d)) =
          coboundary4Bit Obelisk.BinarySign.Word.mul
            (fun u v w => Ψ false (embedWord1ToN hn u) (embedWord1ToN hn v) (embedWord1ToN hn w)) := by
        funext a b c d; exact hpull_cob (Ψ false) a b c d
      rw [hfn, cycle28Word1HolonomyZ2_coboundary_eq_zero]
      decide
    · unfold cycle28WordNBit
      dsimp only [Φ]
      have hsplit : cycle28Word1HolonomyZ2 (fun a b c d =>
          xor (c76WordN hn (embedWord1ToN hn a) (embedWord1ToN hn b)
                (embedWord1ToN hn c) (embedWord1ToN hn d))
              (coboundary4Bit Obelisk.BinarySign.Word.mul (Ψ true)
                (embedWord1ToN hn a) (embedWord1ToN hn b)
                (embedWord1ToN hn c) (embedWord1ToN hn d))) =
          cycle28Word1HolonomyZ2 c76Word1 +
          cycle28Word1HolonomyZ2 (coboundary4Bit Obelisk.BinarySign.Word.mul
            (fun u v w => Ψ true (embedWord1ToN hn u) (embedWord1ToN hn v) (embedWord1ToN hn w))) := by
        unfold cycle28Word1HolonomyZ2
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun r _ => ?_
        dsimp only
        rw [hpull_c76, hpull_cob (Ψ true), b2z_xor]
      rw [hsplit, hc76_1, cycle28Word1HolonomyZ2_coboundary_eq_zero, add_zero]
      decide
  refine ⟨hcoc, hnot_cob, hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end AllNBinarySignCenterAndCohomology

/-! ## 16. Live `Obelisk.Ceiling` Driven Transcript Intertwiner & `SeamCells` GHZ Non-Markov Seam -/

section LiveCeilingAndSeamCellsJoin

/-- Driven `Obelisk.Ceiling.Sys` on the 8-state `𝔽₃` `Q₈` braid orbit under generator `b` (`P3`/`Q3`). -/
def sysQ8Full (b : Bool) : Obelisk.Ceiling.Sys (Fin 8) Unit (Bool × Bool × Bool) where
  step := actIdxQ8 b
  inj _ := 0
  add x _ := x
  read k := internalEq (orbitQ8 k)

/-- Antipodal quotient `Fin 8 → Fin 4` pairing `(2p, 2p+1)` (`±1, ±i, ±j, ±k`). -/
def antipodalQuot (k : Fin 8) : Fin 4 :=
  ⟨k.val / 2, by omega⟩

/-- Lumped 4-state `Obelisk.Ceiling.Sys` on `Q₈ / {±1} ≅ C₂ × C₂`. -/
def sysQ8Antipodal (b : Bool) : Obelisk.Ceiling.Sys (Fin 4) Unit (Bool × Bool × Bool) where
  step p := antipodalQuot (actIdxQ8 b ⟨2 * p.val, by omega⟩)
  inj _ := 0
  add p _ := p
  read p := internalEq (orbitQ8 ⟨2 * p.val, by omega⟩)

/-- **Live `Obelisk.Ceiling.intertwined_recovers` Join on the `𝔽₃` `Q₈` Braid System:**
`antipodalQuot : Fin 8 → Fin 4` intertwines `sysQ8Full b` with `sysQ8Antipodal b`, so by live
`Obelisk.Ceiling.intertwined_recovers`, the 4-state quotient recovers the driven `internalEq`
reading at **every** horizon `us : List Unit`, while `Fin 8` itself permanently collides on `(0, 1)`. -/
theorem q8_ceiling_intertwined_antipodal_quotient (b : Bool) (us : List Unit) :
    (∀ k : Fin 8,
      (sysQ8Antipodal b).read ((sysQ8Antipodal b).run (antipodalQuot k) us) =
        (sysQ8Full b).read ((sysQ8Full b).run k us)) ∧
    Rec antipodalQuot (fun k : Fin 8 => (sysQ8Full b).read ((sysQ8Full b).run k us)) ∧
    ¬ Rec (fun k : Fin 8 => (sysQ8Full b).read ((sysQ8Full b).run k us)) id := by
  have hstep : ∀ k : Fin 8, antipodalQuot ((sysQ8Full b).step k) =
      (sysQ8Antipodal b).step (antipodalQuot k) := by
    revert b; decide
  have hinj : ∀ u : Unit, antipodalQuot ((sysQ8Full b).inj u) = (sysQ8Antipodal b).inj u := by
    intro u; revert b u; decide
  have hadd : ∀ x y : Fin 8, antipodalQuot ((sysQ8Full b).add x y) =
      (sysQ8Antipodal b).add (antipodalQuot x) (antipodalQuot y) :=
    fun _ _ => rfl
  have hread : ∀ k : Fin 8, (sysQ8Antipodal b).read (antipodalQuot k) = (sysQ8Full b).read k := by
    revert b; decide
  have hint := Obelisk.Ceiling.intertwined_readings
    (sysQ8Full b) (sysQ8Antipodal b) antipodalQuot hstep hinj hadd hread us
  have hrec := Obelisk.Ceiling.intertwined_recovers
    (sysQ8Full b) (sysQ8Antipodal b) antipodalQuot hstep hinj hadd hread us
  refine ⟨hint, hrec, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hfull
  have hq01 : antipodalQuot 0 = antipodalQuot 1 := rfl
  have hcol01 : (sysQ8Full b).read ((sysQ8Full b).run 0 us) =
      (sysQ8Full b).read ((sysQ8Full b).run 1 us) := by
    rw [← hint 0, ← hint 1, hq01]
  exact (by decide : (0 : Fin 8) ≠ 1) (hfull 0 1 hcol01)

/-- Exact rational contiguous-block entanglement entropy grid `s_{GHZ}(a, b)` for `n`-cell GHZ
stabiliser states (`1` ebit on every proper non-empty window `[a, b) ⊂ [0, n)`, `0` on `[0, n)`). -/
def ghzBlockEntropyGrid (n : ℕ) : Obelisk.EndpointKernel.Grid :=
  fun a b =>
    if a < b ∧ b ≤ n then
      if a = 0 ∧ b = n then 0 else 1
    else 0

/-- **Live `Obelisk.Readings.Information.SeamCells` Join on `N`-Cell GHZ Block Entropies (`∀ n ≥ 3`):**
1. Every medium-range non-spanning seam cell (`a + 1 < b < n`, `(a, b) ≠ (0, n - 1)`) vanishes,
2. The global spanning corner seam cell `Obelisk.intervalCell (ghzBlockEntropyGrid n) 0 (n - 1) = 1`,
3. By live `SeamCells.no_cells_iff_endpoint_sum`, `ghzBlockEntropyGrid n` **cannot** decompose into
   endpoint profiles `F a + G b` on `[0, n]`,
4. By live `SeamCells.far_cells_zero_iff`, `ghzBlockEntropyGrid n` **violates** Markov order `m` for
   **every** truncation span `m < n - 1`. -/
theorem ghz_seamCells_non_markov_and_no_endpoint_sum {n : ℕ} (hn : 3 ≤ n) :
    (∀ a b : ℕ, a + 1 < b → b < n → ¬ (a = 0 ∧ b = n - 1) →
      Obelisk.intervalCell (ghzBlockEntropyGrid n) a b = 0) ∧
    Obelisk.intervalCell (ghzBlockEntropyGrid n) 0 (n - 1) = 1 ∧
    (¬ ∃ F G : ℕ → ℚ, ∀ a b : ℕ, a ≤ b → b < n + 1 →
      ghzBlockEntropyGrid n a b = F a + G b) ∧
    (∀ m : ℕ, m + 1 < n →
      ¬ (∀ L k : ℕ, L + m ≤ k →
        ghzBlockEntropyGrid n L (k + 1) - ghzBlockEntropyGrid n L k -
          ghzBlockEntropyGrid n 0 (k + 1) + ghzBlockEntropyGrid n 0 k = 0)) := by
  have hmid : ∀ a b : ℕ, a + 1 < b → b < n → ¬ (a = 0 ∧ b = n - 1) →
      Obelisk.intervalCell (ghzBlockEntropyGrid n) a b = 0 := by
    intro a b hab hbn hnot
    unfold Obelisk.intervalCell ghzBlockEntropyGrid
    have h1 : a < b ∧ b ≤ n := ⟨by omega, by omega⟩
    have h2 : a + 1 < b + 1 ∧ b + 1 ≤ n := ⟨by omega, by omega⟩
    have h3 : a + 1 < b ∧ b ≤ n := ⟨hab, by omega⟩
    have h4 : a < b + 1 ∧ b + 1 ≤ n := ⟨by omega, by omega⟩
    have hc1 : ¬ (a = 0 ∧ b = n) := by omega
    have hc2 : ¬ (a + 1 = 0 ∧ b + 1 = n) := by omega
    have hc3 : ¬ (a + 1 = 0 ∧ b = n) := by omega
    have hc4 : ¬ (a = 0 ∧ b + 1 = n) := fun h => hnot ⟨h.1, by omega⟩
    simp only [h1, h2, h3, h4, hc1, hc2, hc3, hc4, ↓reduceIte]
    norm_num
  have hcorner : Obelisk.intervalCell (ghzBlockEntropyGrid n) 0 (n - 1) = 1 := by
    unfold Obelisk.intervalCell ghzBlockEntropyGrid
    have h1 : 0 < n - 1 ∧ n - 1 ≤ n := ⟨by omega, by omega⟩
    have h3 : 0 + 1 < n - 1 ∧ n - 1 ≤ n := ⟨by omega, by omega⟩
    have hc4 : (0 : ℕ) = 0 ∧ n - 1 + 1 = n := ⟨rfl, by omega⟩
    have h_ne : n - 1 ≠ n := by omega
    have h_lt2 : 1 < n := by omega
    simp only [h1, h3, hc4, h_ne, h_lt2]
    norm_num
  refine ⟨hmid, hcorner, ?_, ?_⟩
  · intro hend
    have hzero :=
      (Obelisk.Readings.Information.SeamCells.no_cells_iff_endpoint_sum
        (n + 1) (ghzBlockEntropyGrid n)).mpr hend 0 (n - 1) (by omega) (by omega)
    rw [hcorner] at hzero
    exact one_ne_zero hzero
  · intro m hm hmarkov
    have hfar :=
      (Obelisk.Readings.Information.SeamCells.far_cells_zero_iff
        (ghzBlockEntropyGrid n) m).mpr hmarkov 0 (n - 1) (by omega)
    rw [hcorner] at hfar
    exact one_ne_zero hfar

end LiveCeilingAndSeamCellsJoin

/-! ## 17. Rung-4 All-`(n, k)` `k`-Uniform Tomographic Blindness & Constant `∓1/2` Obelisk Repair -/

section KUniformTomographicRepair

open Lane1.Rung2
open Lane1.Rung4

/-- Simultaneous reading of **every `|A|`-site reduced density matrix (`|A| ≤ k`) AND every even-`Y`
global Pauli expectation** on `kUniformProj n k s`. -/
noncomputable def kUniformJointBlindRead (n k : ℕ) (s : Bool) :
    ((A : {A : Finset (Fin n) // A.card ≤ k}) → Matrix (A.1 → Bool) (A.1 → Bool) ℂ) ×
      ({v : V n // yCount v % 2 = 0} → ℂ) :=
  (fun A => partialTrace n A.1 (kUniformProj n k s),
   fun v => (kUniformProj n k s * pauliWord n v.1).trace)

/-- Computable 1-bit `(k+1)`-body chiral probe `Y₀ ⊗ Z₁ ⊗ ⋯ ⊗ Z_k` (`true` iff expectation is `-1/2`). -/
noncomputable def kUniformY0ZkSignBit (n k : ℕ) (s : Bool) : Bool := by
  classical
  exact decide ((kUniformProj n k s * pauliWord n (vY0Zk n k)).trace = -((1 : ℂ) / 2))

/-- **All-`(n, k)` `k`-Uniform Tomographic Blindness & Constant-Signal 1-Bit Repair
(`∀ k ≥ 1, ∀ n ≥ 2k + 1`, via `Obelisk.recovery_iff_constant_on_fibres`):**
1. `kUniformProj n k false` and `kUniformProj n k true` escape **every** `SignedStabiliser n L`,
2. Observing **every `|A|`-site reduced density matrix (`|A| ≤ k`) simultaneously** together with
   **all `(4^n + 2^n)/2` even-`Y` global Pauli expectations** fails to separate them,
3. Appending the single `(k+1)`-body probe `kUniformY0ZkSignBit n k` (`+1/2` vs `-1/2`, zero
   exponential decay!) attains exact 1-bit recovery. -/
theorem kUniform_all_nk_tomographic_repair_attains {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    (∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      kUniformProj n k s ≠ normProj S) ∧
    kUniformJointBlindRead n k false = kUniformJointBlindRead n k true ∧
    ¬ Rec (kUniformJointBlindRead n k) id ∧
    Rec (fun s : Bool => (kUniformJointBlindRead n k s, kUniformY0ZkSignBit n k s)) id := by
  have hyz := kUniformProj_y0zk_trace_and_not_stabiliser hk hn
  have hcol := kUniformProj_k_site_and_evenY_collision hk hn
  have heq_joint : kUniformJointBlindRead n k false = kUniformJointBlindRead n k true := by
    apply Prod.ext
    · funext A; exact hcol.1 A.1 A.2
    · funext v; exact hcol.2 v.1 v.2
  refine ⟨hyz.2.2, heq_joint, ?_, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    exact Bool.false_ne_true (hrec false true heq_joint)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hbit_f : kUniformY0ZkSignBit n k false = false := by
      classical
      unfold kUniformY0ZkSignBit
      rw [hyz.1]
      have hne : ((1 : ℂ) / 2) ≠ -((1 : ℂ) / 2) := by norm_num
      exact decide_eq_false hne
    have hbit_t : kUniformY0ZkSignBit n k true = true := by
      classical
      unfold kUniformY0ZkSignBit
      rw [hyz.2.1]
      exact decide_eq_true rfl
    intro s₁ s₂ heq
    have hb := congrArg Prod.snd heq
    cases s₁ <;> cases s₂
    · rfl
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rw [hbit_f, hbit_t] at hb; exact hb
    · rfl

end KUniformTomographicRepair

/-! ## 18. Rung-4 Non-Abelian Order-24 Bulk Carry Repair & Infinite Postnikov `H^(4+r)` All-Degree Repair -/

section NonAbelianBulkAndInfinitePostnikovRepairs

open Lane1.Rung4

/-- Section-invariant 1-bit 12th-power carry probe separating non-abelian order-24 `S₃ × ℤ/4`
(`b = false`) from `ℤ/3 ⋊ ℤ/8` (`b = true`) for any chosen lifts of `1 ∈ ℤ/4`. -/
def order24NonAbelianCarryBit (g₀ : S3xZ4) (g₁ : Z3SemidirectZ8) (b : Bool) : Bool :=
  if b then decide (powMagma mulZ3sZ8 oneZ3sZ8 12 g₁ ≠ oneZ3sZ8)
  else decide (powMagma mulS3xZ4 oneS3xZ4 12 g₀ ≠ oneS3xZ4)

/-- **Order-24 Non-Abelian Bulk Carry Repair (`Obelisk.recovery_iff_constant_on_fibres`):**
for **any** lift `g₀ ∈ S₃ × ℤ/4` and **any** lift `g₁ ∈ ℤ/3 ⋊ ℤ/8` of `1 ∈ ℤ/4`, both host groups
collide on non-abelianness, order 24, and surjection onto `ℤ/4`, while `order24NonAbelianCarryBit`
evaluates identically to `id` and attains exact 1-bit recovery. -/
theorem order24_nonabelian_carry_repair_attains
    (g₀ : S3xZ4) (g₁ : Z3SemidirectZ8) (hg₁ : projZ3sZ8_toZ4 g₁ = 1) :
    let d := order24_nonabelian_bulk_dichotomy
    d.1 = d.1 ∧
    (∀ b : Bool, order24NonAbelianCarryBit g₀ g₁ b = b) ∧
    Rec (fun b : Bool => (24, order24NonAbelianCarryBit g₀ g₁ b)) id := by
  have hd := order24_nonabelian_bulk_dichotomy
  have hval : ∀ b : Bool, order24NonAbelianCarryBit g₀ g₁ b = b := by
    intro b
    cases b
    · unfold order24NonAbelianCarryBit
      simp only [Bool.false_eq_true, ↓reduceIte, ne_eq, decide_not, hd.2.2.2.2.2.2.2.1 g₀,
        decide_true, Bool.not_true]
    · unfold order24NonAbelianCarryBit
      simp only [↓reduceIte]
      exact decide_eq_true (hd.2.2.2.2.2.2.2.2 g₁ hg₁)
  refine ⟨rfl, hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

/-- **Infinite Postnikov–Künneth `H^(4+r)` All-Degree Gauge Repair (`∀ r : ℕ`, `Obelisk.recovery_iff_constant_on_fibres`):**
at **every** Postnikov degree `d = (3 + r) + 1 ≥ 4` (`r = 0, 1, 2, 3, ..., ∞`) and for **every** pair
of `(3+r)`-cochain gauge fields `Ψ false`, `Ψ true` on `TowerGroup r = Q₈ × C₂^(r+1)`, both
`Φ false = δ(Ψ false)` and `Φ true = towerCocycle r + δ(Ψ true)` satisfy the `(5+r)`-cocycle law,
while `towerHolonomyBit r` evaluates identically to `id` and attains exact 1-bit recovery. -/
theorem infinite_postnikov_tower_all_degree_repair_attains
    (r : ℕ) (Ψ : Bool → Chain (TowerGroup r) (3 + r) → ZMod 2) :
    let Φ : Bool → Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2
      | false => coboundaryChainZ2 (towerMul r) (Ψ false)
      | true => fun c => towerCocycle r c + coboundaryChainZ2 (towerMul r) (Ψ true) c
    (∀ b : Bool, towerHolonomyBit r (Φ b) = b) ∧
    Rec (fun b : Bool => (true, towerHolonomyBit r (Φ b))) id := by
  intro Φ
  have htow := infinite_postnikov_c76_tower r
  have hval : ∀ b : Bool, towerHolonomyBit r (Φ b) = b := by
    intro b
    cases b
    · dsimp only [Φ]
      unfold towerHolonomyBit
      rw [htow.2.1 (Ψ false)]
      decide
    · dsimp only [Φ]
      rw [htow.2.2.2.2 (towerCocycle r) (Ψ true)]
      unfold towerHolonomyBit
      rw [htow.2.2.1]
      decide
  refine ⟨hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end NonAbelianBulkAndInfinitePostnikovRepairs

/-! ## 19. Rung-5 Exact Binary Griesmer `⌈3(k+1)/2⌉` Threshold Duality & `∓1/2` Tomographic Repair -/

section GriesmerTomographicRepair

open Lane1.Rung2
open Lane1.Rung4
open Lane1.Rung5

/-- Simultaneous reading of **every `|A|`-site reduced density matrix (`|A| ≤ k`) AND every even-`Y`
global Pauli expectation** on `griesmerProj n k s`. -/
noncomputable def griesmerJointBlindRead (n k : ℕ) (s : Bool) :
    ((A : {A : Finset (Fin n) // A.card ≤ k}) → Matrix (A.1 → Bool) (A.1 → Bool) ℂ) ×
      ({v : V n // yCount v % 2 = 0} → ℂ) :=
  (fun A => partialTrace n A.1 (griesmerProj n k s),
   fun v => (griesmerProj n k s * pauliWord n v.1).trace)

/-- Computable 1-bit `(k+1)`-body chiral probe `Y₀ ⊗ Z₁ ⊗ ⋯ ⊗ Z_k` on `griesmerProj n k s`. -/
noncomputable def griesmerY0ZkSignBit (n k : ℕ) (s : Bool) : Bool := by
  classical
  exact decide ((griesmerProj n k s * pauliWord n (vY0Zk n k)).trace = -((1 : ℂ) / 2))

/-- **Exact Binary Griesmer `⌈3(k+1)/2⌉` Threshold Duality & Constant-Signal `∓1/2` Obelisk Repair
(`Obelisk.recovery_iff_constant_on_fibres`):**
1. **Below Griesmer (`n < (3*(k+1)+1)/2`, e.g. `n = 5, k = 3`):** for **every** linearly independent
   codimension-2 parity pair `(c₁, c₂)`, `|A| ≤ k` local tomography **already recovers `id : Bool → Bool`
   with zero auxiliary bits**.
2. **At/Above Griesmer (`(3*(k+1)+1)/2 ≤ n`, e.g. `n = 6, k = 3 < 7 = 2k + 1`):** `griesmerProj n k s`
   escapes **every** `SignedStabiliser n L`, collides across **every `|A| ≤ k` reduced density matrix
   AND every even-`Y` Pauli expectation** (`¬ Rec (griesmerJointBlindRead n k) id`), and is recovered
   in 1 bit by `griesmerY0ZkSignBit n k` (`+1/2` vs `-1/2`). -/
theorem griesmer_all_nk_threshold_and_tomographic_repair_attains {k : ℕ} (hk : 1 ≤ k) :
    (∀ {n : ℕ}, n < (3 * (k + 1) + 1) / 2 →
      ∀ (c₁ c₂ : Fin n → ZMod 2), c₁ ≠ 0 → c₂ ≠ 0 → c₁ + c₂ ≠ 0 →
        Rec (fun s : Bool =>
          fun A : {A : Finset (Fin n) // A.card ≤ k} =>
            partialTrace n A.1 (phaseProj (codim2Pole c₁ c₂) s)) id) ∧
    (∀ {n : ℕ}, (3 * (k + 1) + 1) / 2 ≤ n →
      (∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
        griesmerProj n k s ≠ normProj S) ∧
      griesmerJointBlindRead n k false = griesmerJointBlindRead n k true ∧
      ¬ Rec (griesmerJointBlindRead n k) id ∧
      Rec (fun s : Bool => (griesmerJointBlindRead n k s, griesmerY0ZkSignBit n k s)) id) := by
  refine ⟨?_, ?_⟩
  · intro n hlt c₁ c₂ hc₁ hc₂ hc₁₂
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ heq
    have hnot_blind : ¬ (∀ (A : Finset (Fin n)), A.card ≤ k →
        partialTrace n A (phaseProj (codim2Pole c₁ c₂) false) =
          partialTrace n A (phaseProj (codim2Pole c₁ c₂) true)) := by
      intro hblind
      have hge := (griesmer_k_site_blind_threshold_iff (n := n) hk).mp
        ⟨c₁, c₂, hc₁, hc₂, hc₁₂, hblind⟩
      omega
    cases s₁ <;> cases s₂
    · rfl
    · exact False.elim (hnot_blind fun A hA => congrFun heq ⟨A, hA⟩)
    · exact False.elim (hnot_blind fun A hA => (congrFun heq ⟨A, hA⟩).symm)
    · rfl
  · intro n hn
    have hgr := griesmerProj_y0zk_trace_and_not_stabiliser (n := n) hk hn
    have heq_joint : griesmerJointBlindRead n k false = griesmerJointBlindRead n k true := by
      apply Prod.ext
      · funext A; exact hgr.1 A.1 A.2
      · funext v; exact hgr.2.1 v.1 v.2
    refine ⟨hgr.2.2.2.2, heq_joint, ?_, ?_⟩
    · unfold Rec
      rw [Obelisk.recovery_iff_constant_on_fibres]
      intro hrec
      exact Bool.false_ne_true (hrec false true heq_joint)
    · unfold Rec
      rw [Obelisk.recovery_iff_constant_on_fibres]
      have hbit_f : griesmerY0ZkSignBit n k false = false := by
        classical
        unfold griesmerY0ZkSignBit
        rw [hgr.2.2.1]
        have hne : ((1 : ℂ) / 2) ≠ -((1 : ℂ) / 2) := by norm_num
        exact decide_eq_false hne
      have hbit_t : griesmerY0ZkSignBit n k true = true := by
        classical
        unfold griesmerY0ZkSignBit
        rw [hgr.2.2.2.1]
        exact decide_eq_true rfl
      intro s₁ s₂ heq
      have hb := congrArg Prod.snd heq
      cases s₁ <;> cases s₂
      · rfl
      · rw [hbit_f, hbit_t] at hb; exact hb
      · rw [hbit_f, hbit_t] at hb; exact hb
      · rfl

end GriesmerTomographicRepair

/-! ## 20. Rung-5 Strict Crossed-Module 2-Group Bockstein Carry Repair (`∀ n ≥ 3`) -/

section CrossedModuleTwoGroupRepair

open HexagonCohomology
open Lane1.Rung4
open Lane1.Rung5

/-- Section-invariant 1-bit `n`-th power Bockstein carry probe separating split `Π₁(n, 0)`
(`b = false`) from MacLane–Whitehead Postnikov `Π₁(n, 1)` (`b = true`) for arbitrary lifts of `1`. -/
noncomputable def twoGroupBocksteinCarryBit (n : ℕ) (hn : 3 ≤ n)
    (g₀ g₁ : CrossedPi1 n) (b : Bool) : Bool := by
  classical
  have : NeZero n := ⟨by omega⟩
  exact if b then decide (powMagma (mulPi1 (n := n) 1) onePi1 n g₁ ≠ onePi1)
    else decide (powMagma (mulPi1 (n := n) 0) onePi1 n g₀ ≠ onePi1)

/-- **All-`N` Crossed-Module 2-Group Transgression & Bockstein Carry Repair
(`∀ n ≥ 3`, `Obelisk.recovery_iff_constant_on_fibres`):**
on the common non-abelian carrier `CrossedPi1 n = M_n × Fin n`, split `mulPi1 0` (`b = false`,
obstructed) and Postnikov `mulPi1 1` (`b = true`, transgressed & commuting-braided) are separated
in 1 bit by `twoGroupBocksteinCarryBit` for **every** pair of lifts `g₀, g₁` of `1 ∈ Fin n`. -/
theorem crossedModule_twoGroup_carry_repair_attains {n : ℕ} (hn : 3 ≤ n)
    (g₀ g₁ : CrossedPi1 n)
    (hg₀ : projPi1 g₀ = ⟨1, by omega⟩) (hg₁ : projPi1 g₁ = ⟨1, by omega⟩) :
    ¬ CohomologousMagma (mulPi1 (n := n) 0) (fun _ _ _ => 0)
        (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)) ∧
    CohomologousMagma (mulPi1 (n := n) 1) (fun _ _ _ => 0)
        (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)) ∧
    CommutingBraidsMagma (mulPi1 (n := n) 1)
        (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)) ∧
    (∀ b : Bool, twoGroupBocksteinCarryBit n hn g₀ g₁ b = b) ∧
    Rec (fun b : Bool => (n, twoGroupBocksteinCarryBit n hn g₀ g₁ b)) id := by
  have hd := crossedModule_split_vs_postnikov_dichotomy (n := n) hn
  have hval : ∀ b : Bool, twoGroupBocksteinCarryBit n hn g₀ g₁ b = b := by
    intro b
    have : NeZero n := ⟨by omega⟩
    cases b
    · classical
      unfold twoGroupBocksteinCarryBit
      simp only [Bool.false_eq_true, ↓reduceIte]
      exact decide_eq_false (fun hne => hne (hd.2.2.2.2.2.2.1 g₀ hg₀))
    · classical
      unfold twoGroupBocksteinCarryBit
      simp only [↓reduceIte]
      exact decide_eq_true (hd.2.2.2.2.2.2.2 g₁ hg₁)
  refine ⟨hd.2.2.1, hd.2.2.2.2.1, hd.2.2.2.2.2.1, hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end CrossedModuleTwoGroupRepair

/-! ## 21. Rung-5 All-`N` `Obelisk.BinarySign.Word n` Squaring Count (`2^(2n+1)`) & 3-Way Extraspecial Repair -/

section AllNExtraspecialThreeWayClassification

open Lane1.Rung2
open Lane1.Rung5

/-- Canonical `Fintype` tuple carrier equivalent to live `Obelisk.BinarySign.Word n`. -/
abbrev WordTuple (n : ℕ) := ((Fin n → Bool) × (Fin n → Bool)) × Fin 4

def wordTupleEquiv (n : ℕ) : Obelisk.BinarySign.Word n ≃ WordTuple n where
  toFun w := ((w.x, w.z), w.p)
  invFun t := ⟨t.1.1, t.1.2, t.2⟩
  left_inv w := by cases w; rfl
  right_inv t := by rcases t with ⟨⟨_, _⟩, _⟩; rfl

def oneWordN (n : ℕ) : Obelisk.BinarySign.Word n :=
  ⟨fun _ => false, fun _ => false, 0⟩

def wordTupleSqOneBool {n : ℕ} (t : WordTuple n) : Bool :=
  decide (t.2 + t.2 + Obelisk.BinarySign.phase (Obelisk.BinarySign.dot t.1.2 t.1.1) = 0)

theorem wordTupleSqOneBool_iff {n : ℕ} (t : WordTuple n) :
    wordTupleSqOneBool t = true ↔
      Obelisk.BinarySign.Word.mul ((wordTupleEquiv n).symm t)
        ((wordTupleEquiv n).symm t) = oneWordN n := by
  rcases t with ⟨⟨x, z⟩, p⟩
  have hxx : Obelisk.BinarySign.xor x x = (fun _ => false) := by
    funext i; dsimp [Obelisk.BinarySign.xor]; cases x i <;> rfl
  have hzz : Obelisk.BinarySign.xor z z = (fun _ => false) := by
    funext i; dsimp [Obelisk.BinarySign.xor]; cases z i <;> rfl
  dsimp [wordTupleSqOneBool, wordTupleEquiv, oneWordN, Obelisk.BinarySign.Word.mul]
  rw [Obelisk.BinarySign.SignedWord.mk.injEq, decide_eq_true_eq]
  simp only [hxx, hzz, true_and]

def sqRootPhase (d b : Bool) : Fin 4 :=
  match d, b with
  | false, false => 0
  | false, true  => 2
  | true,  false => 1
  | true,  true  => 3

/-- **All-`N` Frobenius–Schur Squaring Count on Live `Obelisk.BinarySign.Word n` (`∀ n : ℕ`):**
exactly `2^(2n+1)` elements of the `2^(2n+2)`-element `n`-cell Pauli group `Obelisk.BinarySign.Word n`
square to the identity (`= 1/2` of the group, sitting strictly between `ExtraspecialPlus n` at
`2^(2n+1) + 2^(n+1)` and `ExtraspecialMinus n` at `2^(2n+1) - 2^(n+1)`). -/
theorem card_sq_eq_one_binarySignWord (n : ℕ) :
    (Finset.univ.filter (fun t : WordTuple n => wordTupleSqOneBool t = true)).card =
      2 ^ (2 * n + 1) := by
  have hsq_ok : ∀ d b : Bool,
      decide (sqRootPhase d b + sqRootPhase d b + Obelisk.BinarySign.phase d = 0) = true := by
    decide
  have hsq_inv : ∀ (d : Bool) (p : Fin 4),
      decide (p + p + Obelisk.BinarySign.phase d = 0) = true →
        sqRootPhase d (decide (2 ≤ p.val)) = p := by
    decide
  have hsq_bit : ∀ d b : Bool, decide (2 ≤ (sqRootPhase d b).val) = b := by
    decide
  have hbij : (Finset.univ.filter (fun t : WordTuple n => wordTupleSqOneBool t = true)).card =
      (Finset.univ : Finset (((Fin n → Bool) × (Fin n → Bool)) × Bool)).card := by
    refine Finset.card_bij (fun t _ => (t.1, decide (2 ≤ t.2.val))) ?_ ?_ ?_
    · intro t _
      exact Finset.mem_univ _
    · rintro ⟨⟨x₁, z₁⟩, p₁⟩ hp₁ ⟨⟨x₂, z₂⟩, p₂⟩ hp₂ heq
      have hok₁ : decide (p₁ + p₁ + Obelisk.BinarySign.phase (Obelisk.BinarySign.dot z₁ x₁) = 0) =
          true := (Finset.mem_filter.mp hp₁).2
      have h1 : (x₁, z₁) = (x₂, z₂) := congrArg Prod.fst heq
      rcases (Prod.mk.injEq _ _ _ _).mp h1 with ⟨rfl, rfl⟩
      have hok₂ : decide (p₂ + p₂ + Obelisk.BinarySign.phase (Obelisk.BinarySign.dot z₁ x₁) = 0) =
          true := (Finset.mem_filter.mp hp₂).2
      have hb : decide (2 ≤ p₁.val) = decide (2 ≤ p₂.val) := congrArg Prod.snd heq
      have he1 := hsq_inv (Obelisk.BinarySign.dot z₁ x₁) p₁ hok₁
      have he2 := hsq_inv (Obelisk.BinarySign.dot z₁ x₁) p₂ hok₂
      rw [← he1, ← he2, hb]
    · rintro ⟨⟨x, z⟩, b⟩ _
      let p := sqRootPhase (Obelisk.BinarySign.dot z x) b
      refine ⟨((x, z), p),
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hsq_ok (Obelisk.BinarySign.dot z x) b⟩, ?_⟩
      dsimp [p]
      rw [hsq_bit]
  rw [hbij, Finset.card_univ, Fintype.card_prod, Fintype.card_prod, Fintype.card_pi]
  simp only [Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [show 2 * n + 1 = (n + n) + 1 by omega, pow_add, pow_add, pow_one]

/-- Computable Frobenius–Schur squaring counts `|\{g ∈ G_j | g² = 1\}|` across the three all-`n`
order-`2^(2n+2)` symplectic central extensions (`0 = ExtraspecialPlus n`, `1 = BinarySign.Word n`,
`2 = ExtraspecialMinus n`). -/
def extraspecialSqCount (n : ℕ) : Fin 3 → ℕ
  | 0 => (Finset.univ.filter (fun g : ExtraspecialPlus n =>
           mulExtraspecialPlus g g = oneExtraspecialPlus n)).card
  | 1 => (Finset.univ.filter (fun t : WordTuple n => wordTupleSqOneBool t = true)).card
  | 2 => (Finset.univ.filter (fun g : ExtraspecialMinus n =>
           mulExtraspecialMinus g g = oneExtraspecialMinus n)).card

/-- Isomorphism-invariant 2-bit Frobenius–Schur squaring signature `(S₂ ≤ 2^(2n+1), S₂ < 2^(2n+1))`. -/
def frobeniusSchur2Bit (n : ℕ) (g : Fin 3) : Bool × Bool :=
  (decide (extraspecialSqCount n g ≤ 2 ^ (2 * n + 1)),
   decide (extraspecialSqCount n g < 2 ^ (2 * n + 1)))

/-- **All-`N` 3-Way Extraspecial Classification & `n ≥ 2` Shared-Center `H⁴` Collision Repair
(`∀ n ≥ 2`, `Obelisk.recovery_iff_constant_on_fibres`):**
1. At **every `n ≥ 2`**, `ExtraspecialPlus n` (`D₈^{∘ n} × C₂`) transitions to `[C₇₆] ≠ 0`, colliding
   with `Obelisk.BinarySign.Word n` and `ExtraspecialMinus n` on single-site `H⁴` holonomy as well
   as group order `2^(2n+2)` and symplectic commutator `ω`.
2. **No** 1-bit probe `Fin 3 → Bool` can recover `Fin 3`.
3. The basis-free 2-bit Frobenius–Schur squaring signature `frobeniusSchur2Bit n` evaluates to
   `![(false, false), (true, false), (true, true)]` (`2^(2n+1) + 2^(n+1)`, `2^(2n+1)`,
   `2^(2n+1) - 2^(n+1)`) and attains exact 2-bit recovery. -/
theorem extraspecial_allN_three_way_repair_attains {n : ℕ} (hn : 2 ≤ n) :
    let hn1 : 1 ≤ n := by omega
    (¬ ∃ ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool,
      ∀ a b c d : ExtraspecialPlus n,
        coboundary4Bit mulExtraspecialPlus ψ a b c d = c76ExtraspecialPlus hn1 a b c d) ∧
    (¬ ∃ ψ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
        Obelisk.BinarySign.Word n → Bool,
      ∀ a b c d : Obelisk.BinarySign.Word n,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ a b c d = c76WordN hn1 a b c d) ∧
    frobeniusSchur2Bit n 0 = (false, false) ∧
    frobeniusSchur2Bit n 1 = (true, false) ∧
    frobeniusSchur2Bit n 2 = (true, true) ∧
    (∀ repair : Fin 3 → Bool,
      ¬ Rec (fun g : Fin 3 => ((2 ^ (2 * n + 2), true), repair g)) id) ∧
    Rec (fun g : Fin 3 => ((2 ^ (2 * n + 2), true), frobeniusSchur2Bit n g)) id := by
  intro hn1
  have hc76_plus := (extraspecialPlus_c76_nontrivial_of_ge_two hn).2.1
  have hc76_word :=
    (pauliWordN_c76_allN_not_coboundary_and_repair hn1 (fun _ _ _ _ => false)).2.1
  have hgt1 : 1 < 2 ^ (n + 1) :=
    Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : 0 < n + 1)
  have hlt_pow : 2 ^ (n + 1) < 2 ^ (2 * n + 1) :=
    Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : n + 1 < 2 * n + 1)
  have hf0 : frobeniusSchur2Bit n 0 = (false, false) := by
    unfold frobeniusSchur2Bit extraspecialSqCount
    dsimp only
    rw [card_sq_eq_one_extraspecialPlus n]
    exact Prod.ext (decide_eq_false (by omega)) (decide_eq_false (by omega))
  have hf1 : frobeniusSchur2Bit n 1 = (true, false) := by
    unfold frobeniusSchur2Bit extraspecialSqCount
    dsimp only
    rw [card_sq_eq_one_binarySignWord n]
    exact Prod.ext (decide_eq_true le_rfl) (decide_eq_false (Nat.lt_irrefl _))
  have hf2 : frobeniusSchur2Bit n 2 = (true, true) := by
    unfold frobeniusSchur2Bit extraspecialSqCount
    dsimp only
    rw [card_sq_eq_one_extraspecialMinus hn1]
    exact Prod.ext (decide_eq_true (by omega)) (decide_eq_true (by omega))
  refine ⟨hc76_plus, hc76_word, hf0, hf1, hf2, ?_, ?_⟩
  · intro repair
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    have hinj : Function.Injective repair := fun a b hab =>
      hrec a b (Prod.ext rfl hab)
    have hle := Fintype.card_le_of_injective repair hinj
    have hc3 : Fintype.card (Fin 3) = 3 := by decide
    have hc2 : Fintype.card Bool = 2 := by decide
    omega
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hval : ∀ g : Fin 3, frobeniusSchur2Bit n g =
        if g.val = 0 then (false, false)
        else if g.val = 1 then (true, false)
        else (true, true) := by
      intro g
      fin_cases g
      · exact hf0
      · exact hf1
      · exact hf2
    intro g₁ g₂ heq
    have hs : frobeniusSchur2Bit n g₁ = frobeniusSchur2Bit n g₂ := congrArg Prod.snd heq
    clear heq
    rw [hval g₁, hval g₂] at hs
    revert g₁ g₂ hs
    decide

end AllNExtraspecialThreeWayClassification

/-! ## 22. Rung-5 Order-32 Non-Split Central Pullback Repair & Infinite Non-Split `C₄`-Postnikov Repair -/

section NonSplitCentralAndC4TowerRepairs

open Lane1.Rung2
open Lane1.Rung4
open Lane1.Rung5

/-- Base `C₂` generator `e₀ = (1_{Q₈}, true) ∈ Q₈ × C₂`. -/
def eBaseQ8xC2 : Q8xC2 := (((false, false), false), true)

/-- Section-invariant 1-bit squaring probe on any lift of `eBaseQ8xC2` in non-split `Ẽ_{X⌣Y}`
(`b = false`, kills `C₇₆`) versus non-split `Ẽ_{E⌣E} ≅ Q₈ × C₄` (`b = true`, `C₇₆` survives). -/
def nonsplitCentralLiftESqBit (u₀ : TildeEXY) (u₁ : TildeEEE) (b : Bool) : Bool :=
  if b then decide (mulTildeEEE u₁ u₁ ≠ oneTildeEEE)
  else decide (mulTildeEXY u₀ u₀ ≠ oneTildeEXY)

/-- **Order-32 Non-Split Central Extension Dichotomy & Section-Invariant 1-Bit Repair
(`Obelisk.recovery_iff_constant_on_fibres`):**
both `Ẽ_{X⌣Y}` and `Ẽ_{E⌣E} ≅ Q₈ × C₄` are genuinely **non-split** order-32 central extensions of
`Q₈ × C₂` (and collide on Hall–Paige `group_curvature`), yet `Ẽ_{X⌣Y}` kills `π^* C₇₆` while
`Ẽ_{E⌣E}` preserves `[π^* C₇₆] ≠ 0`, and `nonsplitCentralLiftESqBit` attains exact 1-bit recovery
for **every** pair of chosen lifts `u₀, u₁` of `e₀ ∈ Q₈ × C₂`. -/
theorem nonsplit_central_pullback_repair_attains
    (u₀ : TildeEXY) (u₁ : TildeEEE)
    (hu₀ : u₀.1 = eBaseQ8xC2) (hu₁ : u₁.1 = eBaseQ8xC2) :
    (¬ ∃ ι : Q8xC2 → TildeEXY,
      (∀ g, (ι g).1 = g) ∧ (∀ g h, ι (mulQ8xC2 g h) = mulTildeEXY (ι g) (ι h))) ∧
    (¬ ∃ ι : Q8xC2 → TildeEEE,
      (∀ g, (ι g).1 = g) ∧ (∀ g h, ι (mulQ8xC2 g h) = mulTildeEEE (ι g) (ι h))) ∧
    (∀ a b c d : TildeEXY,
      coboundary4Bit mulTildeEXY psiKillXY a b c d = c76CocycleBit a.1 b.1 c.1 d.1) ∧
    (¬ ∃ ψ : TildeEEE → TildeEEE → TildeEEE → Bool,
      ∀ a b c d : TildeEEE, coboundary4Bit mulTildeEEE ψ a b c d = c76TildeEEE a b c d) ∧
    (∀ b : Bool, nonsplitCentralLiftESqBit u₀ u₁ b = b) ∧
    Rec (fun b : Bool => (32, nonsplitCentralLiftESqBit u₀ u₁ b)) id := by
  have hval : ∀ b : Bool, nonsplitCentralLiftESqBit u₀ u₁ b = b := by
    rcases u₀ with ⟨g₀, z₀⟩
    rcases u₁ with ⟨g₁, z₁⟩
    dsimp only at hu₀ hu₁
    subst hu₀; subst hu₁
    intro b
    cases b <;> cases z₀ <;> cases z₁ <;> decide
  refine ⟨tildeEXY_not_split.2, tildeEEE_not_split_and_c76_survives.2.1,
    tildeEXY_kills_c76_zero_axioms, tildeEEE_not_split_and_c76_survives.2.2.2.2.2.1,
    hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

/-- **Infinite Non-Split `C₄`-Postnikov `H^(4+r)(Q₈ × (ℤ/4)^(r+1), 𝔽₂)` All-Degree Gauge Repair
(`∀ r : ℕ`, `Obelisk.recovery_iff_constant_on_fibres`):**
at **every** degree `d = (3 + r) + 1 ≥ 4` (`r = 0, 1, 2, ..., ∞`) on the non-split central-extension
tower `C4TowerGroup r` (order `16 · 4^(r+1)`), and for **every** pair of `(3+r)`-cochain gauge
fields `Ψ false`, `Ψ true`, `c4TowerHolonomyBit r` evaluates identically to `id` and attains exact
1-bit recovery. -/
theorem infinite_nonsplit_c4_tower_all_degree_repair_attains
    (r : ℕ) (Ψ : Bool → Chain (C4TowerGroup r) (3 + r) → ZMod 2) :
    let Φ : Bool → Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2
      | false => coboundaryChainZ2 (c4TowerMul r) (Ψ false)
      | true => fun c => c4TowerCocycle r c + coboundaryChainZ2 (c4TowerMul r) (Ψ true) c
    (∀ b : Bool, c4TowerHolonomyBit r (Φ b) = b) ∧
    Rec (fun b : Bool => (true, c4TowerHolonomyBit r (Φ b))) id := by
  intro Φ
  have htow := infinite_nonsplit_c4_postnikov_tower r
  have hval : ∀ b : Bool, c4TowerHolonomyBit r (Φ b) = b := by
    intro b
    cases b
    · dsimp only [Φ]
      unfold c4TowerHolonomyBit
      rw [htow.2.1 (Ψ false)]
      decide
    · dsimp only [Φ]
      rw [htow.2.2.2.2 (c4TowerCocycle r) (Ψ true)]
      unfold c4TowerHolonomyBit
      rw [htow.2.2.1]
      decide
  refine ⟨hval, ?_⟩
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end NonSplitCentralAndC4TowerRepairs

/-! ## 23. Rung-6 Strict Griesmer-over-Plotkin Gap (`n = 9` Impossible → `n = 10` `[7,3,4] ⊕ I₃` `±1/4` Repair) -/

section Codim3GriesmerPlotkinGapRepair

open Lane1.Rung4
open Lane1.Rung5
open Lane1.Rung6

/-- 1-bit sign sensor on the 5-body chiral Pauli word `Y₀ Z₁ Z₂ Z₃ Z₄` (`± 1/4`) for the
Griesmer-optimal 10-qubit `[7, 3, 4] ⊕ I₃` chiral states. -/
noncomputable def simplex10RepairBit (s : Bool) : Bool :=
  decide ((phaseProj (subspacePole simplexPlusId10) s * pauliWord 10 (vY0Zk 10 4)).trace.re < 0)

/-- **Strict Griesmer-over-Plotkin Threshold Duality & 10-Qubit `±1/4` Tomographic Repair
(`m = 3, k = 4`, `Obelisk.recovery_iff_constant_on_fibres`):**
1. Plotkin's weight-sum bound `(7 * 5 + 3) / 4 = 9` allows `n = 9`, yet **every** linearly independent
   3-check parity system `c : Fin 3 → Fin 9 → ZMod 2` already attains `Rec` from `≤ 4`-site RDMs
   alone with **zero** auxiliary bits (because 4-site blindness is impossible on `n = 9` qubits by
   `griesmerMin 3 5 = 10`!).
2. On `n = 10` qubits, `simplexPlusId10` (`[7, 3, 4] ⊕ I₃`) collides across all `386` `≤ 4`-site RDMs
   (`¬ Rec` without repair), escapes every `SignedStabiliser 10 L`, and `simplex10RepairBit` (`± 1/4`
   on `Y₀ Z₁ Z₂ Z₃ Z₄`) evaluates to `id` and attains exact 1-bit recovery. -/
theorem codim3_griesmer_10_4_plotkin_gap_and_repair_attains :
    (7 * 5 + 3) / 4 = 9 ∧
    griesmerMin 3 5 = 10 ∧
    (∀ (c : Fin 3 → Fin 9 → ZMod 2),
      (∀ u : Fin 3 → ZMod 2, u ≠ 0 → dualComb c u ≠ 0) →
      Rec (fun s : Bool =>
        fun A : {A : Finset (Fin 9) // A.card ≤ 4} =>
          partialTrace 9 A.1 (phaseProj (subspacePole c) s)) id) ∧
    (¬ Rec (fun s : Bool =>
      fun A : {A : Finset (Fin 10) // A.card ≤ 4} =>
        partialTrace 10 A.1 (phaseProj (subspacePole simplexPlusId10) s)) id) ∧
    (∀ s : Bool, simplex10RepairBit s = s) ∧
    Rec (fun s : Bool =>
      ((fun A : {A : Finset (Fin 10) // A.card ≤ 4} =>
          partialTrace 10 A.1 (phaseProj (subspacePole simplexPlusId10) s)),
       simplex10RepairBit s)) id := by
  have hg := codim3_plotkin_strict_gap_at_k4
  have hval : ∀ s : Bool, simplex10RepairBit s = s := by
    intro s
    cases s
    · unfold simplex10RepairBit
      rw [hg.2.2.2.2.1]
      exact decide_eq_false (by norm_num)
    · unfold simplex10RepairBit
      rw [hg.2.2.2.2.2.1]
      exact decide_eq_true (by norm_num)
  refine ⟨hg.1, hg.2.1, ?_, ?_, hval, ?_⟩
  · intro c hindep
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ heq
    by_contra hne
    have hblind9 : ∀ (A : Finset (Fin 9)), A.card ≤ 4 →
        partialTrace 9 A (phaseProj (subspacePole c) false) =
          partialTrace 9 A (phaseProj (subspacePole c) true) := by
      intro A hA
      have hA_eq := congrFun heq ⟨A, hA⟩
      cases s₁ <;> cases s₂
      · exact False.elim (hne rfl)
      · exact hA_eq
      · exact hA_eq.symm
      · exact False.elim (hne rfl)
    exact hg.2.2.1 ⟨c, hindep, hblind9⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    have heq10 :
        (fun A : {A : Finset (Fin 10) // A.card ≤ 4} =>
          partialTrace 10 A.1 (phaseProj (subspacePole simplexPlusId10) false)) =
        (fun A : {A : Finset (Fin 10) // A.card ≤ 4} =>
          partialTrace 10 A.1 (phaseProj (subspacePole simplexPlusId10) true)) := by
      funext A
      exact hg.2.2.2.1 A.1 A.2
    exact Bool.false_ne_true (hrec false true heq10)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro s₁ s₂ heq
    have hb := congrArg Prod.snd heq
    rw [hval s₁, hval s₂] at hb
    exact hb

end Codim3GriesmerPlotkinGapRepair

/-! ## 24. Rung-6 Anomalous `n = 4` Crossed-Module Global 1-Braiding Parity Recovery (`∀ n ≥ 3`) -/

section AnomalousOrder4TwoGroupRepair

open HexagonCohomology
open Lane1.Rung4
open Lane1.Rung5
open Lane1.Rung6

/-- 1-bit global 1-group braiding classifier on the MacLane–Whitehead 2-group `Π₁(n, 1)`. -/
noncomputable def pi1Global1BraidBit (n : ℕ) : Bool := by
  classical
  exact decide (GlobalBraidsMagma (mulPi1 (n := n) 1)
    (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)))

/-- **Anomalous `n = 4` Global 1-Group Braiding Parity Classification & Obelisk Recovery
(`∀ n ≥ 3`, `Obelisk.recovery_iff_constant_on_fibres`):**
across all obstructed cyclic base orders `n ≥ 3` (`¬ Braids n 1`), `Π₁(n, 1)` collides identically on
`CohomologousMagma 0 (π^* w₁)` and `CommutingBraidsMagma`, yet `pi1Global1BraidBit n` evaluates to
`decide (n = 4)` (`true` **uniquely at `n = 4`**, `false` at `n = 3` and every `n ≥ 5`), attaining
exact 1-bit recovery between `n = 4` (`b = true`) and every other `n ≥ 3, n ≠ 4` (`b = false`). -/
theorem anomalous_order4_vs_all_other_orders_1braiding_probe {n : ℕ} (hn : 3 ≤ n) :
    ¬ Braids n 1 ∧
    CohomologousMagma (mulPi1 (n := n) 1) (fun _ _ _ => 0)
      (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)) ∧
    CommutingBraidsMagma (mulPi1 (n := n) 1)
      (fun a b c => w (n := n) 1 (projPi1 a) (projPi1 b) (projPi1 c)) ∧
    pi1Global1BraidBit n = decide (n = 4) ∧
    (n ≠ 4 →
      Rec (fun b : Bool => (true, pi1Global1BraidBit (if b then 4 else n))) id) := by
  have hd := crossedModule_split_vs_postnikov_dichotomy (n := n) hn
  have hiff := crossedModule_global_1braiding_w1_iff (n := n) (by omega)
  have hbit_n : pi1Global1BraidBit n = decide (n = 4) := by
    classical
    unfold pi1Global1BraidBit
    by_cases h4 : n = 4
    · subst h4
      simp only [decide_true]
      exact decide_eq_true (hiff.mpr (Or.inr (Or.inr rfl)))
    · rw [decide_eq_false h4]
      refine decide_eq_false fun hg => ?_
      rcases hiff.mp hg with rfl | rfl | rfl <;> omega
  have hbit_4 : pi1Global1BraidBit 4 = true := by
    classical
    unfold pi1Global1BraidBit
    exact decide_eq_true
      ((crossedModule_global_1braiding_w1_iff (n := 4) (by decide)).mpr (Or.inr (Or.inr rfl)))
  refine ⟨no_braiding n hn, hd.2.2.2.2.1, hd.2.2.2.2.2.1, hbit_n, ?_⟩
  intro hne4
  have hval : ∀ b : Bool, pi1Global1BraidBit (if b then 4 else n) = b := by
    intro b
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, hbit_n, decide_eq_false hne4]
    · simp only [↓reduceIte, hbit_4]
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b₁ b₂ heq
  have hb := congrArg Prod.snd heq
  rw [hval b₁, hval b₂] at hb
  exact hb

end AnomalousOrder4TwoGroupRepair

/-! ## 25. Rung-6 All-`N` Purely Cohomological Symplectic Arf `H⁴` 3-Way Classification (`∀ n ≥ 1`) -/

section AllNPureCohomologicalArfFourCocycleRepair

open Lane1.Rung2
open Lane1.Rung5
open Lane1.Rung6

def wordEBit {n : ℕ} (u : Obelisk.BinarySign.Word n) : Bool :=
  decide (u.p.val % 2 = 1)

/-- Symplectic-invariant Arf 4-cocycle `Ω_Arf^(n) = (∑_{r<n} X_r ⌣ Z_r) ⌣ E ⌣ E` on live
`Obelisk.BinarySign.Word n`. -/
def arfWordN {n : ℕ} (a b c d : Obelisk.BinarySign.Word n) : Bool :=
  Obelisk.BinarySign.dot a.x b.z && wordEBit c && wordEBit d

/-- Mixed symplectic + `E⁴` 4-cocycle `Ω_Mix^(n) = Ω_Arf^(n) ⊕ E⁴` on live
`Obelisk.BinarySign.Word n`. -/
def mixWordN {n : ℕ} (a b c d : Obelisk.BinarySign.Word n) : Bool :=
  xor (arfWordN a b c d) (wordEBit a && wordEBit b && wordEBit c && wordEBit d)

/-- Explicit 3-cochain `Ψ_Word(u, v, w) = (p₁(u) ⊕ ∑_r X_r(u) Z_r(u)) ∧ E(v) ∧ E(w)` killing
`mixWordN` on live `Obelisk.BinarySign.Word n` for **every `n : ℕ`**! -/
def psiMixWordN {n : ℕ} (u v w : Obelisk.BinarySign.Word n) : Bool :=
  xor (decide (2 ≤ u.p.val)) (Obelisk.BinarySign.dot u.x u.z) && wordEBit v && wordEBit w

/-- Order-2 involution `Y₀ = i X₀ Z₀ ∈ Obelisk.BinarySign.Word n` (`Y₀² = +I_n`) whose 4-simplex
involution bar-cycle detects `[arfWordN] ≠ 0` for **every `n ≥ 1`**! -/
def y0WordN {n : ℕ} (_hn : 1 ≤ n) : Obelisk.BinarySign.Word n :=
  ⟨fun i => decide (i.val = 0), fun i => decide (i.val = 0), 1⟩

/-- **All-`N` Symplectic Arf vs Mixed `H⁴` Dichotomy on Live `Obelisk.BinarySign.Word n` (`∀ n ≥ 1`):**
on `Obelisk.BinarySign.Word n`, `mixWordN = δ₄(psiMixWordN)` is an **exact 3-cochain coboundary**,
while `arfWordN` is **never** a coboundary (`([Ω_Arf] ≠ 0, [Ω_Mix] ≠ 0) = (true, false)`). -/
theorem binarySignWord_mix_coboundary_and_arf_nontrivial {n : ℕ} (hn : 1 ≤ n) :
    (∀ a b c d : Obelisk.BinarySign.Word n,
      coboundary4Bit Obelisk.BinarySign.Word.mul psiMixWordN a b c d = mixWordN a b c d) ∧
    (¬ ∃ ψ : Obelisk.BinarySign.Word n → Obelisk.BinarySign.Word n →
        Obelisk.BinarySign.Word n → Bool,
      ∀ a b c d : Obelisk.BinarySign.Word n,
        coboundary4Bit Obelisk.BinarySign.Word.mul ψ a b c d = arfWordN a b c d) := by
  have hE_mul : ∀ u v : Obelisk.BinarySign.Word n,
      wordEBit (Obelisk.BinarySign.Word.mul u v) = xor (wordEBit u) (wordEBit v) := by
    intro u v
    unfold wordEBit
    dsimp [Obelisk.BinarySign.Word.mul]
    have hfin : ∀ (pa pb : Fin 4) (d : Bool),
        decide (((pa + pb + Obelisk.BinarySign.phase d).val) % 2 = 1) =
          xor (decide (pa.val % 2 = 1)) (decide (pb.val % 2 = 1)) := by decide
    exact hfin u.p v.p _
  have hp1_carry : ∀ (pa pb : Fin 4) (d : Bool),
      xor (decide (2 ≤ pb.val))
        (xor (decide (2 ≤ (pa + pb + Obelisk.BinarySign.phase d).val)) (decide (2 ≤ pa.val))) =
      xor (decide (pa.val % 2 = 1) && decide (pb.val % 2 = 1)) d := by
    decide
  have htwo_z2 : ∀ z : ZMod 2, z + z = 0 := by intro z; revert z; decide
  refine ⟨?_, ?_⟩
  · intro a b c d
    let fa := xor (decide (2 ≤ a.p.val)) (Obelisk.BinarySign.dot a.x a.z)
    let fb := xor (decide (2 ≤ b.p.val)) (Obelisk.BinarySign.dot b.x b.z)
    let fab := xor (decide (2 ≤ (Obelisk.BinarySign.Word.mul a b).p.val))
      (Obelisk.BinarySign.dot (Obelisk.BinarySign.Word.mul a b).x
        (Obelisk.BinarySign.Word.mul a b).z)
    have hcob_factor :
        coboundary4Bit Obelisk.BinarySign.Word.mul psiMixWordN a b c d =
          (xor fb (xor fab fa) && wordEBit c && wordEBit d) := by
      unfold coboundary4Bit psiMixWordN
      rw [hE_mul b c, hE_mul c d]
      change xor (fb && wordEBit c && wordEBit d)
        (xor (fab && wordEBit c && wordEBit d)
          (xor (fa && xor (wordEBit b) (wordEBit c) && wordEBit d)
            (xor (fa && wordEBit b && xor (wordEBit c) (wordEBit d))
                 (fa && wordEBit b && wordEBit c)))) =
        (xor fb (xor fab fa) && wordEBit c && wordEBit d)
      cases fa <;> cases fb <;> cases fab <;>
        cases wordEBit b <;> cases wordEBit c <;> cases wordEBit d <;> rfl
    have hq_diff :
        xor (Obelisk.BinarySign.dot b.x b.z)
          (xor (Obelisk.BinarySign.dot (Obelisk.BinarySign.Word.mul a b).x
                 (Obelisk.BinarySign.Word.mul a b).z)
               (Obelisk.BinarySign.dot a.x a.z)) =
        xor (Obelisk.BinarySign.dot a.x b.z) (Obelisk.BinarySign.dot a.z b.x) := by
      apply b2z_injective
      simp only [b2z_xor, b2z_binarySign_dot]
      dsimp [Obelisk.BinarySign.Word.mul, Obelisk.BinarySign.xor]
      simp_rw [b2z_xor]
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      have c1 := htwo_z2 (b2z (a.x i) * b2z (a.z i))
      have c2 := htwo_z2 (b2z (b.x i) * b2z (b.z i))
      linear_combination c1 + c2
    have hdf : xor fb (xor fab fa) =
        xor (Obelisk.BinarySign.dot a.x b.z) (wordEBit a && wordEBit b) := by
      dsimp [fa, fb, fab]
      have hp := hp1_carry a.p b.p (Obelisk.BinarySign.dot a.z b.x)
      have hrearr : ∀ p1a p1b p1ab qa qb qab : Bool,
          xor (xor p1b qb) (xor (xor p1ab qab) (xor p1a qa)) =
            xor (xor p1b (xor p1ab p1a)) (xor qb (xor qab qa)) := by
        intro p1a p1b p1ab qa qb qab
        cases p1a <;> cases p1b <;> cases p1ab <;> cases qa <;> cases qb <;> cases qab <;> rfl
      rw [hrearr]
      have hab_p : (Obelisk.BinarySign.Word.mul a b).p =
          a.p + b.p + Obelisk.BinarySign.phase (Obelisk.BinarySign.dot a.z b.x) := rfl
      have hab_x : (Obelisk.BinarySign.Word.mul a b).x =
          Obelisk.BinarySign.xor a.x b.x := rfl
      have hab_z : (Obelisk.BinarySign.Word.mul a b).z =
          Obelisk.BinarySign.xor a.z b.z := rfl
      rw [hab_p, hab_x, hab_z, hp]
      rw [hab_x, hab_z] at hq_diff
      rw [hq_diff]
      unfold wordEBit
      cases (decide (a.p.val % 2 = 1) && decide (b.p.val % 2 = 1)) <;>
        cases Obelisk.BinarySign.dot a.z b.x <;>
        cases Obelisk.BinarySign.dot a.x b.z <;> rfl
    rw [hcob_factor, hdf]
    unfold mixWordN arfWordN
    cases Obelisk.BinarySign.dot a.x b.z <;>
      cases (wordEBit a && wordEBit b) <;>
      cases wordEBit c <;> cases wordEBit d <;> rfl
  · rintro ⟨ψ, hψ⟩
    let t := y0WordN hn
    have hdot_0 : ∀ u : Obelisk.BinarySign.Mask n,
        Obelisk.BinarySign.dot (fun _ => false) u = false := by
      intro u
      apply b2z_injective
      rw [b2z_binarySign_dot]
      simp [b2z]
    have hdot_r0 : ∀ u : Obelisk.BinarySign.Mask n,
        Obelisk.BinarySign.dot u (fun _ => false) = false := by
      intro u
      apply b2z_injective
      rw [b2z_binarySign_dot]
      simp [b2z]
    have hdot_tt : Obelisk.BinarySign.dot t.z t.x = true := by
      apply b2z_injective
      rw [b2z_binarySign_dot]
      let i₀ : Fin n := ⟨0, hn⟩
      rw [Finset.sum_eq_single i₀]
      · dsimp [t, y0WordN, i₀]; rfl
      · intro i _ hne
        have hi0 : i.val ≠ 0 := fun hv => hne (Fin.ext hv)
        dsimp [t, y0WordN]
        simp [hi0, b2z]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ i₀))
    have h11 : Obelisk.BinarySign.Word.mul (oneWordN n) (oneWordN n) = oneWordN n := by
      unfold oneWordN Obelisk.BinarySign.Word.mul
      dsimp only
      rw [Obelisk.BinarySign.SignedWord.mk.injEq]
      refine ⟨funext fun _ => rfl, funext fun _ => rfl, ?_⟩
      rw [hdot_0]; decide
    have h1t : Obelisk.BinarySign.Word.mul (oneWordN n) t = t := by
      unfold oneWordN Obelisk.BinarySign.Word.mul
      dsimp [t, y0WordN]
      rw [Obelisk.BinarySign.SignedWord.mk.injEq]
      refine ⟨funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              ?_⟩
      rw [hdot_0]; decide
    have ht1 : Obelisk.BinarySign.Word.mul t (oneWordN n) = t := by
      unfold oneWordN Obelisk.BinarySign.Word.mul
      dsimp [t, y0WordN]
      rw [Obelisk.BinarySign.SignedWord.mk.injEq]
      refine ⟨funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              ?_⟩
      rw [hdot_r0]; decide
    have htt : Obelisk.BinarySign.Word.mul t t = oneWordN n := by
      unfold oneWordN Obelisk.BinarySign.Word.mul
      dsimp [t, y0WordN]
      rw [Obelisk.BinarySign.SignedWord.mk.injEq]
      refine ⟨funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              funext fun i => by dsimp [Obelisk.BinarySign.xor]; cases decide (i.val = 0) <;> rfl,
              ?_⟩
      change (1 : Fin 4) + 1 + Obelisk.BinarySign.phase (Obelisk.BinarySign.dot t.z t.x) = 0
      rw [hdot_tt]; decide
    have h0 := involutionCycle4_coboundary_eq_zero Obelisk.BinarySign.Word.mul
      (oneWordN n) t h11 h1t ht1 htt ψ
    have heq : coboundary4Bit Obelisk.BinarySign.Word.mul ψ = arfWordN := by
      funext a b c d; exact hψ a b c d
    rw [heq] at h0
    unfold involutionCycle4Z2 arfWordN wordEBit oneWordN at h0
    have hE1 : decide (((0 : Fin 4).val) % 2 = 1) = false := rfl
    have hEt : decide ((t.p.val) % 2 = 1) = true := by dsimp [t, y0WordN]; rfl
    have hd_tx : Obelisk.BinarySign.dot t.x t.z = true := hdot_tt
    dsimp only at h0
    rw [hdot_0, hdot_r0, hd_tx, hE1, hEt] at h0
    simp [b2z] at h0

/-- Purely cohomological 2-bit `H⁴(-, 𝔽₂)` signature `([Ω_Arf^(n)] ≠ 0, [Ω_Mix^(n)] ≠ 0)` across
`0 = ExtraspecialPlus n`, `1 = Obelisk.BinarySign.Word n`, `2 = ExtraspecialMinus n`. -/
noncomputable def pureH4ArfMix2Bit (n : ℕ) : Fin 3 → Bool × Bool
  | 0 => by
    classical
    exact (decide (¬ ∃ ψ, ∀ a b c d : ExtraspecialPlus n,
              coboundary4Bit mulExtraspecialPlus ψ a b c d = arfFourCocycle a b c d),
           decide (¬ ∃ ψ, ∀ a b c d : ExtraspecialPlus n,
              coboundary4Bit mulExtraspecialPlus ψ a b c d = mixFourCocycle a b c d))
  | 1 => by
    classical
    exact (decide (¬ ∃ ψ, ∀ a b c d : Obelisk.BinarySign.Word n,
              coboundary4Bit Obelisk.BinarySign.Word.mul ψ a b c d = arfWordN a b c d),
           decide (¬ ∃ ψ, ∀ a b c d : Obelisk.BinarySign.Word n,
              coboundary4Bit Obelisk.BinarySign.Word.mul ψ a b c d = mixWordN a b c d))
  | 2 => by
    classical
    exact (decide (¬ ∃ ψ, ∀ a b c d : ExtraspecialMinus n,
              coboundary4Bit mulExtraspecialMinus ψ a b c d = arfFourCocycle a b c d),
           decide (¬ ∃ ψ, ∀ a b c d : ExtraspecialMinus n,
              coboundary4Bit mulExtraspecialMinus ψ a b c d = mixFourCocycle a b c d))

/-- **All-`N` Purely Cohomological `H⁴` 3-Way Extraspecial Classification (`∀ n ≥ 1`, Zero `n = 2`
Phase Transition, `Obelisk.recovery_iff_constant_on_fibres`):**
for **every `n ≥ 1`** (`n = 1, 2, 3, ...`), `pureH4ArfMix2Bit n` evaluates purely inside `H⁴(G, 𝔽₂)`
to `(false, true)`, `(true, false)`, `(true, true)` on `ExtraspecialPlus n`, `Obelisk.BinarySign.Word n`,
and `ExtraspecialMinus n`, proving 1-bit impossibility and attaining exact 2-bit recovery! -/
theorem allN_pure_h4_arf_mix_three_way_repair_attains {n : ℕ} (hn : 1 ≤ n) :
    pureH4ArfMix2Bit n 0 = (false, true) ∧
    pureH4ArfMix2Bit n 1 = (true, false) ∧
    pureH4ArfMix2Bit n 2 = (true, true) ∧
    (∀ repair : Fin 3 → Bool,
      ¬ Rec (fun g : Fin 3 => (2 ^ (2 * n + 2), repair g)) id) ∧
    Rec (fun g : Fin 3 => (2 ^ (2 * n + 2), pureH4ArfMix2Bit n g)) id := by
  have hpm := arfFourCocycle_plus_coboundary_vs_minus_nontrivial hn
  have hw := binarySignWord_mix_coboundary_and_arf_nontrivial hn
  have hf0 : pureH4ArfMix2Bit n 0 = (false, true) := by
    classical
    unfold pureH4ArfMix2Bit
    dsimp only
    exact Prod.ext
      (decide_eq_false (fun hnot => hnot ⟨psiArfPlus, hpm.1⟩))
      (decide_eq_true hpm.2.1)
  have hf1 : pureH4ArfMix2Bit n 1 = (true, false) := by
    classical
    unfold pureH4ArfMix2Bit
    dsimp only
    exact Prod.ext
      (decide_eq_true hw.2)
      (decide_eq_false (fun hnot => hnot ⟨psiMixWordN, hw.1⟩))
  have hf2 : pureH4ArfMix2Bit n 2 = (true, true) := by
    classical
    unfold pureH4ArfMix2Bit
    dsimp only
    exact Prod.ext (decide_eq_true hpm.2.2.1) (decide_eq_true hpm.2.2.2.1)
  refine ⟨hf0, hf1, hf2, ?_, ?_⟩
  · intro repair
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    have hinj : Function.Injective repair := fun a b hab =>
      hrec a b (Prod.ext rfl hab)
    have hle := Fintype.card_le_of_injective repair hinj
    have hc3 : Fintype.card (Fin 3) = 3 := by decide
    have hc2 : Fintype.card Bool = 2 := by decide
    omega
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    have hval : ∀ g : Fin 3, pureH4ArfMix2Bit n g =
        if g.val = 0 then (false, true)
        else if g.val = 1 then (true, false)
        else (true, true) := by
      intro g
      fin_cases g
      · exact hf0
      · exact hf1
      · exact hf2
    intro g₁ g₂ heq
    have hs : pureH4ArfMix2Bit n g₁ = pureH4ArfMix2Bit n g₂ := congrArg Prod.snd heq
    clear heq
    rw [hval g₁, hval g₂] at hs
    revert g₁ g₂ hs
    decide

end AllNPureCohomologicalArfFourCocycleRepair

/-! ## 26. Rung-6 Steenrod `d₃` Order-4 Carry Collision & Lifted-Commutator 1-Bit Repair -/

section SteenrodD3CollisionAndCommutatorRepair

open Lane1.Rung2
open Lane1.Rung5
open Lane1.Rung6

/-- Base `Q₈` `j`-generator `y₀ = (((false, true), false), false) ∈ Q₈ × C₂`. -/
def yBaseQ8xC2 : Q8xC2 := (((false, true), false), false)

/-- Rung-5 lift-of-`e₀` squaring probe applied to `(Ẽ_{α_Steenrod}, Ẽ_{E⌣E})` — **collides** (`true`
on both!) despite opposite `H⁴` fates (`π^* C₇₆ = 0` vs `[π^* C₇₆] ≠ 0`). -/
def steenrodVsEEELiftESqCollideBit (e₀ : Q8xC2 × Bool) (e₁ : TildeEEE) (b : Bool) : Bool :=
  if b then decide (mulTildeEEE e₁ e₁ ≠ oneTildeEEE)
  else decide (mulTildeH2 alphaSteenrod e₀ e₀ ≠ oneTildeH2)

/-- Section-invariant 1-bit lifted commutation sensor `[ỹ, ẽ] = 1` separating Steenrod `d₃`-killing
`Ẽ_{α_Steenrod}` (`b = false`, non-commuting `[ỹ₀, ẽ₀] ≠ 1`) from infinite-tower `Ẽ_{E⌣E} ≅ Q₈ × C₄`
(`b = true`, commuting `[ỹ₁, ẽ₁] = 1`). -/
def steenrodLiftedCommutatorBit
    (y₀ e₀ : Q8xC2 × Bool) (y₁ e₁ : TildeEEE) (b : Bool) : Bool :=
  if b then decide (mulTildeEEE y₁ e₁ = mulTildeEEE e₁ y₁)
  else decide (mulTildeH2 alphaSteenrod y₀ e₀ = mulTildeH2 alphaSteenrod e₀ y₀)

/-- **Steenrod `d₃` Order-4 Carry Collision & Lifted-Commutator 1-Bit Repair
(`Obelisk.recovery_iff_constant_on_fibres`):**
1. Both `Ẽ_{α_Steenrod}` (`ω = X² ⊕ YE ⊕ E²`) and `Ẽ_{E⌣E} ≅ Q₈ × C₄` (`ω = E²`) are non-split
   order-32 central extensions of `Q₈ × C₂` where **every** lift of `e₀` has order 4, so Rung 5's
   squaring probe **collides** (`¬ Rec` on `steenrodVsEEELiftESqCollideBit`),
2. Yet `Ẽ_{α_Steenrod}` **kills `π^* C₇₆ = δ₄(psiSteenrod)`** while `Ẽ_{E⌣E}` preserves `[π^* C₇₆] ≠ 0`,
3. For **every** choice of lifts `(y₀, e₀)` and `(y₁, e₁)` of `(yBaseQ8xC2, eBaseQ8xC2)`,
   `steenrodLiftedCommutatorBit` evaluates identically to `id` and attains exact 1-bit recovery! -/
theorem steenrod_d3_c4_carry_collision_and_commutator_repair_attains
    (y₀ e₀ : Q8xC2 × Bool) (y₁ e₁ : TildeEEE)
    (hy₀ : y₀.1 = yBaseQ8xC2) (he₀ : e₀.1 = eBaseQ8xC2)
    (hy₁ : y₁.1 = yBaseQ8xC2) (he₁ : e₁.1 = eBaseQ8xC2) :
    (∀ a b c d : Q8xC2 × Bool,
      coboundary4Bit (mulTildeH2 alphaSteenrod) psiSteenrod a b c d =
        c76CocycleBit a.1 b.1 c.1 d.1) ∧
    (¬ ∃ ψ : TildeEEE → TildeEEE → TildeEEE → Bool,
      ∀ a b c d : TildeEEE, coboundary4Bit mulTildeEEE ψ a b c d = c76TildeEEE a b c d) ∧
    (∀ b : Bool, steenrodVsEEELiftESqCollideBit e₀ e₁ b = true) ∧
    (¬ Rec (fun b : Bool => (32, steenrodVsEEELiftESqCollideBit e₀ e₁ b)) id) ∧
    (∀ b : Bool, steenrodLiftedCommutatorBit y₀ e₀ y₁ e₁ b = b) ∧
    Rec (fun b : Bool =>
      ((32, steenrodVsEEELiftESqCollideBit e₀ e₁ b),
       steenrodLiftedCommutatorBit y₀ e₀ y₁ e₁ b)) id := by
  have hst := tildeSteenrod_c4_carry_yet_kills_c76
  have heee := tildeEEE_not_split_and_c76_survives
  have hcol : ∀ b : Bool, steenrodVsEEELiftESqCollideBit e₀ e₁ b = true := by
    rcases e₀ with ⟨ge₀, ze₀⟩
    rcases e₁ with ⟨ge₁, ze₁⟩
    dsimp only at he₀ he₁
    subst he₀; subst he₁
    intro b
    cases b <;> cases ze₀ <;> cases ze₁ <;> decide
  have hcomm : ∀ b : Bool, steenrodLiftedCommutatorBit y₀ e₀ y₁ e₁ b = b := by
    rcases y₀ with ⟨gy₀, zy₀⟩
    rcases e₀ with ⟨ge₀, ze₀⟩
    rcases y₁ with ⟨gy₁, zy₁⟩
    rcases e₁ with ⟨ge₁, ze₁⟩
    dsimp only at hy₀ he₀ hy₁ he₁
    subst hy₀; subst he₀; subst hy₁; subst he₁
    intro b
    cases b <;> cases zy₀ <;> cases ze₀ <;> cases zy₁ <;> cases ze₁ <;> decide
  refine ⟨hst.2.2.2, heee.2.2.2.2.2.1, hcol, ?_, hcomm, ?_⟩
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro hrec
    have heq_pair : (32, steenrodVsEEELiftESqCollideBit e₀ e₁ false) =
        (32, steenrodVsEEELiftESqCollideBit e₀ e₁ true) := by
      rw [hcol false, hcol true]
    exact Bool.false_ne_true (hrec false true heq_pair)
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro b₁ b₂ heq
    have hb := congrArg Prod.snd heq
    rw [hcomm b₁, hcomm b₂] at hb
    exact hb

end SteenrodD3CollisionAndCommutatorRepair

end Lane1.ObeliskProbe

#print axioms Lane1.ObeliskProbe.cellOfEbits_isCell
#print axioms Lane1.ObeliskProbe.stabiliser_marginal_repair_iff
#print axioms Lane1.ObeliskProbe.stabiliser_marginal_repair_card_lower
#print axioms Lane1.ObeliskProbe.stabiliser_marginal_repair_attained
#print axioms Lane1.ObeliskProbe.bell_four_state_collision
#print axioms Lane1.ObeliskProbe.even_zn_ribbon_spin_attains
#print axioms Lane1.ObeliskProbe.f3_q8_unanchored_permanent_collision
#print axioms Lane1.ObeliskProbe.f3_q8_three_binary_anchor_impossible
#print axioms Lane1.ObeliskProbe.f3_q8_four_binary_anchor_attains
#print axioms Lane1.ObeliskProbe.f3_q8_two_step_fin3_anchor_attains
#print axioms Lane1.ObeliskProbe.c76_three_cup_closed_repair_attains
#print axioms Lane1.ObeliskProbe.cutRank_bitProbe_trichotomy
#print axioms Lane1.ObeliskProbe.ghz_proper_marginal_repair_attains
#print axioms Lane1.ObeliskProbe.chiralHypergraph_css_collision_and_y0_repair
#print axioms Lane1.ObeliskProbe.cyclic_bulk_half_square_braiding_collision_repair
#print axioms Lane1.ObeliskProbe.c76_four_cocycle_gauge_repair_attains
#print axioms Lane1.ObeliskProbe.binarySign_wordToMatrix_mul
#print axioms Lane1.ObeliskProbe.binarySign_comm_iff_omega_eq_zero
#print axioms Lane1.ObeliskProbe.pauliWord1_c76_not_coboundary
#print axioms Lane1.ObeliskProbe.three_central16_groups_repair_attains
#print axioms Lane1.ObeliskProbe.chiralProjN_allN_repair_attains
#print axioms Lane1.ObeliskProbe.bipodalProjN_allN_single_site_and_evenY_repair_attains
#print axioms Lane1.ObeliskProbe.split_vs_nonsplit_bulk_carry_repair_attains
#print axioms Lane1.ObeliskProbe.c76_postnikov_five_cocycle_gauge_repair_attains
#print axioms Lane1.ObeliskProbe.binarySign_mem_center_iff
#print axioms Lane1.ObeliskProbe.pauliWordN_c76_allN_not_coboundary_and_repair
#print axioms Lane1.ObeliskProbe.q8_ceiling_intertwined_antipodal_quotient
#print axioms Lane1.ObeliskProbe.ghz_seamCells_non_markov_and_no_endpoint_sum
#print axioms Lane1.ObeliskProbe.kUniform_all_nk_tomographic_repair_attains
#print axioms Lane1.ObeliskProbe.order24_nonabelian_carry_repair_attains
#print axioms Lane1.ObeliskProbe.infinite_postnikov_tower_all_degree_repair_attains
#print axioms Lane1.ObeliskProbe.griesmer_all_nk_threshold_and_tomographic_repair_attains
#print axioms Lane1.ObeliskProbe.crossedModule_twoGroup_carry_repair_attains
#print axioms Lane1.ObeliskProbe.card_sq_eq_one_binarySignWord
#print axioms Lane1.ObeliskProbe.extraspecial_allN_three_way_repair_attains
#print axioms Lane1.ObeliskProbe.nonsplit_central_pullback_repair_attains
#print axioms Lane1.ObeliskProbe.infinite_nonsplit_c4_tower_all_degree_repair_attains
#print axioms Lane1.ObeliskProbe.codim3_griesmer_10_4_plotkin_gap_and_repair_attains
#print axioms Lane1.ObeliskProbe.anomalous_order4_vs_all_other_orders_1braiding_probe
#print axioms Lane1.ObeliskProbe.binarySignWord_mix_coboundary_and_arf_nontrivial
#print axioms Lane1.ObeliskProbe.allN_pure_h4_arf_mix_three_way_repair_attains
#print axioms Lane1.ObeliskProbe.steenrod_d3_c4_carry_collision_and_commutator_repair_attains
