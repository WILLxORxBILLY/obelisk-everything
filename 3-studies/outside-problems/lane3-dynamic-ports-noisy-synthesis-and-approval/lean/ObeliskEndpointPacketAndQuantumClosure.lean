import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import ObeliskQuantumCodesAndKrylovClosure
import ObeliskGramTermsAndInterpolationClosure

set_option autoImplicit false

namespace Lane3.ObeliskEndpointQuantum

/-!
# Breakthrough 14 (Wave 10): Overlapping Endpoint Records & Cross-Seed Pinning (`endpoint_records`), Eisenstein `ℤ[ω]` Phase-Switch Click Law & Odd-Cycle Unilateral Obstruction (`joint_repair`), Exact-3-Cover Packet Histories Dichotomy (`packet_histories`), Helstrom Dephasing / `ℚ(i)` Pancharatnam Holonomy / Unistochastic Shadow (`quantum*` + `dynamics_host`), & Cantor Stage / Opposite-Escape Panel Duality (`orthogonality_stage` + `duality_study`)

Kernelizes five Wave-10 theorems uncovered by forcibly driving `obelisk-local`'s `endpoint_records`,
`joint_repair`, `packet_histories`, `duality_study` (`duality.py`), `orthogonality_stage`
(`stages.py`), `dynamics_host` (`dynamics.py`), and `quantum` / `quantum_holonomy` / `quantum_shadow`
(`quantum.py`) alongside `obelisk-core` Steps 60–63 (`64 / 64` full engine capacity):

1. **Overlapping Endpoint Records `S₃` Exterior Corner Law & Cross-Seed Subsingleton Pinning
   (`overlapping_endpoint_records_s3_corners_and_cross_seed_pinning`):**
   - For rational depth seed `a < b`, the interior rival `((a,b), (a,b), (b,a))` shares both marginal
     multisets `{b,a,a}` and `{a,b,b}` yet violates exteriority `x ≤ y`.
   - Three exterior points satisfy the marginal multisets **iff** they form a permutation of the three
     exterior corners `{(a,a), (b,b), (a,b)}` (`6` realizations).
   - For any two distinct valid seeds `(a₁, b₁) ≠ (a₂, b₂)` (`a_k < b_k`), the corner intersection
     `extCorners a₁ b₁ ∩ extCorners a₂ b₂` has cardinality `≤ 1` (subsingleton), uniquely pinning
     every label shared across distinct depth seeds (`[(1/4, 3/4), (1/4, 1/2)] ↦ {(1/4, 1/4)}`).
2. **Eisenstein `ℤ[ω]` Phase-Switch Click Determinant Law & Odd-Triangle Unilateral Obstruction
   (`joint_repair_eisenstein_phase_click_law_and_odd_cycle_unilateral_obstruction`):**
   - Over Eisenstein roots `1, ω, ω² = -1 - ω` (`N(u + v ω) = u² - u v + v²`), `colorGain c₁ c₂` is
     `0` when `c₁ = c₂` and `3` when `c₁ ≠ c₂`; the two signed interferometer arms produce click
     response determinant `click / 6`, calibrated raw score `12 * det² = click² / 3` (`raw = 0 ↔ c₁ = c₂`,
     with degree floor `raw ≥ 1 / (108 m⁴)` when `c₁ ≠ c₂`), and normalized score `∈ {0, 3}`.
   - Any residual 2-uniform graph containing a triangle `(r, s, q)` possesses no 2-coloring, blocking
     every unilateral single-cover deletion in `joint_repair`.
3. **Packet Histories Exact-3-Cover Cyclic Dichotomy, Neutral Blindness, & Early/Signed Separation
   (`packet_histories_x3c_dichotomy_neutral_blindness_and_early_signed_separation`):**
   - In `packets.reduction(q, triples, uniform=True)` (`q ≥ 1`), every valid unit-counter history `H`
     is cyclically locked: either all `3q` early packets `z_i` are chosen (forcing all `q` packets `c_j`
     and zero `x_k`, size `4q`) or all `3q` late packets `b_i` are chosen (forcing zero `c_j` and
     exactly `q` triples `x_k` forming an Exact-3-Cover, ALSO size `4q`).
   - Consequently, `neutral` measurement equals `(4q) / n` on **every** valid history (`100%` blind),
     `early` equals `(4q)/n` on baseline vs `0` on X3C (separated by 1-packet inspection `b₀`), and
     `signed` separates baseline from X3C by exact positive gap `12 q² / n²`.
4. **Helstrom `Z`-Fold Dephasing Contraction, `ℚ(i)` Pancharatnam Octant Holonomy, & Unistochastic Shadow
   (`helstrom_dephasing_contraction_pancharatnam_octant_holonomy_and_unistochastic_shadow`):**
   - `zFold` preserves `|0⟩⟨0|` probe Born readings on `(|0⟩⟨0|, |+⟩⟨+|)` while contracting `4 det Δ`
     from `-1/2` to `-1/4` (rational Helstrom success `3/4`).
   - Over `QGauss` (`ℚ(i)`), scaled Bloch octant projectors `Q₀, Q₁, Q₂` satisfy `Q_k² = 2 Q_k`,
     `Q_k† = Q_k`, `Q₀ Q₂ Q₁ Q₀ = (2 - 2i) Q₀`, and `Q₀ Q₁ Q₂ Q₀ = (2 + 2i) Q₀` (opposite `∓π/4`
     quarter-turn phases).
   - Symmetric `2 × 2` unistochastic channels `sym2Mat μ` satisfy `sym2Mat a · sym2Mat b = sym2Mat (a b)`
     and possess a column-stochastic divider `X · sym2Mat μ₁ = sym2Mat μ₂` (`μ₁ ≠ 0`) **iff** `|μ₂| ≤ |μ₁|`.
5. **Cantor Stage Triangular Unpairing Bijection & Opposite-Answer Panel Escape Duality
   (`cantor_stage_unpairing_bijection_and_panel_opposite_escape_iff`):**
   - Exact round-trip bijection `cantorUnpair (cantorPair a b) = (a, b)` and
     `cantorPair (cantorUnpair z).1 (cantorUnpair z).2 = z` on `ℕ` (`stages.py:unpair`), paired with
     `duality_study`'s finite-panel decoder existence biconditional `∃ D ↔ ¬ hasOppositeEscape T y`.
-/

/-! ## Section 1: Overlapping Endpoint Records & Cross-Seed Pinning (`endpoint_records`) -/

/-- Three exterior corners `{(a, a), (b, b), (a, b)}` of a depth seed `a < b` (`records.py:16`). -/
def extCorners (a b : ℚ) : Set (ℚ × ℚ) :=
  {(a, a), (b, b), (a, b)}

/-- Single-occurrence predicate for multiset `[u, v, v]` (`Endpoint.once`). -/
def once3 {α : Type*} (u v x y z : α) : Prop :=
  (x = u ∧ y = v ∧ z = v) ∨ (x = v ∧ y = u ∧ z = v) ∨ (x = v ∧ y = v ∧ z = u)

/-- Radial multiset `[b, a, a]` and vertical multiset `[a, b, b]` (`records.py:20–24`). -/
def matchesMargins (a b : ℚ) (p q r : ℚ × ℚ) : Prop :=
  once3 b a p.1 q.1 r.1 ∧ once3 a b p.2 q.2 r.2

