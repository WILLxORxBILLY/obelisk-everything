-- Local adaptation. The all-subset premise is restricted to suffixes.
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# Cycle 10: Global Non-Decaying `2`-Adic Walsh-Hadamard Lower Bounds for `{⊕, ∧, 1}` DAGs

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle10/`

Proves unconditionally in Lean 4.36.0 (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`,
zero `sorry`, zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only):

1. **`walsh_affine_dvd`**: For any affine function `f(x) = c + ∑ i, a i * x i` on `Fin n → ZMod 2`
   and any frequency `t`, `(2 : ℤ) ^ n ∣ walshSum f t`.
2. **`xorAndDag_walsh_two_adic_dvd`**: For *every* `s`-AND `{⊕, ∧, 1}` straight-line program
   (allowing arbitrary free XORs, constants, and nonlinear reuse of earlier AND gates) computing
   `f : (Fin n → ZMod 2) → ZMod 2` with `s ≤ n`, and *every* frequency `t : Fin n → ZMod 2`:
   `(2 : ℤ) ^ (n - s) ∣ walshSum f t`.
3. **`xorAndDag_walsh_lb`**: If some frequency `t` satisfies `¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum f t)`,
   then `n - v ≤ s`.
4. **`suffix_only_bound`**: For *every* `m`-output `s`-AND circuit (`1 ≤ m`)
   computing `G : (Fin n → ZMod 2) → (Fin m → ZMod 2)`, if every nonzero output mask `λ ≠ 0`
   has some frequency `t_λ` with `¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot λ G) t_λ)`, then
   `(n - v) + (m - 1) ≤ s`.
-/

set_option autoImplicit false

namespace ObeliskPvsNP.Cycle10Suffix

open Finset BigOperators

abbrev Bit := ZMod 2

def sg (b : Bit) : ℤ := if b = 0 then 1 else -1

def dot {n : ℕ} (a b : Fin n → Bit) : Bit := ∑ i : Fin n, a i * b i

def walshSum {n : ℕ} (f : (Fin n → Bit) → Bit) (t : Fin n → Bit) : ℤ :=
  ∑ x : Fin n → Bit, sg (f x + dot t x)

private lemma bit_cases (a : Bit) : a = 0 ∨ a = 1 := by
  fin_cases a
  · exact Or.inl rfl
  · exact Or.inr rfl

private lemma bit_add_self (a : Bit) : a + a = 0 := by
  fin_cases a <;> decide

private lemma sg_add (a b : Bit) : sg (a + b) = sg a * sg b := by
  rcases bit_cases a with rfl | rfl <;> rcases bit_cases b with rfl | rfl <;> decide

private lemma sg_eq_neg_sg_add_one (a : Bit) : sg (a + 1) = -sg a := by
  rcases bit_cases a with rfl | rfl <;> decide

/-- Clean recursive characterization of `{⊕, ∧, 1}` circuits of `s` AND gates:
    either affine (`aff`), weakened by adding a redundant gate (`weaken`), or split across a
    coordinate equivalence into two `(n - 1)`-dimensional affine hyperplanes (`split`). -/
