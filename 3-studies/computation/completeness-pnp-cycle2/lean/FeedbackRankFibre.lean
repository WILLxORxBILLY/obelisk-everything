import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# Exact Quadratic Fibre Decomposition & Universal Feedback-Rank Degree Bound for `{⊕, ∧, 1}` DAGs

For any unrestricted fan-out Boolean `{⊕, ∧, 1}` DAG (and more generally, any unique-solution
Boolean product system `h_i = L_i(x, h) * R_i(x, h)` over `Bit := ZMod 2`) on `n` inputs with `s`
product gates whose internal gate-feedback dependencies factor through a `p`-dimensional feedback
map `M : (Fin s → Bit) →ₗ[Bit] (Fin p → Bit)` (`p = rank_F2(C)`):

1. **Strict-DAG Unique Solution & Fibre Bijection (`strictDAG_existsUnique`, `fibre_iff_quad_locus`):**
   Every strictly lower-triangular (acyclic) product system has a unique gate vector `h(x)` per input
   `x`, and for all `x` and `β : Fin p → Bit`:
   `M (h x) = β ↔ ∀ k : Fin p, Q_k x + A_{k,β} x = β k`,
   where `Q_k(x) = ∑ i, M_{k,i} * ℓ_i(x) * r_i(x)` is **completely independent of `β`**, and on the
   fibre `M(h x) = β` the output satisfies `f(x) = Q_0(x) + A_{0,β}(x)` with fixed quadratic part
   `Q_0(x) = ∑ i, α_i * ℓ_i(x) * r_i(x)` (`output_on_fibre_eq_quad_add_affine`).
2. **Exact Polynomial Flattening Identity (`flattened_sum_identity`):**
   `f(x) = ∑ β : Fin p → Bit, f_lift(x, β) * ∏ k : Fin p, (1 + E_k(x, β))`.
3. **Affine-Product Subcube Annihilation & Universal Feedback-Rank Degree Bound
   (`sum_prod_affine_eq_zero_of_lt`, `feedback_rank_top_cube_zero`,
   `reused_output_feedback_rank_top_cube_zero`):**
   Any product of `D < N` affine forms on `Fin N → Bit` sums to `0` over `Fin N → Bit` via a
   fixed-point-free kernel-shift involution `w ↦ w + v`. Expanding `f_lift * ∏ (1 + E_k)` into
   products of at most `2 * p + 2` (or `2 * p + 1` for reused-only outputs) affine forms on
   `Fin (n + p) → Bit` proves universally that:
   - whenever `p + 2 < n`, `∑ x : Fin n → Bit, f(x) = 0` (`deg_F2(f) ≤ rank_F2(C) + 2`), and
   - whenever the output reads only reused combinations + affine inputs and `p + 1 < n`,
     `∑ x : Fin n → Bit, f(x) = 0` (`deg_F2(f) ≤ rank_F2(C) + 1`).
-/

set_option autoImplicit false

namespace ObeliskCycle2.FeedbackRankFibre

open Finset Module

abbrev Bit := ZMod 2

/-! ## 1. Characteristic-2 Helpers and Kernel-Involution Annihilation of Affine Products -/

lemma bit_eq_zero_or_one (a : Bit) : a = 0 ∨ a = 1 := by
  revert a
  decide

lemma bit_add_self (a : Bit) : a + a = 0 := by
  rcases bit_eq_zero_or_one a with rfl | rfl <;> decide

lemma bit_prod_indicator {p : ℕ} (e : Fin p → Bit) :
    (∏ k : Fin p, (1 + e k)) = if ∀ k : Fin p, e k = 0 then 1 else 0 := by
  split_ifs with h
  · apply prod_eq_one
    intro k _
    rw [h k, add_zero]
  · push Not at h
    obtain ⟨k₀, hk₀⟩ := h
    have hk1 : e k₀ = 1 := by
      rcases bit_eq_zero_or_one (e k₀) with h0 | h1
      · exact False.elim (hk₀ h0)
      · exact h1
    apply prod_eq_zero (mem_univ k₀)
    rw [hk1]
    exact bit_add_self 1

/-- If `g : (Fin N → Bit) → Bit` is invariant under a nonzero shift `v ≠ 0`, its sum over the
entire cube `Fin N → Bit` vanishes in `ZMod 2`. -/
theorem sum_eq_zero_of_shift_invariant {N : ℕ}
    (g : (Fin N → Bit) → Bit) (v : Fin N → Bit) (hv : v ≠ 0)
    (hinv : ∀ w : Fin N → Bit, g (w + v) = g w) :
    (∑ w : Fin N → Bit, g w) = 0 := by
  have hex : ∃ i₀ : Fin N, v i₀ ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hv (funext hall)
  obtain ⟨i₀, hvi₀⟩ := hex
  have hv1 : v i₀ = 1 := by
    rcases bit_eq_zero_or_one (v i₀) with h0 | h1
    · exact False.elim (hvi₀ h0)
    · exact h1
  let S₀ : Finset (Fin N → Bit) := univ.filter (fun w => w i₀ = 0)
  let S₁ : Finset (Fin N → Bit) := univ.filter (fun w => w i₀ ≠ 0)
  have hsplit : (∑ w : Fin N → Bit, g w) = (∑ w ∈ S₀, g w) + (∑ w ∈ S₁, g w) := by
    simpa [S₀, S₁] using (sum_filter_add_sum_filter_not univ (fun w : Fin N → Bit => w i₀ = 0) g).symm
  have hbij : (∑ w ∈ S₁, g w) = ∑ w ∈ S₀, g w := by
    symm
    refine sum_bij (fun w _ => w + v) ?_ ?_ ?_ ?_
    · intro w hw
      simp only [S₀, S₁, mem_filter, mem_univ, true_and] at hw ⊢
      change w i₀ + v i₀ ≠ 0
      rw [hw, zero_add, hv1]
      decide
    · intro w₁ _ w₂ _ heq
      have hsub := congrArg (· + v) heq
      have cancel (u : Fin N → Bit) : u + v + v = u := by
        ext j; change u j + v j + v j = u j
        rw [add_assoc, bit_add_self, add_zero]
      rwa [cancel w₁, cancel w₂] at hsub
    · intro u hu
      simp only [S₁, mem_filter, mem_univ, true_and] at hu
      have hu1 : u i₀ = 1 := by
        rcases bit_eq_zero_or_one (u i₀) with h0 | h1
        · exact False.elim (hu h0)
        · exact h1
      refine ⟨u + v, ?_, ?_⟩
      · simp only [S₀, mem_filter, mem_univ, true_and]
        change u i₀ + v i₀ = 0
        rw [hu1, hv1]
        exact bit_add_self 1
      · ext j; change u j + v j + v j = u j
        rw [add_assoc, bit_add_self, add_zero]
    · intro w _
      exact (hinv w).symm
  rw [hsplit, hbij]
  exact bit_add_self _