/-- Exteriority predicate `x ≤ y` in `(x, y)` coordinates (`r = y`, `h = 1 - x`, so `1 - h ≤ r`). -/
def isExteriorPair (p : ℚ × ℚ) : Prop :=
  p.1 ≤ p.2

private lemma min_max_of_two_corners {a b : ℚ} (hab : a < b) {p q : ℚ × ℚ}
    (hp : p ∈ extCorners a b) (hq : q ∈ extCorners a b) (hne : p ≠ q) :
    min (min p.1 p.2) (min q.1 q.2) = a ∧ max (max p.1 p.2) (max q.1 q.2) = b := by
  rcases hp with rfl | rfl | rfl <;> rcases hq with rfl | rfl | rfl
  · exact absurd rfl hne
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · exact absurd rfl hne
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · dsimp; constructor <;> simp only [min_def, max_def] <;> split_ifs <;> linarith
  · exact absurd rfl hne

/-- **Wave-10 Theorem 1 (`endpoint_records` `S₃` Corner Law & Cross-Seed Pinning)**:
    1. The interior rival `((a,b), (a,b), (b,a))` satisfies `matchesMargins a b` yet fails exteriority.
    2. For `a < b`, three exterior pairs satisfy `matchesMargins a b p q r` **iff** `{p, q, r}` are
       pairwise distinct elements of `extCorners a b` (`|S₃| = 6` permutations).
    3. For any two distinct valid seeds `(a₁, b₁) ≠ (a₂, b₂)` (`a₁ < b₁`, `a₂ < b₂`),
       `extCorners a₁ b₁ ∩ extCorners a₂ b₂` contains at most one cell, uniquely pinning label `0`
       on seeds `(1/4, 3/4)` and `(1/4, 1/2)` to `(1/4, 1/4)`. -/