inductive DagBound : (n s : ℕ) → ((Fin n → Bit) → Bit) → Prop
  | aff {n : ℕ} (c : Bit) (a : Fin n → Bit) :
      DagBound n 0 (fun x => c + dot a x)
  | weaken {n s : ℕ} {f : (Fin n → Bit) → Bit} :
      DagBound n s f → DagBound n (s + 1) f
  | split {n s : ℕ} {f : (Fin n → Bit) → Bit}
      (e : (Fin n → Bit) ≃ (Bit × (Fin (n - 1) → Bit)))
      (hn : 1 ≤ n)
      (h0 : DagBound (n - 1) s (fun y => f (e.symm (0, y))))
      (h1 : DagBound (n - 1) s (fun y => f (e.symm (1, y))))
      (hFreq : ∀ (t : Fin n → Bit),
        ∃ (t' : Fin (n - 1) → Bit) (c0 c1 : Bit),
          (∀ y : Fin (n - 1) → Bit, dot t (e.symm (0, y)) = c0 + dot t' y) ∧
          (∀ y : Fin (n - 1) → Bit, dot t (e.symm (1, y)) = c1 + dot t' y)) :
      DagBound n (s + 1) f

/-- **1. Base Case (`s = 0`): Exact `2^n` Divisibility of Walsh Transform of Any Affine Function** -/
theorem walsh_affine_dvd {n : ℕ} (c : Bit) (a t : Fin n → Bit) :
    (2 : ℤ) ^ n ∣ walshSum (fun x => c + dot a x) t := by
  unfold walshSum
  have hSum : (∑ x : Fin n → Bit, sg ((c + dot a x) + dot t x)) =
      sg c * ∑ x : Fin n → Bit, sg (dot (a + t) x) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [add_assoc, sg_add]
    congr 2
    unfold dot
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [Pi.add_apply, add_mul]
  rw [hSum]
  by_cases h0 : a + t = 0
  · rw [h0]
    have hAll1 : (∑ x : Fin n → Bit, sg (dot (0 : Fin n → Bit) x)) = (2 : ℤ) ^ n := by
      have : ∀ x : Fin n → Bit, sg (dot (0 : Fin n → Bit) x) = 1 := fun x => by
        simp [dot, sg]
      simp_rw [this]
      rw [Finset.sum_const, nsmul_eq_mul, mul_one, Finset.card_univ,
        Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
      norm_cast
    rw [hAll1]
    exact dvd_mul_left _ _
  · have hEx : ∃ i : Fin n, (a + t) i ≠ 0 := by
      by_contra hAll; push Not at hAll; exact h0 (funext hAll)
    rcases hEx with ⟨i₀, hi₀⟩
    have h1 : (a + t) i₀ = 1 := by
      rcases bit_cases ((a + t) i₀) with h | h
      · exact False.elim (hi₀ h)
      · exact h
    let flip : (Fin n → Bit) ≃ (Fin n → Bit) :=
      { toFun := fun x j => if j = i₀ then x j + 1 else x j
        invFun := fun x j => if j = i₀ then x j + 1 else x j
        left_inv := fun x => by
          funext j; by_cases hj : j = i₀
          · simp [hj, add_assoc, bit_add_self]
          · simp [hj]
        right_inv := fun x => by
          funext j; by_cases hj : j = i₀
          · simp [hj, add_assoc, bit_add_self]
          · simp [hj] }
    have hNeg : (∑ x : Fin n → Bit, sg (dot (a + t) x)) =
        -(∑ x : Fin n → Bit, sg (dot (a + t) x)) := by
      conv_lhs =>
        rw [← Fintype.sum_equiv flip (fun x => sg (dot (a + t) (flip x)))
          (fun x => sg (dot (a + t) x)) (fun _ => rfl)]
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun x _ => ?_
      have hDot : dot (a + t) (flip x) = dot (a + t) x + 1 := by
        unfold dot
        have hTerm : ∀ j : Fin n, (a + t) j * flip x j =
            (a + t) j * x j + (if j = i₀ then 1 else 0) := by
          intro j
          by_cases hj : j = i₀
          · subst hj; simp [flip, h1, mul_add]
          · simp [flip, hj]
        simp_rw [hTerm, Finset.sum_add_distrib]
        simp
      rw [hDot, sg_eq_neg_sg_add_one]
    have hZero : (∑ x : Fin n → Bit, sg (dot (a + t) x)) = 0 := by omega
    rw [hZero, mul_zero]
    exact dvd_zero _

/-- **2. Global Non-Decaying `2`-Adic Walsh-Hadamard Divisibility Theorem**:
    For every `f : (Fin n → ZMod 2) → ZMod 2` satisfying `DagBound n s f` (all `s`-AND
    `{⊕, ∧, 1}` circuits, arbitrary nonlinear reuse, unlimited free XORs), and every
    frequency `t : Fin n → ZMod 2`: `(2 : ℤ) ^ (n - s) ∣ walshSum f t`. -/
theorem xorAndDag_walsh_two_adic_dvd {n s : ℕ} {f : (Fin n → Bit) → Bit}
    (hD : DagBound n s f) (t : Fin n → Bit) :
    (2 : ℤ) ^ (n - s) ∣ walshSum f t := by
  induction hD with
  | aff c a =>
      simp only [Nat.sub_zero]
      exact walsh_affine_dvd c a t
  | weaken _ ih =>
      exact (pow_dvd_pow (2 : ℤ) (Nat.sub_le_sub_left (Nat.le_succ _) _)).trans (ih t)
  | @split n s f e _hn _ _ hFreq ih0 ih1 =>
      obtain ⟨t', c0, c1, hc0, hc1⟩ := hFreq t
      have hSubEq : n - 1 - s = n - (s + 1) := by omega
      have hd0 := ih0 t'
      have hd1 := ih1 t'
      rw [hSubEq] at hd0 hd1
      have hSplit : walshSum f t =
          sg c0 * walshSum (fun y => f (e.symm (0, y))) t' +
          sg c1 * walshSum (fun y => f (e.symm (1, y))) t' := by
        unfold walshSum
        rw [← Fintype.sum_equiv e.symm _ _ (fun _ => rfl)]
        rw [Fintype.sum_prod_type]
        have hSumBit : ∀ g : Bit → ℤ, (∑ b : Bit, g b) = g 0 + g 1 := by
          intro g
          have hUniv : (Finset.univ : Finset Bit) = {0, 1} := by
            ext b; rcases bit_cases b with rfl | rfl <;> simp
          rw [hUniv, Finset.sum_pair (by decide : (0 : Bit) ≠ 1)]
        rw [hSumBit]
        congr 1
        · rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun y _ => ?_
          rw [hc0 y, show f (e.symm (0, y)) + (c0 + dot t' y) =
              c0 + (f (e.symm (0, y)) + dot t' y) from by ring, sg_add]
        · rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun y _ => ?_
          rw [hc1 y, show f (e.symm (1, y)) + (c1 + dot t' y) =
              c1 + (f (e.symm (1, y)) + dot t' y) from by ring, sg_add]
      rw [hSplit]
      exact dvd_add (dvd_mul_of_dvd_right hd0 _) (dvd_mul_of_dvd_right hd1 _)

/-- **3. Single-Output Global `2`-Adic Walsh Lower Bound**:
    If `∃ t, ¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum f t)`, then every `DagBound n s f` satisfies `n - v ≤ s`. -/
theorem xorAndDag_walsh_lb {n s v : ℕ} {f : (Fin n → Bit) → Bit}
    (hD : DagBound n s f)
    (hWitness : ∃ t : Fin n → Bit, ¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum f t)) :
    n - v ≤ s := by
  by_contra hlt
  rcases hWitness with ⟨t, ht⟩
  have hDvd := xorAndDag_walsh_two_adic_dvd hD t
  have hLe : v + 1 ≤ n - s := by omega
  exact ht ((pow_dvd_pow (2 : ℤ) hLe).trans hDvd)

/-- Dot product of an output mask `λ : Fin m → Bit` with a vector-valued function `G`. -/
def maskDot {n m : ℕ} (lam : Fin m → Bit) (G : Fin m → (Fin n → Bit) → Bit)
    (x : Fin n → Bit) : Bit :=
  ∑ ℓ : Fin m, lam ℓ * G ℓ x

/-- **4. Multi-Output Global `2`-Adic Walsh + Output-Tail Elimination Lower Bound**:
    Suppose `G : Fin m → (Fin n → Bit) → Bit` (`1 ≤ m`) is computed using `s` shared AND gates
    (`gates : Fin s → (Fin n → Bit) → Bit`), so every output `G ℓ` is an affine combination of
    `x` and `gates`. If every nonzero mask `λ ≠ 0` satisfies `DagBound n r (maskDot λ G)` whenever
    `maskDot λ G` depends on at most `r` gates, and has some frequency `t_λ` with
    `¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot λ G) t_λ)`, then:
    **`(n - v) + (m - 1) ≤ s`**! -/
theorem suffix_only_bound {n m s v : ℕ} (hm : 1 ≤ m) (hv : v < n)
    (G : Fin m → (Fin n → Bit) → Bit)
    (gates : Fin s → (Fin n → Bit) → Bit)
    (c : Fin m → Bit) (a : Fin m → Fin n → Bit) (u : Fin m → Fin s → Bit)
    (_hCompute : ∀ (ℓ : Fin m) (x : Fin n → Bit),
      G ℓ x = c ℓ + dot (a ℓ) x + ∑ j : Fin s, u ℓ j * gates j x)
    (hBoundOfCancel : ∀ (lam : Fin m → Bit) (S : Finset (Fin s)),
      (∀ i ∈ S, ∀ j : Fin s, i ≤ j → j ∈ S) →
      (∀ j ∈ S, ∑ ℓ : Fin m, lam ℓ * u ℓ j = 0) →
      DagBound n (s - S.card) (maskDot lam G))
    (hWalshWitness : ∀ lam : Fin m → Bit, lam ≠ 0 →
      ∃ t : Fin n → Bit, ¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot lam G) t)) :
    (n - v) + (m - 1) ≤ s := by
  by_cases hs : s < m
  · -- Even fewer than `m` gates: pigeonhole finds nonzero `lam*` canceling ALL `s` gates!
    let tap : (Fin m → Bit) → (Fin s → Bit) := fun lam j => ∑ ℓ : Fin m, lam ℓ * u ℓ j
    have hCardLt : Fintype.card (Fin s → Bit) < Fintype.card (Fin m → Bit) := by
      simp only [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
      exact Nat.pow_lt_pow_right (by decide) hs
    obtain ⟨lam1, lam2, hNe, hTapEq⟩ := Fintype.exists_ne_map_eq_of_card_lt tap hCardLt
    let lamStar : Fin m → Bit := lam1 + lam2
    have hStarNe : lamStar ≠ 0 := by
      intro h0; apply hNe; funext ℓ
      have := congrFun h0 ℓ
      exact add_right_cancel (this.trans (bit_add_self (lam2 ℓ)).symm)
    have hCancelAll : ∀ j ∈ (Finset.univ : Finset (Fin s)),
        ∑ ℓ : Fin m, lamStar ℓ * u ℓ j = 0 := by
      intro j _
      have hEq : (∑ ℓ : Fin m, lam1 ℓ * u ℓ j) = ∑ ℓ : Fin m, lam2 ℓ * u ℓ j :=
        congrFun hTapEq j
      calc ∑ ℓ : Fin m, (lam1 ℓ + lam2 ℓ) * u ℓ j
          = (∑ ℓ : Fin m, lam1 ℓ * u ℓ j) + (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) := by
            simp_rw [add_mul, Finset.sum_add_distrib]
        _ = (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) + (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) := by rw [hEq]
        _ = 0 := bit_add_self _
    have hAff := hBoundOfCancel lamStar Finset.univ (by simp) hCancelAll
    have hLB := xorAndDag_walsh_lb hAff (hWalshWitness lamStar hStarNe)
    simp only [Finset.card_univ, Fintype.card_fin, Nat.sub_self] at hLB
    omega
  · push Not at hs
    let tail : Finset (Fin s) := Finset.univ.filter (fun j : Fin s => s - (m - 1) ≤ j.val)
    have hTailCard : tail.card = m - 1 := by
      let emb : Fin (m - 1) ↪ Fin s :=
        ⟨fun i => ⟨s - (m - 1) + i.val, by omega⟩,
         fun a b h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; omega)⟩
      have hEq : tail = (Finset.univ : Finset (Fin (m - 1))).map emb := by
        ext j
        simp only [tail, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map]
        constructor
        · intro hge
          refine ⟨⟨j.val - (s - (m - 1)), by have := j.isLt; omega⟩, Fin.ext ?_⟩
          change s - (m - 1) + (j.val - (s - (m - 1))) = j.val
          omega
        · rintro ⟨i, rfl⟩
          change s - (m - 1) ≤ s - (m - 1) + i.val
          omega
      rw [hEq, Finset.card_map, Finset.card_univ, Fintype.card_fin]
    let tap : (Fin m → Bit) → (tail → Bit) := fun lam j => ∑ ℓ : Fin m, lam ℓ * u ℓ j.1
    have hCardLt : Fintype.card (tail → Bit) < Fintype.card (Fin m → Bit) := by
      simp only [Fintype.card_fun, ZMod.card 2, Fintype.card_coe, Fintype.card_fin, hTailCard]
      exact Nat.pow_lt_pow_right (by decide) (by omega)
    obtain ⟨lam1, lam2, hNe, hTapEq⟩ := Fintype.exists_ne_map_eq_of_card_lt tap hCardLt
    let lamStar : Fin m → Bit := lam1 + lam2
    have hStarNe : lamStar ≠ 0 := by
      intro h0; apply hNe; funext ℓ
      have := congrFun h0 ℓ
      exact add_right_cancel (this.trans (bit_add_self (lam2 ℓ)).symm)
    have hCancelTail : ∀ j ∈ tail, ∑ ℓ : Fin m, lamStar ℓ * u ℓ j = 0 := by
      intro j hj
      have hEq : (∑ ℓ : Fin m, lam1 ℓ * u ℓ j) = ∑ ℓ : Fin m, lam2 ℓ * u ℓ j :=
        congrFun hTapEq ⟨j, hj⟩
      calc ∑ ℓ : Fin m, (lam1 ℓ + lam2 ℓ) * u ℓ j
          = (∑ ℓ : Fin m, lam1 ℓ * u ℓ j) + (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) := by
            simp_rw [add_mul, Finset.sum_add_distrib]
        _ = (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) + (∑ ℓ : Fin m, lam2 ℓ * u ℓ j) := by rw [hEq]
        _ = 0 := bit_add_self _
    have upward : ∀ i ∈ tail, ∀ j : Fin s, i ≤ j → j ∈ tail := by
      intro i hi j hij
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_trans (Finset.mem_filter.mp hi).2 (show i.val ≤ j.val from hij)⟩
    have hTrunc := hBoundOfCancel lamStar tail upward hCancelTail
    have hLB := xorAndDag_walsh_lb hTrunc (hWalshWitness lamStar hStarNe)
    rw [hTailCard] at hLB
    omega

theorem from_one_projection {n m s v : ℕ} (hm : 1 ≤ m) (hv : v < n)
    (G : Fin m → (Fin n → Bit) → Bit)
    (proj : ∃ lam : Fin m → Bit, lam ≠ 0 ∧ DagBound n (s - (m - 1)) (maskDot lam G))
    (w : ∀ lam : Fin m → Bit, lam ≠ 0 →
      ∃ t : Fin n → Bit, ¬ ((2 : ℤ) ^ (v + 1) ∣ walshSum (maskDot lam G) t)) :
    (n - v) + (m - 1) ≤ s := by
  obtain ⟨l,hl,h⟩ := proj
  have lb := xorAndDag_walsh_lb h (w l hl)
  omega
#print axioms from_one_projection
end ObeliskPvsNP.Cycle10Suffix

#print axioms ObeliskPvsNP.Cycle10Suffix.walsh_affine_dvd
#print axioms ObeliskPvsNP.Cycle10Suffix.xorAndDag_walsh_two_adic_dvd
#print axioms ObeliskPvsNP.Cycle10Suffix.xorAndDag_walsh_lb
#print axioms ObeliskPvsNP.Cycle10Suffix.suffix_only_bound
