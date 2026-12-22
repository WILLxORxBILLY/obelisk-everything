import Collision
/-! A distinct source response for each reader. Calibration travels only over
reciprocal comparisons, not by source conservation alone. -/
set_option autoImplicit false
namespace Readers
open Collision

variable {R : Type} {edge : R → R → Prop}

inductive Chain (edge : R → R → Prop) (root : R) : R → Prop
  | base : Chain edge root root
  | step {i j : R} : Chain edge root i → edge i j → Chain edge root j

theorem no_net_force {m n a b : ℝ} (hm : m ≠ 0) (hn : n ≠ 0)
    (h : m * (a * n) - n * (b * m) = 0) : a=b := by
  have hz : m*n*(a-b)=0 := by convert h using 1; ring
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left (mul_ne_zero hm hn))

theorem all_readers {p q : ℝ} (hp : p ≠ 0) (hq : q ≠ 0)
    (root : R) (reach : ∀ i, Chain edge root i)
    (a b c d e f : R → ℝ → ℝ)
    (h : ∀ i, Compatible p q (a i) (b i) (c i) (d i) (e i) (f i))
    (anchor : a root 1 = 1)
    (m : R → ℝ) (hm : ∀ i, m i ≠ 0)
    (reciprocity : ∀ i j, edge i j →
      m i * (a i 1 * m j) - m j * (a j 1 * m i) = 0) :
    ∀ i x, 0<x → a i x=1 ∧ b i x=1 ∧ c i x=1 ∧ d i x=1 ∧ e i x=1 ∧ f i x=1 := by
  have same : ∀ i, Chain edge root i → a i 1 = 1 := by
    intro i hi
    induction hi with
    | base => exact anchor
    | @step i j _ hed ih =>
      exact (no_net_force (hm i) (hm j) (reciprocity i j hed)).symm.trans ih
  intro i
  exact calibrated hp hq (h i) (same i (reach i))

#print axioms no_net_force
#print axioms all_readers
end Readers
