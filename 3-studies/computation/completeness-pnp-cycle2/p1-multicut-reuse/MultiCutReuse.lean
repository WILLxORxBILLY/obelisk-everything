import Mathlib
import ObeliskV6.Analysis.Information.SignCircuitCut
import ObeliskV6.Analysis.Information.SeamShannon
import ObeliskV6.Analysis.Substrate.CharacterNetGluing

set_option autoImplicit false
set_option maxHeartbeats 1200000

/-!
# Priority 1: Simultaneous Multi-Cut Reuse, Full `eval_S` / `eval_K` Triple-Cut Embedding,
# and Radical-Gluing Superadditivity

Kernel-checked in Lean 4.36.0 (`-DwarningAsError=true`, standard axioms only).

Proves:
1. **Full `eval_S` / `eval_K` Permuted Majority Triple-Cut Embedding (`NEXT.md` item 3):**
   Formalizes the complete 3-uniform sign-template existential survival `eval_S`, local survival
   `eval_L`, flip-sensitive variable count `cardE`, and residual `eval_K` directly on
   `Fin m → Bool` and 3-element subsets `Triple m = { T : Finset (Fin m) // T.card = 3 }`
   (`card_triple : Fintype.card (Triple m) = Nat.choose m 3`).
   For every `m = 2 * r + 4` (`r ≥ 1`) and every balanced vertex half `S : Finset (Fin (2 * r + 4))`
   (`S.card = r + 2`), defines the majority triple-cut `majCutA S = { T | 2 ≤ (T.1 ∩ S).card }`,
   proves exact half-balance `(majCutA S).card = (majCutB S).card`, proves injectivity
   `majCutA S₁ = majCutA S₂ ↔ S₁ = S₂` yielding `Nat.choose (2 * r + 4) (r + 2)` distinct
   balanced cuts, and constructs explicit split half-instances `aliceHalf S u`, `bobHalf S v`
   embedding `I_{2^r}` in `eval_S` and `J_{2^r} ⊕ I_{2^r}` (`matJXorI (2 ^ r)`) in `eval_K k`
   (`k < 2 * r + 4`), with `eval_L = true` and `cardE = 2 * r + 4`.
2. **Structural Cross-AND Factorization & Simultaneous Multi-Cut Reuse Bound (`NEXT.md` item 1):**
   On `SignCircuitCut.Prog` and `SignCircuitCut.Decider`, defines syntactic cut-crossing `.change`
   gates `crossChangeCount` and proves that every shared-wire `{const, other, change}` circuit `D`
   factors across any input cut `isA` through at most `2 * D.crossChangeCount isA + 1` Boolean
   functions of Alice's inputs (`decider_factors_through_crossChange`), regardless of total circuit
   size, `other` (XOR) fan-out, wire copying, or local `.change` (AND) depth/count.
   Combining with `matJXorI_sq_even` and double-counting gate cut-activity multiplicities `μ(g) ≤ κ`
   across all `L = Nat.choose (2 * r + 4) (r + 2)` balanced majority triple-cuts yields:
   * `r ≤ 2 * c_cross + 1` (hence `(m - 4) / 4 ≤ c_cross` and `m ≤ 4 * c_cross + 6`) per cut;
   * `∑_{c ∈ cuts} D.crossChangeCount (cutPred c) ≤ κ * D.changeCount`;
   * End-to-end bound on `eval_K` and `eval_S`:
     `Nat.choose (2 * r + 4) (r + 2) * (r / 2) ≤ κ * D.changeCount` and
     `Nat.choose (2 * r + 4) (r + 2) * (r - 1) ≤ 2 * κ * D.changeCount`
     (equivalently `L * (m - 6) ≤ 4 * κ * D.changeCount`).
3. **Global-XOR-Hash Amortization Witness (`global_xor_conj_mul_transpose_eq_one`):**
   Certifies the exact wire-sharing obstruction found in adversarial falsification: an `(r - 1)`-AND
   conjunction of `r` global affine parity wires achieves full rank `2 ^ r` across every cut whose
   left and right linear projections are invertible (`M_A, M_B ∈ GL_r(ZMod 2)`).
4. **Multi-Cut Radical, Gluing-Defect, and CMI Superadditivity (`Comp4` + `CharacterNetGluing` + `SeamShannon`):**
   Defines the restricted bilinear isotropic radical `radSubspace B U` and core price
   `corePrice B U = finrank U + finrank (radSubspace B U)`, proves the exact simultaneous core
   price difference formula and strict radical superadditivity when cut overlaps create isotropic
   radical directions, and joins it directly to `CharacterNetGluing.gluingDefect` and
   `SeamShannon.cmi_nonneg`.
-/

namespace ObeliskPvsNP.MultiCutReuse

open Matrix Finset
open scoped BigOperators
open ObeliskV6.Analysis.Information.SignCircuitCut
open ObeliskV6.Analysis.Information.SeamShannon
open Obelisk.Substrate.CliffordWordAlgebra
open Obelisk.Substrate.CharacterNetGluing

/-! ## 1. Linear-algebraic cut rank, `J_n ⊕ I_n`, and general factorization lower bounds -/

/-- The matrix `J_n ⊕ I_n` over `ZMod 2`: `0` on the diagonal, `1` off the diagonal. -/
def matJXorI (n : ℕ) : Matrix (Fin n) (Fin n) (ZMod 2) :=
  fun i j => if i = j then 0 else 1

/-- For any even `n`, `(J_n ⊕ I_n)^2 = I_n` over `ZMod 2`. -/
theorem matJXorI_sq_even (n : ℕ) (hn : Even n) :
    matJXorI n * matJXorI n = 1 := by
  ext i j
  simp only [Matrix.mul_apply, matJXorI, Matrix.one_apply]
  by_cases hij : i = j
  · subst hij
    simp only [↓reduceIte]
    have hcard : (univ.filter (fun k : Fin n => k ≠ i)).card = n - 1 := by
      have h := card_sdiff (s := ({i} : Finset (Fin n))) (t := univ)
      simp only [sdiff_eq_filter, mem_singleton, inter_univ, card_univ, Fintype.card_fin,
        card_singleton] at h
      exact h
    have hsum : (∑ k : Fin n, (if i = k then (0 : ZMod 2) else 1) * (if k = i then 0 else 1)) =
        ∑ k : Fin n, if k ≠ i then (1 : ZMod 2) else 0 :=
      sum_congr rfl (fun k _ => by by_cases h : k = i <;> simp [h, Ne.symm])
    rw [hsum, ← sum_filter, sum_const, nsmul_eq_mul, mul_one, hcard]
    rcases hn with ⟨m, hm⟩
    rcases Nat.eq_zero_or_pos m with rfl | hmpos
    · exfalso; subst hm; exact Fin.elim0 i
    · have hsub : n - 1 = 2 * (m - 1) + 1 := by omega
      rw [hsub]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      simp [h2]
  · simp only [hij, ↓reduceIte]
    have hcard2 : (univ.filter (fun k : Fin n => k ≠ i ∧ k ≠ j)).card = n - 2 := by
      have hs : ({i, j} : Finset (Fin n)).card = 2 := card_pair hij
      have h := card_sdiff (s := ({i, j} : Finset (Fin n))) (t := univ)
      have hfilt : univ \ ({i, j} : Finset (Fin n)) =
          univ.filter (fun k : Fin n => k ≠ i ∧ k ≠ j) := by
        ext k
        simp [mem_sdiff, mem_insert, mem_singleton, not_or]
      rw [hfilt, inter_univ, card_univ, Fintype.card_fin, hs] at h
      exact h
    have hsum : (∑ k : Fin n, (if i = k then (0 : ZMod 2) else 1) * (if k = j then 0 else 1)) =
        ∑ k : Fin n, if k ≠ i ∧ k ≠ j then (1 : ZMod 2) else 0 :=
      sum_congr rfl (fun k _ =>
        by by_cases hki : k = i <;> by_cases hkj : k = j <;> simp [hki, hkj, Ne.symm])
    rw [hsum, ← sum_filter, sum_const, nsmul_eq_mul, mul_one, hcard2]
    rcases hn with ⟨m, hm⟩
    rcases Nat.eq_zero_or_pos m with rfl | hmpos
    · exfalso; subst hm; exact Fin.elim0 i
    · have hsub : n - 2 = 2 * (m - 1) := by omega
      rw [hsub]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      simp [h2]

/-- Any matrix `K` over a nontrivial type (e.g. `Bool` or `ZMod 2`) with pairwise distinct rows
cannot factor through `f : ι → α` when `Fintype.card α < Fintype.card ι`. -/
theorem card_le_of_row_separating_factorization {ι κ α β γ : Type*} [Fintype ι] [Fintype α]
    (K : ι → κ → γ)
    (hSep : ∀ i₁ i₂ : ι, i₁ ≠ i₂ → ∃ j : κ, K i₁ j ≠ K i₂ j)
    (f : ι → α) (g : κ → β) (dec : α → β → γ)
    (hfact : ∀ i j, K i j = dec (f i) (g j)) :
    Fintype.card ι ≤ Fintype.card α := by
  by_contra hlt
  push Not at hlt
  obtain ⟨i₁, i₂, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt f hlt
  obtain ⟨j, hj⟩ := hSep i₁ i₂ hne
  apply hj
  rw [hfact i₁ j, hfact i₂ j, heq]

/-- Right-invertible matrices over `ZMod 2` cannot factor through fewer than `n` states. -/
theorem no_small_factorization_of_right_inv {n : ℕ} {α β : Type*} [Fintype α]
    (K L : Matrix (Fin n) (Fin n) (ZMod 2)) (hKL : K * L = 1)
    (f : Fin n → α) (g : Fin n → β) (dec : α → β → ZMod 2)
    (hfact : ∀ i j, K i j = dec (f i) (g j)) :
    n ≤ Fintype.card α := by
  have hCard := card_le_of_row_separating_factorization K
    (fun i₁ i₂ hne => by
      by_contra hAll
      push Not at hAll
      have h1 : (K * L) i₁ i₁ = (K * L) i₂ i₁ := by
        simp only [Matrix.mul_apply]
        exact sum_congr rfl (fun j _ => by rw [hAll j])
      rw [hKL, Matrix.one_apply_eq, Matrix.one_apply_ne hne.symm] at h1
      exact one_ne_zero h1)
    f g dec hfact
  simpa [Fintype.card_fin] using hCard

/-! ## 2. Direct sign-template definitions (`Triple m`, `eval_S`, `eval_L`, `cardE`, `eval_K`) -/