/-- **Chevalley–Warning / Subcube Annihilation of Affine Products (`D < N`):**
Over `ZMod 2`, any product of `D < N` affine forms `w ↦ L_j w + c_j` sums to `0` over
`w : Fin N → Bit`. -/
theorem sum_prod_affine_eq_zero_of_lt {N D : ℕ} (hDN : D < N)
    (L : Fin D → ((Fin N → Bit) →ₗ[Bit] Bit)) (c : Fin D → Bit) :
    (∑ w : Fin N → Bit, ∏ j : Fin D, (L j w + c j)) = 0 := by
  let _ : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let Λ : (Fin N → Bit) →ₗ[Bit] (Fin D → Bit) := LinearMap.pi L
  have hker_pos : 0 < finrank Bit (LinearMap.ker Λ) := by
    have hrk := LinearMap.finrank_range_add_finrank_ker Λ
    have hrle : finrank Bit (LinearMap.range Λ) ≤ finrank Bit (Fin D → Bit) :=
      Submodule.finrank_le (LinearMap.range Λ)
    have hfinN : finrank Bit (Fin N → Bit) = N := by
      rw [Module.finrank_pi, Fintype.card_fin]
    have hfinD : finrank Bit (Fin D → Bit) = D := by
      rw [Module.finrank_pi, Fintype.card_fin]
    omega
  have hne_bot : LinearMap.ker Λ ≠ ⊥ := by
    intro hbot
    rw [hbot, finrank_bot] at hker_pos
    exact Nat.lt_irrefl 0 hker_pos
  obtain ⟨v, hv_mem, hv_ne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne_bot
  apply sum_eq_zero_of_shift_invariant _ v hv_ne
  intro w
  apply prod_congr rfl
  intro j _
  have hvj : L j v = 0 := by
    have h0 : Λ v = 0 := LinearMap.mem_ker.mp hv_mem
    exact congrFun h0 j
  rw [map_add, hvj, add_zero]

/-! ## 2. Inductive Span of Degree-Bounded Sums of Affine Products -/

/-- `InAffineProdSpan N D g` holds when `g : (Fin N → Bit) → Bit` is a finite sum of products of
at most `D` affine forms on `Fin N → Bit`. -/
inductive InAffineProdSpan (N : ℕ) : ℕ → ((Fin N → Bit) → Bit) → Prop
  | const (D : ℕ) (b : Bit) : InAffineProdSpan N D (fun _ => b)
  | affine {D : ℕ} (hD : 1 ≤ D) (L : (Fin N → Bit) →ₗ[Bit] Bit) (c : Bit) :
      InAffineProdSpan N D (fun w => L w + c)
  | prod_exact (D : ℕ) (L : Fin D → ((Fin N → Bit) →ₗ[Bit] Bit)) (c : Fin D → Bit) :
      InAffineProdSpan N D (fun w => ∏ j : Fin D, (L j w + c j))
  | mono {D₁ D₂ : ℕ} {g : (Fin N → Bit) → Bit} (hle : D₁ ≤ D₂) :
      InAffineProdSpan N D₁ g → InAffineProdSpan N D₂ g
  | add {D : ℕ} {g₁ g₂ : (Fin N → Bit) → Bit} :
      InAffineProdSpan N D g₁ → InAffineProdSpan N D g₂ →
      InAffineProdSpan N D (fun w => g₁ w + g₂ w)

theorem InAffineProdSpan.sum_finset {N D : ℕ} {ι : Type*} (S : Finset ι)
    (f : ι → (Fin N → Bit) → Bit) (hf : ∀ i ∈ S, InAffineProdSpan N D (f i)) :
    InAffineProdSpan N D (fun w => ∑ i ∈ S, f i w) := by
  classical
  induction S using Finset.induction_on with
  | empty =>
      simpa using InAffineProdSpan.const D 0
  | @insert a s ha ih =>
      have hhead : InAffineProdSpan N D (f a) := hf a (mem_insert_self a s)
      have htail : InAffineProdSpan N D (fun w => ∑ i ∈ s, f i w) :=
        ih (fun i hi => hf i (mem_insert_of_mem hi))
      have hsum := InAffineProdSpan.add hhead htail
      simpa [sum_insert ha] using hsum

theorem InAffineProdSpan.smul_bit {N D : ℕ} (c : Bit) {g : (Fin N → Bit) → Bit}
    (hg : InAffineProdSpan N D g) :
    InAffineProdSpan N D (fun w => c * g w) := by
  rcases bit_eq_zero_or_one c with rfl | rfl
  · simpa using InAffineProdSpan.const D 0
  · simpa using hg

