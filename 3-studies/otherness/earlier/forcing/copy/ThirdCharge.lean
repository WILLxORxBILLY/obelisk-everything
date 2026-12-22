import ChargeRefinements
import Mathlib.Logic.Equiv.Basic

/-! A symmetric charge rule with no preferred names. The only nontrivial
one vanishing on equal inputs and on neutral inputs returns the unused
nonneutral charge. The sign table alone gives neutrality and fusion. -/
namespace Forcing.Copy
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

def third (a b : G) : G := if chiB a b then add a b else zero

def Preserves (σ : Equiv.Perm G) : Prop :=
  ∀ a b, chiB (σ a) (σ b) = chiB a b

def Equivariant (op : G → G → G) : Prop :=
  ∀ σ : Equiv.Perm G, Preserves σ → ∀ a b, op (σ a) (σ b) = σ (op a b)

structure Admissible (op : G → G → G) : Prop where
  symm : ∀ a b, op a b = op b a
  equal : ∀ a, op a a = zero
  neutral : ∀ b, op zero b = zero
  equiv : Equivariant op

theorem preserves_iff (σ : Equiv.Perm G) : Preserves σ ↔ σ zero = zero := by
  constructor
  · intro h
    apply (ChargeReduction.neutral _).mpr
    intro b
    obtain ⟨c,rfl⟩ := σ.surjective b
    rw [h]
    exact (ChargeReduction.neutral _).mp rfl c
  · intro h a b
    have nz (x : G) : σ x ≠ zero ↔ x ≠ zero := by
      rw [← h, σ.injective.ne_iff, h]
    apply Bool.eq_iff_iff.mpr
    rw [ChargeReduction.otherness,ChargeReduction.otherness,nz,nz,σ.injective.ne_iff]

theorem fusion_equivariant : Equivariant add := by
  intro σ h a b
  symm
  apply (ChargeReduction.fusion _ _ _).mpr
  intro d
  obtain ⟨c,rfl⟩ := σ.surjective d
  rw [h,h,h]
  exact (ChargeReduction.fusion _ _ _).mp rfl c

theorem third_equivariant : Equivariant third := by
  intro σ h a b
  unfold third
  rw [h,fusion_equivariant σ h,apply_ite σ,(preserves_iff σ).mp h]

theorem third_admissible : Admissible third := by
  refine ⟨?_,?_,?_,third_equivariant⟩
  · rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide
  · rintro ⟨_|_,_|_⟩ <;> decide
  · rintro ⟨_|_,_|_⟩ <;> decide

theorem null_admissible : Admissible (fun _ _ => zero) :=
  ⟨fun _ _ => rfl,fun _ => rfl,fun _ => rfl,fun σ h _ _ => ((preserves_iff σ).mp h).symm⟩

private theorem transport (a b : G) (h : chiB a b = true) :
    ∃ σ : Equiv.Perm G, Preserves σ ∧ σ gX = a ∧ σ gZ = b := by
  obtain ⟨ha,hb,hab⟩ := (ChargeReduction.otherness a b).mp h
  let τ := Equiv.swap gX a
  have z : τ zero = zero := Equiv.swap_apply_of_ne_of_ne (by decide) (Ne.symm ha)
  have x : τ gX = a := Equiv.swap_apply_left _ _
  have u : τ gZ ≠ zero := fun r => (by decide : gZ ≠ zero) (τ.injective (r.trans z.symm))
  have v : a ≠ τ gZ := fun r => (by decide : gX ≠ gZ) (τ.injective (x.trans r))
  let σ := Equiv.swap (τ gZ) b
  refine ⟨τ.trans σ,(preserves_iff _).mpr ?_,?_,Equiv.swap_apply_left _ _⟩
  · change σ (τ zero) = zero
    rw [z]
    exact Equiv.swap_apply_of_ne_of_ne (Ne.symm u) (Ne.symm hb)
  · change σ (τ gX) = a
    rw [x]
    exact Equiv.swap_apply_of_ne_of_ne v hab

private theorem determined {f g : G → G → G} (hf : Admissible f) (hg : Admissible g)
    (same : f gX gZ = g gX gZ) : f = g := by
  funext a b
  by_cases ha : a = zero
  · rw [ha,hf.neutral,hg.neutral]
  by_cases hb : b = zero
  · rw [hb,hf.symm,hg.symm,hf.neutral,hg.neutral]
  by_cases eq : a = b
  · rw [eq,hf.equal,hg.equal]
  obtain ⟨σ,h,rfl,rfl⟩ := transport a b ((ChargeReduction.otherness _ _).mpr ⟨ha,hb,eq⟩)
  rw [hf.equiv σ h,hg.equiv σ h,same]

theorem classify {op : G → G → G} :
    Admissible op ↔ op = (fun _ _ => zero) ∨ op = third := by
  constructor
  · intro h
    let σ := Equiv.swap gX gZ
    have c : Preserves σ := (preserves_iff _).mpr (by decide)
    have e : op gX gZ = σ (op gX gZ) := by
      rw [← h.equiv σ c]
      exact h.symm _ _
    have fixed (v : G) (p : v = σ v) : v = zero ∨ v = third gX gZ := by
      obtain ⟨_|_,_|_⟩ := v <;> first | exact Or.inl rfl | exact Or.inr rfl | exact False.elim ((by decide : ¬ _) p)
    rcases fixed _ e with u|u
    · exact Or.inl (determined h null_admissible u)
    · exact Or.inr (determined h third_admissible u)
  · rintro (rfl|rfl)
    · exact null_admissible
    · exact third_admissible

theorem third_nontrivial : third ≠ (fun _ _ => zero) := by
  intro e
  exact (by decide : third gX gZ ≠ zero) (congrFun (congrFun e gX) gZ)

theorem third_other (a b : G) : chiB (third a (add a b)) (third a b) = chiB a b := by
  obtain ⟨_|_,_|_⟩ := a <;> obtain ⟨_|_,_|_⟩ := b <;> decide

theorem third_ne (a b : G) : third a (add a b) ≠ third a b ↔ chiB a b = true := by
  obtain ⟨_|_,_|_⟩ := a <;> obtain ⟨_|_,_|_⟩ := b <;> decide

end Forcing.Copy
#print axioms Forcing.Copy.third_equivariant
#print axioms Forcing.Copy.classify
#print axioms Forcing.Copy.third_nontrivial
#print axioms Forcing.Copy.third_other
#print axioms Forcing.Copy.third_ne
