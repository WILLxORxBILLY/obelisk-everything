import Reuse
set_option autoImplicit false
noncomputable section
namespace Otherness.Reuse
open Otherness.Return Function
variable {V M : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
    (a : B.IsAlt) (nd : B.Nondegenerate) (g : V → M ⊕ V)

def Stop (g : V → M ⊕ V) (r : V) := ∃ b, g r = Sum.inl b

include a nd
theorem status (anon : ∀ q r, Stop g r → Stop g (turn B q r))
    {x : V} (nx : x ≠ 0) (h : Stop g x) (y : V) (ny : y ≠ 0) : Stop g y := by
  obtain ⟨p,q,e⟩ := Separation.transitive a nd nx ny
  rw [← e]
  exact anon q _ (anon p x h)

theorem budget [Finite M] (keep : Preserves B g) :
    Nat.card {r : V // r ≠ 0 ∧ Stop g r} ≤ Nat.card M := by
  let index := fun r : {r : V // r ≠ 0 ∧ Stop g r} => Classical.choose r.property.2
  apply Nat.card_le_card_of_injective index
  intro r s e
  apply Subtype.ext
  apply (cut a nd g).mp keep _ _ r.property.1 s.property.1
  exact (Classical.choose_spec r.property.2).trans
    ((congrArg Sum.inl e).trans (Classical.choose_spec s.property.2).symm)

theorem shortage [Finite M] (keep : Preserves B g)
    (anon : ∀ q r, Stop g r → Stop g (turn B q r))
    (valid : ∀ y r z, B y r = 1 → g r = Sum.inr z → B y z = 1)
    (small : Nat.card M < Nat.card {r : V // r ≠ 0})
    (r : V) (nr : r ≠ 0) : g r = Sum.inr r := by
  cases e : g r with
  | inl b =>
    have all := status a nd g anon nr ⟨b,e⟩
    have eq : {x : V | x ≠ 0 ∧ Stop g x} = {x : V | x ≠ 0} :=
      Set.ext fun x => ⟨fun h => h.1,fun h => ⟨h,all x h⟩⟩
    have bound := budget a nd g keep
    change Nat.card ↥{x : V | x ≠ 0 ∧ Stop g x} ≤ Nat.card M at bound
    rw [eq] at bound
    exact (small.not_ge bound).elim
  | inr z =>
    apply congrArg Sum.inr
    by_contra ne
    obtain ⟨y,u,v⟩ := Branch.separate a nd nr ne
    exact zero_ne_one (u.symm.trans ((Otherness.Return.symm a z y).trans
      (valid y r z ((Otherness.Return.symm a y r).trans v) e)))

omit a nd in
theorem sharp [Nontrivial V] (B : LinearMap.BilinForm F V) :
    ∃ f : V → {r : V // r ≠ 0} ⊕ V, Preserves B f ∧ ∀ x, Stop f x := by
  classical
  obtain ⟨z,nz⟩ := exists_ne (0 : V)
  let code (x : V) : {r : V // r ≠ 0} := if h : x ≠ 0 then ⟨x,h⟩ else ⟨z,nz⟩
  refine ⟨fun x => Sum.inl (code x),?_,fun x => ⟨_,rfl⟩⟩
  intro y r s u v e
  have h : code r = code s := Sum.inl.inj e
  have nr : r ≠ 0 := by intro k; rw [k,map_zero] at u; contradiction
  have ns : s ≠ 0 := by intro k; rw [k,map_zero] at v; contradiction
  simpa [code,nr,ns] using congrArg Subtype.val h
end Otherness.Reuse
