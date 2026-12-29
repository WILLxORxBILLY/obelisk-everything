import Bound
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FieldSimp

/-! Products of j pair readings determine the first j moments of the
kernel size. A row which does not vanish has a translation reversing
all its signs. The conclusion applies to any finite positive weights. -/
set_option autoImplicit false
open Finset
noncomputable section
namespace Characters
variable {I V : Type} [Fintype I] [Fintype V] [Nonempty V]

def kernelSize (S : I → V → V → ℝ) (i : I) : ℝ :=
  by classical exact ∑ x, if ∀ y, S i x y = 1 then (1:ℝ) else 0

def flips (S : I → V → V → ℝ) : Prop :=
  ∀ i x, (∀ y, S i x y = 1) ∨ (∃ e : V ≃ V, ∀ y, S i x (e y) = -S i x y)

omit [Fintype I] in
theorem expansion (S : I → V → V → ℝ) (h : flips S) (i : I) :
    kernelSize S i = ∑ x, ∑ y, S i x y / (Fintype.card V : ℝ) := by
  classical
  unfold kernelSize
  refine sum_congr rfl ?_
  intro x _
  have hn : (Fintype.card V : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp_rw [div_eq_mul_inv]
  rw [← Finset.sum_mul]
  rcases h i x with a|⟨e,b⟩
  · simp [a,hn]
  · have eq : (∑ y, S i x y) = -(∑ y, S i x y) := by
      calc
        _ = ∑ y, S i x (e y) := (Equiv.sum_comp e (S i x)).symm
        _ = _ := by simp_rw [b,Finset.sum_neg_distrib]
    have nontriv : ¬∀ y, S i x y = 1 := by
      intro a
      obtain ⟨y⟩ := ‹Nonempty V›
      have bad := b y
      rw [a,a] at bad
      norm_num at bad
    have hz : (∑ y, S i x y) = 0 := by linarith
    simp [nontriv,hz]

def readSigns (S : I → V → V → ℝ) (i : I) (w : List (V × V)) : ℝ :=
  (w.map fun xy => S i xy.1 xy.2).prod

def part (p : I → ℝ) (S : I → V → V → ℝ) (w : List (V × V)) (r : ℕ) : ℝ :=
  ∑ i, p i * readSigns S i w * kernelSize S i ^ r

theorem advance (p : I → ℝ) (S : I → V → V → ℝ) (h : flips S)
    (w : List (V × V)) (r : ℕ) :
    part p S w (r+1) = ∑ x, ∑ y, part p S ((x,y)::w) r / (Fintype.card V : ℝ) := by
  unfold part
  simp_rw [div_eq_mul_inv,Finset.sum_mul]
  conv_rhs =>
    arg 2
    ext x
    rw [Finset.sum_comm]
  rw [Finset.sum_comm (s := univ) (t := univ) (f := fun x i =>
    ∑ y, p i * readSigns S i ((x,y)::w) * kernelSize S i ^ r * (Fintype.card V : ℝ)⁻¹)]
  refine sum_congr rfl ?_
  intro i _
  rw [pow_succ,← mul_assoc,expansion S h i]
  simp_rw [Finset.mul_sum]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  simp [readSigns]
  ring

theorem probe_moments (p q : I → ℝ) (S : I → V → V → ℝ) (h : flips S) (j : ℕ)
    (hp : ∀ w : List (V × V), w.length ≤ j →
      (∑ i, p i * readSigns S i w) = ∑ i, q i * readSigns S i w)
    (r : ℕ) (hr : r ≤ j) :
    (∑ i, p i * kernelSize S i ^ r) = ∑ i, q i * kernelSize S i ^ r := by
  suffices ext : ∀ w : List (V × V), w.length + r ≤ j → part p S w r = part q S w r by
    simpa [part,readSigns] using ext [] (by simpa)
  clear hr
  induction r with
  | zero =>
    intro w hw
    simpa [part] using hp w (by simpa using hw)
  | succ r ih =>
    intro w hw
    rw [advance p S h,advance q S h]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    rw [ih _ (by simp; omega)]

theorem probe_atom (p q : I → ℝ) (S : I → V → V → ℝ) (h : flips S)
    (l : List ℝ) (a : I) (pos : ∀ i, 0 ≤ p i)
    (hp : ∀ w : List (V × V), w.length ≤ l.length →
      (∑ i, p i * readSigns S i w) = ∑ i, q i * readSigns S i w)
    (allowed : ∀ i, kernelSize S i ∈ l ∨ ∀ x ∈ l, x ≤ kernelSize S i)
    (top : 0 < MomentTest.test l (kernelSize S a))
    (witness : ∀ i, i ≠ a → q i * MomentTest.test l (kernelSize S i) = 0) :
    p a ≤ q a :=
  MomentTest.atom p q _ l a pos allowed top (probe_moments p q S h l.length hp) witness

#print axioms expansion
#print axioms advance
#print axioms probe_moments
#print axioms probe_atom
end Characters
end
