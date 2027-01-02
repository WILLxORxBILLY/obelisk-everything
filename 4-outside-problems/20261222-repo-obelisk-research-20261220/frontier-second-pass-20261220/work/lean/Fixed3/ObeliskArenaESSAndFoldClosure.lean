import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import ObeliskSymplecticBraidAndKrylovClosure

set_option autoImplicit false

namespace Lane3.ObeliskArenaESS

/-!
# Breakthrough 12 (Wave 8): Two-Port Symmetric Game ESS & Meridian `1/2` Law, `dynamics_arena` All-Strength Tie & Cone-to-Table Lumping, `𝔽₂² \ {0}` Three-Color Incidence Fold & Fano Obstruction, Infinite Unary Eventual Agreement, & Monotone Menu Closure

Kernelizes five Wave-8 theorems uncovered by forcibly driving `obelisk-local`'s `two_port_game`
and `geometry` (`geometry.py`, `_native/two_port_ess.py`), `dynamics_arena` (`dynamics_arena.py`,
`dynamics_hosts.py`), `binary_fold` (`_native/duality/fold.py`), `asymptotic_orthogonality`
(`orthogonal.py:eventual`), and `core_beta_menu` (`source_adapters.py:beta`) alongside
`obelisk-core` Steps 50–54:

1. **Two-Port Symmetric Game ESS Closed-Form Equivalence, Swap Covariance, & Meridian `1/2` Law
   (`two_port_game_ess_closed_form_swap_covariance_and_meridian_half`):**
   For every rational `2 × 2` symmetric two-port game `G = (a, b, c, d)` and radial share `s : ℚ`,
   proves the exact Maynard-Smith evolutionary stability biconditional `isMaynardSmithESS G s ↔ isClosedFormESS G s`,
   exact swap covariance `isMaynardSmithESS (swapGame G) (1 - s) ↔ isMaynardSmithESS G s`, the general
   port-sharing unique ESS `s = (2 R - V) / (R + V)` whenever `V / 2 < R < 2 V` (`(3, 2) ↦ 4 / 5`),
   and the universal exterior cone-meridian cell law `s = 1 / 2` whenever `0 ≤ h < 1` and `1 - h < r ≤ 1`.
2. **`dynamics_arena` All-Strength Exchange Tie Law & Partner-Averaged Cone-to-Table Lumping
   (`arena_all_strength_exchange_tie_and_cone_table_lumping`):**
   - Proves over any commutative ring `R` that if `Q · L₁ = 0` (partner exchange is invisible to pooled
     reading), `Q · L₀ = M · Q` (reading evolves on its own under transport), and `Q · d = 0` (equal starts),
     then `Q · (L₀ + g L₁)^k = M^k · Q` and `Q · (L₀ + g L₁)^k · d = 0` for **every** strength `g` and
     **every** derivative order `k : ℕ` (`FlatMeridian` all-strength tie).
   - Proves `S · E = I_m` for volume-proportional partner averaging, verifies on a 4-site asymmetric
     cone pair that `L_table = S · L_cone · E` breaks equal-density invariance (`L_cone · E ≠ E · L_table`),
     and proves strict radial monotonicity of `monotone_null` `1 / (1 + 2 x^2)`.
3. **Three-Color Incidence Fold over `𝔽₂² \ {0}` & Projective Fano Obstruction
   (`three_color_incidence_fold_and_fano_obstruction`):**
   Proves that three nonzero vectors in `ZMod 2 × ZMod 2` sum to `(0, 0)` **iff** they are pairwise
   distinct, certifies exact count `6` on `[[0,1,2]]` and forced equality `c 2 = c 3` (count `6`) on
   `[[0,1,2],[0,1,3]]`, proves for all `d ≥ 3` by pigeonhole that `(Fin d → ZMod 2) \ {0}` possesses
   no nonzero additive `𝔽₂²`-coloring, and deduces `count = 0` on the 7-point, 7-line Fano plane.
4. **Infinite Unary Automaton Eventual Agreement & Periodic Violation Dichotomy
   (`infinite_unary_eventual_agreement_and_periodic_violation`):**
   Formalizes `orthogonal.py:eventual`'s synchronous unary disagreement `D(q, n)` and proves both the
   absorbing-safe-tail eventual-agreement threshold law and the positive-period `stageOnly`-cycle
   infinite-violation progression law, matching `asymptotic_orthogonality` (`uniform_threshold = 1`).
5. **Monotone Menu Intersection & Witness-Closure Soundness (`menu_intersection_antitone_and_witness_closures`):**
   Formalizes `core_beta_menu` over any finite universe `U`, proving antitone lattice inclusion,
   downward feasibility witness soundness, upward infeasibility witness soundness, and the concrete
   `Fin 4` mask counts `[4, 3, 2, 1]`.
-/

/-! ## Section 1: Two-Port Symmetric Game ESS, Swap Covariance, & Meridian `1/2` Law (`two_port_game` & `geometry`) -/

/-- Symmetric `2 × 2` two-port game payoffs `(a, b; c, d)` (`_native/two_port_ess.py`). -/
structure TwoPortGame where
  a : ℚ
  b : ℚ
  c : ℚ
  d : ℚ
  deriving DecidableEq, Repr

/-- Expected payoff `E(q, s)` of invader radial share `q` against resident radial share `s`. -/
def twoPortPayoff (G : TwoPortGame) (q s : ℚ) : ℚ :=
  q * s * G.a + q * (1 - s) * G.b + (1 - q) * s * G.c + (1 - q) * (1 - s) * G.d

/-- Radial's marginal advantage `g(s)` against resident `s` (`two_port_ess.py:10`). -/
def radialAdv (G : TwoPortGame) (s : ℚ) : ℚ :=
  s * G.a + (1 - s) * G.b - s * G.c - (1 - s) * G.d

/-- Bilinear curvature `k = a - b - c + d` (`two_port_ess.py:11`). -/
def curvatureK (G : TwoPortGame) : ℚ :=
  G.a - G.b - G.c + G.d

/-- Swapped two-port game `(d, c; b, a)` exchanging radial and vertical ports. -/
def swapGame (G : TwoPortGame) : TwoPortGame :=
  ⟨G.d, G.c, G.b, G.a⟩

/-- Port-sharing game `(R/2, R; V, V/2)` with radial arm `R` and vertical arm `V` (`two_port_ess.py:69`). -/
def portSharingGame (R V : ℚ) : TwoPortGame :=
  ⟨R / 2, R, V, V / 2⟩

/-- Maynard-Smith Evolutionary Stable Strategy (ESS) predicate on `[0, 1]`. -/
def isMaynardSmithESS (G : TwoPortGame) (s : ℚ) : Prop :=
  0 ≤ s ∧ s ≤ 1 ∧
  ∀ q : ℚ, 0 ≤ q → q ≤ 1 → q ≠ s →
    (twoPortPayoff G q s < twoPortPayoff G s s ∨
     (twoPortPayoff G q s = twoPortPayoff G s s ∧ twoPortPayoff G q q < twoPortPayoff G s q))

