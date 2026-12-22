import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Monoidal Hexagon & 3-Cocycle Braiding Cohomology Iff Theorems on `ℤ/n`

The cyclic group is `ℤ/n`, represented by `Fin n`. Cochain values lie in `ℚ` read modulo `ℤ`
(i.e. `ℚ/ℤ`-valued group cohomology of a pointed braided fusion category over `ℤ/n`).

1. **Canonical 3-cocycle (`w_three_cocycle_mod_int`):**
   `h(a, b, c) = -a · ⌊(b + c)/n⌋` defines `w k(a, b, c) = k · h(a, b, c) / n ∈ ℚ`, whose
   4-coboundary `δ(w k)(a, b, c, d)` equals the exact integer `-k · ⌊(a+b)/n⌋ · ⌊(c+d)/n⌋ ∈ ℤ`.
2. **Complete Braiding Iff (`braids_iff`):**
   For every `n > 0` and every `k : ℤ`, `w k` admits a rational braiding `c : Fin n → Fin n → ℚ`
   making both monoidal hexagon defects `H1 k c` and `H2 k c` integer-valued if and only if
   `(n : ℤ) ∣ 2 * k`:
   - *Sufficiency:* `explicitBraiding k a b = -k · a · b / n²` makes `H1 = 0` identically and
     `H2 = (2k/n) · d · ⌊(a+b)/n⌋ ∈ ℤ`.
   - *Necessity:* row/column induction along generator `1 ∈ Fin n` and wrap-around at `(n - 1) + 1 = 0`
     cancels `n · c(1, 1)` between `H2` and `H1`, forcing `2k/n ∈ ℤ`.
3. **Odd/Higher-Order Obstruction (`no_braiding`):**
   Directly from `braids_iff`, `¬ Braids n 1` for every `n ≥ 3`.
4. **2-Cochain Gauge Invariance (`braids_iff_of_cohomologous` & `Gauge.braids_iff_of_cohomologous`):**
   Shifting `ω` to `ω'` by a 2-cochain coboundary `cob β` modulo `ℤ` preserves braiding existence
   via the skew-symmetric gauge transform `c'(a, b) = c(a, b) - (β(a, b) - β(b, a))`, yielding
   `cohomologous_to_canonical_braids_iff` across the entire cohomology class `[w k] ∈ H³(ℤ/n, ℚ/ℤ)`.
-/

set_option autoImplicit false

namespace HexagonCohomology

/-- Carry quotient `⌊(x + y)/n⌋`. -/
def Q (n x y : ℕ) : ℕ := (x + y) / n

/-- Canonical integer lift `h(a, b, c) = -a · ⌊(b + c)/n⌋`. -/
def h {n : ℕ} (a b c : Fin n) : ℤ :=
  -((a.val : ℤ) * ((Q n b.val c.val : ℕ) : ℤ))

/-- Rational 3-cocycle `w_k(a, b, c) = k · h(a, b, c) / n` representing class `k ∈ H³(ℤ/n, ℚ/ℤ)`. -/
def w {n : ℕ} (k : ℤ) (a b c : Fin n) : ℚ :=
  ((k * h a b c : ℤ) : ℚ) / (n : ℚ)

/-- Group 2-cochain coboundary `(δβ)(a, b, c) = β(b, c) - β(a + b, c) + β(a, b + c) - β(a, b)`. -/
def cob {n : ℕ} (β : Fin n → Fin n → ℚ) (a b c : Fin n) : ℚ :=
  β b c - β (a + b) c + β a (b + c) - β a b

/-- First monoidal hexagon defect for a general 3-cochain `ω`. -/
def H1ω {n : ℕ} (ω : Fin n → Fin n → Fin n → ℚ) (c : Fin n → Fin n → ℚ) (a b d : Fin n) : ℚ :=
  ω b d a + c a (b + d) + ω a b d - c a b - ω b a d - c a d

/-- Second monoidal hexagon defect for a general 3-cochain `ω`. -/
def H2ω {n : ℕ} (ω : Fin n → Fin n → Fin n → ℚ) (c : Fin n → Fin n → ℚ) (a b d : Fin n) : ℚ :=
  -ω d a b + c (a + b) d - ω a b d - c a d + ω a d b - c b d

