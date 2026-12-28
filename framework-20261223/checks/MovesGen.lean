import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Matrix.Notation
import Mathlib.Tactic
/-! # Moving loops: three general facts

Agent-written, Dec 26, 2026. Lean 4.15.0 with Mathlib. -/
namespace MovesGen
open Module
section algebra
variable {R : Type*} [Ring R] [Algebra ℂ R]

/-- **When a turn keeps an area.** `P` is a word (`P² = 1`), `L` is any operator, for example an area.
The turn `(1 + iP)/√2` leaves `L` unchanged exactly when `P` and `L` are silent. (Both sides are
multiplied by 2 to avoid the square roots.) -/
theorem turn_keeps_iff (P L : R) (hP : P * P = 1) :
    (1 - Complex.I • P) * L * (1 + Complex.I • P) = (2 : ℂ) • L ↔ P * L = L * P := by
  have e : (1 - Complex.I • P) * L * (1 + Complex.I • P)
      = L + P * L * P + Complex.I • (L * P - P * L) := by
    simp only [sub_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_smul,
      Complex.I_mul_I, smul_sub, neg_smul, one_smul]
    abel
  rw [e]
  constructor
  · intro h
    have h1 : P * L * P - L + Complex.I • (L * P - P * L) = 0 := by
      have : L + P * L * P + Complex.I • (L * P - P * L) - (2 : ℂ) • L = 0 := by rw [h, sub_self]
      rw [two_smul] at this; rw [← this]; abel
    -- multiply by P on the right: with D = PL - LP this reads D = i D P, and then D = -D
    set D := P * L - L * P with hD
    have a1 : P * L * P - L = D * P := by rw [hD, sub_mul, mul_assoc L P P, hP, mul_one]
    have a2 : L * P - P * L = -D := by rw [hD]; abel
    rw [a1, a2, smul_neg] at h1
    have h2 : D * P = Complex.I • D := by rw [← sub_eq_zero, sub_eq_add_neg]; exact h1
    have h3 : D = -D := by
      calc D = D * P * P := by rw [mul_assoc, hP, mul_one]
        _ = Complex.I • (Complex.I • D) := by rw [h2, smul_mul_assoc, h2]
        _ = -D := by rw [smul_smul, Complex.I_mul_I, neg_smul, one_smul]
    have h4 : (2 : ℂ) • D = 0 := by rw [two_smul]; nth_rewrite 1 [h3]; exact neg_add_cancel D
    have h5 : D = 0 := by
      have := congrArg (fun x => (2⁻¹ : ℂ) • x) h4
      simpa [smul_smul] using this
    rw [hD] at h5; exact sub_eq_zero.mp h5
  · intro h
    rw [h, sub_self, smul_zero, add_zero, mul_assoc, hP, mul_one, two_smul]

/-- **A half-move needs one helper cell and a controlled move.** `U` moves loops and `U² = 1`. Run `U`
only when the helper says so, turn the helper, run it again: the result is a turn by (helper flip) ⊗ `U`. -/
theorem helper_half_move (U : R) (hU : U * U = 1) :
    (!![1, 0; 0, U] : Matrix (Fin 2) (Fin 2) R) * !![1, Complex.I • 1; Complex.I • 1, 1] * !![1, 0; 0, U]
      = !![1, Complex.I • U; Complex.I • U, 1] := by
  simp [Matrix.mul_fin_two, hU]
end algebra

section labels
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable (B : LinearMap.BilinForm K V)

omit [FiniteDimensional K V]
/-- a turn by label `a` -/
def T (a : V) : V →ₗ[K] V := LinearMap.id + (B.flip a).smulRight a
theorem T_apply (a x : V) : T B a x = x + B x a • a := by simp [T]
/-- turns by a list of labels, first one first -/
def turns : List V → V →ₗ[K] V
  | [] => LinearMap.id
  | a :: l => (turns l).comp (T B a)

/-- the part of `S` that is silent with every label in the list -/
def quiet (S : Submodule K V) : List V → Submodule K V
  | [] => S
  | a :: l => quiet S l ⊓ LinearMap.ker (B.flip a)

theorem quiet_le (S : Submodule K V) (l : List V) : quiet B S l ≤ S := by
  induction l with
  | nil => exact le_refl _
  | cons a l ih => exact inf_le_left.trans ih

theorem quiet_fixed (S : Submodule K V) (l : List V) : ∀ x ∈ quiet B S l, turns B l x = x := by
  induction l with
  | nil => intro x _; rfl
  | cons a l ih =>
    intro x hx
    have h0 : B x a = 0 := by simpa using hx.2
    simp only [turns, LinearMap.comp_apply, T_apply, h0, zero_smul, add_zero]
    exact ih x hx.1

variable [FiniteDimensional K V] in
theorem quiet_big (S : Submodule K V) (l : List V) :
    finrank K S ≤ finrank K (quiet B S l) + l.length := by
  induction l with
  | nil => simp [quiet]
  | cons a l ih =>
    have h : finrank K (quiet B S l) ≤ finrank K (quiet B S (a :: l)) + 1 := by
      let W := quiet B S l
      have hW : finrank K W = finrank K (quiet B S l) := rfl
      let f : W →ₗ[K] K := (B.flip a).domRestrict W
      have h1 := LinearMap.finrank_range_add_finrank_ker f
      have h2 : finrank K (LinearMap.range f) ≤ 1 := by
        have := Submodule.finrank_le (LinearMap.range f); simpa using this
      have h3 : finrank K (LinearMap.ker f) ≤ finrank K (quiet B S (a :: l)) := by
        have hle : (LinearMap.ker f).map W.subtype ≤ quiet B S (a :: l) := by
          rintro _ ⟨x, hx, rfl⟩
          exact ⟨x.2, by simpa [f] using hx⟩
        calc finrank K (LinearMap.ker f) = finrank K ((LinearMap.ker f).map W.subtype) :=
              LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ W.injective_subtype _)
          _ ≤ _ := Submodule.finrank_mono hle
      omega
    simp only [List.length_cons]; omega

variable [FiniteDimensional K V] in
/-- **How many turns a move must take.** `T` turns leave all but `T` dimensions of a label group in place.
So going from `S` to `S'` takes at least `dim S - dim (S ∩ S')` turns, whatever the turns are. -/
theorem turns_needed (S : Submodule K V) (l : List V) :
    finrank K S ≤ finrank K (S ⊓ S.map (turns B l) : Submodule K V) + l.length := by
  have h : quiet B S l ≤ S ⊓ S.map (turns B l) := fun x hx =>
    ⟨quiet_le B S l hx, ⟨x, quiet_le B S l hx, quiet_fixed B S l x hx⟩⟩
  have := Submodule.finrank_mono h
  have := quiet_big B S l
  omega
end labels
end MovesGen
#print axioms MovesGen.turn_keeps_iff
#print axioms MovesGen.helper_half_move
#print axioms MovesGen.turns_needed