/-- Exact closed-form ESS classification from `two_port_ess.py:ess_set`. -/
def isClosedFormESS (G : TwoPortGame) (s : ℚ) : Prop :=
  (s = 1 ∧ (G.c < G.a ∨ (G.a = G.c ∧ G.d < G.b))) ∨
  (s = 0 ∧ (G.b < G.d ∨ (G.d = G.b ∧ G.a < G.c))) ∨
  (curvatureK G < 0 ∧ G.d < G.b ∧ G.a < G.c ∧ s = (G.b - G.d) / (G.b - G.d + G.c - G.a))

private lemma twoPortPayoff_diff_resident (G : TwoPortGame) (q s : ℚ) :
    twoPortPayoff G q s - twoPortPayoff G s s = (q - s) * radialAdv G s := by
  unfold twoPortPayoff radialAdv
  ring

private lemma twoPortPayoff_diff_invader (G : TwoPortGame) (q s : ℚ) :
    twoPortPayoff G s q - twoPortPayoff G q q =
      (s - q) * (radialAdv G s + (q - s) * curvatureK G) := by
  unfold twoPortPayoff radialAdv curvatureK
  ring

private lemma twoPortPayoff_swap (G : TwoPortGame) (q s : ℚ) :
    twoPortPayoff (swapGame G) (1 - q) (1 - s) = twoPortPayoff G q s := by
  unfold twoPortPayoff swapGame
  dsimp
  ring

/-- **Wave-8 Theorem 1 — Two-Port Game ESS Closed-Form, Swap Covariance, & Meridian `1/2` Law (`two_port_game` & `geometry`)**:
    1. **Exact Maynard-Smith Closed-Form Biconditional:** For every `G : TwoPortGame` and `s : ℚ`,
       `isMaynardSmithESS G s ↔ isClosedFormESS G s`.
    2. **Exact Port-Swap Covariance:** `isMaynardSmithESS (swapGame G) (1 - s) ↔ isMaynardSmithESS G s`.
    3. **General Port-Sharing Unique ESS:** Whenever `V / 2 < R ∧ R < 2 * V`,
       `isMaynardSmithESS (portSharingGame R V) s ↔ s = (2 * R - V) / (R + V)` (`(3, 2) ↦ 4 / 5`).
    4. **Exterior Cone-Meridian Universal `1/2` Law:** For every `(r, h)` with `0 ≤ h < 1` and `1 - h < r ≤ 1`,
       radial departure `r - (1 - h)` and vertical departure `h - (1 - r)` both equal `dep = r + h - 1 > 0`,
       and `isMaynardSmithESS (portSharingGame (r - (1 - h)) (h - (1 - r))) s ↔ s = 1 / 2`. -/