/-- Every `g` in `InAffineProdSpan N D` can be multiplied by any `h` in `InAffineProdSpan N E`
to stay in `InAffineProdSpan N (D + E)`. -/
theorem InAffineProdSpan.mul {N D₁ : ℕ} {g₁ : (Fin N → Bit) → Bit}
    (hg₁ : InAffineProdSpan N D₁ g₁) :
    ∀ {D₂ : ℕ} {g₂ : (Fin N → Bit) → Bit}, InAffineProdSpan N D₂ g₂ →
      InAffineProdSpan N (D₁ + D₂) (fun w => g₁ w * g₂ w) := by
  induction hg₁ with
  | const D₁ b =>
      intro D₂ g₂ hg₂
      have hb := hg₂.smul_bit b
      exact InAffineProdSpan.mono (Nat.le_add_left D₂ D₁) hb
  | @affine D₁ hD₁ L₁ c₁ =>
      intro D₂ g₂ hg₂
      induction hg₂ with
      | const D₂ b =>
          have hb := (InAffineProdSpan.affine hD₁ L₁ c₁).smul_bit b
          have hmul : (fun w => (L₁ w + c₁) * b) = (fun w => b * (L₁ w + c₁)) := by
            funext w; ring
          rw [hmul]
          exact InAffineProdSpan.mono (Nat.le_add_right D₁ D₂) hb
      | @affine D₂ _ L₂ c₂ =>
          let Lpair : Fin 2 → ((Fin N → Bit) →ₗ[Bit] Bit) := ![L₁, L₂]
          let cpair : Fin 2 → Bit := ![c₁, c₂]
          have hp2 := InAffineProdSpan.prod_exact (N := N) 2 Lpair cpair
          have hfun : (fun w => ∏ j : Fin 2, (Lpair j w + cpair j)) =
              (fun w => (L₁ w + c₁) * (L₂ w + c₂)) := by
            funext w
            simp [Fin.prod_univ_two, Lpair, cpair]
          rw [← hfun]
          exact InAffineProdSpan.mono (by omega : 2 ≤ D₁ + D₂) hp2
      | prod_exact D₂ L₂ c₂ =>
          let Lcomb : Fin (1 + D₂) → ((Fin N → Bit) →ₗ[Bit] Bit) :=
            Fin.addCases (fun _ => L₁) L₂
          let ccomb : Fin (1 + D₂) → Bit :=
            Fin.addCases (fun _ => c₁) c₂
          have hp := InAffineProdSpan.prod_exact (N := N) (1 + D₂) Lcomb ccomb
          have hfun : (fun w => ∏ j : Fin (1 + D₂), (Lcomb j w + ccomb j)) =
              (fun w => (L₁ w + c₁) * ∏ j : Fin D₂, (L₂ j w + c₂ j)) := by
            funext w
            rw [Fin.prod_univ_add]
            simp [Lcomb, ccomb]
          rw [← hfun]
          exact InAffineProdSpan.mono (by omega : 1 + D₂ ≤ D₁ + D₂) hp
      | mono _ _ ih =>
          exact InAffineProdSpan.mono (by omega) ih
      | add _ _ ih₁ ih₂ =>
          simpa only [mul_add] using InAffineProdSpan.add ih₁ ih₂
  | prod_exact D₁ L₁ c₁ =>
      intro D₂ g₂ hg₂
      induction hg₂ with
      | const D₂ b =>
          have hb := (InAffineProdSpan.prod_exact D₁ L₁ c₁).smul_bit b
          have hmul : (fun w => (∏ j : Fin D₁, (L₁ j w + c₁ j)) * b) =
              (fun w => b * ∏ j : Fin D₁, (L₁ j w + c₁ j)) := by
            funext w; ring
          rw [hmul]
          exact InAffineProdSpan.mono (Nat.le_add_right D₁ D₂) hb
      | @affine D₂ _ L₂ c₂ =>
          let Lcomb : Fin (D₁ + 1) → ((Fin N → Bit) →ₗ[Bit] Bit) :=
            Fin.addCases L₁ (fun _ => L₂)
          let ccomb : Fin (D₁ + 1) → Bit :=
            Fin.addCases c₁ (fun _ => c₂)
          have hp := InAffineProdSpan.prod_exact (N := N) (D₁ + 1) Lcomb ccomb
          have hfun : (fun w => ∏ j : Fin (D₁ + 1), (Lcomb j w + ccomb j)) =
              (fun w => (∏ j : Fin D₁, (L₁ j w + c₁ j)) * (L₂ w + c₂)) := by
            funext w
            rw [Fin.prod_univ_add]
            simp [Lcomb, ccomb]
          rw [← hfun]
          exact InAffineProdSpan.mono (by omega : D₁ + 1 ≤ D₁ + D₂) hp
      | prod_exact D₂ L₂ c₂ =>
          let Lcomb : Fin (D₁ + D₂) → ((Fin N → Bit) →ₗ[Bit] Bit) := Fin.addCases L₁ L₂
          let ccomb : Fin (D₁ + D₂) → Bit := Fin.addCases c₁ c₂
          have hp := InAffineProdSpan.prod_exact (N := N) (D₁ + D₂) Lcomb ccomb
          have hfun : (fun w => ∏ j : Fin (D₁ + D₂), (Lcomb j w + ccomb j)) =
              (fun w => (∏ j : Fin D₁, (L₁ j w + c₁ j)) * (∏ j : Fin D₂, (L₂ j w + c₂ j))) := by
            funext w
            rw [Fin.prod_univ_add]
            simp [Lcomb, ccomb]
          rwa [hfun] at hp
      | mono _ _ ih =>
          exact InAffineProdSpan.mono (by omega) ih
      | add _ _ ih₁ ih₂ =>
          simpa only [mul_add] using InAffineProdSpan.add ih₁ ih₂
  | mono _ _ ih =>
      intro D₂ g₂ hg₂
      exact InAffineProdSpan.mono (by omega) (ih hg₂)
  | add _ _ ih₁ ih₂ =>
      intro D₂ g₂ hg₂
      simpa only [add_mul] using InAffineProdSpan.add (ih₁ hg₂) (ih₂ hg₂)

theorem InAffineProdSpan.prod_fin {N d : ℕ} :
    ∀ (m : ℕ) (f : Fin m → (Fin N → Bit) → Bit),
      (∀ k : Fin m, InAffineProdSpan N d (f k)) →
      InAffineProdSpan N (m * d) (fun w => ∏ k : Fin m, f k w)
  | 0, _, _ => by
      simpa using InAffineProdSpan.const 0 1
  | m + 1, f, hf => by
      have hhead : InAffineProdSpan N d (f 0) := hf 0
      have htail : InAffineProdSpan N (m * d) (fun w => ∏ k : Fin m, f k.succ w) :=
        InAffineProdSpan.prod_fin m (fun k => f k.succ) (fun k => hf k.succ)
      have hmul := hhead.mul htail
      have hdeg : d + m * d = (m + 1) * d := by ring
      rw [hdeg] at hmul
      simpa [Fin.prod_univ_succ] using hmul

/-- Any `g` in `InAffineProdSpan N D` with `D < N` sums to `0` over `Fin N → Bit`. -/
theorem InAffineProdSpan.sum_eq_zero_of_lt {N D : ℕ} {g : (Fin N → Bit) → Bit}
    (hg : InAffineProdSpan N D g) (hDN : D < N) :
    (∑ w : Fin N → Bit, g w) = 0 := by
  induction hg with
  | const _ b =>
      have hN : 1 ≤ N := by omega
      have hcard : Fintype.card (Fin N → Bit) = 2 ^ N := by
        simp [Fintype.card_fin]
      rw [sum_const, card_univ, hcard, nsmul_eq_mul]
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hN
      push_cast
      have h2 : (2 : Bit) = 0 := by decide
      simp [pow_add, h2]
  | @affine _ _ L c =>
      let L1 : Fin 1 → ((Fin N → Bit) →ₗ[Bit] Bit) := fun _ => L
      let c1 : Fin 1 → Bit := fun _ => c
      have h1N : 1 < N := by omega
      have hp := sum_prod_affine_eq_zero_of_lt h1N L1 c1
      simpa [L1, c1] using hp
  | prod_exact _ L c =>
      exact sum_prod_affine_eq_zero_of_lt hDN L c
  | mono hle _ ih =>
      exact ih (lt_of_le_of_lt hle hDN)
  | add _ _ ih₁ ih₂ =>
      rw [sum_add_distrib, ih₁ hDN, ih₂ hDN, add_zero]

/-! ## 3. Factored `{⊕, ∧, 1}` DAG / Unique-Solution Product System Model -/

/-- A Boolean `{⊕, ∧, 1}` product system on `n` raw inputs with `s` product gates whose internal
gate-feedback operands factor through a `p`-dimensional feedback map `M` (`p = rank_F2(C)`). -/
structure FactoredDAG (n s p : ℕ) where
  ℓ : Fin s → ((Fin n → Bit) →ₗ[Bit] Bit)
  r : Fin s → ((Fin n → Bit) →ₗ[Bit] Bit)
  u : Fin s → ((Fin p → Bit) →ₗ[Bit] Bit)
  v : Fin s → ((Fin p → Bit) →ₗ[Bit] Bit)
  a : Fin s → Bit
  b : Fin s → Bit
  M : (Fin s → Bit) →ₗ[Bit] (Fin p → Bit)
  α : Fin s → Bit
  ℓ₀ : (Fin n → Bit) →ₗ[Bit] Bit
  c₀ : Bit

namespace FactoredDAG

variable {n s p : ℕ} (D : FactoredDAG n s p)

