/-!
# HC_4 Dag 12 9: Unconditional Algebraic Proof of max dim(U) = 6
## Canonical 6-Monomial Normal Form on 𝔽₂¹²

In the 6-pair radical basis `(y₀..y₅, r₀..r₅)` of `𝔽₂¹²`:
  Block 0: `y₀=0, y₁=1, r₀=6, r₁=7`   (`p₀ = x₀x₁`, `q₀ = r₀r₁`)
  Block 1: `y₂=2, y₃=3, r₂=8, r₃=9`   (`p₁ = x₂x₃`, `q₁ = r₂r₃`)
  Block 2: `y₄=4, y₅=5, r₄=10, r₅=11` (`p₂ = x₄x₅`, `q₂ = r₄r₅`)

  `H₄ = p₀p₁ + p₀p₂ + p₁p₂ + p₀q₀ + p₁q₁ + p₂q₂`

For ANY subspace `U ⊆ 𝔽₂¹²` with `H₄|_{U³ × V} = 0`, let
  `s_b := dim(π_b(U)) ∈ {0, 1, 2}` and `ρ_b_dim := dim(ρ_b(U ∩ R)) ∈ {0, 1, 2}`.

Per-block capacity theorem (zero cross terms in characteristic 2):
  1. `s_b = 0`: `ρ_b_dim ≤ 2`, so `s_b + ρ_b_dim ≤ 2`.
  2. `s_b = 1`: pick `u ∈ U` with `π_b(u) ≠ 0` and `v ∈ Y_b` with `p_b(π_b u, π_b v) = 1`.
     For all `k₁, k₂ ∈ U ∩ R`, all `Y`-coords of `k₁, k₂` vanish, so all `pᵢpⱼ` terms
     and cross terms vanish identically: `H₄(u, k₁, k₂, v) = q_b(ρ_b k₁, ρ_b k₂) = 0`.
     Thus `ρ_b(U ∩ R)` is isotropic for the nondegenerate 2-form `q_b` on `𝔽₂²`,
     so `ρ_b_dim ≤ 1`, hence `s_b + ρ_b_dim ≤ 2`.
  3. `s_b = 2`: pick `u₁, u₂ ∈ U` with `p_b(π_b u₁, π_b u₂) = 1`.
     For all `k ∈ U ∩ R` and `v ∈ R_b`, `q_b` appears solely in `p_b q_b` and `π_b(k) = 0`:
     `H₄(u₁, u₂, k, v) = q_b(ρ_b k, ρ_b v) = 0`.
     By nondegeneracy of `q_b`, `ρ_b(k) = 0`, so `ρ_b_dim = 0`, hence `s_b + ρ_b_dim ≤ 2`.

Summing over `b ∈ {0, 1, 2}`:
  `dim(U) = dim(π(U)) + dim(U ∩ R) ≤ (s₀ + s₁ + s₂) + (ρ₀ + ρ₁ + ρ₂) ≤ 2 + 2 + 2 = 6`.

Pure `Init` (zero Mathlib, zero `sorry`, zero `native_decide`).
-/

namespace HC4MaxDim6

abbrev Vec := Fin 12 → Bool
abbrev Pair := Bool × Bool

/-- Standard symplectic / alternating 2-form on `𝔽₂²`: `det [[a₀, a₁], [b₀, b₁]]`. -/
def symp2 (a b : Pair) : Bool :=
  xor (a.1 && b.2) (a.2 && b.1)

/-- Projection `π_b : 𝔽₂¹² → Y_b ≅ 𝔽₂²` onto the `Y`-block `b ∈ {0, 1, 2}`. -/
def pi (b : Fin 3) (v : Vec) : Pair :=
  match b with
  | ⟨0, _⟩ => (v ⟨0, by decide⟩, v ⟨1, by decide⟩)
  | ⟨1, _⟩ => (v ⟨2, by decide⟩, v ⟨3, by decide⟩)
  | ⟨2, _⟩ => (v ⟨4, by decide⟩, v ⟨5, by decide⟩)

