import Instance
import Mathlib.Basic.Real.Basic
/-! Exact uniqueness on the original real sign rows. -/
set_option autoImplicit false
namespace Four
open Parity Finset

def row (i t : Idx) : ℝ := (s (D i t) : ℝ)
def target (t : Idx) : ℝ := (s (F t) : ℝ)
noncomputable def coef (i : Idx) : ℝ := (-(if i = 1 then 1 else 0) + (if i = 2 then 1 else 0)
     + (if i = 33 then 1 else 0) + (if i = 34 then 1 else 0)) / 2

theorem gram (i j : Idx) : ∑ t, row i t * row j t = if i = j then 64 else 0 := by
  by_cases e : i = j
  · subst j
    have one (t : Idx) : row i t * row i t = 1 := by
      unfold row; cases D i t <;> norm_num [s]
    simp [one, Idx]
  · simp only [e,↓reduceIte]
    have h : ∑ t, s (D i t) * s (D j t) = 0 := actualTable.orth i j e
    unfold row
    exact_mod_cast h

theorem expansion (t : Idx) : ∑ i, coef i * row i t = target t := by
  have h : 2 * target t = -row 1 t + row 2 t + row 33 t + row 34 t := by
    unfold target row
    exact_mod_cast signed t
  simp [coef,add_div,add_mul,Finset.sum_add_distrib,
        ite_mul,ite_div,neg_div]
  linarith

theorem singleExpansion (c : Idx → ℝ) (h : ∀ t, ∑ i, c i * row i t = target t) :
    c = coef := by
  have inner (d : Idx → ℝ) (j : Idx) :
      ∑ t, (∑ i, d i * row i t) * row j t = d j * 64 := by
    simp_rw [Finset.sum_mul,mul_assoc]
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum,gram]
    simp
  funext j
  have hc := inner c j
  have hd := inner coef j
  simp_rw [h] at hc
  simp_rw [expansion] at hd
  linarith

theorem fourOnly (c : Idx → ℝ) (h : ∀ t, ∑ i, c i * row i t = target t) (i : Idx) :
    c i ≠ 0 ↔ i = 1 ∨ i = 2 ∨ i = 33 ∨ i = 34 := by
  rw [singleExpansion c h]
  by_cases e : i = 1
  · subst i; norm_num [coef]
  by_cases g : i = 2
  · subst i; norm_num [coef]
  by_cases j : i = 33
  · subst i; norm_num [coef]
  by_cases k : i = 34
  · subst i; norm_num [coef]
  simp [coef,e,g,j,k]

end Four
#print axioms Four.expansion
#print axioms Four.singleExpansion
#print axioms Four.fourOnly