theorem two_port_game_ess_closed_form_swap_covariance_and_meridian_half :
    (∀ (G : TwoPortGame) (s : ℚ), isMaynardSmithESS G s ↔ isClosedFormESS G s) ∧
    (∀ (G : TwoPortGame) (s : ℚ), isMaynardSmithESS (swapGame G) (1 - s) ↔ isMaynardSmithESS G s) ∧
    (∀ (R V s : ℚ), V / 2 < R → R < 2 * V →
      (isMaynardSmithESS (portSharingGame R V) s ↔ s = (2 * R - V) / (R + V))) ∧
    (isMaynardSmithESS (portSharingGame 3 2) (4 / 5) ∧
     ∀ (r h s : ℚ), 0 ≤ h → h < 1 → 1 - h < r → r ≤ 1 →
       r - (1 - h) = r + h - 1 ∧ h - (1 - r) = r + h - 1 ∧
       (isMaynardSmithESS (portSharingGame (r - (1 - h)) (h - (1 - r))) s ↔ s = 1 / 2)) := by
  have hess_iff : ∀ (G : TwoPortGame) (s : ℚ), isMaynardSmithESS G s ↔ isClosedFormESS G s := by
    intro G s
    constructor
    · rintro ⟨hs0, hs1, hcond⟩
      by_cases heq1 : s = 1
      · left
        refine ⟨heq1, ?_⟩
        rw [heq1] at hcond
        have hq0 := hcond 0 (by norm_num) (by norm_num) (by norm_num)
        have hd1 := twoPortPayoff_diff_resident G 0 1
        have hd2 := twoPortPayoff_diff_invader G 0 1
        have hrad1 : radialAdv G 1 = G.a - G.c := by unfold radialAdv; ring
        rw [hrad1] at hd1 hd2
        rcases hq0 with hlt | ⟨heq, hlt2⟩
        · left; linarith
        · right
          have hac : G.a = G.c := by linarith
          refine ⟨hac, ?_⟩
          have hk1 : curvatureK G = G.d - G.b := by unfold curvatureK; linarith
          rw [hac, hk1] at hd2
          linarith
      · by_cases heq0 : s = 0
        · right; left
          refine ⟨heq0, ?_⟩
          rw [heq0] at hcond
          have hq1 := hcond 1 (by norm_num) (by norm_num) (by norm_num)
          have hd1 := twoPortPayoff_diff_resident G 1 0
          have hd2 := twoPortPayoff_diff_invader G 1 0
          have hrad0 : radialAdv G 0 = G.b - G.d := by unfold radialAdv; ring
          rw [hrad0] at hd1 hd2
          rcases hq1 with hlt | ⟨heq, hlt2⟩
          · left; linarith
          · right
            have hdb : G.d = G.b := by linarith
            refine ⟨hdb, ?_⟩
            have hk0 : curvatureK G = G.a - G.c := by unfold curvatureK; linarith
            rw [hdb, hk0] at hd2
            linarith
        · right; right
          have hs_pos : 0 < s := lt_of_le_of_ne hs0 (Ne.symm heq0)
          have hs_lt1 : s < 1 := lt_of_le_of_ne hs1 heq1
          have hq0 := hcond 0 (by norm_num) (by norm_num) (Ne.symm heq0)
          have hq1 := hcond 1 (by norm_num) (by norm_num) (ne_of_gt hs_lt1)
          have hd1_0 := twoPortPayoff_diff_resident G 0 s
          have hd1_1 := twoPortPayoff_diff_resident G 1 s
          have hge0 : 0 ≤ radialAdv G s := by
            rcases hq0 with hlt | ⟨heq, _⟩
            · nlinarith
            · nlinarith
          have hle0 : radialAdv G s ≤ 0 := by
            rcases hq1 with hlt | ⟨heq, _⟩
            · nlinarith
            · nlinarith
          have hrad_zero : radialAdv G s = 0 := le_antisymm hle0 hge0
          have hd2_0 := twoPortPayoff_diff_invader G 0 s
          rw [hrad_zero] at hd1_0 hd2_0
          have hk_neg : curvatureK G < 0 := by
            rcases hq0 with hlt | ⟨_, hlt2⟩
            · linarith
            · have hpos : 0 < -(s ^ 2) * curvatureK G := by
                have hrew : (s - 0) * (0 + (0 - s) * curvatureK G) = -(s ^ 2) * curvatureK G := by ring
                rw [hrew] at hd2_0
                linarith
              have hs2 : 0 < s ^ 2 := sq_pos_of_pos hs_pos
              nlinarith
          have hlin : (G.b - G.d) + s * curvatureK G = 0 := by
            calc (G.b - G.d) + s * curvatureK G = radialAdv G s := by
                  unfold radialAdv curvatureK; ring
              _ = 0 := hrad_zero
          have hbd : G.d < G.b := by
            have h1 : G.b - G.d = s * (-curvatureK G) := by linarith
            nlinarith
          have hac : G.a < G.c := by
            have h2 : G.c - G.a = (1 - s) * (-curvatureK G) := by
              unfold curvatureK at hlin ⊢
              linarith
            nlinarith
          have hden_pos : 0 < G.b - G.d + G.c - G.a := by linarith
          have hs_eq : s = (G.b - G.d) / (G.b - G.d + G.c - G.a) := by
            rw [eq_div_iff (ne_of_gt hden_pos)]
            unfold curvatureK at hlin
            linarith
          exact ⟨hk_neg, hbd, hac, hs_eq⟩
    · intro hcf
      rcases hcf with ⟨rfl, h1⟩ | ⟨rfl, h0⟩ | ⟨hk_neg, hbd, hac, rfl⟩
      · refine ⟨by norm_num, by norm_num, ?_⟩
        intro q hq0 hq1 hqne
        have hq_lt1 : q < 1 := lt_of_le_of_ne hq1 hqne
        have hd1 := twoPortPayoff_diff_resident G q 1
        have hd2 := twoPortPayoff_diff_invader G q 1
        have hrad1 : radialAdv G 1 = G.a - G.c := by unfold radialAdv; ring
        rw [hrad1] at hd1 hd2
        rcases h1 with hca | ⟨hac_eq, hdb⟩
        · left
          have hneg : (q - 1) * (G.a - G.c) < 0 := by nlinarith
          linarith
        · right
          rw [hac_eq] at hd1 hd2
          refine ⟨by linarith, ?_⟩
          have hk1 : curvatureK G = G.d - G.b := by unfold curvatureK; linarith
          rw [hk1] at hd2
          have hsq : 0 < (1 - q) ^ 2 * (G.b - G.d) := by
            have h1q : 0 < (1 - q) ^ 2 := sq_pos_of_pos (by linarith)
            nlinarith
          have hrew : (1 - q) * (G.c - G.c + (q - 1) * (G.d - G.b)) =
              (1 - q) ^ 2 * (G.b - G.d) := by ring
          rw [hrew] at hd2
          linarith
      · refine ⟨by norm_num, by norm_num, ?_⟩
        intro q hq0 hq1 hqne
        have hq_pos : 0 < q := lt_of_le_of_ne hq0 (Ne.symm hqne)
        have hd1 := twoPortPayoff_diff_resident G q 0
        have hd2 := twoPortPayoff_diff_invader G q 0
        have hrad0 : radialAdv G 0 = G.b - G.d := by unfold radialAdv; ring
        rw [hrad0] at hd1 hd2
        rcases h0 with hbd_lt | ⟨hdb_eq, hac_lt⟩
        · left
          have hneg : (q - 0) * (G.b - G.d) < 0 := by nlinarith
          linarith
        · right
          rw [hdb_eq] at hd1 hd2
          refine ⟨by linarith, ?_⟩
          have hk0 : curvatureK G = G.a - G.c := by unfold curvatureK; linarith
          rw [hk0] at hd2
          have hsq : 0 < q ^ 2 * (G.c - G.a) := by
            have hq2 : 0 < q ^ 2 := sq_pos_of_pos hq_pos
            nlinarith
          have hrew : (0 - q) * (G.b - G.b + (q - 0) * (G.a - G.c)) =
              q ^ 2 * (G.c - G.a) := by ring
          rw [hrew] at hd2
          linarith
      · let s_star : ℚ := (G.b - G.d) / (G.b - G.d + G.c - G.a)
        have hden : 0 < G.b - G.d + G.c - G.a := by linarith
        have hs0 : 0 ≤ s_star := div_nonneg (by linarith) (le_of_lt hden)
        have hs1 : s_star ≤ 1 := by
          dsimp [s_star]
          rw [div_le_one hden]
          linarith
        have hrad_zero : radialAdv G s_star = 0 := by
          dsimp [s_star]
          unfold radialAdv
          field_simp [ne_of_gt hden]
          ring
        refine ⟨hs0, hs1, ?_⟩
        intro q _ _ hqne
        right
        have hd1 := twoPortPayoff_diff_resident G q s_star
        have hd2 := twoPortPayoff_diff_invader G q s_star
        rw [hrad_zero] at hd1 hd2
        refine ⟨by linarith, ?_⟩
        have hsq : 0 < (q - s_star) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hqne)
        have hrew : (s_star - q) * (0 + (q - s_star) * curvatureK G) =
            (q - s_star) ^ 2 * (-curvatureK G) := by ring
        rw [hrew] at hd2
        nlinarith
  have hps_iff : ∀ (R V s : ℚ), V / 2 < R → R < 2 * V →
      (isMaynardSmithESS (portSharingGame R V) s ↔ s = (2 * R - V) / (R + V)) := by
    intro R V s hVR hRV
    rw [hess_iff]
    unfold isClosedFormESS portSharingGame curvatureK
    dsimp
    have hV_pos : 0 < V := by linarith
    have hR_pos : 0 < R := by linarith
    have hdiv_eq : (R - V / 2) / (R - V / 2 + V - R / 2) = (2 * R - V) / (R + V) := by
      have hd1 : R - V / 2 + V - R / 2 ≠ 0 := by linarith
      have hd2 : R + V ≠ 0 := by linarith
      rw [div_eq_div_iff hd1 hd2]
      ring
    constructor
    · rintro (⟨_, h1⟩ | ⟨_, h0⟩ | ⟨_, _, _, hs_eq⟩)
      · rcases h1 with hlt | ⟨heq, _⟩ <;> linarith
      · rcases h0 with hlt | ⟨heq, _⟩ <;> linarith
      · rw [hs_eq, hdiv_eq]
    · rintro rfl
      right; right
      refine ⟨by linarith, by linarith, by linarith, hdiv_eq.symm⟩
  refine ⟨hess_iff, ?_, hps_iff, ?_⟩
  · intro G s
    have haux : ∀ (H : TwoPortGame) (t : ℚ),
        isMaynardSmithESS H t → isMaynardSmithESS (swapGame H) (1 - t) := by
      intro H t ⟨ht0, ht1, hcond⟩
      refine ⟨by linarith, by linarith, ?_⟩
      intro q hq0 hq1 hqne
      have h1q_ne : 1 - q ≠ t := fun h => hqne (by linarith)
      have hc := hcond (1 - q) (by linarith) (by linarith) h1q_ne
      have hp1 := twoPortPayoff_swap H (1 - q) t
      have hp2 := twoPortPayoff_swap H t t
      have hp3 := twoPortPayoff_swap H (1 - q) (1 - q)
      have hp4 := twoPortPayoff_swap H t (1 - q)
      have hsubq : 1 - (1 - q) = q := by ring
      rw [hsubq] at hp1 hp3 hp4
      rw [hp1, hp2, hp3, hp4]
      exact hc
    constructor
    · intro hsw
      have h1 := haux (swapGame G) (1 - s) hsw
      have hsw2 : swapGame (swapGame G) = G := by cases G; rfl
      have hsub : 1 - (1 - s) = s := by ring
      rw [hsw2, hsub] at h1
      exact h1
    · exact haux G s
  · refine ⟨(hps_iff 3 2 (4 / 5) (by norm_num) (by norm_num)).mpr (by norm_num), ?_⟩
    intro r h s hh0 hh1 hrh hr1
    have hd1 : r - (1 - h) = r + h - 1 := by ring
    have hd2 : h - (1 - r) = r + h - 1 := by ring
    have hdep_pos : 0 < r + h - 1 := by linarith
    refine ⟨hd1, hd2, ?_⟩
    rw [hd1, hd2, hps_iff (r + h - 1) (r + h - 1) s (by linarith) (by linarith)]
    have hhalf : (2 * (r + h - 1) - (r + h - 1)) / ((r + h - 1) + (r + h - 1)) = 1 / 2 := by
      have hne : (r + h - 1) + (r + h - 1) ≠ 0 := by linarith
      field_simp [hne]
      ring
    rw [hhalf]

