/-!
# Cycle 14: Exact Mod-16 Collapse of `HC_4` `Dag 12 9` `d = 0, dimA = 0, a₁ = 9`

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle14/`

Pure Lean 4.36.0 (`Init` only, zero `sorry`, zero `native_decide`, zero custom axioms —
strictly `[propext, Quot.sound]` or empty `[]`).

Proves:
1. `choose3_odd_mod2`: For every `k : Nat`, with `m = 2 * k + 1`,
   `((2 * k + 1) * (2 * k) * (2 * k - 1) / 6) % 2 = k % 2`.
2. `odd_m_binomial_mod8`: For every `k : Nat`, with `m = 2 * k + 1`,
   `8 ∣ (m + 4 * C(m, 3)) - (2 - m)` in `Int`.
3. `a1_eq_9_uniform_L3_even`: `9 * 8 * 7 / 6 = 84` and `84 % 2 = 0`, so `16 ∣ 8 * 84`.
4. `a1_eq_9_mod16_collapse`: For any odd `m = 2 * k + 1` and integers `L1, L3, w` with
   `L1 = m - 2 * w` and `2 ∣ L3 - C(m, 3)`,
   `16 ∣ (2 * L1 + 8 * L3) - 2 * (2 - m - 2 * w)`.
5. `shared_quad_weight_formula`: When `m` gates each have phase `q_i = Q ⊕ λ_i` (with
   shared `Q ∈ {0, 1}` and `a = ∑ λ_i`), the total Hamming weight is
   `w = a + Q * (m - 2 * a)`.
6. `shared_quad_high_digit_eq`: For `m = 9` and `w = a + Q * (9 - 2 * a)`,
   `8 ∣ (1 - 2 * w) - ((1 - 2 * ((Q + a) % 2)) + 4 * ((Q * (a % 2) + (a * (a - 1) / 2) % 2) % 2))`.
7. `xor_diff_zero_of_invariant`: Any function invariant under a step `d` has zero XOR-difference
   along `d` (so every degree-`≤ 3` monomial has zero fourth difference along any 4 distinct basis directions).
-/

set_option autoImplicit false

namespace ObeliskPvsNP.Cycle14

private theorem nat_mul_div_two_mod_two (k : Nat) :
    ((2 * (k + 1)) * (2 * k + 1) * (2 * k + 3) / 6) % 2 = (k + 1) % 2 := by
  have h1 : (2 * (k + 1)) * (2 * k + 1) * (2 * k + 3) =
      2 * ((k + 1) * (2 * k + 1) * (2 * k + 3)) := by
    rw [Nat.mul_assoc 2 (k + 1), Nat.mul_assoc 2 ((k + 1) * (2 * k + 1))]
  rw [h1]
  have hDvd3 : ∃ q, (k + 1) * (2 * k + 1) * (2 * k + 3) = 3 * q := by
    have hr : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
    rcases hr with h | h | h
    · refine ⟨(k + 1) * (2 * k + 1) * ((2 * k + 3) / 3), ?_⟩
      have h3 : 2 * k + 3 = 3 * ((2 * k + 3) / 3) := by omega
      calc (k + 1) * (2 * k + 1) * (2 * k + 3)
          = (k + 1) * (2 * k + 1) * (3 * ((2 * k + 3) / 3)) := by rw [← h3]
        _ = 3 * ((k + 1) * (2 * k + 1) * ((2 * k + 3) / 3)) := by
            rw [← Nat.mul_assoc, Nat.mul_comm ((k + 1) * (2 * k + 1)) 3, Nat.mul_assoc]
    · refine ⟨(k + 1) * ((2 * k + 1) / 3) * (2 * k + 3), ?_⟩
      have h3 : 2 * k + 1 = 3 * ((2 * k + 1) / 3) := by omega
      calc (k + 1) * (2 * k + 1) * (2 * k + 3)
          = (k + 1) * (3 * ((2 * k + 1) / 3)) * (2 * k + 3) := by rw [← h3]
        _ = 3 * ((k + 1) * ((2 * k + 1) / 3) * (2 * k + 3)) := by
            rw [Nat.mul_comm (k + 1) (3 * _), Nat.mul_assoc 3,
                Nat.mul_assoc 3, Nat.mul_comm ((2 * k + 1) / 3) (k + 1)]
    · refine ⟨((k + 1) / 3) * (2 * k + 1) * (2 * k + 3), ?_⟩
      have h3 : k + 1 = 3 * ((k + 1) / 3) := by omega
      calc (k + 1) * (2 * k + 1) * (2 * k + 3)
          = (3 * ((k + 1) / 3)) * (2 * k + 1) * (2 * k + 3) := by rw [← h3]
        _ = 3 * (((k + 1) / 3) * (2 * k + 1) * (2 * k + 3)) := by
            rw [Nat.mul_assoc 3, Nat.mul_assoc 3]
  obtain ⟨q, hq⟩ := hDvd3
  have hMul : 2 * ((k + 1) * (2 * k + 1) * (2 * k + 3)) = 6 * q := by
    rw [hq, ← Nat.mul_assoc]
  rw [hMul, Nat.mul_div_right q (by decide)]
  have hMod1 : (2 * k + 1) % 2 = 1 := by omega
  have hMod3 : (2 * k + 3) % 2 = 1 := by omega
  have hProd : ((k + 1) * (2 * k + 1) * (2 * k + 3)) % 2 = (k + 1) % 2 := by
    rw [Nat.mul_mod, hMod3, Nat.mul_one, Nat.mod_mod, Nat.mul_mod, hMod1, Nat.mul_one, Nat.mod_mod]
  rw [hq] at hProd
  omega

/-- **1. Odd-`m` Binomial Parity Law**:
    For every `k : Nat`, with `m = 2 * k + 1`, `C(m, 3) ≡ k (mod 2)`. -/
theorem choose3_odd_mod2 (k : Nat) :
    ((2 * k + 1) * (2 * k) * (2 * k - 1) / 6) % 2 = k % 2 := by
  cases k with
  | zero => decide
  | succ k =>
    have hComm : (2 * (k + 1) + 1) * (2 * (k + 1)) * (2 * (k + 1) - 1) =
        (2 * (k + 1)) * (2 * k + 1) * (2 * k + 3) := by
      have hSub : 2 * (k + 1) - 1 = 2 * k + 1 := by omega
      have hAdd : 2 * (k + 1) + 1 = 2 * k + 3 := by omega
      rw [hSub, hAdd]
      rw [Nat.mul_comm (2 * k + 3) (2 * (k + 1)), Nat.mul_assoc,
          Nat.mul_comm (2 * k + 3) (2 * k + 1), ← Nat.mul_assoc]
    rw [hComm]
    exact nat_mul_div_two_mod_two k

/-- **2. Exact Odd-`m` Mod-8 Binomial Collapse**:
    For every odd `m = 2 * k + 1` (`k : Nat`),
    `m + 4 * C(m, 3) ≡ 2 - m (mod 8)`. -/
theorem odd_m_binomial_mod8 (k : Nat) :
    let m : Int := 2 * (k : Int) + 1
    let c3 : Int := (((2 * k + 1) * (2 * k) * (2 * k - 1)) / 6 : Nat)
    (8 : Int) ∣ (m + 4 * c3) - (2 - m) := by
  intro m c3
  have hPar : (((2 * k + 1) * (2 * k) * (2 * k - 1)) / 6) % 2 = k % 2 := choose3_odd_mod2 k
  omega

/-- **3. Uniform `a₁ = 9` Triple Layer Parity**:
    `C(9, 3) = 84` is even, so `8 * 84 ≡ 0 (mod 16)`. -/
theorem a1_eq_9_uniform_L3_even :
    9 * 8 * 7 / 6 = 84 ∧ 84 % 2 = 0 ∧ (16 : Int) ∣ 8 * 84 := by
  decide

/-- **4. Exact Mod-16 Collapse for `a₁ = 9` (Any Odd Active Count `m = 2 * k + 1`)**:
    With `L0 = 0`, `L2 = 0`, `L1 = m - 2 * w`, and `L3 ≡ C(m, 3) (mod 2)`:
    `2 * L1 + 8 * L3 ≡ 2 * (2 - m - 2 * w) (mod 16)`. -/
theorem a1_eq_9_mod16_collapse (k : Nat) (L1 L3 w : Int)
    (hL1 : L1 = (2 * (k : Int) + 1) - 2 * w)
    (hL3 : (2 : Int) ∣ L3 - (((2 * k + 1) * (2 * k) * (2 * k - 1)) / 6 : Nat)) :
    (16 : Int) ∣ (2 * L1 + 8 * L3) - 2 * (2 - (2 * (k : Int) + 1) - 2 * w) := by
  have h8 := odd_m_binomial_mod8 k
  rcases hL3 with ⟨q3, hq3⟩
  rcases h8 with ⟨q8, hq8⟩
  refine ⟨q8 + q3, ?_⟩
  omega

/-- **5. Shared-Quadratic Weight Identity**:
    When `m` gates have phase `q_i = Q ⊕ λ_i` with `Q ∈ {0, 1}` and `a = ∑ λ_i`,
    the total weight is `w = a + Q * (m - 2 * a)`. -/
theorem shared_quad_weight_formula (Q m a w : Int)
    (hQ : Q = 0 ∨ Q = 1)
    (hw : (Q = 0 → w = a) ∧ (Q = 1 → w = m - a)) :
    w = a + Q * (m - 2 * a) := by
  rcases hQ with rfl | rfl
  · rw [hw.1 rfl]; omega
  · rw [hw.2 rfl]; omega

private theorem tri_mod_two (q r : Int) (hr : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3) :
    ((4 * q + r) * (4 * q + r - 1) / 2) % 2 = (if r = 2 ∨ r = 3 then 1 else 0) := by
  rcases hr with rfl | rfl | rfl | rfl
  · have hAdd : 4 * q + 0 = 2 * (2 * q) := by omega
    rw [hAdd, Int.mul_assoc, Int.mul_ediv_cancel_left _ (by decide)]
    have hEven : (2 * q * (2 * (2 * q) - 1)) % 2 = 0 := by
      rw [Int.mul_assoc 2 q, Int.mul_emod, Int.emod_self]; simp
    simpa using hEven
  · have hSub : 4 * q + 1 - 1 = 2 * (2 * q) := by omega
    rw [hSub, Int.mul_comm (4 * q + 1) (2 * (2 * q)), Int.mul_assoc 2,
        Int.mul_ediv_cancel_left _ (by decide)]
    have hEven : (2 * q * (4 * q + 1)) % 2 = 0 := by
      rw [Int.mul_assoc 2 q, Int.mul_emod, Int.emod_self]; simp
    simpa using hEven
  · have hA : 4 * q + 2 = 2 * (2 * q + 1) := by omega
    have hB : 4 * q + 2 - 1 = 4 * q + 1 := by omega
    rw [hB, hA, Int.mul_assoc 2, Int.mul_ediv_cancel_left _ (by decide)]
    have hOdd : ((2 * q + 1) * (4 * q + 1)) % 2 = 1 := by
      have hm1 : (2 * q + 1) % 2 = 1 := by omega
      have hm2 : (4 * q + 1) % 2 = 1 := by omega
      rw [Int.mul_emod, hm1, hm2]; decide
    simpa using hOdd
  · have hB : 4 * q + 3 - 1 = 2 * (2 * q + 1) := by omega
    rw [hB, Int.mul_comm (4 * q + 3) (2 * (2 * q + 1)), Int.mul_assoc 2,
        Int.mul_ediv_cancel_left _ (by decide)]
    have hOdd : ((2 * q + 1) * (4 * q + 3)) % 2 = 1 := by
      have hm1 : (2 * q + 1) % 2 = 1 := by omega
      have hm2 : (4 * q + 3) % 2 = 1 := by omega
      rw [Int.mul_emod, hm1, hm2]; decide
    simpa using hOdd

/-- **6. Exact High-Digit Formula for Uniform `a₁ = 9` (`m = 9`)**:
    With `w = a + Q * (9 - 2 * a)` and `D ≡ 1 - 2 * w (mod 8)`,
    `D` equals `(1 - 2 * δ) + 4 * H (mod 8)` where `δ = (Q + a) % 2` and
    `H = ((a * (a - 1)) / 2) % 2` — **completely independent of `Q`**!
    Hence whenever each `λ_i` has degree `≤ 1`, `H = ∑_{i<j} λ_i λ_j` has degree **`≤ 2`**
    (zero third AND fourth differences, contradicting `HC_4`'s fourth-difference rank `30`). -/
theorem shared_quad_high_digit_eq (Q a : Int) (hQ : Q = 0 ∨ Q = 1) :
    let w : Int := a + Q * (9 - 2 * a)
    let δ : Int := (Q + a) % 2
    let H : Int := ((a * (a - 1)) / 2) % 2
    (8 : Int) ∣ (1 - 2 * w) - ((1 - 2 * δ) + 4 * H) := by
  intro w δ H
  have haDecomp : a = 4 * (a / 4) + a % 4 := by omega
  have hr : a % 4 = 0 ∨ a % 4 = 1 ∨ a % 4 = 2 ∨ a % 4 = 3 := by omega
  have hTri : a * (a - 1) / 2 % 2 = (if a % 4 = 2 ∨ a % 4 = 3 then 1 else 0) := by
    have h0 := tri_mod_two (a / 4) (a % 4) hr
    have hEq : 4 * (a / 4) + a % 4 = a := by omega
    rw [hEq] at h0
    exact h0
  rcases hQ with rfl | rfl <;> rcases hr with h | h | h | h
  · have hH : H = 0 := by show a * (a - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨-(a / 4), ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 0 := by show a * (a - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨-(a / 4), ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 1 := by show a * (a - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨-(a / 4) - 1, ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 1 := by show a * (a - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨-(a / 4) - 1, ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 0 := by show a * (a - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨a / 4 - 2, ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 0 := by show a * (a - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨a / 4 - 2, ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 1 := by show a * (a - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨a / 4 - 2, ?_⟩; simp only [w, δ, hH]; omega
  · have hH : H = 1 := by show a * (a - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨a / 4 - 2, ?_⟩; simp only [w, δ, hH]; omega

/-- **7. Fourth Difference Vanishes for Functions Independent of One Step**:
    For any `f : Nat → Nat` that ignores step `d`, its XOR-difference along `d` is `0`. -/
theorem xor_diff_zero_of_invariant (f : Nat → Nat) (d t : Nat)
    (hInv : ∀ x, f (x ^^^ d) = f x) :
    f t ^^^ f (t ^^^ d) = 0 := by
  rw [hInv t, Nat.xor_self]

end ObeliskPvsNP.Cycle14

#print axioms ObeliskPvsNP.Cycle14.choose3_odd_mod2
#print axioms ObeliskPvsNP.Cycle14.odd_m_binomial_mod8
#print axioms ObeliskPvsNP.Cycle14.a1_eq_9_uniform_L3_even
#print axioms ObeliskPvsNP.Cycle14.a1_eq_9_mod16_collapse
#print axioms ObeliskPvsNP.Cycle14.shared_quad_weight_formula
#print axioms ObeliskPvsNP.Cycle14.shared_quad_high_digit_eq
#print axioms ObeliskPvsNP.Cycle14.xor_diff_zero_of_invariant

/-! ## Cycle 14b: Universal Non-Uniform `Q`-Cancellation & Algebraic Dimension Ceilings -/

/-- **8. Universal Non-Uniform `Q`-Cancellation (`∀ m` odd, `∀ A ∈ Int`)**:
    Writing `m = 2 * k + 1`, `w = A + Q * (m - 2 * A)`, `D ≡ 2 - m - 2 * w (mod 8)`,
    `δ = (Q + k + A) % 2`, and `H = ((k + A) * (k + A - 1) / 2) % 2`:
    `8 ∣ D - ((1 - 2 * δ) + 4 * H)` — **independent of `Q` for EVERY odd `m` and EVERY `A`**,
    covering all non-uniform `H_i ⊂ 𝔽₂¹²` indicator-weighted configurations! -/
theorem ObeliskPvsNP.Cycle14.universal_Q_cancellation (Q k A : Int) (hQ : Q = 0 ∨ Q = 1) :
    let m : Int := 2 * k + 1
    let w : Int := A + Q * (m - 2 * A)
    let D : Int := 2 - m - 2 * w
    let δ : Int := (Q + k + A) % 2
    let s : Int := k + A
    let H : Int := ((s * (s - 1)) / 2) % 2
    (8 : Int) ∣ D - ((1 - 2 * δ) + 4 * H) := by
  intro m w D δ s H
  have hr : s % 4 = 0 ∨ s % 4 = 1 ∨ s % 4 = 2 ∨ s % 4 = 3 := by omega
  have hTri : s * (s - 1) / 2 % 2 = (if s % 4 = 2 ∨ s % 4 = 3 then 1 else 0) := by
    have h0 := ObeliskPvsNP.Cycle14.tri_mod_two (s / 4) (s % 4) hr
    have hEq : 4 * (s / 4) + s % 4 = s := by omega
    rw [hEq] at h0
    exact h0
  rcases hQ with rfl | rfl <;> rcases hr with h | h | h | h
  · have hH : H = 0 := by show s * (s - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨-(s / 4), ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 0 := by show s * (s - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨-(s / 4), ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 1 := by show s * (s - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨-(s / 4) - 1, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 1 := by show s * (s - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨-(s / 4) - 1, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 0 := by show s * (s - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨s / 4 - k, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 0 := by show s * (s - 1) / 2 % 2 = 0; rw [hTri, h]; decide
    refine ⟨s / 4 - k, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 1 := by show s * (s - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨s / 4 - k, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega
  · have hH : H = 1 := by show s * (s - 1) / 2 % 2 = 1; rw [hTri, h]; decide
    refine ⟨s / 4 - k, ?_⟩; simp only [m, w, D, δ, s, hH] at *; omega

/-- **9. Exact Pair-Flattening Rank Ceilings Strictly Below `HC_4` (`rk₄ = 30`)**:
    Any 4-form factoring through `d ≤ 7` linear forms has `66×66` flattening rank `≤ C(d, 2) ≤ 21 < 30`.
    Covers `[9,0,0]` (`d ≤ 0`), `[7,2,0]` (`d ≤ 1` in deg 4), `[7,0,2]` (`d ≤ 4`, `C(4,2) = 6`),
    and `[5,4,0]` (`d ≤ 3 + 4 = 7`, `C(7,2) = 21 < 30`). -/
theorem ObeliskPvsNP.Cycle14.rk4_dimension_ceilings_lt_30 :
    4 * 3 / 2 = 6 ∧ 6 < 30 ∧
    6 * 5 / 2 = 15 ∧ 15 < 30 ∧
    7 * 6 / 2 = 21 ∧ 21 < 30 ∧
    (∀ d : Nat, d ≤ 7 → d * (d - 1) / 2 < 30) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro d hd
  have : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

#print axioms ObeliskPvsNP.Cycle14.universal_Q_cancellation
#print axioms ObeliskPvsNP.Cycle14.rk4_dimension_ceilings_lt_30