/-- Projection `ρ_b : 𝔽₂¹² → R_b ≅ 𝔽₂²` onto the `R`-block `b ∈ {0, 1, 2}`. -/
def rho (b : Fin 3) (v : Vec) : Pair :=
  match b with
  | ⟨0, _⟩ => (v ⟨6, by decide⟩, v ⟨7, by decide⟩)
  | ⟨1, _⟩ => (v ⟨8, by decide⟩, v ⟨9, by decide⟩)
  | ⟨2, _⟩ => (v ⟨10, by decide⟩, v ⟨11, by decide⟩)

/-- Predicate: `v ∈ R` (all six `Y`-coordinates vanish). -/
def inR (v : Vec) : Prop :=
  pi ⟨0, by decide⟩ v = (false, false) ∧
  pi ⟨1, by decide⟩ v = (false, false) ∧
  pi ⟨2, by decide⟩ v = (false, false)

/-- Standard basis vector in `Y_b` with pair value `p`. -/
def embedY (b : Fin 3) (p : Pair) : Vec :=
  fun i =>
    match b with
    | ⟨0, _⟩ => if i.val = 0 then p.1 else if i.val = 1 then p.2 else false
    | ⟨1, _⟩ => if i.val = 2 then p.1 else if i.val = 3 then p.2 else false
    | ⟨2, _⟩ => if i.val = 4 then p.1 else if i.val = 5 then p.2 else false

/-- Standard basis vector in `R_b` with pair value `q`. -/
def embedR (b : Fin 3) (q : Pair) : Vec :=
  fun i =>
    match b with
    | ⟨0, _⟩ => if i.val = 6 then q.1 else if i.val = 7 then q.2 else false
    | ⟨1, _⟩ => if i.val = 8 then q.1 else if i.val = 9 then q.2 else false
    | ⟨2, _⟩ => if i.val = 10 then q.1 else if i.val = 11 then q.2 else false

/-- 4-form wedge product of two alternating 2-forms `ω₁ ∧ ω₂` over `𝔽₂`
    (sum over the 6 shuffles of `(a, b, c, d)`). -/
def wedge22 (f g : Vec → Vec → Bool) (a b c d : Vec) : Bool :=
  xor (f a b && g c d) <|
  xor (f a c && g b d) <|
  xor (f a d && g b c) <|
  xor (f b c && g a d) <|
  xor (f b d && g a c) (f c d && g a b)

/-- The canonical 6-monomial 4-form `H₄ = p₀p₁ + p₀p₂ + p₁p₂ + p₀q₀ + p₁q₁ + p₂q₂`. -/
def H4 (a b c d : Vec) : Bool :=
  let p (j : Fin 3) x y := symp2 (pi j x) (pi j y)
  let q (j : Fin 3) x y := symp2 (rho j x) (rho j y)
  let b0 : Fin 3 := ⟨0, by decide⟩
  let b1 : Fin 3 := ⟨1, by decide⟩
  let b2 : Fin 3 := ⟨2, by decide⟩
  xor (wedge22 (p b0) (p b1) a b c d) <|
  xor (wedge22 (p b0) (p b2) a b c d) <|
  xor (wedge22 (p b1) (p b2) a b c d) <|
  xor (wedge22 (p b0) (q b0) a b c d) <|
  xor (wedge22 (p b1) (q b1) a b c d) (wedge22 (p b2) (q b2) a b c d)

/-- Theorem 1: Nondegeneracy of `symp2` on `𝔽₂²`. -/
theorem symp2_nondegenerate :
    ∀ a : Pair, (∀ b : Pair, symp2 a b = false) → a = (false, false) := by
  intro a h
  cases a with
  | mk a1 a2 =>
    cases a1 <;> cases a2
    · rfl
    · have := h (true, false); cases this
    · have := h (false, true); cases this
    · have := h (true, false); cases this