/-- Existence of a `ℚ mod ℤ` braiding solving both hexagon equations for a general 3-cochain `ω`. -/
def BraidsCocycle {n : ℕ} (ω : Fin n → Fin n → Fin n → ℚ) : Prop :=
  ∃ c : Fin n → Fin n → ℚ,
    (∀ a b d, ∃ m : ℤ, H1ω ω c a b d = m) ∧ (∀ a b d, ∃ m : ℤ, H2ω ω c a b d = m)

/-- First monoidal hexagon defect for the canonical 3-cocycle `w k`. -/
def H1 {n : ℕ} (k : ℤ) (c : Fin n → Fin n → ℚ) (a b d : Fin n) : ℚ :=
  H1ω (w k) c a b d

/-- Second monoidal hexagon defect for the canonical 3-cocycle `w k`. -/
def H2 {n : ℕ} (k : ℤ) (c : Fin n → Fin n → ℚ) (a b d : Fin n) : ℚ :=
  H2ω (w k) c a b d

/-- Existence of a `ℚ mod ℤ` braiding for class `k` on `ℤ/n`. -/
def Braids (n : ℕ) (k : ℤ) : Prop :=
  BraidsCocycle (w (n := n) k)

/-- Explicit rational braiding `c(a, b) = -k · a · b / n²` valid whenever `n ∣ 2k`. -/
def explicitBraiding {n : ℕ} (k : ℤ) (a b : Fin n) : ℚ :=
  -((k : ℚ) * (a.val : ℚ) * (b.val : ℚ)) / ((n : ℚ) * (n : ℚ))

theorem fin_add_comm' {n : ℕ} (a b : Fin n) : a + b = b + a :=
  Fin.ext (by simp [Fin.val_add, Nat.add_comm])

theorem fin_add_mk {n : ℕ} (a b : ℕ) (ha : a < n) (hb : b < n) (hab : a + b < n) :
    (⟨a, ha⟩ + ⟨b, hb⟩ : Fin n) = ⟨a + b, hab⟩ :=
  Fin.ext (by simp [Fin.val_add, Nat.mod_eq_of_lt hab])

theorem fin_add_wrap {n : ℕ} (ha : n - 1 < n) (hb : 1 < n) (h0 : 0 < n) :
    (⟨n - 1, ha⟩ + ⟨1, hb⟩ : Fin n) = ⟨0, h0⟩ :=
  Fin.ext (by simp [Fin.val_add, Nat.sub_add_cancel (by omega : 1 ≤ n)])

theorem w_eq {n : ℕ} (k : ℤ) (a b d : Fin n) :
    w k a b d = -((k : ℚ) * (a.val : ℚ) * (((b.val + d.val) / n : ℕ) : ℚ)) / (n : ℚ) := by
  unfold w h Q
  generalize (b.val + d.val) / n = q
  push_cast
  ring

theorem val_add_cast {n : ℕ} (a b : Fin n) :
    ((a + b).val : ℚ) =
      (a.val : ℚ) + (b.val : ℚ) - (n : ℚ) * (((a.val + b.val) / n : ℕ) : ℚ) := by
  have hmod := Nat.mod_add_div (a.val + b.val) n
  rw [Fin.val_add]
  generalize (a.val + b.val) % n = r at hmod ⊢
  generalize (a.val + b.val) / n = q at hmod ⊢
  have hcast : ((r + n * q : ℕ) : ℚ) = ((a.val + b.val : ℕ) : ℚ) :=
    congrArg (fun m : ℕ => (m : ℚ)) hmod
  push_cast at hcast
  linarith