/-- Unordered 3-element subsets of `Fin m`. -/
abbrev Triple (m : ℕ) := { T : Finset (Fin m) // T.card = 3 }

/-- `Triple m` has exact cardinality `Nat.choose m 3`. -/
theorem card_triple (m : ℕ) : Fintype.card (Triple m) = Nat.choose m 3 := by
  let e : Triple m ≃ ↥((Finset.univ : Finset (Fin m)).powersetCard 3) :=
    { toFun := fun T => ⟨T.1, Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, T.2⟩⟩
      invFun := fun T => ⟨T.1, (Finset.mem_powersetCard.mp T.2).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Fintype.card_congr e, Fintype.card_coe, Finset.card_powersetCard,
    Finset.card_univ, Fintype.card_fin]

/-- Local 3-bit assignment pattern on a triple (ordered by `orderIsoOfFin`). -/
abbrev Pat3 := Fin 3 → Bool

/-- A sign-template instance on `m` variables assigns an 8-bit forbidden-pattern table to every
triple `T` (`A T p = true` means pattern `p` is forbidden on `T`). -/
abbrev Instance (m : ℕ) := Triple m → Pat3 → Bool

/-- Canonical equivalence between `(Triple m × Pat3)` and `Fin (8 * Fintype.card (Triple m))`. -/
noncomputable def wirePairEquiv (m : ℕ) :
    (Triple m × Pat3) ≃ Fin (8 * Fintype.card (Triple m)) :=
  Fintype.equivFinOfCardEq (by
    rw [Fintype.card_prod, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    ring)

/-- Canonical equivalence between `Instance m` and `8 * Fintype.card (Triple m)` primary Boolean
wires. -/
noncomputable def instanceWireEquiv (m : ℕ) :
    Instance m ≃ (Fin (8 * Fintype.card (Triple m)) → Bool) :=
  (Equiv.curry (Triple m) Pat3 Bool).symm.trans
    (Equiv.arrowCongr (wirePairEquiv m) (Equiv.refl Bool))

/-- Project a global assignment `x : Fin m → Bool` onto `T : Triple m`. -/
def projTriple {m : ℕ} (T : Triple m) (x : Fin m → Bool) : Pat3 :=
  fun k => x (T.1.orderIsoOfFin T.2 k).1

/-- Extend a local 3-bit pattern `p : Pat3` on `T` to `Fin m → Bool` (`false` outside `T`). -/
def extPat {m : ℕ} (T : Triple m) (p : Pat3) (v : Fin m) : Bool :=
  if hv : v ∈ T.1 then p ((T.1.orderIsoOfFin T.2).symm ⟨v, hv⟩) else false

/-- Flip coordinate `k : Fin 3` of a 3-bit pattern `p`. -/
def flipPat (p : Pat3) (k : Fin 3) : Pat3 :=
  fun i => if i = k then !p i else p i

@[simp]
theorem extPat_projTriple_of_mem {m : ℕ} (T : Triple m) (x : Fin m → Bool)
    {v : Fin m} (hv : v ∈ T.1) :
    extPat T (projTriple T x) v = x v := by
  simp [extPat, projTriple, hv]

@[simp]
theorem projTriple_extPat {m : ℕ} (T : Triple m) (p : Pat3) :
    projTriple T (extPat T p) = p := by
  funext k
  have hmem : (T.1.orderIsoOfFin T.2 k).1 ∈ T.1 := (T.1.orderIsoOfFin T.2 k).2
  dsimp only [projTriple, extPat]
  simp only [hmem, ↓reduceDIte]
  have hSub : (⟨(T.1.orderIsoOfFin T.2 k).1, hmem⟩ : ↥T.1) = T.1.orderIsoOfFin T.2 k :=
    Subtype.ext rfl
  rw [hSub, OrderIso.symm_apply_apply]

theorem flipPat_projTriple {m : ℕ} (T : Triple m) (x : Fin m → Bool)
    {v : Fin m} (hv : v ∈ T.1) :
    flipPat (projTriple T x) ((T.1.orderIsoOfFin T.2).symm ⟨v, hv⟩) =
      projTriple T (Function.update x v (!x v)) := by
  funext i
  dsimp only [flipPat, projTriple]
  rw [Function.update_apply]
  by_cases hi : i = (T.1.orderIsoOfFin T.2).symm ⟨v, hv⟩
  · subst hi
    simp
  · have hne : (T.1.orderIsoOfFin T.2 i).1 ≠ v := by
      intro heq
      apply hi
      apply (T.1.orderIsoOfFin T.2).injective
      ext
      rw [heq, OrderIso.apply_symm_apply]
    simp only [hi, hne, ↓reduceIte]

/-- Global existential survival `S_m(A)`: some assignment `x : Fin m → Bool` avoids all forbidden
patterns on every triple `T`. -/
def eval_S {m : ℕ} (A : Instance m) : Bool :=
  decide (∃ x : Fin m → Bool, ∀ T : Triple m, A T (projTriple T x) = false)

/-- Local survival `L_m(A)`: every triple `T` leaves at least one of its 8 patterns allowed. -/
def eval_L {m : ℕ} (A : Instance m) : Bool :=
  decide (∀ T : Triple m, ∃ p : Pat3, A T p = false)

/-- Flip-sensitivity indicator `v ∈ E(A)` for variable `v : Fin m`. -/
def inEBool {m : ℕ} (A : Instance m) (v : Fin m) : Bool :=
  decide (∃ (T : Triple m) (k : Fin 3) (p : Pat3),
    (T.1.orderIsoOfFin T.2 k).1 = v ∧ A T p ≠ A T (flipPat p k))

/-- Number of flip-sensitive variables `|E(A)|`. -/
def cardE {m : ℕ} (A : Instance m) : ℕ :=
  (Finset.univ.filter (fun v : Fin m => inEBool A v = true)).card

/-- Local-minus-global residual `K_k(A) = [|E(A)| > k] ∧ L_m(A) ∧ ¬S_m(A)`. -/
def eval_K {m : ℕ} (k : ℕ) (A : Instance m) : Bool :=
  (decide (k < cardE A) && eval_L A) && !eval_S A

/-! ## 3. Vertex-permutation equivariance of `eval_S`, `eval_L`, `cardE`, and `eval_K` -/

/-- Action of a vertex permutation `σ : Equiv.Perm (Fin m)` on `Triple m`. -/
def permTriple {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) : Triple m :=
  ⟨T.1.map σ.toEmbedding, by simp [T.2]⟩

@[simp]
theorem mem_permTriple {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) (v : Fin m) :
    v ∈ (permTriple σ T).1 ↔ σ.symm v ∈ T.1 := by
  simp only [permTriple, Finset.mem_map, Equiv.toEmbedding_apply]
  constructor
  · rintro ⟨u, hu, rfl⟩; simpa using hu
  · intro h; exact ⟨σ.symm v, h, by simp⟩

@[simp]
theorem permTriple_symm_apply {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) :
    permTriple σ.symm (permTriple σ T) = T := by
  ext v
  simp

@[simp]
theorem permTriple_apply_symm {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) :
    permTriple σ (permTriple σ.symm T) = T := by
  ext v
  simp

/-- Transport a local 3-bit pattern along `σ` from `T` to `permTriple σ.symm T`. -/
def permPat {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) (p : Pat3) : Pat3 :=
  projTriple (permTriple σ.symm T) ((extPat T p) ∘ σ)

theorem permPat_projTriple {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) (x : Fin m → Bool) :
    permPat σ T (projTriple T x) = projTriple (permTriple σ.symm T) (x ∘ σ) := by
  funext k
  simp only [permPat, projTriple, Function.comp_apply]
  have hmem : σ ((permTriple σ.symm T).1.orderIsoOfFin (permTriple σ.symm T).2 k).1 ∈ T.1 := by
    have hk := ((permTriple σ.symm T).1.orderIsoOfFin (permTriple σ.symm T).2 k).2
    rw [mem_permTriple] at hk
    simpa using hk
  exact extPat_projTriple_of_mem T x hmem

theorem permPat_left_inv {m : ℕ} (σ : Equiv.Perm (Fin m)) (T : Triple m) (p : Pat3) :
    permPat σ.symm (permTriple σ.symm T) (permPat σ T p) = p := by
  dsimp only [permPat]
  simp only [Equiv.symm_symm, permTriple_apply_symm]
  have hAgree : ∀ v ∈ T.1,
      ((extPat (permTriple σ.symm T) (projTriple (permTriple σ.symm T) ((extPat T p) ∘ σ))) ∘
        σ.symm) v = extPat T p v := by
    intro v hv
    simp only [Function.comp_apply]
    have hv' : σ.symm v ∈ (permTriple σ.symm T).1 := by
      rw [mem_permTriple]; simpa using hv
    rw [extPat_projTriple_of_mem _ _ hv']
    simp
  funext k
  have hk : (T.1.orderIsoOfFin T.2 k).1 ∈ T.1 := (T.1.orderIsoOfFin T.2 k).2
  calc projTriple T ((extPat (permTriple σ.symm T)
          (projTriple (permTriple σ.symm T) ((extPat T p) ∘ σ))) ∘ σ.symm) k
      = projTriple T (extPat T p) k := hAgree _ hk
    _ = p k := congrFun (projTriple_extPat T p) k

/-- Push a sign-template instance `A` forward along `σ : Equiv.Perm (Fin m)`. -/
def permInst {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) : Instance m :=
  fun T p => A (permTriple σ.symm T) (permPat σ T p)

theorem eval_S_permInst {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) :
    eval_S (permInst σ A) = eval_S A := by
  simp only [eval_S]
  congr 1
  apply propext
  constructor
  · rintro ⟨x, hx⟩
    refine ⟨x ∘ σ, fun T' => ?_⟩
    have h := hx (permTriple σ T')
    simpa [permInst, permPat_projTriple] using h
  · rintro ⟨y, hy⟩
    refine ⟨y ∘ σ.symm, fun T => ?_⟩
    simp only [permInst, permPat_projTriple]
    have hcomp : (y ∘ σ.symm) ∘ σ = y := by funext u; simp
    rw [hcomp]
    exact hy (permTriple σ.symm T)

theorem eval_L_permInst {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) :
    eval_L (permInst σ A) = eval_L A := by
  simp only [eval_L]
  congr 1
  apply propext
  constructor
  · intro h T'
    obtain ⟨p, hp⟩ := h (permTriple σ T')
    exact ⟨permPat σ (permTriple σ T') p, by simpa [permInst] using hp⟩
  · intro h T
    obtain ⟨q, hq⟩ := h (permTriple σ.symm T)
    refine ⟨permPat σ.symm (permTriple σ.symm T) q, ?_⟩
    dsimp only [permInst]
    have hInv := permPat_left_inv σ.symm (permTriple σ T)
    -- Apply `permPat_left_inv` with `σ.symm` and `permTriple σ.symm T`:
    have hq' : permPat σ T (permPat σ.symm (permTriple σ.symm T) q) = q := by
      have := permPat_left_inv σ.symm (permTriple σ.symm T) q
      simpa using this
    rw [hq']
    exact hq

@[simp]
theorem permInst_symm_apply {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) :
    permInst σ.symm (permInst σ A) = A := by
  funext T p
  dsimp only [permInst]
  simp only [Equiv.symm_symm, permTriple_symm_apply]
  have h := permPat_left_inv σ.symm T p
  simp only [Equiv.symm_symm] at h
  rw [h]

private lemma inEBool_permInst_imp {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) (v : Fin m) :
    inEBool (permInst σ A) (σ v) = true → inEBool A v = true := by
  simp only [inEBool, decide_eq_true_iff]
  rintro ⟨T, k, p, hk, hne⟩
  have hσv : σ v ∈ T.1 := by
    rw [← hk]; exact (T.1.orderIsoOfFin T.2 k).2
  have hv : v ∈ (permTriple σ.symm T).1 := by
    rw [mem_permTriple]; simpa using hσv
  let T' := permTriple σ.symm T
  let k' : Fin 3 := (T'.1.orderIsoOfFin T'.2).symm ⟨v, hv⟩
  have hk_eq : k = (T.1.orderIsoOfFin T.2).symm ⟨σ v, hσv⟩ := by
    apply (T.1.orderIsoOfFin T.2).injective
    ext
    rw [hk, OrderIso.apply_symm_apply]
  subst hk_eq
  refine ⟨T', k', permPat σ T p, by simp [k'], ?_⟩
  have hp_proj : p = projTriple T (extPat T p) := (projTriple_extPat T p).symm
  have hflip : permPat σ T (flipPat p ((T.1.orderIsoOfFin T.2).symm ⟨σ v, hσv⟩)) =
      flipPat (permPat σ T p) k' := by
    conv_lhs => rw [hp_proj]
    rw [flipPat_projTriple T (extPat T p) hσv, permPat_projTriple]
    have hUpd : Function.update (extPat T p) (σ v) (!extPat T p (σ v)) ∘ σ =
        Function.update ((extPat T p) ∘ σ) v (!((extPat T p) ∘ σ) v) := by
      funext w
      simp only [Function.comp_apply, Function.update_apply, σ.injective.eq_iff]
    rw [hUpd, ← flipPat_projTriple T' ((extPat T p) ∘ σ) hv]
    rfl
  dsimp only [permInst] at hne
  rw [← hflip]
  exact hne

theorem inEBool_permInst {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) (v : Fin m) :
    inEBool (permInst σ A) (σ v) = inEBool A v := by
  apply Bool.eq_iff_iff.mpr
  constructor
  · exact inEBool_permInst_imp σ A v
  · intro h
    have h2 := inEBool_permInst_imp σ.symm (permInst σ A) (σ v)
    simp only [permInst_symm_apply, Equiv.symm_apply_apply] at h2
    exact h2 h

theorem cardE_permInst {m : ℕ} (σ : Equiv.Perm (Fin m)) (A : Instance m) :
    cardE (permInst σ A) = cardE A := by
  simp only [cardE]
  refine Finset.card_bij (fun w _ => σ.symm w) ?_ ?_ ?_
  · intro w hw
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hw ⊢
    have h := inEBool_permInst σ A (σ.symm w)
    rw [σ.apply_symm_apply] at h
    exact h.symm.trans hw
  · intro w₁ _ w₂ _ hEq
    exact σ.symm.injective hEq
  · intro v hv
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hv ⊢
    exact ⟨σ v, by rw [inEBool_permInst]; exact hv, by simp⟩

theorem eval_K_permInst {m : ℕ} (k : ℕ) (σ : Equiv.Perm (Fin m)) (A : Instance m) :
    eval_K k (permInst σ A) = eval_K k A := by
  simp [eval_K, cardE_permInst, eval_L_permInst, eval_S_permInst]

/-! ## 4. Base Theorem 1.1 Triple-Cut Construction on `Fin (2 * r + 4)` -/

/-- Helper constructing a `Triple m` from 3 distinct vertices. -/
def mkTriple3 {m : ℕ} (a b c : Fin m) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : Triple m :=
  ⟨{a, b, c}, by simp [hab, hac, hbc]⟩

def v0 (r : ℕ) : Fin (2 * r + 4) := ⟨0, by omega⟩
def v1 (r : ℕ) : Fin (2 * r + 4) := ⟨1, by omega⟩
def v2 (r : ℕ) : Fin (2 * r + 4) := ⟨2, by omega⟩
def v3 (r : ℕ) : Fin (2 * r + 4) := ⟨3, by omega⟩
def vA {r : ℕ} (j : Fin r) : Fin (2 * r + 4) := ⟨2 * j.val + 4, by omega⟩
def vB {r : ℕ} (j : Fin r) : Fin (2 * r + 4) := ⟨2 * j.val + 5, by omega⟩

private lemma v01_ne (r : ℕ) : v0 r ≠ v1 r := ne_of_apply_ne Fin.val (by simp [v0, v1])
private lemma v02_ne (r : ℕ) : v0 r ≠ v2 r := ne_of_apply_ne Fin.val (by simp [v0, v2])
private lemma v03_ne (r : ℕ) : v0 r ≠ v3 r := ne_of_apply_ne Fin.val (by simp [v0, v3])
private lemma v12_ne (r : ℕ) : v1 r ≠ v2 r := ne_of_apply_ne Fin.val (by simp [v1, v2])
private lemma v13_ne (r : ℕ) : v1 r ≠ v3 r := ne_of_apply_ne Fin.val (by simp [v1, v3])
private lemma v23_ne (r : ℕ) : v2 r ≠ v3 r := ne_of_apply_ne Fin.val (by simp [v2, v3])

def anc012 (r : ℕ) : Triple (2 * r + 4) :=
  mkTriple3 (v0 r) (v1 r) (v2 r) (v01_ne r) (v02_ne r) (v12_ne r)

def anc013 (r : ℕ) : Triple (2 * r + 4) :=
  mkTriple3 (v0 r) (v1 r) (v3 r) (v01_ne r) (v03_ne r) (v13_ne r)

def anc023 (r : ℕ) : Triple (2 * r + 4) :=
  mkTriple3 (v0 r) (v2 r) (v3 r) (v02_ne r) (v03_ne r) (v23_ne r)

def anc123 (r : ℕ) : Triple (2 * r + 4) :=
  mkTriple3 (v1 r) (v2 r) (v3 r) (v12_ne r) (v13_ne r) (v23_ne r)

def blkTriple {r : ℕ} (j : Fin r) : Triple (2 * r + 4) :=
  mkTriple3 (v0 r) (vA j) (vB j)
    (ne_of_apply_ne Fin.val (by simp [v0, vA]))
    (ne_of_apply_ne Fin.val (by simp [v0, vB]))
    (ne_of_apply_ne Fin.val (by simp [vA, vB]))

def aliceTriple {r : ℕ} (j : Fin r) : Triple (2 * r + 4) :=
  mkTriple3 (v1 r) (v2 r) (vA j)
    (v12_ne r)
    (ne_of_apply_ne Fin.val (by simp [v1, vA]))
    (ne_of_apply_ne Fin.val (by simp [v2, vA]))

def bobTriple {r : ℕ} (j : Fin r) : Triple (2 * r + 4) :=
  mkTriple3 (v2 r) (v3 r) (vB j)
    (v23_ne r)
    (ne_of_apply_ne Fin.val (by simp [v2, vB]))
    (ne_of_apply_ne Fin.val (by simp [v3, vB]))

private lemma mem_mkTriple3_iff {m : ℕ} {a b c : Fin m} {hab hac hbc} (x : Fin m) :
    x ∈ (mkTriple3 a b c hab hac hbc).1 ↔ x = a ∨ x = b ∨ x = c := by
  simp [mkTriple3]

/-- Disjointness & injectivity lemmas for the `4 + 3r` named triples of Theorem 1.1. -/
private lemma blkTriple_inj {r : ℕ} : Function.Injective (@blkTriple r) := by
  intro i j hij
  have hmem : vA i ∈ (blkTriple j).1 := by
    rw [← hij]; simp [blkTriple, mkTriple3]
  rw [blkTriple, mem_mkTriple3_iff] at hmem
  rcases hmem with h | h | h
  · exfalso; have hv := congrArg Fin.val h; simp [v0, vA] at hv
  · have hv := congrArg Fin.val h; simp [vA] at hv; exact Fin.ext hv
  · exfalso; have hv := congrArg Fin.val h; simp [vA, vB] at hv; omega

private lemma aliceTriple_inj {r : ℕ} : Function.Injective (@aliceTriple r) := by
  intro i j hij
  have hmem : vA i ∈ (aliceTriple j).1 := by
    rw [← hij]; simp [aliceTriple, mkTriple3]
  rw [aliceTriple, mem_mkTriple3_iff] at hmem
  rcases hmem with h | h | h
  · exfalso; have hv := congrArg Fin.val h; simp [v1, vA] at hv
  · exfalso; have hv := congrArg Fin.val h; simp [v2, vA] at hv
  · have hv := congrArg Fin.val h; simp [vA] at hv; exact Fin.ext hv

private lemma bobTriple_inj {r : ℕ} : Function.Injective (@bobTriple r) := by
  intro i j hij
  have hmem : vB i ∈ (bobTriple j).1 := by
    rw [← hij]; simp [bobTriple, mkTriple3]
  rw [bobTriple, mem_mkTriple3_iff] at hmem
  rcases hmem with h | h | h
  · exfalso; have hv := congrArg Fin.val h; simp [v2, vB] at hv
  · exfalso; have hv := congrArg Fin.val h; simp [v3, vB] at hv
  · have hv := congrArg Fin.val h; simp [vB] at hv; exact Fin.ext hv

private lemma named_disjoint_anc_blk {r : ℕ} (j : Fin r) :
    blkTriple j ≠ anc012 r ∧ blkTriple j ≠ anc013 r ∧
    blkTriple j ≠ anc023 r ∧ blkTriple j ≠ anc123 r := by
  have hge : 4 ≤ (vA j).val := by simp [vA]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;>
    (have hm : vA j ∈ (blkTriple j).1 := by simp [blkTriple, mkTriple3]
     rw [h] at hm
     simp only [anc012, anc013, anc023, anc123, mem_mkTriple3_iff] at hm
     rcases hm with h1 | h1 | h1 <;>
       (have hv := congrArg Fin.val h1; dsimp only [v0, v1, v2, v3] at hv; omega))

private lemma named_disjoint_anc_alice {r : ℕ} (j : Fin r) :
    aliceTriple j ≠ anc012 r ∧ aliceTriple j ≠ anc013 r ∧
    aliceTriple j ≠ anc023 r ∧ aliceTriple j ≠ anc123 r := by
  have hge : 4 ≤ (vA j).val := by simp [vA]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;>
    (have hm : vA j ∈ (aliceTriple j).1 := by simp [aliceTriple, mkTriple3]
     rw [h] at hm
     simp only [anc012, anc013, anc023, anc123, mem_mkTriple3_iff] at hm
     rcases hm with h1 | h1 | h1 <;>
       (have hv := congrArg Fin.val h1; dsimp only [v0, v1, v2, v3] at hv; omega))

private lemma named_disjoint_anc_bob {r : ℕ} (j : Fin r) :
    bobTriple j ≠ anc012 r ∧ bobTriple j ≠ anc013 r ∧
    bobTriple j ≠ anc023 r ∧ bobTriple j ≠ anc123 r := by
  have hge : 5 ≤ (vB j).val := by simp [vB]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;>
    (have hm : vB j ∈ (bobTriple j).1 := by simp [bobTriple, mkTriple3]
     rw [h] at hm
     simp only [anc012, anc013, anc023, anc123, mem_mkTriple3_iff] at hm
     rcases hm with h1 | h1 | h1 <;>
       (have hv := congrArg Fin.val h1; dsimp only [v0, v1, v2, v3] at hv; omega))

private lemma blkTriple_ne_aliceTriple {r : ℕ} (i j : Fin r) :
    blkTriple i ≠ aliceTriple j := by
  intro h
  have hm : v0 r ∈ (aliceTriple j).1 := by
    rw [← h]; simp [blkTriple, mkTriple3]
  rw [aliceTriple, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;>
    (have hv := congrArg Fin.val h1; dsimp only [v0, v1, v2, vA] at hv; omega)

private lemma blkTriple_ne_bobTriple {r : ℕ} (i j : Fin r) :
    blkTriple i ≠ bobTriple j := by
  intro h
  have hm : v0 r ∈ (bobTriple j).1 := by
    rw [← h]; simp [blkTriple, mkTriple3]
  rw [bobTriple, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;>
    (have hv := congrArg Fin.val h1; dsimp only [v0, v2, v3, vB] at hv; omega)

private lemma aliceTriple_ne_bobTriple {r : ℕ} (i j : Fin r) :
    aliceTriple i ≠ bobTriple j := by
  intro h
  have hm : v1 r ∈ (bobTriple j).1 := by
    rw [← h]; simp [aliceTriple, mkTriple3]
  rw [bobTriple, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;>
    (have hv := congrArg Fin.val h1; dsimp only [v1, v2, v3, vB] at hv; omega)

/-- Recover unique block index `j : Fin r` if `T = blkTriple j` (computably via `Finset.univ.find`
or `Fintype.choose`). Here we define `baseInst` cleanly using `open Classical`. -/
noncomputable def baseInst (r : ℕ) (u v : Fin r → Bool) : Instance (2 * r + 4) :=
  open Classical in
  fun T p =>
    let y := extPat T p
    if T = anc012 r then xor (xor (y (v0 r)) (y (v1 r))) (y (v2 r))
    else if T = anc013 r then xor (xor (y (v0 r)) (y (v1 r))) (y (v3 r))
    else if T = anc023 r then xor (xor (y (v0 r)) (y (v2 r))) (y (v3 r))
    else if T = anc123 r then xor (xor (y (v1 r)) (y (v2 r))) (y (v3 r))
    else if hB : ∃ j : Fin r, T = blkTriple j then
      let j := Classical.choose hB
      !((!y (v0 r)) && xor (y (vA j)) (y (vB j)))
    else if hA : ∃ j : Fin r, T = aliceTriple j then
      let j := Classical.choose hA
      ((!y (v1 r)) && (!y (v2 r))) && !(y (vA j) == u j)
    else if hV : ∃ j : Fin r, T = bobTriple j then
      let j := Classical.choose hV
      ((!y (v2 r)) && (!y (v3 r))) && (y (vB j) == v j)
    else false

private lemma anc_ne_12_13 (r : ℕ) : anc012 r ≠ anc013 r := by
  intro h
  have hm : v2 r ∈ (anc013 r).1 := by rw [← h]; simp [anc012, mkTriple3]
  rw [anc013, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma anc_ne_12_23 (r : ℕ) : anc012 r ≠ anc023 r := by
  intro h
  have hm : v1 r ∈ (anc023 r).1 := by rw [← h]; simp [anc012, mkTriple3]
  rw [anc023, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma anc_ne_12_123 (r : ℕ) : anc012 r ≠ anc123 r := by
  intro h
  have hm : v0 r ∈ (anc123 r).1 := by rw [← h]; simp [anc012, mkTriple3]
  rw [anc123, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma anc_ne_13_23 (r : ℕ) : anc013 r ≠ anc023 r := by
  intro h
  have hm : v1 r ∈ (anc023 r).1 := by rw [← h]; simp [anc013, mkTriple3]
  rw [anc023, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma anc_ne_13_123 (r : ℕ) : anc013 r ≠ anc123 r := by
  intro h
  have hm : v0 r ∈ (anc123 r).1 := by rw [← h]; simp [anc013, mkTriple3]
  rw [anc123, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma anc_ne_23_123 (r : ℕ) : anc023 r ≠ anc123 r := by
  intro h
  have hm : v0 r ∈ (anc123 r).1 := by rw [← h]; simp [anc023, mkTriple3]
  rw [anc123, mem_mkTriple3_iff] at hm
  rcases hm with h1 | h1 | h1 <;> (have hv := congrArg Fin.val h1; simp [v0, v1, v2, v3] at hv)

private lemma baseInst_anc012 (r : ℕ) (u v : Fin r → Bool) (p : Pat3) :
    baseInst r u v (anc012 r) p =
      xor (xor (extPat (anc012 r) p (v0 r)) (extPat (anc012 r) p (v1 r)))
        (extPat (anc012 r) p (v2 r)) := by
  simp [baseInst]

private lemma baseInst_anc013 (r : ℕ) (u v : Fin r → Bool) (p : Pat3) :
    baseInst r u v (anc013 r) p =
      xor (xor (extPat (anc013 r) p (v0 r)) (extPat (anc013 r) p (v1 r)))
        (extPat (anc013 r) p (v3 r)) := by
  simp [baseInst, (anc_ne_12_13 r).symm]

private lemma baseInst_anc023 (r : ℕ) (u v : Fin r → Bool) (p : Pat3) :
    baseInst r u v (anc023 r) p =
      xor (xor (extPat (anc023 r) p (v0 r)) (extPat (anc023 r) p (v2 r)))
        (extPat (anc023 r) p (v3 r)) := by
  simp [baseInst, (anc_ne_12_23 r).symm, (anc_ne_13_23 r).symm]

private lemma baseInst_anc123 (r : ℕ) (u v : Fin r → Bool) (p : Pat3) :
    baseInst r u v (anc123 r) p =
      xor (xor (extPat (anc123 r) p (v1 r)) (extPat (anc123 r) p (v2 r)))
        (extPat (anc123 r) p (v3 r)) := by
  simp [baseInst, (anc_ne_12_123 r).symm, (anc_ne_13_123 r).symm, (anc_ne_23_123 r).symm]

private lemma baseInst_blk (r : ℕ) (u v : Fin r → Bool) (j : Fin r) (p : Pat3) :
    baseInst r u v (blkTriple j) p =
      !((!extPat (blkTriple j) p (v0 r)) &&
        xor (extPat (blkTriple j) p (vA j)) (extPat (blkTriple j) p (vB j))) := by
  have hd := named_disjoint_anc_blk j
  have hEx : ∃ i : Fin r, blkTriple j = blkTriple i := ⟨j, rfl⟩
  have hCh : Classical.choose hEx = j := blkTriple_inj (Classical.choose_spec hEx).symm
  simp only [baseInst, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2, ↓reduceIte, hEx, ↓reduceDIte, hCh]

private lemma baseInst_alice (r : ℕ) (u v : Fin r → Bool) (j : Fin r) (p : Pat3) :
    baseInst r u v (aliceTriple j) p =
      (((!extPat (aliceTriple j) p (v1 r)) && (!extPat (aliceTriple j) p (v2 r))) &&
        !(extPat (aliceTriple j) p (vA j) == u j)) := by
  have hd := named_disjoint_anc_alice j
  have hNoBlk : ¬ ∃ i : Fin r, aliceTriple j = blkTriple i := by
    rintro ⟨i, hi⟩; exact blkTriple_ne_aliceTriple i j hi.symm
  have hEx : ∃ i : Fin r, aliceTriple j = aliceTriple i := ⟨j, rfl⟩
  have hCh : Classical.choose hEx = j := aliceTriple_inj (Classical.choose_spec hEx).symm
  simp only [baseInst, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2, ↓reduceIte, hNoBlk, hEx, ↓reduceDIte, hCh]

private lemma baseInst_bob (r : ℕ) (u v : Fin r → Bool) (j : Fin r) (p : Pat3) :
    baseInst r u v (bobTriple j) p =
      (((!extPat (bobTriple j) p (v2 r)) && (!extPat (bobTriple j) p (v3 r))) &&
        (extPat (bobTriple j) p (vB j) == v j)) := by
  have hd := named_disjoint_anc_bob j
  have hNoBlk : ¬ ∃ i : Fin r, bobTriple j = blkTriple i := by
    rintro ⟨i, hi⟩; exact blkTriple_ne_bobTriple i j hi.symm
  have hNoAl : ¬ ∃ i : Fin r, bobTriple j = aliceTriple i := by
    rintro ⟨i, hi⟩; exact aliceTriple_ne_bobTriple i j hi.symm
  have hEx : ∃ i : Fin r, bobTriple j = bobTriple i := ⟨j, rfl⟩
  have hCh : Classical.choose hEx = j := bobTriple_inj (Classical.choose_spec hEx).symm
  simp only [baseInst, hd.1, hd.2.1, hd.2.2.1, hd.2.2.2, ↓reduceIte,
    hNoBlk, hNoAl, hEx, ↓reduceDIte, hCh]

/-- Canonical witness assignment `witnessAssign r w` for `w : Fin r → Bool`:
`0` on `{0, 1, 2, 3}`, `w j` on `2j + 4`, and `!w j` on `2j + 5`. -/
def witnessAssign (r : ℕ) (w : Fin r → Bool) (i : Fin (2 * r + 4)) : Bool :=
  if hi : i.val < 4 then false
  else
    let j : Fin r := ⟨(i.val - 4) / 2, by omega⟩
    if (i.val - 4) % 2 = 0 then w j else !w j

@[simp]
private lemma witnessAssign_anchors (r : ℕ) (w : Fin r → Bool) :
    witnessAssign r w (v0 r) = false ∧
    witnessAssign r w (v1 r) = false ∧
    witnessAssign r w (v2 r) = false ∧
    witnessAssign r w (v3 r) = false := by
  simp [witnessAssign, v0, v1, v2, v3]

@[simp]
private lemma witnessAssign_vA {r : ℕ} (w : Fin r → Bool) (j : Fin r) :
    witnessAssign r w (vA j) = w j := by
  have hlt : ¬ (2 * j.val + 4 < 4) := by omega
  have hdiv : (2 * j.val + 4 - 4) / 2 = j.val := by omega
  have hmod : (2 * j.val + 4 - 4) % 2 = 0 := by omega
  simp only [witnessAssign, vA, hlt, ↓reduceDIte, hmod, ↓reduceIte]
  congr 1; ext; exact hdiv

@[simp]
private lemma witnessAssign_vB {r : ℕ} (w : Fin r → Bool) (j : Fin r) :
    witnessAssign r w (vB j) = !w j := by
  have hlt : ¬ (2 * j.val + 5 < 4) := by omega
  have hdiv : (2 * j.val + 5 - 4) / 2 = j.val := by omega
  have hmod : (2 * j.val + 5 - 4) % 2 = 1 := by omega
  have h10 : ¬ (1 = 0) := by decide
  simp only [witnessAssign, vB, hlt, ↓reduceDIte, hmod, h10, ↓reduceIte]
  apply congrArg Bool.not
  apply congrArg w
  ext
  exact hdiv

/-- **Base `eval_S` Identity Theorem:** `eval_S (baseInst r u v) = decide (u = v)`. -/
theorem eval_S_baseInst (r : ℕ) (u v : Fin r → Bool) :
    eval_S (baseInst r u v) = decide (u = v) := by
  simp only [eval_S]
  congr 1
  apply propext
  constructor
  · rintro ⟨x, hx⟩
    -- 1. Four odd-parity anchor triples force x_0 = x_1 = x_2 = x_3 = false
    have h012 := hx (anc012 r)
    rw [baseInst_anc012,
      extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])] at h012
    have h013 := hx (anc013 r)
    rw [baseInst_anc013,
      extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3])] at h013
    have h023 := hx (anc023 r)
    rw [baseInst_anc023,
      extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3])] at h023
    have h123 := hx (anc123 r)
    rw [baseInst_anc123,
      extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3])] at h123
    have hAnc : x (v0 r) = false ∧ x (v1 r) = false ∧ x (v2 r) = false ∧ x (v3 r) = false := by
      cases hx0 : x (v0 r) <;> cases hx1 : x (v1 r) <;>
        cases hx2 : x (v2 r) <;> cases hx3 : x (v3 r) <;>
        simp [hx0, hx1, hx2, hx3] at h012 h013 h023 h123 ⊢
    -- 2. Block, Alice, and Bob triples force u j = x (vA j) = !x (vB j) = v j for every j
    funext j
    have hBlk := hx (blkTriple j)
    rw [baseInst_blk,
      extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3])] at hBlk
    have hAl := hx (aliceTriple j)
    rw [baseInst_alice,
      extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3])] at hAl
    have hBo := hx (bobTriple j)
    rw [baseInst_bob,
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3])] at hBo
    rcases hAnc with ⟨hx0, hx1, hx2, hx3⟩
    rw [hx0] at hBlk
    rw [hx1, hx2] at hAl
    rw [hx2, hx3] at hBo
    cases hA : x (vA j) <;> cases hB : x (vB j) <;>
      cases hu : u j <;> cases hv : v j <;>
      simp [hA, hB, hu, hv] at hBlk hAl hBo ⊢
  · rintro rfl
    refine ⟨witnessAssign r u, fun T => ?_⟩
    classical
    by_cases h1 : T = anc012 r
    · subst h1
      rw [baseInst_anc012,
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.1,
        (witnessAssign_anchors r u).2.2.1]
    by_cases h2 : T = anc013 r
    · subst h2
      rw [baseInst_anc013,
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases h3 : T = anc023 r
    · subst h3
      rw [baseInst_anc023,
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases h4 : T = anc123 r
    · subst h4
      rw [baseInst_anc123,
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3])]
      simp [(witnessAssign_anchors r u).2.1, (witnessAssign_anchors r u).2.2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases hB : ∃ j : Fin r, T = blkTriple j
    · rcases hB with ⟨j, rfl⟩
      rw [baseInst_blk,
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3])]
      simp [(witnessAssign_anchors r u).1]
    by_cases hA : ∃ j : Fin r, T = aliceTriple j
    · rcases hA with ⟨j, rfl⟩
      rw [baseInst_alice,
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3])]
      simp
    by_cases hV : ∃ j : Fin r, T = bobTriple j
    · rcases hV with ⟨j, rfl⟩
      rw [baseInst_bob,
        extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
        witnessAssign_vB]
      cases u j <;> simp [(witnessAssign_anchors r u).2.2.1, (witnessAssign_anchors r u).2.2.2]
    · simp [baseInst, h1, h2, h3, h4, hB, hA, hV]

