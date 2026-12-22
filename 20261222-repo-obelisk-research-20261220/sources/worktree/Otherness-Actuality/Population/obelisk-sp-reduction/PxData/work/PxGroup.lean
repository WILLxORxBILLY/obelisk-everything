import PxLower
set_option autoImplicit false
noncomputable section
namespace PxGroup
open Twisted Otherness.Return Px Module
variable {V E H : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E] [Group H]
variable (D : Model V E) (P : E → H) (U : V → H) (d : V → E)

/-- H already identifies scalar phases. These three laws of the uncorrected gates
and the Pauli product are the only ambient group hypotheses. -/
structure Laws : Prop where
  pauli : ∀ a b : E, P (a+b) = P a * P b
  norm : ∀ x : V, x ≠ 0 → ∀ a : E, U x * P a = P (D.L x a) * U x
  square : ∀ x : V, x ≠ 0 → U x * U x = P (D.sec x + D.r)
  silent : ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 → U x * U y = U y * U x

def corrected (x : V) : H := P (d x) * U x

theorem product (h : Laws D P U) (x y : V) (nx : x ≠ 0) :
    corrected P U d x * corrected P U d y =
      P (d x + D.L x (d y)) * (U x * U y) := by
  unfold corrected
  rw [← mul_assoc, mul_assoc (P (d x)) (U x),h.norm _ nx,h.pauli]
  simp only [mul_assoc]

theorem square (h : Laws D P U) (x : V) (nx : x ≠ 0) :
    corrected P U d x * corrected P U d x = P (sq D x (d x)) := by
  rw [product D P U d h x x nx,h.square x nx,← h.pauli,squareDefect]

theorem commute (h : Laws D P U) (x y : V) (nx : x ≠ 0) (ny : y ≠ 0)
    (ne : x+y ≠ 0) (orth : D.B x y = 0) :
    corrected P U d x * corrected P U d y =
    P (cm D x y (d x) (d y)) * (corrected P U d y * corrected P U d x) := by
  rw [product D P U d h x y nx,product D P U d h y x ny,h.silent x y nx ny ne orth,
    ← mul_assoc (P (cm D x y (d x) (d y))),← h.pauli,← commDefect,
    add_assoc (d x + D.L x (d y)),double,add_zero]

def Satisfies : Prop :=
  (∀ x : V, x ≠ 0 → corrected P U d x * corrected P U d x = 1) ∧
  ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 →
    corrected P U d x * corrected P U d y = corrected P U d y * corrected P U d x

theorem toLocal (h : Laws D P U) (K : Submodule F E) (ker : ∀ z, P z = 1 → z ∈ K)
    (a : Satisfies D P U d) : localOK D d K := by
  constructor
  · intro x nx
    exact ker _ ((square D P U d h x nx).symm.trans (a.1 x nx))
  intro x y nx ny ne orth
  have e := commute D P U d h x y nx ny ne orth
  rw [a.2 x y nx ny ne orth] at e
  exact ker _ (mul_right_cancel (e.symm.trans (one_mul _).symm))

theorem kernelZero (h : Laws D P U) : P 0 = 1 := by
  have e := h.pauli 0 0
  rw [zero_add] at e
  exact mul_right_cancel (e.symm.trans (one_mul _).symm)

def kernel (h : Laws D P U) : Submodule F E where
  carrier := {z | P z = 1}
  zero_mem' := kernelZero D P U h
  add_mem' := by
    intro a b ha hb
    exact (h.pauli a b).trans (by rw [show P a = 1 from ha,show P b = 1 from hb,one_mul])
  smul_mem' := by
    intro c a ha
    change P (c • a) = 1
    rcases binary c with e|e
    · rw [e,zero_smul,kernelZero D P U h]
    · rw [e,one_smul]; exact ha

theorem stable (h : Laws D P U) (x : V) (nx : x ≠ 0) (w : E) (hw : w ∈ kernel D P U h) :
    D.L x w ∈ kernel D P U h := by
  have e := h.norm x nx w
  rw [show P w = 1 from hw,mul_one] at e
  exact mul_right_cancel (e.symm.trans (one_mul _).symm)

theorem kernelIff (h : Laws D P U) :
    Satisfies D P U d ↔ localOK D d (kernel D P U h) := by
  refine ⟨toLocal D P U d h _ (fun _ e => e),?_⟩
  intro a
  constructor
  · intro x nx
    exact (square D P U d h x nx).trans (a.1 x nx)
  intro x y nx ny ne orth
  rw [commute D P U d h x y nx ny ne orth,show P (cm D x y (d x) (d y)) = 1 from
    a.2 x y nx ny ne orth,one_mul]

end PxGroup
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PxGroup.product
#print axioms PxGroup.square
#print axioms PxGroup.commute
#print axioms PxGroup.toLocal
#print axioms PxGroup.kernelZero
#print axioms PxGroup.stable
#print axioms PxGroup.kernelIff