/-- Associativity of carry quotients on `Fin n`:
`⌊(b + c)/n⌋ + ⌊((b ⊞ c) + d)/n⌋ = ⌊(c + d)/n⌋ + ⌊(b + (c ⊞ d))/n⌋`. -/
theorem carry_cocycle_nat {n : ℕ} (hn : 0 < n) (b c d : Fin n) :
    Q n b.val c.val + Q n (b + c).val d.val =
      Q n c.val d.val + Q n b.val (c + d).val := by
  unfold Q
  have hbc : b.val + c.val + d.val =
      ((b + c).val + d.val) + ((b.val + c.val) / n) * n := by
    have hm := Nat.mod_add_div (b.val + c.val) n
    rw [Fin.val_add]
    have hmul : n * ((b.val + c.val) / n) = ((b.val + c.val) / n) * n := Nat.mul_comm _ _
    omega
  have hcd : b.val + c.val + d.val =
      (b.val + (c + d).val) + ((c.val + d.val) / n) * n := by
    have hm := Nat.mod_add_div (c.val + d.val) n
    rw [Fin.val_add]
    have hmul : n * ((c.val + d.val) / n) = ((c.val + d.val) / n) * n := Nat.mul_comm _ _
    omega
  have h1 : (b.val + c.val + d.val) / n =
      ((b + c).val + d.val) / n + (b.val + c.val) / n := by
    rw [hbc, Nat.add_mul_div_right _ _ hn]
  have h2 : (b.val + c.val + d.val) / n =
      (b.val + (c + d).val) / n + (c.val + d.val) / n := by
    rw [hcd, Nat.add_mul_div_right _ _ hn]
  omega

/-- `w k` is a genuine `ℚ/ℤ`-valued group 3-cocycle on `ℤ/n`: its 4-coboundary is integer-valued. -/
theorem w_three_cocycle_mod_int {n : ℕ} (hn : 0 < n) (k : ℤ) (a b c d : Fin n) :
    ∃ m : ℤ,
      w k b c d - w k (a + b) c d + w k a (b + c) d - w k a b (c + d) + w k a b c = m := by
  refine ⟨-(k * ((Q n a.val b.val : ℕ) : ℤ) * ((Q n c.val d.val : ℕ) : ℤ)), ?_⟩
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hab := val_add_cast a b
  have hcarry : ((Q n b.val c.val : ℕ) : ℚ) + ((Q n (b + c).val d.val : ℕ) : ℚ) =
      ((Q n c.val d.val : ℕ) : ℚ) + ((Q n b.val (c + d).val : ℕ) : ℚ) := by
    exact_mod_cast carry_cocycle_nat hn b c d
  simp only [w_eq, Q] at hcarry ⊢
  rw [hab]
  generalize (a.val + b.val) / n = qab
  generalize (b.val + c.val) / n = qbc at hcarry ⊢
  generalize ((b + c).val + d.val) / n = qbcd at hcarry ⊢
  generalize (c.val + d.val) / n = qcd at hcarry ⊢
  generalize (b.val + (c + d).val) / n = qbcd2 at hcarry ⊢
  push_cast
  field_simp [hnne]
  linear_combination -(k : ℚ) * (a.val : ℚ) * hcarry

/-- Sufficiency (`←`): when `n ∣ 2k`, `explicitBraiding k` solves both hexagon equations mod `ℤ`. -/
theorem braids_of_dvd_two_mul (n : ℕ) (hn : 0 < n) (k : ℤ) (hd : (n : ℤ) ∣ 2 * k) :
    Braids n k := by
  obtain ⟨s, hs⟩ := hd
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hsR : (2 : ℚ) * (k : ℚ) = (n : ℚ) * (s : ℚ) := by exact_mod_cast hs
  refine ⟨explicitBraiding k, ?_, ?_⟩
  · intro a b d
    refine ⟨0, ?_⟩
    have hbd := val_add_cast b d
    have hcomm : (d.val + a.val) / n = (a.val + d.val) / n := by rw [Nat.add_comm]
    simp only [H1ω, explicitBraiding, w_eq, hcomm, Int.cast_zero]
    rw [hbd]
    generalize (b.val + d.val) / n = q1
    generalize (a.val + d.val) / n = q2
    field_simp [hnne]
    ring
  · intro a b d
    refine ⟨s * (d.val : ℤ) * (((a.val + b.val) / n : ℕ) : ℤ), ?_⟩
    have hab := val_add_cast a b
    have hcomm : (d.val + b.val) / n = (b.val + d.val) / n := by rw [Nat.add_comm]
    simp only [H2ω, explicitBraiding, w_eq, hcomm]
    rw [hab]
    generalize (a.val + b.val) / n = q1
    generalize (b.val + d.val) / n = q2
    push_cast
    field_simp [hnne]
    linear_combination (d.val : ℚ) * (q1 : ℚ) * (n : ℚ) * hsR