/-- **Base `eval_L` Theorem:** `eval_L (baseInst r u v) = true` everywhere. -/
theorem eval_L_baseInst (r : ℕ) (u v : Fin r → Bool) :
    eval_L (baseInst r u v) = true := by
  rw [eval_L, decide_eq_true_iff]
  intro T
  classical
  by_cases hV : ∃ j : Fin r, T = bobTriple j
  · rcases hV with ⟨j, rfl⟩
    refine ⟨projTriple (bobTriple j) (witnessAssign r v), ?_⟩
    rw [baseInst_bob,
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
      extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3]),
      witnessAssign_vB]
    cases v j <;> simp [(witnessAssign_anchors r v).2.2.1, (witnessAssign_anchors r v).2.2.2]
  · -- On every non-Bob triple, `baseInst r u v T` agrees with `baseInst r u u T`!
    refine ⟨projTriple T (witnessAssign r u), ?_⟩
    have hSame : baseInst r u v T = baseInst r u u T := by
      funext p
      by_cases h1 : T = anc012 r
      · subst h1; simp [baseInst_anc012]
      by_cases h2 : T = anc013 r
      · subst h2; simp [baseInst_anc013]
      by_cases h3 : T = anc023 r
      · subst h3; simp [baseInst_anc023]
      by_cases h4 : T = anc123 r
      · subst h4; simp [baseInst_anc123]
      by_cases hB : ∃ j : Fin r, T = blkTriple j
      · rcases hB with ⟨j, rfl⟩; simp [baseInst_blk]
      by_cases hA : ∃ j : Fin r, T = aliceTriple j
      · rcases hA with ⟨j, rfl⟩; simp [baseInst_alice]
      · simp [baseInst, h1, h2, h3, h4, hB, hA, hV]
    rw [hSame]
    -- And `witnessAssign r u` satisfies every triple of `baseInst r u u`!
    by_cases h1 : T = anc012 r
    · subst h1
      rw [baseInst_anc012,
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.1,
        (witnessAssign_anchors r u).2.2.1]
    by_cases h2 : T = anc013 r
    · subst h2
      rw [baseInst_anc013,
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases h3 : T = anc023 r
    · subst h3
      rw [baseInst_anc023,
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc023, mkTriple3])]
      simp [(witnessAssign_anchors r u).1, (witnessAssign_anchors r u).2.2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases h4 : T = anc123 r
    · subst h4
      rw [baseInst_anc123,
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [anc123, mkTriple3])]
      simp [(witnessAssign_anchors r u).2.1, (witnessAssign_anchors r u).2.2.1,
        (witnessAssign_anchors r u).2.2.2]
    by_cases hB : ∃ j : Fin r, T = blkTriple j
    · rcases hB with ⟨j, rfl⟩
      rw [baseInst_blk,
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [blkTriple, mkTriple3])]
      simp [(witnessAssign_anchors r u).1]
    by_cases hA : ∃ j : Fin r, T = aliceTriple j
    · rcases hA with ⟨j, rfl⟩
      rw [baseInst_alice,
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3]),
        extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3])]
      simp
    · simp [baseInst, h1, h2, h3, h4, hB, hA, hV]

/-- Helper criterion for `inEBool A w = true` via flipping `w` in a global assignment `x`. -/
private lemma inEBool_of_witness {m : ℕ} (A : Instance m) (T : Triple m) (w : Fin m)
    (hw : w ∈ T.1) (x : Fin m → Bool)
    (hDiff : A T (projTriple T x) ≠ A T (projTriple T (Function.update x w (!x w)))) :
    inEBool A w = true := by
  rw [inEBool, decide_eq_true_iff]
  let k : Fin 3 := (T.1.orderIsoOfFin T.2).symm ⟨w, hw⟩
  refine ⟨T, k, projTriple T x, by simp [k], ?_⟩
  rw [flipPat_projTriple T x hw]
  exact hDiff

/-- **Base `cardE` Theorem:** Every variable `w : Fin (2 * r + 4)` is flip-sensitive, so
`cardE (baseInst r u v) = 2 * r + 4`. -/
theorem cardE_baseInst (r : ℕ) (u v : Fin r → Bool) :
    cardE (baseInst r u v) = 2 * r + 4 := by
  have hAll : ∀ w : Fin (2 * r + 4), inEBool (baseInst r u v) w = true := by
    intro w
    let z0 : Fin (2 * r + 4) → Bool := fun _ => false
    by_cases hw0 : w = v0 r
    · subst hw0
      apply inEBool_of_witness _ (anc012 r) (v0 r) (by simp [anc012, mkTriple3]) z0
      rw [baseInst_anc012, baseInst_anc012]
      repeat rw [extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])]
      simp [z0, (v01_ne r).symm, (v02_ne r).symm]
    by_cases hw1 : w = v1 r
    · subst hw1
      apply inEBool_of_witness _ (anc012 r) (v1 r) (by simp [anc012, mkTriple3]) z0
      rw [baseInst_anc012, baseInst_anc012]
      repeat rw [extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])]
      simp [z0, v01_ne r, (v12_ne r).symm]
    by_cases hw2 : w = v2 r
    · subst hw2
      apply inEBool_of_witness _ (anc012 r) (v2 r) (by simp [anc012, mkTriple3]) z0
      rw [baseInst_anc012, baseInst_anc012]
      repeat rw [extPat_projTriple_of_mem _ _ (by simp [anc012, mkTriple3])]
      simp [z0, v02_ne r, v12_ne r]
    by_cases hw3 : w = v3 r
    · subst hw3
      apply inEBool_of_witness _ (anc013 r) (v3 r) (by simp [anc013, mkTriple3]) z0
      rw [baseInst_anc013, baseInst_anc013]
      repeat rw [extPat_projTriple_of_mem _ _ (by simp [anc013, mkTriple3])]
      simp [z0, v03_ne r, v13_ne r]
    · have hge4 : 4 ≤ w.val := by
        by_contra hlt
        have : w.val = 0 ∨ w.val = 1 ∨ w.val = 2 ∨ w.val = 3 := by omega
        rcases this with h | h | h | h
        · exact hw0 (Fin.ext h)
        · exact hw1 (Fin.ext h)
        · exact hw2 (Fin.ext h)
        · exact hw3 (Fin.ext h)
      let j : Fin r := ⟨(w.val - 4) / 2, by omega⟩
      by_cases heven : (w.val - 4) % 2 = 0
      · have hwA : w = vA j := Fin.ext (by simp [vA, j]; omega)
        rw [hwA]
        apply inEBool_of_witness _ (aliceTriple j) (vA j) (by simp [aliceTriple, mkTriple3]) z0
        rw [baseInst_alice, baseInst_alice]
        repeat rw [extPat_projTriple_of_mem _ _ (by simp [aliceTriple, mkTriple3])]
        have h1A : v1 r ≠ vA j := ne_of_apply_ne Fin.val (by simp [v1, vA])
        have h2A : v2 r ≠ vA j := ne_of_apply_ne Fin.val (by simp [v2, vA])
        cases u j <;> simp [z0, h1A, h2A]
      · have hwB : w = vB j := Fin.ext (by simp [vB, j]; omega)
        rw [hwB]
        apply inEBool_of_witness _ (bobTriple j) (vB j) (by simp [bobTriple, mkTriple3]) z0
        rw [baseInst_bob, baseInst_bob]
        repeat rw [extPat_projTriple_of_mem _ _ (by simp [bobTriple, mkTriple3])]
        have h2B : v2 r ≠ vB j := ne_of_apply_ne Fin.val (by simp [v2, vB])
        have h3B : v3 r ≠ vB j := ne_of_apply_ne Fin.val (by simp [v3, vB])
        cases v j <;> simp [z0, h2B, h3B]
  simp only [cardE, hAll, Finset.filter_true_of_mem (fun _ _ => trivial),
    Finset.card_univ, Fintype.card_fin]