theorem overlapping_endpoint_records_s3_corners_and_cross_seed_pinning :
    (∀ a b : ℚ, a < b →
      matchesMargins a b (a, b) (a, b) (b, a) ∧ ¬ isExteriorPair (b, a)) ∧
    (∀ (a b : ℚ), a < b → ∀ p q r : ℚ × ℚ,
      (matchesMargins a b p q r ∧ isExteriorPair p ∧ isExteriorPair q ∧ isExteriorPair r) ↔
        (p ∈ extCorners a b ∧ q ∈ extCorners a b ∧ r ∈ extCorners a b ∧
         p ≠ q ∧ q ≠ r ∧ p ≠ r)) ∧
    (Fintype.card (Equiv.Perm (Fin 3)) = 6) ∧
    (∀ (a₁ b₁ a₂ b₂ : ℚ), a₁ < b₁ → a₂ < b₂ → (a₁, b₁) ≠ (a₂, b₂) →
      ∀ p q : ℚ × ℚ,
        p ∈ extCorners a₁ b₁ ∩ extCorners a₂ b₂ →
        q ∈ extCorners a₁ b₁ ∩ extCorners a₂ b₂ →
        p = q) ∧
    (extCorners (1 / 4) (3 / 4) ∩ extCorners (1 / 4) (1 / 2) = {(1 / 4, 1 / 4)}) := by
  refine ⟨?_, ?_, by decide, ?_, ?_⟩
  · intro a b hab
    refine ⟨⟨Or.inr (Or.inr ⟨rfl, rfl, rfl⟩), Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩, ?_⟩
    unfold isExteriorPair
    dsimp
    linarith
  · intro a b hab p q r
    have hne_ab : a ≠ b := ne_of_lt hab
    rcases p with ⟨px, py⟩
    rcases q with ⟨qx, qy⟩
    rcases r with ⟨rx, ry⟩
    constructor
    · rintro ⟨⟨hx, hy⟩, hp, hq, hr⟩
      unfold isExteriorPair at hp hq hr
      dsimp at hx hy hp hq hr
      rcases hx with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        rcases hy with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
      · linarith
      · refine ⟨Or.inr (Or.inl rfl), Or.inl rfl, Or.inr (Or.inr rfl), ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · refine ⟨Or.inr (Or.inl rfl), Or.inr (Or.inr rfl), Or.inl rfl, ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · refine ⟨Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl), ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · linarith
      · refine ⟨Or.inr (Or.inr rfl), Or.inr (Or.inl rfl), Or.inl rfl, ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · refine ⟨Or.inl rfl, Or.inr (Or.inr rfl), Or.inr (Or.inl rfl), ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · refine ⟨Or.inr (Or.inr rfl), Or.inl rfl, Or.inr (Or.inl rfl), ?_, ?_, ?_⟩ <;>
          intro heq <;> cases heq <;> exact hne_ab rfl
      · linarith
    · rintro ⟨hp, hq, hr, hpq, hqr, hpr⟩
      rcases hp with h1 | h1 | h1 <;> rcases hq with h2 | h2 | h2 <;> rcases hr with h3 | h3 | h3 <;>
        cases h1 <;> cases h2 <;> cases h3
      all_goals
        try (exfalso; exact hpq rfl)
        try (exfalso; exact hqr rfl)
        try (exfalso; exact hpr rfl)
      all_goals
        dsimp only [matchesMargins, once3, isExteriorPair]
        refine ⟨?_, by linarith, by linarith, by linarith⟩
      all_goals
        first
        | exact ⟨Or.inl ⟨rfl, rfl, rfl⟩, Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)⟩
        | exact ⟨Or.inl ⟨rfl, rfl, rfl⟩, Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩
        | exact ⟨Or.inr (Or.inl ⟨rfl, rfl, rfl⟩), Or.inl ⟨rfl, rfl, rfl⟩⟩
        | exact ⟨Or.inr (Or.inl ⟨rfl, rfl, rfl⟩), Or.inr (Or.inr ⟨rfl, rfl, rfl⟩)⟩
        | exact ⟨Or.inr (Or.inr ⟨rfl, rfl, rfl⟩), Or.inl ⟨rfl, rfl, rfl⟩⟩
        | exact ⟨Or.inr (Or.inr ⟨rfl, rfl, rfl⟩), Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)⟩
  · intro a₁ b₁ a₂ b₂ h1 h2 hseed p q hp hq
    by_contra hpq
    have ⟨ha1, hb1⟩ := min_max_of_two_corners h1 hp.1 hq.1 hpq
    have ⟨ha2, hb2⟩ := min_max_of_two_corners h2 hp.2 hq.2 hpq
    apply hseed
    exact Prod.ext (ha1.symm.trans ha2) (hb1.symm.trans hb2)
  · ext ⟨x, y⟩
    simp only [extCorners, Set.mem_inter_iff, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, h2⟩
      rcases h1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
        rcases h2 with ⟨h3, h4⟩ | ⟨h3, h4⟩ | ⟨h3, h4⟩ <;>
        first | exact ⟨rfl, rfl⟩ | linarith
    · rintro ⟨rfl, rfl⟩
      norm_num

/-! ## Section 2: Eisenstein `ℤ[ω]` Phase-Switch Click Law & Unilateral Obstruction (`joint_repair`) -/

/-- Eisenstein cube roots of unity `1, ω, ω² = -1 - ω` in `(1, ω)` coordinates (`phase.py:61`). -/
def eisensteinRoot : Fin 3 → ℚ × ℚ :=
  ![(1, 0), (0, 1), (-1, -1)]

/-- Quadratic Eisenstein norm `N(u + v ω) = u² - u v + v²` (`phase.py:63`). -/
def eisensteinNorm (u : ℚ × ℚ) : ℚ :=
  u.1 ^ 2 - u.1 * u.2 + u.2 ^ 2

/-- Pairwise 3-color Eisenstein gain `N(root(c₁) - root(c₂))` (`0` if equal, `3` if distinct). -/
def colorGain (c₁ c₂ : Fin 3) : ℚ :=
  eisensteinNorm ((eisensteinRoot c₁).1 - (eisensteinRoot c₂).1,
                  (eisensteinRoot c₁).2 - (eisensteinRoot c₂).2)

/-- Modeled two-port click probability `(deg₁ / (3 m)) * (deg₂ / (3 m)) * gain / 2` (`phase.py:64–65`). -/
def clickProb (deg₁ deg₂ m : ℚ) (c₁ c₂ : Fin 3) : ℚ :=
  (deg₁ / (3 * m)) * (deg₂ / (3 * m)) * colorGain c₁ c₂ / 2

/-- Real `2 × 2` conjugation `A B Aᵀ` of `base = diag(0, 1)` through `S_± = [[1, ±1], [0, 1]]`,
    producing `phaseClickGram click = (1 - click/6) base + (click/12)(S_+ base S_+ᵀ + S_- base S_-ᵀ)`
    (`phase.py:38–50, 68–70`). -/
def armPlusGram : ObeliskGramTerms.Gram2 ℚ := ⟨1, 1, 0, 1⟩
def armMinusGram : ObeliskGramTerms.Gram2 ℚ := ⟨1, -1, 0, 1⟩
def baseSilenceGram : ObeliskGramTerms.Gram2 ℚ := ⟨0, 0, 0, 1⟩

def phaseClickGram (click : ℚ) : ObeliskGramTerms.Gram2 ℚ :=
  ObeliskGramTerms.gramAdd
    (ObeliskGramTerms.gramScale (1 - click / 6) baseSilenceGram)
    (ObeliskGramTerms.gramScale (click / 12)
      (ObeliskGramTerms.gramAdd armPlusGram armMinusGram))

/-- Calibrated raw response `12 * (det M)²` (`phase.py:74`). -/
def phaseRawResponse (click : ℚ) : ℚ :=
  12 * (ObeliskGramTerms.gramDet (phaseClickGram click)) ^ 2

/-- **Wave-10 Theorem 2 (`joint_repair` Eisenstein Click Determinant Law & Odd-Cycle Obstruction)**:
    1. `colorGain c₁ c₂ = if c₁ = c₂ then 0 else 3`, and `12 * (colorGain c₁ c₂ / 6)^2 = colorGain c₁ c₂`.
    2. `gramDet (phaseClickGram click) = click / 6` and `phaseRawResponse click = click^2 / 3`.
    3. For positive edge count `0 < m` and vertex degrees `1 ≤ deg₁, 1 ≤ deg₂`,
       `phaseRawResponse (clickProb deg₁ deg₂ m c₁ c₂) = 0 ↔ c₁ = c₂`, and whenever `c₁ ≠ c₂`,
       `1 / (108 * m ^ 4) ≤ phaseRawResponse (clickProb deg₁ deg₂ m c₁ c₂)` (certifying `1 / 3084588`
       at `click = 1 / 1014` and `64 / 285012027` at `click = 8 / 9747`).
    4. Any residual graph `G` containing a triangle `(r, s, q)` has no 2-coloring, blocking every
       unilateral single-cover deletion (`repair.py:80–97, 139–140`). -/
theorem joint_repair_eisenstein_phase_click_law_and_odd_cycle_unilateral_obstruction :
    (∀ c₁ c₂ : Fin 3,
      colorGain c₁ c₂ = (if c₁ = c₂ then 0 else 3) ∧
      12 * (colorGain c₁ c₂ / 6) ^ 2 = colorGain c₁ c₂) ∧
    (∀ click : ℚ,
      ObeliskGramTerms.gramDet (phaseClickGram click) = click / 6 ∧
      phaseRawResponse click = click ^ 2 / 3) ∧
    (∀ (deg₁ deg₂ m : ℚ) (c₁ c₂ : Fin 3),
      0 < m → 1 ≤ deg₁ → 1 ≤ deg₂ →
      (phaseRawResponse (clickProb deg₁ deg₂ m c₁ c₂) = 0 ↔ c₁ = c₂) ∧
      (c₁ ≠ c₂ → 1 / (108 * m ^ 4) ≤ phaseRawResponse (clickProb deg₁ deg₂ m c₁ c₂))) ∧
    (phaseRawResponse (1 / 1014) = 1 / 3084588 ∧
     phaseRawResponse (8 / 9747) = 64 / 285012027) ∧
    (∀ {V : Type*} (G : V → V → Prop) (r s q : V),
      G r s → G s q → G r q →
      ¬ ∃ bit : V → Bool, ∀ u v : V, G u v → bit u ≠ bit v) := by
  have hgain : ∀ c₁ c₂ : Fin 3,
      colorGain c₁ c₂ = (if c₁ = c₂ then 0 else 3) ∧
      12 * (colorGain c₁ c₂ / 6) ^ 2 = colorGain c₁ c₂ := by
    intro c₁ c₂
    fin_cases c₁ <;> fin_cases c₂ <;>
      norm_num [colorGain, eisensteinNorm, eisensteinRoot]
  have hdet : ∀ click : ℚ,
      ObeliskGramTerms.gramDet (phaseClickGram click) = click / 6 ∧
      phaseRawResponse click = click ^ 2 / 3 := by
    intro click
    unfold phaseRawResponse phaseClickGram ObeliskGramTerms.gramDet
      ObeliskGramTerms.gramAdd ObeliskGramTerms.gramScale
      baseSilenceGram armPlusGram armMinusGram
    dsimp
    exact ⟨by ring, by ring⟩
  refine ⟨hgain, hdet, ?_, ?_, ?_⟩
  · intro deg₁ deg₂ m c₁ c₂ hm hd1 hd2
    have hm_ne : m ≠ 0 := ne_of_gt hm
    rw [(hdet _).2]
    refine ⟨?_, ?_⟩
    · by_cases hcc : c₁ = c₂
      · subst hcc
        simp [clickProb, (hgain c₁ c₁).1]
      · simp only [hcc, iff_false]
        have hg3 : colorGain c₁ c₂ = 3 := by simpa [hcc] using (hgain c₁ c₂).1
        have hc_pos : 0 < clickProb deg₁ deg₂ m c₁ c₂ := by
          unfold clickProb
          rw [hg3]
          positivity
        positivity
    · intro hne
      have hg3 : colorGain c₁ c₂ = 3 := by simpa [hne] using (hgain c₁ c₂).1
      have hc_ge : 1 / (6 * m ^ 2) ≤ clickProb deg₁ deg₂ m c₁ c₂ := by
        have hprod : 1 ≤ deg₁ * deg₂ := by nlinarith
        have hrew : clickProb deg₁ deg₂ m c₁ c₂ = (deg₁ * deg₂) / (6 * m ^ 2) := by
          unfold clickProb
          rw [hg3]
          field_simp [hm_ne]
          norm_num
        rw [hrew]
        exact div_le_div_of_nonneg_right hprod (by positivity)
      have hsq : (1 / (6 * m ^ 2)) ^ 2 ≤ (clickProb deg₁ deg₂ m c₁ c₂) ^ 2 := by
        have hnn : 0 ≤ 1 / (6 * m ^ 2) := by positivity
        nlinarith
      calc 1 / (108 * m ^ 4) = (1 / (6 * m ^ 2)) ^ 2 / 3 := by field_simp [hm_ne]; ring
        _ ≤ (clickProb deg₁ deg₂ m c₁ c₂) ^ 2 / 3 := div_le_div_of_nonneg_right hsq (by norm_num)
  · rw [(hdet _).2, (hdet _).2]
    norm_num
  · intro V G r s q hrs hsq hrq ⟨bit, hcol⟩
    have e1 := hcol r s hrs
    have e2 := hcol s q hsq
    have e3 := hcol r q hrq
    cases hr : bit r <;> cases hs : bit s <;> cases hq : bit q <;> simp_all

/-! ## Section 3: Packet Histories Exact-3-Cover Cyclic Dichotomy (`packet_histories`) -/

/-- Packet-history candidate on `packets.reduction(q, triples, uniform=True)` (`packets.py:88–105`). -/
structure UniformPacketHistory (q tCount : ℕ) where
  useZ : Fin (3 * q) → Bool
  useB : Fin (3 * q) → Bool
  useC : Fin q → Bool
  useX : Fin tCount → Bool

/-- Membership of `i : Fin (3 * q)` in a 3-element triple `(a, b, c)`. -/
def inTriple3 {m : ℕ} (i : Fin m) (t : Fin m × Fin m × Fin m) : Bool :=
  (i == t.1) || (i == t.2.1) || (i == t.2.2)

/-- Well-formedness of triples (`3` distinct elements in `Fin (3 * q)`). -/
def validTriples {m tCount : ℕ} (triples : Fin tCount → Fin m × Fin m × Fin m) : Prop :=
  ∀ k : Fin tCount,
    (triples k).1 ≠ (triples k).2.1 ∧
    (triples k).2.1 ≠ (triples k).2.2 ∧
    (triples k).1 ≠ (triples k).2.2

/-- Exact unit-counter partition constraints on `R_i`, `S_i`, `T_{3j+l}`, and `E_i` (`packets.py:88–105`). -/
def isValidUniformHistory {q tCount : ℕ} (hq : 0 < q)
    (triples : Fin tCount → Fin (3 * q) × Fin (3 * q) × Fin (3 * q))
    (H : UniformPacketHistory q tCount) : Prop :=
  (∀ i : Fin (3 * q), (if H.useZ i then 1 else 0) + (if H.useB i then 1 else 0) = (1 : ℕ)) ∧
  (∀ i : Fin (3 * q),
    (if H.useZ ⟨(i.val + 1) % (3 * q), Nat.mod_lt _ (by omega)⟩ then 1 else 0) +
    (if H.useB i then 1 else 0) = (1 : ℕ)) ∧
  (∀ (j : Fin q) (l : Fin 3),
    (if H.useB ⟨3 * j.val + l.val, by omega⟩ then 1 else 0) +
    (if H.useC j then 1 else 0) = (1 : ℕ)) ∧
  (∀ i : Fin (3 * q),
    (if H.useZ i then 1 else 0) +
    (∑ k : Fin tCount, if H.useX k && inTriple3 i (triples k) then (1 : ℕ) else 0) = 1)

/-- Total packet count, early packet count, and signed packet sum of `H` (`packets.py:49–58`). -/
def histTotalCount {q tCount : ℕ} (H : UniformPacketHistory q tCount) : ℕ :=
  (∑ i : Fin (3 * q), if H.useZ i then 1 else 0) +
  (∑ i : Fin (3 * q), if H.useB i then 1 else 0) +
  (∑ j : Fin q, if H.useC j then 1 else 0) +
  (∑ k : Fin tCount, if H.useX k then 1 else 0)

def histEarlyCount {q tCount : ℕ} (H : UniformPacketHistory q tCount) : ℕ :=
  (∑ i : Fin (3 * q), if H.useZ i then 1 else 0) +
  (∑ j : Fin q, if H.useC j then 1 else 0)

def histSignedSum {q tCount : ℕ} (H : UniformPacketHistory q tCount) : ℤ :=
  (∑ i : Fin (3 * q), if H.useZ i then (1 : ℤ) else 0) +
  (∑ i : Fin (3 * q), if H.useB i then (1 : ℤ) else 0) -
  (∑ j : Fin q, if H.useC j then (1 : ℤ) else 0) +
  (∑ k : Fin tCount, if H.useX k then (1 : ℤ) else 0)

/-- The three `packet_histories` observables (`neutral`, `early`, `signed`) at capacity `n` (`packets.py:49–57`). -/
def packetNeutral {q tCount : ℕ} (H : UniformPacketHistory q tCount) (n : ℚ) : ℚ :=
  (histTotalCount H : ℚ) / n

def packetEarly {q tCount : ℕ} (H : UniformPacketHistory q tCount) (n : ℚ) : ℚ :=
  (histEarlyCount H : ℚ) / n

def packetSigned {q tCount : ℕ} (H : UniformPacketHistory q tCount) (n : ℚ) : ℚ :=
  (histTotalCount H : ℚ) / n - ((histSignedSum H : ℚ) / n) ^ 2

private lemma sum_inTriple3_eq_three {m : ℕ} (t : Fin m × Fin m × Fin m)
    (h12 : t.1 ≠ t.2.1) (h23 : t.2.1 ≠ t.2.2) (h13 : t.1 ≠ t.2.2) :
    (∑ i : Fin m, if inTriple3 i t then (1 : ℕ) else 0) = 3 := by
  have hsplit :
      ∀ i : Fin m,
        (if inTriple3 i t then (1 : ℕ) else 0) =
          (if i = t.1 then 1 else 0) +
          (if i = t.2.1 then 1 else 0) +
          (if i = t.2.2 then 1 else 0) := by
    intro i
    unfold inTriple3
    by_cases e1 : i = t.1
    · subst e1; simp [h12, h13]
    · by_cases e2 : i = t.2.1
      · subst e2; simp [Ne.symm h12, h23]
      · by_cases e3 : i = t.2.2
        · subst e3; simp [Ne.symm h13, Ne.symm h23]
        · simp [e1, e2, e3]
  simp_rw [hsplit, Finset.sum_add_distrib]
  simp

private lemma cyclic_useZ_const {q tCount : ℕ} (hq : 0 < q)
    {triples : Fin tCount → Fin (3 * q) × Fin (3 * q) × Fin (3 * q)}
    {H : UniformPacketHistory q tCount}
    (hH : isValidUniformHistory hq triples H) :
    ∀ i : Fin (3 * q), H.useZ i = H.useZ ⟨0, by omega⟩ := by
  rcases hH with ⟨hR, hS, _, _⟩
  have hstep : ∀ k : ℕ, (hk : k < 3 * q) → H.useZ ⟨k, hk⟩ = H.useZ ⟨0, by omega⟩ := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ k ih =>
      intro hk1
      have hk : k < 3 * q := by omega
      have hr := hR ⟨k, hk⟩
      have hs := hS ⟨k, hk⟩
      have hmod : (k + 1) % (3 * q) = k + 1 := Nat.mod_eq_of_lt hk1
      have heq_next :
          (⟨(k + 1) % (3 * q), Nat.mod_lt _ (by omega)⟩ : Fin (3 * q)) = ⟨k + 1, hk1⟩ := by
        ext; exact hmod
      rw [heq_next] at hs
      have hzk1 : H.useZ ⟨k + 1, hk1⟩ = H.useZ ⟨k, hk⟩ := by
        cases h1 : H.useZ ⟨k, hk⟩ <;> cases h2 : H.useB ⟨k, hk⟩ <;>
          cases h3 : H.useZ ⟨k + 1, hk1⟩ <;> simp_all
      exact hzk1.trans (ih hk)
  intro ⟨k, hk⟩
  exact hstep k hk

/-- **Wave-10 Theorem 3 (`packet_histories` X3C Dichotomy, Neutral Blindness, & Early/Signed Gap)**:
    For every `q ≥ 1`, valid triple family `triples`, capacity `n > 0`, and valid unit-counter
    history `H`:
    1. **Universal Neutral Blindness:** `histTotalCount H = 4 * q` and `packetNeutral H n = (4 * q) / n`
       identically on BOTH baseline (`useB 0 = false`) and Exact-3-Cover (`useB 0 = true`) histories!
    2. **Cyclic Dichotomy & 1-Bit Inspection (`b₀`):**
       - When `H.useB 0 = false` (unique baseline), `histEarlyCount H = 4 * q`,
         `histSignedSum H = 2 * q`, and `packetEarly H n = (4 * q) / n`.
       - When `H.useB 0 = true` (Exact-3-Cover), `histEarlyCount H = 0`, `histSignedSum H = 4 * q`,
         `packetEarly H n = 0`, and `∑_k [H.useX k] = q`.
    3. **Strict Signed Gap:** Any baseline history `H₀` and X3C history `H₁` differ in `packetSigned`
       by exact positive gap `packetSigned H₀ n - packetSigned H₁ n = 12 * q^2 / n^2 > 0`. -/
theorem packet_histories_x3c_dichotomy_neutral_blindness_and_early_signed_separation :
    ∀ {q tCount : ℕ} (hq : 0 < q)
      (triples : Fin tCount → Fin (3 * q) × Fin (3 * q) × Fin (3 * q))
      (hTri : validTriples triples)
      (H : UniformPacketHistory q tCount)
      (hH : isValidUniformHistory hq triples H)
      (n : ℚ), 0 < n →
      histTotalCount H = 4 * q ∧
      packetNeutral H n = (4 * q : ℚ) / n ∧
      (H.useB ⟨0, by omega⟩ = false →
        histEarlyCount H = 4 * q ∧
        histSignedSum H = (2 * q : ℤ) ∧
        packetEarly H n = (4 * q : ℚ) / n ∧
        (∑ k : Fin tCount, if H.useX k then (1 : ℕ) else 0) = 0) ∧
      (H.useB ⟨0, by omega⟩ = true →
        histEarlyCount H = 0 ∧
        histSignedSum H = (4 * q : ℤ) ∧
        packetEarly H n = 0 ∧
        (∑ k : Fin tCount, if H.useX k then (1 : ℕ) else 0) = q) ∧
      ((H.useB ⟨0, by omega⟩ = false →
          packetSigned H n = (4 * q : ℚ) / n - ((2 * q : ℚ) / n) ^ 2) ∧
       (H.useB ⟨0, by omega⟩ = true →
          packetSigned H n = (4 * q : ℚ) / n - ((4 * q : ℚ) / n) ^ 2) ∧
       0 < ((4 * q : ℚ) / n - ((2 * q : ℚ) / n) ^ 2) -
           ((4 * q : ℚ) / n - ((4 * q : ℚ) / n) ^ 2)) := by
  intro q tCount hq triples hTri H hH n hn
  have hcyc := cyclic_useZ_const hq hH
  rcases hH with ⟨hR, _, hT, hE⟩
  cases hb0 : H.useB ⟨0, by omega⟩
  · -- Baseline branch: useB 0 = false => useZ 0 = true
    have hz0 : H.useZ ⟨0, by omega⟩ = true := by
      have hr0 := hR ⟨0, by omega⟩
      rw [hb0] at hr0
      cases h : H.useZ ⟨0, by omega⟩ <;> simp_all
    have hz_all : ∀ i : Fin (3 * q), H.useZ i = true := fun i => (hcyc i).trans hz0
    have hb_all : ∀ i : Fin (3 * q), H.useB i = false := by
      intro i
      have hri := hR i
      rw [hz_all i] at hri
      cases h : H.useB i <;> simp_all
    have hc_all : ∀ j : Fin q, H.useC j = true := by
      intro j
      have htj := hT j 0
      rw [hb_all ⟨3 * j.val + (0 : Fin 3).val, by omega⟩] at htj
      cases h : H.useC j <;> simp_all
    have hx_all : ∀ k : Fin tCount, H.useX k = false := by
      intro k
      by_contra hxk
      have hxk_true : H.useX k = true := by cases h : H.useX k <;> simp_all
      let i₀ := (triples k).1
      have hei := hE i₀
      rw [hz_all i₀] at hei
      simp only [↓reduceIte] at hei
      have hsum0 : (∑ k' : Fin tCount, if (H.useX k' && inTriple3 i₀ (triples k')) = true then (1 : ℕ) else 0) = 0 := by
        omega
      let fX : Fin tCount → ℕ := fun k' => if (H.useX k' && inTriple3 i₀ (triples k')) = true then 1 else 0
      have hterm_le : fX k ≤ ∑ k' : Fin tCount, fX k' :=
        Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ k)
      have hin : inTriple3 i₀ (triples k) = true := by unfold inTriple3; simp [i₀]
      dsimp [fX] at hterm_le
      rw [hxk_true, hin, hsum0] at hterm_le
      simp at hterm_le
    have htot : histTotalCount H = 4 * q := by
      unfold histTotalCount
      simp [hz_all, hb_all, hc_all, hx_all]
      omega
    have hearly : histEarlyCount H = 4 * q := by
      unfold histEarlyCount
      simp [hz_all, hc_all]
      omega
    have hsign : histSignedSum H = (2 * q : ℤ) := by
      unfold histSignedSum
      simp [hz_all, hb_all, hc_all, hx_all]
      omega
    refine ⟨htot, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · unfold packetNeutral; rw [htot]; push_cast; rfl
    · intro _
      refine ⟨hearly, hsign, ?_, by simp [hx_all]⟩
      unfold packetEarly; rw [hearly]; push_cast; rfl
    · nofun
    · intro _
      unfold packetSigned; rw [htot, hsign]; push_cast; rfl
    · nofun
    · have hq_rat : (0 : ℚ) < q := Nat.cast_pos.mpr hq
      have hdiff :
          ((4 * q : ℚ) / n - ((2 * q : ℚ) / n) ^ 2) -
          ((4 * q : ℚ) / n - ((4 * q : ℚ) / n) ^ 2) = 12 * (q : ℚ) ^ 2 / n ^ 2 := by ring
      rw [hdiff]
      positivity
  · -- Exact-3-Cover branch: useB 0 = true => useZ 0 = false
    have hz0 : H.useZ ⟨0, by omega⟩ = false := by
      have hr0 := hR ⟨0, by omega⟩
      rw [hb0] at hr0
      cases h : H.useZ ⟨0, by omega⟩ <;> simp_all
    have hz_all : ∀ i : Fin (3 * q), H.useZ i = false := fun i => (hcyc i).trans hz0
    have hb_all : ∀ i : Fin (3 * q), H.useB i = true := by
      intro i
      have hri := hR i
      rw [hz_all i] at hri
      cases h : H.useB i <;> simp_all
    have hc_all : ∀ j : Fin q, H.useC j = false := by
      intro j
      have htj := hT j 0
      rw [hb_all ⟨3 * j.val + (0 : Fin 3).val, by omega⟩] at htj
      cases h : H.useC j <;> simp_all
    have hx_sum : (∑ k : Fin tCount, if H.useX k then (1 : ℕ) else 0) = q := by
      have hdouble :
          (∑ i : Fin (3 * q), ∑ k : Fin tCount,
              if (H.useX k && inTriple3 i (triples k)) = true then (1 : ℕ) else 0) = 3 * q := by
        have h1 : ∀ i : Fin (3 * q),
            (∑ k : Fin tCount, if (H.useX k && inTriple3 i (triples k)) = true then (1 : ℕ) else 0) = 1 := by
          intro i
          have hei := hE i
          rw [hz_all i] at hei
          simp only [Bool.false_eq_true, ↓reduceIte, zero_add] at hei
          exact hei
        rw [Finset.sum_congr rfl (fun i _ => h1 i)]
        simp
      have hswap :
          (∑ i : Fin (3 * q), ∑ k : Fin tCount,
              if (H.useX k && inTriple3 i (triples k)) = true then (1 : ℕ) else 0) =
            3 * (∑ k : Fin tCount, if H.useX k = true then (1 : ℕ) else 0) := by
        rw [Finset.sum_comm, Finset.mul_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        cases hxk : H.useX k
        · simp
        · simp only [Bool.true_and, ↓reduceIte, mul_one]
          rcases hTri k with ⟨h12, h23, h13⟩
          exact sum_inTriple3_eq_three (triples k) h12 h23 h13
      omega
    have htot : histTotalCount H = 4 * q := by
      unfold histTotalCount
      simp [hz_all, hb_all, hc_all, hx_sum]
      omega
    have hearly : histEarlyCount H = 0 := by
      unfold histEarlyCount
      simp [hz_all, hc_all]
    have hsign : histSignedSum H = (4 * q : ℤ) := by
      have hx_int : (∑ k : Fin tCount, if H.useX k = true then (1 : ℤ) else 0) = (q : ℤ) := by
        have hcast : Nat.cast (∑ k : Fin tCount, if H.useX k = true then (1 : ℕ) else 0) = (q : ℤ) :=
          congrArg Nat.cast hx_sum
        rw [Nat.cast_sum] at hcast
        rw [← hcast]
        refine Finset.sum_congr rfl fun k _ => ?_
        cases H.useX k <;> rfl
      unfold histSignedSum
      simp [hz_all, hb_all, hc_all, hx_int]
      omega
    refine ⟨htot, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · unfold packetNeutral; rw [htot]; push_cast; rfl
    · nofun
    · intro _
      refine ⟨hearly, hsign, ?_, hx_sum⟩
      unfold packetEarly; rw [hearly]; simp
    · nofun
    · intro _
      unfold packetSigned; rw [htot, hsign]; push_cast; rfl
    · have hq_rat : (0 : ℚ) < q := Nat.cast_pos.mpr hq
      have hdiff :
          ((4 * q : ℚ) / n - ((2 * q : ℚ) / n) ^ 2) -
          ((4 * q : ℚ) / n - ((4 * q : ℚ) / n) ^ 2) = 12 * (q : ℚ) ^ 2 / n ^ 2 := by ring
      rw [hdiff]
      positivity

/-! ## Section 4: Helstrom Dephasing, `ℚ(i)` Pancharatnam Holonomy, & Unistochastic Shadow (`quantum*`) -/

/-- Qubit `Z`-fold dephasing channel `½(ρ + Z ρ Z)` (`quantum.py:139–144`). -/
def zFoldGram (G : ObeliskGramTerms.Gram2 ℚ) : ObeliskGramTerms.Gram2 ℚ :=
  ⟨G.a, 0, 0, G.d⟩

def qubitZeroGram : ObeliskGramTerms.Gram2 ℚ := ⟨1, 0, 0, 0⟩
def qubitPlusGram : ObeliskGramTerms.Gram2 ℚ := ⟨1 / 2, 1 / 2, 0, 1 / 2⟩

/-- Scaled Bloch-octant rank-1 Hermitian projectors `Q_k = 2 P_k` over `QGauss` (`quantum_holonomy`):
    `P₀ = |0⟩⟨0|`, `P₁ = |+⟩⟨+|`, `P₂ = |+i⟩⟨+i|`. -/
def octQ0 : ObeliskSymplecticBraid.Mat2G :=
  ![![⟨2, 0⟩, ⟨0, 0⟩], ![⟨0, 0⟩, ⟨0, 0⟩]]

def octQ1 : ObeliskSymplecticBraid.Mat2G :=
  ![![⟨1, 0⟩, ⟨1, 0⟩], ![⟨1, 0⟩, ⟨1, 0⟩]]

def octQ2 : ObeliskSymplecticBraid.Mat2G :=
  ![![⟨1, 0⟩, ⟨0, -1⟩], ![⟨0, 1⟩, ⟨1, 0⟩]]

/-- Symmetric `2 × 2` unistochastic matrix `sym2Mat μ = ½ [[1+μ, 1-μ], [1-μ, 1+μ]]` (`quantum_shadow`). -/
def sym2Mat (μ : ℚ) : Fin 2 → Fin 2 → ℚ :=
  ![![(1 + μ) / 2, (1 - μ) / 2], ![(1 - μ) / 2, (1 + μ) / 2]]

/-- **Wave-10 Theorem 4 (`quantum` Dephasing, `ℚ(i)` Pancharatnam Holonomy, & `sym2Mat` Shadow)**:
    1. `zFoldGram` preserves computational-basis Born readings on `(|0⟩⟨0|, |+⟩⟨+|)` (`1` and `1/2`),
       while contracting `4 * det(½(ρ₀ - ρ₁))` from `-1/2` (irrational Helstrom advantage) to `-1/4`
       (diagonal `±1/4`, rational Helstrom success `3/4`).
    2. Scaled Bloch octant projectors `octQ0, octQ1, octQ2` over `ℚ(i)` satisfy `Q_k² = 2 Q_k`,
       `Q_k† = Q_k`, and opposite-orientation Pancharatnam loop holonomies
       `Q₀ Q₂ Q₁ Q₀ = (2 - 2 i) Q₀` vs `Q₀ Q₁ Q₂ Q₀ = (2 + 2 i) Q₀` with `(1 - i)² = -2 i = -(1 + i)²`.
    3. `sym2Mat a · sym2Mat b = sym2Mat (a * b)`, and for `μ₁ ≠ 0`, a column-stochastic divider
       `X · sym2Mat μ₁ = sym2Mat μ₂` exists **iff** `|μ₂| ≤ |μ₁|`. -/
theorem helstrom_dephasing_contraction_pancharatnam_octant_holonomy_and_unistochastic_shadow :
    (ObeliskGramTerms.effectRead (zFoldGram qubitZeroGram) qubitZeroGram =
       ObeliskGramTerms.effectRead qubitZeroGram qubitZeroGram ∧
     ObeliskGramTerms.effectRead (zFoldGram qubitPlusGram) qubitZeroGram =
       ObeliskGramTerms.effectRead qubitPlusGram qubitZeroGram ∧
     4 * ObeliskGramTerms.gramDet (⟨1 / 4, -1 / 4, 0, -1 / 4⟩ : ObeliskGramTerms.Gram2 ℚ) = -1 / 2 ∧
     4 * ObeliskGramTerms.gramDet (⟨1 / 4, 0, 0, -1 / 4⟩ : ObeliskGramTerms.Gram2 ℚ) = -1 / 4) ∧
    (ObeliskSymplecticBraid.mat2GMul octQ0 octQ0 = ObeliskSymplecticBraid.mat2GScale ⟨2, 0⟩ octQ0 ∧
     ObeliskSymplecticBraid.mat2GMul octQ1 octQ1 = ObeliskSymplecticBraid.mat2GScale ⟨2, 0⟩ octQ1 ∧
     ObeliskSymplecticBraid.mat2GMul octQ2 octQ2 = ObeliskSymplecticBraid.mat2GScale ⟨2, 0⟩ octQ2 ∧
     ObeliskSymplecticBraid.mat2GDagger octQ2 = octQ2 ∧
     ObeliskSymplecticBraid.mat2GMul octQ0
       (ObeliskSymplecticBraid.mat2GMul octQ2
         (ObeliskSymplecticBraid.mat2GMul octQ1 octQ0)) =
       ObeliskSymplecticBraid.mat2GScale ⟨2, -2⟩ octQ0 ∧
     ObeliskSymplecticBraid.mat2GMul octQ0
       (ObeliskSymplecticBraid.mat2GMul octQ1
         (ObeliskSymplecticBraid.mat2GMul octQ2 octQ0)) =
       ObeliskSymplecticBraid.mat2GScale ⟨2, 2⟩ octQ0 ∧
     (⟨1, -1⟩ : ObeliskSymplecticBraid.QGauss) ^ 2 = ⟨0, -2⟩ ∧
     (⟨1, 1⟩ : ObeliskSymplecticBraid.QGauss) ^ 2 = ⟨0, 2⟩) ∧
    ((∀ a b : ℚ,
        ObeliskSymplecticBraid.matMulGen (sym2Mat a) (sym2Mat b) = sym2Mat (a * b)) ∧
     (∀ μ₁ μ₂ : ℚ, μ₁ ≠ 0 →
        ((∃ X : Fin 2 → Fin 2 → ℚ,
            ObeliskQuantumCodes.isColStochastic X ∧
            ObeliskSymplecticBraid.matMulGen X (sym2Mat μ₁) = sym2Mat μ₂) ↔
         |μ₂| ≤ |μ₁|))) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold ObeliskGramTerms.effectRead zFoldGram qubitZeroGram qubitPlusGram ObeliskGramTerms.gramDet
    norm_num
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GMul, ObeliskSymplecticBraid.mat2GScale, octQ0]
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GMul, ObeliskSymplecticBraid.mat2GScale, octQ1]
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GMul, ObeliskSymplecticBraid.mat2GScale, octQ2]
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GDagger, ObeliskSymplecticBraid.QGauss.conj, octQ2]
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GMul, ObeliskSymplecticBraid.mat2GScale, octQ0, octQ1, octQ2]
    · funext i j; fin_cases i <;> fin_cases j <;> ext <;>
        norm_num [ObeliskSymplecticBraid.mat2GMul, ObeliskSymplecticBraid.mat2GScale, octQ0, octQ1, octQ2]
    · ext <;> norm_num [sq]
    · ext <;> norm_num [sq]
  · refine ⟨?_, ?_⟩
    · intro a b
      funext i j
      fin_cases i <;> fin_cases j <;>
        simp [ObeliskSymplecticBraid.matMulGen, sym2Mat, Fin.sum_univ_two] <;> ring
    · intro μ₁ μ₂ hμ1
      constructor
      · rintro ⟨X, ⟨hnn, hcol⟩, hmul⟩
        have e00 := congrFun (congrFun hmul 0) 0
        have e01 := congrFun (congrFun hmul 0) 1
        have s0 := hcol 0
        have s1 := hcol 1
        have p00 := hnn 0 0
        have p01 := hnn 0 1
        have p10 := hnn 1 0
        have p11 := hnn 1 1
        simp [ObeliskSymplecticBraid.matMulGen, sym2Mat, Fin.sum_univ_two] at e00 e01 s0 s1
        let c : ℚ := X 0 0 - X 0 1
        have hc_lo : -1 ≤ c := by dsimp [c]; linarith
        have hc_hi : c ≤ 1 := by dsimp [c]; linarith
        have hrel : μ₂ = c * μ₁ := by dsimp [c]; linarith
        have habs_c : |c| ≤ 1 := abs_le.mpr ⟨hc_lo, hc_hi⟩
        rw [hrel, abs_mul]
        calc |c| * |μ₁| ≤ 1 * |μ₁| := mul_le_mul_of_nonneg_right habs_c (abs_nonneg μ₁)
          _ = |μ₁| := one_mul _
      · intro habs
        let c : ℚ := μ₂ / μ₁
        have habs_c : |c| ≤ 1 := by
          have hpos : 0 < |μ₁| := abs_pos.mpr hμ1
          dsimp [c]
          rw [abs_div, div_le_one hpos]
          exact habs
        rcases abs_le.mp habs_c with ⟨hlo, hhi⟩
        refine ⟨sym2Mat c, ?_, ?_⟩
        · refine ⟨?_, ?_⟩
          · intro i j; fin_cases i <;> fin_cases j <;> simp [sym2Mat] <;> linarith
          · intro j; fin_cases j <;> simp [sym2Mat, Fin.sum_univ_two] <;> ring
        · have hmul : ObeliskSymplecticBraid.matMulGen (sym2Mat c) (sym2Mat μ₁) = sym2Mat (c * μ₁) := by
            funext i j
            fin_cases i <;> fin_cases j <;>
              simp [ObeliskSymplecticBraid.matMulGen, sym2Mat, Fin.sum_univ_two] <;> ring
          have hcμ : c * μ₁ = μ₂ := div_mul_cancel₀ μ₂ hμ1
          rw [hmul, hcμ]

