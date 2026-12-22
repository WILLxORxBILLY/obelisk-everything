import ResidueCharge
import EveryFactor

/-! The exchange on families of records is the very same move applied
pointwise. A proof may use arbitrary nonconstant intermediate families.
The distinction is whether the copies remain separately available. -/
namespace Forcing.Reconstruction.Copies.Copy
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

noncomputable section
variable {I : Type*}

abbrev Families (I : Type*) := (I → Bag) →₀ ℤ
def bracket (u : I → Bag) : Families I := Finsupp.single u 1
def point (x : I → Bag) : I → Bag := fun i => H (x i)

def moves (Z : I → Bag) : Submodule ℤ (Families I) :=
  Submodule.span ℤ {d | ∃ x y : I → Bag,
    d = bracket (x+y) + bracket (x-y) - (bracket (Z + point x) + bracket (point y))}

def copies (I : Type*) (v : Bag) : I → Bag := fun _ => v
def keep (I : Type*) : Words →ₗ[ℤ] Families I := Finsupp.lmapDomain ℤ ℤ (copies I)

theorem keep_atom (v : Bag) : keep I (atom v) = bracket (copies I v) := by
  rw [keep,atom,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single,bracket]

theorem keep_proof {z : Bag} {d : Words} (mem : d ∈ rel z) :
    keep I d ∈ moves (copies I z) := by
  suffices rel z ≤ (moves (copies I z)).comap (keep I) from this mem
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  change keep I _ ∈ moves _
  rw [map_sub,map_add,map_add,keep_atom,keep_atom,keep_atom,keep_atom]
  exact Submodule.subset_span ⟨copies I x,copies I y,rfl⟩

def project (f : (I → Bag) → Bag) : Families I →ₗ[ℤ] Words := Finsupp.lmapDomain ℤ ℤ f

theorem project_bracket (f : (I → Bag) → Bag) (v : I → Bag) :
    project f (bracket v) = atom (f v) := by
  rw [project,bracket,Finsupp.lmapDomain_apply,Finsupp.mapDomain_single,atom]

theorem project_proof (f : (I → Bag) → Bag)
    (add : ∀ x y, f (x+y) = f x + f y) (sub : ∀ x y, f (x-y) = f x - f y)
    (op : ∀ x, f (point x) = H (f x)) {Z : I → Bag} {d : Families I}
    (mem : d ∈ moves Z) : project f d ∈ rel (f Z) := by
  suffices moves Z ≤ (rel (f Z)).comap (project f) from this mem
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  change project f _ ∈ rel _
  simp only [map_sub,map_add,project_bracket,add,sub,op]
  exact Submodule.subset_span ⟨f x,f y,rfl⟩

theorem take_one (i : I) (d : Words) : project (fun u => u i) (keep I d) = d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v h k => rw [map_add,map_add,h,k]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    rw [map_smul,keep_atom,map_smul,project_bracket]
    rfl

theorem separate_copies (I : Type*) [Nonempty I] (z : Bag) (d : Words) :
    keep I d ∈ moves (copies I z) ↔ d ∈ rel z := by
  refine ⟨fun mem => ?_,keep_proof⟩
  obtain ⟨i⟩ := ‹Nonempty I›
  have e := project_proof (fun u => u i) (fun _ _ => rfl) (fun _ _ => rfl)
    (fun _ => rfl) mem
  rw [take_one] at e
  exact e

variable [Fintype I]
def fuse (u : I → Bag) : Bag := ∑ i, u i

theorem fuse_proof {Z : I → Bag} {d : Families I} (mem : d ∈ moves Z) :
    project fuse d ∈ rel (fuse Z) := by
  apply project_proof fuse _ _ _ mem
  · intro x y
    simp [fuse,Finset.sum_add_distrib]
  · intro x y
    simp [fuse,Finset.sum_sub_distrib]
  · intro x
    funext i
    fin_cases i <;> simp [fuse,point,H,Finset.sum_apply,Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib]

theorem fuse_copies (I : Type*) [Fintype I] (z : Bag) :
    fuse (copies I z) = (Fintype.card I : ℤ) • z := by simp [fuse,copies]

theorem fused (I : Type*) [Fintype I] (d : Words) :
    project fuse (keep I d) = lift (Fintype.card I : ℤ) d := by
  induction d using Finsupp.induction_linear with
  | zero => simp
  | add u v h k => rw [map_add,map_add,h,k,map_add]
  | single v a =>
    rw [show Finsupp.single v a = a • atom v by simp [atom]]
    rw [map_smul,keep_atom,map_smul,project_bracket,fuse_copies,map_smul,lift_atom]

/-- Every nontrivial finite set of copies gives a strict loss at fusion.
The two words use a single bracket on either side. -/
theorem loss (I : Type*) [Fintype I] [Nonempty I] (h : 1 < Fintype.card I) :
    ∃ z a b : Bag, z ≠ 0 ∧ a ≠ b ∧
      keep I (atom a - atom b) ∉ moves (copies I z) ∧
      project fuse (keep I (atom a - atom b)) ∈ rel (fuse (copies I z)) := by
  obtain ⟨z,a,b,nz,ne,w,m⟩ := no_uniform_factor (Fintype.card I : ℤ) (by omega)
  refine ⟨z,a,b,nz,ne,?_,?_⟩
  · rwa [separate_copies]
  · rwa [fused,fuse_copies]

end
end Forcing.Reconstruction.Copies.Copy

#print axioms Forcing.Reconstruction.Copies.Copy.separate_copies
#print axioms Forcing.Reconstruction.Copies.Copy.fuse_proof
#print axioms Forcing.Reconstruction.Copies.Copy.fused
#print axioms Forcing.Reconstruction.Copies.Copy.loss