/-- **Base `eval_K` Theorem:** For `k < 2 * r + 4`, `eval_K k (baseInst r u v) = !decide (u = v)`. -/
theorem eval_K_baseInst (r k : ℕ) (hk : k < 2 * r + 4) (u v : Fin r → Bool) :
    eval_K k (baseInst r u v) = !decide (u = v) := by
  simp [eval_K, cardE_baseInst, hk, eval_L_baseInst, eval_S_baseInst]

/-! ## 5. The `Nat.choose (2 * r + 4) (r + 2)` Balanced Majority Triple-Cuts -/

/-- The majority triple-cut side A induced by any vertex subset `S : Finset (Fin m)`:
all triples `T` having at least `2` vertices in `S`. -/
def majCutA {m : ℕ} (S : Finset (Fin m)) : Finset (Triple m) :=
  Finset.univ.filter (fun T : Triple m => 2 ≤ (T.1 ∩ S).card)

/-- Complement side B of the majority triple-cut: all triples having at most `1` vertex in `S`. -/
def majCutB {m : ℕ} (S : Finset (Fin m)) : Finset (Triple m) :=
  (majCutA S)ᶜ

theorem mem_majCutA_iff {m : ℕ} (S : Finset (Fin m)) (T : Triple m) :
    T ∈ majCutA S ↔ 2 ≤ (T.1 ∩ S).card := by
  simp [majCutA]

theorem mem_majCutB_iff {m : ℕ} (S : Finset (Fin m)) (T : Triple m) :
    T ∈ majCutB S ↔ (T.1 ∩ S).card ≤ 1 := by
  simp only [majCutB, Finset.mem_compl, mem_majCutA_iff]
  omega

/-- Complementing `S ↦ Sᶜ` swaps `majCutA` and `majCutB`! -/
theorem majCutA_compl {m : ℕ} (S : Finset (Fin m)) :
    majCutA (Sᶜ) = majCutB S := by
  ext T
  rw [mem_majCutA_iff, mem_majCutB_iff]
  have hSplit : (T.1 ∩ S).card + (T.1 ∩ Sᶜ).card = 3 := by
    have hd : Disjoint (T.1 ∩ S) (T.1 ∩ Sᶜ) :=
      Disjoint.mono inf_le_right inf_le_right disjoint_compl_right
    rw [← Finset.card_union_of_disjoint hd]
    have hU : (T.1 ∩ S) ∪ (T.1 ∩ Sᶜ) = T.1 := by
      ext x
      simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_compl]
      tauto
    rw [hU, T.2]
  omega