/-! ## Section 2: `dynamics_arena` All-Strength Exchange Tie Law & Partner-Averaged Cone-to-Table Lumping -/

/-- Perturbed generator `L(g) = L₀ + g L₁` (`dynamics_hosts.py:352`). -/
def matAddScaleGen {R : Type*} [CommRing R] {N : ℕ}
    (L₀ L₁ : Fin N → Fin N → R) (g : R) : Fin N → Fin N → R :=
  fun i j => L₀ i j + g * L₁ i j

/-- 2-pair (`4`-site) partner summing matrix `S : Fin 2 → Fin 4 → ℚ` (`lumping_certificate`). -/
def cone4LumpSum : Fin 2 → Fin 4 → ℚ
  | 0 => ![1, 1, 0, 0]
  | 1 => ![0, 0, 1, 1]

/-- 2-pair (`4`-site) volume-proportional equal-density lift `E : Fin 4 → Fin 2 → ℚ`
    for radial partner volumes `(1/4, 3/4)` and `(3/4, 1/4)`. -/
def cone4EqualDensityLift : Fin 4 → Fin 2 → ℚ
  | 0 => ![1 / 4, 0]
  | 1 => ![3 / 4, 0]
  | 2 => ![0, 3 / 4]
  | 3 => ![0, 1 / 4]

/-- 4-site exterior-interior transport generator `L_cone` (`(E₀ ↔ E₁)` conductance `1`, `(I₀ ↔ I₁)` conductance `1`,
    divided by site volumes `(1/4, 3/4, 3/4, 1/4)`). -/
def cone4TransportGen : Fin 4 → Fin 4 → ℚ
  | 0 => ![-4, 0, 4 / 3, 0]
  | 1 => ![0, -4 / 3, 0, 4]
  | 2 => ![4, 0, -4 / 3, 0]
  | 3 => ![0, 4 / 3, 0, -4]

/-- Partner-averaged 2-site folded table generator `L_table = S · L_cone · E = [[-2, 2], [2, -2]]`. -/
def table2FoldedGen : Fin 2 → Fin 2 → ℚ
  | 0 => ![-2, 2]
  | 1 => ![2, -2]

/-- Monotone null benchmark field `1 / (1 + 2 x^2)` (`dynamics_hosts.py:monotone_null`). -/
def monotoneNullField (x : ℚ) : ℚ :=
  1 / (1 + 2 * x ^ 2)

/-- **Wave-8 Theorem 2 — `dynamics_arena` All-Strength Tie Law & Cone-to-Table Lumping (`dynamics_arena`)**:
    1. **Universal All-Strength Exchange Tie Law (`ties_at_every_strength`):**
       Over any commutative ring `R`, if `Q · L₁ = 0` and `Q · L₀ = M · Q`, then for **every** strength
       `g : R` and **every** order `k : ℕ`, `Q · (L₀ + g L₁)^k = M^k · Q`, so `Q · d = 0` forces
       `Q · (L₀ + g L₁)^k · d = 0` for all `g` and `k`.
    2. **Partner-Averaged Cone-to-Table Lumping vs Finite-Strength Non-Invariance (`lumping_certificate`):**
       `S · E = I₂` and `S · L_cone · E = table2FoldedGen`, yet `L_cone · E ≠ E · table2FoldedGen`
       (`equal_density_is_preserved = false`: transport drives equal-density partners apart at finite `g`).
    3. **Strict Radial Monotone Null Law (`monotone_null`):**
       For all `0 ≤ y < x` in `ℚ`, `monotoneNullField x < monotoneNullField y`, and `monotoneNullField x - monotoneNullField x = 0`. -/
