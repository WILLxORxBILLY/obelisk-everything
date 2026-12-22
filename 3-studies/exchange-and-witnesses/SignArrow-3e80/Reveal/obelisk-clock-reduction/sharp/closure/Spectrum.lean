import Scalar
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Analysis.Complex.Polynomial.Basic
noncomputable section
open Module Module.End LinearMap Submodule ConfinementClock
open scoped InnerProductSpace
namespace TP
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Uni (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  A : Op H
  iso : ∀ x y, ⟪A x,A y⟫_ℂ = ⟪x,y⟫_ℂ
namespace Uni
variable (u : Uni H)
omit [FiniteDimensional ℂ H] in
lemma inj : Function.Injective u.A := by
  intro x y h
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℂ)).mp
  rw [← u.iso,map_sub,h,sub_self]; simp
abbrev Roots := {z : ℂ // u.A.HasEigenvalue z}
instance : Fintype u.Roots := (Module.End.finite_hasEigenvalue u.A).fintype
def slot (k : u.Roots) := u.A.eigenspace k.val
def E (k : u.Roots) := proj (u.slot k)
omit [FiniteDimensional ℂ H] in
lemma ev {k : u.Roots} {x : H} (h : x ∈ u.slot k) : u.A x = k.val • x :=
  mem_eigenspace_iff.mp h
lemma right (k : u.Roots) (x) : u.A (u.E k x) = k.val • u.E k x := u.ev (pmem _ _)
omit [FiniteDimensional ℂ H] in
lemma keeps (k) : Keeps u.A (u.slot k) := by
  intro x h
  rw [u.ev h]
  exact smul_mem _ _ h
lemma perp (k) : Keeps u.A (u.slot k)ᗮ := by
  intro x h
  apply (Submodule.mem_orthogonal _ _).mpr
  intro y hy
  obtain ⟨z,hz,rfl⟩ := ontoKeep (u.keeps k) u.inj y hy
  rw [u.iso]
  exact (Submodule.mem_orthogonal _ _).mp h z hz
lemma left (k : u.Roots) (x) : u.E k (u.A x) = k.val • u.E k x := by
  rw [← u.right]
  apply uniqueP _ (u.keeps k _ (pmem _ x))
  rw [← map_sub]
  exact u.perp k _ (psub _ _)
lemma vanish (x : H) (h : ∀ k, u.E k x = 0) : x = 0 := by
  let S : Space H := ⨅ k, ker (u.E k)
  have t : ∀ y, y ∈ S ↔ ∀ k, u.E k y = 0 := by simp [S]
  have a : Keeps u.A S := by
    intro y hy
    apply (t _).mpr
    intro k
    rw [u.left,(t _).mp hy k,smul_zero]
  by_contra e
  let : Nontrivial S := ⟨⟨⟨x,(t _).mpr h⟩,0,fun q => e (congrArg Subtype.val q)⟩⟩
  obtain ⟨z,p⟩ := Module.End.exists_eigenvalue (u.A.restrict a)
  obtain ⟨w,f⟩ := p.exists_hasEigenvector
  have j : u.A w = z • (w:H) := congrArg Subtype.val f.apply_eq_smul
  have ne : (w:H) ≠ 0 := fun q => f.2 (Subtype.ext q)
  have r : u.A.HasEigenvalue z := hasEigenvalue_iff.mpr fun q => ne (show (w:H) ∈ (⊥ : Space H)
    from q ▸ (mem_eigenspace_iff.mpr j : (w:H) ∈ u.A.eigenspace z))
  exact ne ((pfix (show (w:H) ∈ u.slot ⟨z,r⟩ from mem_eigenspace_iff.mpr j)).symm.trans
    ((t _).mp w.property ⟨z,r⟩))
lemma sum (x : H) : ∑ k, u.E k x = x := by
  apply sub_eq_zero.mp
  apply u.vanish
  intro k
  rw [map_sub,map_sum,Finset.sum_eq_single k]
  · rw [show u.E k (u.E k x) = u.E k x from pfix (pmem _ _),sub_self]
  · intro j _ ne
    have e := u.left k (u.E j x)
    rw [u.right,map_smul,← sub_eq_zero,← sub_smul] at e
    exact (smul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr (fun q => ne (Subtype.ext q)))
  · simp
lemma par (x y : H) : ⟪x,y⟫_ℂ = ∑ k, ⟪u.E k x,u.E k y⟫_ℂ := by
  conv => lhs; lhs; rw [← u.sum x]
  rw [sum_inner]
  apply Finset.sum_congr rfl
  intro k _
  have a := ((u.slot k).mem_orthogonal _).mp (psub _ y) _ (pmem _ x)
  rwa [inner_sub_right,sub_eq_zero] at a
lemma bound : Fintype.card u.Roots ≤ finrank ℂ H := by
  choose xs h using fun k : u.Roots => k.property.exists_hasEigenvector
  let : Fintype ↑{z | u.A.HasEigenvalue z} := inferInstanceAs (Fintype u.Roots)
  exact (u.A.eigenvectors_linearIndependent {z | u.A.HasEigenvalue z} xs h).fintype_card_le_finrank
def frame {n : ℕ} (h : Fintype.card u.Roots = n+1) :
    Sharp.Frame H (data (fun k : u.Roots => k.val) h Subtype.val_injective) :=
  ⟨u.A,u.E,u.iso,u.sum,u.par,u.left,u.right⟩
#print axioms TP.Uni.frame
#print axioms TP.Uni.bound
