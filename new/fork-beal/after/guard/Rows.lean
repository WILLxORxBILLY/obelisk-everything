import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
namespace GuardRows
open Finset
set_option autoImplicit false

/-- The extractor property used below, in its weak counting form.
    A score counts the good tests in the row, threshold q may be zero. -/
theorem rare {X : Type} [DecidableEq X] (tapes : Finset X) (score : X → ℕ) (k q : ℕ)
    (mix : ∀ A : Finset X, A ⊆ tapes → A.card = k → q*k < ∑ x ∈ A, score x) :
    (tapes.filter (fun x => score x ≤ q)).card < k := by
  by_contra! h
  obtain ⟨A,ha,hk⟩ := exists_subset_card_eq h
  have sub : A ⊆ tapes := ha.trans (filter_subset _ _)
  have le : ∑ x ∈ A, score x ≤ q*k := by
    calc
      _ ≤ ∑ _x ∈ A, q := sum_le_sum fun _ hx => (mem_filter.mp (ha hx)).2
      _ = _ := by simp [hk,Nat.mul_comm]
  exact (mix A sub hk).not_ge le

/-- A deterministic set of k distinct trials suffices below this absolute cap. -/
theorem scan {X : Type} [DecidableEq X] (s bad : Finset X) (h : bad.card < s.card) :
    ∃ x ∈ s, x ∉ bad := exists_mem_notMem_of_card_lt_card h

/-- Transcript lower bound for checking at most Q old positions per new row. -/
theorem dodge {X Y : Type} [DecidableEq Y] (rows : Finset X) (ask : X → Finset Y)
    (domain : Finset Y) (Q : ℕ) (cost : ∀ x ∈ rows, (ask x).card ≤ Q)
    (small : 2*(rows.card*Q) ≤ domain.card) :
    ∃ good : Finset Y, good ⊆ domain ∧ domain.card ≤ 2*good.card ∧
      ∀ x ∈ rows, ∀ y ∈ ask x, y ∉ good := by
  let touched := rows.biUnion ask
  have cap : touched.card ≤ rows.card * Q := by
    calc
      _ ≤ ∑ i ∈ rows, (ask i).card := card_biUnion_le
      _ ≤ ∑ _i ∈ rows, Q := sum_le_sum cost
      _ = _ := by simp
  refine ⟨domain \ touched, sdiff_subset, ?_, ?_⟩
  · have : domain.card ≤ (domain \ touched).card + touched.card := card_le_card_sdiff_add_card
    omega
  · exact fun x hx y hy h => (mem_sdiff.mp h).2 (mem_biUnion.mpr ⟨x,hx,hy⟩)

/-- If the window contains b+1 copies of some colour, it cannot be a false colour. -/
theorem purify {X : Type} (window wrong copies : Finset X) (b : ℕ)
    (small : wrong.card ≤ b) (many : b < copies.card)
    (inside : copies ⊆ window) (incorrect : ∀ i ∈ window, i ∈ copies → i ∈ wrong) :
    False := by
  have sub : copies ⊆ wrong := fun i hi => incorrect i (inside hi) hi
  exact many.not_ge ((card_le_card sub).trans small)

#print axioms rare
#print axioms scan
#print axioms dodge
#print axioms purify
end GuardRows

namespace GuardRows
open Finset
set_option autoImplicit false

/-- The first route fixes its successful inputs. For the upper bound only
    injectivity of each proposed map and coverage by some attempt matter. -/
theorem multiplicity {X I : Type} [Fintype I] [DecidableEq X]
    (A actual : Finset X) (probe : I → X → X)
    (inj : ∀ i, Function.Injective (probe i))
    (first : A ⊆ actual)
    (cover : ∀ x ∈ actual, ∃ i, probe i x ∈ A) :
    A.card ≤ actual.card ∧ actual.card ≤ Fintype.card I * A.card := by
  classical
  let group (i : I) := actual.filter (fun x => probe i x ∈ A)
  have h : actual ⊆ univ.biUnion group := by
    intro x hx
    obtain ⟨i,hi⟩ := cover x hx
    exact mem_biUnion.mpr ⟨i,mem_univ _,mem_filter.mpr ⟨hx,hi⟩⟩
  have size (i : I) : (group i).card ≤ A.card := by
    rw [← card_image_of_injective _ (inj i)]
    exact card_le_card (by
      intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      exact (mem_filter.mp hx).2)
  refine ⟨card_le_card first,?_⟩
  calc
    _ ≤ (univ.biUnion group).card := card_le_card h
    _ ≤ ∑ i, (group i).card := card_biUnion_le
    _ ≤ ∑ _i : I, A.card := sum_le_sum (fun i _ => size i)
    _ = _ := by simp

#print axioms multiplicity
end GuardRows
