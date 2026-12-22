import Mix
import Linked
/-! Three pair types and three axes. Initially these nine probabilities
may be arbitrarily correlated. Recovery over unknown mixtures, even those
with just two atoms, determines the whole sampling law. -/
namespace Anon
open Forcing
noncomputable section
set_option autoImplicit false

inductive Corner where
  | A | B | C | I
open Corner
abbrev Atom := Corner × Dir

def readout (a b : ℝ) (p : Plan) (t : Atom) : ℝ :=
  match t.1 with
  | A => test p a a t.2
  | B => test p b b t.2
  | C => test p a b t.2
  | I => test p b a t.2

def inside (t : Atom) : ℝ := match t.1 with
  | I => 1
  | _ => 0

def universal (a b : ℝ) (p : Plan) :=
  Recovers (avg (readout a b p)) (avg inside)

variable {a b : ℝ} {p : Plan}

theorem balance (hab : a < b) (h : universal a b p) (j : Axis) :
    (a+b) * p.left j = b * p.cross j ∧ (a+b) * p.right j = a * p.cross j := by
  have ac := flat h (A,axis j) (C,axis j) (I,axis j) rfl (by simp [inside])
  have bc := flat h (B,axis j) (C,axis j) (I,axis j) rfl (by simp [inside])
  simp only [readout,singled,quad] at ac bc
  constructor
  · apply mul_left_cancel₀ (sub_ne_zero.mpr hab.ne')
    linear_combination 2 * bc
  · apply mul_left_cancel₀ (sub_ne_zero.mpr hab.ne)
    linear_combination 2 * ac

theorem inside_signal (ha : 0 < a) (hab : a < b) (h : universal a b p) (j : Axis) :
    quad p j b a = (b-a)^2 * p.cross j := by
  obtain ⟨e,f⟩ := balance hab h j
  unfold quad
  apply mul_left_cancel₀ (show a+b ≠ 0 by linarith)
  linear_combination b^2 * e + a^2 * f

theorem equal_axes (ha : 0 < a) (hab : a < b) (h : universal a b p) (j k : Axis) :
    p.cross j = p.cross k := by
  have eq := flat h (I,axis j) (I,axis k) (A,axis k) rfl (by simp [inside])
  simp only [readout,singled,inside_signal ha hab h] at eq
  apply mul_left_cancel₀ (pow_ne_zero 2 (sub_ne_zero.mpr hab.ne'))
  linarith

theorem forced (ha : 0 < a) (hab : a < b) (h : universal a b p) :
    p = chosen ha hab := by
  have hs : a + b ≠ 0 := by linarith
  have tot (j : Axis) : p.cross j + p.left j + p.right j = 2 * p.cross j := by
    obtain ⟨e,f⟩ := balance hab h j
    apply mul_left_cancel₀ hs
    linear_combination e + f
  have hc (j : Axis) : p.cross j = 1/6 := by
    have t := p.mass
    simp only [Fin.sum_univ_three,tot] at t
    rw [equal_axes ha hab h 0 j, equal_axes ha hab h 1 j, equal_axes ha hab h 2 j] at t
    linarith
  have hl (j : Axis) : p.left j = b / (6*(a+b)) := by
    have e := (balance hab h j).1
    rw [hc] at e
    apply (eq_div_iff (mul_ne_zero (by norm_num : (6:ℝ) ≠ 0) hs)).mpr
    linear_combination 6 * e
  have hr (j : Axis) : p.right j = a / (6*(a+b)) := by
    have e := (balance hab h j).2
    rw [hc] at e
    apply (eq_div_iff (mul_ne_zero (by norm_num : (6:ℝ) ≠ 0) hs)).mpr
    linear_combination 6 * e
  cases p
  simp only at hc hl hr
  simp only [chosen,Plan.mk.injEq]
  exact ⟨funext hc,funext hl,funext hr⟩

theorem iff_design (ha : 0 < a) (hab : a < b) :
    universal a b p ↔ p = chosen ha hab := by
  refine ⟨forced ha hab,?_⟩
  rintro rfl
  apply recover_affine (1/2) ((b-a)^2/12) (by have := sub_pos.mpr hab; positivity)
  rintro ⟨c,d⟩
  obtain ⟨aa,bb,ab,ba⟩ := four ha hab d
  cases c <;> simp [readout,inside,aa,bb,ab,ba]

theorem split (ha : 0 < a) (hab : a < b) :
    Function.Surjective (differs (r := avg (readout a b p)) (avg inside)) ↔
      p ≠ chosen ha hab := by
  rw [split_iff]
  exact not_congr (iff_design ha hab)

theorem generic_failure (ha : 0 < a) (hab : a < b) (hw : p ≠ chosen ha hab)
    (u : Cond (Twin (avg (readout a b p))))
    (D : ℕ → Order.Cofinal (Cond (Twin (avg (readout a b p)))))
    (E : ℕ → Order.Cofinal (Cond Bool)) (old : ℕ → ℕ → Bool) :
    ∃ g : ℕ → Twin (avg (readout a b p)), u.Fits g ∧
      (∀ n, Cond.Meets g (D n)) ∧ (∀ n, Cond.Meets (differs (avg inside) ∘ g) (E n)) ∧
      (∀ n, differs (avg inside) ∘ g ≠ old n) :=
  missing_is_cohen (fun h => hw ((iff_design ha hab).mp h)) u D E old


end
end Anon
#print axioms Anon.balance
#print axioms Anon.equal_axes
#print axioms Anon.iff_design
#print axioms Anon.split
#print axioms Anon.generic_failure
