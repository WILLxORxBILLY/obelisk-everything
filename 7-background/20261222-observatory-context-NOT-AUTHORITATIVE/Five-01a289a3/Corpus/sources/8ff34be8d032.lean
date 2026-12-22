import Capacity
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return Module LinearMap
variable {V : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V} {A C : Set V} {b : F}

def Cert (B : LinearMap.BilinForm F V) (A C : Set V) (b : F) :=
  ∀ x ∈ A, ∀ y ∈ C, B x y = b

theorem both {x y : V} (hx : x ∈ A) (hy : y ∈ C)
    (ok : Cert B A C 1) : (0 : V) ∉ A ∧ (0 : V) ∉ C := by
  constructor
  · intro h; simpa using ok 0 h y hy
  · intro h; simpa using ok x hx 0 h

variable [FiniteDimensional F V]

theorem rightBound (ok : Cert B A C b) {y : V} (hy : y ∈ C) :
    Nat.card C ≤ Nat.card (B.orthogonal (Submodule.span F A)) := by
  let : Finite V := Module.finite_of_finite F
  have mem (t : C) : t.val-y ∈ B.orthogonal (Submodule.span F A) := by
    rw [BilinForm.mem_orthogonal_iff]
    have h : Submodule.span F A ≤ LinearMap.ker (B.flip (t.val-y)) := by
      apply Submodule.span_le.mpr
      intro x hx
      change B x (t.val-y) = 0
      rw [map_sub,ok x hx _ t.property,ok x hx _ hy,sub_self]
    exact fun _ hu => h hu
  apply Nat.card_le_card_of_injective (fun t : C => (⟨t.val-y,mem t⟩ : B.orthogonal (Submodule.span F A)))
  intro t u e
  have k : t.val-y = u.val-y := congrArg Subtype.val e
  exact Subtype.ext (sub_left_inj.mp k)

theorem leftBound {x y : V} (hx : x ∈ A) (hy : y ∈ C) (ok : Cert B A C 1) :
    2 * Nat.card A ≤ Nat.card (Submodule.span F A) := by
  let : Finite V := Module.finite_of_finite F
  let H := Submodule.span F A
  have m (t : F × A) : t.2.val + t.1 • x ∈ H :=
    H.add_mem (Submodule.subset_span t.2.property) (H.smul_mem _ (Submodule.subset_span hx))
  have read (t : F × A) : B (t.2.val + t.1 • x) y = 1 + t.1 := by
    rw [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,ok _ t.2.property _ hy,
      ok _ hx _ hy,smul_eq_mul,mul_one]
  have inj : Function.Injective (fun t : F × A => (⟨_,m t⟩ : H)) := by
    intro t u e
    have w : t.2.val + t.1 • x = u.2.val + u.1 • x := congrArg Subtype.val e
    have k : t.1 = u.1 := add_left_cancel ((read t).symm.trans (by rw [w, read]))
    rw [k] at w
    exact Prod.ext k (Subtype.ext (add_right_cancel w))
  have bound := Nat.card_le_card_of_injective _ inj
  rwa [Nat.card_prod,Nat.card_eq_fintype_card (α:=F),ZMod.card] at bound

theorem volume (nd : B.Nondegenerate) (H : Submodule F V) :
    Nat.card H * Nat.card (B.orthogonal H) = Nat.card V := by
  rw [Capacity.count,Capacity.count,Capacity.count,BilinForm.finrank_orthogonal nd,
    ← pow_add,Nat.add_sub_of_le H.finrank_le]

theorem positive (nd : B.Nondegenerate) {x y : V} (hx : x ∈ A) (hy : y ∈ C)
    (ok : Cert B A C 1) : 2 * (Nat.card A * Nat.card C) ≤ Nat.card V := by
  rw [← mul_assoc,← volume nd (Submodule.span F A)]
  exact Nat.mul_le_mul (leftBound hx hy ok) (rightBound ok hy)

theorem anyBit (nd : B.Nondegenerate) {y : V} (hy : y ∈ C)
    (ok : Cert B A C b) : Nat.card A * Nat.card C ≤ Nat.card V := by
  let : Finite V := Module.finite_of_finite F
  have l : Nat.card A ≤ Nat.card (Submodule.span F A) :=
    Nat.card_le_card_of_injective (fun x : A => (⟨x.val,Submodule.subset_span x.property⟩ :
      Submodule.span F A)) (fun _ _ e => Subtype.ext (congrArg (fun t : Submodule.span F A => t.val) e))
  rw [← volume nd (Submodule.span F A)]
  exact Nat.mul_le_mul l (rightBound ok hy)
end Otherness.Actuality