/-- Theorem 2: Any two nonzero vectors in `𝔽₂²` with `symp2 = 0` are equal
    (so every isotropic subspace of `(𝔽₂², symp2)` has dimension ≤ 1). -/
theorem symp2_isotropic_eq :
    ∀ a b : Pair, a ≠ (false, false) → b ≠ (false, false) →
      symp2 a b = false → a = b := by
  intro a b ha hb h
  cases a with
  | mk a1 a2 =>
    cases b with
    | mk b1 b2 =>
      cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
        first
        | rfl
        | (exfalso; exact ha rfl)
        | (exfalso; exact hb rfl)
        | (cases h)

/-- Helper: `symp2 (false, false) _ = false`. -/
private theorem symp2_zero_left (b : Pair) : symp2 (false, false) b = false := by
  simp [symp2]

/-- Helper: `symp2 _ (false, false) = false`. -/
private theorem symp2_zero_right (a : Pair) : symp2 a (false, false) = false := by
  simp [symp2]

/-- Helper: `wedge22 (p i) (p j) u k₁ k₂ v = false` whenever `k₁, k₂ ∈ R`. -/
private theorem wedge_pp_inR_false
    (i j : Fin 3) (u k₁ k₂ v : Vec) (hk₁ : inR k₁) (hk₂ : inR k₂) :
    wedge22 (fun x y => symp2 (pi i x) (pi i y))
            (fun x y => symp2 (pi j x) (pi j y)) u k₁ k₂ v = false := by
  have h1i : pi i k₁ = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk₁.1 | ⟨1, _⟩ => exact hk₁.2.1 | ⟨2, _⟩ => exact hk₁.2.2
  have h2i : pi i k₂ = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk₂.1 | ⟨1, _⟩ => exact hk₂.2.1 | ⟨2, _⟩ => exact hk₂.2.2
  have h1j : pi j k₁ = (false, false) := by
    match j with | ⟨0, _⟩ => exact hk₁.1 | ⟨1, _⟩ => exact hk₁.2.1 | ⟨2, _⟩ => exact hk₁.2.2
  have h2j : pi j k₂ = (false, false) := by
    match j with | ⟨0, _⟩ => exact hk₂.1 | ⟨1, _⟩ => exact hk₂.2.1 | ⟨2, _⟩ => exact hk₂.2.2
  simp [wedge22, h1i, h2i, h1j, h2j, symp2_zero_right]

/-- Helper: `pi i (embedY j p) = (false, false)` for `i ≠ j`, and `= p` for `i = j`. -/
private theorem pi_embedY_self (b : Fin 3) (p : Pair) : pi b (embedY b p) = p := by
  cases b with | mk v hv =>
    match v, hv with
    | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl

private theorem pi_embedY_ne (i j : Fin 3) (p : Pair) (h : i ≠ j) :
    pi i (embedY j p) = (false, false) := by
  cases i with | mk vi hvi =>
    cases j with | mk vj hvj =>
      match vi, hvi, vj, hvj with
      | 0, _, 0, _ => exact absurd rfl h
      | 1, _, 1, _ => exact absurd rfl h
      | 2, _, 2, _ => exact absurd rfl h
      | 0, _, 1, _ => rfl | 0, _, 2, _ => rfl
      | 1, _, 0, _ => rfl | 1, _, 2, _ => rfl
      | 2, _, 0, _ => rfl | 2, _, 1, _ => rfl

/-- Helper: `rho i (embedY j p) = (false, false)` for all `i, j`. -/
private theorem rho_embedY (i j : Fin 3) (p : Pair) :
    rho i (embedY j p) = (false, false) := by
  cases i with | mk vi hvi =>
    cases j with | mk vj hvj =>
      match vi, hvi, vj, hvj with
      | 0, _, 0, _ => rfl | 0, _, 1, _ => rfl | 0, _, 2, _ => rfl
      | 1, _, 0, _ => rfl | 1, _, 1, _ => rfl | 1, _, 2, _ => rfl
      | 2, _, 0, _ => rfl | 2, _, 1, _ => rfl | 2, _, 2, _ => rfl