/-- Necessity (`→`): row and column sums along `1 ∈ Fin n` force `n ∣ 2k`. -/
theorem dvd_two_mul_of_braids (n : ℕ) (hn : 0 < n) (k : ℤ) (hb : Braids n k) :
    (n : ℤ) ∣ 2 * k := by
  by_cases h1n : n = 1
  · subst h1n; exact ⟨2 * k, by omega⟩
  obtain ⟨c, h1, h2⟩ := hb
  have hn1 : 1 < n := by omega
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hdiv : n / n = 1 := Nat.div_self hn
  have hsub : n - 1 + 1 = n := by omega
  let one : Fin n := ⟨1, hn1⟩
  let x : ℚ := c one one
  have row : ∀ j (hj : j < n), ∃ m : ℤ, c one ⟨j, hj⟩ = (j : ℚ) * x + (m : ℚ) := by
    intro j
    induction j with
    | zero =>
      intro hj
      obtain ⟨m, hm⟩ := h1 one ⟨0, hj⟩ ⟨0, hj⟩
      have h00 : (⟨0, hj⟩ + ⟨0, hj⟩ : Fin n) = ⟨0, hj⟩ := Fin.ext (by simp [Fin.val_add])
      have hz1 : (0 + one.val) / n = 0 := Nat.div_eq_of_lt (by show 0 + 1 < n; omega)
      simp only [H1ω, h00, w_eq] at hm
      rw [hz1] at hm
      simp at hm
      refine ⟨-m, ?_⟩
      push_cast
      linarith
    | succ j ih =>
      intro hj
      obtain ⟨m, hm⟩ := ih (by omega)
      obtain ⟨m', hm'⟩ := h1 one ⟨j, by omega⟩ one
      have hj1 : (⟨j, by omega⟩ + one : Fin n) = ⟨j + 1, hj⟩ :=
        fin_add_mk j 1 (by omega) hn1 hj
      rw [H1ω, hj1, w_eq, w_eq] at hm'
      have hqj : (j + one.val) / n = 0 := Nat.div_eq_of_lt (by show j + 1 < n; omega)
      simp only [hqj, Nat.cast_zero, mul_zero, neg_zero, zero_div, add_zero] at hm'
      change _ + c one ⟨j + 1, hj⟩ - c one ⟨j, _⟩ - _ - x = _ at hm'
      refine ⟨m + m', ?_⟩
      push_cast at hm hm' ⊢
      linarith
  have col : ∀ j (hj : j < n), ∃ m : ℤ, c ⟨j, hj⟩ one = (j : ℚ) * x + (m : ℚ) := by
    intro j
    induction j with
    | zero =>
      intro hj
      obtain ⟨m, hm⟩ := h2 ⟨0, hj⟩ ⟨0, hj⟩ one
      have h00 : (⟨0, hj⟩ + ⟨0, hj⟩ : Fin n) = ⟨0, hj⟩ := Fin.ext (by simp [Fin.val_add])
      have hz1 : (0 + one.val) / n = 0 := Nat.div_eq_of_lt (by show 0 + 1 < n; omega)
      simp only [H2ω, h00, w_eq] at hm
      rw [hz1] at hm
      simp at hm
      refine ⟨-m, ?_⟩
      push_cast
      linarith
    | succ j ih =>
      intro hj
      obtain ⟨m, hm⟩ := ih (by omega)
      obtain ⟨m', hm'⟩ := h2 ⟨j, by omega⟩ one one
      have hj1 : (⟨j, by omega⟩ + one : Fin n) = ⟨j + 1, hj⟩ :=
        fin_add_mk j 1 (by omega) hn1 hj
      rw [H2ω, hj1, w_eq, w_eq] at hm'
      have hqj : (j + one.val) / n = 0 := Nat.div_eq_of_lt (by show j + 1 < n; omega)
      simp only [hqj, Nat.cast_zero, mul_zero, neg_zero, zero_div, zero_add] at hm'
      change c ⟨j + 1, hj⟩ one - _ - c ⟨j, _⟩ one + _ - x = _ at hm'
      refine ⟨m + m', ?_⟩
      push_cast at hm hm' ⊢
      linarith
  obtain ⟨r0, hr0⟩ := row 0 hn
  obtain ⟨r1, hr1⟩ := row (n - 1) (by omega)
  obtain ⟨c0, hc0⟩ := col 0 hn
  obtain ⟨c1, hc1⟩ := col (n - 1) (by omega)
  obtain ⟨a, ha⟩ := h1 one ⟨n - 1, by omega⟩ one
  obtain ⟨b, hb⟩ := h2 ⟨n - 1, by omega⟩ one one
  have hwrap : (⟨n - 1, by omega⟩ + one : Fin n) = ⟨0, hn⟩ :=
    fin_add_wrap (by omega) hn1 hn
  rw [H1ω, hwrap, w_eq, w_eq] at ha
  rw [H2ω, hwrap, w_eq, w_eq] at hb
  have hq : ((⟨n - 1, by omega⟩ : Fin n).val + one.val) / n = 1 := by
    show (n - 1 + 1) / n = 1
    rw [hsub, hdiv]
  have hv : (one.val : ℚ) = 1 := by
    show ((1 : ℕ) : ℚ) = 1
    norm_num
  rw [hq, hv] at ha hb
  have hcast : ((n - 1 : ℕ) : ℚ) = (n : ℚ) - 1 := by
    have hnat : (((n - 1) + 1 : ℕ) : ℚ) = (n : ℚ) := congrArg (fun m : ℕ => (m : ℚ)) hsub
    push_cast at hnat
    linarith
  rw [hcast] at hr1 hc1
  simp only [Nat.cast_zero, zero_mul, zero_add] at hr0 hc0
  have ha' : c one ⟨0, hn⟩ + -((k : ℚ) * 1 * (1 : ℕ)) / (n : ℚ) -
      c one ⟨n - 1, by omega⟩ - x = (a : ℚ) := by
    linear_combination ha
  have hb' : -(-((k : ℚ) * 1 * (1 : ℕ)) / (n : ℚ)) + c ⟨0, hn⟩ one -
      c ⟨n - 1, by omega⟩ one - x = (b : ℚ) := by
    linear_combination hb
  have hdiff : (2 : ℚ) * (k : ℚ) / (n : ℚ) =
      (((b - c0 + c1) - (a - r0 + r1) : ℤ) : ℚ) := by
    push_cast at ha' hb' ⊢
    linear_combination hb' - ha' + hr0 - hr1 - hc0 + hc1
  have key : ((2 * k : ℤ) : ℚ) =
      ((n : ℤ) * ((b - c0 + c1) - (a - r0 + r1)) : ℤ) := by
    push_cast
    calc (2 : ℚ) * (k : ℚ) = ((2 : ℚ) * (k : ℚ) / (n : ℚ)) * (n : ℚ) := by
          field_simp [hnne]
      _ = (((b - c0 + c1) - (a - r0 + r1) : ℤ) : ℚ) * (n : ℚ) := by rw [hdiff]
      _ = _ := by push_cast; ring
  exact ⟨(b - c0 + c1) - (a - r0 + r1), by exact_mod_cast key⟩

