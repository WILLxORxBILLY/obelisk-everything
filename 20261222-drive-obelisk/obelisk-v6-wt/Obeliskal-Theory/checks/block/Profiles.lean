import Link
import Mathlib.LinearAlgebra.Matrix.BilinearForm
import Mathlib.LinearAlgebra.Quotient.Bilinear

/-! Construct the separating alternating space directly from a symmetric
zero-diagonal Boolean comparison on any finite list of names. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Profiles
open Module Submodule
abbrev F := ZMod 2
variable {n : ℕ}

/-- A comparison table with no assumption that distinct names have different rows. -/
structure Table (n : ℕ) where
  test : Fin n → Fin n → Bool
  symm : ∀ i j, test i j = test j i
  diag : ∀ i, test i i = false

variable (D : Table n)

/-- Temporary ordering of indices collects one copy of each unordered edge. -/
def upper : Matrix (Fin n) (Fin n) F :=
  Matrix.of fun i j => if i < j then Charge.bit (D.test i j) else 0

def form : LinearMap.BilinForm F (Fin n → F) :=
  Matrix.toBilin' (upper D) + (Matrix.toBilin' (upper D)).flip

theorem entries (i j : Fin n) :
    form D (Pi.single i 1) (Pi.single j 1) = Charge.bit (D.test i j) := by
  simp only [form, LinearMap.add_apply, Matrix.toBilin'_single, upper,
    Matrix.of_apply]
  rcases lt_trichotomy i j with h|h|h
  · simp [h, not_lt.mpr h.le]
  · subst j
    simp [D.diag, Charge.bit]
  · simp [h, not_lt.mpr h.le, D.symm j i]

theorem alt : (form D).IsAlt := by
  intro x
  simp only [form, LinearMap.add_apply]
  exact (by decide : ∀ v : F, v + v = 0) _

abbrev Space := (Fin n → F) ⧸ (form D).ker

def comparison : LinearMap.BilinForm F (Space D) :=
  LinearMap.IsRefl.liftQ₂ (form D) (form D).ker (alt D).isRefl le_rfl

theorem alternating : (comparison D).IsAlt := by
  intro x
  induction x using Submodule.Quotient.induction_on with
  | _ v => exact alt D v

theorem separated : (comparison D).Nondegenerate := by
  have left : ∀ x : Space D, (∀ y, comparison D x y = 0) → x = 0 := by
    intro x
    induction x using Submodule.Quotient.induction_on with
    | _ v =>
      intro hv
      rw [Submodule.Quotient.mk_eq_zero, LinearMap.mem_ker]
      exact LinearMap.ext (fun u => hv (Submodule.Quotient.mk u))
  exact ⟨left, fun x hx => left x (fun y => (alternating D).isRefl y x (hx y))⟩

def name : Fin n → Space D := (form D).ker.mkQ ∘ Pi.basisFun F (Fin n)

theorem realizes (i j : Fin n) :
    comparison D (name D i) (name D j) = Charge.bit (D.test i j) := by
  simp only [name, Function.comp_apply, Pi.basisFun_apply]
  exact entries D i j

theorem generates : span F (Set.range (name D)) = ⊤ := by
  rw [name, Set.range_comp, ← Submodule.map_span, Module.Basis.span_eq, Submodule.map_top,
    LinearMap.range_eq_top]
  exact Submodule.mkQ_surjective _

/-- Equality after quotienting is exactly agreement against the original names. -/
theorem agreement (x y : Space D) :
    x = y ↔ ∀ i, comparison D x (name D i) = comparison D y (name D i) := by
  constructor
  · rintro rfl i
    rfl
  · intro h
    have le : span F (Set.range (name D)) ≤ (comparison D (x-y)).ker := by
      rw [Submodule.span_le]
      rintro _ ⟨i,rfl⟩
      rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, LinearMap.sub_apply, h i, sub_self]
    rw [generates] at le
    exact sub_eq_zero.mp ((separated D).1 (x-y)
      (fun v => LinearMap.mem_ker.mp (le (Submodule.mem_top (x := v)))))

/-- Any finite surviving set of names instantiates the general block law. -/
theorem deletion (S : Set (Fin n)) :
    let H := span F (name D '' S)
    ∃ m q t k : ℕ,
      finrank F (Space D) = 2*m ∧
      finrank F (H ⧸ Block.silent (comparison D) H) = 2*q ∧
      finrank F (H ⊓ (comparison D).orthogonal H : Submodule F (Space D)) = t ∧
      finrank F ((comparison D).orthogonal H) = t + 2*k ∧
      finrank F H = 2*q + t ∧
      m = q + t + k ∧
      (k = 0 ↔ (comparison D).orthogonal H ≤ H) :=
  Block.deletion (alternating D) (separated D) _
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

/-- Every original positive comparison contains a copy of the v6 charge plane,
with addition and the v6 commutator, among its completed questions. -/
theorem edge {i j : Fin n} (h : D.test i j = true) :
    ∃ f : G → Space D, Function.Injective f ∧
      f gX = name D i ∧ f gZ = name D j ∧ f gXZ = name D i + name D j ∧
      (∀ p q, f (add p q) = f p + f q) ∧
      (∀ p q, comparison D (f p) (f q) = Charge.bit (chiB p q)) := by
  have h1 : comparison D (name D i) (name D j) = 1 := by
    rw [realizes, h]
    rfl
  refine ⟨Charge.embed (name D i) (name D j), Charge.separates (alternating D)
    (by rw [h1]; exact one_ne_zero), ?_, ?_, ?_, Charge.fuse _ _, ?_⟩
  · simp [Charge.embed, gX, Charge.bit]
  · simp [Charge.embed, gZ, Charge.bit]
  · simp [Charge.embed, gXZ, Charge.bit]
  · intro p q
    rw [Charge.pairing (alternating D), h1, mul_one]
end Otherness.Profiles

#check Otherness.Profiles.edge
#print axioms Otherness.Profiles.entries
#print axioms Otherness.Profiles.alt
#print axioms Otherness.Profiles.alternating
#print axioms Otherness.Profiles.separated
#print axioms Otherness.Profiles.realizes
#print axioms Otherness.Profiles.generates
#print axioms Otherness.Profiles.agreement
#print axioms Otherness.Profiles.deletion
#print axioms Otherness.Profiles.edge