/-- Lifted quadratic gate value at `(x, β) ∈ F_2^n × F_2^p`. -/
def hLift (x : Fin n → Bit) (β : Fin p → Bit) (i : Fin s) : Bit :=
  (D.ℓ i x + D.u i β + D.a i) * (D.r i x + D.v i β + D.b i)

/-- Lifted output polynomial at `(x, β)`. -/
def fLift (x : Fin n → Bit) (β : Fin p → Bit) : Bit :=
  D.ℓ₀ x + D.c₀ + ∑ i : Fin s, D.α i * D.hLift x β i

/-- Consistency equation `E_k(x, β) = M(hLift(x, β))_k + β_k` (`= 0 ↔ M(hLift) = β`). -/
def eqLift (x : Fin n → Bit) (β : Fin p → Bit) (k : Fin p) : Bit :=
  D.M (D.hLift x β) k + β k

/-- A vector `h : Fin s → Bit` is a valid execution of `D` on input `x`. -/
def IsExecution (x : Fin n → Bit) (h : Fin s → Bit) : Prop :=
  ∀ i : Fin s, h i = D.hLift x (D.M h) i

/-- `D` is strictly acyclic (a standard `{⊕, ∧, 1}` DAG in topological order) when gate `i`
depends only on gate indices `j < i`. -/
def IsStrictDAG : Prop :=
  ∀ (i : Fin s) (h₁ h₂ : Fin s → Bit),
    (∀ j : Fin s, j.1 < i.1 → h₁ j = h₂ j) →
      D.u i (D.M h₁) = D.u i (D.M h₂) ∧ D.v i (D.M h₁) = D.v i (D.M h₂)