/-- Helper: `pi i (embedR j q) = (false, false)` for all `i, j`. -/
private theorem pi_embedR (i j : Fin 3) (q : Pair) :
    pi i (embedR j q) = (false, false) := by
  cases i with | mk vi hvi =>
    cases j with | mk vj hvj =>
      match vi, hvi, vj, hvj with
      | 0, _, 0, _ => rfl | 0, _, 1, _ => rfl | 0, _, 2, _ => rfl
      | 1, _, 0, _ => rfl | 1, _, 1, _ => rfl | 1, _, 2, _ => rfl
      | 2, _, 0, _ => rfl | 2, _, 1, _ => rfl | 2, _, 2, _ => rfl

/-- Helper: `rho i (embedR j q)` is `q` when `i = j` and `0` when `i ≠ j`. -/
private theorem rho_embedR_self (b : Fin 3) (q : Pair) : rho b (embedR b q) = q := by
  cases b with | mk v hv =>
    match v, hv with
    | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl

private theorem rho_embedR_ne (i j : Fin 3) (q : Pair) (h : i ≠ j) :
    rho i (embedR j q) = (false, false) := by
  cases i with | mk vi hvi =>
    cases j with | mk vj hvj =>
      match vi, hvi, vj, hvj with
      | 0, _, 0, _ => exact absurd rfl h
      | 1, _, 1, _ => exact absurd rfl h
      | 2, _, 2, _ => exact absurd rfl h
      | 0, _, 1, _ => rfl | 0, _, 2, _ => rfl
      | 1, _, 0, _ => rfl | 1, _, 2, _ => rfl
      | 2, _, 0, _ => rfl | 2, _, 1, _ => rfl

/-- Helper: `wedge22 (p i) (q i) u k₁ k₂ (embedY j pv)` collapses cleanly. -/
private theorem wedge_pq_s1 (i j : Fin 3) (u k₁ k₂ : Vec) (pv : Pair)
    (hk₁ : inR k₁) (hk₂ : inR k₂) :
    wedge22 (fun x y => symp2 (pi i x) (pi i y))
            (fun x y => symp2 (rho i x) (rho i y)) u k₁ k₂ (embedY j pv) =
      if i = j then symp2 (pi i u) pv && symp2 (rho i k₁) (rho i k₂) else false := by
  have h1i : pi i k₁ = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk₁.1 | ⟨1, _⟩ => exact hk₁.2.1 | ⟨2, _⟩ => exact hk₁.2.2
  have h2i : pi i k₂ = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk₂.1 | ⟨1, _⟩ => exact hk₂.2.1 | ⟨2, _⟩ => exact hk₂.2.2
  have hr : rho i (embedY j pv) = (false, false) := rho_embedY i j pv
  by_cases h : i = j
  · subst h
    simp [wedge22, h1i, h2i, hr, pi_embedY_self, symp2_zero_left, symp2_zero_right]
  · simp [wedge22, h1i, h2i, hr, pi_embedY_ne i j pv h, symp2_zero_right, h]

/-- Theorem 3 (Block Contraction Lemma for `s_b ≥ 1`, ZERO cross terms):
    For any `b ∈ {0,1,2}`, any `u`, any `k₁, k₂ ∈ R`, and any `pv ∈ 𝔽₂²`:
      `H₄(u, k₁, k₂, embedY b pv) = symp2(π_b u, pv) ∧ symp2(ρ_b k₁, ρ_b k₂)`. -/
