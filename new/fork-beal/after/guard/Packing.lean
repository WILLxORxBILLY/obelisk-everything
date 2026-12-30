import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Linarith
namespace GuardList
open Finset
set_option autoImplicit false

/-- A packing of m+1 mutually incompatible candidates must overload a single phase. -/
theorem width {P V : Type} [DecidableEq P] {m t : ℕ}
    (phases : Finset P) (missing : Fin (m+1) → Finset P) (batch : P → Finset V)
    (supports : P → Fin (m+1) → V → Prop)
    (few : ∀ i, (missing i).card ≤ t) (enough : (m+1)*t < phases.card)
    (small : ∀ p, (batch p).card ≤ m)
    (available : ∀ p ∈ phases, ∀ i, p ∉ missing i → ∃ v ∈ batch p, supports p i v)
    (apart : ∀ p i j v, supports p i v → supports p j v → i = j) : False := by
  have cap : (univ.biUnion missing).card ≤ (m+1)*t := by
    calc
      _ ≤ ∑ i, (missing i).card := card_biUnion_le
      _ ≤ ∑ _i : Fin (m+1), t := sum_le_sum (fun i _ => few i)
      _ = _ := by simp
  obtain ⟨p,hp,ho⟩ := exists_mem_notMem_of_card_lt_card (cap.trans_lt enough)
  have hit : ∀ i, ∃ v : ↥(batch p), supports p i v.val := by
    intro i
    obtain ⟨v,hv,h⟩ := available p hp i (fun h => ho (mem_biUnion.mpr ⟨i,mem_univ _,h⟩))
    exact ⟨⟨v,hv⟩,h⟩
  choose f hf using hit
  have inj : Function.Injective f := by
    intro i j eq
    apply apart p i j (f j).val _ (hf j)
    rw [← eq]
    exact hf i
  have a := Fintype.card_le_of_injective _ inj
  simp only [Fintype.card_fin, Fintype.card_coe] at a
  exact Nat.not_succ_le_self _ (a.trans (small p))

theorem separate (a b v e : ℤ)
    (h : -2*e ≤ a-v ∧ a-v ≤ 2*e) (k : -2*e ≤ b-v ∧ b-v ≤ 2*e) :
    -4*e ≤ a-b ∧ a-b ≤ 4*e := by omega

theorem loss (p q a b c d e : ℤ)
    (acc : p-a ≤ e ∧ b-q ≤ e)
    (net : a-c ≤ 4*e ∧ d-b ≤ 4*e)
    (best : c ≤ d) : p-q ≤ 10*e := by omega

/-- Numerators after scaling by 32n. One child stays positive to the last level. -/
theorem finish (n : ℕ) (hn : 0 < n) (p : ℕ → ℤ)
    (start : 16*(n:ℤ) ≤ p 0)
    (step : ∀ i < n, p i - p (i+1) ≤ 10)
    (endpoint : p n = 0 ∨ p n = 32*(n:ℤ)) : p n = 32*(n:ℤ) := by
  have bound (i : ℕ) (h : i ≤ n) : 16*(n:ℤ)-10*(i:ℤ) ≤ p i := by
    induction i with
    | zero => simpa using start
    | succ i ih =>
      have := ih (by omega)
      have := step i (by omega)
      omega
  have := bound n le_rfl
  omega

#print axioms width
#print axioms separate
#print axioms loss
#print axioms finish
end GuardList
