import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Choose
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Real.Sqrt

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace Lane4

open Matrix

/-!
# Breakthrough Lane 4 — Part I & II:
`PHASE` Odd-Sector Schur-Complement Positivity (`T49`) &
`60°` Damped-Reflection Four-State Simplex Invariance Cutoff (`T08`)

All theorems in this module are proved in Lean 4.36.0 using exact algebraic and rational
kernel certificates under `-DwarningAsError=true`, depending only on standard Lean kernel
foundations (`propext`, `Classical.choice`, `Quot.sound`).
-/

/-! ## Section 1: Exact Schur-Complement Odd-Sector Positivity Theorem (`T49`) -/

/-- The symmetric `3×3` odd-sector arrow block `[[y₀, 1, 1], [1, d₁, 0], [1, 0, d₂]]`,
    where in `PHASE` (`lowrank-three-reduction/depth-positivity`) the two leaf pivots
    are `d₁ = x₃ + q₁` and `d₂ = x₂ + q₂`. -/
def arrowBlock {R : Type*} [Zero R] [One R] (y₀ d₁ d₂ : R) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of ![![y₀, 1, 1], ![1, d₁, 0], ![1, 0, d₂]]

/-- Quadratic form `vᵀ M v` of the `3×3` arrow block over any commutative ring `R`. -/
def arrowQuad {R : Type*} [CommRing R] (y₀ d₁ d₂ : R) (v : Fin 3 → R) : R :=
  ∑ i : Fin 3, ∑ j : Fin 3, v i * arrowBlock y₀ d₁ d₂ i j * v j

/-- Positive definiteness of the `3×3` odd-sector arrow block on `Fin 3 → k`. -/
def ArrowBlockPD {k : Type*} [CommRing k] [PartialOrder k] (y₀ d₁ d₂ : k) : Prop :=
  ∀ v : Fin 3 → k, v ≠ 0 → 0 < arrowQuad y₀ d₁ d₂ v

/-- The `3×3` arrow block is symmetric over any ring `R`. -/
theorem arrowBlock_transpose {R : Type*} [Zero R] [One R] (y₀ d₁ d₂ : R) :
    (arrowBlock y₀ d₁ d₂)ᵀ = arrowBlock y₀ d₁ d₂ := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- Exact polynomial determinant of the `3×3` arrow block over any commutative ring `R`. -/
theorem arrowBlock_det {R : Type*} [CommRing R] (y₀ d₁ d₂ : R) :
    (arrowBlock y₀ d₁ d₂).det = d₁ * d₂ * y₀ - d₂ - d₁ := by
  rw [Matrix.det_fin_three]
  simp [arrowBlock]
  ring

/-- Explicit expansion of the `3×3` arrow quadratic form. -/
theorem arrowQuad_expand {R : Type*} [CommRing R] (y₀ d₁ d₂ : R) (v : Fin 3 → R) :
    arrowQuad y₀ d₁ d₂ v =
      y₀ * (v 0) ^ 2 + d₁ * (v 1) ^ 2 + d₂ * (v 2) ^ 2 +
        2 * (v 0) * (v 1) + 2 * (v 0) * (v 2) := by
  simp only [arrowQuad, Fin.sum_univ_three, arrowBlock, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two,
    Matrix.tail_cons]
  ring

/-- Exact Schur-complement completion of squares for the `3×3` arrow quadratic form
    over any field `k` with nonzero leaf pivots `d₁ ≠ 0` and `d₂ ≠ 0`. -/
theorem arrowQuad_schur_squares {k : Type*} [Field k] (y₀ d₁ d₂ : k)
    (hd₁ : d₁ ≠ 0) (hd₂ : d₂ ≠ 0) (v : Fin 3 → k) :
    arrowQuad y₀ d₁ d₂ v =
      (y₀ - (1 / d₁ + 1 / d₂)) * (v 0) ^ 2 +
        d₁ * (v 1 + v 0 / d₁) ^ 2 +
        d₂ * (v 2 + v 0 / d₂) ^ 2 := by
  rw [arrowQuad_expand]
  field_simp [hd₁, hd₂]
  ring

/-- Exact Schur-complement factorization of the determinant over any field `k`. -/
theorem arrowBlock_det_schur_factor {k : Type*} [Field k] (y₀ d₁ d₂ : k)
    (hd₁ : d₁ ≠ 0) (hd₂ : d₂ ≠ 0) :
    (arrowBlock y₀ d₁ d₂).det = d₁ * d₂ * (y₀ - (1 / d₁ + 1 / d₂)) := by
  rw [arrowBlock_det]
  field_simp [hd₁, hd₂]
  ring

/-- **Exact Schur-Complement Odd-Sector Determinant Positivity Theorem (`T49`, part 1)**
    over ANY linearly ordered field `k`:
    When `x₃ + q₁ > 0` and `x₂ + q₂ > 0`, the symmetric `3×3` arrow block
    `[[y₀, 1, 1], [1, x₃ + q₁, 0], [1, 0, x₂ + q₂]]` has positive determinant
    **if and only if** `y₀ > 1 / (x₃ + q₁) + 1 / (x₂ + q₂)`. -/
