import DoubleCount
import ParityCount
import LocalCount

/-!
Minimum and equality case for the crossing count decomposed into faces and
tetrahedra. The identification of actual triples with the local expressions
in 'Decomposed' is the separate symbolic check in incidence.py.
-/
namespace Distance
open Finset DoubleCount ParityCount
set_option autoImplicit false

variable (mix maj : DoubleCount.Sites → Bool) (cost : DoubleCount.Sites → ℕ)

def Decomposed := ∀ t ∈ tets, ∃ a b c d : Fin 4,
  LocalCount.r a b c d = r mix t ∧
  LocalCount.f a b c d (decide (parity maj t ≠ 0)) = cost t

variable {mix maj cost}

theorem local_cost (h : Decomposed mix maj cost) (t : DoubleCount.Sites) (ht : t ∈ tets) :
    4 * r mix t ≤ cost t ∧
    (1 ≤ r mix t → 30 ≤ cost t + 6 * r mix t) ∧
    (r mix t = 0 → cost t = 72 * (decide (parity maj t ≠ 0)).toNat) ∧
    (r mix t = 1 → cost t = 24 + 24 * (decide (parity maj t ≠ 0)).toNat) := by
  obtain ⟨a,b,c,d,e,q⟩ := h t ht
  rw [← e,← q]
  obtain ⟨lo,_,z,o,extra⟩ := LocalCount.bounds a b c d (decide (parity maj t ≠ 0))
  exact ⟨lo,extra,z,o⟩

theorem mixed_bound (h : Decomposed mix maj cost) (pos : 0 < m mix) :
    76 + 6 * (m mix - 1) ≤ F mix cost :=
  bound mix cost (fun t ht => (local_cost h t ht).1)
    (fun t ht => (local_cost h t ht).2.1) pos

theorem uniform_bound (h : Decomposed mix maj cost) (z : m mix = 0)
    (pos : 0 < F mix cost) : 216 ≤ F mix cost := by
  have eq (t) (ht : t ∈ tets) : cost t = 72 * (decide (parity maj t ≠ 0)).toNat := by
    have le : r mix t ≤ m mix := r_le_m mix t ht
    exact (local_cost h t ht).2.2.1 (by omega)
  have nonempty : ∃ t ∈ tets, parity maj t ≠ 0 := by
    by_contra no
    have allzero : ∑ t ∈ tets, cost t = 0 := by
      apply sum_eq_zero
      intro t ht
      have even : parity maj t = 0 := by
        by_contra odd
        exact no ⟨t,ht,odd⟩
      simp [eq t ht,even]
    simp [F,z,allzero] at pos
  obtain ⟨t,ht,pt⟩ := nonempty
  obtain ⟨u,v,hu,hv,pu,pv,tu,tv,uv⟩ := ParityCount.three maj t ht pt
  have sub : ({t,u,v} : Finset DoubleCount.Sites) ⊆ tets := by
    intro w hw
    simp only [mem_insert,mem_singleton] at hw
    rcases hw with rfl|rfl|rfl <;> assumption
  have lower : (∑ w ∈ ({t,u,v} : Finset DoubleCount.Sites), cost w) ≤ ∑ w ∈ tets, cost w :=
    sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => Nat.zero_le _)
  change u ∈ tets at hu
  change v ∈ tets at hv
  simp [tu,tv,uv,eq t ht,eq u hu,eq v hv,pt,pu,pv] at lower
  unfold F
  omega

theorem minimum (h : Decomposed mix maj cost) (pos : 0 < F mix cost) :
    608 ≤ 8 * F mix cost := by
  by_cases z : m mix = 0
  · have := uniform_bound h z pos
    omega
  · have := mixed_bound h (Nat.pos_of_ne_zero z)
    omega

theorem equality (h : Decomposed mix maj cost) :
    8 * F mix cost = 608 ↔ m mix = 1 ∧ ∀ t ∈ tets, parity maj t = 0 := by
  have needed (eq : 8 * F mix cost = 608) : m mix = 1 := by
    by_cases z : m mix = 0
    · have := uniform_bound h z (by omega)
      omega
    · have := mixed_bound h (Nat.pos_of_ne_zero z)
      omega
  by_cases one : m mix = 1
  · have localEq (t) (ht : t ∈ tets) : 24 * r mix t ≤ cost t ∧
        (24 * r mix t = cost t ↔ parity maj t = 0) := by
      have le : r mix t ≤ m mix := r_le_m mix t ht
      obtain ⟨_,_,zero,single⟩ := local_cost h t ht
      rcases (show r mix t = 0 ∨ r mix t = 1 by omega) with e|e
      · rw [zero e,e]
        by_cases p : parity maj t = 0 <;> simp [p]
      · rw [single e,e]
        by_cases p : parity maj t = 0 <;> simp [p]
    have sums := sum_eq_sum_iff_of_le (s := tets) (f := fun t => 24 * r mix t)
      (g := cost) (fun t ht => (localEq t ht).1)
    rw [← mul_sum,sum_r,one] at sums
    constructor
    · intro eq
      unfold F at eq
      exact ⟨one,fun t ht => (localEq t ht).2.mp (sums.mp (by omega) t ht)⟩
    · rintro ⟨_,ev⟩
      have := sums.mpr (fun t ht => (localEq t ht).2.mpr (ev t ht))
      unfold F
      omega
  · exact ⟨fun e => (one (needed e)).elim,fun x => (one x.1).elim⟩

#print axioms local_cost
#print axioms mixed_bound
#print axioms uniform_bound
#print axioms minimum
#print axioms equality
end Distance