/-! ## Section 5: Cantor Stage Unpairing Bijection & Panel Opposite-Escape Duality (`stages` + `duality`) -/

/-- Cantor triangular pairing `((a + b)(a + b + 1)) / 2 + b` and integer-sqrt unpairing (`stages.py:11–14`). -/
def cantorPair (a b : ℕ) : ℕ :=
  (a + b) * (a + b + 1) / 2 + b

def cantorUnpair (z : ℕ) : ℕ × ℕ :=
  let w := (Nat.sqrt (8 * z + 1) - 1) / 2
  let b := z - w * (w + 1) / 2
  (w - b, b)

/-- Opposite-answer escape pair on a finite test panel (`orthogonal.py:panel`, `duality.py:study`). -/
def hasOppositeEscape {X β : Type*} {k : ℕ} (T : Fin k → X → β) (y : X → Bool) : Prop :=
  ∃ x₁ x₂ : X, y x₁ ≠ y x₂ ∧ ∀ j : Fin k, T j x₁ = T j x₂

private lemma two_mul_tri_div (w : ℕ) : 2 * (w * (w + 1) / 2) = w * (w + 1) := by
  have hev : Even (w * (w + 1)) := Nat.even_mul_succ_self w
  rcases hev with ⟨m, hm⟩
  rw [hm, ← two_mul, Nat.mul_div_cancel_left m (by norm_num : 0 < 2)]

