import Lane1_Rung3_PostnikovAndSplitObstructions

/-!
# Breakthrough Lane 1 · Rung-4 Obelisk Push: All-`(n, k)` `k`-Uniform Chiral Blindness (`∓1/2`), Non-Abelian Split-Bulk Impossibility & the Infinite Postnikov–Künneth `H^(r+4)` Tower (`∀ r : ℕ`)

Executes **Rung 4** of the four-question Obelisk Assumption-Stripping & Collision-Repair Algorithm,
resolving every surviving Rung-3 `Q4` frontier in full all-parameter / all-degree generality:

1. **All-`(n, k)` `k`-Uniform Chiral Tomographic Blindness & Constant `∓1/2` Signal Law
   (`kUniformProj_pure`, `kUniformProj_k_site_and_evenY_collision`,
   `kUniformProj_y0zk_trace_and_not_stabiliser`):**
   - Overturns the naive exponential-decay extrapolation `2^{-(n-k-1)}` by stripping the pole set
     to a codimension-2 dual-distance-`(k+1)` parity subspace `P_{n,k} = {par₁ = 0 ∧ par₂ = 0}` for
     **every `k ≥ 1` and every `n ≥ 2k + 1`**.
   - `kUniformProj n k false` and `kUniformProj n k true` are pure rank-1 density matrices that
     have **identical `|A|`-site reduced density matrices `Tr_{Aᶜ}(ρ_s)` on every subset `A ⊆ Fin n`
     of size `|A| ≤ k` simultaneously** (defeating all `∑_{j=0}^k C(n, j)` local `k`-body quantum
     tomographies) **and** collide across **all `(4^n + 2^n)/2` even-`Y` global Pauli words**.
   - Yet the single `(k+1)`-body chiral correlator `Y₀ ⊗ Z₁ ⊗ ⋯ ⊗ Z_k ⊗ I^{⊗(n-k-1)}` achieves a
     **constant `O(1)` expectation `∓1/2 ∉ {-1, 0, 1}` independent of both `n` and `k`**, proving
     non-stabiliserness against **every** `SignedStabiliser n L` on **every** `L ≤ V n`.
2. **Non-Abelian Split-Extension / Semidirect Bulk Impossibility & Order-24 Non-Abelian Dichotomy
   (`nonabelian_retract_trivial_iff`, `nonabelian_retract_commuting_braids_iff`,
   `order24_nonabelian_bulk_dichotomy`):**
   - Strips abelian split products `ℤ/n × M` to **arbitrary non-abelian split extensions / retracts**
     `(G, mul)` with `π : G → Fin n` and homomorphic section `ι : Fin n → G` (covering every
     semidirect product `K ⋊_φ ℤ/n`, wreath product `K ≀ ℤ/n`, etc.): `π^* w_k` is a non-abelian
     2-cochain coboundary mod `ℤ` iff `n ∣ k`, and possesses a braiding even on commuting triples
     iff `n ∣ 2k`.
   - Exhibits two non-abelian groups of **order 24** surjecting onto `ℤ/4` — split `S₃ × ℤ/4` vs
     non-split `ℤ/3 ⋊ ℤ/8` — proving `π^* w₁` fails on `S₃ × ℤ/4` while braiding globally across all
     `24³ = 13,824` triples on `ℤ/3 ⋊ ℤ/8`, separated by the section-invariant 12th-power carry
     `g^12 ≠ 1` across every lift of `1 ∈ ℤ/4`.
3. **All-Degree Eilenberg–Zilber Slant-Shuffle Chain Identity & Infinite Postnikov–Künneth Tower
   (`shuffleChain_coboundary_eq`, `coboundaryChain_cupLast_eq`, `infinite_postnikov_c76_tower`):**
   - Proves by pure structural induction on degree `d : ℕ` for **any** `(G, mul, one)` that
     shuffling `e = (one, true)` across the `(d+2)`-face bar coboundary `δ_{d+1} Ψ` equals
     `δ_d (shuffle_d Ψ)`, and cupping a `(d+1)`-cocycle with the `Bool` factor preserves `δ = 0` and
     inverts `shuffle`.
   - Closes the **entire infinite cohomology tower `∀ r : ℕ`**: on `TowerGroup r = Q₈ × C₂^(r+1)`
     (degree `r + 4 ≥ 4`), `towerCocycle r` is a valid `(r+4)`-cocycle (`δ_{r+5} = 0`), is **never**
     an `(r+3)`-cochain coboundary, and is separated across all `(r+3)`-cochain gauge shifts by the
     recursive `48 · (r+4)!/24`-simplex holonomy sensor `towerHolonomyBit r`.
-/

set_option autoImplicit false

namespace Lane1.Rung4

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open HexagonCohomology
open Lane1.Forcing
open Lane1.Rung2
open Lane1.Rung3

/-! ## 1. All-`(n, k)` `k`-Uniform Chiral Tomographic Blindness & Constant `∓1/2` Signal -/

section KUniformChiralHierarchy

def S1Set (n k : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun i : Fin n => i.val ≤ k)

def S2Set (n k : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun i : Fin n => k ≤ i.val ∧ i.val ≤ 2 * k)

def S12Set (n k : ℕ) : Finset (Fin n) :=
  Finset.univ.filter (fun i : Fin n => i.val < k ∨ (k < i.val ∧ i.val ≤ 2 * k))

lemma exists_mem_not_mem_of_card_lt {α : Type*} [DecidableEq α] {A S : Finset α}
    (h : A.card < S.card) : ∃ x ∈ S, x ∉ A := by
  by_contra hall
  have hsub : S ⊆ A := fun x hx => by
    by_contra hna
    exact hall ⟨x, hx, hna⟩
  exact Nat.lt_irrefl _ (lt_of_lt_of_le h (Finset.card_le_card hsub))

lemma card_S1Set_ge (n k : ℕ) (hn : 2 * k + 1 ≤ n) : k + 1 ≤ (S1Set n k).card := by
  let emb : Fin (k + 1) ↪ Fin n :=
    ⟨fun j => ⟨j.val, by omega⟩, fun a b h => by
      have hv := congrArg Fin.val h; dsimp at hv; exact Fin.ext hv⟩
  have hsub : Finset.map emb Finset.univ ⊆ S1Set n k := by
    intro i hi
    rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
    simp only [S1Set, Finset.mem_filter, Finset.mem_univ, true_and]
    change j.val ≤ k
    omega
  simpa using Finset.card_le_card hsub

lemma card_S2Set_ge (n k : ℕ) (hn : 2 * k + 1 ≤ n) : k + 1 ≤ (S2Set n k).card := by
  let emb : Fin (k + 1) ↪ Fin n :=
    ⟨fun j => ⟨k + j.val, by omega⟩, fun a b h => by
      dsimp at h; have hv := congrArg Fin.val h; dsimp at hv; exact Fin.ext (by omega)⟩
  have hsub : Finset.map emb Finset.univ ⊆ S2Set n k := by
    intro i hi
    rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
    simp only [S2Set, Finset.mem_filter, Finset.mem_univ, true_and]
    change k ≤ k + j.val ∧ k + j.val ≤ 2 * k
    omega
  simpa using Finset.card_le_card hsub

