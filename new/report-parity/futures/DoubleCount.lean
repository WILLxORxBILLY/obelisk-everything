import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
Count the incidences of mixed triangular faces with four-site sets.
Only the two specified lower bounds on the local cost are assumed.
-/
namespace DoubleCount
open Finset
set_option autoImplicit false

abbrev Sites := Finset (Fin 6)
def faces : Finset Sites := univ.powersetCard 3
def tets : Finset Sites := univ.powersetCard 4

def mixed (mix : Sites → Bool) := faces.filter (fun a => mix a = true)
def m (mix : Sites → Bool) := #(mixed mix)
def r (mix : Sites → Bool) (t : Sites) := #((mixed mix).filter (· ⊆ t))
def F (mix : Sites → Bool) (cost : Sites → ℕ) := 4 * m mix + ∑ t ∈ tets, cost t

def around (a : Sites) := tets.filter (a ⊆ ·)

/-- Insert one of the three omitted sites into a fixed face. -/
theorem three {a : Sites} (ha : a ∈ faces) : #(around a) = 3 := by
  have ca := (mem_powersetCard.mp ha).2
  have eq : #(univ \ a) = #(around a) := by
    refine card_bij (fun i _ => insert i a) ?_ ?_ ?_
    · intro i hi
      refine mem_filter.mpr ⟨mem_powersetCard.mpr ⟨subset_univ _,?_⟩,subset_insert _ _⟩
      rw [card_insert_of_notMem (mem_sdiff.mp hi).2,ca]
    · intro i hi j _ eq
      have h : i ∈ insert j a := eq ▸ mem_insert_self i a
      exact (mem_insert.mp h).resolve_right (mem_sdiff.mp hi).2
    · intro t ht
      obtain ⟨tet,sub⟩ := mem_filter.mp ht
      have ct := (mem_powersetCard.mp tet).2
      obtain ⟨i,it,ia⟩ := exists_mem_notMem_of_card_lt_card (show #a < #t by omega)
      refine ⟨i,mem_sdiff.mpr ⟨mem_univ _,ia⟩,eq_of_subset_of_card_le (insert_subset it sub) ?_⟩
      rw [card_insert_of_notMem ia,ca,ct]
  rw [← eq,card_sdiff_of_subset (subset_univ a),card_univ,Fintype.card_fin,ca]

/-- Distinct faces sharing a tetrahedron determine it uniquely. -/
theorem overlap {a b : Sites} (ha : a ∈ faces) (hb : b ∈ faces) (ne : a ≠ b) :
    #((around a).filter (b ⊆ ·)) ≤ 1 := by
  have ca := (mem_powersetCard.mp ha).2
  have cb := (mem_powersetCard.mp hb).2
  have lt : #a < #(a ∪ b) := by
    apply lt_of_not_ge
    intro h
    have e := eq_of_subset_of_card_le (subset_union_left (s₁ := a) (s₂ := b)) h
    have sub : b ⊆ a := e.symm ▸ (show b ⊆ a ∪ b from subset_union_right)
    exact ne (eq_of_subset_of_card_le sub (by omega)).symm
  have forced : ∀ t ∈ (around a).filter (b ⊆ ·), a ∪ b = t := by
    intro t ht
    obtain ⟨near,bt⟩ := mem_filter.mp ht
    obtain ⟨tet,at'⟩ := mem_filter.mp near
    have ct := (mem_powersetCard.mp tet).2
    exact eq_of_subset_of_card_le (union_subset at' bt) (by omega)
  exact card_le_one.mpr (fun x hx y hy => (forced x hx).symm.trans (forced y hy))

theorem incidence (mix : Sites → Bool) (ts : Finset Sites) :
    ∑ t ∈ ts, r mix t = ∑ a ∈ mixed mix, #(ts.filter (a ⊆ ·)) := by
  simp only [r,card_filter]
  exact sum_comm

theorem r_le_m (mix : Sites → Bool) (t : Sites) (_ht : t ∈ tets) : r mix t ≤ m mix :=
  card_le_card (filter_subset _ _)

theorem sum_r (mix : Sites → Bool) : ∑ t ∈ tets, r mix t = 3 * m mix := by
  rw [incidence,Nat.mul_comm,m]
  exact sum_const_nat (fun _ h => three (mem_filter.mp h).1)

theorem near (mix : Sites → Bool) {a : Sites} (ha : a ∈ mixed mix) :
    ∑ t ∈ around a, r mix t ≤ m mix + 2 := by
  have af := (mem_filter.mp ha).1
  rw [incidence]
  calc
    _ ≤ ∑ b ∈ mixed mix, (1 + if a = b then 2 else 0) := by
      apply sum_le_sum
      intro b hb
      by_cases h : a = b
      · subst b
        rw [ite_eq_left rfl]
        exact (card_le_card (filter_subset _ _)).trans (three af).le
      · rw [ite_eq_right h]
        exact overlap af (mem_filter.mp hb).1 h
    _ = _ := by
      rw [sum_add_distrib,sum_const,sum_ite_eq,ite_eq_left ha,nsmul_eq_mul,mul_one]
      rfl

theorem bound (mix : Sites → Bool) (cost : Sites → ℕ)
    (lo : ∀ t ∈ tets, 4 * r mix t ≤ cost t)
    (extra : ∀ t ∈ tets, 1 ≤ r mix t → 30 ≤ cost t + 6 * r mix t)
    (pos : 0 < m mix) : 76 + 6 * (m mix - 1) ≤ F mix cost := by
  obtain ⟨a,ha⟩ := card_pos.mp pos
  have adjustment :
      ∑ t ∈ tets, (4 * r mix t + if a ⊆ t then 30 else 0) ≤
      ∑ t ∈ tets, (cost t + if a ⊆ t then 10 * r mix t else 0) := by
    apply sum_le_sum
    intro t ht
    by_cases sub : a ⊆ t
    · rw [ite_eq_left sub,ite_eq_left sub]
      have hr : 0 < r mix t := card_pos.mpr ⟨a,mem_filter.mpr ⟨ha,sub⟩⟩
      have eq := extra t ht hr
      omega
    · rw [ite_eq_right sub,ite_eq_right sub]
      exact lo t ht
  rw [sum_add_distrib,sum_add_distrib,← mul_sum,sum_r,
      ← sum_filter (a ⊆ ·) (fun _ => 30),← sum_filter (a ⊆ ·) (fun t => 10 * r mix t),
      sum_const,← mul_sum] at adjustment
  have ca := three (mem_filter.mp ha).1
  have q := near mix ha
  unfold around at ca q
  rw [ca,nsmul_eq_mul] at adjustment
  unfold F
  omega

#print axioms three
#print axioms overlap
#print axioms incidence
#print axioms r_le_m
#print axioms sum_r
#print axioms near
#print axioms bound
end DoubleCount