/-- Every vertex permutation `σ` mapping `S₁` onto `S₂` maps `majCutA S₁` onto `majCutA S₂`. -/
theorem card_majCutA_eq_of_perm {m : ℕ} (σ : Equiv.Perm (Fin m)) (S : Finset (Fin m)) :
    (majCutA (S.map σ.toEmbedding)).card = (majCutA S).card := by
  symm
  refine Finset.card_bij (fun T _ => permTriple σ T) ?_ ?_ ?_
  · intro T hT
    rw [mem_majCutA_iff] at hT ⊢
    have hInter : (permTriple σ T).1 ∩ S.map σ.toEmbedding = (T.1 ∩ S).map σ.toEmbedding := by
      ext y
      simp only [permTriple, Finset.mem_inter, Finset.mem_map, Equiv.toEmbedding_apply]
      constructor
      · rintro ⟨⟨a, ha, rfl⟩, ⟨b, hb, hab⟩⟩
        have : a = b := σ.injective hab.symm
        subst this
        exact ⟨a, ⟨ha, hb⟩, rfl⟩
      · rintro ⟨a, ⟨ha, hb⟩, rfl⟩
        exact ⟨⟨a, ha, rfl⟩, ⟨a, hb, rfl⟩⟩
    rw [hInter, Finset.card_map]
    exact hT
  · intro T₁ _ T₂ _ hEq
    ext x
    have hm := congrArg (fun U : Triple m => σ x ∈ U.1) hEq
    simpa [permTriple] using hm
  · intro T' hT'
    refine ⟨permTriple σ.symm T', ?_, permTriple_apply_symm σ T'⟩
    rw [mem_majCutA_iff] at hT' ⊢
    have hInter : T'.1 ∩ S.map σ.toEmbedding =
        ((permTriple σ.symm T').1 ∩ S).map σ.toEmbedding := by
      ext y
      simp only [permTriple, Finset.mem_inter, Finset.mem_map, Equiv.toEmbedding_apply]
      constructor
      · rintro ⟨hyT', ⟨b, hb, rfl⟩⟩
        exact ⟨b, ⟨⟨σ b, hyT', by simp⟩, hb⟩, rfl⟩
      · rintro ⟨a, ⟨⟨z, hz, hza⟩, haS⟩, rfl⟩
        have hzy : z = σ a := by
          have := congrArg σ hza; simpa using this
        subst hzy
        exact ⟨hz, ⟨a, haS, rfl⟩⟩
    rw [hInter, Finset.card_map] at hT'
    exact hT'

/-- Helper: whenever `S₁, S₂ : Finset (Fin m)` have the same cardinality (`S₁.card = S₂.card`),
there exists a permutation `σ : Equiv.Perm (Fin m)` with `S₁.map σ.toEmbedding = S₂`. -/
theorem exists_perm_map_eq_of_card_eq {m : ℕ} {S₁ S₂ : Finset (Fin m)}
    (hCard : S₁.card = S₂.card) :
    ∃ σ : Equiv.Perm (Fin m), S₁.map σ.toEmbedding = S₂ := by
  have hCompl : (S₁ᶜ).card = (S₂ᶜ).card := by
    rw [Finset.card_compl, Finset.card_compl, hCard]
  have e1 : ↥S₁ ≃ ↥S₂ := Fintype.equivOfCardEq (by simp [hCard])
  have e2 : ↥(S₁ᶜ) ≃ ↥(S₂ᶜ) := Fintype.equivOfCardEq (by simp [hCard])
  let p1 : Fin m ≃ (↥S₁ ⊕ ↥(S₁ᶜ)) :=
    { toFun := fun x => if hx : x ∈ S₁ then .inl ⟨x, hx⟩ else .inr ⟨x, Finset.mem_compl.mpr hx⟩
      invFun := Sum.elim Subtype.val Subtype.val
      left_inv := fun x => by by_cases hx : x ∈ S₁ <;> simp [hx]
      right_inv := by
        rintro (⟨x, hx⟩ | ⟨x, hx⟩)
        · simp [hx]
        · have hnx : x ∉ S₁ := Finset.mem_compl.mp hx
          simp [hnx] }
  let p2 : Fin m ≃ (↥S₂ ⊕ ↥(S₂ᶜ)) :=
    { toFun := fun x => if hx : x ∈ S₂ then .inl ⟨x, hx⟩ else .inr ⟨x, Finset.mem_compl.mpr hx⟩
      invFun := Sum.elim Subtype.val Subtype.val
      left_inv := fun x => by by_cases hx : x ∈ S₂ <;> simp [hx]
      right_inv := by
        rintro (⟨x, hx⟩ | ⟨x, hx⟩)
        · simp [hx]
        · have hnx : x ∉ S₂ := Finset.mem_compl.mp hx
          simp [hnx] }
  let σ : Equiv.Perm (Fin m) := (p1.trans (Equiv.sumCongr e1 e2)).trans p2.symm
  refine ⟨σ, ?_⟩
  ext y
  simp only [Finset.mem_map, Equiv.toEmbedding_apply]
  constructor
  · rintro ⟨x, hx, rfl⟩
    simp [σ, p1, p2, hx]
  · intro hy
    refine ⟨σ.symm y, ?_, by simp⟩
    have hsym : σ.symm y = p1.symm ((Equiv.sumCongr e1.symm e2.symm) (p2 y)) := rfl
    rw [hsym]
    simp [p2, hy, p1]

/-- **Exact Half-Balance of Every Majority Triple-Cut:** For every `S : Finset (Fin (2 * k))` with
`S.card = k`, `(majCutA S).card = (majCutB S).card` and each equals `Nat.choose (2 * k) 3 / 2`. -/
theorem majCut_exact_balance {k : ℕ} (S : Finset (Fin (2 * k))) (hS : S.card = k) :
    (majCutA S).card = (majCutB S).card ∧
      (majCutA S).card + (majCutB S).card = Nat.choose (2 * k) 3 := by
  have hComplCard : (Sᶜ).card = S.card := by
    rw [Finset.card_compl, Fintype.card_fin, hS]
    omega
  obtain ⟨σ, hσ⟩ := exists_perm_map_eq_of_card_eq hComplCard.symm
  have hEq : (majCutA S).card = (majCutB S).card := by
    calc (majCutA S).card
        = (majCutA (S.map σ.toEmbedding)).card := (card_majCutA_eq_of_perm σ S).symm
      _ = (majCutA (Sᶜ)).card := by rw [hσ]
      _ = (majCutB S).card := by rw [majCutA_compl]
  refine ⟨hEq, ?_⟩
  have hSum := Finset.card_add_card_compl (majCutA S)
  rw [card_triple (2 * k)] at hSum
  exact hSum

/-- **Injectivity / Distinctness of Majority Triple-Cuts:** For `3 ≤ k` and any two subsets
`S₁, S₂ : Finset (Fin (2 * k))` with `S₁.card = k` and `S₂.card = k`,
`majCutA S₁ = majCutA S₂ ↔ S₁ = S₂`. -/
theorem majCutA_inj_on_half {k : ℕ} (hk : 3 ≤ k)
    {S₁ S₂ : Finset (Fin (2 * k))} (h₁ : S₁.card = k) (h₂ : S₂.card = k) :
    majCutA S₁ = majCutA S₂ ↔ S₁ = S₂ := by
  constructor
  · intro hEq
    by_contra hNe
    -- Since `S₁.card = S₂.card` and `S₁ ≠ S₂`, `S₁ \ S₂` is nonempty.
    have hDiff1 : (S₁ \ S₂).Nonempty := by
      rw [Finset.sdiff_nonempty]
      intro hSub
      exact hNe (Finset.eq_of_subset_of_card_le hSub (by omega))
    obtain ⟨x, hx⟩ := hDiff1
    rw [Finset.mem_sdiff] at hx
    rcases hx with ⟨hx1, hx2⟩
    by_cases hInter : (S₁ ∩ S₂).Nonempty
    · -- Case 1: `∃ w ∈ S₁ ∩ S₂` and `∃ z ∉ S₁ ∪ S₂`
      obtain ⟨w, hw⟩ := hInter
      rw [Finset.mem_inter] at hw
      rcases hw with ⟨hw1, hw2⟩
      have hUnionLt : (S₁ ∪ S₂).card < 2 * k := by
        have hIU := Finset.card_union_add_card_inter S₁ S₂
        have hPos : 1 ≤ (S₁ ∩ S₂).card := Finset.card_pos.mpr ⟨w, Finset.mem_inter.mpr ⟨hw1, hw2⟩⟩
        omega
      have hComplNe : ((S₁ ∪ S₂)ᶜ).Nonempty := by
        rw [← Finset.card_pos, Finset.card_compl, Fintype.card_fin]
        omega
      obtain ⟨z, hz⟩ := hComplNe
      rw [Finset.mem_compl, Finset.mem_union, not_or] at hz
      rcases hz with ⟨hz1, hz2⟩
      have hxw : x ≠ w := fun e => hx2 (e ▸ hw2)
      have hxz : x ≠ z := fun e => hz1 (e ▸ hx1)
      have hwz : w ≠ z := fun e => hz1 (e ▸ hw1)
      let T := mkTriple3 x w z hxw hxz hwz
      have hIn1 : T ∈ majCutA S₁ := by
        rw [mem_majCutA_iff]
        have hEq1 : T.1 ∩ S₁ = {x, w} := by
          ext u
          simp only [T, mkTriple3, Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]
          constructor
          · rintro ⟨rfl | rfl | rfl, hu1⟩
            · left; rfl
            · right; rfl
            · exact False.elim (hz1 hu1)
          · rintro (rfl | rfl)
            · exact ⟨Or.inl rfl, hx1⟩
            · exact ⟨Or.inr (Or.inl rfl), hw1⟩
        rw [hEq1, Finset.card_pair hxw]
      have hNotIn2 : T ∉ majCutA S₂ := by
        rw [mem_majCutA_iff]
        have hEq2 : T.1 ∩ S₂ = {w} := by
          ext u
          simp only [T, mkTriple3, Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]
          constructor
          · rintro ⟨rfl | rfl | rfl, hu2⟩
            · exact False.elim (hx2 hu2)
            · rfl
            · exact False.elim (hz2 hu2)
          · rintro rfl
            exact ⟨Or.inr (Or.inl rfl), hw2⟩
        rw [hEq2, Finset.card_singleton]
        omega
      rw [hEq] at hIn1
      exact hNotIn2 hIn1
    · -- Case 2: `S₁ ∩ S₂ = ∅`, pick any 3-element subset of `S₁` (since `S₁.card = k ≥ 3`)
      rw [Finset.not_nonempty_iff_eq_empty] at hInter
      obtain ⟨U, hUS₁, hUcard⟩ := Finset.exists_subset_card_eq (s := S₁) (h₁.symm ▸ hk)
      let T : Triple (2 * k) := ⟨U, hUcard⟩
      have hIn1 : T ∈ majCutA S₁ := by
        rw [mem_majCutA_iff, Finset.inter_eq_left.mpr hUS₁, hUcard]
        omega
      have hNotIn2 : T ∉ majCutA S₂ := by
        rw [mem_majCutA_iff]
        have hEmpty : T.1 ∩ S₂ = ∅ := by
          rw [← Finset.subset_empty, ← hInter]
          intro a ha
          exact Finset.mem_inter.mpr ⟨hUS₁ (Finset.mem_inter.mp ha).1, (Finset.mem_inter.mp ha).2⟩
        rw [hEmpty, Finset.card_empty]
        omega
      rw [hEq] at hIn1
      exact hNotIn2 hIn1
  · rintro rfl; rfl

/-- The family of all balanced vertex halves of `Fin (2 * r + 4)` (cardinality `r + 2`). -/
def balancedVertexHalves (r : ℕ) : Finset (Finset (Fin (2 * r + 4))) :=
  (Finset.univ : Finset (Fin (2 * r + 4))).powersetCard (r + 2)

/-- The explicit family of `Nat.choose (2 * r + 4) (r + 2)` distinct balanced majority triple-cuts. -/
def majorityTripleCutFamily (r : ℕ) : Finset (Finset (Triple (2 * r + 4))) :=
  (balancedVertexHalves r).image majCutA

/-- **Exact Count of Balanced Majority Triple-Cuts:** For `1 ≤ r` (`m = 2 * r + 4 ≥ 6`),
`(majorityTripleCutFamily r).card = Nat.choose (2 * r + 4) (r + 2)`. -/
theorem card_majorityTripleCutFamily (r : ℕ) (hr : 1 ≤ r) :
    (majorityTripleCutFamily r).card = Nat.choose (2 * r + 4) (r + 2) := by
  rw [majorityTripleCutFamily, Finset.card_image_of_injOn]
  · simp [balancedVertexHalves, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  · intro S₁ hS₁ S₂ hS₂ hEq
    have hc1 : S₁.card = r + 2 := (Finset.mem_powersetCard.mp hS₁).2
    have hc2 : S₂.card = r + 2 := (Finset.mem_powersetCard.mp hS₂).2
    have hEqk : 2 * (r + 2) = 2 * r + 4 := by omega
    -- Rewrite `2 * r + 4` as `2 * (r + 2)` so `majCutA_inj_on_half` applies directly
    let k := r + 2
    have hk : 3 ≤ k := by omega
    -- Cast `Fin (2 * r + 4)` to `Fin (2 * k)` via `finCongr`
    let e : Fin (2 * r + 4) ≃ Fin (2 * k) := finCongr hEqk.symm
    let S₁' : Finset (Fin (2 * k)) := S₁.map e.toEmbedding
    let S₂' : Finset (Fin (2 * k)) := S₂.map e.toEmbedding
    have hc1' : S₁'.card = k := by simp [S₁', hc1, k]
    have hc2' : S₂'.card = k := by simp [S₂', hc2, k]
    have hCutEq' : majCutA S₁' = majCutA S₂' := by
      ext T'
      let T : Triple (2 * r + 4) := ⟨T'.1.map e.symm.toEmbedding, by simp [T'.2]⟩
      have hT : T ∈ majCutA S₁ ↔ T ∈ majCutA S₂ := by rw [hEq]
      have h1 : (T.1 ∩ S₁).card = (T'.1 ∩ S₁').card := by
        have hMap : (T.1 ∩ S₁).map e.toEmbedding = T'.1 ∩ S₁' := by
          ext y
          simp only [T, S₁', Finset.mem_map, Finset.mem_inter, Equiv.toEmbedding_apply]
          constructor
          · rintro ⟨x, ⟨⟨z, hz, rfl⟩, hxS⟩, rfl⟩
            simpa using And.intro hz ⟨e.symm z, hxS, by simp⟩
          · rintro ⟨hyT, ⟨x, hxS, rfl⟩⟩
            exact ⟨x, ⟨⟨e x, hyT, by simp⟩, hxS⟩, rfl⟩
        rw [← hMap, Finset.card_map]
      have h2 : (T.1 ∩ S₂).card = (T'.1 ∩ S₂').card := by
        have hMap : (T.1 ∩ S₂).map e.toEmbedding = T'.1 ∩ S₂' := by
          ext y
          simp only [T, S₂', Finset.mem_map, Finset.mem_inter, Equiv.toEmbedding_apply]
          constructor
          · rintro ⟨x, ⟨⟨z, hz, rfl⟩, hxS⟩, rfl⟩
            simpa using And.intro hz ⟨e.symm z, hxS, by simp⟩
          · rintro ⟨hyT, ⟨x, hxS, rfl⟩⟩
            exact ⟨x, ⟨⟨e x, hyT, by simp⟩, hxS⟩, rfl⟩
        rw [← hMap, Finset.card_map]
      rw [mem_majCutA_iff, mem_majCutA_iff, h1, h2] at hT
      simpa only [mem_majCutA_iff] using hT
    have hS' : S₁' = S₂' := (majCutA_inj_on_half hk hc1' hc2').mp hCutEq'
    ext x
    have hx := congrArg (fun U => e x ∈ U) hS'
    simpa [S₁', S₂'] using hx

/-- Base vertex half `baseHalf r = {1, 2} ∪ {2j + 4 | j < r}` of exact cardinality `r + 2`. -/
def baseHalf (r : ℕ) : Finset (Fin (2 * r + 4)) :=
  insert (v1 r) (insert (v2 r) (Finset.univ.image (@vA r)))

theorem card_baseHalf (r : ℕ) : (baseHalf r).card = r + 2 := by
  have h1notin : v1 r ∉ insert (v2 r) (Finset.univ.image (@vA r)) := by
    simp only [Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and, not_or, not_exists]
    refine ⟨v12_ne r, fun j hj => ?_⟩
    have := congrArg Fin.val hj; dsimp only [v1, vA] at this; omega
  have h2notin : v2 r ∉ Finset.univ.image (@vA r) := by
    simp only [Finset.mem_image, Finset.mem_univ, true_and, not_exists]
    intro j hj
    have := congrArg Fin.val hj; dsimp only [v2, vA] at this; omega
  have hvA_inj : Set.InjOn (@vA r) ↑(Finset.univ : Finset (Fin r)) := by
    intro i _ j _ hij
    have := congrArg Fin.val hij; dsimp only [vA] at this
    exact Fin.ext (by omega)
  rw [baseHalf, Finset.card_insert_of_notMem h1notin, Finset.card_insert_of_notMem h2notin,
    Finset.card_image_of_injOn hvA_inj, Finset.card_univ, Fintype.card_fin]

private lemma aliceTriple_mem_majCutA_base {r : ℕ} (j : Fin r) :
    aliceTriple j ∈ majCutA (baseHalf r) := by
  rw [mem_majCutA_iff]
  have hSub : (aliceTriple j).1 ⊆ baseHalf r := by
    intro x hx
    rw [aliceTriple, mem_mkTriple3_iff] at hx
    rcases hx with rfl | rfl | rfl
    · simp [baseHalf]
    · simp [baseHalf]
    · simp [baseHalf]
  rw [Finset.inter_eq_left.mpr hSub, (aliceTriple j).2]
  omega

private lemma bobTriple_not_mem_majCutA_base {r : ℕ} (j : Fin r) :
    bobTriple j ∉ majCutA (baseHalf r) := by
  rw [mem_majCutA_iff]
  have hv3_not : v3 r ∉ baseHalf r := by
    simp only [baseHalf, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and,
      not_or, not_exists]
    refine ⟨(v13_ne r).symm, (v23_ne r).symm, fun i hi => ?_⟩
    have := congrArg Fin.val hi; dsimp only [v3, vA] at this; omega
  have hvB_not : vB j ∉ baseHalf r := by
    simp only [baseHalf, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and,
      not_or, not_exists]
    refine ⟨?_, ?_, fun i hi => ?_⟩
    · intro h; have := congrArg Fin.val h; dsimp only [v1, vB] at this; omega
    · intro h; have := congrArg Fin.val h; dsimp only [v2, vB] at this; omega
    · have := congrArg Fin.val hi; dsimp only [vA, vB] at this; omega
  have hEq : (bobTriple j).1 ∩ baseHalf r = {v2 r} := by
    ext x
    simp only [bobTriple, mkTriple3, Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨rfl | rfl | rfl, hxB⟩
      · rfl
      · exact False.elim (hv3_not hxB)
      · exact False.elim (hvB_not hxB)
    · rintro rfl
      exact ⟨Or.inl rfl, by simp [baseHalf]⟩
  rw [hEq, Finset.card_singleton]
  omega

/-- Merge two instances `A_left` and `A_right` across any triple-set `C : Finset (Triple m)`. -/
def mergeCut {m : ℕ} (C : Finset (Triple m)) (A_left A_right : Instance m) : Instance m :=
  fun T p => if T ∈ C then A_left T p else A_right T p

/-- On `majCutA (baseHalf r)`, `baseInst r u v` decomposes cleanly into `baseInst r u 0` on
`majCutA (baseHalf r)` and `baseInst r 0 v` on its complement! -/
theorem baseInst_eq_mergeCut (r : ℕ) (u v : Fin r → Bool) :
    mergeCut (majCutA (baseHalf r))
      (baseInst r u (fun _ => false))
      (baseInst r (fun _ => false) v) = baseInst r u v := by
  funext T p
  dsimp only [mergeCut]
  by_cases hIn : T ∈ majCutA (baseHalf r)
  · simp only [hIn, ↓reduceIte]
    -- Since `T ∈ majCutA (baseHalf r)`, `T` cannot be any `bobTriple j`, so `v` is never read!
    have hNoBob : ¬ ∃ j : Fin r, T = bobTriple j := by
      rintro ⟨j, rfl⟩
      exact bobTriple_not_mem_majCutA_base j hIn
    by_cases h1 : T = anc012 r
    · subst h1; simp [baseInst_anc012]
    by_cases h2 : T = anc013 r
    · subst h2; simp [baseInst_anc013]
    by_cases h3 : T = anc023 r
    · subst h3; simp [baseInst_anc023]
    by_cases h4 : T = anc123 r
    · subst h4; simp [baseInst_anc123]
    by_cases hB : ∃ j : Fin r, T = blkTriple j
    · rcases hB with ⟨j, rfl⟩; simp [baseInst_blk]
    by_cases hA : ∃ j : Fin r, T = aliceTriple j
    · rcases hA with ⟨j, rfl⟩; simp [baseInst_alice]
    · simp [baseInst, h1, h2, h3, h4, hB, hA, hNoBob]
  · simp only [hIn, ↓reduceIte]
    -- Since `T ∉ majCutA (baseHalf r)`, `T` cannot be any `aliceTriple j`, so `u` is never read!
    have hNoAl : ¬ ∃ j : Fin r, T = aliceTriple j := by
      rintro ⟨j, rfl⟩
      exact hIn (aliceTriple_mem_majCutA_base j)
    by_cases h1 : T = anc012 r
    · subst h1; simp [baseInst_anc012]
    by_cases h2 : T = anc013 r
    · subst h2; simp [baseInst_anc013]
    by_cases h3 : T = anc023 r
    · subst h3; simp [baseInst_anc023]
    by_cases h4 : T = anc123 r
    · subst h4; simp [baseInst_anc123]
    by_cases hB : ∃ j : Fin r, T = blkTriple j
    · rcases hB with ⟨j, rfl⟩; simp [baseInst_blk]
    by_cases hV : ∃ j : Fin r, T = bobTriple j
    · rcases hV with ⟨j, rfl⟩; simp [baseInst_bob]
    · simp [baseInst, h1, h2, h3, h4, hB, hNoAl, hV]

/-- **Full Permuted Majority-Cut Embedding Theorem (`NEXT.md` item 3):**
For EVERY balanced majority triple-cut `C ∈ majorityTripleCutFamily r` (`m = 2 * r + 4`), there
exist explicit Alice half-instances `A_A : (Fin r → Bool) → Instance (2 * r + 4)` and Bob
half-instances `A_B : (Fin r → Bool) → Instance (2 * r + 4)` such that across `mergeCut C`:
1. `C.card = (Cᶜ).card` (exact half-balance);
2. `eval_S (mergeCut C (A_A u) (A_B v)) = decide (u = v)` (embeds `I_{2^r}`);
3. `eval_L (mergeCut C (A_A u) (A_B v)) = true` and `cardE (mergeCut C (A_A u) (A_B v)) = 2 * r + 4`;
4. for every `k < 2 * r + 4`, `eval_K k (mergeCut C (A_A u) (A_B v)) = !decide (u = v)`
   (embeds `J_{2^r} ⊕ I_{2^r}`). -/
theorem majority_cut_embeds_S_and_K (r : ℕ)
    {C : Finset (Triple (2 * r + 4))} (hC : C ∈ majorityTripleCutFamily r) :
    C.card = (Cᶜ).card ∧
    ∃ (A_A A_B : (Fin r → Bool) → Instance (2 * r + 4)),
      ∀ u v : Fin r → Bool,
        eval_S (mergeCut C (A_A u) (A_B v)) = decide (u = v) ∧
        eval_L (mergeCut C (A_A u) (A_B v)) = true ∧
        cardE (mergeCut C (A_A u) (A_B v)) = 2 * r + 4 ∧
        (∀ k < 2 * r + 4, eval_K k (mergeCut C (A_A u) (A_B v)) = !decide (u = v)) := by
  rw [majorityTripleCutFamily, Finset.mem_image] at hC
  rcases hC with ⟨S, hS, rfl⟩
  have hScard : S.card = r + 2 := (Finset.mem_powersetCard.mp hS).2
  -- Balance of `majCutA S`:
  have hBal : (majCutA S).card = ((majCutA S)ᶜ).card := by
    have hEqk : 2 * (r + 2) = 2 * r + 4 := by omega
    obtain ⟨σ₀, hσ₀⟩ := exists_perm_map_eq_of_card_eq ((card_baseHalf r).trans hScard.symm)
    -- Direct balance via `S ↔ Sᶜ`
    have hComplCard : (Sᶜ).card = S.card := by
      rw [Finset.card_compl, Fintype.card_fin, hScard]; omega
    obtain ⟨τ, hτ⟩ := exists_perm_map_eq_of_card_eq hComplCard.symm
    calc (majCutA S).card
        = (majCutA (S.map τ.toEmbedding)).card := (card_majCutA_eq_of_perm τ S).symm
      _ = (majCutA (Sᶜ)).card := by rw [hτ]
      _ = ((majCutA S)ᶜ).card := by rw [majCutA_compl]; rfl
  obtain ⟨σ, hσ⟩ := exists_perm_map_eq_of_card_eq ((card_baseHalf r).trans hScard.symm)
  refine ⟨hBal,
    fun u => permInst σ (baseInst r u (fun _ => false)),
    fun v => permInst σ (baseInst r (fun _ => false) v),
    fun u v => ?_⟩
  have hMergeEq : mergeCut (majCutA S)
      (permInst σ (baseInst r u (fun _ => false)))
      (permInst σ (baseInst r (fun _ => false) v)) =
      permInst σ (baseInst r u v) := by
    funext T p
    have hMem : T ∈ majCutA S ↔ permTriple σ.symm T ∈ majCutA (baseHalf r) := by
      rw [← hσ, mem_majCutA_iff, mem_majCutA_iff]
      have hInter : T.1 ∩ (baseHalf r).map σ.toEmbedding =
          ((permTriple σ.symm T).1 ∩ baseHalf r).map σ.toEmbedding := by
        ext y
        simp only [permTriple, Finset.mem_inter, Finset.mem_map, Equiv.toEmbedding_apply]
        constructor
        · rintro ⟨hyT, ⟨b, hb, rfl⟩⟩
          exact ⟨b, ⟨⟨σ b, hyT, by simp⟩, hb⟩, rfl⟩
        · rintro ⟨a, ⟨⟨z, hz, hza⟩, haB⟩, rfl⟩
          have hzy : z = σ a := by have := congrArg σ hza; simpa using this
          subst hzy
          exact ⟨hz, ⟨a, haB, rfl⟩⟩
      rw [hInter, Finset.card_map]
    conv_rhs => rw [← baseInst_eq_mergeCut r u v]
    dsimp only [mergeCut, permInst]
    by_cases hT : T ∈ majCutA S
    · have hT' : permTriple σ.symm T ∈ majCutA (baseHalf r) := hMem.mp hT
      simp [hT, hT']
    · have hT' : permTriple σ.symm T ∉ majCutA (baseHalf r) := fun h => hT (hMem.mpr h)
      simp [hT, hT']
  rw [hMergeEq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [eval_S_permInst, eval_S_baseInst]
  · rw [eval_L_permInst, eval_L_baseInst]
  · rw [cardE_permInst, cardE_baseInst]
  · intro k hk
    rw [eval_K_permInst, eval_K_baseInst r k hk]

/-! ## 6. Structural Cross-AND Factorization on `SignCircuitCut.Prog` & `Decider` -/

/-- Polymorphic extension of `Fin m → α` by one value at `Fin.last m`. -/
def snocVal {α : Type*} {m : ℕ} (w : Fin m → α) (val : α) (i : Fin (m + 1)) : α :=
  if h : i.val < m then w ⟨i.val, h⟩ else val

@[simp]
theorem snocVal_castSucc {α : Type*} {m : ℕ} (w : Fin m → α) (val : α) (i : Fin m) :
    snocVal w val i.castSucc = w i := by
  simp [snocVal, i.isLt]

@[simp]
theorem snocVal_last {α : Type*} {m : ℕ} (w : Fin m → α) (val : α) :
    snocVal w val (Fin.last m) = val := by
  simp [snocVal]

/-- Syntactic cone-of-influence side flags `(depA, depB)` for a single gate. -/
def gateDep {m : ℕ} (dep : Fin m → Bool × Bool) : Gate m → Bool × Bool
  | .const _ => (false, false)
  | .other u v => ((dep u).1 || (dep v).1, (dep u).2 || (dep v).2)
  | .change u v => ((dep u).1 || (dep v).1, (dep u).2 || (dep v).2)

/-- Whether a single gate is a cut-active (`.change` cone-mixing) gate across `(depA, depB)`. -/
def isCrossChangeGate {m : ℕ} (dep : Fin m → Bool × Bool) : Gate m → Bool
  | .change u v => ((dep u).1 || (dep v).1) && ((dep u).2 || (dep v).2)
  | _ => false

/-- Count of cut-crossing `.change` gates in `Prog m M` given initial wire flags `dep`. -/
def progCrossChangeAux : {m M : ℕ} → Prog m M → (Fin m → Bool × Bool) → ℕ
  | _, _, .nil _, _ => 0
  | _, _, .cons g rest, dep =>
      (if isCrossChangeGate dep g then 1 else 0) +
        progCrossChangeAux rest (snocVal dep (gateDep dep g))

/-- Initial wire flags induced by an input cut `isA : Fin n → Bool` (`true` = Alice, `false` = Bob). -/
def initCutDep {n : ℕ} (isA : Fin n → Bool) (i : Fin n) : Bool × Bool :=
  (isA i, !isA i)

/-- Number of cut-active `.change` gates in `D : Decider n` across input cut `isA`. -/
def deciderCrossChangeCount {n : ℕ} (D : Decider n) (isA : Fin n → Bool) : ℕ :=
  progCrossChangeAux D.prog (initCutDep isA)

/-- Merge Alice's input values (`isA i = true`) from `xA` and Bob's (`isA i = false`) from `xB`. -/
def mergeWires {n : ℕ} (isA : Fin n → Bool) (xA xB : Fin n → Bool) (i : Fin n) : Bool :=
  if isA i then xA i else xB i

/-- Structural decomposition representation of a live wire across `(xA, xB)` after `c` cut-crossing
`.change` gates:
`val(xA, xB) = α(xA) ⊕ β(xB) ⊕ ⨁_{r : Fin c} (γ r && z_r(xA, xB))`.
Meanwhile the `c` crossing gate values `z : Fin c → Bool` are uniquely reconstructed by Bob from
`2 * c` Alice summary bits `msg : Fin (2 * c) → Bool` and `xB`! -/
def linComb {c : ℕ} (a b : Bool) (γ : Fin c → Bool) (z : Fin c → Bool) : Bool :=
  xor (xor a b) ((Finset.univ.filter (fun r : Fin c => γ r && z r)).card % 2 == 1)

private lemma xor_parity_card_add {c : ℕ} (γ₁ γ₂ z : Fin c → Bool) :
    xor ((Finset.univ.filter (fun r : Fin c => γ₁ r && z r)).card % 2 == 1)
        ((Finset.univ.filter (fun r : Fin c => γ₂ r && z r)).card % 2 == 1) =
      ((Finset.univ.filter (fun r : Fin c => xor (γ₁ r) (γ₂ r) && z r)).card % 2 == 1) := by
  let A := Finset.univ.filter (fun r : Fin c => γ₁ r && z r)
  let B := Finset.univ.filter (fun r : Fin c => γ₂ r && z r)
  let D := Finset.univ.filter (fun r : Fin c => xor (γ₁ r) (γ₂ r) && z r)
  have hSymmDiff : D = (A \ B) ∪ (B \ A) := by
    ext r
    simp only [A, B, D, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_union, Finset.mem_sdiff]
    cases γ₁ r <;> cases γ₂ r <;> cases z r <;> decide
  have hCard : A.card + B.card = D.card + 2 * (A ∩ B).card := by
    have hDisj : Disjoint (A \ B) (B \ A) := disjoint_sdiff_sdiff
    rw [hSymmDiff, Finset.card_union_of_disjoint hDisj]
    have h1 := Finset.card_sdiff_add_card_inter A B
    have h2 := Finset.card_sdiff_add_card_inter B A
    rw [Finset.inter_comm B A] at h2
    omega
  have hMod : (A.card + B.card) % 2 = D.card % 2 := by omega
  change xor (A.card % 2 == 1) (B.card % 2 == 1) = (D.card % 2 == 1)
  rcases Nat.mod_two_eq_zero_or_one A.card with hA | hA <;>
    rcases Nat.mod_two_eq_zero_or_one B.card with hB | hB <;>
    rcases Nat.mod_two_eq_zero_or_one D.card with hD | hD <;>
    (try omega) <;>
    (rw [hA, hB, hD]; rfl)

private lemma linComb_xor {c : ℕ} (a₁ b₁ a₂ b₂ : Bool) (γ₁ γ₂ z : Fin c → Bool) :
    xor (linComb a₁ b₁ γ₁ z) (linComb a₂ b₂ γ₂ z) =
      linComb (xor a₁ a₂) (xor b₁ b₂) (fun r => xor (γ₁ r) (γ₂ r)) z := by
  simp only [linComb]
  rw [← xor_parity_card_add]
  cases a₁ <;> cases b₁ <;> cases a₂ <;> cases b₂ <;>
    cases ((Finset.univ.filter (fun r : Fin c => γ₁ r && z r)).card % 2 == 1) <;>
    cases ((Finset.univ.filter (fun r : Fin c => γ₂ r && z r)).card % 2 == 1) <;>
    rfl

private lemma linComb_castSucc {c : ℕ} (a b : Bool) (γ : Fin c → Bool)
    (z : Fin c → Bool) (zNew : Bool) :
    linComb a b (snocWire γ false) (snocWire z zNew) = linComb a b γ z := by
  simp only [linComb]
  congr 2
  have hBij : (Finset.univ.filter (fun r : Fin (c + 1) =>
      snocWire γ false r && snocWire z zNew r)).card =
      (Finset.univ.filter (fun r : Fin c => γ r && z r)).card := by
    symm
    refine Finset.card_bij (fun r _ => r.castSucc) ?_ ?_ ?_
    · intro r hr
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr ⊢
      simpa using hr
    · intro r₁ _ r₂ _ hEq
      exact Fin.castSucc_inj.mp hEq
    · intro r' hr'
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr'
      by_cases hlt : r'.val < c
      · refine ⟨⟨r'.val, hlt⟩, ?_, Fin.ext rfl⟩
        have hEq : r' = (⟨r'.val, hlt⟩ : Fin c).castSucc := Fin.ext rfl
        rw [hEq, snocWire_castSucc, snocWire_castSucc] at hr'
        simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using hr'
      · have hLast : r' = Fin.last c := Fin.ext (by simp; omega)
        subst hLast
        simp at hr'
  rw [hBij]

private lemma linComb_new_cross {c : ℕ} (z : Fin c → Bool) (zNew : Bool) :
    linComb false false (snocWire (fun _ : Fin c => false) true) (snocWire z zNew) = zNew := by
  simp only [linComb, Bool.xor_self, Bool.false_xor]
  by_cases hz : zNew = true
  · have hF : Finset.univ.filter (fun r : Fin (c + 1) =>
        snocWire (fun _ : Fin c => false) true r && snocWire z zNew r) = {Fin.last c} := by
      ext r
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
      by_cases hlt : r.val < c
      · have hEq : r = (⟨r.val, hlt⟩ : Fin c).castSucc := Fin.ext rfl
        have hNe : r ≠ Fin.last c := fun h => by subst h; simp at hlt
        rw [hEq, snocWire_castSucc, snocWire_castSucc]
        simp [← hEq, hNe]
      · have hEq : r = Fin.last c := Fin.ext (by simp; omega)
        subst hEq; simp [hz]
    rw [hF, Finset.card_singleton, hz]; rfl
  · have hzf : zNew = false := Bool.eq_false_iff.mpr hz
    have hF : Finset.univ.filter (fun r : Fin (c + 1) =>
        snocWire (fun _ : Fin c => false) true r && snocWire z zNew r) = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro r hr
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hr
      by_cases hlt : r.val < c
      · have hEq : r = (⟨r.val, hlt⟩ : Fin c).castSucc := Fin.ext rfl
        rw [hEq, snocWire_castSucc] at hr
        simp at hr
      · have hEq : r = Fin.last c := Fin.ext (by simp; omega)
        subst hEq
        simp [hzf] at hr
    rw [hF, Finset.card_empty, hzf]; rfl

/-- Invariant state at `m` live wires and `c` encountered cut-crossing `.change` gates. -/
structure CutState (n m c : ℕ) (isA : Fin n → Bool) where
  wEval : (Fin n → Bool) → (Fin n → Bool) → (Fin m → Bool)
  dep : Fin m → Bool × Bool
  msgA : (Fin n → Bool) → (Fin (2 * c) → Bool)
  zRec : (Fin (2 * c) → Bool) → (Fin n → Bool) → (Fin c → Bool)
  alpha : (Fin n → Bool) → (Fin m → Bool)
  beta : (Fin n → Bool) → (Fin m → Bool)
  gamma : Fin m → Fin c → Bool
  hNoB : ∀ (i : Fin m), (dep i).2 = false → ∀ xA xB₁ xB₂, wEval xA xB₁ i = wEval xA xB₂ i
  hNoA : ∀ (i : Fin m), (dep i).1 = false → ∀ xA₁ xA₂ xB, wEval xA₁ xB i = wEval xA₂ xB i
  hDecomp : ∀ xA xB (i : Fin m),
    wEval xA xB i = linComb (alpha xA i) (beta xB i) (gamma i) (zRec (msgA xA) xB)

/-- Reindex the crossing-gate counter `c` of `CutState` along an equality `c₁ = c₂`. -/
def CutState.castCount {n m c₁ c₂ : ℕ} {isA : Fin n → Bool} (h : c₁ = c₂)
    (S : CutState n m c₁ isA) : CutState n m c₂ isA :=
  h ▸ S

@[simp]
private lemma CutState.castCount_dep {n m c₁ c₂ : ℕ} {isA : Fin n → Bool} (h : c₁ = c₂)
    (S : CutState n m c₁ isA) : (S.castCount h).dep = S.dep := by
  subst h; rfl

@[simp]
private lemma CutState.castCount_wEval {n m c₁ c₂ : ℕ} {isA : Fin n → Bool} (h : c₁ = c₂)
    (S : CutState n m c₁ isA) : (S.castCount h).wEval = S.wEval := by
  subst h; rfl

/-- Advance `CutState` through one `.change u v` gate (extracted so dependent `match` never blocks
`dsimp`). -/
def stepCutStateChange {n m c : ℕ} {isA : Fin n → Bool}
    (S : CutState n m c isA) (u v : Fin m) :
    CutState n (m + 1) (c + if isCrossChangeGate S.dep (.change u v) then 1 else 0) isA :=
  if hCross : ((S.dep u).1 || (S.dep v).1) && ((S.dep u).2 || (S.dep v).2) then
    -- Cut-crossing `.change u v`: append 2 Alice bits `(alpha u, alpha v)`!
    let w' := fun xA xB =>
      snocWire (S.wEval xA xB) (changeOp (S.wEval xA xB u) (S.wEval xA xB v))
    let dep' := snocVal S.dep ((S.dep u).1 || (S.dep v).1, (S.dep u).2 || (S.dep v).2)
    let msgA' : (Fin n → Bool) → (Fin (2 * (c + 1)) → Bool) := fun xA k =>
      if hk : k.val < 2 * c then S.msgA xA ⟨k.val, hk⟩
      else if k.val = 2 * c then S.alpha xA u
      else S.alpha xA v
    let zRec' : (Fin (2 * (c + 1)) → Bool) → (Fin n → Bool) → (Fin (c + 1) → Bool) :=
      fun msg xB =>
        let zPrev := S.zRec (fun k : Fin (2 * c) => msg ⟨k.val, by omega⟩) xB
        let au := msg ⟨2 * c, by omega⟩
        let av := msg ⟨2 * c + 1, by omega⟩
        let uRec := linComb au (S.beta xB u) (S.gamma u) zPrev
        let vRec := linComb av (S.beta xB v) (S.gamma v) zPrev
        snocWire zPrev (changeOp uRec vRec)
    let rawState : CutState n (m + 1) (c + 1) isA :=
      { wEval := w'
        dep := dep'
        msgA := msgA'
        zRec := zRec'
        alpha := fun xA => snocWire (S.alpha xA) false
        beta := fun xB => snocWire (S.beta xB) false
        gamma := fun i =>
          if h : i.val < m then snocWire (S.gamma ⟨i.val, h⟩) false
          else snocWire (fun _ : Fin c => false) true
        hNoB := fun i hi xA xB₁ xB₂ => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoB _ hi xA xB₁ xB₂
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last] at hi
            simp [hi] at hCross
        hNoA := fun i hi xA₁ xA₂ xB => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoA _ hi xA₁ xA₂ xB
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last] at hi
            simp [hi] at hCross
        hDecomp := fun xA xB i => by
          have hPrefix : (fun k : Fin (2 * c) => (msgA' xA) ⟨k.val, by omega⟩) = S.msgA xA := by
            funext k
            simp [msgA', k.isLt]
          have hAu : msgA' xA ⟨2 * c, by omega⟩ = S.alpha xA u := by
            simp [msgA']
          have hAv : msgA' xA ⟨2 * c + 1, by omega⟩ = S.alpha xA v := by
            simp [msgA']
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq]
            dsimp only [w', zRec']
            simp only [snocWire_castSucc, Fin.val_castSucc, i₀.isLt, ↓reduceDIte, hPrefix]
            rw [linComb_castSucc]
            exact S.hDecomp xA xB i₀
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            dsimp only [w', zRec']
            simp only [snocWire_last, Fin.val_last, lt_irrefl, ↓reduceDIte, hPrefix, hAu, hAv]
            rw [linComb_new_cross, ← S.hDecomp xA xB u, ← S.hDecomp xA xB v] }
    rawState.castCount (by
      have hc : isCrossChangeGate S.dep (.change u v) = true := hCross
      rw [hc]; simp)
  else
    -- Purely local `.change u v` (either `depB = false` on both or `depA = false` on both):
    -- ZERO crossing bits added!
    let w' := fun xA xB =>
      snocWire (S.wEval xA xB) (changeOp (S.wEval xA xB u) (S.wEval xA xB v))
    let dep' := snocVal S.dep ((S.dep u).1 || (S.dep v).1, (S.dep u).2 || (S.dep v).2)
    let z0 : Fin n → Bool := fun _ => false
    let isPureB : Bool := !((S.dep u).1 || (S.dep v).1)
    let rawState : CutState n (m + 1) c isA :=
      { wEval := w'
        dep := dep'
        msgA := S.msgA
        zRec := S.zRec
        alpha := fun xA =>
          snocWire (S.alpha xA)
            (if isPureB then false else changeOp (S.wEval xA z0 u) (S.wEval xA z0 v))
        beta := fun xB =>
          snocWire (S.beta xB)
            (if isPureB then changeOp (S.wEval z0 xB u) (S.wEval z0 xB v) else false)
        gamma := fun i =>
          if h : i.val < m then S.gamma ⟨i.val, h⟩ else fun _ => false
        hNoB := fun i hi xA xB₁ xB₂ => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoB _ hi xA xB₁ xB₂
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last, Bool.or_eq_false_iff] at hi
            simp only [w', snocWire_last, S.hNoB u hi.1 xA xB₁ xB₂, S.hNoB v hi.2 xA xB₁ xB₂]
        hNoA := fun i hi xA₁ xA₂ xB => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoA _ hi xA₁ xA₂ xB
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last, Bool.or_eq_false_iff] at hi
            simp only [w', snocWire_last, S.hNoA u hi.1 xA₁ xA₂ xB, S.hNoA v hi.2 xA₁ xA₂ xB]
        hDecomp := fun xA xB i => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq]
            dsimp only [w']
            simp only [snocWire_castSucc, Fin.val_castSucc, i₀.isLt, ↓reduceDIte]
            exact S.hDecomp xA xB i₀
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            dsimp only [w']
            simp only [snocWire_last, Fin.val_last, lt_irrefl, ↓reduceDIte]
            by_cases hA0 : ((S.dep u).1 || (S.dep v).1) = false
            · have hPB : isPureB = true := by dsimp only [isPureB]; rw [hA0]; rfl
              rw [Bool.or_eq_false_iff] at hA0
              simp [hPB, linComb]
              rw [S.hNoA u hA0.1 xA z0 xB, S.hNoA v hA0.2 xA z0 xB]
            · have hA1 : ((S.dep u).1 || (S.dep v).1) = true :=
                Bool.eq_true_of_not_eq_false hA0
              have hB0 : ((S.dep u).2 || (S.dep v).2) = false := by
                cases hb : ((S.dep u).2 || (S.dep v).2)
                · rfl
                · exfalso; apply hCross; simp [hA1, hb]
              have hPB : isPureB = false := by dsimp only [isPureB]; rw [hA1]; rfl
              rw [Bool.or_eq_false_iff] at hB0
              simp [hPB, linComb]
              rw [S.hNoB u hB0.1 xA xB z0, S.hNoB v hB0.2 xA xB z0] }
    rawState.castCount (by
      have hc : isCrossChangeGate S.dep (.change u v) = false :=
        Bool.eq_false_iff.mpr hCross
      rw [hc]; simp)

/-- Advance `CutState` through one `Gate m`. -/
def stepCutState {n m c : ℕ} {isA : Fin n → Bool}
    (S : CutState n m c isA) (g : Gate m) :
    CutState n (m + 1) (c + if isCrossChangeGate S.dep g then 1 else 0) isA :=
  match g with
  | .const b =>
      let w' := fun xA xB => snocWire (S.wEval xA xB) b
      let dep' := snocVal S.dep (false, false)
      { wEval := w'
        dep := dep'
        msgA := S.msgA
        zRec := S.zRec
        alpha := fun xA => snocWire (S.alpha xA) b
        beta := fun xB => snocWire (S.beta xB) false
        gamma := fun i =>
          if h : i.val < m then S.gamma ⟨i.val, h⟩ else fun _ => false
        hNoB := fun i hi xA xB₁ xB₂ => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoB _ hi xA xB₁ xB₂
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq; simp [w']
        hNoA := fun i hi xA₁ xA₂ xB => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoA _ hi xA₁ xA₂ xB
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq; simp [w']
        hDecomp := fun xA xB i => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq]
            dsimp only [w']
            simp only [snocWire_castSucc, Fin.val_castSucc, i₀.isLt, ↓reduceDIte]
            exact S.hDecomp xA xB i₀
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp [w', linComb] }
  | .other u v =>
      let w' := fun xA xB =>
        snocWire (S.wEval xA xB) (otherOp (S.wEval xA xB u) (S.wEval xA xB v))
      let dep' := snocVal S.dep ((S.dep u).1 || (S.dep v).1, (S.dep u).2 || (S.dep v).2)
      { wEval := w'
        dep := dep'
        msgA := S.msgA
        zRec := S.zRec
        alpha := fun xA => snocWire (S.alpha xA) (xor (S.alpha xA u) (S.alpha xA v))
        beta := fun xB => snocWire (S.beta xB) (xor (S.beta xB u) (S.beta xB v))
        gamma := fun i =>
          if h : i.val < m then S.gamma ⟨i.val, h⟩
          else fun r => xor (S.gamma u r) (S.gamma v r)
        hNoB := fun i hi xA xB₁ xB₂ => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoB _ hi xA xB₁ xB₂
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last, Bool.or_eq_false_iff] at hi
            simp only [w', snocWire_last, S.hNoB u hi.1 xA xB₁ xB₂, S.hNoB v hi.2 xA xB₁ xB₂]
        hNoA := fun i hi xA₁ xA₂ xB => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq] at hi ⊢
            simp only [w', dep', snocVal_castSucc, snocWire_castSucc] at hi ⊢
            exact S.hNoA _ hi xA₁ xA₂ xB
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            simp only [dep', snocVal_last, Bool.or_eq_false_iff] at hi
            simp only [w', snocWire_last, S.hNoA u hi.1 xA₁ xA₂ xB, S.hNoA v hi.2 xA₁ xA₂ xB]
        hDecomp := fun xA xB i => by
          by_cases h : i.val < m
          · let i₀ : Fin m := ⟨i.val, h⟩
            have hEq : i = i₀.castSucc := Fin.ext rfl
            rw [hEq]
            dsimp only [w']
            simp only [snocWire_castSucc, Fin.val_castSucc, i₀.isLt, ↓reduceDIte]
            exact S.hDecomp xA xB i₀
          · have hEq : i = Fin.last m := Fin.ext (by simp; omega)
            subst hEq
            dsimp only [w']
            simp only [snocWire_last, Fin.val_last, lt_irrefl, ↓reduceDIte, otherOp]
            rw [S.hDecomp xA xB u, S.hDecomp xA xB v, linComb_xor]
            rfl }
  | .change u v => stepCutStateChange S u v

private lemma stepCutState_dep_and_wEval {n m c : ℕ} {isA : Fin n → Bool}
    (S : CutState n m c isA) (g : Gate m) :
    (stepCutState S g).dep = snocVal S.dep (gateDep S.dep g) ∧
    (∀ xA xB, (stepCutState S g).wEval xA xB =
      snocWire (S.wEval xA xB) (evalGate (S.wEval xA xB) g)) := by
  cases g with
  | const b => exact ⟨rfl, fun _ _ => rfl⟩
  | other u v => exact ⟨rfl, fun _ _ => rfl⟩
  | change u v =>
      change (stepCutStateChange S u v).dep = snocVal S.dep (gateDep S.dep (.change u v)) ∧
        ∀ xA xB, (stepCutStateChange S u v).wEval xA xB =
          snocWire (S.wEval xA xB) (evalGate (S.wEval xA xB) (.change u v))
      unfold stepCutStateChange
      by_cases hCross : (((S.dep u).1 || (S.dep v).1) && ((S.dep u).2 || (S.dep v).2)) = true
      · simp only [dite_eq_left hCross, CutState.castCount_dep, CutState.castCount_wEval]
        exact ⟨rfl, fun _ _ => rfl⟩
      · simp only [dite_eq_right hCross, CutState.castCount_dep, CutState.castCount_wEval]
        exact ⟨rfl, fun _ _ => rfl⟩

/-- Run `CutState` inductively across an entire straight-line program `P : Prog m M`. -/
def runCutProg : {n m M c : ℕ} → {isA : Fin n → Bool} →
    (P : Prog m M) → (S : CutState n m c isA) →
    { R : CutState n M (c + progCrossChangeAux P S.dep) isA //
      ∀ xA xB, R.wEval xA xB = evalProg P (S.wEval xA xB) }
  | _, _, _, c, _, .nil _, S =>
      ⟨S, fun _ _ => rfl⟩
  | _, _, _, c, _, .cons g rest, S => by
      let S₁ := stepCutState S g
      have hStep := stepCutState_dep_and_wEval S g
      let ⟨R, hR⟩ := runCutProg rest S₁
      have hCnt : (c + if isCrossChangeGate S.dep g then 1 else 0) +
          progCrossChangeAux rest S₁.dep =
          c + progCrossChangeAux (.cons g rest) S.dep := by
        dsimp only [S₁, progCrossChangeAux]
        rw [hStep.1]
        omega
      refine ⟨R.castCount hCnt, fun xA xB => ?_⟩
      have hCast := CutState.castCount_wEval hCnt R
      rw [hCast, hR xA xB, hStep.2 xA xB]
      rfl

/-- Initial `CutState` on `n` primary inputs before any gates (`c = 0`). -/
def initCutState {n : ℕ} (isA : Fin n → Bool) : CutState n n 0 isA where
  wEval := mergeWires isA
  dep := initCutDep isA
  msgA := fun _ => Fin.elim0
  zRec := fun _ _ => Fin.elim0
  alpha := fun xA i => if isA i then xA i else false
  beta := fun xB i => if isA i then false else xB i
  gamma := fun _ => Fin.elim0
  hNoB := fun i hi xA xB₁ xB₂ => by
    simp only [initCutDep, Bool.not_eq_false'] at hi
    simp [mergeWires, hi]
  hNoA := fun i hi xA₁ xA₂ xB => by
    simp only [initCutDep] at hi
    simp [mergeWires, hi]
  hDecomp := fun xA xB i => by
    simp only [linComb, mergeWires]
    cases isA i <;> simp

/-- **Structural Cross-AND Communication Factorization Theorem:**
Every shared-wire `{const, other, change}` circuit `D : Decider n` with
`c = deciderCrossChangeCount D isA` cut-crossing `.change` gates factors across `(xA, xB)` through
`2 * c + 1` Boolean functions of `xA` (`Fin (2 * deciderCrossChangeCount D isA + 1) → Bool`),
allowing unlimited local nonlinear `.change` computation on both sides and unlimited cross-cut
`.other` (XOR) gates. -/
theorem decider_factors_through_crossChange {n : ℕ} (D : Decider n) (isA : Fin n → Bool) :
    ∃ (fA : (Fin n → Bool) → (Fin (2 * deciderCrossChangeCount D isA + 1) → Bool))
      (dec : (Fin (2 * deciderCrossChangeCount D isA + 1) → Bool) → (Fin n → Bool) → Bool),
      ∀ xA xB : Fin n → Bool, D.eval (mergeWires isA xA xB) = dec (fA xA) xB := by
  let S₀ := initCutState isA
  let ⟨R, hR⟩ := runCutProg D.prog S₀
  have hZeroAdd : 0 + progCrossChangeAux D.prog S₀.dep = deciderCrossChangeCount D isA :=
    Nat.zero_add _
  let R' : CutState n D.totalWires (deciderCrossChangeCount D isA) isA := R.castCount hZeroAdd
  have hREval : ∀ xA xB, R'.wEval xA xB = evalProg D.prog (mergeWires isA xA xB) := by
    intro xA xB
    dsimp only [R']
    rw [CutState.castCount_wEval]
    exact hR xA xB
  cases hOut : D.out with
  | inl b =>
      refine ⟨fun _ _ => false, fun _ _ => b, fun xA xB => ?_⟩
      simp [Decider.eval, hOut]
  | inr idx =>
      let c := deciderCrossChangeCount D isA
      let fA : (Fin n → Bool) → (Fin (2 * c + 1) → Bool) := fun xA k =>
        if hk : k.val < 2 * c then R'.msgA xA ⟨k.val, hk⟩ else R'.alpha xA idx
      let dec : (Fin (2 * c + 1) → Bool) → (Fin n → Bool) → Bool := fun msg xB =>
        let msgPrefix : Fin (2 * c) → Bool := fun k => msg ⟨k.val, by omega⟩
        let aOut : Bool := msg (Fin.last (2 * c))
        linComb aOut (R'.beta xB idx) (R'.gamma idx) (R'.zRec msgPrefix xB)
      refine ⟨fA, dec, fun xA xB => ?_⟩
      simp only [Decider.eval, hOut]
      rw [← hREval xA xB, R'.hDecomp xA xB idx]
      have hPref : (fun k : Fin (2 * c) => fA xA ⟨k.val, by omega⟩) = R'.msgA xA := by
        funext k; simp [fA, k.isLt]
      have hLast : fA xA (Fin.last (2 * c)) = R'.alpha xA idx := by
        simp [fA]
      dsimp only [dec]
      rw [hPref, hLast]

/-! ## 7. Per-Cut Width & Cross-AND Lower Bounds on `eval_S` and `eval_K` -/

/-- Wire-level cut predicate on `Fin (8 * Fintype.card (Triple m))` induced by a triple-cut
`C : Finset (Triple m)` via `wirePairEquiv m`. -/
noncomputable def tripleCutWirePred {m : ℕ} (C : Finset (Triple m))
    (idx : Fin (8 * Fintype.card (Triple m))) : Bool :=
  decide (((wirePairEquiv m).symm idx).1 ∈ C)

theorem instanceWireEquiv_mergeCut {m : ℕ} (C : Finset (Triple m)) (A_L A_R : Instance m) :
    instanceWireEquiv m (mergeCut C A_L A_R) =
      mergeWires (tripleCutWirePred C) (instanceWireEquiv m A_L) (instanceWireEquiv m A_R) := by
  funext idx
  simp only [instanceWireEquiv, tripleCutWirePred, mergeWires,
    Equiv.trans_apply, Equiv.arrowCongr_apply, Equiv.curry_symm_apply]
  let tp := (wirePairEquiv m).symm idx
  change Function.uncurry (mergeCut C A_L A_R) tp =
    if decide (tp.1 ∈ C) = true then Function.uncurry A_L tp else Function.uncurry A_R tp
  rcases tp with ⟨T, p⟩
  by_cases h : T ∈ C <;> simp [Function.uncurry, mergeCut, h]

/-- **Per-Cut Cross-AND Lower Bound on `eval_S` Across Every Balanced Majority Cut:**
For every `r : ℕ`, every balanced majority triple-cut `C ∈ majorityTripleCutFamily r`
(`m = 2 * r + 4`), and every shared-wire `{const, other, change}` circuit
`D : Decider (8 * Fintype.card (Triple (2 * r + 4)))` computing `eval_S`,
`r ≤ 2 * deciderCrossChangeCount D (tripleCutWirePred C) + 1`
(hence `r / 2 ≤ c_cross`, i.e., `(m - 4) / 4 ≤ c_cross`, and `m ≤ 4 * c_cross + 6`). -/
theorem eval_S_majority_cut_crossChange_ge (r : ℕ)
    {C : Finset (Triple (2 * r + 4))} (hC : C ∈ majorityTripleCutFamily r)
    (D : Decider (8 * Fintype.card (Triple (2 * r + 4))))
    (hComputes : ∀ A : Instance (2 * r + 4), D.eval (instanceWireEquiv (2 * r + 4) A) = eval_S A) :
    r ≤ 2 * deciderCrossChangeCount D (tripleCutWirePred C) + 1 ∧
      r / 2 ≤ deciderCrossChangeCount D (tripleCutWirePred C) := by
  obtain ⟨_, A_A, A_B, hEmb⟩ := majority_cut_embeds_S_and_K r hC
  obtain ⟨fA, dec, hFact⟩ := decider_factors_through_crossChange D (tripleCutWirePred C)
  let c := deciderCrossChangeCount D (tripleCutWirePred C)
  have hCardBound := card_le_of_row_separating_factorization
    (K := fun u v : Fin r → Bool => decide (u = v))
    (hSep := fun u₁ u₂ hne => ⟨u₁, by simp [hne.symm]⟩)
    (f := fun u => fA (instanceWireEquiv (2 * r + 4) (A_A u)))
    (g := fun v => instanceWireEquiv (2 * r + 4) (A_B v))
    (dec := dec)
    (hfact := fun u v => by
      have h1 := (hEmb u v).1
      rw [← hComputes (mergeCut C (A_A u) (A_B v)), instanceWireEquiv_mergeCut] at h1
      rw [hFact] at h1
      exact h1.symm)
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at hCardBound
  have hle : r ≤ 2 * c + 1 := (Nat.pow_le_pow_iff_right (by omega : 1 < 2)).mp hCardBound
  exact ⟨hle, by omega⟩

/-- **Per-Cut Cross-AND Lower Bound on `eval_K` Across Every Balanced Majority Cut:**
For every `r ≥ 1`, `k < 2 * r + 4`, every balanced majority triple-cut
`C ∈ majorityTripleCutFamily r`, and every shared-wire `{const, other, change}` circuit `D`
computing `eval_K k`,
`r ≤ 2 * deciderCrossChangeCount D (tripleCutWirePred C) + 1`
(via `(J_{2^r} ⊕ I_{2^r})^2 = I_{2^r}` over `ZMod 2`, forcing `r / 2 ≤ c_cross` and
`2 * r + 4 ≤ 4 * c_cross + 6`). -/
theorem eval_K_majority_cut_crossChange_ge (r k : ℕ) (hr : 1 ≤ r) (hk : k < 2 * r + 4)
    {C : Finset (Triple (2 * r + 4))} (hC : C ∈ majorityTripleCutFamily r)
    (D : Decider (8 * Fintype.card (Triple (2 * r + 4))))
    (hComputes : ∀ A : Instance (2 * r + 4), D.eval (instanceWireEquiv (2 * r + 4) A) = eval_K k A) :
    r ≤ 2 * deciderCrossChangeCount D (tripleCutWirePred C) + 1 ∧
      r / 2 ≤ deciderCrossChangeCount D (tripleCutWirePred C) := by
  obtain ⟨_, A_A, A_B, hEmb⟩ := majority_cut_embeds_S_and_K r hC
  obtain ⟨fA, dec, hFact⟩ := decider_factors_through_crossChange D (tripleCutWirePred C)
  let c := deciderCrossChangeCount D (tripleCutWirePred C)
  -- Index `Fin r → Bool` by `Fin (2 ^ r)` so `matJXorI (2 ^ r)` applies directly!
  let eIdx : Fin (2 ^ r) ≃ (Fin r → Bool) :=
    (Fintype.equivFinOfCardEq (by
      rw [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin])).symm
  have heven : Even (2 ^ r) := by
    obtain ⟨r', rfl⟩ := Nat.exists_eq_add_of_le' hr
    exact ⟨2 ^ r', by ring⟩
  have hsq : matJXorI (2 ^ r) * matJXorI (2 ^ r) = 1 := matJXorI_sq_even (2 ^ r) heven
  have hLe := no_small_factorization_of_right_inv (matJXorI (2 ^ r)) (matJXorI (2 ^ r)) hsq
    (f := fun i => fA (instanceWireEquiv (2 * r + 4) (A_A (eIdx i))))
    (g := fun j => instanceWireEquiv (2 * r + 4) (A_B (eIdx j)))
    (dec := fun a b => b2z (dec a b))
    (hfact := fun i j => by
      have hK := (hEmb (eIdx i) (eIdx j)).2.2.2 k hk
      rw [← hComputes (mergeCut C (A_A (eIdx i)) (A_B (eIdx j))),
        instanceWireEquiv_mergeCut, hFact] at hK
      dsimp only [matJXorI]
      rw [hK]
      by_cases hij : i = j
      · subst hij; simp [b2z]
      · have hne : eIdx i ≠ eIdx j := eIdx.injective.ne hij
        simp [hij, hne, b2z])
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at hLe
  have hle : r ≤ 2 * c + 1 := (Nat.pow_le_pow_iff_right (by omega : 1 < 2)).mp hLe
  exact ⟨hle, by omega⟩

/-! ## 8. Simultaneous Multi-Cut Reuse-Multiplicity Double-Counting Bound (`NEXT.md` item 1) -/

/-- Check structurally along `Prog m M` that every `.change` gate in `P` is cut-active on at most
`κ` cuts in `cuts : Finset α`. -/
def progBoundedCutReuse {α : Type*} (cuts : Finset α) (κ : ℕ) :
    {m M : ℕ} → Prog m M → (α → Fin m → Bool × Bool) → Prop
  | _, _, .nil _, _ => True
  | _, _, .cons g rest, depFam =>
      (match g with
       | .change _ _ => (cuts.filter (fun a => isCrossChangeGate (depFam a) g)).card ≤ κ
       | _ => True) ∧
      progBoundedCutReuse cuts κ rest (fun a => snocVal (depFam a) (gateDep (depFam a) g))

/-- A `Decider n` has cut-reuse multiplicity bounded by `κ` across `cuts : Finset α` (`cutPred`)
when every `.change` gate in `D.prog` is cut-active across at most `κ` cuts in `cuts`. -/
def deciderBoundedCutReuse {n : ℕ} {α : Type*} (D : Decider n)
    (cuts : Finset α) (cutPred : α → Fin n → Bool) (κ : ℕ) : Prop :=
  progBoundedCutReuse cuts κ D.prog (fun a => initCutDep (cutPred a))

private lemma sum_progCrossChangeAux_le {α : Type*} (cuts : Finset α) (κ : ℕ) :
    {m M : ℕ} → (P : Prog m M) → (depFam : α → Fin m → Bool × Bool) →
    progBoundedCutReuse cuts κ P depFam →
    (∑ a ∈ cuts, progCrossChangeAux P (depFam a)) ≤ κ * P.changeCount
  | _, _, .nil _, _, _ => by simp [progCrossChangeAux, Prog.changeCount]
  | _, _, .cons (.const b) rest, depFam, hB => by
      rcases hB with ⟨_, hRest⟩
      simp only [progCrossChangeAux, isCrossChangeGate, Bool.false_eq_true, ↓reduceIte,
        zero_add, Prog.changeCount]
      exact sum_progCrossChangeAux_le cuts κ rest _ hRest
  | _, _, .cons (.other u v) rest, depFam, hB => by
      rcases hB with ⟨_, hRest⟩
      simp only [progCrossChangeAux, isCrossChangeGate, Bool.false_eq_true, ↓reduceIte,
        zero_add, Prog.changeCount]
      exact sum_progCrossChangeAux_le cuts κ rest _ hRest
  | _, _, .cons (.change u v) rest, depFam, hB => by
      rcases hB with ⟨hHead, hRest⟩
      simp only [progCrossChangeAux, Finset.sum_add_distrib, Prog.changeCount]
      have hHeadSum : (∑ a ∈ cuts, if isCrossChangeGate (depFam a) (.change u v) then 1 else 0) =
          (cuts.filter (fun a => isCrossChangeGate (depFam a) (.change u v))).card := by
        rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
      rw [hHeadSum]
      have hIH := sum_progCrossChangeAux_le cuts κ rest _ hRest
      nlinarith

/-- **Structural Double-Counting / Reuse-Multiplicity Theorem on `SignCircuitCut.Decider`:**
If every `.change` gate of `D : Decider n` is cut-active across at most `κ` cuts in `cuts`, then
`∑_{a ∈ cuts} deciderCrossChangeCount D (cutPred a) ≤ κ * D.changeCount`. -/
theorem sum_crossChangeCount_le_mul_changeCount {n : ℕ} {α : Type*}
    (D : Decider n) (cuts : Finset α) (cutPred : α → Fin n → Bool) (κ : ℕ)
    (hReuse : deciderBoundedCutReuse D cuts cutPred κ) :
    (∑ a ∈ cuts, deciderCrossChangeCount D (cutPred a)) ≤ κ * D.changeCount :=
  sum_progCrossChangeAux_le cuts κ D.prog (fun a => initCutDep (cutPred a)) hReuse

/-- **Abstract Multi-Cut Reuse Lower Bound (`NEXT.md` item 1):**
For any family `cuts : Finset α` where each cut requires `r₀ ≤ crossCount a` and total cut-incidence
is bounded by `κ * s`, `cuts.card * r₀ ≤ ∑_{a ∈ cuts} crossCount a` and `cuts.card * r₀ ≤ κ * s`. -/
theorem multicut_reuse_lower_bound {α : Type*} (cuts : Finset α)
    (crossCount : α → ℕ) (r₀ κ s : ℕ)
    (hPerCut : ∀ a ∈ cuts, r₀ ≤ crossCount a)
    (hIncidence : (∑ a ∈ cuts, crossCount a) ≤ κ * s) :
    cuts.card * r₀ ≤ (∑ a ∈ cuts, crossCount a) ∧
      cuts.card * r₀ ≤ κ * s := by
  have h1 : cuts.card * r₀ ≤ ∑ a ∈ cuts, crossCount a := by
    calc cuts.card * r₀ = ∑ _a ∈ cuts, r₀ := by rw [Finset.sum_const, smul_eq_mul]
      _ ≤ ∑ a ∈ cuts, crossCount a := Finset.sum_le_sum hPerCut
  exact ⟨h1, le_trans h1 hIncidence⟩

/-- **End-to-End Simultaneous Multi-Cut Reuse Lower Bound on `eval_K` (`NEXT.md` items 1 & 3):**
For `m = 2 * r + 4` (`1 ≤ r`, `k < 2 * r + 4`), let `D` be any shared-wire `{const, other, change}`
circuit computing `eval_K k` whose `.change` gates each cross at most `κ` of the
`L = Nat.choose (2 * r + 4) (r + 2)` balanced majority triple-cuts. Then:
1. `Nat.choose (2 * r + 4) (r + 2) * (r / 2) ≤ κ * D.changeCount`
   (i.e. `L * ⌊(m - 4) / 4⌋ ≤ κ * s`);
2. `Nat.choose (2 * r + 4) (r + 2) * (r - 1) ≤ 2 * κ * D.changeCount`
   (equivalently `L * (m - 6) ≤ 4 * κ * s`, matching `κ * s ≥ L * (m - 6) / 4` without rounding!). -/
theorem eval_K_simultaneous_multicut_reuse_bound (r k κ : ℕ) (hr : 1 ≤ r) (hk : k < 2 * r + 4)
    (D : Decider (8 * Fintype.card (Triple (2 * r + 4))))
    (hComputes : ∀ A : Instance (2 * r + 4), D.eval (instanceWireEquiv (2 * r + 4) A) = eval_K k A)
    (hReuse : deciderBoundedCutReuse D (majorityTripleCutFamily r) tripleCutWirePred κ) :
    Nat.choose (2 * r + 4) (r + 2) * (r / 2) ≤ κ * D.changeCount ∧
    Nat.choose (2 * r + 4) (r + 2) * (r - 1) ≤ 2 * κ * D.changeCount := by
  have hCard := card_majorityTripleCutFamily r hr
  have hInc := sum_crossChangeCount_le_mul_changeCount D
    (majorityTripleCutFamily r) tripleCutWirePred κ hReuse
  have h1 : (majorityTripleCutFamily r).card * (r / 2) ≤ κ * D.changeCount :=
    (multicut_reuse_lower_bound (majorityTripleCutFamily r)
      (fun C => deciderCrossChangeCount D (tripleCutWirePred C)) (r / 2) κ D.changeCount
      (fun C hC => (eval_K_majority_cut_crossChange_ge r k hr hk hC D hComputes).2) hInc).2
  have h2Sum : (majorityTripleCutFamily r).card * (r - 1) ≤
      ∑ C ∈ majorityTripleCutFamily r, 2 * deciderCrossChangeCount D (tripleCutWirePred C) := by
    calc (majorityTripleCutFamily r).card * (r - 1)
        = ∑ _C ∈ majorityTripleCutFamily r, (r - 1) := by rw [Finset.sum_const, smul_eq_mul]
      _ ≤ ∑ C ∈ majorityTripleCutFamily r, 2 * deciderCrossChangeCount D (tripleCutWirePred C) := by
          refine Finset.sum_le_sum fun C hC => ?_
          have hPer := (eval_K_majority_cut_crossChange_ge r k hr hk hC D hComputes).1
          omega
  rw [← Finset.mul_sum] at h2Sum
  rw [hCard] at h1 h2Sum
  exact ⟨h1, le_trans h2Sum (by nlinarith)⟩

/-- **End-to-End Simultaneous Multi-Cut Reuse Lower Bound on `eval_S`:** -/
theorem eval_S_simultaneous_multicut_reuse_bound (r κ : ℕ) (hr : 1 ≤ r)
    (D : Decider (8 * Fintype.card (Triple (2 * r + 4))))
    (hComputes : ∀ A : Instance (2 * r + 4), D.eval (instanceWireEquiv (2 * r + 4) A) = eval_S A)
    (hReuse : deciderBoundedCutReuse D (majorityTripleCutFamily r) tripleCutWirePred κ) :
    Nat.choose (2 * r + 4) (r + 2) * (r / 2) ≤ κ * D.changeCount ∧
    Nat.choose (2 * r + 4) (r + 2) * (r - 1) ≤ 2 * κ * D.changeCount := by
  have hCard := card_majorityTripleCutFamily r hr
  have hInc := sum_crossChangeCount_le_mul_changeCount D
    (majorityTripleCutFamily r) tripleCutWirePred κ hReuse
  have h1 : (majorityTripleCutFamily r).card * (r / 2) ≤ κ * D.changeCount :=
    (multicut_reuse_lower_bound (majorityTripleCutFamily r)
      (fun C => deciderCrossChangeCount D (tripleCutWirePred C)) (r / 2) κ D.changeCount
      (fun C hC => (eval_S_majority_cut_crossChange_ge r hC D hComputes).2) hInc).2
  have h2Sum : (majorityTripleCutFamily r).card * (r - 1) ≤
      ∑ C ∈ majorityTripleCutFamily r, 2 * deciderCrossChangeCount D (tripleCutWirePred C) := by
    calc (majorityTripleCutFamily r).card * (r - 1)
        = ∑ _C ∈ majorityTripleCutFamily r, (r - 1) := by rw [Finset.sum_const, smul_eq_mul]
      _ ≤ ∑ C ∈ majorityTripleCutFamily r, 2 * deciderCrossChangeCount D (tripleCutWirePred C) := by
          refine Finset.sum_le_sum fun C hC => ?_
          have hPer := (eval_S_majority_cut_crossChange_ge r hC D hComputes).1
          omega
  rw [← Finset.mul_sum] at h2Sum
  rw [hCard] at h1 h2Sum
  exact ⟨h1, le_trans h2Sum (by nlinarith)⟩

/-! ## 9. Kernel-Checked Global-XOR-Hash Amortization Witness (`F_conj` Mechanism) -/

/-- Cut matrix `P(u, v) = [φ_A u = φ_B v]` of an `(r - 1)`-AND conjunction
`∏_{k : Fin r} (1 ⊕ (ℓ_{A,k}(u) ⊕ ℓ_{B,k}(v)))` of `r` global affine parity wires. -/
def xorHashConjMatrix {r : ℕ} (φA φB : (Fin r → ZMod 2) ≃ (Fin r → ZMod 2)) :
    Matrix (Fin r → ZMod 2) (Fin r → ZMod 2) (ZMod 2) :=
  fun u v => if φA u = φB v then 1 else 0

/-- **Global-XOR-Hash Amortization Theorem:** Whenever the left and right `r`-bit linear hash
projections `φA, φB` on a cut are bijective (`M_A, M_B ∈ GL_r(ZMod 2)`), the `(r - 1)`-AND
conjunction matrix `P = xorHashConjMatrix φA φB` satisfies `P * Pᵀ = 1` (hence full rank `2 ^ r`),
explaining why unrestricted global XOR pre-hashing amortizes `Θ(L)` cuts with only `O(m)` ANDs! -/
theorem global_xor_conj_mul_transpose_eq_one {r : ℕ}
    (φA φB : (Fin r → ZMod 2) ≃ (Fin r → ZMod 2)) :
    xorHashConjMatrix φA φB * (xorHashConjMatrix φA φB)ᵀ = 1 := by
  classical
  ext u₁ u₂
  simp only [Matrix.mul_apply, Matrix.transpose_apply, xorHashConjMatrix, Matrix.one_apply]
  let vStar : Fin r → ZMod 2 := φB.symm (φA u₁)
  rw [Finset.sum_eq_single vStar]
  · have hv : φA u₁ = φB vStar := by simp [vStar]
    by_cases hu : u₁ = u₂
    · subst hu; simp [hv]
    · have hne : φA u₂ ≠ φB vStar := by
        rw [← hv]; exact φA.injective.ne (Ne.symm hu)
      simp [hv, hne, hu]
  · intro v _ hne
    have h1 : φA u₁ ≠ φB v := by
      intro heq
      apply hne
      apply φB.injective
      simp [vStar, heq]
    simp [h1]
  · intro hAbs
    exact False.elim (hAbs (Finset.mem_univ vStar))

/-! ## 10. Multi-Cut Radical, Gluing-Defect, & CMI Superadditivity (`Comp4` + `CharacterNetGluing` + `SeamShannon`) -/

/-- Restricted isotropic radical `rad(B|_U) = { x ∈ U | ∀ y ∈ U, B x y = 0 }` of a bilinear form
`B : E →ₗ[K] E →ₗ[K] K` on a subspace `U : Submodule K E`. -/
def radSubspace {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    (B : E →ₗ[K] E →ₗ[K] K) (U : Submodule K E) : Submodule K E where
  carrier := {x ∈ U | ∀ y ∈ U, B x y = 0}
  zero_mem' := ⟨U.zero_mem, fun _ _ => by simp⟩
  add_mem' := fun {x₁ x₂} hx₁ hx₂ =>
    ⟨U.add_mem hx₁.1 hx₂.1, fun y hy => by simp [hx₁.2 y hy, hx₂.2 y hy]⟩
  smul_mem' := fun c {x} hx =>
    ⟨U.smul_mem c hx.1, fun y hy => by simp [hx.2 y hy]⟩

/-- Radical-augmented core price `d_min(U) = dim U + dim rad(B|_U)` from `Comp4`. -/
noncomputable def corePrice {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    (B : E →ₗ[K] E →ₗ[K] K) (U : Submodule K E) : ℤ :=
  (Module.finrank K U : ℤ) + (Module.finrank K (radSubspace B U) : ℤ)

/-- **Concrete Simultaneous Radical & Core-Price Difference Theorem (extending `Comp4.simultaneous_core_price_diff`):**
For any bilinear form `B` and cut-forced subspaces `U, V ≤ E`,
`corePrice B (U ⊔ V) - corePrice B U - corePrice B V =
  dim rad(B|_{U ⊔ V}) - dim rad(B|_U) - dim rad(B|_V) - dim (U ⊓ V)`. -/
theorem simultaneous_radical_core_price_diff {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    [FiniteDimensional K E] (B : E →ₗ[K] E →ₗ[K] K) (U V : Submodule K E) :
    corePrice B (U ⊔ V) - corePrice B U - corePrice B V =
      (Module.finrank K (radSubspace B (U ⊔ V)) : ℤ) -
      (Module.finrank K (radSubspace B U) : ℤ) -
      (Module.finrank K (radSubspace B V) : ℤ) -
      (Module.finrank K (U ⊓ V : Submodule K E) : ℤ) := by
  unfold corePrice
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq U V
  omega

/-- **Strict Multi-Cut Radical Superadditivity:** Whenever two overlapping or complementary
cut-forced subspaces `U, V` create more isotropic radical dimensions in `U ⊔ V` than
`dim rad(B|_U) + dim rad(B|_V) + dim (U ⊓ V)`, `corePrice B` is strictly superadditive:
`corePrice B U + corePrice B V < corePrice B (U ⊔ V)`. -/
theorem radical_superadditivity_of_isotropic_creation {K E : Type*} [Field K]
    [AddCommGroup E] [Module K E] [FiniteDimensional K E]
    (B : E →ₗ[K] E →ₗ[K] K) (U V : Submodule K E)
    (hCreate : Module.finrank K (radSubspace B U) +
        Module.finrank K (radSubspace B V) +
        Module.finrank K (U ⊓ V : Submodule K E) <
      Module.finrank K (radSubspace B (U ⊔ V))) :
    corePrice B U + corePrice B V < corePrice B (U ⊔ V) := by
  have hDiff := simultaneous_radical_core_price_diff B U V
  omega

/-- **Unified Multi-Cut Radical, `CharacterNetGluing.gluingDefect`, & `SeamShannon.cmi` Theorem:**
For any ambient Clifford word subspace `T : WordSubspace d` containing two cut subspaces `S₁, S₂`
(`S₁ ⊔ S₂ ≤ T`), any bilinear coupling `B` on `WordSpace d`, and any stochastic seam law
`P : Ω → ℝ` (`∀ ω, 0 ≤ P ω`):
1. The ambient radical-augmented price `(dim T + dim rad(B|_T))` decomposes over the local cut
   prices `corePrice B S₁ + corePrice B S₂` into the exact sum of `CharacterNetGluing.gluingDefect T S₁ S₂`
   plus the global isotropic radical creation `dim rad(B|_T) - dim rad(B|_{S₁}) - dim rad(B|_{S₂}) - dim(S₁ ⊓ S₂)`;
2. Every conditional mutual information seam cell across any three cut readings `(u, w, y)` is
   non-negative (`0 ≤ SeamShannon.cmi u w y P`). -/
theorem multicut_radical_gluing_and_cmi_theorem {d : ℕ}
    {Ω X Z Y : Type*} [Fintype Ω] [Fintype X] [Fintype Z] [Fintype Y]
    [DecidableEq X] [DecidableEq Z] [DecidableEq Y]
    (B : WordSpace d →ₗ[ZMod 2] WordSpace d →ₗ[ZMod 2] ZMod 2)
    {T S₁ S₂ : WordSubspace d} (hT : S₁ ⊔ S₂ ≤ T)
    (u : Ω → X) (w : Ω → Z) (y : Ω → Y) {P : Ω → ℝ} (hP : ∀ ω, 0 ≤ P ω) :
    corePrice B T - corePrice B S₁ - corePrice B S₂ =
      (gluingDefect T S₁ S₂ : ℤ) +
      ((Module.finrank (ZMod 2) (radSubspace B T) : ℤ) -
        (Module.finrank (ZMod 2) (radSubspace B S₁) : ℤ) -
        (Module.finrank (ZMod 2) (radSubspace B S₂) : ℤ) -
        (Module.finrank (ZMod 2) (S₁ ⊓ S₂ : WordSubspace d) : ℤ)) ∧
    0 ≤ cmi u w y P := by
  refine ⟨?_, cmi_nonneg u w y hP⟩
  unfold corePrice gluingDefect
  have hle : Module.finrank (ZMod 2) ↥(S₁ ⊔ S₂) ≤ Module.finrank (ZMod 2) ↥T :=
    Submodule.finrank_mono hT
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq S₁ S₂
  omega

end ObeliskPvsNP.MultiCutReuse

#print axioms ObeliskPvsNP.MultiCutReuse.matJXorI_sq_even
#print axioms ObeliskPvsNP.MultiCutReuse.card_le_of_row_separating_factorization
#print axioms ObeliskPvsNP.MultiCutReuse.no_small_factorization_of_right_inv
#print axioms ObeliskPvsNP.MultiCutReuse.card_triple
#print axioms ObeliskPvsNP.MultiCutReuse.extPat_projTriple_of_mem
#print axioms ObeliskPvsNP.MultiCutReuse.projTriple_extPat
#print axioms ObeliskPvsNP.MultiCutReuse.flipPat_projTriple
#print axioms ObeliskPvsNP.MultiCutReuse.mem_permTriple
#print axioms ObeliskPvsNP.MultiCutReuse.permTriple_symm_apply
#print axioms ObeliskPvsNP.MultiCutReuse.permTriple_apply_symm
#print axioms ObeliskPvsNP.MultiCutReuse.permPat_projTriple
#print axioms ObeliskPvsNP.MultiCutReuse.permPat_left_inv
#print axioms ObeliskPvsNP.MultiCutReuse.eval_S_permInst
#print axioms ObeliskPvsNP.MultiCutReuse.eval_L_permInst
#print axioms ObeliskPvsNP.MultiCutReuse.permInst_symm_apply
#print axioms ObeliskPvsNP.MultiCutReuse.inEBool_permInst
#print axioms ObeliskPvsNP.MultiCutReuse.cardE_permInst
#print axioms ObeliskPvsNP.MultiCutReuse.eval_K_permInst
#print axioms ObeliskPvsNP.MultiCutReuse.eval_S_baseInst
#print axioms ObeliskPvsNP.MultiCutReuse.eval_L_baseInst
#print axioms ObeliskPvsNP.MultiCutReuse.cardE_baseInst
#print axioms ObeliskPvsNP.MultiCutReuse.eval_K_baseInst
#print axioms ObeliskPvsNP.MultiCutReuse.mem_majCutA_iff
#print axioms ObeliskPvsNP.MultiCutReuse.mem_majCutB_iff
#print axioms ObeliskPvsNP.MultiCutReuse.majCutA_compl
#print axioms ObeliskPvsNP.MultiCutReuse.card_majCutA_eq_of_perm
#print axioms ObeliskPvsNP.MultiCutReuse.exists_perm_map_eq_of_card_eq
#print axioms ObeliskPvsNP.MultiCutReuse.majCut_exact_balance
#print axioms ObeliskPvsNP.MultiCutReuse.majCutA_inj_on_half
#print axioms ObeliskPvsNP.MultiCutReuse.card_majorityTripleCutFamily
#print axioms ObeliskPvsNP.MultiCutReuse.card_baseHalf
#print axioms ObeliskPvsNP.MultiCutReuse.baseInst_eq_mergeCut
#print axioms ObeliskPvsNP.MultiCutReuse.majority_cut_embeds_S_and_K
#print axioms ObeliskPvsNP.MultiCutReuse.snocVal_castSucc
#print axioms ObeliskPvsNP.MultiCutReuse.snocVal_last
#print axioms ObeliskPvsNP.MultiCutReuse.decider_factors_through_crossChange
#print axioms ObeliskPvsNP.MultiCutReuse.instanceWireEquiv_mergeCut
#print axioms ObeliskPvsNP.MultiCutReuse.eval_S_majority_cut_crossChange_ge
#print axioms ObeliskPvsNP.MultiCutReuse.eval_K_majority_cut_crossChange_ge
#print axioms ObeliskPvsNP.MultiCutReuse.sum_crossChangeCount_le_mul_changeCount
#print axioms ObeliskPvsNP.MultiCutReuse.multicut_reuse_lower_bound
#print axioms ObeliskPvsNP.MultiCutReuse.eval_K_simultaneous_multicut_reuse_bound
#print axioms ObeliskPvsNP.MultiCutReuse.eval_S_simultaneous_multicut_reuse_bound
#print axioms ObeliskPvsNP.MultiCutReuse.global_xor_conj_mul_transpose_eq_one
#print axioms ObeliskPvsNP.MultiCutReuse.simultaneous_radical_core_price_diff
#print axioms ObeliskPvsNP.MultiCutReuse.radical_superadditivity_of_isotropic_creation
#print axioms ObeliskPvsNP.MultiCutReuse.multicut_radical_gluing_and_cmi_theorem