lemma card_S12Set_ge (n k : ℕ) (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    k + 1 ≤ (S12Set n k).card := by
  let emb : Fin (2 * k) ↪ Fin n :=
    ⟨fun j => ⟨if j.val < k then j.val else j.val + 1, by
        by_cases h : j.val < k <;> simp [h] <;> omega⟩,
     fun a b h => by
       dsimp at h
       have hv := congrArg Fin.val h
       dsimp at hv
       by_cases ha : a.val < k <;> by_cases hb : b.val < k <;> simp [ha, hb] at hv <;>
         exact Fin.ext (by omega)⟩
  have hsub : Finset.map emb Finset.univ ⊆ S12Set n k := by
    intro i hi
    rcases Finset.mem_map.mp hi with ⟨j, _, rfl⟩
    simp only [S12Set, Finset.mem_filter, Finset.mem_univ, true_and]
    change (if j.val < k then j.val else j.val + 1) < k ∨
      (k < (if j.val < k then j.val else j.val + 1) ∧
       (if j.val < k then j.val else j.val + 1) ≤ 2 * k)
    by_cases hj : j.val < k
    · left; simp only [hj, ↓reduceIte]
    · right; simp only [hj, ↓reduceIte]; omega
  have hcard : 2 * k ≤ (S12Set n k).card := by
    simpa using Finset.card_le_card hsub
  omega

def par1Z2 {n : ℕ} (k : ℕ) (x : Fin n → Bool) : ZMod 2 :=
  ∑ i ∈ S1Set n k, b2z (x i)

def par2Z2 {n : ℕ} (k : ℕ) (x : Fin n → Bool) : ZMod 2 :=
  ∑ i ∈ S2Set n k, b2z (x i)

def inKUniformPole {n : ℕ} (k : ℕ) (x : Fin n → Bool) : Bool :=
  decide (par1Z2 k x = 0 ∧ par2Z2 k x = 0)

lemma b2z_not (b : Bool) : b2z (!b) = b2z b + 1 := by
  cases b <;> decide

lemma sum_b2z_flipAt {n : ℕ} (T : Finset (Fin n)) (u : Fin n) (x : Fin n → Bool) :
    (∑ i ∈ T, b2z (flipAt u x i)) = (∑ i ∈ T, b2z (x i)) + (if u ∈ T then 1 else 0) := by
  by_cases hu : u ∈ T
  · simp only [hu, ↓reduceIte]
    rw [← Finset.add_sum_erase T _ hu, ← Finset.add_sum_erase T (fun i => b2z (x i)) hu]
    rw [flipAt_self, b2z_not]
    have hrest : (∑ i ∈ T.erase u, b2z (flipAt u x i)) = ∑ i ∈ T.erase u, b2z (x i) := by
      refine Finset.sum_congr rfl fun i hi => ?_
      rw [flipAt_of_ne u i (Finset.ne_of_mem_erase hi)]
    rw [hrest]
    ring
  · simp only [hu, ↓reduceIte, add_zero]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hne : i ≠ u := fun h => hu (h ▸ hi)
    rw [flipAt_of_ne u i hne]

lemma par1Z2_flipAt {n : ℕ} (k : ℕ) (u : Fin n) (x : Fin n → Bool) :
    par1Z2 k (flipAt u x) = par1Z2 k x + (if u ∈ S1Set n k then 1 else 0) :=
  sum_b2z_flipAt (S1Set n k) u x

lemma par2Z2_flipAt {n : ℕ} (k : ℕ) (u : Fin n) (x : Fin n → Bool) :
    par2Z2 k (flipAt u x) = par2Z2 k x + (if u ∈ S2Set n k then 1 else 0) :=
  sum_b2z_flipAt (S2Set n k) u x

/-- All-`(n, k)` `k`-uniform chiral phase vector: `(±i)` on `P_{n,k}` and `1` outside. -/
noncomputable def kUniformVec (n k : ℕ) (s : Bool) (x : Fin n → Bool) : ℂ :=
  if inKUniformPole k x then (if s then Complex.I else -Complex.I) else 1

lemma star_mul_kUniformVec (n k : ℕ) (s : Bool) (x : Fin n → Bool) :
    star (kUniformVec n k s x) * kUniformVec n k s x = 1 := by
  unfold kUniformVec
  cases inKUniformPole k x <;> cases s <;> simp

lemma kUniformVec_false_eq_star_true (n k : ℕ) (x : Fin n → Bool) :
    kUniformVec n k false x = star (kUniformVec n k true x) := by
  unfold kUniformVec
  cases inKUniformPole k x <;> simp

/-- Rank-1 pure density matrix of the `(n, k)` `k`-uniform chiral state. -/
noncomputable def kUniformProj (n k : ℕ) (s : Bool) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun x y => ((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s x * star (kUniformVec n k s y))

theorem kUniformProj_pure (n k : ℕ) (s : Bool) :
    (kUniformProj n k s).IsHermitian ∧
    kUniformProj n k s * kUniformProj n k s = kUniformProj n k s ∧
    (kUniformProj n k s).trace = 1 := by
  have hcard : (Fintype.card (Fin n → Bool) : ℂ) = (2 : ℂ) ^ n := by
    simp [Fintype.card_pi]
  have h2n : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · ext x y
    simp only [conjTranspose_apply, kUniformProj, of_apply, star_mul', star_inv₀, star_pow,
      star_ofNat, star_star]
    ring
  · ext x y
    simp only [Matrix.mul_apply, kUniformProj, of_apply]
    calc ∑ z : Fin n → Bool,
          (((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s x * star (kUniformVec n k s z))) *
            (((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s z * star (kUniformVec n k s y)))
        = ∑ _z : Fin n → Bool,
            (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
              (kUniformVec n k s x * star (kUniformVec n k s y)) := by
          refine Finset.sum_congr rfl fun z _ => ?_
          have hzz : star (kUniformVec n k s z) * kUniformVec n k s z = 1 :=
            star_mul_kUniformVec n k s z
          calc (((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s x * star (kUniformVec n k s z))) *
                (((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s z * star (kUniformVec n k s y)))
              = (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
                  (kUniformVec n k s x * (star (kUniformVec n k s z) * kUniformVec n k s z) *
                    star (kUniformVec n k s y)) := by ring
            _ = (((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
                  (kUniformVec n k s x * star (kUniformVec n k s y)) := by rw [hzz, mul_one]
      _ = ((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s x * star (kUniformVec n k s y)) := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard]
          field_simp [h2n]
  · simp only [Matrix.trace, Matrix.diag_apply, kUniformProj, of_apply]
    have hdiag : ∀ x : Fin n → Bool,
        ((2 : ℂ) ^ n)⁻¹ * (kUniformVec n k s x * star (kUniformVec n k s x)) = ((2 : ℂ) ^ n)⁻¹ := by
      intro x
      have hxx : kUniformVec n k s x * star (kUniformVec n k s x) = 1 := by
        rw [mul_comm]; exact star_mul_kUniformVec n k s x
      rw [hxx, mul_one]
    simp_rw [hdiag]
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard, mul_inv_cancel₀ h2n]

lemma kUniformVec_pair_diff {n : ℕ} (k : ℕ) (u v : Fin n → Bool) :
    kUniformVec n k true u * star (kUniformVec n k true v) -
      kUniformVec n k false u * star (kUniformVec n k false v) =
    (2 * Complex.I) *
      ((if inKUniformPole k u then (1 : ℂ) else 0) -
       (if inKUniformPole k v then (1 : ℂ) else 0)) := by
  unfold kUniformVec
  cases inKUniformPole k u <;> cases inKUniformPole k v
  · simp
  · simp; ring
  · simp; ring
  · simp

def flipCompPerm {n : ℕ} {A : Finset (Fin n)} (u : (Aᶜ : Finset (Fin n))) (b : Bool) :
    Equiv.Perm ((Aᶜ : Finset (Fin n)) → Bool) where
  toFun xB j := if j = u then xor b (xB j) else xB j
  invFun xB j := if j = u then xor b (xB j) else xB j
  left_inv xB := by
    funext j
    dsimp only
    by_cases hj : j = u
    · subst hj; simp only [↓reduceIte]; cases b <;> cases xB j <;> rfl
    · simp [hj]
  right_inv xB := by
    funext j
    dsimp only
    by_cases hj : j = u
    · subst hj; simp only [↓reduceIte]; cases b <;> cases xB j <;> rfl
    · simp [hj]

lemma merge_flipCompPerm {n : ℕ} (A : Finset (Fin n)) (yA : A → Bool)
    (u : (Aᶜ : Finset (Fin n))) (b : Bool) (xB : (Aᶜ : Finset (Fin n)) → Bool) :
    merge A yA (flipCompPerm u b xB) =
      if b then flipAt u.1 (merge A yA xB) else merge A yA xB := by
  cases b
  · funext i
    dsimp [flipCompPerm, merge]
    by_cases hi : i ∈ A
    · simp [hi]
    · simp only [hi, ↓reduceDIte]
      by_cases hu : (⟨i, Finset.mem_compl.mpr hi⟩ : (Aᶜ : Finset (Fin n))) = u <;> simp [hu]
  · funext i
    dsimp [flipCompPerm, merge, flipAt]
    by_cases hi : i ∈ A
    · have hne : i ≠ u.1 := fun h => (Finset.mem_compl.mp u.2) (h ▸ hi)
      simp [hi, hne]
    · simp only [hi, ↓reduceDIte]
      by_cases hu : i = u.1
      · have huA : u.1 ∉ A := Finset.mem_compl.mp u.2
        simp [hu, huA]
      · have hsub : (⟨i, Finset.mem_compl.mpr hi⟩ : (Aᶜ : Finset (Fin n))) ≠ u :=
          fun h => hu (congrArg Subtype.val h)
        simp [hu, hsub]

lemma sum_b2z_merge_shift {n : ℕ} (T A : Finset (Fin n)) (xA yA : A → Bool)
    (xB : (Aᶜ : Finset (Fin n)) → Bool) :
    (∑ i ∈ T, b2z (merge A yA xB i)) =
      (∑ i ∈ T, b2z (merge A xA xB i)) +
        ((∑ i ∈ T, b2z (merge A yA (fun _ => false) i)) -
         (∑ i ∈ T, b2z (merge A xA (fun _ => false) i))) := by
  have hdiff : ∀ i : Fin n,
      b2z (merge A yA xB i) - b2z (merge A xA xB i) =
        b2z (merge A yA (fun _ => false) i) - b2z (merge A xA (fun _ => false) i) := by
    intro i
    dsimp [merge]
    by_cases hi : i ∈ A <;> simp [hi]
  have hsum : (∑ i ∈ T, (b2z (merge A yA xB i) - b2z (merge A xA xB i))) =
      ∑ i ∈ T, (b2z (merge A yA (fun _ => false) i) - b2z (merge A xA (fun _ => false) i)) :=
    Finset.sum_congr rfl fun i _ => hdiff i
  simp only [Finset.sum_sub_distrib] at hsum
  calc (∑ i ∈ T, b2z (merge A yA xB i))
      = (∑ i ∈ T, b2z (merge A xA xB i)) +
          ((∑ i ∈ T, b2z (merge A yA xB i)) - (∑ i ∈ T, b2z (merge A xA xB i))) := by ring
    _ = (∑ i ∈ T, b2z (merge A xA xB i)) +
          ((∑ i ∈ T, b2z (merge A yA (fun _ => false) i)) -
           (∑ i ∈ T, b2z (merge A xA (fun _ => false) i))) := by rw [hsum]

/-- **All-`(n, k)` `k`-Site Tomographic & Even-`Y` Global Pauli Blindness (`∀ k ≥ 1, ∀ n ≥ 2k + 1`):**
1. For **every** subset `A ⊆ Fin n` of size `|A| ≤ k`, `partialTrace n A (kUniformProj n k false)`
   and `partialTrace n A (kUniformProj n k true)` are entrywise identical (`∑_{j=0}^k C(n, j)`
   simultaneous `k`-body quantum tomographies all collide!).
2. For **every** even-`Y` global Pauli word `v ∈ V n` (`yCount v % 2 = 0`), their expectations
   collide identically across all `(4^n + 2^n)/2` words. -/
theorem kUniformProj_k_site_and_evenY_collision {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    (∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (kUniformProj n k false) = partialTrace n A (kUniformProj n k true)) ∧
    (∀ (v : V n), yCount v % 2 = 0 →
      (kUniformProj n k false * pauliWord n v).trace =
        (kUniformProj n k true * pauliWord n v).trace) := by
  have htwo_z2 : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  refine ⟨?_, ?_⟩
  · intro A hA
    obtain ⟨w, hw12, hwA⟩ :=
      exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA (card_S12Set_ge n k hk hn))
    have hw_cases : w.val < k ∨ (k < w.val ∧ w.val ≤ 2 * k) :=
      (Finset.mem_filter.mp hw12).2
    -- Construct a single `Equiv.Perm ((Aᶜ) → Bool)` matching `(par1Z2, par2Z2)` for any `(xA, yA)`
    have hex_perm : ∀ xA yA : A → Bool,
        ∃ τ : Equiv.Perm ((Aᶜ : Finset (Fin n)) → Bool),
          ∀ xB : (Aᶜ : Finset (Fin n)) → Bool,
            inKUniformPole k (merge A yA (τ xB)) = inKUniformPole k (merge A xA xB) := by
      intro xA yA
      let δ₁ : ZMod 2 :=
        par1Z2 k (merge A yA (fun _ => false)) - par1Z2 k (merge A xA (fun _ => false))
      let δ₂ : ZMod 2 :=
        par2Z2 k (merge A yA (fun _ => false)) - par2Z2 k (merge A xA (fun _ => false))
      have hshift1 : ∀ xB, par1Z2 k (merge A yA xB) = par1Z2 k (merge A xA xB) + δ₁ :=
        fun xB => sum_b2z_merge_shift (S1Set n k) A xA yA xB
      have hshift2 : ∀ xB, par2Z2 k (merge A yA xB) = par2Z2 k (merge A xA xB) + δ₂ :=
        fun xB => sum_b2z_merge_shift (S2Set n k) A xA yA xB
      rcases hw_cases with hw1 | hw2
      · obtain ⟨v, hv2, hvA⟩ :=
          exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA (card_S2Set_ge n k hn))
        have hw_in1 : w ∈ S1Set n k := by simp [S1Set]; omega
        have hw_not2 : w ∉ S2Set n k := by simp [S2Set]; omega
        let u₁ : (Aᶜ : Finset (Fin n)) := ⟨v, Finset.mem_compl.mpr hvA⟩
        let u₂ : (Aᶜ : Finset (Fin n)) := ⟨w, Finset.mem_compl.mpr hwA⟩
        let b₁ : Bool := decide (δ₂ = 1)
        let δ₁' : ZMod 2 := δ₁ + (if b₁ then (if v ∈ S1Set n k then 1 else 0) else 0)
        let b₂ : Bool := decide (δ₁' = 1)
        refine ⟨(flipCompPerm u₁ b₁).trans (flipCompPerm u₂ b₂), fun xB => ?_⟩
        dsimp only [Equiv.trans_apply]
        have hstep1_p1 : par1Z2 k (merge A yA (flipCompPerm u₁ b₁ xB)) =
            par1Z2 k (merge A xA xB) + δ₁' := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂ with hd2 | hd2
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd2]; decide
            dsimp only [δ₁']
            rw [hb0]
            simp [hshift1]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd2]; decide
            dsimp only [δ₁', u₁]
            rw [hb1]
            simp only [↓reduceIte, par1Z2_flipAt, hshift1]; ring
        have hstep1_p2 : par2Z2 k (merge A yA (flipCompPerm u₁ b₁ xB)) =
            par2Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂ with hd2 | hd2
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd2]; decide
            simp [hb0, hshift2, hd2]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd2]; decide
            rw [hb1]
            dsimp only [u₁]
            simp [par2Z2_flipAt, hshift2, hv2, hd2, add_assoc, htwo_z2]
        have hp1 : par1Z2 k (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            par1Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁' with hd1 | hd1
          · have hb0 : b₂ = false := by dsimp [b₂]; rw [hd1]; decide
            simp [hb0, hstep1_p1, hd1]
          · have hb1 : b₂ = true := by dsimp [b₂]; rw [hd1]; decide
            rw [hb1]
            dsimp only [u₂]
            simp [par1Z2_flipAt, hstep1_p1, hw_in1, hd1, add_assoc, htwo_z2]
        have hp2 : par2Z2 k (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            par2Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          cases b₂ <;> dsimp only [u₂] <;> simp [par2Z2_flipAt, hstep1_p2, hw_not2]
        unfold inKUniformPole
        rw [hp1, hp2]
      · obtain ⟨v, hv1, hvA⟩ :=
          exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA (card_S1Set_ge n k hn))
        have hw_in2 : w ∈ S2Set n k := by simp [S2Set]; omega
        have hw_not1 : w ∉ S1Set n k := by simp [S1Set]; omega
        let u₁ : (Aᶜ : Finset (Fin n)) := ⟨v, Finset.mem_compl.mpr hvA⟩
        let u₂ : (Aᶜ : Finset (Fin n)) := ⟨w, Finset.mem_compl.mpr hwA⟩
        let b₁ : Bool := decide (δ₁ = 1)
        let δ₂' : ZMod 2 := δ₂ + (if b₁ then (if v ∈ S2Set n k then 1 else 0) else 0)
        let b₂ : Bool := decide (δ₂' = 1)
        refine ⟨(flipCompPerm u₁ b₁).trans (flipCompPerm u₂ b₂), fun xB => ?_⟩
        dsimp only [Equiv.trans_apply]
        have hstep1_p1 : par1Z2 k (merge A yA (flipCompPerm u₁ b₁ xB)) =
            par1Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁ with hd1 | hd1
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd1]; decide
            simp [hb0, hshift1, hd1]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd1]; decide
            rw [hb1]
            dsimp only [u₁]
            simp [par1Z2_flipAt, hshift1, hv1, hd1, add_assoc, htwo_z2]
        have hstep1_p2 : par2Z2 k (merge A yA (flipCompPerm u₁ b₁ xB)) =
            par2Z2 k (merge A xA xB) + δ₂' := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₁ with hd1 | hd1
          · have hb0 : b₁ = false := by dsimp [b₁]; rw [hd1]; decide
            dsimp only [δ₂']
            rw [hb0]
            simp [hshift2]
          · have hb1 : b₁ = true := by dsimp [b₁]; rw [hd1]; decide
            dsimp only [δ₂', u₁]
            rw [hb1]
            simp only [↓reduceIte, par2Z2_flipAt, hshift2]; ring
        have hp1 : par1Z2 k (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            par1Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          cases b₂ <;> dsimp only [u₂] <;> simp [par1Z2_flipAt, hstep1_p1, hw_not1]
        have hp2 : par2Z2 k (merge A yA (flipCompPerm u₂ b₂ (flipCompPerm u₁ b₁ xB))) =
            par2Z2 k (merge A xA xB) := by
          rw [merge_flipCompPerm]
          rcases zmod2_cases δ₂' with hd2 | hd2
          · have hb0 : b₂ = false := by dsimp [b₂]; rw [hd2]; decide
            simp [hb0, hstep1_p2, hd2]
          · have hb1 : b₂ = true := by dsimp [b₂]; rw [hd2]; decide
            rw [hb1]
            dsimp only [u₂]
            simp [par2Z2_flipAt, hstep1_p2, hw_in2, hd2, add_assoc, htwo_z2]
        unfold inKUniformPole
        rw [hp1, hp2]
    symm
    ext xA yA
    simp only [partialTrace_apply, kUniformProj, of_apply, ← Finset.mul_sum]
    congr 1
    rw [← sub_eq_zero, ← Finset.sum_sub_distrib]
    obtain ⟨τ, hτ⟩ := hex_perm xA yA
    simp_rw [kUniformVec_pair_diff, ← Finset.mul_sum, Finset.sum_sub_distrib]
    have heq_cnt : (∑ xB : (Aᶜ : Finset (Fin n)) → Bool,
          if inKUniformPole k (merge A yA xB) then (1 : ℂ) else 0) =
        ∑ xB : (Aᶜ : Finset (Fin n)) → Bool,
          if inKUniformPole k (merge A xA xB) then (1 : ℂ) else 0 := by
      rw [← Equiv.sum_comp τ]
      refine Finset.sum_congr rfl fun xB _ => ?_
      rw [hτ xB]
    rw [heq_cnt, sub_self, mul_zero]
  · intro v heven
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
        kUniformProj n k false x y = kUniformProj n k true y x := by
      intro x y
      simp only [kUniformProj, of_apply, kUniformVec_false_eq_star_true, star_star]
      ring
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
    rw [hconj_rho x y, hsym x y]

/-- `(k+1)`-body chiral Pauli word `Y₀ ⊗ Z₁ ⊗ ⋯ ⊗ Z_k ⊗ I^{⊗(n-k-1)}`. -/
def vY0Zk (n k : ℕ) : V n :=
  fun i =>
    if i.val = 0 then (1, 1)
    else if i.val ≤ k then (0, 1)
    else (0, 0)

def signOfZ2 (a : ZMod 2) : ℂ :=
  if a = 0 then 1 else -1

lemma signOfZ2_add (a b : ZMod 2) : signOfZ2 (a + b) = signOfZ2 a * signOfZ2 b := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    simp [signOfZ2]

lemma signOfZ2_sum {α : Type*} [DecidableEq α] (T : Finset α) (g : α → ZMod 2) :
    signOfZ2 (∑ i ∈ T, g i) = ∏ i ∈ T, signOfZ2 (g i) := by
  induction T using Finset.induction_on with
  | empty => simp [signOfZ2]
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.prod_insert ha, signOfZ2_add, ih]

lemma pauliWord_vY0Zk_entry {n k : ℕ} (hn1 : 1 ≤ n) (y x : Fin n → Bool) :
    pauliWord n (vY0Zk n k) y x =
      if y = flipAt ⟨0, hn1⟩ x then Complex.I * signOfZ2 (par1Z2 k x) else 0 := by
  by_cases hy : y = flipAt ⟨0, hn1⟩ x
  · subst hy
    simp only [↓reduceIte, pauliWord_apply]
    have hsub : S1Set n k ⊆ Finset.univ := Finset.subset_univ _
    rw [← Finset.prod_subset hsub]
    · have hi0 : (⟨0, hn1⟩ : Fin n) ∈ S1Set n k := by simp [S1Set]
      rw [← Finset.mul_prod_erase (S1Set n k) _ hi0]
      have h0 : pauli1Entry (vY0Zk n k ⟨0, hn1⟩) (flipAt ⟨0, hn1⟩ x ⟨0, hn1⟩) (x ⟨0, hn1⟩) =
          Complex.I * signOfZ2 (b2z (x ⟨0, hn1⟩)) := by
        simp only [vY0Zk, ↓reduceIte, flipAt_self]
        cases x ⟨0, hn1⟩ <;> simp [pauli1Entry, signOfZ2, b2z]
      have hrest : (∏ i ∈ (S1Set n k).erase ⟨0, hn1⟩,
            pauli1Entry (vY0Zk n k i) (flipAt ⟨0, hn1⟩ x i) (x i)) =
          ∏ i ∈ (S1Set n k).erase ⟨0, hn1⟩, signOfZ2 (b2z (x i)) := by
        refine Finset.prod_congr rfl fun i hi => ?_
        have hne : i ≠ ⟨0, hn1⟩ := Finset.ne_of_mem_erase hi
        have hval_ne : i.val ≠ 0 := fun hv => hne (Fin.ext hv)
        have hle : i.val ≤ k := (Finset.mem_filter.mp (Finset.mem_of_mem_erase hi)).2
        simp only [vY0Zk, hval_ne, hle, ↓reduceIte, flipAt_of_ne ⟨0, hn1⟩ i hne]
        cases x i <;> simp [pauli1Entry, signOfZ2, b2z]
      rw [h0, hrest, mul_assoc, Finset.mul_prod_erase (S1Set n k) (fun i => signOfZ2 (b2z (x i))) hi0,
        ← signOfZ2_sum]
      rfl
    · intro i _ hnot
      have hgt : ¬ (i.val ≤ k) := by
        intro hle; exact hnot (by simp [S1Set, hle])
      have hne0 : i.val ≠ 0 := by omega
      have hne_fin : i ≠ ⟨0, hn1⟩ := fun h => hne0 (congrArg Fin.val h)
      simp only [vY0Zk, hne0, hgt, ↓reduceIte, flipAt_of_ne ⟨0, hn1⟩ i hne_fin]
      cases x i <;> simp [pauli1Entry]
  · simp only [hy, ↓reduceIte, pauliWord_apply]
    have hex : ∃ i : Fin n, pauli1Entry (vY0Zk n k i) (y i) (x i) = 0 := by
      by_cases h0 : y ⟨0, hn1⟩ = !(x ⟨0, hn1⟩)
      · have hdiff : ∃ i : Fin n, i ≠ ⟨0, hn1⟩ ∧ y i ≠ x i := by
          by_contra hall
          apply hy
          funext i
          by_cases hi : i = ⟨0, hn1⟩
          · subst hi; simpa [flipAt] using h0
          · simp only [flipAt, hi, ↓reduceIte]
            by_contra hne_i
            exact hall ⟨i, hi, hne_i⟩
        obtain ⟨i, hi0, hyx⟩ := hdiff
        have hval0 : i.val ≠ 0 := fun hv => hi0 (Fin.ext hv)
        refine ⟨i, ?_⟩
        by_cases hle : i.val ≤ k
        · simp only [vY0Zk, hval0, hle, ↓reduceIte]
          cases h1 : y i <;> cases h2 : x i
          · exact False.elim (hyx (h1.trans h2.symm))
          · simp [pauli1Entry]
          · simp [pauli1Entry]
          · exact False.elim (hyx (h1.trans h2.symm))
        · simp only [vY0Zk, hval0, hle, ↓reduceIte]
          cases h1 : y i <;> cases h2 : x i
          · exact False.elim (hyx (h1.trans h2.symm))
          · simp [pauli1Entry]
          · simp [pauli1Entry]
          · exact False.elim (hyx (h1.trans h2.symm))
      · refine ⟨⟨0, hn1⟩, ?_⟩
        simp only [vY0Zk, ↓reduceIte]
        cases h1 : y ⟨0, hn1⟩ <;> cases h2 : x ⟨0, hn1⟩
        · simp [pauli1Entry]
        · exfalso; apply h0; rw [h1, h2]; rfl
        · exfalso; apply h0; rw [h1, h2]; rfl
        · simp [pauli1Entry]
    obtain ⟨i, hi⟩ := hex
    exact Finset.prod_eq_zero (f := fun j => pauli1Entry (vY0Zk n k j) (y j) (x j))
      (Finset.mem_univ i) hi

/-- **All-`(n, k)` Constant `∓1/2` Chiral Expectation & Non-Stabiliser Escape (`∀ k ≥ 1, ∀ n ≥ 2k + 1`):**
`tr(kUniformProj n k false * W_n(Y₀ Z₁ ⋯ Z_k)) = +1/2` and
`tr(kUniformProj n k true * W_n(Y₀ Z₁ ⋯ Z_k)) = -1/2` (**zero exponential decay**), escaping
`{-1, 0, 1}` and proving `kUniformProj n k s ≠ normProj S` for **every** `SignedStabiliser n L`. -/
theorem kUniformProj_y0zk_trace_and_not_stabiliser {n k : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    (kUniformProj n k false * pauliWord n (vY0Zk n k)).trace = (1 : ℂ) / 2 ∧
    (kUniformProj n k true * pauliWord n (vY0Zk n k)).trace = -((1 : ℂ) / 2) ∧
    ∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      kUniformProj n k s ≠ normProj S := by
  have hn1 : 1 ≤ n := by omega
  let i₀ : Fin n := ⟨0, hn1⟩
  let i₂ₖ : Fin n := ⟨2 * k, by omega⟩
  have hi0_in1 : i₀ ∈ S1Set n k := by simp [S1Set, i₀]
  have hi0_not2 : i₀ ∉ S2Set n k := by simp [S2Set, i₀]; omega
  have hi2k_in2 : i₂ₖ ∈ S2Set n k := by simp [S2Set, i₂ₖ]; omega
  have eval_s : ∀ s : Bool,
      (kUniformProj n k s * pauliWord n (vY0Zk n k)).trace =
        if s then -((1 : ℂ) / 2) else (1 : ℂ) / 2 := by
    intro s
    let f : (Fin n → Bool) → ℂ := fun x =>
      (kUniformVec n k s x * star (kUniformVec n k s (flipAt i₀ x))) *
        (Complex.I * signOfZ2 (par1Z2 k x))
    have htrace : (kUniformProj n k s * pauliWord n (vY0Zk n k)).trace =
        ((2 : ℂ) ^ n)⁻¹ * ∑ x : Fin n → Bool, f x := by
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, kUniformProj, of_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_eq_single (flipAt i₀ x)]
      · rw [pauliWord_vY0Zk_entry hn1]
        dsimp [f, i₀]
        simp only [↓reduceIte]
        ring
      · intro y _ hne
        rw [pauliWord_vY0Zk_entry hn1]
        dsimp [i₀] at hne
        simp [hne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ _))
    let T_z := Finset.univ.filter (fun x : Fin n → Bool => par2Z2 k x = 0)
    let T_nz := Finset.univ.filter (fun x : Fin n → Bool => ¬ (par2Z2 k x = 0))
    have hsplit : (∑ x : Fin n → Bool, f x) = (∑ x ∈ T_z, f x) + (∑ x ∈ T_nz, f x) := by
      dsimp [T_z, T_nz]
      exact (Finset.sum_filter_add_sum_filter_not Finset.univ (fun x => par2Z2 k x = 0) f).symm
    have hnz_zero : (∑ x ∈ T_nz, f x) = 0 := by
      refine complex_sum_eq_zero_of_involution T_nz (flipAt i₀) ?_ ?_ f ?_
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
        rw [par2Z2_flipAt]
        simp [hi0_not2, hx]
      · intro x _; exact flipAt_invol i₀ x
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx
        have hp2_flip : par2Z2 k (flipAt i₀ x) ≠ 0 := by
          rw [par2Z2_flipAt]; simp [hi0_not2, hx]
        have hpole1 : inKUniformPole k x = false :=
          decide_eq_false (fun h => hx h.2)
        have hpole2 : inKUniformPole k (flipAt i₀ x) = false :=
          decide_eq_false (fun h => hp2_flip h.2)
        dsimp [f]
        rw [flipAt_invol]
        unfold kUniformVec
        simp only [hpole1, hpole2, Bool.false_eq_true, ↓reduceIte, par1Z2_flipAt, hi0_in1,
          one_mul]
        rcases zmod2_cases (par1Z2 k x) with h1 | h1
        · rw [h1]; norm_num [signOfZ2]
        · rw [h1]; have h11 : (1 + 1 : ZMod 2) = 0 := by decide
          rw [h11]; norm_num [signOfZ2]
    have hz_const : ∀ x ∈ T_z, f x = if s then (-1 : ℂ) else 1 := by
      intro x hx
      simp only [T_z, Finset.mem_filter, Finset.mem_univ, true_and] at hx
      have hp2_flip : par2Z2 k (flipAt i₀ x) = 0 := by
        rw [par2Z2_flipAt]; simp [hi0_not2, hx]
      dsimp [f]
      rcases zmod2_cases (par1Z2 k x) with h1 | h1
      · have hp1_flip : par1Z2 k (flipAt i₀ x) = 1 := by
          rw [par1Z2_flipAt, h1]; simp [hi0_in1]
        have hpole1 : inKUniformPole k x = true := decide_eq_true ⟨h1, hx⟩
        have hpole2 : inKUniformPole k (flipAt i₀ x) = false :=
          decide_eq_false (fun h => one_ne_zero (hp1_flip.symm.trans h.1))
        unfold kUniformVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
      · have hp1_flip : par1Z2 k (flipAt i₀ x) = 0 := by
          rw [par1Z2_flipAt, h1]; simp only [hi0_in1, ↓reduceIte]; decide
        have hpole1 : inKUniformPole k x = false :=
          decide_eq_false (fun h => one_ne_zero (h1.symm.trans h.1))
        have hpole2 : inKUniformPole k (flipAt i₀ x) = true :=
          decide_eq_true ⟨hp1_flip, hp2_flip⟩
        unfold kUniformVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
    have hcard_eq : T_z.card = T_nz.card := by
      refine Finset.card_bij (fun x _ => flipAt i₂ₖ x) ?_ ?_ ?_
      · intro x hx
        simp only [T_z, T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
        rw [par2Z2_flipAt, hx]
        simp [hi2k_in2]
      · intro x₁ _ x₂ _ heq
        have := congrArg (flipAt i₂ₖ) heq
        rwa [flipAt_invol, flipAt_invol] at this
      · intro y hy
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hy
        refine ⟨flipAt i₂ₖ y, ?_, flipAt_invol i₂ₖ y⟩
        simp only [T_z, Finset.mem_filter, Finset.mem_univ, true_and]
        rw [par2Z2_flipAt]
        simp only [hi2k_in2, ↓reduceIte]
        rcases zmod2_cases (par2Z2 k y) with h0 | h1
        · exact False.elim (hy h0)
        · rw [h1]; decide
    have hcard_tot : T_z.card + T_nz.card = 2 ^ n := by
      have htot := Finset.card_filter_add_card_filter_not (s := Finset.univ)
        (fun x : Fin n → Bool => par2Z2 k x = 0)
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
    cases s <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> field_simp [hTz_ne]
  have hf := eval_s false
  have ht := eval_s true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hf, ht, ?_⟩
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

end KUniformChiralHierarchy

/-! ## 2. Non-Abelian Split-Extension Impossibility & Order-24 Non-Abelian Bulk Dichotomy -/

section NonAbelianBulkExtensions

/-- Non-abelian 2-cochain coboundary `(δ₃ B)(x, y, z)` on an arbitrary magma `(G, mul)`. -/
def cobMagma {G : Type*} (mul : G → G → G) (B : G → G → ℚ) (x y z : G) : ℚ :=
  B y z - B (mul x y) z + B x (mul y z) - B x y

def CohomologousMagma {G : Type*} (mul : G → G → G)
    (Ω₁ Ω₂ : G → G → G → ℚ) : Prop :=
  ∃ B : G → G → ℚ, ∀ x y z : G, ∃ m : ℤ, Ω₂ x y z - Ω₁ x y z - cobMagma mul B x y z = m

def H1Magma {G : Type*} (mul : G → G → G) (Ω : G → G → G → ℚ) (c : G → G → ℚ)
    (x y z : G) : ℚ :=
  Ω y z x + c x (mul y z) + Ω x y z - c x y - Ω y x z - c x z

def H2Magma {G : Type*} (mul : G → G → G) (Ω : G → G → G → ℚ) (c : G → G → ℚ)
    (x y z : G) : ℚ :=
  -Ω z x y + c (mul x y) z - Ω x y z - c x z + Ω x z y - c y z

/-- Weakest possible non-abelian braiding predicate: requires hexagon coherence mod `ℤ` only on
pairwise commuting triples (`xy = yx`, `xz = zx`, `yz = zy`). -/
def CommutingBraidsMagma {G : Type*} (mul : G → G → G) (Ω : G → G → G → ℚ) : Prop :=
  ∃ c : G → G → ℚ,
    ∀ x y z : G,
      mul x y = mul y x → mul x z = mul z x → mul y z = mul z y →
      (∃ m₁ : ℤ, H1Magma mul Ω c x y z = m₁) ∧
      (∃ m₂ : ℤ, H2Magma mul Ω c x y z = m₂)

/-- Stronger global braiding predicate across all triples in `(G, mul)`. -/
def GlobalBraidsMagma {G : Type*} (mul : G → G → G) (Ω : G → G → G → ℚ) : Prop :=
  ∃ c : G → G → ℚ,
    (∀ x y z : G, ∃ m : ℤ, H1Magma mul Ω c x y z = m) ∧
    (∀ x y z : G, ∃ m : ℤ, H2Magma mul Ω c x y z = m)

/-- **Universal Non-Abelian Split-Extension Cohomology Impossibility (`∀ (G, mul)` with Retract):**
for **any** non-abelian group/magma `(G, mul)` with homomorphism `π : G → Fin n` and homomorphic
section `ι : Fin n → G` (`π ∘ ι = id`, covering every semidirect product `K ⋊_φ ℤ/n`), pulling back
`w_k` along `π` trivializes mod `ℤ` on `(G, mul)` **if and only if** `(n : ℤ) ∣ k`. -/
theorem nonabelian_retract_trivial_iff {n : ℕ} (hn : 0 < n) {G : Type*}
    (mul : G → G → G) (π : G → Fin n) (ι : Fin n → G)
    (hπ : ∀ x y, π (mul x y) = π x + π y)
    (hι : ∀ a b, ι (a + b) = mul (ι a) (ι b))
    (hsec : ∀ a, π (ι a) = a) (k : ℤ) :
    CohomologousMagma mul (fun _ _ _ => 0) (fun x y z => w (n := n) k (π x) (π y) (π z)) ↔
      (n : ℤ) ∣ k := by
  have hbase : CohomologousModInt (w (n := n) 0) (w (n := n) k) ↔ (n : ℤ) ∣ k := by
    simpa only [sub_zero] using cohomologous_w_iff_dvd hn 0 k
  rw [← hbase]
  have hw0 : (w (n := n) 0) = fun _ _ _ => 0 := by funext a b d; simp [w_eq]
  constructor
  · rintro ⟨B, hB⟩
    refine ⟨fun a b => B (ι a) (ι b), fun a b d => ?_⟩
    obtain ⟨m, hm⟩ := hB (ι a) (ι b) (ι d)
    refine ⟨m, ?_⟩
    unfold cobMagma at hm
    unfold cob
    dsimp only at hm ⊢
    rw [hsec, hsec, hsec, ← hι a b, ← hι b d] at hm
    rw [hw0]
    exact hm
  · rintro ⟨β, hβ⟩
    refine ⟨fun x y => β (π x) (π y), fun x y z => ?_⟩
    obtain ⟨m, hm⟩ := hβ (π x) (π y) (π z)
    refine ⟨m, ?_⟩
    unfold cobMagma
    unfold cob at hm
    dsimp only at hm ⊢
    rw [hπ x y, hπ y z]
    rw [hw0] at hm
    exact hm

/-- **Universal Non-Abelian Split-Extension Braiding Impossibility (`∀ (G, mul)` with Retract):**
even requiring hexagon coherence mod `ℤ` **only on commuting triples** in `(G, mul)`, `π^* w_k`
braids on `(G, mul)` **if and only if** `(n : ℤ) ∣ 2 * k` (`Braids n k`). -/
theorem nonabelian_retract_commuting_braids_iff {n : ℕ} (hn : 0 < n) {G : Type*}
    (mul : G → G → G) (π : G → Fin n) (ι : Fin n → G)
    (hπ : ∀ x y, π (mul x y) = π x + π y)
    (hι : ∀ a b, ι (a + b) = mul (ι a) (ι b))
    (hsec : ∀ a, π (ι a) = a) (k : ℤ) :
    CommutingBraidsMagma mul (fun x y z => w (n := n) k (π x) (π y) (π z)) ↔
      (n : ℤ) ∣ 2 * k := by
  rw [← braids_iff n hn k]
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨fun a b => c (ι a) (ι b), fun a b d => ?_, fun a b d => ?_⟩
    · have hcomm : ∀ u v : Fin n, mul (ι u) (ι v) = mul (ι v) (ι u) := fun u v => by
        rw [← hι u v, ← hι v u, add_comm]
      obtain ⟨⟨m₁, hm₁⟩, _⟩ := hc (ι a) (ι b) (ι d) (hcomm a b) (hcomm a d) (hcomm b d)
      refine ⟨m₁, ?_⟩
      unfold H1Magma at hm₁
      dsimp only at hm₁
      rw [hsec, hsec, hsec, ← hι b d] at hm₁
      exact hm₁
    · have hcomm : ∀ u v : Fin n, mul (ι u) (ι v) = mul (ι v) (ι u) := fun u v => by
        rw [← hι u v, ← hι v u, add_comm]
      obtain ⟨_, ⟨m₂, hm₂⟩⟩ := hc (ι a) (ι b) (ι d) (hcomm a b) (hcomm a d) (hcomm b d)
      refine ⟨m₂, ?_⟩
      unfold H2Magma at hm₂
      dsimp only at hm₂
      rw [hsec, hsec, hsec, ← hι a b] at hm₂
      exact hm₂
  · rintro ⟨c, h1, h2⟩
    refine ⟨fun x y => c (π x) (π y), fun x y z _ _ _ => ?_⟩
    obtain ⟨m₁, hm₁⟩ := h1 (π x) (π y) (π z)
    obtain ⟨m₂, hm₂⟩ := h2 (π x) (π y) (π z)
    unfold H1Magma H2Magma
    dsimp only
    rw [hπ y z, hπ x y]
    exact ⟨⟨m₁, hm₁⟩, ⟨m₂, hm₂⟩⟩

/-- Concrete non-abelian order-24 split group `S₃ × ℤ/4` (`(ZMod 3 ⋊ ZMod 2) × Fin 4`). -/
abbrev S3xZ4 := ZMod 3 × ZMod 2 × Fin 4

def mulS3xZ4 (x y : S3xZ4) : S3xZ4 :=
  (x.1 + (if x.2.1 = 0 then y.1 else -y.1), x.2.1 + y.2.1, x.2.2 + y.2.2)

def oneS3xZ4 : S3xZ4 := (0, 0, 0)

def projS3xZ4 (x : S3xZ4) : Fin 4 := x.2.2

def secS3xZ4 (a : Fin 4) : S3xZ4 := (0, 0, a)

/-- Concrete non-abelian order-24 non-split group `Dic₆ = ℤ/3 ⋊ ℤ/8` (`ZMod 3 × Fin 8`). -/
abbrev Z3SemidirectZ8 := ZMod 3 × Fin 8

def mulZ3sZ8 (x y : Z3SemidirectZ8) : Z3SemidirectZ8 :=
  (x.1 + (if x.2.val % 2 = 0 then y.1 else -y.1), x.2 + y.2)

def oneZ3sZ8 : Z3SemidirectZ8 := (0, 0)

def projZ8 (x : Z3SemidirectZ8) : Fin 8 := x.2

def projZ3sZ8_toZ4 (x : Z3SemidirectZ8) : Fin 4 :=
  ⟨x.2.val % 4, Nat.mod_lt _ (by decide)⟩

def powMagma {G : Type*} (mul : G → G → G) (one : G) : ℕ → G → G
  | 0, _ => one
  | m + 1, g => mul g (powMagma mul one m g)

/-- **Order-24 Non-Abelian Bulk Dichotomy (`S₃ × ℤ/4` vs `ℤ/3 ⋊ ℤ/8` Over `ℤ/4`):**
1. Both `S₃ × ℤ/4` and `ℤ/3 ⋊ ℤ/8` are **non-abelian groups of order 24** surjecting onto `ℤ/4`.
2. On split non-abelian `S₃ × ℤ/4`, `π^* w₁` **neither trivializes nor braids even on commuting triples**,
   and **every** element `g ∈ S₃ × ℤ/4` satisfies `g^12 = 1`.
3. On non-split non-abelian `ℤ/3 ⋊ ℤ/8`, `π^* w₁` **possesses a global braiding across all `24³ = 13,824`
   triples**, and **every** lift `g` of `1 ∈ ℤ/4` satisfies `g^12 = (0, 4) ≠ 1`. -/
theorem order24_nonabelian_bulk_dichotomy :
    Fintype.card S3xZ4 = 24 ∧
    Fintype.card Z3SemidirectZ8 = 24 ∧
    (∃ x y : S3xZ4, mulS3xZ4 x y ≠ mulS3xZ4 y x) ∧
    (∃ x y : Z3SemidirectZ8, mulZ3sZ8 x y ≠ mulZ3sZ8 y x) ∧
    ¬ CohomologousMagma mulS3xZ4 (fun _ _ _ => 0)
        (fun x y z => w (n := 4) 1 (projS3xZ4 x) (projS3xZ4 y) (projS3xZ4 z)) ∧
    ¬ CommutingBraidsMagma mulS3xZ4
        (fun x y z => w (n := 4) 1 (projS3xZ4 x) (projS3xZ4 y) (projS3xZ4 z)) ∧
    GlobalBraidsMagma mulZ3sZ8
        (fun x y z => w (n := 4) 1 (projZ3sZ8_toZ4 x) (projZ3sZ8_toZ4 y) (projZ3sZ8_toZ4 z)) ∧
    (∀ g : S3xZ4, powMagma mulS3xZ4 oneS3xZ4 12 g = oneS3xZ4) ∧
    (∀ g : Z3SemidirectZ8, projZ3sZ8_toZ4 g = 1 →
      powMagma mulZ3sZ8 oneZ3sZ8 12 g ≠ oneZ3sZ8) := by
  have hcard1 : Fintype.card S3xZ4 = 24 := by decide
  have hcard2 : Fintype.card Z3SemidirectZ8 = 24 := by decide
  have hnonab1 : ∃ x y : S3xZ4, mulS3xZ4 x y ≠ mulS3xZ4 y x :=
    ⟨(1, 0, 0), (0, 1, 0), by decide⟩
  have hnonab2 : ∃ x y : Z3SemidirectZ8, mulZ3sZ8 x y ≠ mulZ3sZ8 y x :=
    ⟨(1, 0), (0, 1), by decide⟩
  have hπ1 : ∀ x y, projS3xZ4 (mulS3xZ4 x y) = projS3xZ4 x + projS3xZ4 y := fun _ _ => rfl
  have hι1 : ∀ a b, secS3xZ4 (a + b) = mulS3xZ4 (secS3xZ4 a) (secS3xZ4 b) := fun a b => by
    unfold secS3xZ4 mulS3xZ4; simp
  have hsec1 : ∀ a, projS3xZ4 (secS3xZ4 a) = a := fun _ => rfl
  have hno_triv : ¬ CohomologousMagma mulS3xZ4 (fun _ _ _ => 0)
      (fun x y z => w (n := 4) 1 (projS3xZ4 x) (projS3xZ4 y) (projS3xZ4 z)) := by
    rw [nonabelian_retract_trivial_iff (by decide : 0 < 4) mulS3xZ4 projS3xZ4 secS3xZ4 hπ1 hι1 hsec1 1]
    decide
  have hno_br : ¬ CommutingBraidsMagma mulS3xZ4
      (fun x y z => w (n := 4) 1 (projS3xZ4 x) (projS3xZ4 y) (projS3xZ4 z)) := by
    rw [nonabelian_retract_commuting_braids_iff (by decide : 0 < 4) mulS3xZ4 projS3xZ4 secS3xZ4 hπ1 hι1 hsec1 1]
    decide
  have hglob_br : GlobalBraidsMagma mulZ3sZ8
      (fun x y z => w (n := 4) 1 (projZ3sZ8_toZ4 x) (projZ3sZ8_toZ4 y) (projZ3sZ8_toZ4 z)) := by
    have hpull8 : BraidsCocycle (pullbackCocycle 2 4 (by decide) 1) :=
      (pullback_w_braids_iff 2 4 (by decide) (by decide) 1).mpr ⟨1, by ring⟩
    obtain ⟨c8, hc8_1, hc8_2⟩ := hpull8
    refine ⟨fun x y => c8 (projZ8 x) (projZ8 y), fun x y z => ?_, fun x y z => ?_⟩
    · obtain ⟨m, hm⟩ := hc8_1 (projZ8 x) (projZ8 y) (projZ8 z)
      exact ⟨m, hm⟩
    · obtain ⟨m, hm⟩ := hc8_2 (projZ8 x) (projZ8 y) (projZ8 z)
      exact ⟨m, hm⟩
  have hpow1_all : ∀ g : S3xZ4, powMagma mulS3xZ4 oneS3xZ4 12 g = oneS3xZ4 := by
    intro g
    rcases g with ⟨u, b, a⟩
    revert u b a
    decide +kernel
  have hpow2_all : ∀ g : Z3SemidirectZ8, projZ3sZ8_toZ4 g = 1 →
      powMagma mulZ3sZ8 oneZ3sZ8 12 g ≠ oneZ3sZ8 := by
    intro g
    rcases g with ⟨u, x⟩
    revert u x
    decide +kernel
  exact ⟨hcard1, hcard2, hnonab1, hnonab2, hno_triv, hno_br, hglob_br, hpow1_all, hpow2_all⟩

end NonAbelianBulkExtensions

/-! ## 3. All-Degree Slant-Shuffle Chain Identity & Infinite Postnikov–Künneth `H^(r+4)` Tower (`∀ r : ℕ`) -/

section InfinitePostnikovTower

/-- Right-nested bar `d`-simplex `(g₀, (g₁, ..., ()))` over `G : Type`. -/
@[reducible] def Chain (G : Type) : ℕ → Type
  | 0 => Unit
  | d + 1 => G × Chain G d

/-- Interior contractions plus drop-last face of the bar coboundary over `(G, mul)`. -/
def tailBoundary {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ}, (Chain G d → ZMod 2) → G → Chain G d → ZMod 2
  | 0, φ, _, _ => φ ()
  | _ + 1, φ, g₀, (g₁, rest) =>
      φ (mul g₀ g₁, rest) + tailBoundary mul (fun t => φ (g₀, t)) g₁ rest

/-- Unnormalized `(d+1)`-coboundary `δ φ` of a `ZMod 2`-valued `d`-cochain `φ` over `(G, mul)`. -/
def coboundaryChainZ2 {G : Type} (mul : G → G → G) {d : ℕ}
    (φ : Chain G d → ZMod 2) (c : Chain G (d + 1)) : ZMod 2 :=
  φ c.2 + tailBoundary mul φ c.1 c.2

lemma coboundaryChainZ2_add {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ} (φ₁ φ₂ : Chain G d → ZMod 2) (c : Chain G (d + 1)),
      coboundaryChainZ2 mul (fun x => φ₁ x + φ₂ x) c =
        coboundaryChainZ2 mul φ₁ c + coboundaryChainZ2 mul φ₂ c := by
  have htail : ∀ {d : ℕ} (φ₁ φ₂ : Chain G d → ZMod 2) (g₀ : G) (t : Chain G d),
      tailBoundary mul (fun x => φ₁ x + φ₂ x) g₀ t =
        tailBoundary mul φ₁ g₀ t + tailBoundary mul φ₂ g₀ t := by
    intro d
    induction d with
    | zero => intro φ₁ φ₂ _ (); rfl
    | succ m ih =>
      intro φ₁ φ₂ g₀ ⟨g₁, rest⟩
      simp only [tailBoundary, ih]
      ring
  intro d φ₁ φ₂ ⟨g₀, tail⟩
  simp only [coboundaryChainZ2, htail]
  ring

lemma coboundaryChainZ2_step {G : Type} (mul : G → G → G) {d : ℕ}
    (Ψ : Chain G (d + 1) → ZMod 2) (x₀ x₁ : G) (r : Chain G d) :
    coboundaryChainZ2 mul Ψ (x₀, (x₁, r)) =
      Ψ (x₁, r) + Ψ (mul x₀ x₁, r) +
        coboundaryChainZ2 mul (fun s => Ψ (x₀, s)) (x₁, r) + Ψ (x₀, r) := by
  simp only [coboundaryChainZ2, tailBoundary]
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  have hcancel : Ψ (x₀, r) + Ψ (x₀, r) = 0 := htwo _
  calc Ψ (x₁, r) + (Ψ (mul x₀ x₁, r) + tailBoundary mul (fun t => Ψ (x₀, t)) x₁ r)
      = Ψ (x₁, r) + Ψ (mul x₀ x₁, r) +
          (Ψ (x₀, r) + tailBoundary mul (fun t => Ψ (x₀, t)) x₁ r) + Ψ (x₀, r) := by
        linear_combination -hcancel
    _ = Ψ (x₁, r) + Ψ (mul x₀ x₁, r) +
          coboundaryChainZ2 mul (fun s => Ψ (x₀, s)) (x₁, r) + Ψ (x₀, r) := rfl

/-- Embeds a `d`-simplex on `G` into `G × Bool` via `g ↦ (g, false)`. -/
def liftChainFalse {G : Type} : ∀ {d : ℕ}, Chain G d → Chain (G × Bool) d
  | 0, _ => ()
  | _ + 1, (g, rest) => ((g, false), liftChainFalse rest)

lemma coboundaryChainZ2_liftFalse {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ} (Φ : Chain (G × Bool) d → ZMod 2) (c : Chain G (d + 1)),
      coboundaryChainZ2 (mulProdBool mul) Φ (liftChainFalse c) =
        coboundaryChainZ2 mul (fun s => Φ (liftChainFalse s)) c := by
  have htail : ∀ {d : ℕ} (Φ : Chain (G × Bool) d → ZMod 2) (g₀ : G) (t : Chain G d),
      tailBoundary (mulProdBool mul) Φ (g₀, false) (liftChainFalse t) =
        tailBoundary mul (fun s => Φ (liftChainFalse s)) g₀ t := by
    intro d
    induction d with
    | zero => intro Φ _ (); rfl
    | succ m ih =>
      intro Φ g₀ ⟨g₁, rest⟩
      dsimp only [liftChainFalse, tailBoundary]
      have hmul : mulProdBool mul (g₀, false) (g₁, false) = (mul g₀ g₁, false) := rfl
      rw [hmul, ih (fun t => Φ ((g₀, false), t)) g₁ rest]
  intro d Φ ⟨g₀, tail⟩
  dsimp only [liftChainFalse, coboundaryChainZ2]
  rw [htail]

/-- All-degree Eilenberg–Zilber shuffle pairing inserting `e = (one, true)` across all `d + 1` slots. -/
def shuffleChainZ2 {G : Type} (one : G) :
    ∀ {d : ℕ}, (Chain (G × Bool) (d + 1) → ZMod 2) → Chain G d → ZMod 2
  | 0, Φ, _ => Φ ((one, true), ())
  | _ + 1, Φ, (g, rest) =>
      Φ ((one, true), liftChainFalse (g, rest)) +
        shuffleChainZ2 one (fun t => Φ ((g, false), t)) rest

lemma shuffleChainZ2_add {G : Type} (one : G) :
    ∀ {d : ℕ} (Φ₁ Φ₂ : Chain (G × Bool) (d + 1) → ZMod 2) (c : Chain G d),
      shuffleChainZ2 one (fun x => Φ₁ x + Φ₂ x) c =
        shuffleChainZ2 one Φ₁ c + shuffleChainZ2 one Φ₂ c := by
  intro d
  induction d with
  | zero => intro Φ₁ Φ₂ (); rfl
  | succ m ih =>
    intro Φ₁ Φ₂ ⟨g, rest⟩
    simp only [shuffleChainZ2, ih]
    ring

/-- **All-Degree Symbolic Eilenberg–Zilber Slant-Shuffle Chain Identity (`∀ d : ℕ`):**
for **every** degree `d : ℕ` and **every** `(G, mul, one)` with `1 · x = x = x · 1`, shuffling
`e = (one, true)` across `δ_{d+1} Ψ` equals `δ_d (shuffle_d Ψ)`. -/
theorem shuffleChain_coboundary_eq {G : Type} (mul : G → G → G) (one : G)
    (hone_l : ∀ x, mul one x = x) (hone_r : ∀ x, mul x one = x) :
    ∀ {d : ℕ} (Ψ : Chain (G × Bool) (d + 1) → ZMod 2) (c : Chain G (d + 1)),
      shuffleChainZ2 one (coboundaryChainZ2 (mulProdBool mul) Ψ) c =
        coboundaryChainZ2 mul (shuffleChainZ2 one Ψ) c := by
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  intro d
  induction d with
  | zero =>
    intro Ψ ⟨g₀, ()⟩
    dsimp only [shuffleChainZ2, liftChainFalse, coboundaryChainZ2, tailBoundary]
    have hml : mulProdBool mul (one, true) (g₀, false) = (g₀, true) :=
      Prod.ext (hone_l g₀) rfl
    have hmr : mulProdBool mul (g₀, false) (one, true) = (g₀, true) :=
      Prod.ext (hone_r g₀) rfl
    rw [hml, hmr]
    have h1 := htwo (Ψ ((g₀, false), ()))
    have h2 := htwo (Ψ ((g₀, true), ()))
    have h3 := htwo (Ψ ((one, true), ()))
    linear_combination h1 + h2
  | succ m ih =>
    intro Ψ ⟨g₀, ⟨g₁, rest⟩⟩
    have hml : mulProdBool mul (one, true) (g₀, false) = (g₀, true) :=
      Prod.ext (hone_l g₀) rfl
    have hmr : mulProdBool mul (g₀, false) (one, true) = (g₀, true) :=
      Prod.ext (hone_r g₀) rfl
    -- Expand `shuffleChainZ2` two levels on LHS (`e` at slot 0, slot 1, and slots ≥ 2)
    have hlhs_expand :
        shuffleChainZ2 one (coboundaryChainZ2 (mulProdBool mul) Ψ) (g₀, (g₁, rest)) =
          coboundaryChainZ2 (mulProdBool mul) Ψ ((one, true), ((g₀, false), liftChainFalse (g₁, rest))) +
          coboundaryChainZ2 (mulProdBool mul) Ψ ((g₀, false), ((one, true), liftChainFalse (g₁, rest))) +
          shuffleChainZ2 one
            (fun r => coboundaryChainZ2 (mulProdBool mul) Ψ ((g₀, false), ((g₁, false), r))) rest := by
      dsimp only [shuffleChainZ2, liftChainFalse]
      ring
    rw [hlhs_expand]
    rw [coboundaryChainZ2_step (mulProdBool mul) Ψ (one, true) (g₀, false) (liftChainFalse (g₁, rest)),
        coboundaryChainZ2_step (mulProdBool mul) Ψ (g₀, false) (one, true) (liftChainFalse (g₁, rest)),
        hml, hmr]
    have hstep_inner :
        (fun r => coboundaryChainZ2 (mulProdBool mul) Ψ ((g₀, false), ((g₁, false), r))) =
          fun r =>
            (Ψ ((g₁, false), r) + Ψ ((mul g₀ g₁, false), r)) +
            (coboundaryChainZ2 (mulProdBool mul) (fun s => Ψ ((g₀, false), s)) ((g₁, false), r) +
             Ψ ((g₀, false), r)) := by
      funext r
      rw [coboundaryChainZ2_step]
      have hmul : mulProdBool mul (g₀, false) (g₁, false) = (mul g₀ g₁, false) := rfl
      rw [hmul]
      ring
    rw [hstep_inner, shuffleChainZ2_add, shuffleChainZ2_add, shuffleChainZ2_add]
    -- Use `ih` on `Ψ' := fun s => Ψ ((g₀, false), s)` at `(g₁, rest)`
    have hih := ih (fun s => Ψ ((g₀, false), s)) (g₁, rest)
    dsimp only [shuffleChainZ2] at hih
    -- Pull back `coboundaryChainZ2 (mulProdBool mul) (fun s => Ψ ((one, true), s))` along `liftChainFalse`
    have hlift_e :
        coboundaryChainZ2 (mulProdBool mul) (fun s => Ψ ((one, true), s))
            ((g₀, false), liftChainFalse (d := m + 1) (g₁, rest)) =
          Ψ ((one, true), liftChainFalse (d := m + 1) (g₁, rest)) +
          Ψ ((one, true), liftChainFalse (d := m + 1) (mul g₀ g₁, rest)) +
          coboundaryChainZ2 mul
            (fun t => Ψ ((one, true), ((g₀, false), liftChainFalse t))) (g₁, rest) +
          Ψ ((one, true), ((g₀, false), liftChainFalse rest)) := by
      have h1 : ((g₀, false), liftChainFalse (d := m + 1) (g₁, rest)) =
          liftChainFalse (d := m + 2) (g₀, (g₁, rest)) := rfl
      rw [h1, coboundaryChainZ2_liftFalse, coboundaryChainZ2_step]
      rfl
    rw [hlift_e]
    -- Expand RHS `coboundaryChainZ2 mul (shuffleChainZ2 one Ψ) (g₀, (g₁, rest))`
    rw [coboundaryChainZ2_step mul (shuffleChainZ2 one Ψ) g₀ g₁ rest]
    have hsh_g0 :
        (fun s => shuffleChainZ2 one Ψ (g₀, s)) =
          fun s =>
            Ψ ((one, true), ((g₀, false), liftChainFalse s)) +
            shuffleChainZ2 one (fun t => Ψ ((g₀, false), t)) s := by
      funext s; rfl
    rw [hsh_g0, coboundaryChainZ2_add]
    dsimp only [shuffleChainZ2, liftChainFalse] at hih ⊢
    have hc1 := htwo (Ψ ((g₀, false), (g₁, false), liftChainFalse rest))
    have hc2 := htwo (Ψ ((g₀, true), (g₁, false), liftChainFalse rest))
    have hc3 := htwo (Ψ ((one, true), (g₁, false), liftChainFalse rest))
    linear_combination hc1 + hc2 + hc3 + hih

/-- Cups a `(d+1)`-cochain `φ` on `G` with the `Bool` projection on the final `(d+2)`-nd factor. -/
def cupLast {G : Type} :
    ∀ {d : ℕ}, (Chain G (d + 1) → ZMod 2) → Chain (G × Bool) (d + 2) → ZMod 2
  | 0, φ, (x₀, (x₁, _)) => φ (x₀.1, ()) * b2z x₁.2
  | _ + 1, φ, (x₀, rest) => cupLast (fun t => φ (x₀.1, t)) rest

/-- **All-Degree Künneth Cup-Product Cocycle Preservation (`∀ d : ℕ`):**
`δ (cupLast φ) = cupLast (δ φ)`; in particular, if `δ φ = 0`, then `δ (cupLast φ) = 0`. -/
theorem coboundaryChain_cupLast_eq {G : Type} (mul : G → G → G) :
    ∀ {d : ℕ} (φ : Chain G (d + 1) → ZMod 2) (c : Chain (G × Bool) (d + 3)),
      coboundaryChainZ2 (mulProdBool mul) (cupLast φ) c =
        cupLast (coboundaryChainZ2 mul φ) c := by
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  intro d
  induction d with
  | zero =>
    intro φ ⟨x₀, ⟨x₁, ⟨x₂, _⟩⟩⟩
    dsimp only [coboundaryChainZ2, tailBoundary, cupLast, mulProdBool]
    rw [b2z_xor]
    have hc := htwo (φ (x₀.1, ()) * b2z x₁.2)
    linear_combination hc
  | succ m ih =>
    intro φ ⟨x₀, ⟨x₁, rest⟩⟩
    rcases rest with ⟨x₂, tail⟩
    rw [coboundaryChainZ2_step (mulProdBool mul) (cupLast φ) x₀ x₁ (x₂, tail)]
    have hfun : (fun s => cupLast φ (x₀, s)) = cupLast (fun t => φ (x₀.1, t)) := by
      funext s; rfl
    rw [hfun, ih (fun t => φ (x₀.1, t)) (x₁, (x₂, tail))]
    have hrhs : cupLast (coboundaryChainZ2 mul φ) (x₀, (x₁, (x₂, tail))) =
        cupLast (fun t => coboundaryChainZ2 mul φ (x₀.1, t)) (x₁, (x₂, tail)) := rfl
    rw [hrhs]
    have hstep_g :
        (fun t => coboundaryChainZ2 mul φ (x₀.1, t)) =
          fun t : Chain G (m + 2) =>
            (φ t + φ (mul x₀.1 t.1, t.2)) +
              (coboundaryChainZ2 mul (fun s => φ (x₀.1, s)) t + φ (x₀.1, t.2)) := by
      funext ⟨g₁, r⟩
      rw [coboundaryChainZ2_step mul φ x₀.1 g₁ r]
      ring
    have hcup_add : ∀ {k : ℕ} (α β : Chain G (k + 1) → ZMod 2) (u : Chain (G × Bool) (k + 2)),
        cupLast (fun t => α t + β t) u = cupLast α u + cupLast β u := by
      intro k
      induction k with
      | zero => intro α β ⟨u₀, ⟨u₁, _⟩⟩; dsimp [cupLast]; ring
      | succ j ihk => intro α β ⟨u₀, urest⟩; dsimp [cupLast]; exact ihk _ _ urest
    rw [hstep_g, hcup_add, hcup_add, hcup_add]
    dsimp only [cupLast, mulProdBool]
    ring

/-- **All-Degree Slant-Shuffle Inversion of `cupLast` (`∀ d : ℕ`):**
shuffling `e = (one, true)` across `cupLast φ` recovers `φ` identically. -/
theorem shuffleChain_cupLast_eq {G : Type} (one : G) :
    ∀ {d : ℕ} (φ : Chain G (d + 1) → ZMod 2) (c : Chain G (d + 1)),
      shuffleChainZ2 one (cupLast φ) c = φ c := by
  have hzero_false : ∀ {k : ℕ} (ψ : Chain G (k + 1) → ZMod 2) (u : Chain G (k + 2)),
      cupLast ψ (liftChainFalse u) = 0 := by
    intro k
    induction k with
    | zero => intro ψ ⟨g₀, ⟨g₁, _⟩⟩; simp [liftChainFalse, cupLast, b2z]
    | succ j ihk => intro ψ ⟨g₀, urest⟩; exact ihk (fun t => ψ (g₀, t)) urest
  intro d
  induction d with
  | zero =>
    intro φ ⟨g₀, u⟩
    cases u
    dsimp only [shuffleChainZ2, liftChainFalse, cupLast, b2z]
    simp
  | succ m ih =>
    intro φ ⟨g₀, ⟨g₁, rest⟩⟩
    dsimp only [shuffleChainZ2]
    have he0 : cupLast φ ((one, true), liftChainFalse (g₀, (g₁, rest))) = 0 := by
      dsimp only [liftChainFalse, cupLast]
      exact hzero_false (fun t => φ (one, t)) (g₀, (g₁, rest))
    rw [he0, zero_add]
    exact ih (fun t => φ (g₀, t)) (g₁, rest)

/-- Infinite Postnikov host group tower `TowerGroup 0 = Q₈ × C₂`, `TowerGroup (r+1) = TowerGroup r × C₂`. -/
@[reducible] def TowerGroup : ℕ → Type
  | 0 => Q8xC2
  | r + 1 => TowerGroup r × Bool

def towerMul : ∀ (r : ℕ), TowerGroup r → TowerGroup r → TowerGroup r
  | 0 => mulQ8xC2
  | r + 1 => mulProdBool (towerMul r)

def towerOne : ∀ (r : ℕ), TowerGroup r
  | 0 => oneQ8xC2
  | r + 1 => (towerOne r, false)

lemma towerMul_one_left (r : ℕ) : ∀ x : TowerGroup r, towerMul r (towerOne r) x = x := by
  induction r with
  | zero => exact mulQ8xC2_one_left
  | succ r ih =>
    rintro ⟨g, b⟩
    exact Prod.ext (ih g) (Bool.false_xor b)

lemma towerMul_one_right (r : ℕ) : ∀ x : TowerGroup r, towerMul r x (towerOne r) = x := by
  induction r with
  | zero => exact mulQ8xC2_one_right
  | succ r ih =>
    rintro ⟨g, b⟩
    exact Prod.ext (ih g) (Bool.xor_false b)

/-- Infinite Postnikov `((3+r)+1)`-cocycle tower `X ⌣ X ⌣ Y ⌣ E₀ ⌣ E₁ ⌣ ⋯ ⌣ E_r` (`∀ r : ℕ`). -/
def towerCocycle : ∀ (r : ℕ), Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2
  | 0, (g, (h, (k, (l, _)))) => b2z (c76CocycleBit g h k l)
  | r + 1, c => cupLast (d := 3 + r) (towerCocycle r) c

/-- Recursive `48 · (4+r)!/24`-simplex `((3+r)+1)`-cycle holonomy pairing (`∀ r : ℕ`). -/
def towerHolonomyZ2 : ∀ (r : ℕ), (Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2) → ZMod 2
  | 0, φ =>
      ∑ idx : Fin 48,
        let q := c76Quad48 idx
        φ (q.1, (q.2.1, (q.2.2.1, (q.2.2.2, ()))))
  | r + 1, Φ => towerHolonomyZ2 r (shuffleChainZ2 (d := (3 + r) + 1) (towerOne r) Φ)

def towerHolonomyBit (r : ℕ) (Φ : Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2) : Bool :=
  decide (towerHolonomyZ2 r Φ = 1)

lemma towerHolonomyZ2_add (r : ℕ)
    (Φ₁ Φ₂ : Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2) :
    towerHolonomyZ2 r (fun c => Φ₁ c + Φ₂ c) =
      towerHolonomyZ2 r Φ₁ + towerHolonomyZ2 r Φ₂ := by
  induction r with
  | zero =>
    dsimp only [towerHolonomyZ2]
    rw [← Finset.sum_add_distrib]
  | succ r ih =>
    dsimp only [towerHolonomyZ2]
    have hsh : shuffleChainZ2 (d := (3 + r) + 1) (towerOne r) (fun c => Φ₁ c + Φ₂ c) =
        fun u =>
          shuffleChainZ2 (d := (3 + r) + 1) (towerOne r) Φ₁ u +
          shuffleChainZ2 (d := (3 + r) + 1) (towerOne r) Φ₂ u := by
      funext u; exact shuffleChainZ2_add (towerOne r) Φ₁ Φ₂ u
    exact (congrArg (towerHolonomyZ2 r) hsh).trans (ih _ _)

/-- **Infinite Postnikov–Künneth `H^((3+r)+1)(Q₈ × C₂^(r+1), 𝔽₂)` Obstruction Tower (`∀ r : ℕ`):**
at **every** Postnikov degree `d = (3 + r) + 1 ≥ 4` (`r = 0, 1, 2, 3, ..., ∞`):
1. `towerCocycle r` has identically vanishing `(((3+r)+1)+1)`-coboundary,
2. `towerHolonomyZ2 r` vanishes on **every** `(3+r)`-cochain coboundary `δ Ψ`,
3. `towerHolonomyZ2 r (towerCocycle r) = 1` (`towerHolonomyBit r (towerCocycle r) = true`),
4. `towerCocycle r` is **never** an `(3+r)`-cochain coboundary (`[C₇₆^(r)] ≠ 0 ∈ H^((3+r)+1)`),
5. `towerHolonomyBit r` is invariant under arbitrary `Φ ↦ Φ + δ Ψ` `(3+r)`-cochain gauge shifts. -/
theorem infinite_postnikov_c76_tower (r : ℕ) :
    (∀ c : Chain (TowerGroup r) (((3 + r) + 1) + 1),
      coboundaryChainZ2 (towerMul r) (towerCocycle r) c = 0) ∧
    (∀ Ψ : Chain (TowerGroup r) (3 + r) → ZMod 2,
      towerHolonomyZ2 r (coboundaryChainZ2 (towerMul r) Ψ) = 0) ∧
    towerHolonomyZ2 r (towerCocycle r) = 1 ∧
    (¬ ∃ Ψ : Chain (TowerGroup r) (3 + r) → ZMod 2,
      ∀ c : Chain (TowerGroup r) ((3 + r) + 1),
        coboundaryChainZ2 (towerMul r) Ψ c = towerCocycle r c) ∧
    (∀ (Φ : Chain (TowerGroup r) ((3 + r) + 1) → ZMod 2)
       (Ψ : Chain (TowerGroup r) (3 + r) → ZMod 2),
      towerHolonomyBit r (fun c => Φ c + coboundaryChainZ2 (towerMul r) Ψ c) =
        towerHolonomyBit r Φ) := by
  have hcore :
      (∀ c : Chain (TowerGroup r) (((3 + r) + 1) + 1),
        coboundaryChainZ2 (towerMul r) (towerCocycle r) c = 0) ∧
      (∀ Ψ : Chain (TowerGroup r) (3 + r) → ZMod 2,
        towerHolonomyZ2 r (coboundaryChainZ2 (towerMul r) Ψ) = 0) ∧
      towerHolonomyZ2 r (towerCocycle r) = 1 := by
    induction r with
    | zero =>
      refine ⟨?_, ?_, ?_⟩
      · rintro ⟨a, ⟨b, ⟨c, ⟨d, ⟨f, _⟩⟩⟩⟩⟩
        dsimp only [coboundaryChainZ2, tailBoundary, towerCocycle, towerMul]
        have h5 := c76_q8_c2_four_cocycle.1 a b c d f
        have hb0 : b2z (coboundary5Bit mulQ8xC2 c76CocycleBit a b c d f) = 0 := by
          rw [h5]; rfl
        unfold coboundary5Bit at hb0
        simp only [b2z_xor] at hb0
        linear_combination hb0
      · intro Ψ
        let ψBool : Q8xC2 → Q8xC2 → Q8xC2 → Bool := fun g h k =>
          decide (Ψ (g, (h, (k, ()))) = 1)
        have hb2z_ψ : ∀ g h k, b2z (ψBool g h k) = Ψ (g, (h, (k, ()))) := by
          intro g h k
          dsimp [ψBool]
          rcases zmod2_cases (Ψ (g, (h, (k, ())))) with h0 | h1
          · rw [h0]; simp [b2z]
          · rw [h1]; simp [b2z]
        have heq_hol : towerHolonomyZ2 0 (coboundaryChainZ2 mulQ8xC2 Ψ) =
            cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2 ψBool) := by
          dsimp only [towerHolonomyZ2, cycle48HolonomyZ2]
          refine Finset.sum_congr rfl fun idx _ => ?_
          dsimp only [coboundaryChainZ2, tailBoundary, coboundary4Bit]
          simp only [b2z_xor, hb2z_ψ]
        dsimp only [towerMul]
        rw [heq_hol]
        exact cycle48HolonomyZ2_coboundary_eq_zero ψBool
      · exact cycle48HolonomyZ2_c76_eq_one
    | succ m ih =>
      refine ⟨?_, ?_, ?_⟩
      · intro c
        dsimp only [towerMul, towerCocycle]
        rw [coboundaryChain_cupLast_eq (d := 3 + m) (towerMul m) (towerCocycle m) c]
        have hzero_fn : coboundaryChainZ2 (towerMul m) (towerCocycle m) = fun _ => 0 := by
          funext u; exact ih.1 u
        rw [hzero_fn]
        have hcup0 : ∀ {k : ℕ} (u : Chain (TowerGroup m × Bool) (k + 2)),
            cupLast (fun _ : Chain (TowerGroup m) (k + 1) => (0 : ZMod 2)) u = 0 := by
          intro k
          induction k with
          | zero => rintro ⟨u₀, ⟨u₁, _⟩⟩; simp [cupLast]
          | succ j ihk => rintro ⟨u₀, urest⟩; exact ihk urest
        exact hcup0 c
      · intro Ψ
        dsimp only [towerHolonomyZ2, towerMul]
        have hsh_eq :
            shuffleChainZ2 (d := (3 + m) + 1) (towerOne m)
              (coboundaryChainZ2 (mulProdBool (towerMul m)) Ψ) =
              coboundaryChainZ2 (towerMul m)
                (shuffleChainZ2 (d := 3 + m) (towerOne m) Ψ) := by
          funext u
          exact shuffleChain_coboundary_eq (towerMul m) (towerOne m)
            (towerMul_one_left m) (towerMul_one_right m) Ψ u
        rw [hsh_eq]
        exact ih.2.1 (shuffleChainZ2 (d := 3 + m) (towerOne m) Ψ)
      · dsimp only [towerHolonomyZ2, towerCocycle]
        have hsh_cup :
            shuffleChainZ2 (d := (3 + m) + 1) (towerOne m)
              (cupLast (d := 3 + m) (towerCocycle m)) = towerCocycle m := by
          funext u
          exact shuffleChain_cupLast_eq (towerOne m) (towerCocycle m) u
        rw [hsh_cup]
        exact ih.2.2
  refine ⟨hcore.1, hcore.2.1, hcore.2.2, ?_, ?_⟩
  · rintro ⟨Ψ, hΨ⟩
    have hfn : coboundaryChainZ2 (towerMul r) Ψ = towerCocycle r := by
      funext c; exact hΨ c
    have h0 := hcore.2.1 Ψ
    rw [hfn, hcore.2.2] at h0
    exact one_ne_zero h0
  · intro Φ Ψ
    unfold towerHolonomyBit
    rw [towerHolonomyZ2_add, hcore.2.1 Ψ, add_zero]

end InfinitePostnikovTower

end Lane1.Rung4

#print axioms Lane1.Rung4.kUniformProj_pure
#print axioms Lane1.Rung4.kUniformProj_k_site_and_evenY_collision
#print axioms Lane1.Rung4.kUniformProj_y0zk_trace_and_not_stabiliser
#print axioms Lane1.Rung4.nonabelian_retract_trivial_iff
#print axioms Lane1.Rung4.nonabelian_retract_commuting_braids_iff
#print axioms Lane1.Rung4.order24_nonabelian_bulk_dichotomy
#print axioms Lane1.Rung4.shuffleChain_coboundary_eq
#print axioms Lane1.Rung4.coboundaryChain_cupLast_eq
#print axioms Lane1.Rung4.infinite_postnikov_c76_tower
