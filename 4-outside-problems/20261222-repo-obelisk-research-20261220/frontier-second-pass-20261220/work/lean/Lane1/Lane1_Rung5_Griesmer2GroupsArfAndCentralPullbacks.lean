import Lane1_Rung4_InfiniteTowersAndKUniform

/-!
# Breakthrough Lane 1 · Rung-5 Obelisk Push: Boolean Orthogonal-Array & Exact Binary Griesmer `⌈3(k+1)/2⌉` Iff, Strict Crossed-Module 2-Group Transgression, All-`N` Extraspecial Arf Classification & Non-Split Central Postnikov Pullbacks

Executes **Rung 5** of the four-question Obelisk Assumption-Stripping & Collision-Repair Algorithm,
resolving all four open `Q4` boundaries left at the top of Rung 4:

1. **Universal Boolean Phase-State Marginal Iff & Exact Binary Griesmer Threshold Iff
   (`phaseProj_partialTrace_eq_iff_constantFiber`, `codim2_k_site_blind_iff_dual_distance`,
   `griesmer_k_site_blind_threshold_iff`, `griesmerProj_y0zk_trace_and_not_stabiliser`):**
   - Strips linearity completely: for **every** Boolean predicate `p : (Fin n → Bool) → Bool` and
     **every** subset `A ⊆ Fin n`, conjugate chiral phase states `phaseProj p false` and
     `phaseProj p true` have identical `A`-reduced density matrices **if and only if** `p⁻¹(true)`
     has constant fiber cardinality over `A` (an orthogonal array of strength `|A|`).
   - For **every** linearly independent codimension-2 binary parity pair `(c₁, c₂)`, simultaneous
     `|A| ≤ k` tomographic blindness holds **if and only if** all three nonzero dual codewords
     `c₁, c₂, c₁ + c₂` have Hamming weight `≥ k + 1`.
   - Proves **both directions** of the exact binary Griesmer threshold for all `k ≥ 1`: a
     codimension-2 `k`-site tomographically blind chiral pair exists on `n` cells **if and only if**
     `(3 * (k + 1) + 1) / 2 ≤ n` (`⌈3(k+1)/2⌉ ≤ n`, strictly improving Rung 4's `2k + 1` at every
     `k ≥ 3`, e.g. `n = 6 < 7` at `k = 3`), while preserving **constant `∓1/2` `(k+1)`-body chiral
     expectation** and escaping **every** `SignedStabiliser n L`.
2. **Strict MacLane–Whitehead Crossed-Module 2-Group Transgression & All-`N` Bockstein Dichotomy
   (`crossedModule_equivariant_and_peiffer`, `crossedModule_postnikov_defect_eq`,
   `crossedModule_transgression_trivializes_and_braids_w`,
   `crossedModule_split_vs_postnikov_dichotomy`):**
   - Constructs the all-`n` strict crossed module / 2-group `∂ : Π₂(n) → Π₁(n, k)` with exponent-`n`
     abelian 2-group fiber `Π₂(n) = (ZMod n → ZMod n)`, kernel `ker ∂ ≅ ZMod n`, cokernel
     `coker ∂ ≅ Fin n`, and exact MacLane–Whitehead Postnikov associator class `n · w_k mod n`.
   - Proves that the explicit 2-group transgression 2-cochain `B((m₁, x), (m₂, y)) = m₂(-x̄) / n`
     trivializes `π^* w_k` across **all** triples of `Π₁(n, k)` and yields a commuting braiding for
     **every** `n > 0, k : ℤ` — escaping Rung 4's `nonabelian_retract_trivial_iff` no-go theorem!
   - Separates split `Π₁(n, 0)` from Postnikov `Π₁(n, 1)` for **all `n ≥ 3`** on the exact same
     carrier `M_n × Fin n` via the section-invariant `n`-th power Bockstein carry `g^n = (rampM, 0)`.
3. **All-`N` Extraspecial Arf-Invariant / Frobenius–Schur Squaring Classification & Shared-Center
   `n = 1 → n ≥ 2` `H⁴` Phase Transition (`extraspecialPlus_c76_nontrivial_of_ge_two`,
   `arfInvariantPlus_eq_zero`, `arfInvariantMinus_eq_one`,
   `card_sq_eq_one_extraspecialPlus`, `card_sq_eq_one_extraspecialMinus`):**
   - Overturns the naive `n = 1` extrapolation: whereas cell-0 `C₇₆ = X₀ ⌣ X₀ ⌣ Z₀ ⌣ E` is a
     coboundary on `D₈ × C₂` (`n = 1`), for **every `n ≥ 2`** the shared central sign bit embeds
     `Q₈ × C₂ ↪ D₈^{∘ n} × C₂` with literal cell-0 coordinates, making `[C₇₆] ≠ 0` on
     `ExtraspecialPlus n` and **colliding** `D₈^{∘ n} × C₂`, `(D₈^{∘(n-1)} ∘ Q₈) × C₂`, and
     `Obelisk.BinarySign.Word n` on single-site `H⁴` holonomy!
   - Proves the exact all-`n` Frobenius–Schur squaring counts `2^(2n+1) + 2^(n+1)` (`Arf = 0`) vs
     `2^(2n+1) - 2^(n+1)` (`Arf = 1`) — paired in `Probe.lean` with `2^(2n+1)` on live
     `Obelisk.BinarySign.Word n` for an isomorphism-invariant 3-way all-`N` classification.
4. **Non-Split Central Postnikov Pullback Dichotomy & Infinite Non-Split `C₄`-Tower
   (`tildeEXY_not_split_and_kills_c76`, `tildeEEE_not_split_and_c76_survives`,
   `infinite_nonsplit_c4_postnikov_tower`):**
   - Strips the split direct-product assumption in `Q₈ × C₂^(r+1)` to genuinely **non-split**
     order-32 central extensions `1 → C₂ → Ẽ_ω → Q₈ × C₂ → 1`:
     * On `Ẽ_{X⌣Y}` (non-split!), `δ₂ Z = π^*(X ⌣ Y)` **kills** `π^* C₇₆ = δ₄(π^* X ⌣ Z ⌣ π^* E)`
       identically (**zero Lean axioms**).
     * On `Ẽ_{E⌣E} ≅ Q₈ × C₄` (also non-split!), `π^* C₇₆` **survives non-trivially** in `H⁴` and
       lifts across the **entire infinite non-split `C₄` Postnikov tower**
       `[C̃₇₆^(r)] ≠ 0 ∈ H^(4+r)(Q₈ × (ℤ/4)^(r+1), 𝔽₂)` for **every `r : ℕ` to infinity**.
-/

set_option autoImplicit false

namespace Lane1.Rung5

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open HexagonCohomology
open Lane1.Forcing
open Lane1.Rung2
open Lane1.Rung3
open Lane1.Rung4

/-! ## 1. Universal Boolean Phase-State Orthogonal-Array Iff & Exact Binary Griesmer `⌈3(k+1)/2⌉` Iff -/

section BooleanPhaseAndGriesmerIff

/-- Conjugate binary-phase state vector `(±i)^{p(x)}` for an arbitrary Boolean predicate `p`. -/
noncomputable def phaseVec {n : ℕ} (p : (Fin n → Bool) → Bool) (s : Bool)
    (x : Fin n → Bool) : ℂ :=
  if p x then (if s then Complex.I else -Complex.I) else 1

lemma star_mul_phaseVec {n : ℕ} (p : (Fin n → Bool) → Bool) (s : Bool) (x : Fin n → Bool) :
    star (phaseVec p s x) * phaseVec p s x = 1 := by
  unfold phaseVec
  cases p x <;> cases s <;> simp

lemma phaseVec_false_eq_star_true {n : ℕ} (p : (Fin n → Bool) → Bool) (x : Fin n → Bool) :
    phaseVec p false x = star (phaseVec p true x) := by
  unfold phaseVec
  cases p x <;> simp

/-- Rank-1 pure density matrix `ρ_{p,s}` of an arbitrary Boolean phase predicate `p`. -/
noncomputable def phaseProj {n : ℕ} (p : (Fin n → Bool) → Bool) (s : Bool) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun x y => ((2 : ℂ) ^ n)⁻¹ * (phaseVec p s x * star (phaseVec p s y))

theorem phaseProj_pure {n : ℕ} (p : (Fin n → Bool) → Bool) (s : Bool) :
    (phaseProj p s).IsHermitian ∧
    phaseProj p s * phaseProj p s = phaseProj p s ∧
    (phaseProj p s).trace = 1 := by
  have hcard : (Fintype.card (Fin n → Bool) : ℂ) = (2 : ℂ) ^ n := by
    simp [Fintype.card_pi]
  have h2n : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · ext x y
    simp only [conjTranspose_apply, phaseProj, of_apply, star_mul', star_inv₀, star_pow,
      star_ofNat, star_star]
    ring
  · ext x y
    simp only [Matrix.mul_apply, phaseProj, of_apply]
    calc ∑ z : Fin n → Bool,
          (((2 : ℂ) ^ n)⁻¹ * (phaseVec p s x * star (phaseVec p s z))) *
            (((2 : ℂ) ^ n)⁻¹ * (phaseVec p s z * star (phaseVec p s y)))
        = ∑ _z : Fin n → Bool,
            (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
              (phaseVec p s x * star (phaseVec p s y)) := by
          refine Finset.sum_congr rfl fun z _ => ?_
          have hzz := star_mul_phaseVec p s z
          calc (((2 : ℂ) ^ n)⁻¹ * (phaseVec p s x * star (phaseVec p s z))) *
                (((2 : ℂ) ^ n)⁻¹ * (phaseVec p s z * star (phaseVec p s y)))
              = (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
                  (phaseVec p s x * (star (phaseVec p s z) * phaseVec p s z) *
                    star (phaseVec p s y)) := by ring
            _ = (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
                  (phaseVec p s x * star (phaseVec p s y)) := by rw [hzz, mul_one]
      _ = ((2 : ℂ) ^ n)⁻¹ * (phaseVec p s x * star (phaseVec p s y)) := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard]
          field_simp [h2n]
  · simp only [Matrix.trace, Matrix.diag_apply, phaseProj, of_apply]
    have hdiag : ∀ x : Fin n → Bool,
        ((2 : ℂ) ^ n)⁻¹ * (phaseVec p s x * star (phaseVec p s x)) = ((2 : ℂ) ^ n)⁻¹ := by
      intro x
      have hxx : phaseVec p s x * star (phaseVec p s x) = 1 := by
        rw [mul_comm]; exact star_mul_phaseVec p s x
      rw [hxx, mul_one]
    simp_rw [hdiag]
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard, mul_inv_cancel₀ h2n]

/-- Every conjugate Boolean phase-state pair `(phaseProj p false, phaseProj p true)` collides
identically across all `(4^n + 2^n)/2` even-`Y` global Pauli observables. -/
theorem phaseProj_evenY_collision {n : ℕ} (p : (Fin n → Bool) → Bool)
    (v : V n) (heven : yCount v % 2 = 0) :
    (phaseProj p false * pauliWord n v).trace =
      (phaseProj p true * pauliWord n v).trace := by
  have hpow : ((-1 : ℂ) ^ yCount v) = 1 := by
    have hsplit : yCount v = 2 * (yCount v / 2) := by omega
    rw [hsplit, pow_mul, neg_one_sq, one_pow]
  have hreal : ∀ x y : Fin n → Bool, star (pauliWord n v x y) = pauliWord n v x y := by
    intro x y
    rw [star_pauliWord_entry, hpow, one_mul]
  have hsym : ∀ x y : Fin n → Bool, pauliWord n v y x = pauliWord n v x y := by
    intro x y
    have hherm := congrFun (congrFun (pauliWord_isHermitian n v).eq x) y
    simp only [conjTranspose_apply] at hherm
    rw [← hherm, hreal y x]
  have hconj_rho : ∀ x y : Fin n → Bool,
      phaseProj p false x y = phaseProj p true y x := by
    intro x y
    simp only [phaseProj, of_apply, phaseVec_false_eq_star_true, star_star]
    ring
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
  rw [hconj_rho x y, hsym x y]

lemma phaseVec_pair_diff {n : ℕ} (p : (Fin n → Bool) → Bool) (u v : Fin n → Bool) :
    phaseVec p true u * star (phaseVec p true v) -
      phaseVec p false u * star (phaseVec p false v) =
    (2 * Complex.I) *
      ((if p u = true then (1 : ℂ) else 0) -
       (if p v = true then (1 : ℂ) else 0)) := by
  unfold phaseVec
  cases p u <;> cases p v
  · simp
  · simp; ring
  · simp; ring
  · simp

/-- Fiber cardinality `|{x_B ∈ {0,1}^{Aᶜ} | p(merge A x_A x_B) = true}|` of `p⁻¹(true)` over `x_A`. -/
def fiberCount {n : ℕ} (p : (Fin n → Bool) → Bool) (A : Finset (Fin n))
    (xA : A → Bool) : ℕ :=
  (Finset.univ.filter (fun xB : (Aᶜ : Finset (Fin n)) → Bool => p (merge A xA xB) = true)).card

lemma fiberCount_cast_eq_sum {n : ℕ} (p : (Fin n → Bool) → Bool) (A : Finset (Fin n))
    (xA : A → Bool) :
    (fiberCount p A xA : ℂ) =
      ∑ xB : (Aᶜ : Finset (Fin n)) → Bool,
        if p (merge A xA xB) = true then (1 : ℂ) else 0 := by
  unfold fiberCount
  rw [Finset.sum_boole]

/-- **Universal Boolean Phase-State Marginal Equivalence Theorem (Orthogonal-Array Iff):**
for **every** Boolean function `p : (Fin n → Bool) → Bool` (linear or nonlinear!) and **every**
subsystem `A ⊆ Fin n`, `Tr_{Aᶜ}(phaseProj p false) = Tr_{Aᶜ}(phaseProj p true)` **if and only if**
`p⁻¹(true)` has constant fiber cardinality across all configurations `xA : A → Bool`. -/
theorem phaseProj_partialTrace_eq_iff_constantFiber {n : ℕ}
    (p : (Fin n → Bool) → Bool) (A : Finset (Fin n)) :
    partialTrace n A (phaseProj p false) = partialTrace n A (phaseProj p true) ↔
      ∀ xA yA : A → Bool, fiberCount p A xA = fiberCount p A yA := by
  have h2n_ne : ((2 : ℂ) ^ n)⁻¹ ≠ 0 := inv_ne_zero (pow_ne_zero n two_ne_zero)
  have h2i_ne : (2 * Complex.I : ℂ) ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  have hcoef_ne : (((2 : ℂ) ^ n)⁻¹ * (2 * Complex.I)) ≠ 0 := mul_ne_zero h2n_ne h2i_ne
  have hentry : ∀ xA yA : A → Bool,
      partialTrace n A (phaseProj p true) xA yA -
        partialTrace n A (phaseProj p false) xA yA =
      (((2 : ℂ) ^ n)⁻¹ * (2 * Complex.I)) *
        ((fiberCount p A xA : ℂ) - (fiberCount p A yA : ℂ)) := by
    intro xA yA
    simp only [partialTrace_apply, phaseProj, of_apply, ← Finset.mul_sum, ← mul_sub]
    rw [← Finset.sum_sub_distrib]
    simp_rw [phaseVec_pair_diff, ← Finset.mul_sum, Finset.sum_sub_distrib,
      ← fiberCount_cast_eq_sum]
    ring
  constructor
  · intro heq xA yA
    have h0 : partialTrace n A (phaseProj p true) xA yA -
        partialTrace n A (phaseProj p false) xA yA = 0 := by
      rw [heq, sub_self]
    rw [hentry xA yA, mul_eq_zero] at h0
    rcases h0 with hc | hsub
    · exact False.elim (hcoef_ne hc)
    · exact Nat.cast_inj.mp (sub_eq_zero.mp hsub)
  · intro hfib
    ext xA yA
    have h0 : partialTrace n A (phaseProj p true) xA yA -
        partialTrace n A (phaseProj p false) xA yA = 0 := by
      rw [hentry xA yA, hfib xA yA, sub_self, mul_zero]
    exact (sub_eq_zero.mp h0).symm

/-- `𝔽₂`-linear dot product `c · x = ∑_i c_i x_i ∈ ZMod 2`. -/
def parityDot {n : ℕ} (c : Fin n → ZMod 2) (x : Fin n → Bool) : ZMod 2 :=
  ∑ i : Fin n, c i * b2z (x i)

/-- Codimension-2 binary linear subspace indicator `{x | c₁ · x = 0 ∧ c₂ · x = 0}`. -/
def codim2Pole {n : ℕ} (c₁ c₂ : Fin n → ZMod 2) (x : Fin n → Bool) : Bool :=
  decide (parityDot c₁ x = 0 ∧ parityDot c₂ x = 0)

/-- Support finset `{i ∈ Fin n | c i ≠ 0}` and Hamming weight of a `ZMod 2` parity vector. -/
def suppSet {n : ℕ} (c : Fin n → ZMod 2) : Finset (Fin n) :=
  Finset.univ.filter (fun i : Fin n => c i ≠ 0)

def hammingWt {n : ℕ} (c : Fin n → ZMod 2) : ℕ :=
  (suppSet c).card

lemma zmod2_ne_zero_iff (a : ZMod 2) : a ≠ 0 ↔ a = 1 := by
  rcases zmod2_cases a with rfl | rfl <;> decide

lemma parityDot_add {n : ℕ} (c₁ c₂ : Fin n → ZMod 2) (x : Fin n → Bool) :
    parityDot (c₁ + c₂) x = parityDot c₁ x + parityDot c₂ x := by
  unfold parityDot
  simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]

lemma parityDot_zero_vec {n : ℕ} (c : Fin n → ZMod 2) :
    parityDot c (fun _ => false) = 0 := by
  unfold parityDot
  simp [b2z]

lemma parityDot_flipAt {n : ℕ} (c : Fin n → ZMod 2) (u : Fin n) (x : Fin n → Bool) :
    parityDot c (flipAt u x) = parityDot c x + c u := by
  unfold parityDot
  have hmem : u ∈ (Finset.univ : Finset (Fin n)) := Finset.mem_univ u
  rw [← Finset.add_sum_erase Finset.univ _ hmem,
      ← Finset.add_sum_erase Finset.univ (fun i => c i * b2z (x i)) hmem]
  rw [flipAt_self, b2z_not]
  have hrest : (∑ i ∈ Finset.univ.erase u, c i * b2z (flipAt u x i)) =
      ∑ i ∈ Finset.univ.erase u, c i * b2z (x i) := by
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [flipAt_of_ne u i (Finset.ne_of_mem_erase hi)]
  rw [hrest]
  ring

lemma parityDot_merge_shift {n : ℕ} (c : Fin n → ZMod 2) (A : Finset (Fin n))
    (xA yA : A → Bool) (xB : (Aᶜ : Finset (Fin n)) → Bool) :
    parityDot c (merge A yA xB) =
      parityDot c (merge A xA xB) +
        (parityDot c (merge A yA (fun _ => false)) -
         parityDot c (merge A xA (fun _ => false))) := by
  unfold parityDot
  have hdiff : ∀ i : Fin n,
      c i * b2z (merge A yA xB i) - c i * b2z (merge A xA xB i) =
        c i * b2z (merge A yA (fun _ => false) i) -
        c i * b2z (merge A xA (fun _ => false) i) := by
    intro i
    dsimp [merge]
    by_cases hi : i ∈ A <;> simp [hi]
  have hsum : (∑ i : Fin n, (c i * b2z (merge A yA xB i) - c i * b2z (merge A xA xB i))) =
      ∑ i : Fin n, (c i * b2z (merge A yA (fun _ => false) i) -
        c i * b2z (merge A xA (fun _ => false) i)) :=
    Finset.sum_congr rfl fun i _ => hdiff i
  simp only [Finset.sum_sub_distrib] at hsum
  calc (∑ i : Fin n, c i * b2z (merge A yA xB i))
      = (∑ i : Fin n, c i * b2z (merge A xA xB i)) +
          ((∑ i : Fin n, c i * b2z (merge A yA xB i)) -
           (∑ i : Fin n, c i * b2z (merge A xA xB i))) := by ring
    _ = (∑ i : Fin n, c i * b2z (merge A xA xB i)) +
          ((∑ i : Fin n, c i * b2z (merge A yA (fun _ => false) i)) -
           (∑ i : Fin n, c i * b2z (merge A xA (fun _ => false) i))) := by rw [hsum]