/-- **Complete Monoidal Hexagon Braiding Iff Theorem on `ℤ/n`:**
for every `n > 0` and every `k : ℤ`, `Braids n k ↔ (n : ℤ) ∣ 2 * k`. -/
theorem braids_iff (n : ℕ) (hn : 0 < n) (k : ℤ) :
    Braids n k ↔ (n : ℤ) ∣ 2 * k :=
  ⟨dvd_two_mul_of_braids n hn k, braids_of_dvd_two_mul n hn k⟩

/-- **Direct Corollary (`k = 1`, `n ≥ 3`):** the fundamental 3-cocycle `w 1` on `ℤ/n`
admits no braiding whenever `n ≥ 3`. -/
theorem no_braiding (n : ℕ) (hn : 3 ≤ n) : ¬ Braids n 1 := by
  rw [braids_iff n (by omega) 1]
  rintro ⟨m, hm⟩
  by_cases hm0 : m ≤ 0
  · have hle : (n : ℤ) * m ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hm0
    omega
  · have hge : (n : ℤ) * 1 ≤ (n : ℤ) * m :=
      Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega

/-- One direction of 2-cochain gauge invariance: `c'(a, b) = c(a, b) - (β(a, b) - β(b, a))`. -/
theorem braids_of_cohomologous {n : ℕ} (ω ω' : Fin n → Fin n → Fin n → ℚ)
    (β : Fin n → Fin n → ℚ)
    (hβ : ∀ a b c, ∃ m : ℤ, ω' a b c - ω a b c - cob β a b c = m) :
    BraidsCocycle ω → BraidsCocycle ω' := by
  rintro ⟨c, h1, h2⟩
  refine ⟨fun a b => c a b - (β a b - β b a), ?_, ?_⟩
  · intro a b d
    obtain ⟨m, hm⟩ := h1 a b d
    obtain ⟨p1, hp1⟩ := hβ b d a
    obtain ⟨p2, hp2⟩ := hβ a b d
    obtain ⟨p3, hp3⟩ := hβ b a d
    refine ⟨m + p1 + p2 - p3, ?_⟩
    have e1 : d + a = a + d := fin_add_comm' d a
    have e2 : b + a = a + b := fin_add_comm' b a
    unfold H1ω at hm ⊢
    unfold cob at hp1 hp2 hp3
    rw [e1] at hp1
    rw [e2] at hp3
    push_cast
    linarith
  · intro a b d
    obtain ⟨m, hm⟩ := h2 a b d
    obtain ⟨p1, hp1⟩ := hβ d a b
    obtain ⟨p2, hp2⟩ := hβ a b d
    obtain ⟨p3, hp3⟩ := hβ a d b
    refine ⟨m - p1 - p2 + p3, ?_⟩
    have e1 : d + b = b + d := fin_add_comm' d b
    have e2 : d + a = a + d := fin_add_comm' d a
    unfold H2ω at hm ⊢
    unfold cob at hp1 hp2 hp3
    rw [e1] at hp3
    rw [e2] at hp1
    push_cast
    linarith

/-- **2-Cochain Gauge Invariance Iff Theorem (`ℚ mod ℤ`):**
if `ω' - ω - cob β` is integer-valued, then `ω` admits a braiding iff `ω'` admits a braiding. -/
theorem braids_iff_of_cohomologous {n : ℕ} (ω ω' : Fin n → Fin n → Fin n → ℚ)
    (β : Fin n → Fin n → ℚ)
    (hβ : ∀ a b c, ∃ m : ℤ, ω' a b c - ω a b c - cob β a b c = m) :
    BraidsCocycle ω ↔ BraidsCocycle ω' := by
  refine ⟨braids_of_cohomologous ω ω' β hβ,
    braids_of_cohomologous ω' ω (fun a b => -β a b) ?_⟩
  intro a b c
  obtain ⟨m, hm⟩ := hβ a b c
  refine ⟨-m, ?_⟩
  unfold cob at hm ⊢
  push_cast
  linarith

/-- **Cohomology-Class Complete Classification:** any 3-cochain `ω` cohomologous mod `ℤ` to `w k`
admits a braiding if and only if `(n : ℤ) ∣ 2 * k`. -/
theorem cohomologous_to_canonical_braids_iff {n : ℕ} (hn : 0 < n) (k : ℤ)
    (ω : Fin n → Fin n → Fin n → ℚ) (β : Fin n → Fin n → ℚ)
    (hβ : ∀ a b c, ∃ m : ℤ, ω a b c - w k a b c - cob β a b c = m) :
    BraidsCocycle ω ↔ (n : ℤ) ∣ 2 * k :=
  (braids_iff_of_cohomologous (w k) ω β hβ).symm.trans (braids_iff n hn k)

namespace Gauge

/-- Alias matching the standalone `hexagon-gauge` signature `Braids ω`. -/
abbrev Braids {n : ℕ} (ω : Fin n → Fin n → Fin n → ℚ) : Prop :=
  BraidsCocycle ω

theorem braids_iff_of_cohomologous {n : ℕ} (ω ω' : Fin n → Fin n → Fin n → ℚ)
    (β : Fin n → Fin n → ℚ)
    (hβ : ∀ a b c, ∃ m : ℤ, ω' a b c - ω a b c - cob β a b c = m) :
    Braids ω ↔ Braids ω' :=
  HexagonCohomology.braids_iff_of_cohomologous ω ω' β hβ

end Gauge

end HexagonCohomology

#print axioms HexagonCohomology.w_three_cocycle_mod_int
#print axioms HexagonCohomology.braids_iff
#print axioms HexagonCohomology.no_braiding
#print axioms HexagonCohomology.braids_iff_of_cohomologous
#print axioms HexagonCohomology.cohomologous_to_canonical_braids_iff