/-- **Wave-10 Theorem 5 (`orthogonality_stage` Cantor Bijection & `duality_study` Escape Iff)**:
    1. `cantorUnpair` and `cantorPair` form an exact two-sided bijection between `ℕ × ℕ` and `ℕ`.
    2. For any test panel `T : Fin k → X → β` and target `y : X → Bool`, a panel decoder
       `D : (Fin k → β) → Bool` recovering `y` across `X` exists **iff** `¬ hasOppositeEscape T y`. -/
theorem cantor_stage_unpairing_bijection_and_panel_opposite_escape_iff :
    (∀ a b : ℕ, cantorUnpair (cantorPair a b) = (a, b)) ∧
    (∀ z : ℕ, cantorPair (cantorUnpair z).1 (cantorUnpair z).2 = z) ∧
    (∀ {X β : Type*} {k : ℕ} (T : Fin k → X → β) (y : X → Bool),
      (∃ D : (Fin k → β) → Bool, ∀ x : X, D (fun j => T j x) = y x) ↔
        ¬ hasOppositeEscape T y) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b
    let w := a + b
    let t := w * (w + 1) / 2
    have htri : 2 * t = w * (w + 1) := two_mul_tri_div w
    let z := cantorPair a b
    have hz_eq : z = t + b := rfl
    have hz8 : 8 * z + 1 = 4 * (w * (w + 1)) + 8 * b + 1 := by
      rw [hz_eq]
      linarith
    have hlo_sq : (2 * w + 1) * (2 * w + 1) ≤ 8 * z + 1 := by
      rw [hz8]
      nlinarith
    have hhi_sq : 8 * z + 1 < (2 * w + 3) * (2 * w + 3) := by
      rw [hz8]
      have hbw : b ≤ w := by omega
      nlinarith
    have hs_lo : 2 * w + 1 ≤ Nat.sqrt (8 * z + 1) := Nat.le_sqrt.mpr hlo_sq
    have hs_hi : Nat.sqrt (8 * z + 1) < 2 * w + 3 := Nat.sqrt_lt.mpr hhi_sq
    have hw_eq : (Nat.sqrt (8 * z + 1) - 1) / 2 = w := by omega
    unfold cantorUnpair
    change (let w' := (Nat.sqrt (8 * z + 1) - 1) / 2;
            let b' := z - w' * (w' + 1) / 2;
            (w' - b', b')) = (a, b)
    dsimp only
    rw [hw_eq]
    have hb_eq : z - w * (w + 1) / 2 = b := by
      change (t + b) - t = b
      omega
    rw [hb_eq]
    have ha_eq : w - b = a := by omega
    rw [ha_eq]
  · intro z
    let s := Nat.sqrt (8 * z + 1)
    have hs_pos : 1 ≤ s := Nat.le_sqrt.mpr (by omega)
    let w := (s - 1) / 2
    have hs_bounds : 2 * w + 1 ≤ s ∧ s ≤ 2 * w + 2 := by omega
    have hs_le : s * s ≤ 8 * z + 1 := Nat.sqrt_le (8 * z + 1)
    have hs_lt : 8 * z + 1 < (s + 1) * (s + 1) := Nat.lt_succ_sqrt (8 * z + 1)
    let t := w * (w + 1) / 2
    have htri : 2 * t = w * (w + 1) := two_mul_tri_div w
    have hlo : (2 * w + 1) * (2 * w + 1) ≤ 8 * z + 1 := by
      calc (2 * w + 1) * (2 * w + 1) ≤ s * s := Nat.mul_le_mul hs_bounds.1 hs_bounds.1
        _ ≤ 8 * z + 1 := hs_le
    have hhi : 8 * z + 1 < (2 * w + 3) * (2 * w + 3) := by
      have hs1 : s + 1 ≤ 2 * w + 3 := by omega
      calc 8 * z + 1 < (s + 1) * (s + 1) := hs_lt
        _ ≤ (2 * w + 3) * (2 * w + 3) := Nat.mul_le_mul hs1 hs1
    have hbase_le : t ≤ z := by nlinarith
    let b := z - t
    have hb_add : t + b = z := Nat.add_sub_of_le hbase_le
    have hbw : b ≤ w := by nlinarith
    unfold cantorUnpair cantorPair
    change (((w - b) + b) * (((w - b) + b) + 1) / 2 + b) = z
    have hsum : (w - b) + b = w := Nat.sub_add_cancel hbw
    rw [hsum]
    exact hb_add
  · intro X β k T y
    classical
    constructor
    · rintro ⟨D, hD⟩ ⟨x₁, x₂, hy, hT⟩
      apply hy
      have hsig : (fun j => T j x₁) = (fun j => T j x₂) := funext hT
      rw [← hD x₁, ← hD x₂, hsig]
    · intro hno
      refine ⟨fun sig => if h : ∃ x : X, (fun j => T j x) = sig then y (Classical.choose h) else false, ?_⟩
      intro x
      have hx : ∃ x' : X, (fun j => T j x') = (fun j => T j x) := ⟨x, rfl⟩
      simp only [hx, ↓reduceDIte]
      have hspec := Classical.choose_spec hx
      by_contra hne
      exact hno ⟨Classical.choose hx, x, hne, fun j => congrFun hspec j⟩

end Lane3.ObeliskEndpointQuantum

#print axioms Lane3.ObeliskEndpointQuantum.overlapping_endpoint_records_s3_corners_and_cross_seed_pinning
#print axioms Lane3.ObeliskEndpointQuantum.joint_repair_eisenstein_phase_click_law_and_odd_cycle_unilateral_obstruction
#print axioms Lane3.ObeliskEndpointQuantum.packet_histories_x3c_dichotomy_neutral_blindness_and_early_signed_separation
#print axioms Lane3.ObeliskEndpointQuantum.helstrom_dephasing_contraction_pancharatnam_octant_holonomy_and_unistochastic_shadow
#print axioms Lane3.ObeliskEndpointQuantum.cantor_stage_unpairing_bijection_and_panel_opposite_escape_iff
