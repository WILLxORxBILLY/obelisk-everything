import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith

namespace GuardGrid
open Finset
set_option autoImplicit false

variable {X Y : Type} [Fintype Y] [DecidableEq Y] [DecidableEq X]

def Orthogonal (W : X → Y → ℤ) : Prop :=
  ∀ x u, ∑ y, W x y * W u y = if x = u then (Fintype.card Y : ℤ) else 0

omit [DecidableEq Y] in
theorem energy (W : X → Y → ℤ) (h : Orthogonal W) (A : Finset X) :
    ∑ y, (∑ x ∈ A, W x y)^2 = (A.card : ℤ) * Fintype.card Y := by
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  have diag (x : X) (hx : x ∈ A) :
      ∑ y, ∑ u ∈ A, W u y * W x y = (Fintype.card Y : ℤ) := by
    rw [sum_comm]
    simp_rw [mul_comm _ (W x _)]
    simp [h x,hx]
  rw [sum_congr rfl diag]
  simp

def sign (z : Bool) : ℤ := if z then -1 else 1

theorem sqsign (z : Bool) : sign z ^ 2 = 1 := by cases z <;> decide

/-- For a sign column only one of the two target signs is possible on nonempty A. -/
theorem area (W : X → Y → ℤ) (h : Orthogonal W) (A : Finset X) (B : Finset (Y × Bool))
    (sound : ∀ x ∈ A, ∀ b ∈ B, W x b.1 = sign b.2) :
    A.card * B.card ≤ Fintype.card Y := by
  rcases A.eq_empty_or_nonempty with ha | ⟨a,ha⟩
  · simp [ha]
  have inj : Set.InjOn Prod.fst (↑B : Set (Y × Bool)) := by
    intro b hb c hc eq
    have same := (sound a ha b hb).symm.trans
      ((congrArg (W a) eq).trans (sound a ha c hc))
    exact Prod.ext eq (show b.2 = c.2 by
      generalize b.2 = i, c.2 = j at *
      cases i <;> cases j <;> simp_all [sign])
  have fixed (y : Y) (hy : y ∈ B.image Prod.fst) :
      (∑ x ∈ A, W x y)^2 = (A.card : ℤ)^2 := by
    obtain ⟨b,hb,rfl⟩ := mem_image.mp hy
    rw [sum_congr rfl (fun x hx => sound x hx b hb)]
    simp [mul_pow,sqsign]
  have lower := sum_le_sum_of_subset_of_nonneg
    (f := fun y => (∑ x ∈ A, W x y)^2)
    (subset_univ (B.image Prod.fst)) (fun _ _ _ => sq_nonneg _)
  rw [energy W h A, sum_congr rfl fixed, sum_const, card_image_of_injOn inj, nsmul_eq_mul] at lower
  have apos : 0 < (A.card : ℤ) := by exact_mod_cast card_pos.mpr ⟨a,ha⟩
  have res : (A.card : ℤ) * B.card ≤ Fintype.card Y := by
    apply le_of_mul_le_mul_left _ apos
    nlinarith only [lower]
  exact_mod_cast res

variable {I : Type} [Fintype I] [DecidableEq I]

def walsh (x y : I → Bool) : ℤ := ∏ i, sign (x i && y i)

theorem walshOrthogonal : Orthogonal (walsh (I := I)) := by
  intro x u
  simp only [walsh, ← prod_mul_distrib]
  rw [← Fintype.prod_sum (κ := fun _ : I => Bool)
       (fun i b => sign (x i && b) * sign (u i && b))]
  by_cases h : x = u
  · subst u
    have t (a : Bool) : (∑ b : Bool, sign (a && b) * sign (a && b)) = 2 := by
      cases a <;> decide
    simp only [t]
    simp
  · rw [ite_eq_right h]
    obtain ⟨i,hi⟩ := Function.ne_iff.mp h
    apply prod_eq_zero (mem_univ i)
    generalize x i = a, u i = b at hi ⊢
    cases a <;> cases b <;> first | contradiction | decide

theorem innerProduct (A : Finset (I → Bool)) (B : Finset ((I → Bool) × Bool))
    (sound : ∀ x ∈ A, ∀ b ∈ B, walsh x b.1 = sign (!b.2)) :
    A.card * B.card ≤ 2 ^ Fintype.card I := by
  have h : Orthogonal (fun (x y : I → Bool) => -walsh x y) := by
    intro x u
    simpa using (walshOrthogonal x u)
  have yes (x) (hx : x ∈ A) (b) (hb : b ∈ B) : -walsh x b.1 = sign b.2 := by
    rw [sound x hx b hb]
    cases b.2 <;> decide
  simpa [Fintype.card_fun] using area _ h A B yes

#print axioms energy
#print axioms area
#print axioms walshOrthogonal
#print axioms innerProduct
end GuardGrid