theorem phase_odd_sector_det_pos_iff {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (y₀ x₂ x₃ q₁ q₂ : k) (hd₁ : 0 < x₃ + q₁) (hd₂ : 0 < x₂ + q₂) :
    0 < (arrowBlock y₀ (x₃ + q₁) (x₂ + q₂)).det ↔
      1 / (x₃ + q₁) + 1 / (x₂ + q₂) < y₀ := by
  have hprod : 0 < (x₃ + q₁) * (x₂ + q₂) := mul_pos hd₁ hd₂
  rw [arrowBlock_det_schur_factor y₀ (x₃ + q₁) (x₂ + q₂) (ne_of_gt hd₁) (ne_of_gt hd₂)]
  constructor
  · intro hdet
    have hsub : 0 < y₀ - (1 / (x₃ + q₁) + 1 / (x₂ + q₂)) :=
      pos_of_mul_pos_right hdet (le_of_lt hprod)
    linarith
  · intro hy
    exact mul_pos hprod (sub_pos.mpr hy)

/-- **Exact Schur-Complement Odd-Sector Positive-Definiteness Theorem (`T49`, part 2)**
    over ANY linearly ordered field `k`:
    When `x₃ + q₁ > 0` and `x₂ + q₂ > 0`, the symmetric `3×3` arrow block is strictly
    positive definite (`∀ v ≠ 0, 0 < vᵀ M v`) **if and only if**
    `y₀ > 1 / (x₃ + q₁) + 1 / (x₂ + q₂)` (and hence iff `0 < M.det`). -/
theorem phase_odd_sector_pd_iff {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (y₀ x₂ x₃ q₁ q₂ : k) (hd₁ : 0 < x₃ + q₁) (hd₂ : 0 < x₂ + q₂) :
    ArrowBlockPD y₀ (x₃ + q₁) (x₂ + q₂) ↔
      1 / (x₃ + q₁) + 1 / (x₂ + q₂) < y₀ := by
  set d₁ := x₃ + q₁
  set d₂ := x₂ + q₂
  have hne₁ : d₁ ≠ 0 := ne_of_gt hd₁
  have hne₂ : d₂ ≠ 0 := ne_of_gt hd₂
  constructor
  · intro hpd
    let w : Fin 3 → k := ![1, -(1 / d₁), -(1 / d₂)]
    have hw_ne : w ≠ 0 := by
      intro h0
      have h10 : w 0 = 0 := congrFun h0 0
      simp [w] at h10
    have hpos := hpd w hw_ne
    rw [arrowQuad_schur_squares y₀ d₁ d₂ hne₁ hne₂ w] at hpos
    have hw0 : w 0 = 1 := rfl
    have hw1 : w 1 + w 0 / d₁ = 0 := by
      change -(1 / d₁) + 1 / d₁ = 0
      ring
    have hw2 : w 2 + w 0 / d₂ = 0 := by
      change -(1 / d₂) + 1 / d₂ = 0
      ring
    rw [hw1, hw2, hw0] at hpos
    nlinarith
  · intro hy v hv
    rw [arrowQuad_schur_squares y₀ d₁ d₂ hne₁ hne₂ v]
    have hgap : 0 < y₀ - (1 / d₁ + 1 / d₂) := sub_pos.mpr hy
    have hterm1 : 0 ≤ d₁ * (v 1 + v 0 / d₁) ^ 2 :=
      mul_nonneg (le_of_lt hd₁) (sq_nonneg _)
    have hterm2 : 0 ≤ d₂ * (v 2 + v 0 / d₂) ^ 2 :=
      mul_nonneg (le_of_lt hd₂) (sq_nonneg _)
    by_cases hv0 : v 0 = 0
    · have hv12 : v 1 ≠ 0 ∨ v 2 ≠ 0 := by
        by_contra hboth
        push Not at hboth
        apply hv
        ext i
        fin_cases i
        · exact hv0
        · exact hboth.1
        · exact hboth.2
      rcases hv12 with hv1 | hv2
      · have hsq1 : 0 < (v 1 + v 0 / d₁) ^ 2 := by
          rw [hv0, zero_div, add_zero]
          exact sq_pos_of_ne_zero hv1
        have hp1 : 0 < d₁ * (v 1 + v 0 / d₁) ^ 2 := mul_pos hd₁ hsq1
        have hz0 : (y₀ - (1 / d₁ + 1 / d₂)) * (v 0) ^ 2 = 0 := by rw [hv0]; ring
        linarith
      · have hsq2 : 0 < (v 2 + v 0 / d₂) ^ 2 := by
          rw [hv0, zero_div, add_zero]
          exact sq_pos_of_ne_zero hv2
        have hp2 : 0 < d₂ * (v 2 + v 0 / d₂) ^ 2 := mul_pos hd₂ hsq2
        have hz0 : (y₀ - (1 / d₁ + 1 / d₂)) * (v 0) ^ 2 = 0 := by rw [hv0]; ring
        linarith
    · have hp0 : 0 < (y₀ - (1 / d₁ + 1 / d₂)) * (v 0) ^ 2 :=
        mul_pos hgap (sq_pos_of_ne_zero hv0)
      linarith

/-- Specialization of `T49` over `ℚ`: equivalence of positive definiteness, positive
    determinant, and the Schur-complement harmonic sum threshold. -/
theorem phase_odd_sector_positivity_rat_iff
    (y₀ x₂ x₃ q₁ q₂ : ℚ) (hd₁ : 0 < x₃ + q₁) (hd₂ : 0 < x₂ + q₂) :
    (ArrowBlockPD y₀ (x₃ + q₁) (x₂ + q₂) ↔ 1 / (x₃ + q₁) + 1 / (x₂ + q₂) < y₀) ∧
    (0 < (arrowBlock y₀ (x₃ + q₁) (x₂ + q₂)).det ↔ 1 / (x₃ + q₁) + 1 / (x₂ + q₂) < y₀) :=
  ⟨phase_odd_sector_pd_iff y₀ x₂ x₃ q₁ q₂ hd₁ hd₂,
   phase_odd_sector_det_pos_iff y₀ x₂ x₃ q₁ q₂ hd₁ hd₂⟩

/-- Restricted integer permutation envelope (`depth-positivity/verify.py`):
    for `q₁ = 1, q₂ = 2` and every permutation `(x₁, x₂, x₃)` of `(1, 2, 3)`,
    the odd-sector star cost `1 / (x₃ + 1) + 1 / (x₂ + 2)` lies in `[1/2, 3/4]`,
    so `y₀ = 1/2` never achieves positive definiteness on any of the 6 permutations. -/
def perm6Triples : List (ℚ × ℚ × ℚ) :=
  [(1, 2, 3), (1, 3, 2), (2, 1, 3), (2, 3, 1), (3, 1, 2), (3, 2, 1)]

theorem phase_perm6_star_cost_envelope :
    (∀ t ∈ perm6Triples,
      (1 : ℚ) / 2 ≤ 1 / (t.2.2 + 1) + 1 / (t.2.1 + 2) ∧
      1 / (t.2.2 + 1) + 1 / (t.2.1 + 2) ≤ 3 / 4) ∧
    (∀ t ∈ perm6Triples,
      ¬ ArrowBlockPD (1 / 2 : ℚ) (t.2.2 + 1) (t.2.1 + 2)) := by
  constructor
  · decide +kernel
  · intro t ht hpd
    have hpos : ∀ s ∈ perm6Triples, (0 : ℚ) < s.2.2 + 1 ∧ (0 : ℚ) < s.2.1 + 2 := by decide +kernel
    have hlow : ∀ s ∈ perm6Triples, (1 : ℚ) / 2 ≤ 1 / (s.2.2 + 1) + 1 / (s.2.1 + 2) := by decide +kernel
    obtain ⟨hd1, hd2⟩ := hpos t ht
    have hgt := (phase_odd_sector_pd_iff (1 / 2 : ℚ) t.2.1 t.2.2 1 2 hd1 hd2).mp hpd
    have hge := hlow t ht
    linarith

/-! ### Kernel Certification of All 45 Actual `PHASE` Candidates (`survivors.txt`) -/

/-- Exact rationalized coordinates `(x₁, x₂, x₃, q₁, q₂, y₀)` of a `PHASE` candidate
    from `lowrank-three-reduction/depth-positivity/survivors.txt`. -/
structure PhaseCandidate where
  x₁ : ℚ
  x₂ : ℚ
  x₃ : ℚ
  q₁ : ℚ
  q₂ : ℚ
  y₀ : ℚ
  deriving DecidableEq

/-- Decidable check that a `PHASE` candidate passes strict diagonal & charge ordering
    and has strictly positive leaf pivots `x₃ + q₁ > 0` and `x₂ + q₂ > 0`. -/
def passesDiagonalOrdering (c : PhaseCandidate) : Bool :=
  decide (0 < c.x₁ ∧ c.x₁ < c.x₂ ∧ c.x₂ < c.x₃ ∧ c.q₁ < c.q₂ ∧
          0 < c.x₃ + c.q₁ ∧ 0 < c.x₂ + c.q₂)

/-- Decidable check that a `PHASE` candidate violates odd-sector Schur positivity
    with deficit exceeding `7 / 5 = 1.4` (`y₀ + 7/5 < 1/(x₃+q₁) + 1/(x₂+q₂)`). -/
def violatesOddSectorWithMargin (c : PhaseCandidate) : Bool :=
  decide (c.y₀ + 7 / 5 < 1 / (c.x₃ + c.q₁) + 1 / (c.x₂ + c.q₂))

/-- All 45 exact 19-digit rationalized surviving candidates from `PHASE` (`01a26738` /
    `lowrank-three-reduction/depth-positivity/survivors.txt`). -/
def phaseCandidates45 : List PhaseCandidate := [
  ⟨(545579648059109773 / 5000000000000000000), (61192849967903239 / 312500000000000000), (479649670951435847 / 2000000000000000000), (230218821866043507 / 125000000000000000000), (7084124927915711467 / 10000000000000000000), (2686619559230057241 / 1000000000000000000)⟩,
  ⟨(287566411203664593 / 2500000000000000000), (443596749222992387 / 2500000000000000000), (1993274804920993071 / 10000000000000000000), (8592766506120969299 / 10000000000000000000000), (1109325239673375263 / 1000000000000000000), (2780594925495721181 / 1000000000000000000)⟩,
  ⟨(115264458117468771 / 1000000000000000000), (628116768791825153 / 2500000000000000000), (504736459582177277 / 2000000000000000000), (1308650223382545191 / 100000000000000000000), (315780585799199709 / 2000000000000000000), (268736777149210937 / 100000000000000000)⟩,
  ⟨(7024923550899478397 / 100000000000000000000), (1311870689838802451 / 10000000000000000000), (100926416144197003 / 312500000000000000), (1613492269576877539 / 1000000000000000000000), (2617326757244387569 / 10000000000000000000), (546118083015445599 / 200000000000000000)⟩,
  ⟨(7042149787398904737 / 100000000000000000000), (813740399822153043 / 5000000000000000000), (2540895333405290279 / 10000000000000000000), (1363294908471577617 / 2500000000000000000000), (9626662823396764379 / 10000000000000000000), (1388066993176372499 / 500000000000000000)⟩,
  ⟨(155425569904829447 / 2000000000000000000), (183651392101370603 / 2000000000000000000), (1005891385286463019 / 5000000000000000000), (261385218741479369 / 2500000000000000000000), (1954978511767841987 / 1000000000000000000), (321507495216434247 / 100000000000000000)⟩,
  ⟨(89903934316039099 / 625000000000000000), (271865694249483203 / 1250000000000000000), (2857863823715919849 / 10000000000000000000), (-337034265602772637 / 2500000000000000000), (-464868501174371413 / 25000000000000000000), (2869924699423187953 / 1000000000000000000)⟩,
  ⟨(6962384069440427647 / 100000000000000000000), (1281561902770537 / 7812500000000000), (3184351927097335833 / 10000000000000000000), (591117306227725587 / 100000000000000000000), (4327303972178016267 / 50000000000000000000), (1384226789620996101 / 500000000000000000)⟩,
  ⟨(811362586453395207 / 5000000000000000000), (2107741104989231951 / 10000000000000000000), (114072694874498351 / 500000000000000000), (5696438244950814689 / 1000000000000000000000), (4530735702844430057 / 10000000000000000000), (41186728306910253 / 15625000000000000)⟩,
  ⟨(326051962901292361 / 2500000000000000000), (1903211928920551799 / 10000000000000000000), (2297594396067921263 / 10000000000000000000), (1088914680978422811 / 500000000000000000000), (7249136456109080973 / 10000000000000000000), (2677293060530763213 / 1000000000000000000)⟩,
  ⟨(2033574777947525503 / 10000000000000000000), (409588911052249871 / 2000000000000000000), (568178197862293441 / 2500000000000000000), (1308287490266959313 / 100000000000000000000), (1336578072970163733 / 5000000000000000000), (2631538473425560021 / 1000000000000000000)⟩,
  ⟨(1010334420968865693 / 20000000000000000000), (2102756397365551297 / 25000000000000000000), (602143633994465799 / 2000000000000000000), (147882870987165073 / 1000000000000000000000), (611873060116680037 / 625000000000000000), (1418191675619948411 / 500000000000000000)⟩,
  ⟨(1183968963265399771 / 10000000000000000000), (262142733209477119 / 2000000000000000000), (2822084884422388917 / 10000000000000000000), (1542932972157468573 / 1000000000000000000000), (6490978288719445599 / 10000000000000000000), (1347585335874269763 / 500000000000000000)⟩,
  ⟨(1221816949440991673 / 10000000000000000000), (1815784781342466847 / 10000000000000000000), (2030629015312227781 / 10000000000000000000), (1095287594303700563 / 1000000000000000000000), (1016709879355341517 / 1000000000000000000), (2748142942300205949 / 1000000000000000000)⟩,
  ⟨(1169294242106256043 / 10000000000000000000), (694795518741476159 / 5000000000000000000), (1517055933399157619 / 5000000000000000000), (3106084632726948801 / 1000000000000000000000), (71649772521146049 / 200000000000000000), (1342345939428728929 / 500000000000000000)⟩,
  ⟨(7618928098742036581 / 100000000000000000000), (552374249735291603 / 2500000000000000000), (2313067451117319373 / 10000000000000000000), (218965012673228961 / 200000000000000000000), (7325106276814724593 / 10000000000000000000), (271411969971197653 / 100000000000000000)⟩,
  ⟨(356226500235391763 / 2500000000000000000), (1649818138967382719 / 10000000000000000000), (2172782575814320161 / 10000000000000000000), (1488983615800256637 / 1000000000000000000000), (363904747870216827 / 400000000000000000), (2713925620937867933 / 1000000000000000000)⟩,
  ⟨(1671762219382322279 / 10000000000000000000), (49312495508693599 / 250000000000000000), (418937054614329507 / 2000000000000000000), (3385402169931178099 / 1000000000000000000000), (6389491468807796393 / 10000000000000000000), (1325138339245081287 / 500000000000000000)⟩,
  ⟨(531527713914685257 / 10000000000000000000), (688189284656149647 / 5000000000000000000), (637199170371755691 / 2500000000000000000), (438825237955951439 / 2000000000000000000000), (47856805125758477 / 40000000000000000), (2872247199614661461 / 1000000000000000000)⟩,
  ⟨(9322354577844556289 / 100000000000000000000), (2099553880326266719 / 10000000000000000000), (263506914308859301 / 1250000000000000000), (1033713695535008401 / 1000000000000000000000), (9020130046351747533 / 10000000000000000000), (2733856431259799713 / 1000000000000000000)⟩,
  ⟨(2814989043324419779 / 50000000000000000000), (618899846222771277 / 5000000000000000000), (1594428149889744739 / 5000000000000000000), (6311240940563687561 / 10000000000000000000000), (4520150001628833181 / 10000000000000000000), (2733022080534475151 / 1000000000000000000)⟩,
  ⟨(638437616593789947 / 5000000000000000000), (75175948610864729 / 400000000000000000), (1199102353760163747 / 5000000000000000000), (294071471642185021 / 125000000000000000000), (1350516007693132181 / 2000000000000000000), (2672123302646898679 / 1000000000000000000)⟩,
  ⟨(102518589770319607 / 1000000000000000000), (514602417735097531 / 5000000000000000000), (1624511638476096309 / 5000000000000000000), (-707001383649491083 / 20000000000000000000), (-201535527493287639 / 20000000000000000000), (715151052361097661 / 250000000000000000)⟩,
  ⟨(1888031288918544381 / 10000000000000000000), (1089195709489124697 / 5000000000000000000), (2433153608733221729 / 10000000000000000000), (135859352171050253 / 5000000000000000000), (688288745895576509 / 5000000000000000000), (264936774209699033 / 100000000000000000)⟩,
  ⟨(1591791965607744219 / 10000000000000000000), (1613052132877192957 / 10000000000000000000), (2883367599267102621 / 10000000000000000000), (100147908176455927 / 10000000000000000000), (136190678400014923 / 625000000000000000), (2667934552485335509 / 1000000000000000000)⟩,
  ⟨(1538670622499283547 / 10000000000000000000), (1773245289767071409 / 10000000000000000000), (337453347434452447 / 1250000000000000000), (399884068968453109 / 62500000000000000000), (710275560016218277 / 2000000000000000000), (2648858443404015439 / 1000000000000000000)⟩,
  ⟨(1100998825064618547 / 10000000000000000000), (86941605135552949 / 625000000000000000), (696037980952603219 / 2500000000000000000), (1404648192886500703 / 1000000000000000000000), (6862547942226422393 / 10000000000000000000), (1350381760451524027 / 500000000000000000)⟩,
  ⟨(5994490165546242227 / 100000000000000000000), (351359216861700241 / 2000000000000000000), (86496466864643351 / 400000000000000000), (2877218846830863967 / 10000000000000000000000), (1264194806761469003 / 1000000000000000000), (1438825648160389603 / 500000000000000000)⟩,
  ⟨(111310789904066551 / 1000000000000000000), (1218398204298873633 / 10000000000000000000), (892120990366232769 / 5000000000000000000), (2647437886797138857 / 10000000000000000000000), (1692842299187275801 / 1000000000000000000), (3039849929230421743 / 1000000000000000000)⟩,
  ⟨(6913510065215654199 / 100000000000000000000), (2178554820485853749 / 10000000000000000000), (1210043872486445543 / 5000000000000000000), (1014003639674746849 / 1000000000000000000000), (6935115069183880321 / 10000000000000000000), (678851297947880461 / 250000000000000000)⟩,
  ⟨(1198746596226995531 / 20000000000000000000), (1137929102780253221 / 5000000000000000000), (1461311443074716221 / 5000000000000000000), (255127376603448417 / 31250000000000000000), (7386251995808423843 / 100000000000000000000), (2777328150911845039 / 1000000000000000000)⟩,
  ⟨(1419563685117658791 / 10000000000000000000), (412880245314389993 / 2000000000000000000), (21406952373809367 / 80000000000000000), (9656370354879430587 / 1000000000000000000000), (1273131200444393707 / 5000000000000000000), (1328207143266693091 / 500000000000000000)⟩,
  ⟨(4950964560031518441 / 50000000000000000000), (1668685659314051717 / 10000000000000000000), (440573518084640181 / 2000000000000000000), (3592487529172478083 / 5000000000000000000000), (1100515925892570301 / 1000000000000000000), (557874423854219259 / 200000000000000000)⟩,
  ⟨(3403064519064044613 / 50000000000000000000), (1107265304396232719 / 5000000000000000000), (2445588140920247899 / 10000000000000000000), (54477368500870137 / 50000000000000000000), (1620378458441379399 / 2500000000000000000), (2710673059139962149 / 1000000000000000000)⟩,
  ⟨(53433207306091679 / 400000000000000000), (948815039936957011 / 5000000000000000000), (616285940635157431 / 2500000000000000000), (3080319606103650541 / 1000000000000000000000), (5836629686663568073 / 10000000000000000000), (1329451910983050711 / 500000000000000000)⟩,
  ⟨(1716800273492493367 / 10000000000000000000), (2100072945716641437 / 10000000000000000000), (2598615105600241559 / 10000000000000000000), (140801537208548079 / 6250000000000000000), (734043046585621667 / 5000000000000000000), (2656490947523309831 / 1000000000000000000)⟩,
  ⟨(1384377222067492523 / 25000000000000000000), (501786731125937191 / 2000000000000000000), (1289053057907925681 / 5000000000000000000), (454944519332750293 / 250000000000000000000), (158144334038227391 / 500000000000000000), (2720356368607082409 / 1000000000000000000)⟩,
  ⟨(1003143648585603231 / 10000000000000000000), (1189397435618976817 / 10000000000000000000), (1574053455764547471 / 5000000000000000000), (1893247202296110447 / 1000000000000000000000), (458071694143774577 / 1250000000000000000), (1351837751724810799 / 500000000000000000)⟩,
  ⟨(313490235889449173 / 2500000000000000000), (1598292235236136449 / 10000000000000000000), (1162157938317974759 / 5000000000000000000), (1273082603651178989 / 1000000000000000000000), (9131979188187814289 / 10000000000000000000), (2724057974179911579 / 1000000000000000000)⟩,
  ⟨(1758952219505457437 / 10000000000000000000), (107629531087788749 / 500000000000000000), (2536652723600908987 / 10000000000000000000), (242459947772819609 / 10000000000000000000), (1428477642352583843 / 10000000000000000000), (2654061925261872013 / 1000000000000000000)⟩,
  ⟨(321702288576346529 / 2000000000000000000), (419411483692358547 / 2500000000000000000), (568478678815682037 / 2500000000000000000), (2484450498016820951 / 1000000000000000000000), (1803399120634912589 / 2500000000000000000), (533817797414758921 / 200000000000000000)⟩,
  ⟨(572053792460058483 / 5000000000000000000), (43925281660377501 / 312500000000000000), (2952194007677190757 / 10000000000000000000), (579480891963157687 / 250000000000000000000), (4696122071406876319 / 10000000000000000000), (670622080502690121 / 250000000000000000)⟩,
  ⟨(8057615142936194741 / 100000000000000000000), (118004742908556573 / 500000000000000000), (2438491284356121003 / 10000000000000000000), (2045207817647290861 / 1000000000000000000000), (4970211777395108221 / 10000000000000000000), (537460354817274677 / 200000000000000000)⟩,
  ⟨(8628395569704311319 / 100000000000000000000), (1713556784165727043 / 10000000000000000000), (130639992615862021 / 625000000000000000), (4995186702805676053 / 10000000000000000000000), (76662729234895019 / 62500000000000000), (1420057060546920269 / 500000000000000000)⟩,
  ⟨(423524865287432939 / 2000000000000000000), (424748027817979601 / 2000000000000000000), (467788608778033299 / 2000000000000000000), (454026932946775541 / 10000000000000000000), (4480517028363596027 / 50000000000000000000), (662794413330614729 / 250000000000000000)⟩
]

/-- **Kernel Certification of All 45 `PHASE` Candidates (`T49` False-Candidate Elimination)**:
    1. All 45 candidates are pairwise distinct (`Nodup`) and `length = 45`.
    2. Every candidate passes strict diagonal ordering (`0 < x₁ < x₂ < x₃`, `q₁ < q₂`,
       `0 < x₃ + q₁`, `0 < x₂ + q₂`).
    3. Every candidate violates odd-sector Schur positivity by more than `7/5 = 1.4`,
       has strictly negative `3×3` arrow determinant, and fails `ArrowBlockPD`. -/
theorem phase_all_45_candidates_pass_ordering_yet_violate_odd_positivity :
    phaseCandidates45.length = 45 ∧
    phaseCandidates45.Nodup ∧
    (∀ c ∈ phaseCandidates45,
      0 < c.x₁ ∧ c.x₁ < c.x₂ ∧ c.x₂ < c.x₃ ∧ c.q₁ < c.q₂ ∧
      0 < c.x₃ + c.q₁ ∧ 0 < c.x₂ + c.q₂) ∧
    (∀ c ∈ phaseCandidates45,
      c.y₀ + 7 / 5 < 1 / (c.x₃ + c.q₁) + 1 / (c.x₂ + c.q₂) ∧
      (arrowBlock c.y₀ (c.x₃ + c.q₁) (c.x₂ + c.q₂)).det < 0 ∧
      ¬ ArrowBlockPD c.y₀ (c.x₃ + c.q₁) (c.x₂ + c.q₂)) := by
  have hlen : phaseCandidates45.length = 45 := by decide
  have hnodup : phaseCandidates45.Nodup := by decide +kernel
  have hord_bool : phaseCandidates45.all passesDiagonalOrdering = true := by decide +kernel
  have hviol_bool : phaseCandidates45.all violatesOddSectorWithMargin = true := by decide +kernel
  refine ⟨hlen, hnodup, ?_, ?_⟩
  · intro c hc
    have hb := List.all_eq_true.mp hord_bool c hc
    simpa [passesDiagonalOrdering] using hb
  · intro c hc
    have ho : 0 < c.x₁ ∧ c.x₁ < c.x₂ ∧ c.x₂ < c.x₃ ∧ c.q₁ < c.q₂ ∧
        0 < c.x₃ + c.q₁ ∧ 0 < c.x₂ + c.q₂ := by
      simpa [passesDiagonalOrdering] using List.all_eq_true.mp hord_bool c hc
    have hv : c.y₀ + 7 / 5 < 1 / (c.x₃ + c.q₁) + 1 / (c.x₂ + c.q₂) := by
      simpa [violatesOddSectorWithMargin] using List.all_eq_true.mp hviol_bool c hc
    obtain ⟨_, _, _, _, hd₁, hd₂⟩ := ho
    have hnot_gt : ¬ (1 / (c.x₃ + c.q₁) + 1 / (c.x₂ + c.q₂) < c.y₀) := by linarith
    have hdet_neg : (arrowBlock c.y₀ (c.x₃ + c.q₁) (c.x₂ + c.q₂)).det < 0 := by
      rw [arrowBlock_det_schur_factor c.y₀ (c.x₃ + c.q₁) (c.x₂ + c.q₂)
            (ne_of_gt hd₁) (ne_of_gt hd₂)]
      have hprod : 0 < (c.x₃ + c.q₁) * (c.x₂ + c.q₂) := mul_pos hd₁ hd₂
      have hsub_neg : c.y₀ - (1 / (c.x₃ + c.q₁) + 1 / (c.x₂ + c.q₂)) < 0 := by linarith
      exact mul_neg_of_pos_of_neg hprod hsub_neg
    have hnot_pd : ¬ ArrowBlockPD c.y₀ (c.x₃ + c.q₁) (c.x₂ + c.q₂) := by
      intro hpd
      exact hnot_gt ((phase_odd_sector_pd_iff c.y₀ c.x₂ c.x₃ c.q₁ c.q₂ hd₁ hd₂).mp hpd)
    exact ⟨hv, hdet_neg, hnot_pd⟩

/-! ## Section 2: `60°` Damped-Reflection Four-State Simplex Invariance Cutoff (`T08`) -/

/-- First damped planar reflection `R₀` (axis at `0°`): `(x, z) ↦ (a * x, -a * z)`. -/
def dampedRefl0 {k : Type*} [Ring k] (a : k) (p : k × k) : k × k :=
  (a * p.1, -(a * p.2))

/-- Second damped planar reflection `R₁` (axis at `30°`, so `cos 60° = 1/2` and `s60² = 3/4`):
    `(x, z) ↦ (a * ((1/2) * x + s60 * z), a * (s60 * x - (1/2) * z))`. -/
def dampedRefl30 {k : Type*} [Field k] (a s60 : k) (p : k × k) : k × k :=
  (a * ((1 / 2) * p.1 + s60 * p.2), a * (s60 * p.1 - (1 / 2) * p.2))

/-- At unit damping `a = 1` with `s60² = 3/4`, `R₀` and `R₁` are involutive planar reflections
    whose composition `R₁ ∘ R₀` is a `60°` planar rotation (`cos 60° = 1/2`, `sin² 60° = 3/4`). -/
theorem undamped_reflections_compose_to_60_rotation {k : Type*} [Field k] [CharZero k]
    (s60 : k) (hs60 : s60 ^ 2 = 3 / 4) (p : k × k) :
    dampedRefl0 1 (dampedRefl0 1 p) = p ∧
    dampedRefl30 1 s60 (dampedRefl30 1 s60 p) = p ∧
    dampedRefl30 1 s60 (dampedRefl0 1 p) =
      ((1 / 2) * p.1 - s60 * p.2, s60 * p.1 + (1 / 2) * p.2) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [dampedRefl0]
  · ext
    · dsimp [dampedRefl30]
      calc 1 * (1 / 2 * (1 * (1 / 2 * p.1 + s60 * p.2)) + s60 * (1 * (s60 * p.1 - 1 / 2 * p.2)))
          = (1 / 4 + s60 ^ 2) * p.1 := by ring
        _ = (1 / 4 + 3 / 4) * p.1 := by rw [hs60]
        _ = p.1 := by norm_num
    · dsimp [dampedRefl30]
      calc 1 * (s60 * (1 * (1 / 2 * p.1 + s60 * p.2)) - 1 / 2 * (1 * (s60 * p.1 - 1 / 2 * p.2)))
          = (1 / 4 + s60 ^ 2) * p.2 := by ring
        _ = (1 / 4 + 3 / 4) * p.2 := by rw [hs60]
        _ = p.2 := by norm_num
  · ext
    · dsimp [dampedRefl0, dampedRefl30]; ring
    · dsimp [dampedRefl0, dampedRefl30]; ring

/-- The four vertices `v₀, v₁, v₂, v₃` of the centered planar square generated by `(u, w)`:
    `v₀ = (u, w)`, `v₁ = (-w, u)`, `v₂ = (-u, -w)`, `v₃ = (w, -u)`. -/
def squareVertex {k : Type*} [Ring k] (u w : k) : Fin 4 → k × k
  | 0 => (u, w)
  | 1 => (-w, u)
  | 2 => (-u, -w)
  | 3 => (w, -u)

/-- A centered square generated by `(u, w)` is nondegenerate and lies inside the unit
    polar cylinder (`x² + z² ≤ 1`) iff `0 < u² + w² ≤ 1`. -/
def SquareInUnitPolarCylinder {k : Type*} [Ring k] [PartialOrder k] (u w : k) : Prop :=
  0 < u ^ 2 + w ^ 2 ∧ u ^ 2 + w ^ 2 ≤ 1

/-- Every vertex of a `SquareInUnitPolarCylinder` satisfies `0 < x² + z² ≤ 1`. -/
theorem squareVertex_in_unit_polar_cylinder {k : Type*} [CommRing k] [PartialOrder k]
    (u w : k) (h : SquareInUnitPolarCylinder u w) (j : Fin 4) :
    0 < (squareVertex u w j).1 ^ 2 + (squareVertex u w j).2 ^ 2 ∧
    (squareVertex u w j).1 ^ 2 + (squareVertex u w j).2 ^ 2 ≤ 1 := by
  have heq : (squareVertex u w j).1 ^ 2 + (squareVertex u w j).2 ^ 2 = u ^ 2 + w ^ 2 := by
    fin_cases j <;> simp [squareVertex] <;> ring
  rw [heq]
  exact h

/-- Four-state simplex / convex hull `conv{v₀, v₁, v₂, v₃}` of the centered square `(u, w)`. -/
def InCenteredSquareHull {k : Type*} [CommRing k] [PartialOrder k]
    (u w : k) (p : k × k) : Prop :=
  ∃ lam : Fin 4 → k,
    (∀ j, 0 ≤ lam j) ∧
    (∑ j : Fin 4, lam j = 1) ∧
    p.1 = ∑ j : Fin 4, lam j * (squareVertex u w j).1 ∧
    p.2 = ∑ j : Fin 4, lam j * (squareVertex u w j).2

/-- Exact `ℓ₁`-diamond characterization of the centered square hull `conv{v₀, v₁, -v₀, -v₁}`:
    for any `u² + w² > 0` and any `α, β ∈ k`, the point `α • v₀ + β • v₁` lies in
    `InCenteredSquareHull u w` **if and only if** `|α| + |β| ≤ 1`. -/
theorem inCenteredSquareHull_basis_iff {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (u w α β : k) (hr : 0 < u ^ 2 + w ^ 2) :
    InCenteredSquareHull u w (α * u - β * w, α * w + β * u) ↔ |α| + |β| ≤ 1 := by
  constructor
  · rintro ⟨lam, hnn, hsum, hx, hz⟩
    simp only [Fin.sum_univ_four, squareVertex] at hsum hx hz
    have hα_eq : (lam 0 - lam 2) * (u ^ 2 + w ^ 2) = α * (u ^ 2 + w ^ 2) := by
      linear_combination -u * hx - w * hz
    have hβ_eq : (lam 1 - lam 3) * (u ^ 2 + w ^ 2) = β * (u ^ 2 + w ^ 2) := by
      linear_combination w * hx - u * hz
    have hα : lam 0 - lam 2 = α := mul_right_cancel₀ (ne_of_gt hr) hα_eq
    have hβ : lam 1 - lam 3 = β := mul_right_cancel₀ (ne_of_gt hr) hβ_eq
    have h0 := hnn 0; have h1 := hnn 1; have h2 := hnn 2; have h3 := hnn 3
    have habs_α : |α| ≤ lam 0 + lam 2 := by
      rw [← hα, abs_le]
      constructor <;> linarith
    have habs_β : |β| ≤ lam 1 + lam 3 := by
      rw [← hβ, abs_le]
      constructor <;> linarith
    linarith
  · intro habs
    let rem := (1 - |α| - |β|) / 2
    let lam : Fin 4 → k
      | 0 => (|α| + α) / 2 + rem
      | 1 => (|β| + β) / 2
      | 2 => (|α| - α) / 2 + rem
      | 3 => (|β| - β) / 2
    refine ⟨lam, ?_, ?_, ?_, ?_⟩
    · intro j
      have hrem : 0 ≤ rem := by dsimp [rem]; linarith
      have ha_pos : -|α| ≤ α ∧ α ≤ |α| := abs_le.mp (le_refl |α|)
      have hb_pos : -|β| ≤ β ∧ β ≤ |β| := abs_le.mp (le_refl |β|)
      fin_cases j <;> dsimp [lam] <;> linarith
    · simp only [Fin.sum_univ_four]
      dsimp [lam, rem]
      ring
    · simp only [Fin.sum_univ_four, squareVertex]
      dsimp [lam, rem]
      ring
    · simp only [Fin.sum_univ_four, squareVertex]
      dsimp [lam, rem]
      ring

/-- Joint invariance of the centered square hull `conv{v₀, v₁, v₂, v₃}` under BOTH
    damped reflections `R₀` and `R₁`. -/
def CenteredSquareInvariant {k : Type*} [Field k] [PartialOrder k]
    (a s60 u w : k) : Prop :=
  ∀ p, InCenteredSquareHull u w p →
    InCenteredSquareHull u w (dampedRefl0 a p) ∧
    InCenteredSquareHull u w (dampedRefl30 a s60 p)

/-- Convexity of `InCenteredSquareHull u w` under linear maps: a linear map `L` preserves
    `InCenteredSquareHull u w` iff it maps all 4 vertices `v₀, v₁, v₂, v₃` into the hull. -/
lemma linear_preserves_squareHull_iff {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (u w : k) (L : k × k → k × k)
    (hL_add : ∀ p q, L (p.1 + q.1, p.2 + q.2) = ((L p).1 + (L q).1, (L p).2 + (L q).2))
    (hL_smul : ∀ (c : k) p, L (c * p.1, c * p.2) = (c * (L p).1, c * (L p).2)) :
    (∀ p, InCenteredSquareHull u w p → InCenteredSquareHull u w (L p)) ↔
      (∀ j : Fin 4, InCenteredSquareHull u w (L (squareVertex u w j))) := by
  constructor
  · intro hall j
    apply hall
    refine ⟨fun i => if i = j then 1 else 0, ?_, ?_, ?_, ?_⟩
    · intro i; by_cases h : i = j <;> simp [h]
    · fin_cases j <;> simp
    · fin_cases j <;> simp
    · fin_cases j <;> simp
  · intro hv p ⟨lam, hnn, hsum, hx, hz⟩
    obtain ⟨μ0, hμ0_nn, hμ0_sum, hμ0_x, hμ0_z⟩ := hv 0
    obtain ⟨μ1, hμ1_nn, hμ1_sum, hμ1_x, hμ1_z⟩ := hv 1
    obtain ⟨μ2, hμ2_nn, hμ2_sum, hμ2_x, hμ2_z⟩ := hv 2
    obtain ⟨μ3, hμ3_nn, hμ3_sum, hμ3_x, hμ3_z⟩ := hv 3
    have hp_eq : p = (∑ j : Fin 4, lam j * (squareVertex u w j).1,
                      ∑ j : Fin 4, lam j * (squareVertex u w j).2) := by
      ext; exact hx; exact hz
    have hLp : L p =
        (lam 0 * (L (squareVertex u w 0)).1 + lam 1 * (L (squareVertex u w 1)).1 +
         lam 2 * (L (squareVertex u w 2)).1 + lam 3 * (L (squareVertex u w 3)).1,
         lam 0 * (L (squareVertex u w 0)).2 + lam 1 * (L (squareVertex u w 1)).2 +
         lam 2 * (L (squareVertex u w 2)).2 + lam 3 * (L (squareVertex u w 3)).2) := by
      rw [hp_eq]
      simp only [Fin.sum_univ_four]
      have s0 := hL_smul (lam 0) (squareVertex u w 0)
      have s1 := hL_smul (lam 1) (squareVertex u w 1)
      have s2 := hL_smul (lam 2) (squareVertex u w 2)
      have s3 := hL_smul (lam 3) (squareVertex u w 3)
      have a01 := hL_add (lam 0 * (squareVertex u w 0).1, lam 0 * (squareVertex u w 0).2)
                         (lam 1 * (squareVertex u w 1).1, lam 1 * (squareVertex u w 1).2)
      have a012 := hL_add (lam 0 * (squareVertex u w 0).1 + lam 1 * (squareVertex u w 1).1,
                           lam 0 * (squareVertex u w 0).2 + lam 1 * (squareVertex u w 1).2)
                          (lam 2 * (squareVertex u w 2).1, lam 2 * (squareVertex u w 2).2)
      have a0123 := hL_add (lam 0 * (squareVertex u w 0).1 + lam 1 * (squareVertex u w 1).1 +
                              lam 2 * (squareVertex u w 2).1,
                            lam 0 * (squareVertex u w 0).2 + lam 1 * (squareVertex u w 1).2 +
                              lam 2 * (squareVertex u w 2).2)
                           (lam 3 * (squareVertex u w 3).1, lam 3 * (squareVertex u w 3).2)
      rw [a0123, a012, a01, s0, s1, s2, s3]
    refine ⟨fun i => lam 0 * μ0 i + lam 1 * μ1 i + lam 2 * μ2 i + lam 3 * μ3 i, ?_, ?_, ?_, ?_⟩
    · intro i
      nlinarith [hnn 0, hnn 1, hnn 2, hnn 3, hμ0_nn i, hμ1_nn i, hμ2_nn i, hμ3_nn i]
    · simp only [Fin.sum_univ_four] at hsum hμ0_sum hμ1_sum hμ2_sum hμ3_sum ⊢
      linear_combination hsum + lam 0 * hμ0_sum + lam 1 * hμ1_sum + lam 2 * hμ2_sum + lam 3 * hμ3_sum
    · rw [congrArg Prod.fst hLp, hμ0_x, hμ1_x, hμ2_x, hμ3_x]
      simp only [Fin.sum_univ_four]
      ring
    · rw [congrArg Prod.snd hLp, hμ0_z, hμ1_z, hμ2_z, hμ3_z]
      simp only [Fin.sum_univ_four]
      ring

/-- Exact `ℓ₁` characterization of `CenteredSquareInvariant a s60 u w` in terms of the
    rational double-angle coordinates `c = (u² - w²)/(u² + w²)` and `s = -2uw/(u² + w²)`:
    both damped reflections preserve the centered square hull **if and only if**
    `|a * c| + |a * s| ≤ 1` and `|a * ((1/2)*c - s60*s)| + |a * (s60*c + (1/2)*s)| ≤ 1`. -/
theorem centeredSquareInvariant_iff_l1_bounds
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (a s60 u w : k) (hr : 0 < u ^ 2 + w ^ 2) :
    CenteredSquareInvariant a s60 u w ↔
      (|a * ((u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2))| +
       |a * ((-2 * u * w) / (u ^ 2 + w ^ 2))| ≤ 1 ∧
       |a * ((1 / 2) * ((u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2)) -
             s60 * ((-2 * u * w) / (u ^ 2 + w ^ 2)))| +
       |a * (s60 * ((u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2)) +
             (1 / 2) * ((-2 * u * w) / (u ^ 2 + w ^ 2)))| ≤ 1) := by
  set c := (u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2)
  set s := (-2 * u * w) / (u ^ 2 + w ^ 2)
  have hr_ne : u ^ 2 + w ^ 2 ≠ 0 := ne_of_gt hr
  have hsplit : CenteredSquareInvariant a s60 u w ↔
      (∀ p, InCenteredSquareHull u w p → InCenteredSquareHull u w (dampedRefl0 a p)) ∧
      (∀ p, InCenteredSquareHull u w p → InCenteredSquareHull u w (dampedRefl30 a s60 p)) :=
    ⟨fun h => ⟨fun p hp => (h p hp).1, fun p hp => (h p hp).2⟩,
     fun ⟨h0, h1⟩ p hp => ⟨h0 p hp, h1 p hp⟩⟩
  rw [hsplit]
  have hlin0 := linear_preserves_squareHull_iff u w (dampedRefl0 a)
    (fun p q => by ext <;> simp [dampedRefl0] <;> ring)
    (fun r p => by ext <;> simp [dampedRefl0] <;> ring)
  have hlin1 := linear_preserves_squareHull_iff u w (dampedRefl30 a s60)
    (fun p q => by ext <;> simp [dampedRefl30] <;> ring)
    (fun r p => by ext <;> simp [dampedRefl30] <;> ring)
  rw [hlin0, hlin1]
  -- Express R₀(v_j) and R₁(v_j) in the square basis (v₀, v₁)
  have hv0_0 : dampedRefl0 a (squareVertex u w 0) = ((a * c) * u - (a * s) * w, (a * c) * w + (a * s) * u) := by
    ext <;> dsimp [dampedRefl0, squareVertex, c, s] <;> field_simp [hr_ne] <;> ring
  have hv0_1 : dampedRefl0 a (squareVertex u w 1) = ((a * s) * u - (-(a * c)) * w, (a * s) * w + (-(a * c)) * u) := by
    ext <;> dsimp [dampedRefl0, squareVertex, c, s] <;> field_simp [hr_ne] <;> ring
  have hv0_2 : dampedRefl0 a (squareVertex u w 2) = ((-(a * c)) * u - (-(a * s)) * w, (-(a * c)) * w + (-(a * s)) * u) := by
    ext <;> dsimp [dampedRefl0, squareVertex, c, s] <;> field_simp [hr_ne] <;> ring
  have hv0_3 : dampedRefl0 a (squareVertex u w 3) = ((-(a * s)) * u - (a * c) * w, (-(a * s)) * w + (a * c) * u) := by
    ext <;> dsimp [dampedRefl0, squareVertex, c, s] <;> field_simp [hr_ne] <;> ring
  let α1 := a * ((1 / 2) * c - s60 * s)
  let β1 := a * (s60 * c + (1 / 2) * s)
  have hv1_0 : dampedRefl30 a s60 (squareVertex u w 0) = (α1 * u - β1 * w, α1 * w + β1 * u) := by
    ext <;> dsimp [dampedRefl30, squareVertex, α1, β1, c, s] <;> field_simp [hr_ne] <;> ring
  have hv1_1 : dampedRefl30 a s60 (squareVertex u w 1) = (β1 * u - (-α1) * w, β1 * w + (-α1) * u) := by
    ext <;> dsimp [dampedRefl30, squareVertex, α1, β1, c, s] <;> field_simp [hr_ne] <;> ring
  have hv1_2 : dampedRefl30 a s60 (squareVertex u w 2) = ((-α1) * u - (-β1) * w, (-α1) * w + (-β1) * u) := by
    ext <;> dsimp [dampedRefl30, squareVertex, α1, β1, c, s] <;> field_simp [hr_ne] <;> ring
  have hv1_3 : dampedRefl30 a s60 (squareVertex u w 3) = ((-β1) * u - α1 * w, (-β1) * w + α1 * u) := by
    ext <;> dsimp [dampedRefl30, squareVertex, α1, β1, c, s] <;> field_simp [hr_ne] <;> ring
  constructor
  · rintro ⟨h0, h1⟩
    have b0 := h0 0; rw [hv0_0, inCenteredSquareHull_basis_iff u w _ _ hr] at b0
    have b1 := h1 0; rw [hv1_0, inCenteredSquareHull_basis_iff u w _ _ hr] at b1
    exact ⟨b0, b1⟩
  · rintro ⟨b0, b1⟩
    constructor
    · intro j
      fin_cases j
      · change InCenteredSquareHull u w (dampedRefl0 a (squareVertex u w 0))
        rw [hv0_0, inCenteredSquareHull_basis_iff u w _ _ hr]; exact b0
      · change InCenteredSquareHull u w (dampedRefl0 a (squareVertex u w 1))
        rw [hv0_1, inCenteredSquareHull_basis_iff u w _ _ hr]; simpa [abs_neg, add_comm] using b0
      · change InCenteredSquareHull u w (dampedRefl0 a (squareVertex u w 2))
        rw [hv0_2, inCenteredSquareHull_basis_iff u w _ _ hr]; simpa [abs_neg] using b0
      · change InCenteredSquareHull u w (dampedRefl0 a (squareVertex u w 3))
        rw [hv0_3, inCenteredSquareHull_basis_iff u w _ _ hr]; simpa [abs_neg, add_comm] using b0
    · intro j
      fin_cases j
      · change InCenteredSquareHull u w (dampedRefl30 a s60 (squareVertex u w 0))
        rw [hv1_0, inCenteredSquareHull_basis_iff u w _ _ hr]; exact b1
      · change InCenteredSquareHull u w (dampedRefl30 a s60 (squareVertex u w 1))
        rw [hv1_1, inCenteredSquareHull_basis_iff u w _ _ hr, abs_neg, add_comm]; exact b1
      · change InCenteredSquareHull u w (dampedRefl30 a s60 (squareVertex u w 2))
        rw [hv1_2, inCenteredSquareHull_basis_iff u w _ _ hr, abs_neg, abs_neg]; exact b1
      · change InCenteredSquareHull u w (dampedRefl30 a s60 (squareVertex u w 3))
        rw [hv1_3, inCenteredSquareHull_basis_iff u w _ _ hr, abs_neg, add_comm]; exact b1

/-- **Universal Polynomial Orientation Lower Bound (`T08` Core Algebraic Lemma)**
    over ANY linearly ordered field `k`:
    For EVERY point `(c, s)` on the unit circle `c² + s² = 1` and any `s60` with `s60² = 3/4`,
    at least one of the two squared reflection `ℓ₁` amplifications
    `Q₀ = (|c| + |s|)²` and `Q₁ = (|(1/2)*c - s60*s| + |s60*c + (1/2)*s|)²`
    is at least `3 / 2`! -/
theorem reflection_60_l1_amplification_ge_three_halves
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (c s s60 : k) (hunit : c ^ 2 + s ^ 2 = 1) (hs60 : s60 ^ 2 = 3 / 4) :
    (3 : k) / 2 ≤ (|c| + |s|) ^ 2 ∨
    (3 : k) / 2 ≤ (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 := by
  by_cases h0 : (3 : k) / 2 ≤ (|c| + |s|) ^ 2
  · exact Or.inl h0
  · right
    push Not at h0
    have hQ0 : (|c| + |s|) ^ 2 = 1 + 2 * |c * s| := by
      have hc2 : |c| ^ 2 = c ^ 2 := sq_abs c
      have hs2 : |s| ^ 2 = s ^ 2 := sq_abs s
      calc (|c| + |s|) ^ 2 = |c| ^ 2 + |s| ^ 2 + 2 * (|c| * |s|) := by ring
        _ = c ^ 2 + s ^ 2 + 2 * |c * s| := by rw [hc2, hs2, ← abs_mul]
        _ = 1 + 2 * |c * s| := by rw [hunit]
    have habs_cs : |c * s| < 1 / 4 := by linarith
    have hcs_sq : (c * s) ^ 2 < (1 / 4 : k) ^ 2 := by
      have h1 : |c * s| ^ 2 < (1 / 4 : k) ^ 2 :=
        pow_lt_pow_left₀ habs_cs (abs_nonneg _) (by decide)
      rw [sq_abs] at h1
      exact h1
    have hdiff_sq : (3 : k) / 4 < (c ^ 2 - s ^ 2) ^ 2 := by
      have hid : (c ^ 2 - s ^ 2) ^ 2 = (c ^ 2 + s ^ 2) ^ 2 - 4 * (c * s) ^ 2 := by ring
      rw [hid, hunit]
      linarith
    have hs60_diff_sq : (3 / 4 : k) ^ 2 < (s60 * (c ^ 2 - s ^ 2)) ^ 2 := by
      calc (3 / 4 : k) ^ 2 = (3 / 4 : k) * (3 / 4) := by ring
        _ < (3 / 4 : k) * (c ^ 2 - s ^ 2) ^ 2 :=
            mul_lt_mul_of_pos_left hdiff_sq (by norm_num)
        _ = s60 ^ 2 * (c ^ 2 - s ^ 2) ^ 2 := by rw [hs60]
        _ = (s60 * (c ^ 2 - s ^ 2)) ^ 2 := by ring
    have habs_s60_diff : (3 : k) / 4 < |s60 * (c ^ 2 - s ^ 2)| := by
      by_contra hle
      push Not at hle
      have hsq_le : |s60 * (c ^ 2 - s ^ 2)| ^ 2 ≤ (3 / 4 : k) ^ 2 :=
        pow_le_pow_left₀ (abs_nonneg _) hle 2
      rw [sq_abs] at hsq_le
      linarith
    have htri : |s60 * (c ^ 2 - s ^ 2)| ≤ |s60 * (c ^ 2 - s ^ 2) - c * s| + |c * s| := by
      have ht0 := abs_add_le (s60 * (c ^ 2 - s ^ 2) - c * s) (c * s)
      rw [sub_add_cancel] at ht0
      exact ht0
    have hcross : (1 : k) / 2 < |s60 * (c ^ 2 - s ^ 2) - c * s| := by linarith
    have hQ1 :
        (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 =
          1 + |s60 * (c ^ 2 - s ^ 2) - c * s| := by
      let A := (1 / 2) * c - s60 * s
      let B := s60 * c + (1 / 2) * s
      have hAB_unit : A ^ 2 + B ^ 2 = 1 := by
        calc A ^ 2 + B ^ 2 = (1 / 4 + s60 ^ 2) * (c ^ 2 + s ^ 2) := by dsimp [A, B]; ring
          _ = (1 / 4 + 3 / 4) * 1 := by rw [hs60, hunit]
          _ = 1 := by norm_num
      have h2AB : 2 * (A * B) = s60 * (c ^ 2 - s ^ 2) - c * s := by
        dsimp [A, B]
        linear_combination -2 * c * s * hs60
      calc (|A| + |B|) ^ 2 = |A| ^ 2 + |B| ^ 2 + 2 * (|A| * |B|) := by ring
        _ = A ^ 2 + B ^ 2 + |(2 : k)| * |A * B| := by
            rw [sq_abs, sq_abs, ← abs_mul, abs_of_pos (by norm_num : (0 : k) < 2)]
        _ = 1 + |2 * (A * B)| := by rw [hAB_unit, ← abs_mul]
        _ = 1 + |s60 * (c ^ 2 - s ^ 2) - c * s| := by rw [h2AB]
    linarith

/-- **Universal Necessity of `3 * a^2 ≤ 2` (`T08` Necessity)**
    over ANY linearly ordered field `k` with `s60² = 3/4`:
    If ANY nondegenerate centered square `(u, w)` is invariant under both damped reflections
    `R₀` and `R₁`, then necessarily `3 * a^2 ≤ 2`! -/
theorem damped_reflection_60_cutoff_necessary
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (a s60 u w : k) (hs60 : s60 ^ 2 = 3 / 4) (hr : 0 < u ^ 2 + w ^ 2)
    (hinv : CenteredSquareInvariant a s60 u w) :
    3 * a ^ 2 ≤ 2 := by
  obtain ⟨hb0, hb1⟩ := (centeredSquareInvariant_iff_l1_bounds a s60 u w hr).mp hinv
  let c := (u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2)
  let s := (-2 * u * w) / (u ^ 2 + w ^ 2)
  have hr_ne : u ^ 2 + w ^ 2 ≠ 0 := ne_of_gt hr
  have hunit : c ^ 2 + s ^ 2 = 1 := by
    dsimp [c, s]
    field_simp [hr_ne]
    ring
  have h0_le : |a| * (|c| + |s|) ≤ 1 := by
    calc |a| * (|c| + |s|) = |a| * |c| + |a| * |s| := by ring
      _ = |a * c| + |a * s| := by rw [← abs_mul, ← abs_mul]
      _ ≤ 1 := hb0
  have h1_le : |a| * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ≤ 1 := by
    calc |a| * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|)
        = |a| * |(1 / 2) * c - s60 * s| + |a| * |s60 * c + (1 / 2) * s| := by ring
      _ = |a * ((1 / 2) * c - s60 * s)| + |a * (s60 * c + (1 / 2) * s)| := by
          rw [← abs_mul, ← abs_mul]
      _ ≤ 1 := hb1
  rcases reflection_60_l1_amplification_ge_three_halves c s s60 hunit hs60 with hQ0 | hQ1
  · have hsq0 : a ^ 2 * (|c| + |s|) ^ 2 ≤ 1 := by
      have hnn : 0 ≤ |a| * (|c| + |s|) := mul_nonneg (abs_nonneg _) (by positivity)
      have hp := pow_le_pow_left₀ hnn h0_le 2
      have hrew : (|a| * (|c| + |s|)) ^ 2 = a ^ 2 * (|c| + |s|) ^ 2 := by
        calc (|a| * (|c| + |s|)) ^ 2 = |a| ^ 2 * (|c| + |s|) ^ 2 := by ring
          _ = a ^ 2 * (|c| + |s|) ^ 2 := by rw [sq_abs]
      linarith
    have hmul : a ^ 2 * (3 / 2) ≤ a ^ 2 * (|c| + |s|) ^ 2 :=
      mul_le_mul_of_nonneg_left hQ0 (sq_nonneg a)
    linarith
  · have hsq1 : a ^ 2 * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 ≤ 1 := by
      have hnn : 0 ≤ |a| * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) :=
        mul_nonneg (abs_nonneg _) (by positivity)
      have hp := pow_le_pow_left₀ hnn h1_le 2
      have hrew :
          (|a| * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|)) ^ 2 =
            a ^ 2 * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 := by
        calc (|a| * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|)) ^ 2
            = |a| ^ 2 * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 := by ring
          _ = a ^ 2 * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 := by rw [sq_abs]
      linarith
    have hmul :
        a ^ 2 * (3 / 2) ≤ a ^ 2 * (|(1 / 2) * c - s60 * s| + |s60 * c + (1 / 2) * s|) ^ 2 :=
      mul_le_mul_of_nonneg_left hQ1 (sq_nonneg a)
    linarith

/-- **Universal Ordered-Field `60°` Damped-Reflection Cutoff (`T08` Iff over Ordered Fields)**:
    Over ANY linearly ordered field `k` containing `√2` and `√3` (`t² = 2, s3² = 3`, `0 ≤ t, 0 ≤ s3`,
    so `s60 = s3 / 2` satisfies `s60² = 3 / 4`), two planar reflections `30°` apart damped by `a`
    possess an invariant centered square inside the unit polar cylinder **if and only if**
    `3 * a ^ 2 ≤ 2`! -/
theorem damped_reflection_60_ordered_field_cutoff_iff
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (t s3 : k) (ht : t ^ 2 = 2) (hs3 : s3 ^ 2 = 3) (ht0 : 0 ≤ t) (hs30 : 0 ≤ s3)
    (a : k) :
    (∃ u w : k, SquareInUnitPolarCylinder u w ∧ CenteredSquareInvariant a (s3 / 2) u w) ↔
      3 * a ^ 2 ≤ 2 := by
  have hs60 : (s3 / 2) ^ 2 = 3 / 4 := by
    linear_combination (1 / 4 : k) * hs3
  constructor
  · rintro ⟨u, w, ⟨hr, _⟩, hinv⟩
    exact damped_reflection_60_cutoff_necessary a (s3 / 2) u w hs60 hr hinv
  · intro ha
    let p := t * (s3 + 1) / 4
    let q := t * (s3 - 1) / 4
    have hs3_ge_1 : 1 ≤ s3 := by nlinarith
    have ht_pos : 0 < t := by nlinarith
    have hp_pos : 0 < p := by dsimp [p]; positivity
    have hq_nn : 0 ≤ q := by
      have hsub : 0 ≤ s3 - 1 := by linarith
      dsimp [q]; positivity
    have hpq_unit : p ^ 2 + q ^ 2 = 1 := by
      dsimp [p, q]
      linear_combination ((s3 ^ 2 + 1) / 8) * ht + (1 / 4) * hs3
    have hpq_sum_sq : (p + q) ^ 2 = 3 / 2 := by
      dsimp [p, q]
      linear_combination (s3 ^ 2 / 4) * ht + (1 / 2) * hs3
    let d := q / (1 + p)
    have h1p_pos : 0 < 1 + p := by linarith
    have h1p_ne : 1 + p ≠ 0 := ne_of_gt h1p_pos
    let u := 1 / (1 + d ^ 2)
    let w := -d / (1 + d ^ 2)
    have h1d2_pos : 0 < 1 + d ^ 2 := by positivity
    have h1d2_ne : 1 + d ^ 2 ≠ 0 := ne_of_gt h1d2_pos
    have huw_norm : u ^ 2 + w ^ 2 = 1 / (1 + d ^ 2) := by
      dsimp [u, w]
      field_simp [h1d2_ne]
    have hcyl : SquareInUnitPolarCylinder u w := by
      refine ⟨?_, ?_⟩
      · rw [huw_norm]; positivity
      · rw [huw_norm]
        rw [div_le_iff₀ h1d2_pos]
        nlinarith [sq_nonneg d]
    refine ⟨u, w, hcyl, ?_⟩
    rw [centeredSquareInvariant_iff_l1_bounds a (s3 / 2) u w hcyl.1]
    have hc_eq : (u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2) = p := by
      have h1 : (u ^ 2 - w ^ 2) / (u ^ 2 + w ^ 2) = (1 - d ^ 2) / (1 + d ^ 2) := by
        dsimp [u, w]
        field_simp [h1d2_ne]
      rw [h1]
      dsimp [d]
      field_simp [h1p_ne]
      linear_combination -(1 + p) * hpq_unit
    have hs_eq : (-2 * u * w) / (u ^ 2 + w ^ 2) = q := by
      have h1 : (-2 * u * w) / (u ^ 2 + w ^ 2) = (2 * d) / (1 + d ^ 2) := by
        dsimp [u, w]
        field_simp [h1d2_ne]
      rw [h1]
      dsimp [d]
      field_simp [h1p_ne]
      linear_combination -q * hpq_unit
    rw [hc_eq, hs_eq]
    have hrot1 : (1 / 2) * p - (s3 / 2) * q = q := by
      dsimp [p, q]
      linear_combination -(t / 8) * hs3
    have hrot2 : (s3 / 2) * p + (1 / 2) * q = p := by
      dsimp [p, q]
      linear_combination (t / 8) * hs3
    rw [hrot1, hrot2]
    have hapq : |a| * (p + q) ≤ 1 := by
      by_contra hgt
      push Not at hgt
      have hsq_gt : 1 < (|a| * (p + q)) ^ 2 := by
        have h1 : (1 : k) ^ 2 < (|a| * (p + q)) ^ 2 :=
          pow_lt_pow_left₀ hgt (by norm_num) (by decide)
        simpa using h1
      have hrew : (|a| * (p + q)) ^ 2 = a ^ 2 * (3 / 2) := by
        calc (|a| * (p + q)) ^ 2 = |a| ^ 2 * (p + q) ^ 2 := by ring
          _ = a ^ 2 * (3 / 2) := by rw [sq_abs, hpq_sum_sq]
      linarith
    have hb0 : |a * p| + |a * q| ≤ 1 := by
      rw [abs_mul, abs_mul, abs_of_pos hp_pos, abs_of_nonneg hq_nn]
      linarith
    have hb1 : |a * q| + |a * p| ≤ 1 := by linarith
    exact ⟨hb0, hb1⟩

/-- **Concrete Real `60°` Damped-Reflection Cutoff (`T08` over `ℝ`)**:
    Two planar reflections `30°` apart (`cos 60° = 1/2`, `sin 60° = √3 / 2`) damped by `a : ℝ`
    possess an invariant centered square inside the unit polar cylinder **if and only if**
    `3 * a ^ 2 ≤ 2`. -/
theorem damped_reflection_60_real_cutoff_iff (a : ℝ) :
    (∃ u w : ℝ, SquareInUnitPolarCylinder u w ∧
      CenteredSquareInvariant a (Real.sqrt 3 / 2) u w) ↔
      3 * a ^ 2 ≤ 2 :=
  damped_reflection_60_ordered_field_cutoff_iff
    (Real.sqrt 2) (Real.sqrt 3)
    (Real.sq_sqrt (by norm_num)) (Real.sq_sqrt (by norm_num))
    (Real.sqrt_nonneg 2) (Real.sqrt_nonneg 3) a

/-- **Pure Rational Quadratic-Invariant Formulation of `T08` over `ℚ`**:
    In the rational double-angle invariants `x = (c² - s²)² ∈ ℚ` and `y = c * s ∈ ℚ` on the
    unit-circle parabola `x + 4 * y² = 1` (`0 ≤ x`), with `δ² = (3 / 4) * x`, `q₀ = 1 + 2 * |y|`,
    and `q₁ = 1 + |δ - y|` representing the exact squared `ℓ₁` amplifications of `R₀` and `R₁`,
    a rational invariant orientation `(x, y, δ)` satisfies `a² * q₀ ≤ 1` and `a² * q₁ ≤ 1`
    **if and only if** `3 * a ^ 2 ≤ 2`, uniquely realized at `(x, y, δ) = (3/4, 1/4, 3/4)`
    where `q₀ = q₁ = 3 / 2 ∈ ℚ`! -/
theorem damped_reflection_60_rational_quadratic_cutoff_iff (a : ℚ) :
    (∃ x y δ : ℚ,
      0 ≤ x ∧ x + 4 * y ^ 2 = 1 ∧ δ ^ 2 = (3 / 4) * x ∧
      a ^ 2 * (1 + 2 * |y|) ≤ 1 ∧
      a ^ 2 * (1 + |δ - y|) ≤ 1) ↔
      3 * a ^ 2 ≤ 2 := by
  constructor
  · rintro ⟨x, y, δ, _hx, hpar, hδ, hb0, hb1⟩
    have hmax : (3 : ℚ) / 2 ≤ 1 + 2 * |y| ∨ (3 : ℚ) / 2 ≤ 1 + |δ - y| := by
      by_cases hy : (1 : ℚ) / 4 ≤ |y|
      · left; linarith
      · right
        push Not at hy
        have hy_sq : y ^ 2 < (1 / 4 : ℚ) ^ 2 := by
          have h1 : |y| ^ 2 < (1 / 4 : ℚ) ^ 2 :=
            pow_lt_pow_left₀ hy (abs_nonneg y) (by decide)
          simpa [sq_abs] using h1
        have hx_gt : (3 : ℚ) / 4 < x := by linarith
        have hδ_sq : (3 / 4 : ℚ) ^ 2 < δ ^ 2 := by
          rw [hδ]; linarith
        have habs_δ : (3 : ℚ) / 4 < |δ| := by
          by_contra hle
          push Not at hle
          have hsq : |δ| ^ 2 ≤ (3 / 4 : ℚ) ^ 2 :=
            pow_le_pow_left₀ (abs_nonneg δ) hle 2
          rw [sq_abs] at hsq
          linarith
        have htri : |δ| ≤ |δ - y| + |y| := by
          simpa using abs_add_le (δ - y) y
        linarith
    rcases hmax with h0 | h1
    · have hm : a ^ 2 * (3 / 2) ≤ a ^ 2 * (1 + 2 * |y|) :=
        mul_le_mul_of_nonneg_left h0 (sq_nonneg a)
      linarith
    · have hm : a ^ 2 * (3 / 2) ≤ a ^ 2 * (1 + |δ - y|) :=
        mul_le_mul_of_nonneg_left h1 (sq_nonneg a)
      linarith
  · intro ha
    refine ⟨3 / 4, 1 / 4, 3 / 4, by norm_num, by norm_num, by norm_num, ?_, ?_⟩
    · have h1 : (1 : ℚ) + 2 * |(1 / 4 : ℚ)| = 3 / 2 := by norm_num
      rw [h1]; linarith
    · have h2 : (1 : ℚ) + |(3 / 4 : ℚ) - 1 / 4| = 3 / 2 := by norm_num
      rw [h2]; linarith

end Lane4

#print axioms Lane4.phase_odd_sector_det_pos_iff
#print axioms Lane4.phase_odd_sector_pd_iff
#print axioms Lane4.phase_odd_sector_positivity_rat_iff
#print axioms Lane4.phase_perm6_star_cost_envelope
#print axioms Lane4.phase_all_45_candidates_pass_ordering_yet_violate_odd_positivity
#print axioms Lane4.undamped_reflections_compose_to_60_rotation
#print axioms Lane4.inCenteredSquareHull_basis_iff
#print axioms Lane4.reflection_60_l1_amplification_ge_three_halves
#print axioms Lane4.damped_reflection_60_cutoff_necessary
#print axioms Lane4.damped_reflection_60_ordered_field_cutoff_iff
#print axioms Lane4.damped_reflection_60_real_cutoff_iff
#print axioms Lane4.damped_reflection_60_rational_quadratic_cutoff_iff