/-- Every strictly acyclic `FactoredDAG` has a unique execution `h(x)` for every input `x`. -/
theorem strictDAG_existsUnique (hdag : D.IsStrictDAG) (x : Fin n → Bit) :
    ∃! h : Fin s → Bit, D.IsExecution x h := by
  have hprefix : ∀ m : ℕ, m ≤ s →
      ∃ h : Fin s → Bit,
        (∀ i : Fin s, i.1 < m → h i = D.hLift x (D.M h) i) ∧
        (∀ i : Fin s, m ≤ i.1 → h i = 0) := by
    intro m hm
    induction m with
    | zero =>
        refine ⟨0, ?_, fun _ _ => rfl⟩
        intro i hi
        exact False.elim (Nat.not_lt_zero i.1 hi)
    | succ m ih =>
        obtain ⟨h₀, hh₀, hz₀⟩ := ih (Nat.le_of_succ_le hm)
        let im : Fin s := ⟨m, hm⟩
        let val : Bit := D.hLift x (D.M h₀) im
        let h₁ : Fin s → Bit := fun i => if i.1 = m then val else h₀ i
        have hagree : ∀ j : Fin s, j.1 < m → h₁ j = h₀ j := by
          intro j hj
          simp [h₁, Nat.ne_of_lt hj]
        refine ⟨h₁, ?_, ?_⟩
        · intro i hi
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
          · have ⟨hu, hv⟩ := hdag i h₁ h₀ (fun j hj => hagree j (lt_trans hj hlt))
            rw [hagree i hlt, hh₀ i hlt]
            simp only [hLift, hu, hv]
          · have ⟨hu, hv⟩ := hdag i h₁ h₀ (fun j hj => hagree j (heq ▸ hj))
            have him : i = im := Fin.ext heq
            have h1i : h₁ i = val := by simp [h₁, heq]
            rw [h1i]
            dsimp only [val]
            rw [← him]
            simp only [hLift, hu, hv]
        · intro i hi
          have hne : i.1 ≠ m := by omega
          simp only [h₁, hne, ↓reduceIte]
          exact hz₀ i (by omega)
  obtain ⟨h, hh, _⟩ := hprefix s le_rfl
  refine ⟨h, fun i => hh i i.2, ?_⟩
  intro h' hh'
  have hall : ∀ m : ℕ, ∀ i : Fin s, i.1 < m → h' i = h i := by
    intro m
    induction m with
    | zero =>
        intro i hi
        exact False.elim (Nat.not_lt_zero i.1 hi)
    | succ m ih =>
        intro i hi
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
        · exact ih i hlt
        · have ⟨hu, hv⟩ := hdag i h' h (fun j hj => ih j (heq ▸ hj))
          rw [hh' i, hh i i.2]
          simp only [hLift, hu, hv]
  exact funext (fun i => hall s i i.2)

/-! ## 4. Exact Quadratic Fibre Decomposition & Homogeneous Quadratic Invariance -/

/-- `β`-independent homogeneous degree-2 quadratic part of gate `i`. -/
def quadGate (i : Fin s) (x : Fin n → Bit) : Bit := D.ℓ i x * D.r i x

/-- `β`-independent homogeneous degree-2 quadratic part of output `f`. -/
def quadOut (x : Fin n → Bit) : Bit := ∑ i : Fin s, D.α i * D.quadGate i x

/-- `β`-independent homogeneous degree-2 quadratic part of feedback coordinate `k`. -/
def quadFeedback (k : Fin p) (x : Fin n → Bit) : Bit :=
  D.M (fun i => D.quadGate i x) k

/-- Affine residual of gate `i` on fibre `β` (degree `≤ 1` in `x`, linear part in `span(ℓ_i, r_i)`). -/
def affGate (β : Fin p → Bit) (i : Fin s) (x : Fin n → Bit) : Bit :=
  (D.v i β + D.b i) * D.ℓ i x + (D.u i β + D.a i) * D.r i x +
    (D.u i β + D.a i) * (D.v i β + D.b i)

def affOut (β : Fin p → Bit) (x : Fin n → Bit) : Bit :=
  D.ℓ₀ x + D.c₀ + ∑ i : Fin s, D.α i * D.affGate β i x

def affFeedback (β : Fin p → Bit) (k : Fin p) (x : Fin n → Bit) : Bit :=
  D.M (fun i => D.affGate β i x) k

theorem hLift_eq_quad_add_aff (x : Fin n → Bit) (β : Fin p → Bit) (i : Fin s) :
    D.hLift x β i = D.quadGate i x + D.affGate β i x := by
  unfold hLift quadGate affGate
  ring

theorem fLift_eq_quad_add_aff (x : Fin n → Bit) (β : Fin p → Bit) :
    D.fLift x β = D.quadOut x + D.affOut β x := by
  unfold fLift quadOut affOut
  simp_rw [D.hLift_eq_quad_add_aff x β, mul_add, sum_add_distrib]
  ring

theorem M_hLift_eq_quad_add_aff (x : Fin n → Bit) (β : Fin p → Bit) (k : Fin p) :
    D.M (D.hLift x β) k = D.quadFeedback k x + D.affFeedback β k x := by
  have hfun : D.hLift x β = (fun i => D.quadGate i x) + (fun i => D.affGate β i x) := by
    funext i
    exact D.hLift_eq_quad_add_aff x β i
  rw [hfun, map_add]
  rfl

/-- **Exact Quadratic Fibre Characterization (`iff`):**
For any system with unique execution `h` at `x`, `β = M h` holds **if and only if** `x` lies on the
common quadratic locus `quadFeedback k x + affFeedback β k x = β k` (`∀ k : Fin p`), where the
homogeneous degree-2 operators `quadFeedback k` are completely independent of `β`. -/
theorem fibre_iff_quad_locus {x : Fin n → Bit} {h : Fin s → Bit}
    (hex : D.IsExecution x h) (huniq : ∀ h' : Fin s → Bit, D.IsExecution x h' → h' = h)
    (β : Fin p → Bit) :
    D.M h = β ↔ ∀ k : Fin p, D.quadFeedback k x + D.affFeedback β k x = β k := by
  constructor
  · rintro rfl k
    rw [← D.M_hLift_eq_quad_add_aff x (D.M h) k]
    have hEq : D.hLift x (D.M h) = h := funext (fun i => (hex i).symm)
    rw [hEq]
  · intro hloc
    have hM : D.M (D.hLift x β) = β := by
      funext k
      rw [D.M_hLift_eq_quad_add_aff x β k, hloc k]
    let h' : Fin s → Bit := D.hLift x β
    have hex' : D.IsExecution x h' := by
      intro i
      change D.hLift x β i = D.hLift x (D.M (D.hLift x β)) i
      rw [hM]
    have heq := huniq h' hex'
    rw [← heq]
    exact hM

/-- **Output Quadratic Invariance Across All `2^p` Fibres:**
On every fibre `M h = β`, the circuit output equals `quadOut x + affOut β x` with the very same
`β`-independent degree-2 quadratic part `quadOut`. -/
theorem output_on_fibre_eq_quad_add_affine {x : Fin n → Bit} {h : Fin s → Bit}
    (hex : D.IsExecution x h) {β : Fin p → Bit} (hβ : D.M h = β) :
    D.ℓ₀ x + D.c₀ + (∑ i : Fin s, D.α i * h i) = D.quadOut x + D.affOut β x := by
  have hh : h = D.hLift x β := funext (fun i => by rw [hex i, hβ])
  rw [hh]
  exact D.fLift_eq_quad_add_aff x β

lemma eqLift_indicator_eq {x : Fin n → Bit} {h : Fin s → Bit}
    (hex : D.IsExecution x h) (huniq : ∀ h' : Fin s → Bit, D.IsExecution x h' → h' = h)
    (β : Fin p → Bit) :
    (∏ k : Fin p, (1 + D.eqLift x β k)) = if β = D.M h then 1 else 0 := by
  rw [bit_prod_indicator]
  have hiff : (∀ k : Fin p, D.eqLift x β k = 0) ↔ β = D.M h := by
    constructor
    · intro hall
      have hloc : ∀ k : Fin p, D.quadFeedback k x + D.affFeedback β k x = β k := by
        intro k
        have hk := hall k
        unfold eqLift at hk
        rw [D.M_hLift_eq_quad_add_aff x β k] at hk
        have hadd := congrArg (· + β k) hk
        rw [add_assoc, bit_add_self, add_zero, zero_add] at hadd
        exact hadd
      exact ((D.fibre_iff_quad_locus hex huniq β).mpr hloc).symm
    · rintro rfl k
      unfold eqLift
      have hh : D.hLift x (D.M h) = h := funext (fun i => (hex i).symm)
      rw [hh]
      exact bit_add_self _
  split_ifs with h1 h2 h2
  · rfl
  · exact False.elim (h2 (hiff.mp h1))
  · exact False.elim (h1 (hiff.mpr h2))
  · rfl

/-- **Exact Polynomial Flattening Identity:**
At any input `x` with unique execution `h`, the full arbitrary-depth output equals the flat sum over
`β : Fin p → Bit` of `fLift(x, β) * ∏ k, (1 + eqLift(x, β, k))`. -/
theorem flattened_sum_identity {x : Fin n → Bit} {h : Fin s → Bit}
    (hex : D.IsExecution x h) (huniq : ∀ h' : Fin s → Bit, D.IsExecution x h' → h' = h) :
    D.ℓ₀ x + D.c₀ + (∑ i : Fin s, D.α i * h i) =
      ∑ β : Fin p → Bit, D.fLift x β * ∏ k : Fin p, (1 + D.eqLift x β k) := by
  have hterm : ∀ β : Fin p → Bit,
      D.fLift x β * (∏ k : Fin p, (1 + D.eqLift x β k)) =
        if β = D.M h then D.fLift x β else 0 := by
    intro β
    rw [D.eqLift_indicator_eq hex huniq β]
    split_ifs <;> ring
  simp_rw [hterm]
  rw [sum_ite_eq' univ (D.M h) (fun β => D.fLift x β)]
  simp only [mem_univ, ↓reduceIte]
  have hh : h = D.hLift x (D.M h) := funext (fun i => hex i)
  conv_lhs => rw [hh]
  rfl

/-! ## 5. Joint `(x, β)` Degree Bounds & Universal Feedback-Rank Degree Theorems -/

def splitX (n p : ℕ) : (Fin (n + p) → Bit) →ₗ[Bit] (Fin n → Bit) where
  toFun w i := w (Fin.castAdd p i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def splitB (n p : ℕ) : (Fin (n + p) → Bit) →ₗ[Bit] (Fin p → Bit) where
  toFun w k := w (Fin.natAdd n k)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def joinEquiv (n p : ℕ) : ((Fin n → Bit) × (Fin p → Bit)) ≃ (Fin (n + p) → Bit) where
  toFun pair := Fin.addCases pair.1 pair.2
  invFun w := (splitX n p w, splitB n p w)
  left_inv pair := by
    ext i
    · simp [splitX]
    · simp [splitB]
  right_inv w := by
    ext idx
    refine Fin.addCases (fun i => ?_) (fun k => ?_) idx
    · simp [splitX]
    · simp [splitB]

lemma hLift_in_span_two (i : Fin s) :
    InAffineProdSpan (n + p) 2
      (fun w => D.hLift (splitX n p w) (splitB n p w) i) := by
  let L₁ : (Fin (n + p) → Bit) →ₗ[Bit] Bit :=
    (D.ℓ i).comp (splitX n p) + (D.u i).comp (splitB n p)
  let L₂ : (Fin (n + p) → Bit) →ₗ[Bit] Bit :=
    (D.r i).comp (splitX n p) + (D.v i).comp (splitB n p)
  have h1 := InAffineProdSpan.affine (N := n + p) (D := 1) le_rfl L₁ (D.a i)
  have h2 := InAffineProdSpan.affine (N := n + p) (D := 1) le_rfl L₂ (D.b i)
  have hm := h1.mul h2
  simpa [hLift, L₁, L₂] using hm

lemma fLift_in_span_two :
    InAffineProdSpan (n + p) 2
      (fun w => D.fLift (splitX n p w) (splitB n p w)) := by
  have haff : InAffineProdSpan (n + p) 2
      (fun w => D.ℓ₀ (splitX n p w) + D.c₀) :=
    InAffineProdSpan.affine (by decide : 1 ≤ 2) (D.ℓ₀.comp (splitX n p)) D.c₀
  have hsum : InAffineProdSpan (n + p) 2
      (fun w => ∑ i : Fin s, D.α i * D.hLift (splitX n p w) (splitB n p w) i) := by
    apply InAffineProdSpan.sum_finset
    intro i _
    exact (D.hLift_in_span_two i).smul_bit (D.α i)
  exact InAffineProdSpan.add haff hsum

lemma one_add_eqLift_in_span_two (k : Fin p) :
    InAffineProdSpan (n + p) 2
      (fun w => 1 + D.eqLift (splitX n p w) (splitB n p w) k) := by
  let Mk : (Fin s → Bit) →ₗ[Bit] Bit :=
    (LinearMap.proj k).comp D.M
  have hMbasis : ∀ g : Fin s → Bit, Mk g = ∑ i : Fin s, Mk (Pi.single i 1) * g i := by
    intro g
    have hg : g = ∑ i : Fin s, g i • Pi.single i (1 : Bit) := by
      ext j
      simp [Pi.single_apply]
    conv_lhs => rw [hg]
    rw [map_sum]
    apply sum_congr rfl
    intro i _
    rw [map_smul, smul_eq_mul, mul_comm]
  have hfun : (fun w => 1 + D.eqLift (splitX n p w) (splitB n p w) k) =
      (fun w => ((LinearMap.proj k).comp (splitB n p) w + 1) +
        ∑ i : Fin s, Mk (Pi.single i 1) * D.hLift (splitX n p w) (splitB n p w) i) := by
    funext w
    unfold eqLift
    change 1 + (Mk (D.hLift (splitX n p w) (splitB n p w)) + splitB n p w k) = _
    rw [hMbasis]
    change 1 + ((∑ i : Fin s, Mk (Pi.single i 1) * D.hLift (splitX n p w) (splitB n p w) i) +
      splitB n p w k) = (splitB n p w k + 1) +
      ∑ i : Fin s, Mk (Pi.single i 1) * D.hLift (splitX n p w) (splitB n p w) i
    ring
  rw [hfun]
  apply InAffineProdSpan.add
  · exact InAffineProdSpan.affine (by decide : 1 ≤ 2) ((LinearMap.proj k).comp (splitB n p)) 1
  · apply InAffineProdSpan.sum_finset
    intro i _
    exact (D.hLift_in_span_two i).smul_bit (Mk (Pi.single i 1))

/-- **Universal Feedback-Rank Degree Theorem (Unique-Solution & Cyclic Product Systems):**
For *any* Boolean product system `D` on `n` inputs whose feedback dependencies factor through `p`
coordinates (`p = rank_F2(C)`) and which admits a unique execution `h(x)` for every `x`, whenever
`p + 2 < n`, the full-cube sum `∑ x, f(x)` vanishes over `ZMod 2` (equivalently, restricting onto
any subset `S` of variables with `|S| > p + 2` gives `deg_F2(f) ≤ rank_F2(C) + 2`). -/
theorem feedback_rank_top_cube_zero
    (hsol : ∀ x : Fin n → Bit, ∃! h : Fin s → Bit, D.IsExecution x h)
    (hpn : p + 2 < n)
    (out : (Fin n → Bit) → Bit)
    (hout : ∀ (x : Fin n → Bit) (h : Fin s → Bit),
      D.IsExecution x h → out x = D.ℓ₀ x + D.c₀ + ∑ i : Fin s, D.α i * h i) :
    (∑ x : Fin n → Bit, out x) = 0 := by
  have hflat : ∀ x : Fin n → Bit,
      out x = ∑ β : Fin p → Bit, D.fLift x β * ∏ k : Fin p, (1 + D.eqLift x β k) := by
    intro x
    obtain ⟨h, hex, huniq⟩ := hsol x
    rw [hout x h hex]
    exact D.flattened_sum_identity hex huniq
  simp_rw [hflat]
  let Ψ : (Fin (n + p) → Bit) → Bit := fun w =>
    D.fLift (splitX n p w) (splitB n p w) *
      ∏ k : Fin p, (1 + D.eqLift (splitX n p w) (splitB n p w) k)
  have hbij : (∑ x : Fin n → Bit, ∑ β : Fin p → Bit,
      D.fLift x β * ∏ k : Fin p, (1 + D.eqLift x β k)) =
      ∑ w : Fin (n + p) → Bit, Ψ w := by
    rw [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv (joinEquiv n p) _ Ψ (fun pair => ?_)
    dsimp only [Ψ]
    have hx : splitX n p (joinEquiv n p pair) = pair.1 := by
      ext i; simp [joinEquiv, splitX]
    have hb : splitB n p (joinEquiv n p pair) = pair.2 := by
      ext k; simp [joinEquiv, splitB]
    rw [hx, hb]
  rw [hbij]
  have hprod : InAffineProdSpan (n + p) (p * 2)
      (fun w => ∏ k : Fin p, (1 + D.eqLift (splitX n p w) (splitB n p w) k)) :=
    InAffineProdSpan.prod_fin p _ (fun k => D.one_add_eqLift_in_span_two k)
  have hΨ : InAffineProdSpan (n + p) (2 + p * 2) Ψ :=
    D.fLift_in_span_two.mul hprod
  exact hΨ.sum_eq_zero_of_lt (by omega : 2 + p * 2 < n + p)

/-- **Strict `{⊕, ∧, 1}` DAG Corollary (`deg_F2(f) ≤ rank_F2(C) + 2`):**
Every strictly acyclic `{⊕, ∧, 1}` DAG with feedback rank `p` and `p + 2 < n` has zero top-degree
ANF coefficient on `Fin n → Bit`. -/
theorem strictDAG_feedback_rank_top_cube_zero
    (hdag : D.IsStrictDAG) (hpn : p + 2 < n)
    (out : (Fin n → Bit) → Bit)
    (hout : ∀ (x : Fin n → Bit) (h : Fin s → Bit),
      D.IsExecution x h → out x = D.ℓ₀ x + D.c₀ + ∑ i : Fin s, D.α i * h i) :
    (∑ x : Fin n → Bit, out x) = 0 :=
  D.feedback_rank_top_cube_zero (D.strictDAG_existsUnique hdag) hpn out hout

/-- **Sharpened Bound for Reused-Only Readouts (`deg_F2(f) ≤ rank_F2(C) + 1`):**
If the output wire `out(x)` reads only the `p` reused feedback combinations `u₀(M h(x))` plus raw
affine inputs `ℓ₀(x) + c₀`, then `deg_F2(out) ≤ p + 1` (`p + 1 < n → ∑ x, out x = 0`). -/
theorem reused_output_feedback_rank_top_cube_zero
    (hsol : ∀ x : Fin n → Bit, ∃! h : Fin s → Bit, D.IsExecution x h)
    (u₀ : (Fin p → Bit) →ₗ[Bit] Bit)
    (hpn : p + 1 < n)
    (out : (Fin n → Bit) → Bit)
    (hout : ∀ (x : Fin n → Bit) (h : Fin s → Bit),
      D.IsExecution x h → out x = D.ℓ₀ x + D.c₀ + u₀ (D.M h)) :
    (∑ x : Fin n → Bit, out x) = 0 := by
  have hflat : ∀ x : Fin n → Bit,
      out x = ∑ β : Fin p → Bit, (D.ℓ₀ x + D.c₀ + u₀ β) * ∏ k : Fin p, (1 + D.eqLift x β k) := by
    intro x
    obtain ⟨h, hex, huniq⟩ := hsol x
    rw [hout x h hex]
    have hterm : ∀ β : Fin p → Bit,
        (D.ℓ₀ x + D.c₀ + u₀ β) * (∏ k : Fin p, (1 + D.eqLift x β k)) =
          if β = D.M h then (D.ℓ₀ x + D.c₀ + u₀ β) else 0 := by
      intro β
      rw [D.eqLift_indicator_eq hex huniq β]
      split_ifs <;> ring
    simp_rw [hterm]
    rw [sum_ite_eq' univ (D.M h) (fun β => D.ℓ₀ x + D.c₀ + u₀ β)]
    simp only [mem_univ, ↓reduceIte]
  simp_rw [hflat]
  let Ψ₁ : (Fin (n + p) → Bit) → Bit := fun w =>
    (D.ℓ₀ (splitX n p w) + D.c₀ + u₀ (splitB n p w)) *
      ∏ k : Fin p, (1 + D.eqLift (splitX n p w) (splitB n p w) k)
  have hbij : (∑ x : Fin n → Bit, ∑ β : Fin p → Bit,
      (D.ℓ₀ x + D.c₀ + u₀ β) * ∏ k : Fin p, (1 + D.eqLift x β k)) =
      ∑ w : Fin (n + p) → Bit, Ψ₁ w := by
    rw [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv (joinEquiv n p) _ Ψ₁ (fun pair => ?_)
    dsimp only [Ψ₁]
    have hx : splitX n p (joinEquiv n p pair) = pair.1 := by
      ext i; simp [joinEquiv, splitX]
    have hb : splitB n p (joinEquiv n p pair) = pair.2 := by
      ext k; simp [joinEquiv, splitB]
    rw [hx, hb]
  rw [hbij]
  have hlead : InAffineProdSpan (n + p) 1
      (fun w => D.ℓ₀ (splitX n p w) + D.c₀ + u₀ (splitB n p w)) := by
    have hfun : (fun w => D.ℓ₀ (splitX n p w) + D.c₀ + u₀ (splitB n p w)) =
        (fun w => (D.ℓ₀.comp (splitX n p) + u₀.comp (splitB n p)) w + D.c₀) := by
      funext w
      simp only [LinearMap.add_apply, LinearMap.comp_apply]
      ring
    rw [hfun]
    exact InAffineProdSpan.affine le_rfl (D.ℓ₀.comp (splitX n p) + u₀.comp (splitB n p)) D.c₀
  have hprod : InAffineProdSpan (n + p) (p * 2)
      (fun w => ∏ k : Fin p, (1 + D.eqLift (splitX n p w) (splitB n p w) k)) :=
    InAffineProdSpan.prod_fin p _ (fun k => D.one_add_eqLift_in_span_two k)
  exact (hlead.mul hprod).sum_eq_zero_of_lt (by omega : 1 + p * 2 < n + p)

/-- **Quadratic Syzygy → Purely Affine Fibre Hyperplane / Empty-Fibre Collapse:**
If a combination `λ : Fin p → Bit` annihilates the `β`-independent homogeneous quadratic feedback
map (`∀ x, ∑ k, λ k * D.quadFeedback k x = 0`), then every input `x` in fibre `M h = β` satisfies
the purely affine equation `∑ k, λ k * D.affFeedback β k x = ∑ k, λ k * β k`. -/
theorem fibre_syzygy_affine_hyperplane
    (lam : Fin p → Bit)
    (hsyz : ∀ x : Fin n → Bit, (∑ k : Fin p, lam k * D.quadFeedback k x) = 0)
    {x : Fin n → Bit} {h : Fin s → Bit}
    (hex : D.IsExecution x h) (huniq : ∀ h' : Fin s → Bit, D.IsExecution x h' → h' = h)
    {β : Fin p → Bit} (hβ : D.M h = β) :
    (∑ k : Fin p, lam k * D.affFeedback β k x) = ∑ k : Fin p, lam k * β k := by
  have hloc := (D.fibre_iff_quad_locus hex huniq β).mp hβ
  have hsum : (∑ k : Fin p, lam k * (D.quadFeedback k x + D.affFeedback β k x)) =
      ∑ k : Fin p, lam k * β k := by
    refine sum_congr rfl (fun k _ => ?_)
    rw [hloc k]
  simp_rw [mul_add, sum_add_distrib] at hsum
  rw [hsyz x, zero_add] at hsum
  exact hsum

/-- **Fibre-Constant Polar Bilinear Second Difference:**
Whenever four parallelogram corners `x, x + u, x + v, x + u + v` lie in the same feedback fibre
`M h = β`, all affine terms cancel and the second finite difference of the full circuit output
equals the `β`-independent symplectic polar form `∑ i, α_i * (ℓ_i u * r_i v + ℓ_i v * r_i u)`. -/
theorem second_diff_on_fibre_eq_polar
    {x u v : Fin n → Bit} {hx hxu hxv hxuv : Fin s → Bit} {β : Fin p → Bit}
    (ex₀ : D.IsExecution x hx) (b₀ : D.M hx = β)
    (ex₁ : D.IsExecution (x + u) hxu) (b₁ : D.M hxu = β)
    (ex₂ : D.IsExecution (x + v) hxv) (b₂ : D.M hxv = β)
    (ex₃ : D.IsExecution (x + u + v) hxuv) (b₃ : D.M hxuv = β)
    (out : (Fin n → Bit) → Bit)
    (hout : ∀ (y : Fin n → Bit) (hy : Fin s → Bit),
      D.IsExecution y hy → out y = D.ℓ₀ y + D.c₀ + ∑ i : Fin s, D.α i * hy i) :
    out (x + u + v) + out (x + u) + out (x + v) + out x =
      ∑ i : Fin s, D.α i * (D.ℓ i u * D.r i v + D.ℓ i v * D.r i u) := by
  rw [hout _ _ ex₃, D.output_on_fibre_eq_quad_add_affine ex₃ b₃,
      hout _ _ ex₁, D.output_on_fibre_eq_quad_add_affine ex₁ b₁,
      hout _ _ ex₂, D.output_on_fibre_eq_quad_add_affine ex₂ b₂,
      hout _ _ ex₀, D.output_on_fibre_eq_quad_add_affine ex₀ b₀]
  unfold quadOut quadGate affOut affGate
  simp only [map_add]
  have cancel4 (A B C : Bit) :
      (A + B + C) + (A + B) + (A + C) + A = 0 := by
    have : (A + B + C) + (A + B) + (A + C) + A = (A + A) + (A + A) + (B + B) + (C + C) := by ring
    rw [this, bit_add_self, bit_add_self, bit_add_self, bit_add_self]
    decide
  have hlin0 : D.ℓ₀ x + D.ℓ₀ u + D.ℓ₀ v + (D.ℓ₀ x + D.ℓ₀ u) + (D.ℓ₀ x + D.ℓ₀ v) + D.ℓ₀ x = 0 :=
    cancel4 (D.ℓ₀ x) (D.ℓ₀ u) (D.ℓ₀ v)
  have hc0 : D.c₀ + D.c₀ + D.c₀ + D.c₀ = 0 := by
    have : D.c₀ + D.c₀ + D.c₀ + D.c₀ = (D.c₀ + D.c₀) + (D.c₀ + D.c₀) := by ring
    rw [this, bit_add_self]
  have haff_sum :
      (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i u + D.ℓ i v) +
        (D.u i β + D.a i) * (D.r i x + D.r i u + D.r i v) +
        (D.u i β + D.a i) * (D.v i β + D.b i))) +
      (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i u) +
        (D.u i β + D.a i) * (D.r i x + D.r i u) +
        (D.u i β + D.a i) * (D.v i β + D.b i))) +
      (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i v) +
        (D.u i β + D.a i) * (D.r i x + D.r i v) +
        (D.u i β + D.a i) * (D.v i β + D.b i))) +
      (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * D.ℓ i x +
        (D.u i β + D.a i) * D.r i x +
        (D.u i β + D.a i) * (D.v i β + D.b i))) = 0 := by
    simp_rw [← sum_add_distrib]
    apply sum_eq_zero
    intro i _
    set pL := D.v i β + D.b i
    set pR := D.u i β + D.a i
    have hi :
        D.α i * (pL * (D.ℓ i x + D.ℓ i u + D.ℓ i v) + pR * (D.r i x + D.r i u + D.r i v) + pR * pL) +
        D.α i * (pL * (D.ℓ i x + D.ℓ i u) + pR * (D.r i x + D.r i u) + pR * pL) +
        D.α i * (pL * (D.ℓ i x + D.ℓ i v) + pR * (D.r i x + D.r i v) + pR * pL) +
        D.α i * (pL * D.ℓ i x + pR * D.r i x + pR * pL) =
        D.α i * pL * ((D.ℓ i x + D.ℓ i u + D.ℓ i v) + (D.ℓ i x + D.ℓ i u) + (D.ℓ i x + D.ℓ i v) + D.ℓ i x) +
        D.α i * pR * ((D.r i x + D.r i u + D.r i v) + (D.r i x + D.r i u) + (D.r i x + D.r i v) + D.r i x) +
        D.α i * ((pR * pL + pR * pL) + (pR * pL + pR * pL)) := by ring
    rw [hi, cancel4, cancel4, bit_add_self]
    ring
  have hquad_sum :
      (∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i u + D.ℓ i v) * (D.r i x + D.r i u + D.r i v))) +
      (∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i u) * (D.r i x + D.r i u))) +
      (∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i v) * (D.r i x + D.r i v))) +
      (∑ i : Fin s, D.α i * (D.ℓ i x * D.r i x)) =
      ∑ i : Fin s, D.α i * (D.ℓ i u * D.r i v + D.ℓ i v * D.r i u) := by
    simp_rw [← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    have hq :
        D.α i * ((D.ℓ i x + D.ℓ i u + D.ℓ i v) * (D.r i x + D.r i u + D.r i v)) +
        D.α i * ((D.ℓ i x + D.ℓ i u) * (D.r i x + D.r i u)) +
        D.α i * ((D.ℓ i x + D.ℓ i v) * (D.r i x + D.r i v)) +
        D.α i * (D.ℓ i x * D.r i x) =
        D.α i * (D.ℓ i u * D.r i v + D.ℓ i v * D.r i u) +
        D.α i * ((D.ℓ i x * D.r i x + D.ℓ i x * D.r i x) + (D.ℓ i x * D.r i x + D.ℓ i x * D.r i x) +
          (D.ℓ i x * D.r i u + D.ℓ i x * D.r i u) + (D.ℓ i u * D.r i x + D.ℓ i u * D.r i x) +
          (D.ℓ i x * D.r i v + D.ℓ i x * D.r i v) + (D.ℓ i v * D.r i x + D.ℓ i v * D.r i x) +
          (D.ℓ i u * D.r i u + D.ℓ i u * D.r i u) + (D.ℓ i v * D.r i v + D.ℓ i v * D.r i v)) := by
      ring
    rw [hq]
    simp only [bit_add_self, add_zero, mul_zero]
  calc
    _ = ((∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i u + D.ℓ i v) * (D.r i x + D.r i u + D.r i v))) +
         (∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i u) * (D.r i x + D.r i u))) +
         (∑ i : Fin s, D.α i * ((D.ℓ i x + D.ℓ i v) * (D.r i x + D.r i v))) +
         (∑ i : Fin s, D.α i * (D.ℓ i x * D.r i x))) +
        (D.ℓ₀ x + D.ℓ₀ u + D.ℓ₀ v + (D.ℓ₀ x + D.ℓ₀ u) + (D.ℓ₀ x + D.ℓ₀ v) + D.ℓ₀ x) +
        (D.c₀ + D.c₀ + D.c₀ + D.c₀) +
        ((∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i u + D.ℓ i v) +
            (D.u i β + D.a i) * (D.r i x + D.r i u + D.r i v) +
            (D.u i β + D.a i) * (D.v i β + D.b i))) +
         (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i u) +
            (D.u i β + D.a i) * (D.r i x + D.r i u) +
            (D.u i β + D.a i) * (D.v i β + D.b i))) +
         (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * (D.ℓ i x + D.ℓ i v) +
            (D.u i β + D.a i) * (D.r i x + D.r i v) +
            (D.u i β + D.a i) * (D.v i β + D.b i))) +
         (∑ i : Fin s, D.α i * ((D.v i β + D.b i) * D.ℓ i x +
            (D.u i β + D.a i) * D.r i x +
            (D.u i β + D.a i) * (D.v i β + D.b i)))) := by ring
    _ = ∑ i : Fin s, D.α i * (D.ℓ i u * D.r i v + D.ℓ i v * D.r i u) := by
        rw [hquad_sum, hlin0, hc0, haff_sum]
        ring

end FactoredDAG

end ObeliskCycle2.FeedbackRankFibre

#print axioms ObeliskCycle2.FeedbackRankFibre.sum_prod_affine_eq_zero_of_lt
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.strictDAG_existsUnique
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.fibre_iff_quad_locus
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.output_on_fibre_eq_quad_add_affine
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.flattened_sum_identity
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.feedback_rank_top_cube_zero
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.strictDAG_feedback_rank_top_cube_zero
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.reused_output_feedback_rank_top_cube_zero
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.fibre_syzygy_affine_hyperplane
#print axioms ObeliskCycle2.FeedbackRankFibre.FactoredDAG.second_diff_on_fibre_eq_polar