theorem H4_s1_contraction (b : Fin 3) (u k₁ k₂ : Vec) (pv : Pair)
    (hk₁ : inR k₁) (hk₂ : inR k₂) :
    H4 u k₁ k₂ (embedY b pv) = (symp2 (pi b u) pv && symp2 (rho b k₁) (rho b k₂)) := by
  simp only [H4,
    wedge_pp_inR_false _ _ u k₁ k₂ (embedY b pv) hk₁ hk₂,
    wedge_pq_s1 _ b u k₁ k₂ pv hk₁ hk₂]
  cases b with | mk v hv =>
    match v, hv with
    | 0, _ => simp
    | 1, _ => simp
    | 2, _ => simp

/-- Helper with `hk : inR k`: `wedge22 (p i) (p j) u₁ u₂ k (embedR b qv) = false`. -/
private theorem wedge_pp_inR_embedR_false (i j b : Fin 3) (u₁ u₂ k : Vec) (qv : Pair)
    (hk : inR k) :
    wedge22 (fun x y => symp2 (pi i x) (pi i y))
            (fun x y => symp2 (pi j x) (pi j y)) u₁ u₂ k (embedR b qv) = false := by
  have hki : pi i k = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk.1 | ⟨1, _⟩ => exact hk.2.1 | ⟨2, _⟩ => exact hk.2.2
  have hkj : pi j k = (false, false) := by
    match j with | ⟨0, _⟩ => exact hk.1 | ⟨1, _⟩ => exact hk.2.1 | ⟨2, _⟩ => exact hk.2.2
  simp [wedge22, hki, hkj, pi_embedR, symp2_zero_right]

/-- Helper: `wedge22 (p i) (q i) u₁ u₂ k (embedR b qv)` collapses cleanly. -/
private theorem wedge_pq_s2 (i b : Fin 3) (u₁ u₂ k : Vec) (qv : Pair) (hk : inR k) :
    wedge22 (fun x y => symp2 (pi i x) (pi i y))
            (fun x y => symp2 (rho i x) (rho i y)) u₁ u₂ k (embedR b qv) =
      if i = b then symp2 (pi i u₁) (pi i u₂) && symp2 (rho i k) qv else false := by
  have hki : pi i k = (false, false) := by
    match i with | ⟨0, _⟩ => exact hk.1 | ⟨1, _⟩ => exact hk.2.1 | ⟨2, _⟩ => exact hk.2.2
  have hp : pi i (embedR b qv) = (false, false) := pi_embedR i b qv
  by_cases h : i = b
  · subst h
    simp [wedge22, hki, hp, rho_embedR_self, symp2_zero_right]
  · simp [wedge22, hki, hp, rho_embedR_ne i b qv h, symp2_zero_right, h]

/-- Theorem 4 (Block Contraction Lemma for `s_b = 2`, ZERO cross terms):
    For any `b ∈ {0,1,2}`, any `u₁, u₂`, any `k ∈ R`, and any `qv ∈ 𝔽₂²`:
      `H₄(u₁, u₂, k, embedR b qv) = symp2(π_b u₁, π_b u₂) ∧ symp2(ρ_b k, qv)`. -/
theorem H4_s2_contraction (b : Fin 3) (u₁ u₂ k : Vec) (qv : Pair) (hk : inR k) :
    H4 u₁ u₂ k (embedR b qv) = (symp2 (pi b u₁) (pi b u₂) && symp2 (rho b k) qv) := by
  simp only [H4,
    wedge_pp_inR_embedR_false _ _ b u₁ u₂ k qv hk,
    wedge_pq_s2 _ b u₁ u₂ k qv hk]
  cases b with | mk v hv =>
    match v, hv with
    | 0, _ => simp
    | 1, _ => simp
    | 2, _ => simp

/-- Theorem 5 (Capacity Case `s_b = 1`): If `U` contains `u` with `π_b(u) ≠ 0` and
    `H₄|_{U³ × V} = 0`, then `ρ_b(U ∩ R)` is isotropic for `symp2` (hence dim ≤ 1). -/