/-- **Codimension-2 Tomographic Blindness ↔ Dual-Distance `≥ k + 1` Iff Theorem:**
for **every** linearly independent pair `c₁, c₂ : Fin n → ZMod 2` (`c₁ ≠ 0`, `c₂ ≠ 0`, `c₁ + c₂ ≠ 0`)
and **every** `k : ℕ`, `phaseProj (codim2Pole c₁ c₂) false` and `true` have identical `A`-reduced
density matrices for all `|A| ≤ k` **if and only if** `wt(c₁), wt(c₂), wt(c₁ + c₂) ≥ k + 1`. -/
theorem codim2_k_site_blind_iff_dual_distance {n k : ℕ}
    (c₁ c₂ : Fin n → ZMod 2) (hc₁ : c₁ ≠ 0) (hc₂ : c₂ ≠ 0) (hc₁₂ : c₁ + c₂ ≠ 0) :
    (∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (phaseProj (codim2Pole c₁ c₂) false) =
        partialTrace n A (phaseProj (codim2Pole c₁ c₂) true)) ↔
    (k + 1 ≤ hammingWt c₁ ∧ k + 1 ≤ hammingWt c₂ ∧ k + 1 ≤ hammingWt (c₁ + c₂)) := by
  have htwo_z2 : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  constructor
  · intro hblind
    have hcheck : ∀ (c : Fin n → ZMod 2), c ≠ 0 →
        (∀ x : Fin n → Bool, codim2Pole c₁ c₂ x = true → parityDot c x = 0) →
        k + 1 ≤ hammingWt c := by
      intro c hc hvanish
      by_contra hlt
      have hle : (suppSet c).card ≤ k := by unfold hammingWt at hlt; omega
      have hex_i : ∃ i₀ : Fin n, c i₀ ≠ 0 := by
        by_contra hall
        apply hc
        funext i
        by_contra hni
        exact hall ⟨i, hni⟩
      obtain ⟨i₀, hi₀_ne⟩ := hex_i
      have hi₀_eq1 : c i₀ = 1 := (zmod2_ne_zero_iff (c i₀)).mp hi₀_ne
      let A := suppSet c
      have hi₀_A : i₀ ∈ A := Finset.mem_filter.mpr ⟨Finset.mem_univ i₀, hi₀_ne⟩
      have hfib := (phaseProj_partialTrace_eq_iff_constantFiber (codim2Pole c₁ c₂) A).mp
        (hblind A hle) (fun _ => false) (fun j => decide (j.1 = i₀))
      have hpos : 0 < fiberCount (codim2Pole c₁ c₂) A (fun _ => false) := by
        unfold fiberCount
        refine Finset.card_pos.mpr ⟨fun _ => false, ?_⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        have hm0 : merge A (fun _ => false) (fun _ => false) = fun _ => false := by
          funext i; dsimp [merge]; by_cases hi : i ∈ A <;> simp [hi]
        rw [hm0]
        unfold codim2Pole
        simp [parityDot_zero_vec]
      have hzero : fiberCount (codim2Pole c₁ c₂) A (fun j => decide (j.1 = i₀)) = 0 := by
        unfold fiberCount
        rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
        intro xB _ hmem
        have hp0 := hvanish _ hmem
        have hp1 : parityDot c (merge A (fun j => decide (j.1 = i₀)) xB) = 1 := by
          unfold parityDot
          rw [Finset.sum_eq_single i₀]
          · dsimp [merge]
            simp [hi₀_A, hi₀_eq1, b2z]
          · intro i _ hne
            by_cases hi : i ∈ A
            · dsimp [merge]
              simp [hi, hne, b2z]
            · have hci0 : c i = 0 := by
                by_contra hci
                exact hi (Finset.mem_filter.mpr ⟨Finset.mem_univ i, hci⟩)
              rw [hci0, zero_mul]
          · intro hnot
            exact False.elim (hnot (Finset.mem_univ i₀))
        rw [hp1] at hp0
        exact one_ne_zero hp0
      omega
    refine ⟨hcheck c₁ hc₁ (fun x hx => ((of_decide_eq_true hx).1)),
            hcheck c₂ hc₂ (fun x hx => ((of_decide_eq_true hx).2)),
            hcheck (c₁ + c₂) hc₁₂ (fun x hx => by
              have hp := of_decide_eq_true hx
              rw [parityDot_add, hp.1, hp.2, add_zero])⟩
  · rintro ⟨hw₁, hw₂, hw₁₂⟩ A hA
    rw [phaseProj_partialTrace_eq_iff_constantFiber]
    obtain ⟨w, hw_supp, hwA⟩ :=
      exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA hw₁₂)
    have hw_sum1 : c₁ w + c₂ w = 1 :=
      (zmod2_ne_zero_iff ((c₁ + c₂) w)).mp (Finset.mem_filter.mp hw_supp).2
    have hw_split : (c₁ w = 1 ∧ c₂ w = 0) ∨ (c₁ w = 0 ∧ c₂ w = 1) := by
      rcases zmod2_cases (c₁ w) with h1 | h1 <;> rcases zmod2_cases (c₂ w) with h2 | h2
      · rw [h1, h2] at hw_sum1; exact False.elim (zero_ne_one hw_sum1)
      · exact Or.inr ⟨h1, h2⟩
      · exact Or.inl ⟨h1, h2⟩
      · rw [h1, h2, htwo_z2 1] at hw_sum1; exact False.elim (zero_ne_one hw_sum1)
    intro xA yA
    let δ₁ : ZMod 2 :=
      parityDot c₁ (merge A yA (fun _ => false)) - parityDot c₁ (merge A xA (fun _ => false))
    let δ₂ : ZMod 2 :=
      parityDot c₂ (merge A yA (fun _ => false)) - parityDot c₂ (merge A xA (fun _ => false))
    have hshift1 : ∀ xB, parityDot c₁ (merge A yA xB) = parityDot c₁ (merge A xA xB) + δ₁ :=
      fun xB => parityDot_merge_shift c₁ A xA yA xB
    have hshift2 : ∀ xB, parityDot c₂ (merge A yA xB) = parityDot c₂ (merge A xA xB) + δ₂ :=
      fun xB => parityDot_merge_shift c₂ A xA yA xB
    have hex_perm : ∃ τ : Equiv.Perm ((Aᶜ : Finset (Fin n)) → Bool),
        ∀ xB : (Aᶜ : Finset (Fin n)) → Bool,
          codim2Pole c₁ c₂ (merge A yA (τ xB)) = codim2Pole c₁ c₂ (merge A xA xB) := by
      rcases hw_split with ⟨hw1, hw2⟩ | ⟨hw1, hw2⟩
      · obtain ⟨v, hv_supp, hvA⟩ :=
          exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA hw₂)
        have hv2 : c₂ v = 1 := (zmod2_ne_zero_iff (c₂ v)).mp (Finset.mem_filter.mp hv_supp).2
        let u₁ : (Aᶜ : Finset (Fin n)) := ⟨v, Finset.mem_compl.mpr hvA⟩
        let u₂ : (Aᶜ : Finset (Fin n)) := ⟨w, Finset.mem_compl.mpr hwA⟩
        let b₁ : Bool := decide (δ₂ = 1)
        let δ₁' : ZMod 2 := δ₁ + (if b₁ then c₁ v else 0)
        let b₂ : Bool := decide (δ₁' = 1)
        refine ⟨(flipCompPerm u₁ b₁).trans (flipCompPerm u₂ b₂), fun xB => ?_⟩
        dsimp only [Equiv.trans_apply]
        have hs1_1 : parityDot c₁ (merge A yA (flipCompPerm u₁ b₁ xB)) =
            parityDot c₁ (merge A xA xB) + δ₁' := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂ with hd2 | hd2
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd2]; decide
            dsimp only [δ₁']; rw [hb0]; simp [hshift1]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd2]; decide
            dsimp only [δ₁', u₁]; rw [hb1]; simp only [↓reduceIte, parityDot_flipAt, hshift1]; ring
        have hs1_2 : parityDot c₂ (merge A yA (flipCompPerm u₁ b₁ xB)) =
            parityDot c₂ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂ with hd2 | hd2
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd2]; decide
            simp [hb0, hshift2, hd2]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd2]; decide
            rw [hb1]; dsimp only [u₁]
            simp [parityDot_flipAt, hshift2, hv2, hd2, add_assoc, htwo_z2]
        have hp1 : parityDot c₁ (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            parityDot c₁ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁' with hd1 | hd1
          · have hb0 : b₂ = false := by dsimp [b₂]; rw [hd1]; decide
            simp [hb0, hs1_1, hd1]
          · have hb1 : b₂ = true := by dsimp [b₂]; rw [hd1]; decide
            rw [hb1]; dsimp only [u₂]
            simp [parityDot_flipAt, hs1_1, hw1, hd1, add_assoc, htwo_z2]
        have hp2 : parityDot c₂ (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            parityDot c₂ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          cases b₂ <;> dsimp only [u₂] <;> simp [parityDot_flipAt, hs1_2, hw2]
        unfold codim2Pole
        rw [hp1, hp2]
      · obtain ⟨v, hv_supp, hvA⟩ :=
          exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA hw₁)
        have hv1 : c₁ v = 1 := (zmod2_ne_zero_iff (c₁ v)).mp (Finset.mem_filter.mp hv_supp).2
        let u₁ : (Aᶜ : Finset (Fin n)) := ⟨v, Finset.mem_compl.mpr hvA⟩
        let u₂ : (Aᶜ : Finset (Fin n)) := ⟨w, Finset.mem_compl.mpr hwA⟩
        let b₁ : Bool := decide (δ₁ = 1)
        let δ₂' : ZMod 2 := δ₂ + (if b₁ then c₂ v else 0)
        let b₂ : Bool := decide (δ₂' = 1)
        refine ⟨(flipCompPerm u₁ b₁).trans (flipCompPerm u₂ b₂), fun xB => ?_⟩
        dsimp only [Equiv.trans_apply]
        have hs1_1 : parityDot c₁ (merge A yA (flipCompPerm u₁ b₁ xB)) =
            parityDot c₁ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁ with hd1 | hd1
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd1]; decide
            simp [hb0, hshift1, hd1]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd1]; decide
            rw [hb1]; dsimp only [u₁]
            simp [parityDot_flipAt, hshift1, hv1, hd1, add_assoc, htwo_z2]
        have hs1_2 : parityDot c₂ (merge A yA (flipCompPerm u₁ b₁ xB)) =
            parityDot c₂ (merge A xA xB) + δ₂' := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁ with hd1 | hd1
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd1]; decide
            dsimp only [δ₂']; rw [hb0]; simp [hshift2]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd1]; decide
            dsimp only [δ₂', u₁]; rw [hb1]; simp only [↓reduceIte, parityDot_flipAt, hshift2]; ring
        have hp1 : parityDot c₁ (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            parityDot c₁ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          cases b₂ <;> dsimp only [u₂] <;> simp [parityDot_flipAt, hs1_1, hw1]
        have hp2 : parityDot c₂ (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            parityDot c₂ (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂' with hd2 | hd2
          · have hb0 : b₂ = false := by dsimp [b₂]; rw [hd2]; decide
            simp [hb0, hs1_2, hd2]
          · have hb1 : b₂ = true := by dsimp [b₂]; rw [hd2]; decide
            rw [hb1]; dsimp only [u₂]
            simp [parityDot_flipAt, hs1_2, hw2, hd2, add_assoc, htwo_z2]
        unfold codim2Pole
        rw [hp1, hp2]
    obtain ⟨τ, hτ⟩ := hex_perm
    unfold fiberCount
    refine Finset.card_bij (fun xB _ => τ xB) ?_ ?_ ?_
    · intro xB hxB
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hxB ⊢
      rw [hτ xB, hxB]
    · intro xB₁ _ xB₂ _ heq
      exact τ.injective heq
    · intro yB hyB
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hyB
      refine ⟨τ.symm yB, ?_, τ.apply_symm_apply yB⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rw [← hτ (τ.symm yB), τ.apply_symm_apply, hyB]

/-- **Binary Griesmer Double-Counting Bound for Dimension-2 Dual Codes:**
at every cell `i ∈ Fin n`, at most two of `{c₁ i, c₂ i, (c₁ + c₂) i}` are nonzero, so
`wt(c₁) + wt(c₂) + wt(c₁ + c₂) ≤ 2n`. -/
theorem codim2_weight_sum_le_two_mul {n : ℕ} (c₁ c₂ : Fin n → ZMod 2) :
    hammingWt c₁ + hammingWt c₂ + hammingWt (c₁ + c₂) ≤ 2 * n := by
  have hwt : ∀ c : Fin n → ZMod 2, hammingWt c = ∑ i : Fin n, if c i ≠ 0 then 1 else 0 := by
    intro c; unfold hammingWt suppSet; rw [Finset.card_filter]
  rw [hwt c₁, hwt c₂, hwt (c₁ + c₂), ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  have hle2 : ∀ a b : ZMod 2,
      (if a ≠ 0 then 1 else 0) + (if b ≠ 0 then 1 else 0) +
        (if a + b ≠ 0 then 1 else 0) ≤ 2 := by
    decide
  have hpt : ∀ i : Fin n,
      (if c₁ i ≠ 0 then 1 else 0) + (if c₂ i ≠ 0 then 1 else 0) +
        (if (c₁ + c₂) i ≠ 0 then 1 else 0) ≤ 2 := fun i => hle2 (c₁ i) (c₂ i)
  calc (∑ i : Fin n, ((if c₁ i ≠ 0 then 1 else 0) + (if c₂ i ≠ 0 then 1 else 0) +
          (if (c₁ + c₂) i ≠ 0 then 1 else 0)))
      ≤ ∑ _i : Fin n, 2 := Finset.sum_le_sum fun i _ => hpt i
    _ = 2 * n := by simp [Nat.mul_comm]

/-- Griesmer half-block size `⌈(k + 1) / 2⌉ = (k + 2) / 2`. -/
def gHalf (k : ℕ) : ℕ := (k + 2) / 2

/-- Griesmer-optimal first parity check `c₁` supported on `[0, k]` (weight `k + 1`). -/
def griesmerC1 (n k : ℕ) : Fin n → ZMod 2 :=
  fun i => if i.val ≤ k then 1 else 0

/-- Griesmer-optimal second parity check `c₂` supported on `[gHalf k, gHalf k + k + 1)`
(weight `k + 1`, total active length `gHalf k + (k + 1) = (3 * (k + 1) + 1) / 2`). -/
def griesmerC2 (n k : ℕ) : Fin n → ZMod 2 :=
  fun i => if gHalf k ≤ i.val ∧ i.val < gHalf k + (k + 1) then 1 else 0

/-- Griesmer-optimal rank-1 chiral phase density matrix on `n ≥ ⌈3(k+1)/2⌉` qubits. -/
noncomputable def griesmerProj (n k : ℕ) (s : Bool) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  phaseProj (codim2Pole (griesmerC1 n k) (griesmerC2 n k)) s

lemma griesmer_weights_and_indep {n k : ℕ} (hk : 1 ≤ k) (hn : (3 * (k + 1) + 1) / 2 ≤ n) :
    griesmerC1 n k ≠ 0 ∧
    griesmerC2 n k ≠ 0 ∧
    griesmerC1 n k + griesmerC2 n k ≠ 0 ∧
    k + 1 ≤ hammingWt (griesmerC1 n k) ∧
    k + 1 ≤ hammingWt (griesmerC2 n k) ∧
    k + 1 ≤ hammingWt (griesmerC1 n k + griesmerC2 n k) := by
  have hlen : gHalf k + (k + 1) ≤ n := by unfold gHalf; omega
  have hgh_ge1 : 1 ≤ gHalf k := by unfold gHalf; omega
  have hgh_le : gHalf k ≤ k + 1 := by unfold gHalf; omega
  have h2gh : k + 1 ≤ 2 * gHalf k := by unfold gHalf; omega
  have hw1 : k + 1 ≤ hammingWt (griesmerC1 n k) := by
    let f1 : Fin (k + 1) → Fin n := fun j => ⟨j.val, by omega⟩
    have hf1 : Function.Injective f1 := fun a b h =>
      Fin.ext (by simpa [f1] using congrArg Fin.val h)
    let emb : Fin (k + 1) ↪ Fin n := ⟨f1, hf1⟩
    have hsub : Finset.map emb Finset.univ ⊆ suppSet (griesmerC1 n k) := by
      intro i hi
      rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      have hj_le : j.val ≤ k := by omega
      simp only [griesmerC1, emb, f1, Function.Embedding.coeFn_mk, hj_le, ↓reduceIte]
      exact one_ne_zero
    simpa [hammingWt] using Finset.card_le_card hsub
  have hw2 : k + 1 ≤ hammingWt (griesmerC2 n k) := by
    let f2 : Fin (k + 1) → Fin n := fun j => ⟨gHalf k + j.val, by omega⟩
    have hf2 : Function.Injective f2 := fun a b h => by
      have hv : gHalf k + a.val = gHalf k + b.val := congrArg Fin.val h
      exact Fin.ext (by omega)
    let emb : Fin (k + 1) ↪ Fin n := ⟨f2, hf2⟩
    have hsub : Finset.map emb Finset.univ ⊆ suppSet (griesmerC2 n k) := by
      intro i hi
      rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      have hj_in : gHalf k ≤ gHalf k + j.val ∧ gHalf k + j.val < gHalf k + (k + 1) := by omega
      simp only [griesmerC2, emb, f2, Function.Embedding.coeFn_mk, hj_in]
      exact one_ne_zero
    simpa [hammingWt] using Finset.card_le_card hsub
  have hw12 : k + 1 ≤ hammingWt (griesmerC1 n k + griesmerC2 n k) := by
    let f12 : Fin (2 * gHalf k) → Fin n := fun j =>
      ⟨if j.val < gHalf k then j.val else (k + 1) + (j.val - gHalf k), by
        have hj_lt : j.val < 2 * gHalf k := j.isLt
        by_cases h : j.val < gHalf k
        · simp only [h, ↓reduceIte]; omega
        · simp only [h, ↓reduceIte]; omega⟩
    have hf12 : Function.Injective f12 := fun a b h => by
      have hv : (f12 a).val = (f12 b).val := congrArg Fin.val h
      dsimp only [f12] at hv
      by_cases ha : a.val < gHalf k <;> by_cases hb : b.val < gHalf k
      · simp only [ha, hb, ↓reduceIte] at hv; exact Fin.ext hv
      · simp only [ha, hb, ↓reduceIte] at hv; omega
      · simp only [ha, hb, ↓reduceIte] at hv; omega
      · simp only [ha, hb, ↓reduceIte] at hv; exact Fin.ext (by omega)
    let emb : Fin (2 * gHalf k) ↪ Fin n := ⟨f12, hf12⟩
    have hsub : Finset.map emb Finset.univ ⊆ suppSet (griesmerC1 n k + griesmerC2 n k) := by
      intro i hi
      rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
      have hj_lt : j.val < 2 * gHalf k := j.isLt
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      simp only [Pi.add_apply, griesmerC1, griesmerC2, emb, f12, Function.Embedding.coeFn_mk]
      by_cases hj : j.val < gHalf k
      · have h1 : j.val ≤ k := by omega
        have h2 : ¬ (gHalf k ≤ j.val ∧ j.val < gHalf k + (k + 1)) := by omega
        simp only [hj, ↓reduceIte, h1, h2, add_zero]
        exact one_ne_zero
      · have h1 : ¬ ((k + 1) + (j.val - gHalf k) ≤ k) := by omega
        have h2 : gHalf k ≤ (k + 1) + (j.val - gHalf k) ∧
            (k + 1) + (j.val - gHalf k) < gHalf k + (k + 1) := by omega
        simp only [hj, ↓reduceIte, h1, h2, zero_add]
        exact one_ne_zero
    have hcard : 2 * gHalf k ≤ hammingWt (griesmerC1 n k + griesmerC2 n k) := by
      simpa [hammingWt] using Finset.card_le_card hsub
    omega
  have hne_of_wt : ∀ c : Fin n → ZMod 2, k + 1 ≤ hammingWt c → c ≠ 0 := by
    intro c hwt hc0
    subst hc0
    have hz : hammingWt (0 : Fin n → ZMod 2) = 0 := by
      unfold hammingWt suppSet; simp
    omega
  exact ⟨hne_of_wt _ hw1, hne_of_wt _ hw2, hne_of_wt _ hw12, hw1, hw2, hw12⟩

/-- **Exact Binary Griesmer Threshold Iff Theorem (`∀ k ≥ 1, ∀ n : ℕ`):**
a linearly independent codimension-2 binary chiral phase pair on `n` qubits is `k`-site
tomographically blind across all `|A| ≤ k` **if and only if** `n ≥ (3 * (k + 1) + 1) / 2`
(`= ⌈3(k+1)/2⌉`). In particular, at `k = 3`, `n = 6` suffices (beating Rung 4's `2k + 1 = 7`),
while `n ≤ 5` is universally impossible! -/
theorem griesmer_k_site_blind_threshold_iff {n k : ℕ} (hk : 1 ≤ k) :
    (∃ c₁ c₂ : Fin n → ZMod 2,
      c₁ ≠ 0 ∧ c₂ ≠ 0 ∧ c₁ + c₂ ≠ 0 ∧
      ∀ (A : Finset (Fin n)), A.card ≤ k →
        partialTrace n A (phaseProj (codim2Pole c₁ c₂) false) =
          partialTrace n A (phaseProj (codim2Pole c₁ c₂) true)) ↔
    (3 * (k + 1) + 1) / 2 ≤ n := by
  constructor
  · rintro ⟨c₁, c₂, hc₁, hc₂, hc₁₂, hblind⟩
    have hw := (codim2_k_site_blind_iff_dual_distance c₁ c₂ hc₁ hc₂ hc₁₂).mp hblind
    have hsum := codim2_weight_sum_le_two_mul c₁ c₂
    omega
  · intro hn
    obtain ⟨hc₁, hc₂, hc₁₂, hw₁, hw₂, hw₁₂⟩ := griesmer_weights_and_indep hk hn
    refine ⟨griesmerC1 n k, griesmerC2 n k, hc₁, hc₂, hc₁₂, ?_⟩
    exact (codim2_k_site_blind_iff_dual_distance (griesmerC1 n k) (griesmerC2 n k)
      hc₁ hc₂ hc₁₂).mpr ⟨hw₁, hw₂, hw₁₂⟩

/-- **Griesmer-Optimal Constant `∓1/2` `(k+1)`-Body Signal & Non-Stabiliser Escape
(`∀ k ≥ 1, ∀ n ≥ ⌈3(k+1)/2⌉`):**
even at the tightened Griesmer minimum `n = ⌈3(k+1)/2⌉` (e.g. `n = 6, k = 3`), `griesmerProj n k s`
collides across all `|A| ≤ k` reduced density matrices and all even-`Y` Paulis while achieving
**constant `∓1/2` expectation** on `(k+1)`-body `Y₀ Z₁ ⋯ Z_k` and escaping **every**
`SignedStabiliser n L`. -/
theorem griesmerProj_y0zk_trace_and_not_stabiliser {n k : ℕ}
    (hk : 1 ≤ k) (hn : (3 * (k + 1) + 1) / 2 ≤ n) :
    (∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (griesmerProj n k false) = partialTrace n A (griesmerProj n k true)) ∧
    (∀ (v : V n), yCount v % 2 = 0 →
      (griesmerProj n k false * pauliWord n v).trace =
        (griesmerProj n k true * pauliWord n v).trace) ∧
    (griesmerProj n k false * pauliWord n (vY0Zk n k)).trace = (1 : ℂ) / 2 ∧
    (griesmerProj n k true * pauliWord n (vY0Zk n k)).trace = -((1 : ℂ) / 2) ∧
    ∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      griesmerProj n k s ≠ normProj S := by
  obtain ⟨hc₁, hc₂, hc₁₂, hw₁, hw₂, hw₁₂⟩ := griesmer_weights_and_indep hk hn
  have hblind : ∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (griesmerProj n k false) = partialTrace n A (griesmerProj n k true) :=
    (codim2_k_site_blind_iff_dual_distance (griesmerC1 n k) (griesmerC2 n k) hc₁ hc₂ hc₁₂).mpr
      ⟨hw₁, hw₂, hw₁₂⟩
  have heven : ∀ (v : V n), yCount v % 2 = 0 →
      (griesmerProj n k false * pauliWord n v).trace =
        (griesmerProj n k true * pauliWord n v).trace :=
    fun v hv => phaseProj_evenY_collision _ v hv
  have hn1 : 1 ≤ n := by omega
  have hgh_ge1 : 1 ≤ gHalf k := by unfold gHalf; omega
  have hlen : gHalf k + (k + 1) ≤ n := by unfold gHalf; omega
  let i₀ : Fin n := ⟨0, hn1⟩
  let iLast : Fin n := ⟨k + 1, by omega⟩
  have hc1_eq_par1 : ∀ x : Fin n → Bool, parityDot (griesmerC1 n k) x = par1Z2 k x := by
    intro x
    unfold parityDot par1Z2 griesmerC1 S1Set
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : i.val ≤ k <;> simp [hi]
  have hc1_i0 : griesmerC1 n k i₀ = 1 := by simp [griesmerC1, i₀]
  have hgh_le : gHalf k ≤ k + 1 := by unfold gHalf; omega
  have hc2_i0 : griesmerC2 n k i₀ = 0 := by
    have hnot : ¬ (gHalf k ≤ 0 ∧ 0 < gHalf k + (k + 1)) := by omega
    dsimp only [griesmerC2, i₀]
    simp only [hnot, ↓reduceIte]
  have hc2_iLast : griesmerC2 n k iLast = 1 := by
    have hin1 : gHalf k ≤ k + 1 := by omega
    have hin2 : k + 1 < gHalf k + (k + 1) := by omega
    dsimp only [griesmerC2, iLast]
    simp only [hin1, hin2, and_self, ↓reduceIte]
  let pole := codim2Pole (griesmerC1 n k) (griesmerC2 n k)
  have eval_s : ∀ s : Bool,
      (griesmerProj n k s * pauliWord n (vY0Zk n k)).trace =
        if s then -((1 : ℂ) / 2) else (1 : ℂ) / 2 := by
    intro s
    let f : (Fin n → Bool) → ℂ := fun x =>
      (phaseVec pole s x * star (phaseVec pole s (flipAt i₀ x))) *
        (Complex.I * signOfZ2 (par1Z2 k x))
    have htrace : (griesmerProj n k s * pauliWord n (vY0Zk n k)).trace =
        ((2 : ℂ) ^ n)⁻¹ * ∑ x : Fin n → Bool, f x := by
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, griesmerProj, phaseProj,
        of_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_eq_single (flipAt i₀ x)]
      · rw [pauliWord_vY0Zk_entry hn1]
        dsimp [f, pole, i₀]
        simp only [↓reduceIte]
        ring
      · intro y _ hne
        rw [pauliWord_vY0Zk_entry hn1]
        dsimp [i₀] at hne
        simp [hne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ _))
    let T_z := Finset.univ.filter (fun x : Fin n → Bool => parityDot (griesmerC2 n k) x = 0)
    let T_nz := Finset.univ.filter (fun x : Fin n → Bool => ¬ (parityDot (griesmerC2 n k) x = 0))
    have hsplit : (∑ x : Fin n → Bool, f x) = (∑ x ∈ T_z, f x) + (∑ x ∈ T_nz, f x) := by
      dsimp [T_z, T_nz]
      exact (Finset.sum_filter_add_sum_filter_not Finset.univ
        (fun x => parityDot (griesmerC2 n k) x = 0) f).symm
    have hnz_zero : (∑ x ∈ T_nz, f x) = 0 := by
      refine complex_sum_eq_zero_of_involution T_nz (flipAt i₀) ?_ ?_ f ?_
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
        rw [parityDot_flipAt, hc2_i0, add_zero]
        exact hx
      · intro x _; exact flipAt_invol i₀ x
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx
        have hp2_flip : parityDot (griesmerC2 n k) (flipAt i₀ x) ≠ 0 := by
          rw [parityDot_flipAt, hc2_i0, add_zero]; exact hx
        have hpole1 : pole x = false := decide_eq_false (fun h => hx h.2)
        have hpole2 : pole (flipAt i₀ x) = false := decide_eq_false (fun h => hp2_flip h.2)
        dsimp [f]
        rw [flipAt_invol]
        unfold phaseVec
        have hi0_in1 : i₀ ∈ S1Set n k := by simp [S1Set, i₀]
        simp only [hpole1, hpole2, Bool.false_eq_true, ↓reduceIte, par1Z2_flipAt, hi0_in1,
          one_mul]
        rcases zmod2_cases (par1Z2 k x) with h1 | h1
        · rw [h1]; norm_num [signOfZ2]
        · rw [h1]; have h11 : (1 + 1 : ZMod 2) = 0 := by decide
          rw [h11]; norm_num [signOfZ2]
    have hz_const : ∀ x ∈ T_z, f x = if s then (-1 : ℂ) else 1 := by
      intro x hx
      simp only [T_z, Finset.mem_filter, Finset.mem_univ, true_and] at hx
      have hp2_flip : parityDot (griesmerC2 n k) (flipAt i₀ x) = 0 := by
        rw [parityDot_flipAt, hc2_i0, add_zero]; exact hx
      dsimp [f]
      rcases zmod2_cases (par1Z2 k x) with h1 | h1
      · have hc1_x : parityDot (griesmerC1 n k) x = 0 := (hc1_eq_par1 x).trans h1
        have hc1_flip : parityDot (griesmerC1 n k) (flipAt i₀ x) = 1 := by
          rw [parityDot_flipAt, hc1_x, hc1_i0, zero_add]
        have hpole1 : pole x = true := decide_eq_true ⟨hc1_x, hx⟩
        have hpole2 : pole (flipAt i₀ x) = false :=
          decide_eq_false (fun h => one_ne_zero (hc1_flip.symm.trans h.1))
        unfold phaseVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
      · have hc1_x : parityDot (griesmerC1 n k) x = 1 := (hc1_eq_par1 x).trans h1
        have hc1_flip : parityDot (griesmerC1 n k) (flipAt i₀ x) = 0 := by
          rw [parityDot_flipAt, hc1_x, hc1_i0]; decide
        have hpole1 : pole x = false :=
          decide_eq_false (fun h => one_ne_zero (hc1_x.symm.trans h.1))
        have hpole2 : pole (flipAt i₀ x) = true := decide_eq_true ⟨hc1_flip, hp2_flip⟩
        unfold phaseVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
    have hcard_eq : T_z.card = T_nz.card := by
      refine Finset.card_bij (fun x _ => flipAt iLast x) ?_ ?_ ?_
      · intro x hx
        simp only [T_z, T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
        rw [parityDot_flipAt, hx, hc2_iLast, zero_add]
        exact one_ne_zero
      · intro x₁ _ x₂ _ heq
        have := congrArg (flipAt iLast) heq
        rwa [flipAt_invol, flipAt_invol] at this
      · intro y hy
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hy
        refine ⟨flipAt iLast y, ?_, flipAt_invol iLast y⟩
        simp only [T_z, Finset.mem_filter, Finset.mem_univ, true_and]
        rw [parityDot_flipAt, hc2_iLast]
        rcases zmod2_cases (parityDot (griesmerC2 n k) y) with h0 | h1
        · exact False.elim (hy h0)
        · rw [h1]; decide
    have hcard_tot : T_z.card + T_nz.card = 2 ^ n := by
      have htot := Finset.card_filter_add_card_filter_not (s := Finset.univ)
        (fun x : Fin n → Bool => parityDot (griesmerC2 n k) x = 0)
      dsimp [T_z, T_nz]
      rw [htot, Finset.card_univ, Fintype.card_pi]
      simp
    have hcard_z : (T_z.card : ℂ) * 2 = (2 : ℂ) ^ n := by
      have h2 : T_z.card * 2 = 2 ^ n := by omega
      exact_mod_cast h2
    have hsum_z : (∑ x ∈ T_z, f x) = (T_z.card : ℂ) * (if s then (-1 : ℂ) else 1) := by
      rw [Finset.sum_congr rfl hz_const, Finset.sum_const, nsmul_eq_mul]
    rw [htrace, hsplit, hnz_zero, add_zero, hsum_z]
    have h2n_ne : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
    rw [← hcard_z] at h2n_ne ⊢
    have hTz_ne : (T_z.card : ℂ) ≠ 0 := fun h => h2n_ne (by rw [h, zero_mul])
    have hinv : ((T_z.card : ℂ) * 2)⁻¹ * (T_z.card : ℂ) = (1 : ℂ) / 2 := by
      have hne2 : ((T_z.card : ℂ) * 2) ≠ 0 := mul_ne_zero hTz_ne two_ne_zero
      refine mul_left_cancel₀ hne2 ?_
      calc ((T_z.card : ℂ) * 2) * (((T_z.card : ℂ) * 2)⁻¹ * (T_z.card : ℂ))
          = (((T_z.card : ℂ) * 2) * ((T_z.card : ℂ) * 2)⁻¹) * (T_z.card : ℂ) :=
              (mul_assoc _ _ _).symm
        _ = 1 * (T_z.card : ℂ) := by rw [mul_inv_cancel₀ hne2]
        _ = ((T_z.card : ℂ) * 2) * ((1 : ℂ) / 2) := by ring
    cases s
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_one, hinv]
    · simp only [↓reduceIte, mul_neg, mul_one, hinv]
  have hf := eval_s false
  have ht := eval_s true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hblind, heven, hf, ht, ?_⟩
  intro s L _ S heq
  have htri := stabiliser_normProj_pauli_trace_trichotomy S (vY0Zk n k)
  rw [← heq] at htri
  cases s
  · rw [hf] at htri
    rcases htri with h0 | h1 | hm1
    · norm_num at h0
    · norm_num at h1
    · norm_num at hm1
  · rw [ht] at htri
    rcases htri with h0 | h1 | hm1
    · norm_num at h0
    · norm_num at h1
    · norm_num at hm1

end BooleanPhaseAndGriesmerIff

/-! ## 2. Strict MacLane–Whitehead Crossed-Module 2-Group Transgression & All-`N` Bockstein Dichotomy -/

section CrossedModuleTwoGroupTransgression

/-- Universal commuting-triple braiding construction for any coboundary-trivialized 3-cochain
`Ω ~ 0` on an arbitrary magma `(G, mul)`: `c(x, y) = B(y, x) - B(x, y)`. -/
theorem commutingBraidsMagma_of_cohomologous_zero {G : Type*} (mul : G → G → G)
    (Ω : G → G → G → ℚ) (hcoh : CohomologousMagma mul (fun _ _ _ => 0) Ω) :
    CommutingBraidsMagma mul Ω := by
  rcases hcoh with ⟨B, hB⟩
  refine ⟨fun x y => B y x - B x y, fun x y z hxy hxz hyz => ?_⟩
  obtain ⟨m₁, hm₁⟩ := hB y z x
  obtain ⟨m₂, hm₂⟩ := hB x y z
  obtain ⟨m₃, hm₃⟩ := hB y x z
  obtain ⟨m₄, hm₄⟩ := hB z x y
  obtain ⟨m₅, hm₅⟩ := hB x z y
  refine ⟨⟨m₁ + m₂ - m₃, ?_⟩, ⟨-m₄ - m₂ + m₅, ?_⟩⟩
  · unfold H1Magma
    unfold cobMagma at hm₁ hm₂ hm₃
    dsimp only at hm₁ hm₂ hm₃ ⊢
    rw [← hxz] at hm₁
    rw [← hxy] at hm₃
    push_cast
    linear_combination hm₁ + hm₂ - hm₃
  · unfold H2Magma
    unfold cobMagma at hm₂ hm₄ hm₅
    dsimp only at hm₂ hm₄ hm₅ ⊢
    rw [← hxz] at hm₄
    rw [← hyz] at hm₅
    push_cast
    linear_combination -hm₄ - hm₂ + hm₅

/-- Abelian 2-group fiber `Π₂(n) = (ZMod n → ZMod n)` of exponent `n`. -/
abbrev CrossedPi2 (n : ℕ) := ZMod n → ZMod n

/-- Normalized quotient `M_n = {m : ZMod n → ZMod n // m 0 = 0} ≅ Π₂(n) / const(ZMod n)`. -/
abbrev MCarrier (n : ℕ) := {m : ZMod n → ZMod n // m 0 = 0}

def zeroM (n : ℕ) : MCarrier n := ⟨fun _ => 0, rfl⟩

def addM {n : ℕ} (m₁ m₂ : MCarrier n) : MCarrier n :=
  ⟨fun i => m₁.1 i + m₂.1 i, by simp [m₁.2, m₂.2]⟩

def negM {n : ℕ} (m : MCarrier n) : MCarrier n :=
  ⟨fun i => -m.1 i, by simp [m.2]⟩

/-- Cyclic shift action `(x ⊳ u)(i) = u(i - x̄)` of `Fin n` on `Π₂(n)`. -/
def actPi2 {n : ℕ} (x : Fin n) (u : CrossedPi2 n) : CrossedPi2 n :=
  fun i => u (i - (x.val : ZMod n))

/-- Crossed-module boundary map `∂₀ : Π₂(n) → M_n`, `(∂₀ u)(i) = u(i) - u(0)` (`ker ∂₀ = const`). -/
def bdryToM {n : ℕ} (u : CrossedPi2 n) : MCarrier n :=
  ⟨fun i => u i - u 0, sub_self (u 0)⟩

/-- Induced action `(x ⊳_M m)(i) = m(i - x̄) - m(-x̄)` of `Fin n` on `M_n`. -/
def actM {n : ℕ} (x : Fin n) (m : MCarrier n) : MCarrier n :=
  bdryToM (actPi2 x m.1)

/-- Invariant ramp cocycle generator `rampM n k (i) = k · i ∈ M_n`. -/
def rampM (n : ℕ) (k : ℤ) : MCarrier n :=
  ⟨fun i => (k : ZMod n) * i, by simp⟩

lemma actM_rampM {n : ℕ} (x : Fin n) (k : ℤ) :
    actM x (rampM n k) = rampM n k := by
  apply Subtype.ext
  funext i
  dsimp [actM, bdryToM, actPi2, rampM]
  ring

/-- Base 1-group `Π₁(n) = M_n × Fin n` of the MacLane–Whitehead crossed module `𝒳_{n,k}`. -/
abbrev CrossedPi1 (n : ℕ) := MCarrier n × Fin n

def onePi1 {n : ℕ} [NeZero n] : CrossedPi1 n :=
  (zeroM n, 0)

def mulPi1 {n : ℕ} (k : ℤ) (g₁ g₂ : CrossedPi1 n) : CrossedPi1 n :=
  (addM (addM g₁.1 (actM g₁.2 g₂.1))
    ⟨fun i => (Q n g₁.2.val g₂.2.val : ZMod n) * (rampM n k).1 i, by simp [rampM]⟩,
   g₁.2 + g₂.2)

def invPi1 {n : ℕ} [NeZero n] (k : ℤ) (g : CrossedPi1 n) : CrossedPi1 n :=
  let xInv : Fin n := -g.2
  (negM (actM xInv (addM g.1
    ⟨fun i => (Q n g.2.val xInv.val : ZMod n) * (rampM n k).1 i, by simp [rampM]⟩)),
   xInv)

def projPi1 {n : ℕ} (g : CrossedPi1 n) : Fin n := g.2

/-- Crossed-module boundary homomorphism `∂ : Π₂(n) → Π₁(n, k)`, `u ↦ (∂₀ u, 0)`. -/
def bdryPi2ToPi1 {n : ℕ} [NeZero n] (u : CrossedPi2 n) : CrossedPi1 n :=
  (bdryToM u, 0)

/-- Action of `Π₁(n, k)` on `Π₂(n)` factoring through `projPi1 : Π₁(n, k) ↠ Fin n`. -/
def actPi1OnPi2 {n : ℕ} (g : CrossedPi1 n) (u : CrossedPi2 n) : CrossedPi2 n :=
  actPi2 g.2 u

lemma fin_add_val_cast_zmod {n : ℕ} (x y : Fin n) :
    (((x + y).val : ℕ) : ZMod n) = (x.val : ZMod n) + (y.val : ZMod n) := by
  rw [Fin.val_add]
  have hmod : (x.val + y.val) % n + n * ((x.val + y.val) / n) = x.val + y.val :=
    Nat.mod_add_div (x.val + y.val) n
  have hcast : ((((x.val + y.val) % n + n * ((x.val + y.val) / n) : ℕ)) : ZMod n) =
      ((x.val + y.val : ℕ) : ZMod n) := congrArg Nat.cast hmod
  push_cast at hcast
  simp only [ZMod.natCast_self, zero_mul, add_zero] at hcast
  exact hcast

lemma fin_neg_val_cast_zmod {n : ℕ} [NeZero n] (x : Fin n) :
    (((-x).val : ℕ) : ZMod n) = -(x.val : ZMod n) := by
  have h := fin_add_val_cast_zmod x (-x)
  rw [add_neg_cancel, Fin.val_zero, Nat.cast_zero] at h
  exact eq_neg_of_add_eq_zero_right h.symm

lemma carry_four_term_nat {n : ℕ} (hn : 0 < n) (x y z : Fin n) :
    Q n x.val y.val + Q n (x + y).val z.val =
      Q n y.val z.val + Q n x.val (y + z).val := by
  have h1 : (x + y).val + n * Q n x.val y.val = x.val + y.val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div (x.val + y.val) n
  have h2 : ((x + y) + z).val + n * Q n (x + y).val z.val = (x + y).val + z.val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div ((x + y).val + z.val) n
  have h3 : (y + z).val + n * Q n y.val z.val = y.val + z.val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div (y.val + z.val) n
  have h4 : (x + (y + z)).val + n * Q n x.val (y + z).val = x.val + (y + z).val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div (x.val + (y + z).val) n
  have hassoc : ((x + y) + z).val = (x + (y + z)).val := congrArg Fin.val (add_assoc x y z)
  have hmul : n * (Q n x.val y.val + Q n (x + y).val z.val) =
      n * (Q n y.val z.val + Q n x.val (y + z).val) := by
    calc n * (Q n x.val y.val + Q n (x + y).val z.val)
        = n * Q n x.val y.val + n * Q n (x + y).val z.val := Nat.mul_add _ _ _
      _ = n * Q n y.val z.val + n * Q n x.val (y + z).val := by omega
      _ = n * (Q n y.val z.val + Q n x.val (y + z).val) := (Nat.mul_add _ _ _).symm
  exact Nat.eq_of_mul_eq_mul_left hn hmul

/-- **Strict MacLane–Whitehead Crossed-Module / 2-Group Structure Theorem (`∀ n > 0, ∀ k : ℤ`):**
1. `(CrossedPi1 n, mulPi1 k, onePi1, invPi1 k)` is an exact group (associative with identity and
   two-sided inverses),
2. `bdryPi2ToPi1 : Π₂(n) → Π₁(n, k)` is a group homomorphism with `ker(∂) = const(ZMod n)`,
3. `∂(g ⊳ u) = g · ∂(u) · g⁻¹` (**Crossed-Module Equivariance**), and
4. `(∂ u₁) ⊳ u₂ = u₁ + u₂ - u₁` (**Peiffer Identity**). -/
theorem crossedModule_equivariant_and_peiffer {n : ℕ} (hn : 0 < n) (k : ℤ) :
    letI : NeZero n := ⟨by omega⟩
    (∀ g₁ g₂ g₃ : CrossedPi1 n,
      mulPi1 k (mulPi1 k g₁ g₂) g₃ = mulPi1 k g₁ (mulPi1 k g₂ g₃)) ∧
    (∀ g : CrossedPi1 n,
      mulPi1 k onePi1 g = g ∧ mulPi1 k g onePi1 = g ∧
      mulPi1 k g (invPi1 k g) = onePi1 ∧ mulPi1 k (invPi1 k g) g = onePi1) ∧
    (∀ u : CrossedPi2 n, bdryPi2ToPi1 u = onePi1 ↔ ∀ i : ZMod n, u i = u 0) ∧
    (∀ (g : CrossedPi1 n) (u : CrossedPi2 n),
      bdryPi2ToPi1 (actPi1OnPi2 g u) =
        mulPi1 k (mulPi1 k g (bdryPi2ToPi1 u)) (invPi1 k g)) ∧
    (∀ u₁ u₂ : CrossedPi2 n,
      actPi1OnPi2 (bdryPi2ToPi1 u₁) u₂ = u₁ + u₂ - u₁) := by
  have : NeZero n := ⟨by omega⟩
  have hQ0_l : ∀ x : Fin n, Q n 0 x.val = 0 := fun x => by
    dsimp [Q]; rw [Nat.zero_add]; exact Nat.div_eq_of_lt x.isLt
  have hQ0_r : ∀ x : Fin n, Q n x.val 0 = 0 := fun x => by
    dsimp [Q]; exact Nat.div_eq_of_lt x.isLt
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro ⟨m₁, x⟩ ⟨m₂, y⟩ ⟨m₃, z⟩
    apply Prod.ext
    · apply Subtype.ext
      funext i
      have hq := congrArg (Nat.cast : ℕ → ZMod n) (carry_four_term_nat hn x y z)
      push_cast at hq
      have hxy := fin_add_val_cast_zmod x y
      dsimp [mulPi1, addM, actM, bdryToM, actPi2, rampM]
      rw [hxy]
      have ha1 : i - ((x.val : ZMod n) + (y.val : ZMod n)) =
          i - (x.val : ZMod n) - (y.val : ZMod n) := by ring
      have ha2 : (0 : ZMod n) - ((x.val : ZMod n) + (y.val : ZMod n)) =
          0 - (x.val : ZMod n) - (y.val : ZMod n) := by ring
      rw [ha1, ha2]
      have hlin : ((Q n x.val y.val : ZMod n) + (Q n (x + y).val z.val : ZMod n)) * ((k : ZMod n) * i) =
          ((Q n y.val z.val : ZMod n) + (Q n x.val (y + z).val : ZMod n)) * ((k : ZMod n) * i) :=
        congrArg (fun t => t * ((k : ZMod n) * i)) hq
      linear_combination hlin
    · exact add_assoc x y z
  · intro ⟨m, x⟩
    refine ⟨?_, ?_, ?_, ?_⟩
    · apply Prod.ext
      · apply Subtype.ext; funext i
        dsimp [mulPi1, onePi1, zeroM, addM, actM, bdryToM, actPi2, rampM]
        simp [hQ0_l x, m.2]
      · exact zero_add x
    · apply Prod.ext
      · apply Subtype.ext; funext i
        dsimp [mulPi1, onePi1, zeroM, addM, actM, bdryToM, actPi2, rampM]
        simp [hQ0_r x]
      · exact add_zero x
    · apply Prod.ext
      · apply Subtype.ext; funext i
        dsimp [mulPi1, invPi1, onePi1, zeroM, addM, negM, actM, bdryToM, actPi2, rampM]
        rw [fin_neg_val_cast_zmod x]
        simp only [sub_neg_eq_add, zero_add, zero_sub, neg_add_cancel, sub_add_cancel, m.2]
        ring
      · exact add_neg_cancel x
    · apply Prod.ext
      · apply Subtype.ext; funext i
        have hQ_comm : Q n (-x).val x.val = Q n x.val (-x).val := by
          dsimp [Q]; rw [Nat.add_comm]
        dsimp [mulPi1, invPi1, onePi1, zeroM, addM, negM, actM, bdryToM, actPi2, rampM]
        rw [hQ_comm, fin_neg_val_cast_zmod x]
        simp only [sub_neg_eq_add, zero_add]
        ring
      · exact neg_add_cancel x
  · intro u
    constructor
    · intro h i
      have hm := congrArg (fun p => p.1.1 i) h
      dsimp [bdryPi2ToPi1, bdryToM, onePi1, zeroM] at hm
      exact sub_eq_zero.mp hm
    · intro h
      apply Prod.ext
      · apply Subtype.ext; funext i
        dsimp [bdryPi2ToPi1, bdryToM, onePi1, zeroM]
        rw [h i, sub_self]
      · rfl
  · intro ⟨m, x⟩ u
    apply Prod.ext
    · apply Subtype.ext; funext i
      dsimp [bdryPi2ToPi1, actPi1OnPi2, mulPi1, invPi1, addM, negM, actM, bdryToM, actPi2, rampM]
      simp only [add_zero, hQ0_r x, fin_neg_val_cast_zmod x,
        sub_neg_eq_add, zero_sub, neg_add_cancel, sub_add_cancel, m.2]
      ring
    · simp [bdryPi2ToPi1, mulPi1, invPi1]
  · intro u₁ u₂
    funext i
    dsimp [actPi1OnPi2, bdryPi2ToPi1, actPi2]
    simp only [Nat.cast_zero, sub_zero]
    ring

/-- Lifted 2-cochain `f̃_k(x, y) ∈ Π₂(n)` of the canonical section `s(x) = (0, x) ∈ Π₁(n, k)`. -/
def sectionDefectPi2 (n : ℕ) (k : ℤ) (x y : Fin n) : CrossedPi2 n :=
  fun i => (Q n x.val y.val : ZMod n) * ((k : ZMod n) * i)

/-- **MacLane–Whitehead Postnikov 3-Cocycle Defect Theorem (`∀ n > 0, ∀ k : ℤ`):**
evaluating the crossed-module 2-group associator defect
`f̃_k(x, y) + f̃_k(x + y, z) - f̃_k(x, y + z) - (s(x) ⊳ f̃_k(y, z))` in `ker(∂) = const(ZMod n)`
produces the constant function `(k · x · Q(y, z) : ZMod n)` (`= -n · w_k(x, y, z) mod n`). -/
theorem crossedModule_postnikov_defect_eq {n : ℕ} (hn : 0 < n) (k : ℤ)
    (x y z : Fin n) (i : ZMod n) :
    sectionDefectPi2 n k x y i + sectionDefectPi2 n k (x + y) z i -
      sectionDefectPi2 n k x (y + z) i - actPi2 x (sectionDefectPi2 n k y z) i =
    (k : ZMod n) * (x.val : ZMod n) * (Q n y.val z.val : ZMod n) := by
  have hq := congrArg (Nat.cast : ℕ → ZMod n) (carry_four_term_nat hn x y z)
  push_cast at hq
  dsimp [sectionDefectPi2, actPi2]
  have hlin : ((Q n x.val y.val : ZMod n) + (Q n (x + y).val z.val : ZMod n)) * ((k : ZMod n) * i) =
      ((Q n y.val z.val : ZMod n) + (Q n x.val (y + z).val : ZMod n)) * ((k : ZMod n) * i) :=
    congrArg (fun t => t * ((k : ZMod n) * i)) hq
  linear_combination hlin

/-- Rational `ℚ/ℤ` representative `u.val / n` of `u : ZMod n`. -/
def zmodValRat {n : ℕ} (u : ZMod n) : ℚ :=
  (u.val : ℚ) / (n : ℚ)

lemma zmodValRat_add {n : ℕ} (hn : 0 < n) (u v : ZMod n) :
    ∃ m : ℤ, zmodValRat (u + v) = zmodValRat u + zmodValRat v + m := by
  have : NeZero n := ⟨by omega⟩
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hmod : (u + v).val + n * ((u.val + v.val) / n) = u.val + v.val := by
    rw [ZMod.val_add]
    exact Nat.mod_add_div (u.val + v.val) n
  have hq : ((u + v).val : ℚ) + (n : ℚ) * (((u.val + v.val) / n : ℕ) : ℚ) =
      (u.val : ℚ) + (v.val : ℚ) := by exact_mod_cast hmod
  refine ⟨-(((u.val + v.val) / n : ℕ) : ℤ), ?_⟩
  unfold zmodValRat
  rw [Int.cast_neg, Int.cast_natCast]
  apply (mul_left_inj' hnne).mp
  simp only [add_mul, div_mul_cancel₀ _ hnne, neg_mul]
  linarith

lemma zmodValRat_neg {n : ℕ} (hn : 0 < n) (u : ZMod n) :
    ∃ m : ℤ, zmodValRat (-u) = -zmodValRat u + m := by
  have : NeZero n := ⟨by omega⟩
  obtain ⟨m, hm⟩ := zmodValRat_add hn u (-u)
  rw [add_neg_cancel] at hm
  have hz : zmodValRat (0 : ZMod n) = 0 := by unfold zmodValRat; simp
  rw [hz] at hm
  exact ⟨-m, by push_cast; linarith⟩

lemma zmodValRat_natCast {n : ℕ} (hn : 0 < n) (a : ℕ) :
    ∃ m : ℤ, zmodValRat (a : ZMod n) = (a : ℚ) / (n : ℚ) + m := by
  have : NeZero n := ⟨by omega⟩
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hmod : (a : ZMod n).val + n * (a / n) = a := by
    rw [ZMod.val_natCast]
    exact Nat.mod_add_div a n
  have hq : ((a : ZMod n).val : ℚ) + (n : ℚ) * ((a / n : ℕ) : ℚ) = (a : ℚ) := by
    exact_mod_cast hmod
  refine ⟨-((a / n : ℕ) : ℤ), ?_⟩
  unfold zmodValRat
  rw [Int.cast_neg, Int.cast_natCast]
  apply (mul_left_inj' hnne).mp
  simp only [add_mul, div_mul_cancel₀ _ hnne, neg_mul]
  linarith

lemma zmodValRat_intCast {n : ℕ} (hn : 0 < n) (z : ℤ) :
    ∃ m : ℤ, zmodValRat (z : ZMod n) = (z : ℚ) / (n : ℚ) + m := by
  rcases Int.eq_nat_or_neg z with ⟨a, rfl | rfl⟩
  · obtain ⟨m, hm⟩ := zmodValRat_natCast hn a
    exact ⟨m, by simpa using hm⟩
  · obtain ⟨m₁, hm₁⟩ := zmodValRat_natCast hn a
    obtain ⟨m₂, hm₂⟩ := zmodValRat_neg hn (a : ZMod n)
    refine ⟨m₂ - m₁, ?_⟩
    have hcast : ((-↑a : ℤ) : ZMod n) = -(a : ZMod n) := by push_cast; rfl
    rw [hcast, hm₂, hm₁]
    push_cast
    ring

/-- Explicit 2-group transgression 2-cochain `B_trans((m₁, x), (m₂, y)) = m₂(-x̄) / n` on `Π₁(n, k)`. -/
def transgression2Cochain {n : ℕ} (g₁ g₂ : CrossedPi1 n) : ℚ :=
  zmodValRat (g₂.1.1 (-(g₁.2.val : ZMod n)))

/-- **2-Group Transgression Anomaly-Trivialization & Commuting-Braiding Theorem (`∀ n > 0, ∀ k : ℤ`):**
pulling back `w_k` along `projPi1 : Π₁(n, k) ↠ Fin n` **completely trivializes mod `ℤ` across all
triples of `Π₁(n, k)`** via `transgression2Cochain`, and consequently possesses an explicit rational
braiding on all commuting triples (`CommutingBraidsMagma`) — overcoming Rung 4's split 1-group
impossibility theorem `nonabelian_retract_trivial_iff`! -/
theorem crossedModule_transgression_trivializes_and_braids_w {n : ℕ} (hn : 0 < n) (k : ℤ) :
    CohomologousMagma (mulPi1 (n := n) k) (fun _ _ _ => 0)
      (fun g₁ g₂ g₃ => w (n := n) k (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ∧
    CommutingBraidsMagma (mulPi1 (n := n) k)
      (fun g₁ g₂ g₃ => w (n := n) k (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) := by
  have hcoh : CohomologousMagma (mulPi1 (n := n) k) (fun _ _ _ => 0)
      (fun g₁ g₂ g₃ => w (n := n) k (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) := by
    refine ⟨transgression2Cochain, fun ⟨m₁, x⟩ ⟨m₂, y⟩ ⟨m₃, z⟩ => ?_⟩
    let u₁ : ZMod n := m₃.1 (-(y.val : ZMod n))
    let u₂ : ZMod n := m₃.1 (-((x + y).val : ZMod n))
    let u₃ : ZMod n := (mulPi1 k (m₂, y) (m₃, z)).1.1 (-(x.val : ZMod n))
    let u₄ : ZMod n := m₂.1 (-(x.val : ZMod n))
    have hsum_zmod : u₁ - u₂ + u₃ - u₄ =
        ((k * -((x.val : ℤ) * ((Q n y.val z.val : ℕ) : ℤ)) : ℤ) : ZMod n) := by
      dsimp [u₁, u₂, u₃, u₄, mulPi1, addM, actM, bdryToM, actPi2, rampM]
      rw [fin_add_val_cast_zmod x y]
      push_cast
      ring
    obtain ⟨a₁, ha₁⟩ := zmodValRat_neg hn u₂
    obtain ⟨a₂, ha₂⟩ := zmodValRat_add hn u₁ (-u₂)
    obtain ⟨a₃, ha₃⟩ := zmodValRat_add hn (u₁ - u₂) u₃
    obtain ⟨a₄, ha₄⟩ := zmodValRat_neg hn u₄
    obtain ⟨a₅, ha₅⟩ := zmodValRat_add hn (u₁ - u₂ + u₃) (-u₄)
    obtain ⟨a₆, ha₆⟩ := zmodValRat_intCast hn (k * -((x.val : ℤ) * ((Q n y.val z.val : ℕ) : ℤ)))
    have hsub1 : u₁ + -u₂ = u₁ - u₂ := (sub_eq_add_neg u₁ u₂).symm
    have hsub2 : (u₁ - u₂ + u₃) + -u₄ = u₁ - u₂ + u₃ - u₄ := (sub_eq_add_neg _ u₄).symm
    rw [hsub1] at ha₂
    rw [hsub2, hsum_zmod, ha₆] at ha₅
    refine ⟨a₁ + a₂ + a₃ + a₄ + a₅ - a₆, ?_⟩
    have hproj12 : (mulPi1 k (m₁, x) (m₂, y)).2 = x + y := rfl
    unfold cobMagma transgression2Cochain projPi1 w h
    dsimp only [u₁, u₂, u₃, u₄] at ha₁ ha₂ ha₃ ha₄ ha₅ ⊢
    rw [hproj12]
    push_cast at ha₅ ⊢
    linear_combination ha₅ + ha₃ + ha₂ + ha₁ + ha₄
  exact ⟨hcoh, commutingBraidsMagma_of_cohomologous_zero (mulPi1 k) _ hcoh⟩

/-- Exact `n`-th power Bockstein carry law on `Π₁(n, k)`: for **every** `n ≥ 2`, **every** `k : ℤ`,
and **every** lift `(m, 1)` of `1 ∈ Fin n`, `(m, 1)^n = (rampM n k, 0)`. -/
theorem powMagma_pi1_lift_one {n : ℕ} (hn : 2 ≤ n) (k : ℤ) (m : MCarrier n) :
    letI : NeZero n := ⟨by omega⟩
    powMagma (mulPi1 (n := n) k) onePi1 n (m, ⟨1, by omega⟩) = (rampM n k, 0) := by
  have : NeZero n := ⟨by omega⟩
  let x₁ : Fin n := ⟨1, by omega⟩
  have hpref : ∀ (r : ℕ) (hr : r < n),
      powMagma (mulPi1 (n := n) k) onePi1 r (m, x₁) =
        (⟨fun i => ∑ j ∈ Finset.range r, (m.1 (i - (j : ZMod n)) - m.1 (-(j : ZMod n))),
          by simp⟩,
         ⟨r, hr⟩) := by
    intro r hr
    induction r with
    | zero =>
      apply Prod.ext
      · apply Subtype.ext; funext i; simp [powMagma, onePi1, zeroM]
      · apply Fin.ext; rfl
    | succ r ih =>
      have hr_lt : r < n := by omega
      rw [powMagma, ih hr_lt]
      have hQ0 : Q n 1 r = 0 := by
        dsimp [Q]; exact Nat.div_eq_of_lt (by omega : 1 + r < n)
      apply Prod.ext
      · apply Subtype.ext; funext i
        dsimp [mulPi1, addM, actM, bdryToM, actPi2, rampM, x₁]
        rw [hQ0]
        simp only [Nat.cast_zero, zero_mul, add_zero, Nat.cast_one, zero_sub]
        rw [Finset.sum_range_succ']
        simp only [Nat.cast_zero, sub_zero, neg_zero, m.2, Finset.sum_sub_distrib]
        have h1 : (∑ x ∈ Finset.range r, m.1 (i - 1 - (x : ZMod n))) =
            ∑ x ∈ Finset.range r, m.1 (i - ((x + 1 : ℕ) : ZMod n)) := by
          refine Finset.sum_congr rfl fun x _ => ?_
          exact congrArg m.1 (by push_cast; ring)
        have h2 : (∑ x ∈ Finset.range r, m.1 (-1 - (x : ZMod n))) =
            ∑ x ∈ Finset.range r, m.1 (-((x + 1 : ℕ) : ZMod n)) := by
          refine Finset.sum_congr rfl fun x _ => ?_
          exact congrArg m.1 (by push_cast; ring)
        rw [h1, h2]
        ring
      · apply Fin.ext
        dsimp [mulPi1, x₁]
        rw [Fin.val_add, Nat.mod_eq_of_lt (by omega : 1 + r < n)]
        omega
  obtain ⟨r, rfl⟩ : ∃ r : ℕ, n = r + 1 := ⟨n - 1, by omega⟩
  rw [powMagma, hpref r (by omega)]
  have hQ1 : Q (r + 1) 1 r = 1 := by
    dsimp [Q]; rw [Nat.add_comm 1 r]; exact Nat.div_self (by omega)
  apply Prod.ext
  · apply Subtype.ext; funext i
    dsimp [mulPi1, addM, actM, bdryToM, actPi2, rampM, x₁]
    rw [hQ1]
    simp only [Nat.cast_one, one_mul, Finset.sum_sub_distrib, zero_sub]
    have hstep1 : (∑ x ∈ Finset.range r, m.1 (i - 1 - (x : ZMod (r + 1)))) =
        ∑ x ∈ Finset.range r, m.1 (i - ((x + 1 : ℕ) : ZMod (r + 1))) := by
      refine Finset.sum_congr rfl fun x _ => ?_
      exact congrArg m.1 (by push_cast; ring)
    have hstep2 : (∑ x ∈ Finset.range r, m.1 (-1 - (x : ZMod (r + 1)))) =
        ∑ x ∈ Finset.range r, m.1 (-((x + 1 : ℕ) : ZMod (r + 1))) := by
      refine Finset.sum_congr rfl fun x _ => ?_
      exact congrArg m.1 (by push_cast; ring)
    rw [hstep1, hstep2]
    have hfull : m.1 i + ((∑ x ∈ Finset.range r, m.1 (i - ((x + 1 : ℕ) : ZMod (r + 1))) -
        ∑ x ∈ Finset.range r, m.1 (-(x : ZMod (r + 1)))) -
        (∑ x ∈ Finset.range r, m.1 (-((x + 1 : ℕ) : ZMod (r + 1))) -
        ∑ x ∈ Finset.range r, m.1 (-(x : ZMod (r + 1))))) =
        (∑ j ∈ Finset.range (r + 1), m.1 (i - (j : ZMod (r + 1)))) -
        (∑ j ∈ Finset.range (r + 1), m.1 (-(j : ZMod (r + 1)))) := by
      rw [Finset.sum_range_succ' (fun j => m.1 (i - (j : ZMod (r + 1)))),
          Finset.sum_range_succ' (fun j => m.1 (-(j : ZMod (r + 1))))]
      simp only [Nat.cast_zero, sub_zero, neg_zero, m.2]
      ring
    have hbij_sum : (∑ j ∈ Finset.range (r + 1), m.1 (i - (j : ZMod (r + 1)))) =
        ∑ j ∈ Finset.range (r + 1), m.1 (-(j : ZMod (r + 1))) := by
      rw [← Fin.sum_univ_eq_sum_range (fun j => m.1 (i - (j : ZMod (r + 1)))),
          ← Fin.sum_univ_eq_sum_range (fun j => m.1 (-(j : ZMod (r + 1))))]
      have heq1 : (∑ j : Fin (r + 1), m.1 (i - (j.val : ZMod (r + 1)))) =
          ∑ u : ZMod (r + 1), m.1 (i - u) := by
        change (∑ u : ZMod (r + 1), m.1 (i - (ZMod.val u : ZMod (r + 1)))) =
          ∑ u : ZMod (r + 1), m.1 (i - u)
        simp_rw [ZMod.natCast_zmod_val]
      have heq2 : (∑ j : Fin (r + 1), m.1 (-(j.val : ZMod (r + 1)))) =
          ∑ u : ZMod (r + 1), m.1 (-u) := by
        change (∑ u : ZMod (r + 1), m.1 (-(ZMod.val u : ZMod (r + 1)))) =
          ∑ u : ZMod (r + 1), m.1 (-u)
        simp_rw [ZMod.natCast_zmod_val]
      rw [heq1, heq2]
      let τ : ZMod (r + 1) ≃ ZMod (r + 1) :=
        { toFun := fun u => u - i
          invFun := fun v => v + i
          left_inv := fun u => by ring
          right_inv := fun v => by ring }
      rw [← Equiv.sum_comp τ (fun u => m.1 (-u))]
      refine Finset.sum_congr rfl fun u _ => ?_
      dsimp [τ]
      exact congrArg m.1 (by ring)
    have hcancel : m.1 i + ((∑ x ∈ Finset.range r, m.1 (i - ((x + 1 : ℕ) : ZMod (r + 1))) -
        ∑ x ∈ Finset.range r, m.1 (-(x : ZMod (r + 1)))) -
        (∑ x ∈ Finset.range r, m.1 (-((x + 1 : ℕ) : ZMod (r + 1))) -
        ∑ x ∈ Finset.range r, m.1 (-(x : ZMod (r + 1))))) = 0 := by
      rw [hfull, hbij_sum, sub_self]
    linear_combination hcancel
  · apply Fin.ext
    dsimp [mulPi1, x₁]
    rw [Fin.val_add, Nat.add_comm 1 r, Nat.mod_self]

/-- **All-`N` Split vs MacLane–Whitehead Postnikov 2-Group Dichotomy (`∀ n ≥ 3`):**
on the **exact same carrier** `CrossedPi1 n = M_n × Fin n` (with exponent-`n` kernel `M_n`),
1. Both `mulPi1 0` (split `M_n ⋊ ℤ/n`) and `mulPi1 1` (Postnikov `Π₁(n, 1)`) are **non-abelian**,
2. On split `mulPi1 0`, `π^* w₁` **neither trivializes nor braids on commuting triples**, and
   **every** lift `g` of `1 ∈ Fin n` satisfies `g^n = 1`,
3. On Postnikov `mulPi1 1`, `π^* w₁` **trivializes across all triples and braids on commuting
   triples**, and **every** lift `g` of `1 ∈ Fin n` satisfies `g^n ≠ 1` (`(g^n).1 1 = 1 ≠ 0`). -/
theorem crossedModule_split_vs_postnikov_dichotomy {n : ℕ} (hn : 3 ≤ n) :
    letI : NeZero n := ⟨by omega⟩
    (∃ g₁ g₂ : CrossedPi1 n, mulPi1 0 g₁ g₂ ≠ mulPi1 0 g₂ g₁) ∧
    (∃ g₁ g₂ : CrossedPi1 n, mulPi1 1 g₁ g₂ ≠ mulPi1 1 g₂ g₁) ∧
    ¬ CohomologousMagma (mulPi1 (n := n) 0) (fun _ _ _ => 0)
        (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ∧
    ¬ CommutingBraidsMagma (mulPi1 (n := n) 0)
        (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ∧
    CohomologousMagma (mulPi1 (n := n) 1) (fun _ _ _ => 0)
        (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ∧
    CommutingBraidsMagma (mulPi1 (n := n) 1)
        (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ∧
    (∀ g : CrossedPi1 n, projPi1 g = ⟨1, by omega⟩ →
      powMagma (mulPi1 (n := n) 0) onePi1 n g = onePi1) ∧
    (∀ g : CrossedPi1 n, projPi1 g = ⟨1, by omega⟩ →
      powMagma (mulPi1 (n := n) 1) onePi1 n g ≠ onePi1) := by
  have : NeZero n := ⟨by omega⟩
  have h1_ne_0 : (1 : ZMod n) ≠ 0 := by
    intro h0
    have hv := congrArg ZMod.val h0
    rw [ZMod.val_one_eq_one_mod, ZMod.val_zero, Nat.mod_eq_of_lt (by omega : 1 < n)] at hv
    omega
  have hnonab : ∀ k : ℤ, ∃ g₁ g₂ : CrossedPi1 n, mulPi1 k g₁ g₂ ≠ mulPi1 k g₂ g₁ := by
    intro k
    let δ₁ : MCarrier n := ⟨fun i => if i = 1 then 1 else 0, by simp [h1_ne_0.symm]⟩
    let g₁ : CrossedPi1 n := (zeroM n, ⟨1, by omega⟩)
    let g₂ : CrossedPi1 n := (δ₁, 0)
    refine ⟨g₁, g₂, fun heq => ?_⟩
    have hev := congrArg (fun p : CrossedPi1 n => p.1.1 1) heq
    have hQ0a : Q n 1 0 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt (by omega)
    have hQ0b : Q n 0 1 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt (by omega)
    dsimp [mulPi1, g₁, g₂, δ₁, zeroM, addM, actM, bdryToM, actPi2, rampM] at hev
    simp only [hQ0a, hQ0b] at hev
    have hneg1_ne_1 : (-(1 : ZMod n)) ≠ 1 := by
      intro hneg
      have h2 : ((2 : ℕ) : ZMod n) = 0 := by
        calc ((2 : ℕ) : ZMod n) = (1 : ZMod n) + 1 := by norm_num
          _ = -(1 : ZMod n) + 1 := by nth_rw 1 [← hneg]
          _ = 0 := neg_add_cancel 1
      have hv2 := congrArg ZMod.val h2
      rw [ZMod.val_natCast, ZMod.val_zero, Nat.mod_eq_of_lt (by omega : 2 < n)] at hv2
      omega
    simp only [Nat.cast_one, Nat.cast_zero, sub_self, zero_sub, zero_mul, add_zero,
      h1_ne_0.symm, hneg1_ne_1, ↓reduceIte] at hev
  let sec0 : Fin n → CrossedPi1 n := fun a => (zeroM n, a)
  have hπ0 : ∀ g₁ g₂, projPi1 (mulPi1 (n := n) 0 g₁ g₂) = projPi1 g₁ + projPi1 g₂ :=
    fun _ _ => rfl
  have hι0 : ∀ a b, sec0 (a + b) = mulPi1 (n := n) 0 (sec0 a) (sec0 b) := by
    intro a b
    apply Prod.ext
    · apply Subtype.ext; funext i
      dsimp [sec0, mulPi1, zeroM, addM, actM, bdryToM, actPi2, rampM]
      ring
    · rfl
  have hsec0 : ∀ a, projPi1 (sec0 a) = a := fun _ => rfl
  have hno_triv : ¬ CohomologousMagma (mulPi1 (n := n) 0) (fun _ _ _ => 0)
      (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) := by
    rw [nonabelian_retract_trivial_iff (by omega : 0 < n) (mulPi1 0) projPi1 sec0 hπ0 hι0 hsec0 1]
    intro hdvd
    have hle : (n : ℤ) ≤ 1 := Int.le_of_dvd (by decide) hdvd
    omega
  have hno_br : ¬ CommutingBraidsMagma (mulPi1 (n := n) 0)
      (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) := by
    rw [nonabelian_retract_commuting_braids_iff (by omega : 0 < n) (mulPi1 0) projPi1 sec0 hπ0 hι0 hsec0 1]
    intro hdvd
    have hle : (n : ℤ) ≤ 2 := Int.le_of_dvd (by decide) hdvd
    omega
  have hpost := crossedModule_transgression_trivializes_and_braids_w (n := n) (by omega) 1
  refine ⟨hnonab 0, hnonab 1, hno_triv, hno_br, hpost.1, hpost.2, ?_, ?_⟩
  · rintro ⟨m, x⟩ hx
    dsimp [projPi1] at hx
    subst hx
    rw [powMagma_pi1_lift_one (by omega : 2 ≤ n) 0 m]
    apply Prod.ext
    · apply Subtype.ext; funext i; simp [rampM, onePi1, zeroM]
    · rfl
  · rintro ⟨m, x⟩ hx heq
    dsimp [projPi1] at hx
    subst hx
    rw [powMagma_pi1_lift_one (by omega : 2 ≤ n) 1 m] at heq
    have hev := congrArg (fun p : CrossedPi1 n => p.1.1 1) heq
    dsimp [rampM, onePi1, zeroM] at hev
    simp only [Int.cast_one, one_mul] at hev
    exact h1_ne_0 hev

end CrossedModuleTwoGroupTransgression

/-! ## 3. All-`N` Extraspecial Arf-Invariant Classification & Shared-Center `n = 1 → n ≥ 2` `H⁴` Phase Transition -/

section ExtraspecialArfAndPhaseTransition

/-- Order-`2^(2n+2)` positive extraspecial extension `2_+^(1+2n) × C₂ ≅ D₈^{∘ n} × C₂` (`Arf = 0`). -/
abbrev ExtraspecialPlus (n : ℕ) := (Fin n → Bool × Bool) × Bool × Bool

def betaPlusZ2 {n : ℕ} (u v : Fin n → Bool × Bool) : ZMod 2 :=
  ∑ i : Fin n, b2z (u i).1 * b2z (v i).2

def betaPlus {n : ℕ} (u v : Fin n → Bool × Bool) : Bool :=
  decide (betaPlusZ2 u v = 1)

def mulExtraspecialPlus {n : ℕ} (g h : ExtraspecialPlus n) : ExtraspecialPlus n :=
  (fun i => (xor (g.1 i).1 (h.1 i).1, xor (g.1 i).2 (h.1 i).2),
   xor (xor g.2.1 h.2.1) (betaPlus g.1 h.1),
   xor g.2.2 h.2.2)

def oneExtraspecialPlus (n : ℕ) : ExtraspecialPlus n :=
  (fun _ => (false, false), false, false)

/-- Order-`2^(2n+2)` negative extraspecial extension `2_-^(1+2n) × C₂ ≅ (Q₈ ∘ D₈^{∘(n-1)}) × C₂` (`Arf = 1`). -/
abbrev ExtraspecialMinus (n : ℕ) := (Fin n → Bool × Bool) × Bool × Bool

def betaMinusZ2 {n : ℕ} (u v : Fin n → Bool × Bool) : ZMod 2 :=
  ∑ i : Fin n,
    if i.val = 0 then b2z (Comp1.betaQ (u i) (v i))
    else b2z (u i).1 * b2z (v i).2

def betaMinus {n : ℕ} (u v : Fin n → Bool × Bool) : Bool :=
  decide (betaMinusZ2 u v = 1)

def mulExtraspecialMinus {n : ℕ} (g h : ExtraspecialMinus n) : ExtraspecialMinus n :=
  (fun i => (xor (g.1 i).1 (h.1 i).1, xor (g.1 i).2 (h.1 i).2),
   xor (xor g.2.1 h.2.1) (betaMinus g.1 h.1),
   xor g.2.2 h.2.2)

def oneExtraspecialMinus (n : ℕ) : ExtraspecialMinus n :=
  (fun _ => (false, false), false, false)

lemma b2z_decide_eq_one (a : ZMod 2) : b2z (decide (a = 1)) = a := by
  rcases zmod2_cases a with rfl | rfl <;> decide

lemma b2z_betaPlus {n : ℕ} (u v : Fin n → Bool × Bool) :
    b2z (betaPlus u v) = betaPlusZ2 u v :=
  b2z_decide_eq_one (betaPlusZ2 u v)

lemma b2z_betaMinus {n : ℕ} (u v : Fin n → Bool × Bool) :
    b2z (betaMinus u v) = betaMinusZ2 u v :=
  b2z_decide_eq_one (betaMinusZ2 u v)

lemma b2z_injective : ∀ {a b : Bool}, b2z a = b2z b → a = b := by
  decide

lemma b2z_betaQ (p q : Bool × Bool) :
    b2z (Comp1.betaQ p q) =
      b2z p.1 * b2z q.1 + b2z p.1 * b2z q.2 + b2z p.2 * b2z q.2 := by
  rcases p with ⟨a₁, b₁⟩
  rcases q with ⟨a₂, b₂⟩
  cases a₁ <;> cases b₁ <;> cases a₂ <;> cases b₂ <;> decide

/-- Associativity and common symplectic commutator law for `ExtraspecialPlus n` and
`ExtraspecialMinus n` across **all `n : ℕ`**. -/
theorem extraspecial_assoc_and_symplectic_comm {n : ℕ} :
    (∀ a b c : ExtraspecialPlus n,
      mulExtraspecialPlus (mulExtraspecialPlus a b) c =
        mulExtraspecialPlus a (mulExtraspecialPlus b c)) ∧
    (∀ a b c : ExtraspecialMinus n,
      mulExtraspecialMinus (mulExtraspecialMinus a b) c =
        mulExtraspecialMinus a (mulExtraspecialMinus b c)) ∧
    (∀ g h : ExtraspecialPlus n,
      mulExtraspecialPlus g h = mulExtraspecialPlus h g ↔
        omega n (fun i => (b2z (g.1 i).1, b2z (g.1 i).2))
                (fun i => (b2z (h.1 i).1, b2z (h.1 i).2)) = 0) ∧
    (∀ g h : ExtraspecialMinus n,
      mulExtraspecialMinus g h = mulExtraspecialMinus h g ↔
        omega n (fun i => (b2z (g.1 i).1, b2z (g.1 i).2))
                (fun i => (b2z (h.1 i).1, b2z (h.1 i).2)) = 0) := by
  have htwo : ∀ x : ZMod 2, x + x = 0 := by intro x; revert x; decide
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a b c
    refine Prod.ext (funext fun i => Prod.ext (Bool.xor_assoc _ _ _) (Bool.xor_assoc _ _ _))
      (Prod.ext ?_ (Bool.xor_assoc _ _ _))
    apply b2z_injective
    dsimp only [mulExtraspecialPlus]
    simp only [b2z_xor, b2z_betaPlus]
    unfold betaPlusZ2
    have hsum1 : (∑ i : Fin n, b2z (xor (a.1 i).1 (b.1 i).1) * b2z (c.1 i).2) =
        (∑ i : Fin n, b2z (a.1 i).1 * b2z (c.1 i).2) +
        (∑ i : Fin n, b2z (b.1 i).1 * b2z (c.1 i).2) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [b2z_xor]; ring
    have hsum2 : (∑ i : Fin n, b2z (a.1 i).1 * b2z (xor (b.1 i).2 (c.1 i).2)) =
        (∑ i : Fin n, b2z (a.1 i).1 * b2z (b.1 i).2) +
        (∑ i : Fin n, b2z (a.1 i).1 * b2z (c.1 i).2) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [b2z_xor]; ring
    rw [hsum1, hsum2]
    ring
  · intro a b c
    refine Prod.ext (funext fun i => Prod.ext (Bool.xor_assoc _ _ _) (Bool.xor_assoc _ _ _))
      (Prod.ext ?_ (Bool.xor_assoc _ _ _))
    apply b2z_injective
    dsimp only [mulExtraspecialMinus]
    simp only [b2z_xor, b2z_betaMinus]
    unfold betaMinusZ2
    have hpt1 : ∀ i : Fin n,
        (if i.val = 0 then b2z (Comp1.betaQ (xor (a.1 i).1 (b.1 i).1, xor (a.1 i).2 (b.1 i).2) (c.1 i))
         else b2z (xor (a.1 i).1 (b.1 i).1) * b2z (c.1 i).2) =
        (if i.val = 0 then b2z (Comp1.betaQ (a.1 i) (c.1 i)) else b2z (a.1 i).1 * b2z (c.1 i).2) +
        (if i.val = 0 then b2z (Comp1.betaQ (b.1 i) (c.1 i)) else b2z (b.1 i).1 * b2z (c.1 i).2) := by
      intro i
      by_cases hi : i.val = 0
      · simp only [hi, ↓reduceIte, b2z_betaQ, b2z_xor]; ring
      · simp only [hi, ↓reduceIte, b2z_xor]; ring
    have hpt2 : ∀ i : Fin n,
        (if i.val = 0 then b2z (Comp1.betaQ (a.1 i) (xor (b.1 i).1 (c.1 i).1, xor (b.1 i).2 (c.1 i).2))
         else b2z (a.1 i).1 * b2z (xor (b.1 i).2 (c.1 i).2)) =
        (if i.val = 0 then b2z (Comp1.betaQ (a.1 i) (b.1 i)) else b2z (a.1 i).1 * b2z (b.1 i).2) +
        (if i.val = 0 then b2z (Comp1.betaQ (a.1 i) (c.1 i)) else b2z (a.1 i).1 * b2z (c.1 i).2) := by
      intro i
      by_cases hi : i.val = 0
      · simp only [hi, ↓reduceIte, b2z_betaQ, b2z_xor]; ring
      · simp only [hi, ↓reduceIte, b2z_xor]; ring
    simp_rw [hpt1, hpt2, Finset.sum_add_distrib]
    ring
  · intro g h
    have h1 : (fun i => (xor (g.1 i).1 (h.1 i).1, xor (g.1 i).2 (h.1 i).2)) =
        (fun i => (xor (h.1 i).1 (g.1 i).1, xor (h.1 i).2 (g.1 i).2)) := by
      funext i; exact Prod.ext (Bool.xor_comm _ _) (Bool.xor_comm _ _)
    have h3 : xor g.2.2 h.2.2 = xor h.2.2 g.2.2 := Bool.xor_comm _ _
    have hdiff : betaPlusZ2 g.1 h.1 + betaPlusZ2 h.1 g.1 =
        omega n (fun i => (b2z (g.1 i).1, b2z (g.1 i).2))
                (fun i => (b2z (h.1 i).1, b2z (h.1 i).2)) := by
      unfold betaPlusZ2
      rw [omega_apply, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      dsimp; ring
    constructor
    · intro heq
      have hs := congrArg (fun p : ExtraspecialPlus n => b2z p.2.1) heq
      dsimp [mulExtraspecialPlus] at hs
      simp only [b2z_xor, betaPlus, b2z_decide_eq_one] at hs
      rw [← hdiff]
      have hc := htwo (betaPlusZ2 h.1 g.1)
      linear_combination hs + hc
    · intro hom
      refine Prod.ext h1 (Prod.ext ?_ h3)
      apply b2z_injective
      dsimp only [mulExtraspecialPlus]
      simp only [b2z_xor, betaPlus, b2z_decide_eq_one]
      rw [← hdiff] at hom
      have hc : betaPlusZ2 h.1 g.1 + betaPlusZ2 h.1 g.1 = 0 := htwo _
      linear_combination hom - hc
  · intro g h
    have h1 : (fun i => (xor (g.1 i).1 (h.1 i).1, xor (g.1 i).2 (h.1 i).2)) =
        (fun i => (xor (h.1 i).1 (g.1 i).1, xor (h.1 i).2 (g.1 i).2)) := by
      funext i; exact Prod.ext (Bool.xor_comm _ _) (Bool.xor_comm _ _)
    have h3 : xor g.2.2 h.2.2 = xor h.2.2 g.2.2 := Bool.xor_comm _ _
    have hdiff : betaMinusZ2 g.1 h.1 + betaMinusZ2 h.1 g.1 =
        omega n (fun i => (b2z (g.1 i).1, b2z (g.1 i).2))
                (fun i => (b2z (h.1 i).1, b2z (h.1 i).2)) := by
      unfold betaMinusZ2
      rw [omega_apply, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      dsimp
      by_cases hi : i.val = 0
      · simp only [hi, ↓reduceIte, b2z_betaQ]
        have hc1 := htwo (b2z (g.1 i).1 * b2z (h.1 i).1)
        have hc2 := htwo (b2z (g.1 i).2 * b2z (h.1 i).2)
        have hcomm1 : b2z (h.1 i).1 * b2z (g.1 i).1 = b2z (g.1 i).1 * b2z (h.1 i).1 := mul_comm _ _
        have hcomm2 : b2z (h.1 i).2 * b2z (g.1 i).2 = b2z (g.1 i).2 * b2z (h.1 i).2 := mul_comm _ _
        rw [hcomm1, hcomm2]
        linear_combination hc1 + hc2
      · simp only [hi, ↓reduceIte]; ring
    constructor
    · intro heq
      have hs := congrArg (fun p : ExtraspecialMinus n => b2z p.2.1) heq
      dsimp [mulExtraspecialMinus] at hs
      simp only [b2z_xor, betaMinus, b2z_decide_eq_one] at hs
      rw [← hdiff]
      have hc := htwo (betaMinusZ2 h.1 g.1)
      linear_combination hs + hc
    · intro hom
      refine Prod.ext h1 (Prod.ext ?_ h3)
      apply b2z_injective
      dsimp only [mulExtraspecialMinus]
      simp only [b2z_xor, betaMinus, b2z_decide_eq_one]
      rw [← hdiff] at hom
      have hc : betaMinusZ2 h.1 g.1 + betaMinusZ2 h.1 g.1 = 0 := htwo _
      linear_combination hom - hc

/-- Quadratic refinement `q(u) = β(u, u) ∈ ZMod 2` and `𝔽₂` Arf invariant
`∑_i q(e_{X,i}) · q(e_{Z,i})`. -/
def sympBasisX {n : ℕ} (i : Fin n) : Fin n → Bool × Bool :=
  fun j => if j = i then (true, false) else (false, false)

def sympBasisZ {n : ℕ} (i : Fin n) : Fin n → Bool × Bool :=
  fun j => if j = i then (false, true) else (false, false)

def arfInvariantPlus (n : ℕ) : ZMod 2 :=
  ∑ i : Fin n,
    betaPlusZ2 (sympBasisX i) (sympBasisX i) * betaPlusZ2 (sympBasisZ i) (sympBasisZ i)

def arfInvariantMinus (n : ℕ) : ZMod 2 :=
  ∑ i : Fin n,
    betaMinusZ2 (sympBasisX i) (sympBasisX i) * betaMinusZ2 (sympBasisZ i) (sympBasisZ i)

theorem arfInvariantPlus_eq_zero (n : ℕ) : arfInvariantPlus n = 0 := by
  unfold arfInvariantPlus
  refine Finset.sum_eq_zero fun i _ => ?_
  have hx0 : betaPlusZ2 (sympBasisX i) (sympBasisX i) = 0 := by
    unfold betaPlusZ2 sympBasisX
    refine Finset.sum_eq_zero fun j _ => ?_
    by_cases hj : j = i <;> simp [hj, b2z]
  rw [hx0, zero_mul]

theorem arfInvariantMinus_eq_one {n : ℕ} (hn : 1 ≤ n) : arfInvariantMinus n = 1 := by
  unfold arfInvariantMinus
  let i₀ : Fin n := ⟨0, hn⟩
  rw [Finset.sum_eq_single i₀]
  · have hx1 : betaMinusZ2 (sympBasisX i₀) (sympBasisX i₀) = 1 := by
      unfold betaMinusZ2 sympBasisX
      rw [Finset.sum_eq_single i₀]
      · simp [i₀, Comp1.betaQ, b2z]
      · intro j _ hne; by_cases hj0 : j.val = 0
        · exact False.elim (hne (Fin.ext hj0))
        · simp [hne, hj0, b2z]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ i₀))
    have hz1 : betaMinusZ2 (sympBasisZ i₀) (sympBasisZ i₀) = 1 := by
      unfold betaMinusZ2 sympBasisZ
      rw [Finset.sum_eq_single i₀]
      · simp [i₀, Comp1.betaQ, b2z]
      · intro j _ hne; by_cases hj0 : j.val = 0
        · exact False.elim (hne (Fin.ext hj0))
        · simp [hne, hj0, b2z]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ i₀))
    rw [hx1, hz1, mul_one]
  · intro i _ hne
    have hi_val : i.val ≠ 0 := fun hv => hne (Fin.ext hv)
    have hx0 : betaMinusZ2 (sympBasisX i) (sympBasisX i) = 0 := by
      unfold betaMinusZ2 sympBasisX
      refine Finset.sum_eq_zero fun j _ => ?_
      by_cases hj : j = i
      · subst hj; simp [hi_val, b2z]
      · by_cases hj0 : j.val = 0 <;> simp [hj, hj0, Comp1.betaQ, b2z]
    rw [hx0, zero_mul]
  · intro hnot
    exact False.elim (hnot (Finset.mem_univ i₀))

/-- Head-tail decomposition `(α × (Fin m → α)) ≃ (Fin (m + 1) → α)`. -/
def headTailEquiv (m : ℕ) (α : Type*) : (α × (Fin m → α)) ≃ (Fin (m + 1) → α) where
  toFun p := Fin.cases p.1 p.2
  invFun f := (f 0, fun j => f j.succ)
  left_inv p := by
    rcases p with ⟨a, u⟩
    apply Prod.ext
    · simp
    · funext j; simp
  right_inv f := by
    funext i
    refine Fin.cases ?_ ?_ i
    · simp
    · intro j; simp

def evenQuadCount (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun u : Fin n → Bool × Bool => betaPlusZ2 u u = 0)).card

def oddQuadCount (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun u : Fin n → Bool × Bool => betaPlusZ2 u u = 1)).card

lemma even_odd_quadCount_closed (n : ℕ) :
    2 * evenQuadCount n = 2 ^ (2 * n) + 2 ^ n ∧
    2 * oddQuadCount n + 2 ^ n = 2 ^ (2 * n) := by
  induction n with
  | zero =>
    have hev : evenQuadCount 0 = 1 := by decide
    have hod : oddQuadCount 0 = 0 := by decide
    rw [hev, hod]
    norm_num
  | succ m ih =>
    have hbeta_cons : ∀ (a : Bool × Bool) (u : Fin m → Bool × Bool),
        betaPlusZ2 (headTailEquiv m (Bool × Bool) (a, u))
                   (headTailEquiv m (Bool × Bool) (a, u)) =
        b2z a.1 * b2z a.2 + betaPlusZ2 u u := by
      intro a u
      unfold betaPlusZ2
      rw [Fin.sum_univ_succ]
      rfl
    have hev_rec : evenQuadCount (m + 1) = 3 * evenQuadCount m + oddQuadCount m := by
      let P : (Bool × Bool) × (Fin m → Bool × Bool) → Prop :=
        fun p => b2z p.1.1 * b2z p.1.2 + betaPlusZ2 p.2 p.2 = 0
      have hcard_eq : evenQuadCount (m + 1) = (Finset.univ.filter P).card := by
        unfold evenQuadCount
        refine Finset.card_bij (fun f _ => (headTailEquiv m (Bool × Bool)).symm f) ?_ ?_ ?_
        · intro f hf
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
          dsimp [P]
          have hht := hbeta_cons ((headTailEquiv m (Bool × Bool)).symm f).1
                                 ((headTailEquiv m (Bool × Bool)).symm f).2
          rw [Prod.mk.eta, Equiv.apply_symm_apply] at hht
          exact hht.symm.trans hf
        · intro f₁ _ f₂ _ h
          exact (headTailEquiv m (Bool × Bool)).symm.injective h
        · intro p hp
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp
          refine ⟨headTailEquiv m (Bool × Bool) p, ?_,
            (headTailEquiv m (Bool × Bool)).symm_apply_apply p⟩
          simp only [Finset.mem_filter, Finset.mem_univ, true_and]
          rw [hbeta_cons p.1 p.2]
          exact hp
      rw [hcard_eq]
      let S0 := (Finset.univ : Finset (Bool × Bool)).filter (fun a => b2z a.1 * b2z a.2 = 0)
      let S1 := (Finset.univ : Finset (Bool × Bool)).filter (fun a => b2z a.1 * b2z a.2 = 1)
      let E0 := (Finset.univ : Finset (Fin m → Bool × Bool)).filter (fun u => betaPlusZ2 u u = 0)
      let E1 := (Finset.univ : Finset (Fin m → Bool × Bool)).filter (fun u => betaPlusZ2 u u = 1)
      have hfilter_eq : Finset.univ.filter P = (S0 ×ˢ E0) ∪ (S1 ×ˢ E1) := by
        ext ⟨a, u⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
          Finset.mem_product, S0, S1, E0, E1, P]
        rcases zmod2_cases (b2z a.1 * b2z a.2) with ha | ha <;>
          rcases zmod2_cases (betaPlusZ2 u u) with hu | hu <;>
          rw [ha, hu] <;> decide
      have hdisj : Disjoint (S0 ×ˢ E0) (S1 ×ˢ E1) := by
        rw [Finset.disjoint_left]
        intro ⟨a, u⟩ h1 h2
        have ha0 := (Finset.mem_filter.mp (Finset.mem_product.mp h1).1).2
        have ha1 := (Finset.mem_filter.mp (Finset.mem_product.mp h2).1).2
        exact zero_ne_one (ha0.symm.trans ha1)
      have hS0 : S0.card = 3 := by decide
      have hS1 : S1.card = 1 := by decide
      rw [hfilter_eq, Finset.card_union_of_disjoint hdisj, Finset.card_product,
        Finset.card_product, hS0, hS1, one_mul]
      rfl
    have hsum_tot : evenQuadCount (m + 1) + oddQuadCount (m + 1) = 4 ^ (m + 1) := by
      unfold evenQuadCount oddQuadCount
      have hnot : (Finset.univ.filter (fun u : Fin (m + 1) → Bool × Bool => betaPlusZ2 u u = 1)) =
          Finset.univ.filter (fun u : Fin (m + 1) → Bool × Bool => ¬ (betaPlusZ2 u u = 0)) := by
        ext u
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        rcases zmod2_cases (betaPlusZ2 u u) with h0 | h1
        · rw [h0]; decide
        · rw [h1]; decide
      rw [hnot, Finset.card_filter_add_card_filter_not, Finset.card_univ, Fintype.card_pi]
      simp
    have h4pow : 4 ^ (m + 1) = 4 * 2 ^ (2 * m) := by
      calc 4 ^ (m + 1) = 4 * 4 ^ m := by rw [pow_succ']
        _ = 4 * (2 ^ 2) ^ m := by norm_num
        _ = 4 * 2 ^ (2 * m) := by rw [← pow_mul]
    have h2pow_2 : 2 ^ (2 * (m + 1)) = 4 * 2 ^ (2 * m) := by
      rw [show 2 * (m + 1) = 2 * m + 2 by omega, pow_add]
      ring
    have h2pow_1 : 2 ^ (m + 1) = 2 * 2 ^ m := pow_succ' 2 m
    refine ⟨?_, ?_⟩
    · rw [hev_rec, h2pow_2, h2pow_1]; omega
    · rw [h2pow_2, h2pow_1]; omega

/-- **All-`N` Frobenius–Schur Squaring Count on `ExtraspecialPlus n` (`Arf = 0`, `∀ n : ℕ`):**
`|\{g ∈ D₈^{∘ n} × C₂ | g² = 1\}| = 2^(2n+1) + 2^(n+1)` (strict majority `> 2^(2n+1)`). -/
theorem card_sq_eq_one_extraspecialPlus (n : ℕ) :
    (Finset.univ.filter (fun g : ExtraspecialPlus n =>
      mulExtraspecialPlus g g = oneExtraspecialPlus n)).card =
    2 ^ (2 * n + 1) + 2 ^ (n + 1) := by
  have hsq_iff : ∀ g : ExtraspecialPlus n,
      mulExtraspecialPlus g g = oneExtraspecialPlus n ↔ betaPlusZ2 g.1 g.1 = 0 := by
    intro ⟨u, s, e⟩
    unfold mulExtraspecialPlus oneExtraspecialPlus betaPlus
    have h1 : (fun i => (xor (u i).1 (u i).1, xor (u i).2 (u i).2)) =
        (fun _ => (false, false)) := by
      funext i; simp
    have hs : xor s s = false := Bool.xor_self s
    have he : xor e e = false := Bool.xor_self e
    simp only [h1, hs, he, Bool.false_xor, Prod.mk.injEq, true_and, and_true]
    rcases zmod2_cases (betaPlusZ2 u u) with h0 | h1
    · rw [h0]; decide
    · rw [h1]; decide
  let E0 := (Finset.univ : Finset (Fin n → Bool × Bool)).filter (fun u => betaPlusZ2 u u = 0)
  have hprod : (Finset.univ.filter (fun g : ExtraspecialPlus n =>
      mulExtraspecialPlus g g = oneExtraspecialPlus n)) =
      E0 ×ˢ (Finset.univ : Finset (Bool × Bool)) := by
    ext ⟨u, se⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_product, E0]
    simpa using hsq_iff (u, se)
  rw [hprod, Finset.card_product]
  have hse : (Finset.univ : Finset (Bool × Bool)).card = 4 := by decide
  have hev := (even_odd_quadCount_closed n).1
  change evenQuadCount n * (Finset.univ : Finset (Bool × Bool)).card =
    2 ^ (2 * n + 1) + 2 ^ (n + 1)
  rw [hse, pow_succ, pow_succ]
  omega

/-- **All-`N` Frobenius–Schur Squaring Count on `ExtraspecialMinus n` (`Arf = 1`, `∀ n ≥ 1`):**
`|\{g ∈ (Q₈ ∘ D₈^{∘(n-1)}) × C₂ | g² = 1\}| = 2^(2n+1) - 2^(n+1)` (strict minority `< 2^(2n+1)`). -/
theorem card_sq_eq_one_extraspecialMinus {n : ℕ} (hn : 1 ≤ n) :
    (Finset.univ.filter (fun g : ExtraspecialMinus n =>
      mulExtraspecialMinus g g = oneExtraspecialMinus n)).card =
    2 ^ (2 * n + 1) - 2 ^ (n + 1) := by
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = m + 1 := ⟨n - 1, by omega⟩
  have hsq_iff : ∀ g : ExtraspecialMinus (m + 1),
      mulExtraspecialMinus g g = oneExtraspecialMinus (m + 1) ↔ betaMinusZ2 g.1 g.1 = 0 := by
    intro ⟨u, s, e⟩
    unfold mulExtraspecialMinus oneExtraspecialMinus betaMinus
    have h1 : (fun i => (xor (u i).1 (u i).1, xor (u i).2 (u i).2)) =
        (fun _ => (false, false)) := by
      funext i; simp
    rw [h1]
    simp only [Bool.xor_self, Bool.false_xor, Prod.mk.injEq, true_and, and_true]
    rcases zmod2_cases (betaMinusZ2 u u) with h0 | h1
    · rw [h0]; decide
    · rw [h1]; decide
  let M0 := (Finset.univ : Finset (Fin (m + 1) → Bool × Bool)).filter
    (fun u => betaMinusZ2 u u = 0)
  have hprod : (Finset.univ.filter (fun g : ExtraspecialMinus (m + 1) =>
      mulExtraspecialMinus g g = oneExtraspecialMinus (m + 1))) =
      M0 ×ˢ (Finset.univ : Finset (Bool × Bool)) := by
    ext ⟨u, se⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_product, M0]
    simpa using hsq_iff (u, se)
  have hbeta_minus_cons : ∀ (a : Bool × Bool) (u : Fin m → Bool × Bool),
      betaMinusZ2 (headTailEquiv m (Bool × Bool) (a, u))
                  (headTailEquiv m (Bool × Bool) (a, u)) =
      b2z (Comp1.betaQ a a) + betaPlusZ2 u u := by
    intro a u
    unfold betaMinusZ2 betaPlusZ2
    rw [Fin.sum_univ_succ]
    simp only [Fin.val_zero, ↓reduceIte, Fin.val_succ, Nat.succ_ne_zero]
    rfl
  have hM0_card : M0.card = evenQuadCount m + 3 * oddQuadCount m := by
    let P : (Bool × Bool) × (Fin m → Bool × Bool) → Prop :=
      fun p => b2z (Comp1.betaQ p.1 p.1) + betaPlusZ2 p.2 p.2 = 0
    have hcard_eq : M0.card = (Finset.univ.filter P).card := by
      dsimp [M0]
      refine Finset.card_bij (fun f _ => (headTailEquiv m (Bool × Bool)).symm f) ?_ ?_ ?_
      · intro f hf
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
        dsimp [P]
        have hht := hbeta_minus_cons ((headTailEquiv m (Bool × Bool)).symm f).1
                                     ((headTailEquiv m (Bool × Bool)).symm f).2
        rw [Prod.mk.eta, Equiv.apply_symm_apply] at hht
        exact hht.symm.trans hf
      · intro f₁ _ f₂ _ h
        exact (headTailEquiv m (Bool × Bool)).symm.injective h
      · intro p hp
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp
        refine ⟨headTailEquiv m (Bool × Bool) p, ?_,
          (headTailEquiv m (Bool × Bool)).symm_apply_apply p⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        rw [hbeta_minus_cons p.1 p.2]
        exact hp
    rw [hcard_eq]
    let Q0 := (Finset.univ : Finset (Bool × Bool)).filter (fun a => b2z (Comp1.betaQ a a) = 0)
    let Q1 := (Finset.univ : Finset (Bool × Bool)).filter (fun a => b2z (Comp1.betaQ a a) = 1)
    let E0 := (Finset.univ : Finset (Fin m → Bool × Bool)).filter (fun u => betaPlusZ2 u u = 0)
    let E1 := (Finset.univ : Finset (Fin m → Bool × Bool)).filter (fun u => betaPlusZ2 u u = 1)
    have hfilter_eq : Finset.univ.filter P = (Q0 ×ˢ E0) ∪ (Q1 ×ˢ E1) := by
      ext ⟨a, u⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union,
        Finset.mem_product, Q0, Q1, E0, E1, P]
      rcases zmod2_cases (b2z (Comp1.betaQ a a)) with ha | ha <;>
        rcases zmod2_cases (betaPlusZ2 u u) with hu | hu <;>
        rw [ha, hu] <;> decide
    have hdisj : Disjoint (Q0 ×ˢ E0) (Q1 ×ˢ E1) := by
      rw [Finset.disjoint_left]
      intro ⟨a, u⟩ h1 h2
      have ha0 := (Finset.mem_filter.mp (Finset.mem_product.mp h1).1).2
      have ha1 := (Finset.mem_filter.mp (Finset.mem_product.mp h2).1).2
      exact zero_ne_one (ha0.symm.trans ha1)
    have hQ0 : Q0.card = 1 := by decide
    have hQ1 : Q1.card = 3 := by decide
    rw [hfilter_eq, Finset.card_union_of_disjoint hdisj, Finset.card_product,
      Finset.card_product, hQ0, hQ1, one_mul]
    rfl
  rw [hprod, Finset.card_product, hM0_card]
  have hse : (Finset.univ : Finset (Bool × Bool)).card = 4 := by decide
  rw [hse]
  have hev := (even_odd_quadCount_closed m).1
  have hod := (even_odd_quadCount_closed m).2
  have h2pow_2 : 2 ^ (2 * (m + 1) + 1) = 8 * 2 ^ (2 * m) := by
    rw [show 2 * (m + 1) + 1 = 2 * m + 3 by omega, pow_add]
    ring
  have h2pow_1 : 2 ^ ((m + 1) + 1) = 4 * 2 ^ m := by
    rw [show (m + 1) + 1 = m + 2 by omega, pow_add]
    ring
  rw [h2pow_2, h2pow_1]
  omega

/-- Cell-0 `C₇₆ = X₀ ⌣ X₀ ⌣ Z₀ ⌣ E` 4-cocycle on `ExtraspecialPlus n` (`n ≥ 1`). -/
def c76ExtraspecialPlus {n : ℕ} (hn : 1 ≤ n) :
    ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool :=
  cup4Bit (fun g => (g.1 ⟨0, hn⟩).1) (fun g => (g.1 ⟨0, hn⟩).2) (fun g => g.2.2)

/-- Shared-center homomorphic embedding `Q₈ × C₂ ↪ D₈^{∘ n} × C₂` (`∀ n ≥ 2`) preserving literal
cell-0 coordinates `(a, b)` while entangling cell 1 as `(a ⊕ b, a ⊕ b)`. -/
def embedQ8xC2ToPlus {n : ℕ} (_hn : 2 ≤ n) (x : Q8xC2) : ExtraspecialPlus n :=
  let a := x.1.1.1
  let b := x.1.1.2
  let s := x.1.2
  let e := x.2
  (fun i =>
     if i.val = 0 then (a, b)
     else if i.val = 1 then (xor a b, xor a b)
     else (false, false),
   xor s (a && b),
   e)

lemma embedQ8xC2ToPlus_mul {n : ℕ} (hn : 2 ≤ n) (x y : Q8xC2) :
    embedQ8xC2ToPlus hn (mulQ8xC2 x y) =
      mulExtraspecialPlus (embedQ8xC2ToPlus hn x) (embedQ8xC2ToPlus hn y) := by
  rcases x with ⟨⟨⟨a₁, b₁⟩, s₁⟩, e₁⟩
  rcases y with ⟨⟨⟨a₂, b₂⟩, s₂⟩, e₂⟩
  refine Prod.ext (funext fun i => ?_) (Prod.ext ?_ rfl)
  · dsimp [embedQ8xC2ToPlus, mulQ8xC2, mulExtraspecialPlus, Comp1.mulQ, Comp1.mulWith]
    by_cases hi0 : i.val = 0
    · simp [hi0]
    · by_cases hi1 : i.val = 1
      · simp only [hi1, ↓reduceIte]
        cases a₁ <;> cases b₁ <;> cases a₂ <;> cases b₂ <;> rfl
      · simp [hi0, hi1]
  · have hb2z_and : ∀ u v : Bool, b2z (u && v) = b2z u * b2z v := by
      intro u v; cases u <;> cases v <;> decide
    have hbeta : betaPlusZ2 (embedQ8xC2ToPlus hn (((a₁, b₁), s₁), e₁)).1
                            (embedQ8xC2ToPlus hn (((a₂, b₂), s₂), e₂)).1 =
        b2z (a₁ && b₂) + b2z ((xor a₁ b₁) && (xor a₂ b₂)) := by
      unfold betaPlusZ2
      let i₀ : Fin n := ⟨0, by omega⟩
      let i₁ : Fin n := ⟨1, by omega⟩
      have hne01 : i₀ ≠ i₁ := fun h => by have := congrArg Fin.val h; dsimp [i₀, i₁] at this; omega
      have hsub : ({i₀, i₁} : Finset (Fin n)) ⊆ Finset.univ := Finset.subset_univ _
      rw [← Finset.sum_subset hsub]
      · rw [Finset.sum_pair hne01]
        dsimp [embedQ8xC2ToPlus, i₀, i₁]
        simp only [hb2z_and]
      · intro i _ hnot
        have hi0 : i.val ≠ 0 := fun h0 => by
          have hi_eq : i = i₀ := Fin.ext h0
          exact hnot (by simp [hi_eq])
        have hi1 : i.val ≠ 1 := fun h1 => by
          have hi_eq : i = i₁ := Fin.ext h1
          exact hnot (by simp [hi_eq])
        dsimp [embedQ8xC2ToPlus]
        simp [hi0, hi1, b2z]
    apply b2z_injective
    dsimp only [mulExtraspecialPlus]
    simp only [b2z_xor, b2z_betaPlus]
    rw [hbeta]
    dsimp [embedQ8xC2ToPlus, mulQ8xC2, Comp1.mulQ, Comp1.mulWith]
    simp only [b2z_betaQ, hb2z_and, b2z_xor]
    ring

/-- `O(1)`-complexity 48-simplex `H⁴` sensor on `ExtraspecialPlus n` (`n ≥ 2`). -/
def cycle48PlusBit {n : ℕ} (hn : 2 ≤ n)
    (Φ : ExtraspecialPlus n → ExtraspecialPlus n →
      ExtraspecialPlus n → ExtraspecialPlus n → Bool) : Bool :=
  cycle48HolonomyBit (fun a b c d =>
    Φ (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
      (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d))

/-- **Shared-Center `n = 1 → n ≥ 2` `H⁴` Phase Transition on `D₈^{∘ n} × C₂` (`∀ n ≥ 2`):**
whereas `c76ExtraspecialPlus` (`X₀ ⌣ X₀ ⌣ Z₀ ⌣ E`) is a 3-cochain coboundary at `n = 1`
(`d8xC2_c76_is_coboundary`), for **every `n ≥ 2`** the shared central sign bit entangles sites `0`
and `1` to embed `Q₈ × C₂ ↪ D₈^{∘ n} × C₂`, proving `c76ExtraspecialPlus` is **never** a
3-cochain coboundary and `cycle48PlusBit hn` is invariant under all `2^(2^(6n+6))` 3-cochain shifts! -/
theorem extraspecialPlus_c76_nontrivial_of_ge_two {n : ℕ} (hn : 2 ≤ n) :
    let hn1 : 1 ≤ n := by omega
    (∀ a b c d f : ExtraspecialPlus n,
      coboundary5Bit mulExtraspecialPlus (c76ExtraspecialPlus hn1) a b c d f = false) ∧
    (¬ ∃ ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool,
      ∀ a b c d : ExtraspecialPlus n,
        coboundary4Bit mulExtraspecialPlus ψ a b c d = c76ExtraspecialPlus hn1 a b c d) ∧
    (∀ (Φ : ExtraspecialPlus n → ExtraspecialPlus n →
          ExtraspecialPlus n → ExtraspecialPlus n → Bool)
       (ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool),
      cycle48PlusBit hn (fun a b c d =>
        xor (Φ a b c d) (coboundary4Bit mulExtraspecialPlus ψ a b c d)) =
      cycle48PlusBit hn Φ) ∧
    cycle48PlusBit hn (c76ExtraspecialPlus hn1) = true := by
  intro hn1
  have hcoc : ∀ a b c d f : ExtraspecialPlus n,
      coboundary5Bit mulExtraspecialPlus (c76ExtraspecialPlus hn1) a b c d f = false :=
    fun a b c d f =>
      universal_cup4_five_coboundary_eq_false mulExtraspecialPlus
        (fun g => (g.1 ⟨0, hn1⟩).1) (fun g => (g.1 ⟨0, hn1⟩).2) (fun g => g.2.2)
        (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) a b c d f
  have hpull_c76 : ∀ a b c d : Q8xC2,
      c76ExtraspecialPlus hn1 (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
        (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d) =
      c76CocycleBit a b c d := by
    intro a b c d
    rfl
  have hpull_cob : ∀ (ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool)
      (a b c d : Q8xC2),
      coboundary4Bit mulExtraspecialPlus ψ
        (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
        (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d) =
      coboundary4Bit mulQ8xC2
        (fun u v w => ψ (embedQ8xC2ToPlus hn u) (embedQ8xC2ToPlus hn v) (embedQ8xC2ToPlus hn w))
        a b c d := by
    intro ψ a b c d
    unfold coboundary4Bit
    rw [← embedQ8xC2ToPlus_mul hn a b, ← embedQ8xC2ToPlus_mul hn b c,
        ← embedQ8xC2ToPlus_mul hn c d]
  refine ⟨hcoc, ?_, ?_, ?_⟩
  · rintro ⟨ψ, hψ⟩
    apply q8xC2_c76_not_coboundary.1
    refine ⟨fun u v w => ψ (embedQ8xC2ToPlus hn u) (embedQ8xC2ToPlus hn v) (embedQ8xC2ToPlus hn w),
      fun a b c d => ?_⟩
    rw [← hpull_cob ψ a b c d, hψ, hpull_c76]
  · intro Φ ψ
    unfold cycle48PlusBit
    have hfn : (fun a b c d =>
        xor (Φ (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
               (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d))
            (coboundary4Bit mulExtraspecialPlus ψ
               (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
               (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d))) =
        (fun a b c d =>
          xor (Φ (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
                 (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d))
              (coboundary4Bit mulQ8xC2
                (fun u v w => ψ (embedQ8xC2ToPlus hn u) (embedQ8xC2ToPlus hn v)
                                (embedQ8xC2ToPlus hn w)) a b c d)) := by
      funext a b c d
      rw [hpull_cob]
    rw [hfn]
    exact q8xC2_c76_not_coboundary.2 _ _
  · unfold cycle48PlusBit
    have hfn : (fun a b c d =>
        c76ExtraspecialPlus hn1 (embedQ8xC2ToPlus hn a) (embedQ8xC2ToPlus hn b)
          (embedQ8xC2ToPlus hn c) (embedQ8xC2ToPlus hn d)) = c76CocycleBit := by
      funext a b c d; exact hpull_c76 a b c d
    rw [hfn]
    unfold cycle48HolonomyBit
    rw [cycle48HolonomyZ2_c76_eq_one]
    decide

end ExtraspecialArfAndPhaseTransition

/-! ## 4. Non-Split Central Postnikov Pullbacks & Infinite Non-Split `C₄`-Tower (`∀ r : ℕ`) -/

section NonSplitCentralPostnikovPullbacks

/-- First order-32 non-split central extension `Ẽ_{X⌣Y} = (Q₈ × C₂) ×_{X⌣Y} C₂`. -/
abbrev TildeEXY := Q8xC2 × Bool

def mulTildeEXY (u v : TildeEXY) : TildeEXY :=
  (mulQ8xC2 u.1 v.1, xor (xor u.2 v.2) (charX u.1 && charY v.1))

def oneTildeEXY : TildeEXY := (oneQ8xC2, false)

def psiKillXY (u v w : TildeEXY) : Bool :=
  charX u.1 && v.2 && charE w.1

/-- **Non-Split Transgressing Central Extension Theorem (`Ẽ_{X⌣Y}`, Zero Lean Axioms on Killing):**
1. `Ẽ_{X⌣Y} ↠ Q₈ × C₂` is an associative central extension of order `32` that **does not split**
   (`¬ ∃ homomorphic section ι : Q₈ × C₂ → Ẽ_{X⌣Y}`),
2. Pulling back `c76CocycleBit` along `π : Ẽ_{X⌣Y} ↠ Q₈ × C₂` **kills the `H⁴` anomaly
   identically**: `δ₄(π^* X ⌣ Z ⌣ π^* E) = π^* C₇₆` across all `32⁴ = 1,048,576` quadruples! -/
theorem tildeEXY_kills_c76_zero_axioms (a b c d : TildeEXY) :
    coboundary4Bit mulTildeEXY psiKillXY a b c d = c76CocycleBit a.1 b.1 c.1 d.1 := by
  unfold coboundary4Bit psiKillXY mulTildeEXY c76CocycleBit cup4Bit mulQ8xC2 Comp1.mulQ
    Comp1.mulWith charX charY charE
  dsimp only
  cases a.1.1.1.1 <;> cases b.1.1.1.1 <;> cases b.2 <;>
    cases c.1.1.1.2 <;> cases c.2 <;> cases c.1.2 <;> cases d.1.2 <;> rfl

lemma mulQ8xC2_assoc (a b c : Q8xC2) :
    mulQ8xC2 (mulQ8xC2 a b) c = mulQ8xC2 a (mulQ8xC2 b c) := by
  refine Prod.ext (Prod.ext (Prod.ext (Bool.xor_assoc _ _ _) (Bool.xor_assoc _ _ _)) ?_)
    (Bool.xor_assoc a.2 b.2 c.2)
  apply b2z_injective
  dsimp [mulQ8xC2, Comp1.mulQ, Comp1.mulWith]
  simp only [b2z_xor, b2z_betaQ]
  ring

theorem tildeEXY_not_split :
    (∀ a b c : TildeEXY, mulTildeEXY (mulTildeEXY a b) c = mulTildeEXY a (mulTildeEXY b c)) ∧
    (¬ ∃ ι : Q8xC2 → TildeEXY,
      (∀ g : Q8xC2, (ι g).1 = g) ∧
      (∀ g h : Q8xC2, ι (mulQ8xC2 g h) = mulTildeEXY (ι g) (ι h))) := by
  refine ⟨?_, ?_⟩
  · intro a b c
    refine Prod.ext (mulQ8xC2_assoc a.1 b.1 c.1) ?_
    dsimp [mulTildeEXY, mulQ8xC2, Comp1.mulQ, Comp1.mulWith, charX, charY]
    cases a.1.1.1.1 <;> cases b.1.1.1.1 <;> cases b.1.1.1.2 <;> cases c.1.1.1.2 <;>
      cases a.2 <;> cases b.2 <;> cases c.2 <;> rfl
  · rintro ⟨ι, hsec, hhom⟩
    let gi : Q8xC2 := (((true, false), false), false)
    let gk : Q8xC2 := (((true, true), false), false)
    let gm1 : Q8xC2 := (((false, false), true), false)
    have hi_sq : mulQ8xC2 gi gi = gm1 := by decide
    have hk_sq : mulQ8xC2 gk gk = gm1 := by decide
    have h1 := congrArg Prod.snd (hhom gi gi)
    have h2 := congrArg Prod.snd (hhom gk gk)
    rw [hi_sq] at h1
    rw [hk_sq] at h2
    dsimp [mulTildeEXY] at h1 h2
    rw [hsec gi, Bool.xor_self, Bool.false_xor] at h1
    rw [hsec gk, Bool.xor_self, Bool.false_xor] at h2
    have hxy_i : (charX gi && charY gi) = false := by decide
    have hxy_k : (charX gk && charY gk) = true := by decide
    rw [hxy_i] at h1
    rw [hxy_k] at h2
    exact Bool.false_ne_true (h1.symm.trans h2)

/-- Second order-32 non-split central extension `Ẽ_{E⌣E} = (Q₈ × C₂) ×_{E⌣E} C₂ ≅ Q₈ × C₄`. -/
abbrev TildeEEE := Q8xC2 × Bool

def mulTildeEEE (u v : TildeEEE) : TildeEEE :=
  (mulQ8xC2 u.1 v.1, xor (xor u.2 v.2) (charE u.1 && charE v.1))

def oneTildeEEE : TildeEEE := (oneQ8xC2, false)

def liftEEE (g : Q8xC2) : TildeEEE := (g, false)

def c76TildeEEE (a b c d : TildeEEE) : Bool :=
  c76CocycleBit a.1 b.1 c.1 d.1

def cycle48TildeEEEZ2 (Φ : TildeEEE → TildeEEE → TildeEEE → TildeEEE → Bool) : ZMod 2 :=
  cycle48HolonomyZ2 (fun a b c d => Φ (liftEEE a) (liftEEE b) (liftEEE c) (liftEEE d))

def cycle48TildeEEEBit (Φ : TildeEEE → TildeEEE → TildeEEE → TildeEEE → Bool) : Bool :=
  decide (cycle48TildeEEEZ2 Φ = 1)

/-- **Non-Split Surviving Central Extension Theorem (`Ẽ_{E⌣E} ≅ Q₈ × C₄`):**
1. `Ẽ_{E⌣E} ↠ Q₈ × C₂` is an associative central extension of order `32` that **does not split**
   (`¬ ∃ homomorphic section ι : Q₈ × C₂ → Ẽ_{E⌣E}`),
2. Yet `c76TildeEEE = π^* C₇₆` **survives non-trivially in `H⁴(Ẽ_{E⌣E}, 𝔽₂)`** across all
   `2^32768` 3-cochains, and `cycle48TildeEEEBit` is invariant under all 3-cochain gauge shifts! -/
theorem tildeEEE_not_split_and_c76_survives :
    (∀ a b c : TildeEEE, mulTildeEEE (mulTildeEEE a b) c = mulTildeEEE a (mulTildeEEE b c)) ∧
    (¬ ∃ ι : Q8xC2 → TildeEEE,
      (∀ g : Q8xC2, (ι g).1 = g) ∧
      (∀ g h : Q8xC2, ι (mulQ8xC2 g h) = mulTildeEEE (ι g) (ι h))) ∧
    (∀ a b c d f : TildeEEE,
      coboundary5Bit mulTildeEEE c76TildeEEE a b c d f = false) ∧
    (∀ ψ : TildeEEE → TildeEEE → TildeEEE → Bool,
      cycle48TildeEEEZ2 (coboundary4Bit mulTildeEEE ψ) = 0) ∧
    cycle48TildeEEEZ2 c76TildeEEE = 1 ∧
    (¬ ∃ ψ : TildeEEE → TildeEEE → TildeEEE → Bool,
      ∀ a b c d : TildeEEE, coboundary4Bit mulTildeEEE ψ a b c d = c76TildeEEE a b c d) ∧
    (∀ (Φ : TildeEEE → TildeEEE → TildeEEE → TildeEEE → Bool)
       (ψ : TildeEEE → TildeEEE → TildeEEE → Bool),
      cycle48TildeEEEBit (fun a b c d =>
        xor (Φ a b c d) (coboundary4Bit mulTildeEEE ψ a b c d)) =
      cycle48TildeEEEBit Φ) := by
  have hassoc : ∀ a b c : TildeEEE,
      mulTildeEEE (mulTildeEEE a b) c = mulTildeEEE a (mulTildeEEE b c) := by
    intro a b c
    refine Prod.ext (mulQ8xC2_assoc a.1 b.1 c.1) ?_
    dsimp [mulTildeEEE, mulQ8xC2, charE]
    cases a.1.2 <;> cases b.1.2 <;> cases c.1.2 <;>
      cases a.2 <;> cases b.2 <;> cases c.2 <;> rfl
  have hnosplit : ¬ ∃ ι : Q8xC2 → TildeEEE,
      (∀ g : Q8xC2, (ι g).1 = g) ∧
      (∀ g h : Q8xC2, ι (mulQ8xC2 g h) = mulTildeEEE (ι g) (ι h)) := by
    rintro ⟨ι, hsec, hhom⟩
    let ge : Q8xC2 := (((false, false), false), true)
    have he_sq : mulQ8xC2 ge ge = oneQ8xC2 := by decide
    have h0 := congrArg Prod.snd (hhom oneQ8xC2 oneQ8xC2)
    have h1_id : mulQ8xC2 oneQ8xC2 oneQ8xC2 = oneQ8xC2 := by decide
    rw [h1_id] at h0
    dsimp [mulTildeEEE] at h0
    rw [hsec oneQ8xC2, Bool.xor_self, Bool.false_xor] at h0
    have he0 : (charE oneQ8xC2 && charE oneQ8xC2) = false := by decide
    rw [he0] at h0
    have he1 := congrArg Prod.snd (hhom ge ge)
    rw [he_sq, h0] at he1
    dsimp [mulTildeEEE] at he1
    rw [hsec ge, Bool.xor_self, Bool.false_xor] at he1
    have hee : (charE ge && charE ge) = true := by decide
    rw [hee] at he1
    exact Bool.false_ne_true he1
  have hcoc : ∀ a b c d f : TildeEEE,
      coboundary5Bit mulTildeEEE c76TildeEEE a b c d f = false :=
    fun a b c d f =>
      universal_cup4_five_coboundary_eq_false mulTildeEEE
        (fun u => charX u.1) (fun u => charY u.1) (fun u => charE u.1)
        (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) a b c d f
  have hquad_no_carry_b : (List.finRange 48).all (fun r =>
      let q := c76Quad48 r
      decide ((charE q.1 && charE q.2.1) = false ∧
              (charE q.2.1 && charE q.2.2.1) = false ∧
              (charE q.2.2.1 && charE q.2.2.2) = false)) = true := by
    decide +kernel
  have hquad_no_carry : ∀ r : Fin 48,
      let q := c76Quad48 r
      (charE q.1 && charE q.2.1) = false ∧
      (charE q.2.1 && charE q.2.2.1) = false ∧
      (charE q.2.2.1 && charE q.2.2.2) = false :=
    fun r => of_decide_eq_true (List.all_eq_true.mp hquad_no_carry_b r (List.mem_finRange r))
  have hcob0 : ∀ ψ : TildeEEE → TildeEEE → TildeEEE → Bool,
      cycle48TildeEEEZ2 (coboundary4Bit mulTildeEEE ψ) = 0 := by
    intro ψ
    unfold cycle48TildeEEEZ2 cycle48HolonomyZ2
    have hcongr : (∑ r : Fin 48,
          let q := c76Quad48 r
          b2z (coboundary4Bit mulTildeEEE ψ
            (liftEEE q.1) (liftEEE q.2.1) (liftEEE q.2.2.1) (liftEEE q.2.2.2))) =
        cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2
          (fun u v w => ψ (liftEEE u) (liftEEE v) (liftEEE w))) := by
      unfold cycle48HolonomyZ2
      refine Finset.sum_congr rfl fun r _ => ?_
      have hnc := hquad_no_carry r
      dsimp only at hnc ⊢
      have hm1 : mulTildeEEE (liftEEE (c76Quad48 r).1) (liftEEE (c76Quad48 r).2.1) =
          liftEEE (mulQ8xC2 (c76Quad48 r).1 (c76Quad48 r).2.1) := by
        unfold mulTildeEEE liftEEE; rw [hnc.1]; rfl
      have hm2 : mulTildeEEE (liftEEE (c76Quad48 r).2.1) (liftEEE (c76Quad48 r).2.2.1) =
          liftEEE (mulQ8xC2 (c76Quad48 r).2.1 (c76Quad48 r).2.2.1) := by
        unfold mulTildeEEE liftEEE; rw [hnc.2.1]; rfl
      have hm3 : mulTildeEEE (liftEEE (c76Quad48 r).2.2.1) (liftEEE (c76Quad48 r).2.2.2) =
          liftEEE (mulQ8xC2 (c76Quad48 r).2.2.1 (c76Quad48 r).2.2.2) := by
        unfold mulTildeEEE liftEEE; rw [hnc.2.2]; rfl
      unfold coboundary4Bit
      rw [hm1, hm2, hm3]
    rw [hcongr]
    exact cycle48HolonomyZ2_coboundary_eq_zero _
  have hc76_1 : cycle48TildeEEEZ2 c76TildeEEE = 1 := cycle48HolonomyZ2_c76_eq_one
  refine ⟨hassoc, hnosplit, hcoc, hcob0, hc76_1, ?_, ?_⟩
  · rintro ⟨ψ, hψ⟩
    have heq : coboundary4Bit mulTildeEEE ψ = c76TildeEEE := by
      funext a b c d; exact hψ a b c d
    have h0 := hcob0 ψ
    rw [heq, hc76_1] at h0
    exact one_ne_zero h0
  · intro Φ ψ
    have hz : cycle48TildeEEEZ2
        (fun a b c d => xor (Φ a b c d) (coboundary4Bit mulTildeEEE ψ a b c d)) =
        cycle48TildeEEEZ2 Φ := by
      have hsplit : cycle48TildeEEEZ2
          (fun a b c d => xor (Φ a b c d) (coboundary4Bit mulTildeEEE ψ a b c d)) =
          cycle48TildeEEEZ2 Φ + cycle48TildeEEEZ2 (coboundary4Bit mulTildeEEE ψ) := by
        unfold cycle48TildeEEEZ2 cycle48HolonomyZ2
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun r _ => b2z_xor _ _
      rw [hsplit, hcob0 ψ, add_zero]
    unfold cycle48TildeEEEBit
    rw [hz]

/-- Mod-2 parity homomorphism `ZMod 4 →+* ZMod 2` (`0, 2 ↦ 0`; `1, 3 ↦ 1`). -/
def z4ToZ2 : ZMod 4 →+* ZMod 2 :=
  ZMod.castHom (by decide : 2 ∣ 4) (ZMod 2)

def mulProdZ4 {G : Type} (mul : G → G → G) (x y : G × ZMod 4) : G × ZMod 4 :=
  (mul x.1 y.1, x.2 + y.2)

def liftChainZeroZ4 {G : Type} : ∀ {d : ℕ}, Chain G d → Chain (G × ZMod 4) d
  | 0, _ => ()
  | _ + 1, (g, rest) => ((g, 0), liftChainZeroZ4 rest)

lemma coboundaryChainZ2_liftZeroZ4 {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ} (Φ : Chain (G × ZMod 4) d → ZMod 2) (c : Chain G (d + 1)),
      coboundaryChainZ2 (mulProdZ4 mul) Φ (liftChainZeroZ4 c) =
        coboundaryChainZ2 mul (fun s => Φ (liftChainZeroZ4 s)) c := by
  have htail : ∀ {d : ℕ} (Φ : Chain (G × ZMod 4) d → ZMod 2) (g₀ : G) (t : Chain G d),
      tailBoundary (mulProdZ4 mul) Φ (g₀, 0) (liftChainZeroZ4 t) =
        tailBoundary mul (fun s => Φ (liftChainZeroZ4 s)) g₀ t := by
    intro d
    induction d with
    | zero => intro Φ _ _; rfl
    | succ m ih =>
      intro Φ g₀ ⟨g₁, rest⟩
      dsimp only [liftChainZeroZ4, tailBoundary]
      have hmul : mulProdZ4 mul (g₀, 0) (g₁, 0) = (mul g₀ g₁, 0) := by
        dsimp [mulProdZ4]; simp
      rw [hmul, ih (fun t => Φ ((g₀, 0), t)) g₁ rest]
  intro d Φ ⟨g₀, tail⟩
  dsimp only [liftChainZeroZ4, coboundaryChainZ2]
  rw [htail]

/-- All-degree Eilenberg–Zilber shuffle inserting order-4 generator `(one, 1) ∈ G × ZMod 4`. -/
def shuffleChainZ4 {G : Type} (one : G) :
    ∀ {d : ℕ}, (Chain (G × ZMod 4) (d + 1) → ZMod 2) → Chain G d → ZMod 2
  | 0, Φ, _ => Φ ((one, 1), ())
  | _ + 1, Φ, (g, rest) =>
      Φ ((one, 1), liftChainZeroZ4 (g, rest)) +
        shuffleChainZ4 one (fun t => Φ ((g, 0), t)) rest

lemma shuffleChainZ4_add {G : Type} (one : G) :
    ∀ {d : ℕ} (Φ₁ Φ₂ : Chain (G × ZMod 4) (d + 1) → ZMod 2) (c : Chain G d),
      shuffleChainZ4 one (fun x => Φ₁ x + Φ₂ x) c =
        shuffleChainZ4 one Φ₁ c + shuffleChainZ4 one Φ₂ c := by
  intro d
  induction d with
  | zero => intro Φ₁ Φ₂ _; rfl
  | succ m ih =>
    intro Φ₁ Φ₂ ⟨g, rest⟩
    simp only [shuffleChainZ4, ih]
    ring

theorem shuffleChainZ4_coboundary_eq {G : Type} (mul : G → G → G) (one : G)
    (hone_l : ∀ x, mul one x = x) (hone_r : ∀ x, mul x one = x) :
    ∀ {d : ℕ} (Ψ : Chain (G × ZMod 4) (d + 1) → ZMod 2) (c : Chain G (d + 1)),
      shuffleChainZ4 one (coboundaryChainZ2 (mulProdZ4 mul) Ψ) c =
        coboundaryChainZ2 mul (shuffleChainZ4 one Ψ) c := by
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  intro d
  induction d with
  | zero =>
    intro Ψ ⟨g₀, _⟩
    dsimp only [shuffleChainZ4, liftChainZeroZ4, coboundaryChainZ2, tailBoundary]
    have hml : mulProdZ4 mul (one, 1) (g₀, 0) = (g₀, 1) :=
      Prod.ext (hone_l g₀) (add_zero 1)
    have hmr : mulProdZ4 mul (g₀, 0) (one, 1) = (g₀, 1) :=
      Prod.ext (hone_r g₀) (zero_add 1)
    rw [hml, hmr]
    have h1 := htwo (Ψ ((g₀, 0), ()))
    have h2 := htwo (Ψ ((g₀, 1), ()))
    linear_combination h1 + h2
  | succ m ih =>
    intro Ψ ⟨g₀, ⟨g₁, rest⟩⟩
    have hml : mulProdZ4 mul (one, 1) (g₀, 0) = (g₀, 1) :=
      Prod.ext (hone_l g₀) (add_zero 1)
    have hmr : mulProdZ4 mul (g₀, 0) (one, 1) = (g₀, 1) :=
      Prod.ext (hone_r g₀) (zero_add 1)
    have hlhs_expand :
        shuffleChainZ4 one (coboundaryChainZ2 (mulProdZ4 mul) Ψ) (g₀, (g₁, rest)) =
          coboundaryChainZ2 (mulProdZ4 mul) Ψ ((one, 1), ((g₀, 0), liftChainZeroZ4 (g₁, rest))) +
          coboundaryChainZ2 (mulProdZ4 mul) Ψ ((g₀, 0), ((one, 1), liftChainZeroZ4 (g₁, rest))) +
          shuffleChainZ4 one
            (fun r => coboundaryChainZ2 (mulProdZ4 mul) Ψ ((g₀, 0), ((g₁, 0), r))) rest := by
      dsimp only [shuffleChainZ4, liftChainZeroZ4]
      ring
    rw [hlhs_expand]
    rw [coboundaryChainZ2_step (mulProdZ4 mul) Ψ (one, 1) (g₀, 0) (liftChainZeroZ4 (g₁, rest)),
        coboundaryChainZ2_step (mulProdZ4 mul) Ψ (g₀, 0) (one, 1) (liftChainZeroZ4 (g₁, rest)),
        hml, hmr]
    have hstep_inner :
        (fun r => coboundaryChainZ2 (mulProdZ4 mul) Ψ ((g₀, 0), ((g₁, 0), r))) =
          fun r =>
            (Ψ ((g₁, 0), r) + Ψ ((mul g₀ g₁, 0), r)) +
            (coboundaryChainZ2 (mulProdZ4 mul) (fun s => Ψ ((g₀, 0), s)) ((g₁, 0), r) +
             Ψ ((g₀, 0), r)) := by
      funext r
      rw [coboundaryChainZ2_step]
      have hmul : mulProdZ4 mul (g₀, 0) (g₁, 0) = (mul g₀ g₁, 0) :=
        Prod.ext rfl (add_zero 0)
      rw [hmul]
      ring
    rw [hstep_inner, shuffleChainZ4_add, shuffleChainZ4_add, shuffleChainZ4_add]
    have hih := ih (fun s => Ψ ((g₀, 0), s)) (g₁, rest)
    dsimp only [shuffleChainZ4] at hih
    have hlift_e :
        coboundaryChainZ2 (mulProdZ4 mul) (fun s => Ψ ((one, 1), s))
            ((g₀, 0), liftChainZeroZ4 (d := m + 1) (g₁, rest)) =
          Ψ ((one, 1), liftChainZeroZ4 (d := m + 1) (g₁, rest)) +
          Ψ ((one, 1), liftChainZeroZ4 (d := m + 1) (mul g₀ g₁, rest)) +
          coboundaryChainZ2 mul
            (fun t => Ψ ((one, 1), ((g₀, 0), liftChainZeroZ4 t))) (g₁, rest) +
          Ψ ((one, 1), ((g₀, 0), liftChainZeroZ4 rest)) := by
      have h1 : ((g₀, 0), liftChainZeroZ4 (d := m + 1) (g₁, rest)) =
          liftChainZeroZ4 (d := m + 2) (g₀, (g₁, rest)) := rfl
      rw [h1, coboundaryChainZ2_liftZeroZ4, coboundaryChainZ2_step]
      rfl
    rw [hlift_e]
    rw [coboundaryChainZ2_step mul (shuffleChainZ4 one Ψ) g₀ g₁ rest]
    have hsh_g0 :
        (fun s => shuffleChainZ4 one Ψ (g₀, s)) =
          fun s =>
            Ψ ((one, 1), ((g₀, 0), liftChainZeroZ4 s)) +
            shuffleChainZ4 one (fun t => Ψ ((g₀, 0), t)) s := by
      funext s; rfl
    rw [hsh_g0, coboundaryChainZ2_add]
    dsimp only [shuffleChainZ4, liftChainZeroZ4] at hih ⊢
    have hc1 := htwo (Ψ ((g₀, 0), (g₁, 0), liftChainZeroZ4 rest))
    have hc2 := htwo (Ψ ((g₀, 1), (g₁, 0), liftChainZeroZ4 rest))
    have hc3 := htwo (Ψ ((one, 1), (g₁, 0), liftChainZeroZ4 rest))
    linear_combination hc1 + hc2 + hc3 + hih

def cupLastZ4 {G : Type} :
    ∀ {d : ℕ}, (Chain G (d + 1) → ZMod 2) → Chain (G × ZMod 4) (d + 2) → ZMod 2
  | 0, φ, (x₀, (x₁, _)) => φ (x₀.1, ()) * z4ToZ2 x₁.2
  | _ + 1, φ, (x₀, rest) => cupLastZ4 (fun t => φ (x₀.1, t)) rest

theorem coboundaryChain_cupLastZ4_eq {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ} (φ : Chain G (d + 1) → ZMod 2) (c : Chain (G × ZMod 4) (d + 3)),
      coboundaryChainZ2 (mulProdZ4 mul) (cupLastZ4 φ) c =
        cupLastZ4 (coboundaryChainZ2 mul φ) c := by
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  intro d
  induction d with
  | zero =>
    intro φ ⟨x₀, ⟨x₁, ⟨x₂, _⟩⟩⟩
    dsimp only [coboundaryChainZ2, tailBoundary, cupLastZ4, mulProdZ4]
    rw [map_add]
    have hc := htwo (φ (x₀.1, ()) * z4ToZ2 x₁.2)
    linear_combination hc
  | succ m ih =>
    intro φ ⟨x₀, ⟨x₁, ⟨x₂, tail⟩⟩⟩
    rw [coboundaryChainZ2_step (mulProdZ4 mul) (cupLastZ4 φ) x₀ x₁ (x₂, tail)]
    have hfun : (fun s => cupLastZ4 φ (x₀, s)) = cupLastZ4 (fun t => φ (x₀.1, t)) := by
      funext s; rfl
    rw [hfun, ih (fun t => φ (x₀.1, t)) (x₁, (x₂, tail))]
    have hrhs : cupLastZ4 (coboundaryChainZ2 mul φ) (x₀, (x₁, (x₂, tail))) =
        cupLastZ4 (fun t => coboundaryChainZ2 mul φ (x₀.1, t)) (x₁, (x₂, tail)) := rfl
    rw [hrhs]
    have hstep_g :
        (fun t => coboundaryChainZ2 mul φ (x₀.1, t)) =
          fun t : Chain G (m + 2) =>
            (φ t + φ (mul x₀.1 t.1, t.2)) +
              (coboundaryChainZ2 mul (fun s => φ (x₀.1, s)) t + φ (x₀.1, t.2)) := by
      funext ⟨g₁, r⟩
      rw [coboundaryChainZ2_step mul φ x₀.1 g₁ r]
      ring
    have hcup_add : ∀ {k : ℕ} (α β : Chain G (k + 1) → ZMod 2)
        (u : Chain (G × ZMod 4) (k + 2)),
        cupLastZ4 (fun t => α t + β t) u = cupLastZ4 α u + cupLastZ4 β u := by
      intro k
      induction k with
      | zero => intro α β ⟨u₀, ⟨u₁, _⟩⟩; dsimp [cupLastZ4]; ring
      | succ j ihk => intro α β ⟨u₀, urest⟩; dsimp [cupLastZ4]; exact ihk _ _ urest
    rw [hstep_g, hcup_add, hcup_add, hcup_add]
    dsimp only [cupLastZ4, mulProdZ4]
    ring

theorem shuffleChainZ4_cupLastZ4_eq {G : Type} (one : G) :
    ∀ {d : ℕ} (φ : Chain G (d + 1) → ZMod 2) (c : Chain G (d + 1)),
      shuffleChainZ4 one (cupLastZ4 φ) c = φ c := by
  have hzero0 : ∀ {k : ℕ} (ψ : Chain G (k + 1) → ZMod 2) (u : Chain G (k + 2)),
      cupLastZ4 ψ (liftChainZeroZ4 u) = 0 := by
    intro k
    induction k with
    | zero => intro ψ ⟨g₀, ⟨g₁, _⟩⟩; simp [liftChainZeroZ4, cupLastZ4]
    | succ j ihk => intro ψ ⟨g₀, urest⟩; exact ihk (fun t => ψ (g₀, t)) urest
  intro d
  induction d with
  | zero =>
    intro φ ⟨g₀, _⟩
    dsimp only [shuffleChainZ4, liftChainZeroZ4, cupLastZ4]
    simp
  | succ m ih =>
    intro φ ⟨g₀, ⟨g₁, rest⟩⟩
    dsimp only [shuffleChainZ4]
    have he0 : cupLastZ4 φ ((one, 1), liftChainZeroZ4 (g₀, (g₁, rest))) = 0 := by
      dsimp only [liftChainZeroZ4, cupLastZ4]
      exact hzero0 (fun t => φ (one, t)) (g₀, (g₁, rest))
    rw [he0, zero_add]
    exact ih (fun t => φ (g₀, t)) (g₁, rest)

/-- Infinite non-split `C₄`-Postnikov host group tower `C4TowerGroup 0 = Ẽ_{E⌣E} ≅ Q₈ × C₄`,
`C4TowerGroup (r+1) = C4TowerGroup r × ZMod 4` (order `16 · 4^(r+1)`). -/
@[reducible] def C4TowerGroup : ℕ → Type
  | 0 => TildeEEE
  | r + 1 => C4TowerGroup r × ZMod 4

def c4TowerMul : ∀ (r : ℕ), C4TowerGroup r → C4TowerGroup r → C4TowerGroup r
  | 0 => mulTildeEEE
  | r + 1 => mulProdZ4 (c4TowerMul r)

def c4TowerOne : ∀ (r : ℕ), C4TowerGroup r
  | 0 => oneTildeEEE
  | r + 1 => (c4TowerOne r, 0)

lemma c4TowerMul_one_left (r : ℕ) : ∀ x : C4TowerGroup r, c4TowerMul r (c4TowerOne r) x = x := by
  induction r with
  | zero =>
    rintro ⟨g, z⟩
    dsimp [c4TowerMul, c4TowerOne, mulTildeEEE, oneTildeEEE]
    have he0 : charE oneQ8xC2 = false := rfl
    rw [mulQ8xC2_one_left, he0, Bool.false_and, Bool.xor_false, Bool.false_xor]
  | succ r ih =>
    rintro ⟨g, a⟩
    exact Prod.ext (ih g) (zero_add a)

lemma c4TowerMul_one_right (r : ℕ) : ∀ x : C4TowerGroup r, c4TowerMul r x (c4TowerOne r) = x := by
  induction r with
  | zero =>
    rintro ⟨g, z⟩
    dsimp [c4TowerMul, c4TowerOne, mulTildeEEE, oneTildeEEE]
    have he0 : charE oneQ8xC2 = false := rfl
    rw [mulQ8xC2_one_right, he0, Bool.and_false, Bool.xor_false, Bool.xor_false]
  | succ r ih =>
    rintro ⟨g, a⟩
    exact Prod.ext (ih g) (add_zero a)

def c4TowerCocycle : ∀ (r : ℕ), Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2
  | 0, (a, (b, (c, (d, _)))) => b2z (c76TildeEEE a b c d)
  | r + 1, c => cupLastZ4 (d := 3 + r) (c4TowerCocycle r) c

def c4TowerHolonomyZ2 : ∀ (r : ℕ), (Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2) → ZMod 2
  | 0, φ =>
      ∑ idx : Fin 48,
        let q := c76Quad48 idx
        φ (liftEEE q.1, (liftEEE q.2.1, (liftEEE q.2.2.1, (liftEEE q.2.2.2, ()))))
  | r + 1, Φ => c4TowerHolonomyZ2 r (shuffleChainZ4 (d := (3 + r) + 1) (c4TowerOne r) Φ)

def c4TowerHolonomyBit (r : ℕ) (Φ : Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2) : Bool :=
  decide (c4TowerHolonomyZ2 r Φ = 1)

lemma c4TowerHolonomyZ2_add (r : ℕ)
    (Φ₁ Φ₂ : Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2) :
    c4TowerHolonomyZ2 r (fun c => Φ₁ c + Φ₂ c) =
      c4TowerHolonomyZ2 r Φ₁ + c4TowerHolonomyZ2 r Φ₂ := by
  induction r with
  | zero =>
    dsimp only [c4TowerHolonomyZ2]
    rw [← Finset.sum_add_distrib]
  | succ r ih =>
    dsimp only [c4TowerHolonomyZ2]
    have hsh : shuffleChainZ4 (d := (3 + r) + 1) (c4TowerOne r) (fun c => Φ₁ c + Φ₂ c) =
        fun u =>
          shuffleChainZ4 (d := (3 + r) + 1) (c4TowerOne r) Φ₁ u +
          shuffleChainZ4 (d := (3 + r) + 1) (c4TowerOne r) Φ₂ u := by
      funext u; exact shuffleChainZ4_add (c4TowerOne r) Φ₁ Φ₂ u
    exact (congrArg (c4TowerHolonomyZ2 r) hsh).trans (ih _ _)

/-- **Infinite Non-Split `C₄`-Postnikov `H^((3+r)+1)(Q₈ × (ℤ/4)^(r+1), 𝔽₂)` Tower (`∀ r : ℕ`):**
even when **every** `C₂` factor in Rung 4's Postnikov tower is replaced by a **non-split** central
extension `1 → C₂ → C₄ → C₂ → 1` (`C4TowerGroup r` of order `16 · 4^(r+1)`), at **every** degree
`d = (3 + r) + 1 ≥ 4` (`r = 0, 1, 2, ..., ∞`):
1. `c4TowerCocycle r` has identically vanishing `(((3+r)+1)+1)`-coboundary,
2. `c4TowerHolonomyZ2 r` vanishes on **every** `(3+r)`-cochain coboundary `δ Ψ`,
3. `c4TowerHolonomyZ2 r (c4TowerCocycle r) = 1`,
4. `c4TowerCocycle r` is **never** an `(3+r)`-cochain coboundary (`[C̃₇₆^(r)] ≠ 0`),
5. `c4TowerHolonomyBit r` is invariant under arbitrary `(3+r)`-cochain gauge shifts. -/
theorem infinite_nonsplit_c4_postnikov_tower (r : ℕ) :
    (∀ c : Chain (C4TowerGroup r) (((3 + r) + 1) + 1),
      coboundaryChainZ2 (c4TowerMul r) (c4TowerCocycle r) c = 0) ∧
    (∀ Ψ : Chain (C4TowerGroup r) (3 + r) → ZMod 2,
      c4TowerHolonomyZ2 r (coboundaryChainZ2 (c4TowerMul r) Ψ) = 0) ∧
    c4TowerHolonomyZ2 r (c4TowerCocycle r) = 1 ∧
    (¬ ∃ Ψ : Chain (C4TowerGroup r) (3 + r) → ZMod 2,
      ∀ c : Chain (C4TowerGroup r) ((3 + r) + 1),
        coboundaryChainZ2 (c4TowerMul r) Ψ c = c4TowerCocycle r c) ∧
    (∀ (Φ : Chain (C4TowerGroup r) ((3 + r) + 1) → ZMod 2)
       (Ψ : Chain (C4TowerGroup r) (3 + r) → ZMod 2),
      c4TowerHolonomyBit r (fun c => Φ c + coboundaryChainZ2 (c4TowerMul r) Ψ c) =
        c4TowerHolonomyBit r Φ) := by
  have hbase := tildeEEE_not_split_and_c76_survives
  have hcore :
      (∀ c : Chain (C4TowerGroup r) (((3 + r) + 1) + 1),
        coboundaryChainZ2 (c4TowerMul r) (c4TowerCocycle r) c = 0) ∧
      (∀ Ψ : Chain (C4TowerGroup r) (3 + r) → ZMod 2,
        c4TowerHolonomyZ2 r (coboundaryChainZ2 (c4TowerMul r) Ψ) = 0) ∧
      c4TowerHolonomyZ2 r (c4TowerCocycle r) = 1 := by
    induction r with
    | zero =>
      refine ⟨?_, ?_, ?_⟩
      · rintro ⟨a, ⟨b, ⟨c, ⟨d, ⟨f, _⟩⟩⟩⟩⟩
        dsimp only [coboundaryChainZ2, tailBoundary, c4TowerCocycle, c4TowerMul]
        have h5 := hbase.2.2.1 a b c d f
        have hb0 : b2z (coboundary5Bit mulTildeEEE c76TildeEEE a b c d f) = 0 := by
          rw [h5]; rfl
        unfold coboundary5Bit at hb0
        simp only [b2z_xor] at hb0
        linear_combination hb0
      · intro Ψ
        let ψBool : TildeEEE → TildeEEE → TildeEEE → Bool := fun g h k =>
          decide (Ψ (g, (h, (k, ()))) = 1)
        have hb2z_ψ : ∀ g h k, b2z (ψBool g h k) = Ψ (g, (h, (k, ()))) := by
          intro g h k
          dsimp [ψBool]
          rcases zmod2_cases (Ψ (g, (h, (k, ())))) with h0 | h1
          · rw [h0]; simp [b2z]
          · rw [h1]; simp [b2z]
        have heq_hol : c4TowerHolonomyZ2 0 (coboundaryChainZ2 mulTildeEEE Ψ) =
            cycle48TildeEEEZ2 (coboundary4Bit mulTildeEEE ψBool) := by
          dsimp only [c4TowerHolonomyZ2, cycle48TildeEEEZ2, cycle48HolonomyZ2]
          refine Finset.sum_congr rfl fun idx _ => ?_
          dsimp only [coboundaryChainZ2, tailBoundary, coboundary4Bit]
          simp only [b2z_xor, hb2z_ψ]
        dsimp only [c4TowerMul]
        rw [heq_hol]
        exact hbase.2.2.2.1 ψBool
      · exact hbase.2.2.2.2.1
    | succ m ih =>
      refine ⟨?_, ?_, ?_⟩
      · intro c
        dsimp only [c4TowerMul, c4TowerCocycle]
        rw [coboundaryChain_cupLastZ4_eq (d := 3 + m) (c4TowerMul m) (c4TowerCocycle m) c]
        have hzero_fn : coboundaryChainZ2 (c4TowerMul m) (c4TowerCocycle m) = fun _ => 0 := by
          funext u; exact ih.1 u
        rw [hzero_fn]
        have hcup0 : ∀ {k : ℕ} (u : Chain (C4TowerGroup m × ZMod 4) (k + 2)),
            cupLastZ4 (fun _ : Chain (C4TowerGroup m) (k + 1) => (0 : ZMod 2)) u = 0 := by
          intro k
          induction k with
          | zero => rintro ⟨u₀, ⟨u₁, _⟩⟩; simp [cupLastZ4]
          | succ j ihk => rintro ⟨u₀, urest⟩; exact ihk urest
        exact hcup0 c
      · intro Ψ
        dsimp only [c4TowerHolonomyZ2, c4TowerMul]
        have hsh_eq :
            shuffleChainZ4 (d := (3 + m) + 1) (c4TowerOne m)
              (coboundaryChainZ2 (mulProdZ4 (c4TowerMul m)) Ψ) =
              coboundaryChainZ2 (c4TowerMul m)
                (shuffleChainZ4 (d := 3 + m) (c4TowerOne m) Ψ) := by
          funext u
          exact shuffleChainZ4_coboundary_eq (c4TowerMul m) (c4TowerOne m)
            (c4TowerMul_one_left m) (c4TowerMul_one_right m) Ψ u
        rw [hsh_eq]
        exact ih.2.1 (shuffleChainZ4 (d := 3 + m) (c4TowerOne m) Ψ)
      · dsimp only [c4TowerHolonomyZ2, c4TowerCocycle]
        have hsh_cup :
            shuffleChainZ4 (d := (3 + m) + 1) (c4TowerOne m)
              (cupLastZ4 (d := 3 + m) (c4TowerCocycle m)) = c4TowerCocycle m := by
          funext u
          exact shuffleChainZ4_cupLastZ4_eq (c4TowerOne m) (c4TowerCocycle m) u
        rw [hsh_cup]
        exact ih.2.2
  refine ⟨hcore.1, hcore.2.1, hcore.2.2, ?_, ?_⟩
  · rintro ⟨Ψ, hΨ⟩
    have hfn : coboundaryChainZ2 (c4TowerMul r) Ψ = c4TowerCocycle r := by
      funext c; exact hΨ c
    have h0 := hcore.2.1 Ψ
    rw [hfn, hcore.2.2] at h0
    exact one_ne_zero h0
  · intro Φ Ψ
    unfold c4TowerHolonomyBit
    rw [c4TowerHolonomyZ2_add, hcore.2.1 Ψ, add_zero]

end NonSplitCentralPostnikovPullbacks

end Lane1.Rung5

#print axioms Lane1.Rung5.phaseProj_partialTrace_eq_iff_constantFiber
#print axioms Lane1.Rung5.codim2_k_site_blind_iff_dual_distance
#print axioms Lane1.Rung5.codim2_weight_sum_le_two_mul
#print axioms Lane1.Rung5.griesmer_k_site_blind_threshold_iff
#print axioms Lane1.Rung5.griesmerProj_y0zk_trace_and_not_stabiliser
#print axioms Lane1.Rung5.crossedModule_equivariant_and_peiffer
#print axioms Lane1.Rung5.crossedModule_postnikov_defect_eq
#print axioms Lane1.Rung5.crossedModule_transgression_trivializes_and_braids_w
#print axioms Lane1.Rung5.crossedModule_split_vs_postnikov_dichotomy
#print axioms Lane1.Rung5.extraspecial_assoc_and_symplectic_comm
#print axioms Lane1.Rung5.arfInvariantPlus_eq_zero
#print axioms Lane1.Rung5.arfInvariantMinus_eq_one
#print axioms Lane1.Rung5.card_sq_eq_one_extraspecialPlus
#print axioms Lane1.Rung5.card_sq_eq_one_extraspecialMinus
#print axioms Lane1.Rung5.extraspecialPlus_c76_nontrivial_of_ge_two
#print axioms Lane1.Rung5.tildeEXY_kills_c76_zero_axioms
#print axioms Lane1.Rung5.tildeEXY_not_split
#print axioms Lane1.Rung5.tildeEEE_not_split_and_c76_survives
#print axioms Lane1.Rung5.infinite_nonsplit_c4_postnikov_tower