theorem arena_all_strength_exchange_tie_and_cone_table_lumping.{u} :
    (∀ {R : Type u} [CommRing R] {r N : ℕ}
      (Q : Fin r → Fin N → R) (L₀ L₁ : Fin N → Fin N → R) (M : Fin r → Fin r → R),
      ObeliskSymplecticBraid.matMulGen Q L₁ = (fun _ _ => 0) →
      ObeliskSymplecticBraid.matMulGen Q L₀ = ObeliskSymplecticBraid.matMulGen M Q →
      ∀ (g : R) (k : ℕ),
        ObeliskSymplecticBraid.matMulGen Q
          (ObeliskSymplecticBraid.matPowGen (matAddScaleGen L₀ L₁ g) k) =
        ObeliskSymplecticBraid.matMulGen (ObeliskSymplecticBraid.matPowGen M k) Q ∧
        ∀ d : Fin N → R, ObeliskSymplecticBraid.matVecGen Q d = 0 →
          ObeliskSymplecticBraid.matVecGen
            (ObeliskSymplecticBraid.matMulGen Q
              (ObeliskSymplecticBraid.matPowGen (matAddScaleGen L₀ L₁ g) k)) d = 0) ∧
    (ObeliskSymplecticBraid.matMulGen cone4LumpSum cone4EqualDensityLift =
       ObeliskSymplecticBraid.matPowGen table2FoldedGen 0 ∧
     ObeliskSymplecticBraid.matMulGen
       (ObeliskSymplecticBraid.matMulGen cone4LumpSum cone4TransportGen)
       cone4EqualDensityLift = table2FoldedGen ∧
     ObeliskSymplecticBraid.matMulGen cone4TransportGen cone4EqualDensityLift ≠
       ObeliskSymplecticBraid.matMulGen cone4EqualDensityLift table2FoldedGen) ∧
    (∀ x y : ℚ, 0 ≤ y → y < x → monotoneNullField x < monotoneNullField y) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R _ r N Q L₀ L₁ M hQL1 hQL0 g k
    have hQLg : ObeliskSymplecticBraid.matMulGen Q (matAddScaleGen L₀ L₁ g) =
        ObeliskSymplecticBraid.matMulGen M Q := by
      have hsplit : ObeliskSymplecticBraid.matMulGen Q (matAddScaleGen L₀ L₁ g) =
          fun i j => ObeliskSymplecticBraid.matMulGen Q L₀ i j +
            g * ObeliskSymplecticBraid.matMulGen Q L₁ i j := by
        funext i j
        unfold ObeliskSymplecticBraid.matMulGen matAddScaleGen
        trans (∑ s : Fin N, (Q i s * L₀ s j + g * (Q i s * L₁ s j)))
        · refine Finset.sum_congr rfl ?_; intro s _; ring
        · rw [Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [hsplit, hQL1, hQL0]
      funext i j
      simp
    have hk := (ObeliskSymplecticBraid.krylov_flat_vs_curved_pair_readout_observability.{u}.1
      Q (matAddScaleGen L₀ L₁ g) M hQLg).1 k
    refine ⟨hk, ?_⟩
    intro d hQd
    have hk2 := (ObeliskSymplecticBraid.krylov_flat_vs_curved_pair_readout_observability.{u}.1
      Q (matAddScaleGen L₀ L₁ g) M hQLg).2 d (fun _ => 0) (by rw [hQd]; funext i; simp [ObeliskSymplecticBraid.matVecGen]) k
    rw [hk2]
    funext i
    simp [ObeliskSymplecticBraid.matVecGen]
  · refine ⟨?_, ?_, ?_⟩
    · funext i j
      (fin_cases i <;> fin_cases j <;>
        simp [ObeliskSymplecticBraid.matMulGen, ObeliskSymplecticBraid.matPowGen,
          cone4LumpSum, cone4EqualDensityLift, Fin.sum_univ_four]) <;>
        norm_num
    · funext i j
      (fin_cases i <;> fin_cases j <;>
        simp [ObeliskSymplecticBraid.matMulGen, cone4LumpSum, cone4TransportGen,
          cone4EqualDensityLift, table2FoldedGen, Fin.sum_univ_four]) <;>
        norm_num
    · intro heq
      have h00 := congrFun (congrFun heq 0) 0
      simp [ObeliskSymplecticBraid.matMulGen, cone4TransportGen, cone4EqualDensityLift,
        table2FoldedGen, Fin.sum_univ_four, Fin.sum_univ_two] at h00
      norm_num at h00
  · intro x y hy0 hyx
    unfold monotoneNullField
    have hx_pos : 0 < 1 + 2 * x ^ 2 := by nlinarith [sq_nonneg x]
    have hy_pos : 0 < 1 + 2 * y ^ 2 := by nlinarith [sq_nonneg y]
    rw [div_lt_div_iff₀ hx_pos hy_pos]
    nlinarith

/-! ## Section 3: Three-Color Incidence Fold over `𝔽₂² \ {0}` & Projective Fano Obstruction (`binary_fold`) -/

/-- Two-bit color alphabet `ZMod 2 × ZMod 2` (`(0,0)` unused, `(1,0),(0,1),(1,1)` = colors `1,2,3`). -/
abbrev Color2 := ZMod 2 × ZMod 2

/-- Decidable check that `c : Fin n → Color2` assigns nonzero colors summing to `(0, 0)` on every triple. -/
def isValidTripleCode {n : ℕ} (triples : List (Fin n × Fin n × Fin n)) (c : Fin n → Color2) : Bool :=
  ObeliskAlgorithm.allFin n (fun i => decide (c i ≠ (0, 0))) &&
  triples.all (fun t => decide (c t.1 + c t.2.1 + c t.2.2 = (0, 0)))

/-- 7-point, 7-line Fano projective plane `PG(2, 2)` triples from `binary_fold`. -/
def fano7Triples : List (Fin 7 × Fin 7 × Fin 7) :=
  [(0, 1, 2), (0, 3, 4), (0, 5, 6), (1, 3, 5), (1, 4, 6), (2, 3, 6), (2, 4, 5)]

/-- Nonzero vector table mapping `Fin 7` onto `(Fin 3 → ZMod 2) \ {0}` so every line of `fano7Triples` satisfies `u + v + w = 0`. -/
def fano7Vec : Fin 7 → (Fin 3 → ZMod 2)
  | 0 => ![1, 0, 0]
  | 1 => ![0, 1, 0]
  | 2 => ![1, 1, 0]
  | 3 => ![0, 0, 1]
  | 4 => ![1, 0, 1]
  | 5 => ![0, 1, 1]
  | 6 => ![1, 1, 1]

/-- Inverse lookup `(Fin 3 → ZMod 2) → Option (Fin 7)` (`0 ↦ none`, nonzero `x ↦ some idx`). -/
def fano7Idx (x : Fin 3 → ZMod 2) : Option (Fin 7) :=
  if x = ![1, 0, 0] then some 0
  else if x = ![0, 1, 0] then some 1
  else if x = ![1, 1, 0] then some 2
  else if x = ![0, 0, 1] then some 3
  else if x = ![1, 0, 1] then some 4
  else if x = ![0, 1, 1] then some 5
  else if x = ![1, 1, 1] then some 6
  else none

/-- **Wave-8 Theorem 3 — Three-Color Incidence Fold over `𝔽₂² \ {0}` & Fano Projective Obstruction (`binary_fold`)**:
    1. **Nonzero Zero-Sum ↔ Rainbow 3-Coloring Equivalence:** Three nonzero elements of `Color2` sum to `(0, 0)`
       **iff** they are pairwise distinct.
    2. **Single-Triangle Count `6` & Two-Shared-Edge Forced Equality (`pair = [2, 3]`):**
       `[(0, 1, 2)]` on `Fin 3` has `6` valid codes; `[(0, 1, 2), (0, 1, 3)]` on `Fin 4` has `6` valid codes
       and forces `c 2 = c 3` on every valid code.
    3. **Universal `𝔽₂^d` (`3 ≤ d`) Dimension Obstruction & 7-Line Fano `count = 0`:**
       For every `d ≥ 3`, no additive map `f : (Fin d → ZMod 2) → Color2` can send every nonzero vector to
       a nonzero color; consequently `fano7Triples` has **zero** valid 3-label codes (`¬ ∃ c, isValidTripleCode fano7Triples c = true`). -/
theorem three_color_incidence_fold_and_fano_obstruction :
    (∀ u v w : Color2, u ≠ (0, 0) → v ≠ (0, 0) → w ≠ (0, 0) →
      (u + v + w = (0, 0) ↔ (u ≠ v ∧ v ≠ w ∧ u ≠ w))) ∧
    (Fintype.card {c : Fin 3 → Color2 // isValidTripleCode [(0, 1, 2)] c = true} = 6 ∧
     Fintype.card {c : Fin 4 → Color2 // isValidTripleCode [(0, 1, 2), (0, 1, 3)] c = true} = 6 ∧
     ∀ c : Fin 4 → Color2, isValidTripleCode [(0, 1, 2), (0, 1, 3)] c = true → c 2 = c 3) ∧
    ((∀ {d : ℕ}, 3 ≤ d →
        ¬ ∃ f : (Fin d → ZMod 2) → Color2,
          (∀ x : Fin d → ZMod 2, x ≠ 0 → f x ≠ (0, 0)) ∧
          (∀ x y : Fin d → ZMod 2, f (x + y) = f x + f y)) ∧
     (¬ ∃ c : Fin 7 → Color2, isValidTripleCode fano7Triples c = true)) := by
  have hrain : ∀ u v w : Color2, u ≠ (0, 0) → v ≠ (0, 0) → w ≠ (0, 0) →
      (u + v + w = (0, 0) ↔ (u ≠ v ∧ v ≠ w ∧ u ≠ w)) := by
    rintro ⟨u1, u2⟩ ⟨v1, v2⟩ ⟨w1, w2⟩
    fin_cases u1 <;> fin_cases u2 <;> fin_cases v1 <;> fin_cases v2 <;> fin_cases w1 <;> fin_cases w2 <;> decide
  have hself_c2 : ∀ p : Color2, p + p = 0 := by decide
  have h0_c2 : ((0 : ZMod 2), (0 : ZMod 2)) = (0 : Color2) := rfl
  have hpig : ∀ {d : ℕ}, 3 ≤ d →
      ¬ ∃ f : (Fin d → ZMod 2) → Color2,
        (∀ x : Fin d → ZMod 2, x ≠ 0 → f x ≠ (0, 0)) ∧
        (∀ x y : Fin d → ZMod 2, f (x + y) = f x + f y) := by
    intro d hd ⟨f, hnz, hadd⟩
    have hcard_lt : Fintype.card Color2 < Fintype.card (Fin d → ZMod 2) := by
      have hc1 : Fintype.card Color2 = 4 := by decide
      have hc2 : Fintype.card (Fin d → ZMod 2) = 2 ^ d := by
        rw [Fintype.card_fun, ZMod.card, Fintype.card_fin]
      have hpow : 8 ≤ 2 ^ d :=
        le_trans (by decide : 8 ≤ 2 ^ 3) (Nat.pow_le_pow_right (by decide) hd)
      rw [hc1, hc2]
      omega
    rcases Fintype.exists_ne_map_eq_of_card_lt f hcard_lt with ⟨u, v, huv_ne, hf_eq⟩
    have hsum_ne : u + v ≠ 0 := by
      intro h0
      apply huv_ne
      funext i
      have hi := congrFun h0 i
      dsimp at hi
      have hself_z2 : ∀ b : ZMod 2, b + b = 0 := fun b => by fin_cases b <;> decide
      calc u i = (u i + v i) + v i := by rw [add_assoc, hself_z2 (v i), add_zero]
        _ = 0 + v i := by rw [hi]
        _ = v i := zero_add _
    have hf_sum : f (u + v) = (0, 0) := by
      rw [hadd u v, hf_eq, h0_c2]
      exact hself_c2 (f v)
    exact hnz (u + v) hsum_ne hf_sum
  have htri_eq : {p : Color2 × Color2 // p.1 ≠ (0, 0) ∧ p.2 ≠ (0, 0) ∧ p.1 ≠ p.2} ≃
      {c : Fin 3 → Color2 // isValidTripleCode [(0, 1, 2)] c = true} :=
    { toFun := fun ⟨⟨u, v⟩, huv⟩ =>
        ⟨![u, v, u + v], by
          revert huv; rcases u with ⟨u1, u2⟩; rcases v with ⟨v1, v2⟩
          fin_cases u1 <;> fin_cases u2 <;> fin_cases v1 <;> fin_cases v2 <;> decide⟩
      invFun := fun ⟨c, hc⟩ =>
        ⟨(c 0, c 1), by
          unfold isValidTripleCode at hc
          simp only [Bool.and_eq_true, ObeliskAlgorithm.allFin_iff, List.all_cons, List.all_nil,
            decide_eq_true_eq] at hc
          rcases hc with ⟨hnz, hsum, _⟩
          dsimp
          exact ⟨hnz 0, hnz 1, ((hrain (c 0) (c 1) (c 2) (hnz 0) (hnz 1) (hnz 2)).mp hsum).1⟩⟩
      left_inv := fun ⟨⟨_, _⟩, _⟩ => rfl
      right_inv := fun ⟨c, hc⟩ => by
        unfold isValidTripleCode at hc
        simp only [Bool.and_eq_true, List.all_cons, List.all_nil, decide_eq_true_eq] at hc
        rcases hc with ⟨_, hsum, _⟩
        rw [h0_c2] at hsum
        have hc2 : c 0 + c 1 = c 2 := by
          calc c 0 + c 1 = (c 0 + c 1 + c 2) + c 2 := by
                rw [add_assoc (c 0 + c 1) (c 2) (c 2), hself_c2 (c 2), add_zero]
            _ = c 2 := by rw [hsum, zero_add]
        apply Subtype.ext; funext i; fin_cases i
        · rfl
        · rfl
        · exact hc2 }
  have h2sh_eq : {p : Color2 × Color2 // p.1 ≠ (0, 0) ∧ p.2 ≠ (0, 0) ∧ p.1 ≠ p.2} ≃
      {c : Fin 4 → Color2 // isValidTripleCode [(0, 1, 2), (0, 1, 3)] c = true} :=
    { toFun := fun ⟨⟨u, v⟩, huv⟩ =>
        ⟨![u, v, u + v, u + v], by
          revert huv; rcases u with ⟨u1, u2⟩; rcases v with ⟨v1, v2⟩
          fin_cases u1 <;> fin_cases u2 <;> fin_cases v1 <;> fin_cases v2 <;> decide⟩
      invFun := fun ⟨c, hc⟩ =>
        ⟨(c 0, c 1), by
          unfold isValidTripleCode at hc
          simp only [Bool.and_eq_true, ObeliskAlgorithm.allFin_iff, List.all_cons, List.all_nil,
            decide_eq_true_eq] at hc
          rcases hc with ⟨hnz, hsum, _, _⟩
          dsimp
          exact ⟨hnz 0, hnz 1, ((hrain (c 0) (c 1) (c 2) (hnz 0) (hnz 1) (hnz 2)).mp hsum).1⟩⟩
      left_inv := fun ⟨⟨_, _⟩, _⟩ => rfl
      right_inv := fun ⟨c, hc⟩ => by
        unfold isValidTripleCode at hc
        simp only [Bool.and_eq_true, List.all_cons, List.all_nil, decide_eq_true_eq] at hc
        rcases hc with ⟨_, hsum2, hsum3, _⟩
        rw [h0_c2] at hsum2 hsum3
        have hc2 : c 0 + c 1 = c 2 := by
          calc c 0 + c 1 = (c 0 + c 1 + c 2) + c 2 := by
                rw [add_assoc (c 0 + c 1) (c 2) (c 2), hself_c2 (c 2), add_zero]
            _ = c 2 := by rw [hsum2, zero_add]
        have hc3 : c 0 + c 1 = c 3 := by
          calc c 0 + c 1 = (c 0 + c 1 + c 3) + c 3 := by
                rw [add_assoc (c 0 + c 1) (c 3) (c 3), hself_c2 (c 3), add_zero]
            _ = c 3 := by rw [hsum3, zero_add]
        apply Subtype.ext; funext i; fin_cases i
        · rfl
        · rfl
        · exact hc2
        · exact hc3 }
  refine ⟨hrain, ⟨by rw [← Fintype.card_congr htri_eq]; decide,
                  by rw [← Fintype.card_congr h2sh_eq]; decide, ?_⟩, ⟨hpig, ?_⟩⟩
  · intro c hc
    unfold isValidTripleCode at hc
    simp only [Bool.and_eq_true, ObeliskAlgorithm.allFin_iff, List.all_cons, List.all_nil,
      decide_eq_true_eq] at hc
    rcases hc with ⟨_, h1, h2, _⟩
    rw [h0_c2] at h1 h2
    calc c 2 = (c 0 + c 1) + (c 0 + c 1 + c 2) := by
          rw [← add_assoc (c 0 + c 1) (c 0 + c 1) (c 2), hself_c2 (c 0 + c 1), zero_add]
      _ = (c 0 + c 1) + (c 0 + c 1 + c 3) := by rw [h1, h2]
      _ = c 3 := by
          rw [← add_assoc (c 0 + c 1) (c 0 + c 1) (c 3), hself_c2 (c 0 + c 1), zero_add]
  · rintro ⟨c, hc⟩
    unfold isValidTripleCode fano7Triples at hc
    simp only [Bool.and_eq_true, ObeliskAlgorithm.allFin_iff, List.all_cons, List.all_nil,
      decide_eq_true_eq] at hc
    rcases hc with ⟨hnz, l1, l2, l3, l4, _, _, _, _⟩
    have h01 : c 0 ≠ c 1 := ((hrain (c 0) (c 1) (c 2) (hnz 0) (hnz 1) (hnz 2)).mp l1).1
    have h03 : c 0 ≠ c 3 := ((hrain (c 0) (c 3) (c 4) (hnz 0) (hnz 3) (hnz 4)).mp l2).1
    have h13 : c 1 ≠ c 3 := ((hrain (c 1) (c 3) (c 5) (hnz 1) (hnz 3) (hnz 5)).mp l4).1
    have h013 : c 0 + c 1 + c 3 = (0, 0) :=
      (hrain (c 0) (c 1) (c 3) (hnz 0) (hnz 1) (hnz 3)).mpr ⟨h01, h13, h03⟩
    rw [h0_c2] at l3 l4 h013
    have hc0_eq_c5 : c 0 = c 5 := by
      calc c 0 = (c 0 + c 1 + c 3) + (c 1 + c 3) := by
            have hcancel : (c 1 + c 3) + (c 1 + c 3) = 0 := hself_c2 (c 1 + c 3)
            calc c 0 = c 0 + ((c 1 + c 3) + (c 1 + c 3)) := by rw [hcancel, add_zero]
              _ = (c 0 + c 1 + c 3) + (c 1 + c 3) := by abel
        _ = 0 + (c 1 + c 3) := by rw [h013]
        _ = (c 1 + c 3) + (c 1 + c 3 + c 5) := by rw [l4, zero_add, add_zero]
        _ = c 5 := by
            rw [← add_assoc (c 1 + c 3) (c 1 + c 3) (c 5), hself_c2 (c 1 + c 3), zero_add]
    have hc6_zero : c 6 = (0, 0) := by
      rw [h0_c2]
      calc c 6 = c 0 + c 5 + c 6 := by
            rw [hc0_eq_c5, hself_c2 (c 5), zero_add]
        _ = 0 := l3
    exact hnz 6 hc6_zero

/-! ## Section 4: Infinite Unary Automaton Eventual Agreement & Periodic Violation (`asymptotic_orthogonality`) -/

/-- Synchronous unary automaton disagreement `D(q, n)` from `orthogonal.py:eventual`. -/
def unaryDisagree {S : Type*} (both testOnly stageOnly : S → S) (diff : S → Bool)
    (s₀ : S) (q n : ℕ) : Bool :=
  if q ≤ n then diff (stageOnly^[n - q] (both^[q] s₀))
  else diff (testOnly^[q - n] (both^[n] s₀))

/-- **Wave-8 Theorem 4 — Infinite Unary Eventual Agreement & Periodic Violation Dichotomy (`asymptotic_orthogonality`)**:
    1. **Safe-Tail Eventual Agreement Law:** If `stageOnly^[k₀] (both^[q] s₀)` enters a `stageOnly`-invariant
       safe set `Safe : S → Prop` (`∀ s, Safe s → diff s = false ∧ Safe (stageOnly s)`), then
       `unaryDisagree both testOnly stageOnly diff s₀ q n = false` for **all** `n ≥ q + k₀`.
    2. **Periodic-Cycle Infinite Violation Law (`violating_progression`):** Conversely, if
       `s_c = stageOnly^[c] (both^[q] s₀)` lies on a positive-period `stageOnly`-cycle
       `stageOnly^[p] s_c = s_c` (`1 ≤ p`) with `diff s_c = true`, then `unaryDisagree ... q (q + c + p * m) = true`
       for **every** `m : ℕ` (so no eventual-agreement threshold `N_q` exists!).
    3. **Concrete 2-State `asymptotic_orthogonality` Receipt (`uniform_threshold = 1`):**
       On `Fin 2` with `both = testOnly = stageOnly = ![1, 1]` and `diff = ![true, false]`,
       `D(0, 0) = true` while `D(q, n) = false` for **every** `q : ℕ` and **every** `n ≥ 1`. -/
theorem infinite_unary_eventual_agreement_and_periodic_violation.{u} :
    (∀ {S : Type u} (both testOnly stageOnly : S → S) (diff : S → Bool) (s₀ : S)
      (Safe : S → Prop),
      (∀ s : S, Safe s → diff s = false ∧ Safe (stageOnly s)) →
      ∀ (q k₀ : ℕ), Safe (stageOnly^[k₀] (both^[q] s₀)) →
        ∀ n : ℕ, q + k₀ ≤ n → unaryDisagree both testOnly stageOnly diff s₀ q n = false) ∧
    (∀ {S : Type u} (both testOnly stageOnly : S → S) (diff : S → Bool) (s₀ : S)
      (q c p : ℕ), 1 ≤ p →
      stageOnly^[p] (stageOnly^[c] (both^[q] s₀)) = stageOnly^[c] (both^[q] s₀) →
      diff (stageOnly^[c] (both^[q] s₀)) = true →
      (∀ m : ℕ, unaryDisagree both testOnly stageOnly diff s₀ q (q + c + p * m) = true) ∧
      (¬ ∃ N_q : ℕ, ∀ n : ℕ, N_q ≤ n →
        unaryDisagree both testOnly stageOnly diff s₀ q n = false)) ∧
    (unaryDisagree (![1, 1] : Fin 2 → Fin 2) ![1, 1] ![1, 1] ![true, false] 0 0 0 = true ∧
     ∀ (q n : ℕ), 1 ≤ n →
       unaryDisagree (![1, 1] : Fin 2 → Fin 2) ![1, 1] ![1, 1] ![true, false] 0 q n = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro S both testOnly stageOnly diff s₀ Safe hSafe q k₀ hinit n hn
    have hSafe_iter : ∀ (d : ℕ) {s : S}, Safe s → Safe (stageOnly^[d] s) := by
      intro d
      induction d with
      | zero => intro s hs; exact hs
      | succ d ih =>
        intro s hs
        rw [Function.iterate_succ_apply']
        exact (hSafe _ (ih hs)).2
    unfold unaryDisagree
    have hqn : q ≤ n := by omega
    split
    · next _ =>
      have hsplit : n - q = (n - q - k₀) + k₀ := by omega
      rw [hsplit, Function.iterate_add_apply]
      exact (hSafe _ (hSafe_iter (n - q - k₀) hinit)).1
    · next hnot => exact False.elim (hnot hqn)
  · intro S both testOnly stageOnly diff s₀ q c p hp hcyc hdiff
    have hprog : ∀ m : ℕ,
        stageOnly^[c + p * m] (both^[q] s₀) = stageOnly^[c] (both^[q] s₀) := by
      intro m
      induction m with
      | zero => simp
      | succ m ih =>
        have hrew : c + p * (m + 1) = p + (c + p * m) := by ring
        rw [hrew, Function.iterate_add_apply, ih, hcyc]
    have hall : ∀ m : ℕ,
        unaryDisagree both testOnly stageOnly diff s₀ q (q + c + p * m) = true := by
      intro m
      unfold unaryDisagree
      have hle : q ≤ q + c + p * m := by omega
      split
      · next _ =>
        have hsub : q + c + p * m - q = c + p * m := by omega
        rw [hsub, hprog m, hdiff]
      · next hnot => exact False.elim (hnot hle)
    refine ⟨hall, ?_⟩
    rintro ⟨N_q, hNq⟩
    have hm_ge : q + c + p * N_q ≥ N_q := by
      have hpm : N_q ≤ p * N_q := Nat.le_mul_of_pos_left N_q (by omega)
      omega
    have hfalse := hNq (q + c + p * N_q) hm_ge
    rw [hall N_q] at hfalse
    exact absurd hfalse (by decide)
  · refine ⟨by decide, ?_⟩
    intro q n hn
    have hconst : ∀ (k : ℕ) (s : Fin 2), 1 ≤ k → (![1, 1] : Fin 2 → Fin 2)^[k] s = 1 := by
      intro k
      induction k with
      | zero => intro _ hk; omega
      | succ k ih =>
        intro s _
        cases k with
        | zero => fin_cases s <;> rfl
        | succ k' =>
          rw [Function.iterate_succ_apply']
          have h1 := ih s (by omega)
          rw [h1]
          rfl
    unfold unaryDisagree
    split
    · next hle =>
      by_cases hq0 : q = 0
      · rw [hq0, Nat.sub_zero, Function.iterate_zero_apply, hconst n 0 hn]; rfl
      · have hbq : (![1, 1] : Fin 2 → Fin 2)^[q] 0 = 1 := hconst q 0 (by omega)
        rw [hbq]
        by_cases hnq0 : n - q = 0
        · rw [hnq0]; rfl
        · rw [hconst (n - q) 1 (by omega)]; rfl
    · next hgt =>
      have hbn : (![1, 1] : Fin 2 → Fin 2)^[n] 0 = 1 := hconst n 0 hn
      rw [hbn, hconst (q - n) 1 (by omega)]
      rfl

/-! ## Section 5: Monotone Menu Intersection & Witness-Closure Soundness (`core_beta_menu`) -/

/-- Admissible witness intersection for a Boolean move menu `menu : Fin m → Bool` (`source_adapters.py:beta`). -/
def menuMeet {U : Type*} [Fintype U] [DecidableEq U] {m : ℕ}
    (A : Fin m → Finset U) (menu : Fin m → Bool) : Finset U :=
  Finset.univ.filter (fun u => ∀ i : Fin m, menu i = true → u ∈ A i)

/-- Pointwise Boolean menu containment `μ₁ ⊆ μ₂`. -/
def menuLe {m : ℕ} (μ₁ μ₂ : Fin m → Bool) : Prop :=
  ∀ i : Fin m, μ₁ i = true → μ₂ i = true

/-- Concrete 3-move accepting subsets on `Fin 4` matching `core_beta_menu` (`accepting_masks = [13, 11, 7]`). -/
def betaAccepting4 : Fin 3 → Finset (Fin 4)
  | 0 => {0, 2, 3}
  | 1 => {0, 1, 3}
  | 2 => {0, 1, 2}

/-- **Wave-8 Theorem 5 — Monotone Menu Intersection & Witness-Closure Soundness (`core_beta_menu`)**:
    1. **Exact Antitone Lattice Law:** `menuLe μ₁ μ₂ → menuMeet A μ₂ ⊆ menuMeet A μ₁`.
    2. **Downward Feasibility & Upward Infeasibility Witness Soundness:**
       - If `q` is feasible (`(menuMeet A q).Nonempty`) and `menuLe μ q`, then `(menuMeet A μ).Nonempty`.
       - If `q` is infeasible (`menuMeet A q = ∅`) and `menuLe q μ`, then `menuMeet A μ = ∅`.
    3. **Concrete `core_beta_menu` Receipt Match:** On `betaAccepting4`, menus `[0, 1, 3, 7]`
       (`![false,false,false]`, `![true,false,false]`, `![true,true,false]`, `![true,true,true]`)
       have admissible witness counts `(4, 3, 2, 1)` with unique universal survivor `{0}` at menu `7`. -/
theorem menu_intersection_antitone_and_witness_closures.{u} :
    (∀ {U : Type u} [Fintype U] [DecidableEq U] {m : ℕ}
      (A : Fin m → Finset U) (μ₁ μ₂ : Fin m → Bool),
      menuLe μ₁ μ₂ → menuMeet A μ₂ ⊆ menuMeet A μ₁) ∧
    (∀ {U : Type u} [Fintype U] [DecidableEq U] {m : ℕ}
      (A : Fin m → Finset U) (μ q : Fin m → Bool),
      ((menuMeet A q).Nonempty → menuLe μ q → (menuMeet A μ).Nonempty) ∧
      (menuMeet A q = ∅ → menuLe q μ → menuMeet A μ = ∅)) ∧
    ((menuMeet betaAccepting4 ![false, false, false]).card = 4 ∧
     (menuMeet betaAccepting4 ![true, false, false]).card = 3 ∧
     (menuMeet betaAccepting4 ![true, true, false]).card = 2 ∧
     menuMeet betaAccepting4 ![true, true, true] = {0}) := by
  have hanti : ∀ {U : Type u} [Fintype U] [DecidableEq U] {m : ℕ}
      (A : Fin m → Finset U) (μ₁ μ₂ : Fin m → Bool),
      menuLe μ₁ μ₂ → menuMeet A μ₂ ⊆ menuMeet A μ₁ := by
    intro U _ _ m A μ₁ μ₂ hle u hu
    simp only [menuMeet, Finset.mem_filter, Finset.mem_univ, true_and] at hu ⊢
    intro i hi
    exact hu i (hle i hi)
  refine ⟨hanti, ?_, by decide⟩
  intro U _ _ m A μ q
  refine ⟨?_, ?_⟩
  · intro hne hle
    exact hne.mono (hanti A μ q hle)
  · intro hemp hle
    exact Finset.subset_empty.mp (hemp ▸ hanti A q μ hle)

/-! ## Axiom Audit -/

#print axioms two_port_game_ess_closed_form_swap_covariance_and_meridian_half
#print axioms arena_all_strength_exchange_tie_and_cone_table_lumping
#print axioms three_color_incidence_fold_and_fano_obstruction
#print axioms infinite_unary_eventual_agreement_and_periodic_violation
#print axioms menu_intersection_antitone_and_witness_closures

end Lane3.ObeliskArenaESS