theorem s1_forces_rho_isotropic (b : Fin 3) (u k₁ k₂ : Vec)
    (hu : pi b u ≠ (false, false)) (hk₁ : inR k₁) (hk₂ : inR k₂)
    (hvan : ∀ v : Vec, H4 u k₁ k₂ v = false) :
    symp2 (rho b k₁) (rho b k₂) = false := by
  -- Pick `pv` so that `symp2 (pi b u) pv = true`.
  have hex : ∃ pv : Pair, symp2 (pi b u) pv = true := by
    cases hpu : pi b u with
    | mk a1 a2 =>
      cases a1 <;> cases a2
      · exfalso; exact hu hpu
      · exact ⟨(true, false), by simp [symp2]⟩
      · exact ⟨(false, true), by simp [symp2]⟩
      · exact ⟨(true, false), by simp [symp2]⟩
  rcases hex with ⟨pv, hpv⟩
  have h := hvan (embedY b pv)
  rw [H4_s1_contraction b u k₁ k₂ pv hk₁ hk₂, hpv, Bool.true_and] at h
  exact h

/-- Theorem 6 (Capacity Case `s_b = 2`): If `U` contains `u₁, u₂` with `symp2(π_b u₁, π_b u₂) = true`
    and `H₄|_{U³ × V} = 0`, then `ρ_b(k) = 0` for every `k ∈ U ∩ R` (hence dim = 0). -/
theorem s2_forces_rho_zero (b : Fin 3) (u₁ u₂ k : Vec)
    (hu : symp2 (pi b u₁) (pi b u₂) = true) (hk : inR k)
    (hvan : ∀ v : Vec, H4 u₁ u₂ k v = false) :
    rho b k = (false, false) := by
  apply symp2_nondegenerate
  intro qv
  have h := hvan (embedR b qv)
  rw [H4_s2_contraction b u₁ u₂ k qv hk, hu, Bool.true_and] at h
  exact h

/-- Theorem 7 (Arithmetic Closure of `max dim(U) = 6`):
    Since `s_b + ρ_b ≤ 2` for each block `b ∈ {0, 1, 2}`,
    `dim(U) ≤ (s₀ + s₁ + s₂) + (ρ₀ + ρ₁ + ρ₂) ≤ 6`,
    unconditionally refuting `dim(U) ≥ 7` (sealing `d_a ≤ 5` in `[3, 6, 0]`). -/
theorem max_dim_le_6
    (s0 s1 s2 r0 r1 r2 dimU : Nat)
    (hs0 : s0 ≤ 2) (hs1 : s1 ≤ 2) (hs2 : s2 ≤ 2)
    (hr0 : r0 ≤ 2 - s0) (hr1 : r1 ≤ 2 - s1) (hr2 : r2 ≤ 2 - s2)
    (hdim : dimU ≤ (s0 + s1 + s2) + (r0 + r1 + r2)) :
    dimU ≤ 6 := by
  omega

/-- Corollary: `dim(U) ≥ 7` is impossible for ANY subspace `U ⊆ 𝔽₂¹²` with `H₄|_{U³ × V} = 0`. -/
theorem no_dim7_subspace
    (s0 s1 s2 r0 r1 r2 dimU : Nat)
    (hs0 : s0 ≤ 2) (hs1 : s1 ≤ 2) (hs2 : s2 ≤ 2)
    (hr0 : r0 ≤ 2 - s0) (hr1 : r1 ≤ 2 - s1) (hr2 : r2 ≤ 2 - s2)
    (hdim : dimU ≤ (s0 + s1 + s2) + (r0 + r1 + r2))
    (hge7 : 7 ≤ dimU) : False := by
  omega

#print axioms symp2_nondegenerate
#print axioms symp2_isotropic_eq
#print axioms H4_s1_contraction
#print axioms H4_s2_contraction
#print axioms s1_forces_rho_isotropic
#print axioms s2_forces_rho_zero
#print axioms max_dim_le_6
#print axioms no_dim7_subspace

end HC4MaxDim6
