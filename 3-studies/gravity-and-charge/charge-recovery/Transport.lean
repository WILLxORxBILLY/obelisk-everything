import Context
import ObeliskV6.Analysis.HermitianDualLift

/-!
The tomography theorem recovers an output state. It cannot recover the
determinant phase of the transport. In-phase comparisons of alternating
pairs recover a whole family of determinants up to simultaneous conjugation.
-/

namespace Forcing.Phase
open Quantum
open scoped Matrix
open ObeliskV6.Analysis.HermitianDualLift
noncomputable section
abbrev Link := {U : M // ‖U.det‖ = 1}
def tests (F H : Signed → Signed) (U : Link) (A : M) :=
  observed F H (U.val * A * U.valᴴ)

theorem all_inputs {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H) (U V : Link) :
    tests F H U = tests F H V ↔
      ∀ A : M, U.val * A * U.valᴴ = V.val * A * V.valᴴ := by
  exact funext_iff.trans (forall_congr' fun A => forced_complete hf hh _ _)

def opposite (U : Link) : Link :=
  ⟨C U.val, by rw [det_C, norm_inv, U.property, inv_one]⟩

theorem invisible (F H : Signed → Signed) (U : Link) :
    tests F H (opposite U) = tests F H U := by
  funext A
  exact congrArg (observed F H) (same_action U.val A U.property)

def exampleLink : Link :=
  ⟨!![Complex.I,0;0,1], by simp [Matrix.det_fin_two]⟩

def signed (U : Link) : ℝ := U.val.det.im

theorem determinant_missing (F H : Signed → Signed) :
    Function.Surjective (differs (r := tests F H) signed) := by
  refine split_of_witness ⟨opposite exampleLink,exampleLink,invisible F H _,?_⟩
  change (C exampleLink.val).det.im ≠ exampleLink.val.det.im
  rw [det_C]
  norm_num [exampleLink,Matrix.det_fin_two]

variable {ι : Type}

def comparison (u : ι → ℂ) :=
  ((fun i => (u i).re), (fun i j => ((u i) * star (u j)).re))

def reverse (u : ι → ℂ) := fun i => star (u i)

theorem products (u v : ι → ℂ) (h : comparison u = comparison v) (i j : ι) :
    (u i).im * (u j).im = (v i).im * (v j).im := by
  have r := congrFun (congrArg Prod.fst h) i
  have s := congrFun (congrArg Prod.fst h) j
  have k := congrFun (congrFun (congrArg Prod.snd h) i) j
  simp only [comparison] at r s k
  simpa only [Complex.star_def, Complex.mul_re,Complex.conj_re,Complex.conj_im,r,s,
    mul_neg,sub_neg_eq_add,add_right_inj] using k

theorem anchored (u v : ι → ℂ) (h : comparison u = comparison v) (i : ι)
    (hi : (u i).im ≠ 0) (same : (u i).im = (v i).im) : u = v := by
  funext j
  refine Complex.ext (congrFun (congrArg Prod.fst h) j) ?_
  exact mul_left_cancel₀ hi (by rw [products u v h i j,same])

theorem reversal_preserves (u : ι → ℂ) : comparison (reverse u) = comparison u := by
  apply Prod.ext
  · funext i
    simp [comparison,reverse]
  · funext i j
    simp [comparison,reverse, Complex.mul_re]

theorem relative_only (u v : ι → ℂ) :
    comparison u = comparison v ↔ u = v ∨ u = reverse v := by
  constructor
  · intro h
    by_cases d : u = v
    · exact .inl d
    obtain ⟨i,hi⟩ := Function.ne_iff.mp d
    have k := products u v h i i
    have ne : (u i).im ≠ (v i).im := fun a =>
      hi (Complex.ext (congrFun (congrArg Prod.fst h) i) a)
    have op : (u i).im = -(v i).im := by
      have z : ((u i).im - (v i).im) * ((u i).im + (v i).im) = 0 := by
        nlinarith
      exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp z).resolve_left (sub_ne_zero.mpr ne))
    have nz : (u i).im ≠ 0 := by intro e; apply ne; linarith
    exact .inr (anchored u (reverse v) (h.trans (reversal_preserves v).symm) i nz
      (by simpa [reverse,Complex.star_def] using op))
  · rintro (rfl|rfl)
    · rfl
    · exact reversal_preserves _

theorem relative_missing :
    Function.Surjective (differs (r := comparison (ι := Unit)) (fun f => (f ()).im)) := by
  let u : Unit → ℂ := fun _ => Complex.I
  exact split_of_witness ⟨reverse u,u,reversal_preserves u,by norm_num [reverse,u,Complex.star_def]⟩

end
end Forcing.Phase

#print axioms Forcing.Phase.all_inputs
#print axioms Forcing.Phase.determinant_missing
#print axioms Forcing.Phase.relative_only
#print axioms Forcing.Phase.anchored
#print axioms Forcing.Phase.relative_missing

namespace Forcing.Phase
open ObeliskV6.Analysis.HermitianDualLift
noncomputable section
variable {ι : Type}

/-- The same observable comparison applied to actual determinants. -/
def phases (U : ι → Link) : ι → ℂ := fun i => (U i).val.det

theorem link_reversal (U : ι → Link) :
    phases (opposite ∘ U) = reverse (phases U) := by
  funext i
  change (C (U i).val).det = star (U i).val.det
  rw [det_C]
  have one : (U i).val.det * star (U i).val.det = 1 := by
    rw [Complex.star_def,Complex.mul_conj',(U i).property]
    simp
  exact inv_eq_of_mul_eq_one_right one

/-- Alternative experiments on every input and all real pair comparisons
still admit a global reversal. One active signed reference fixes it. -/
theorem physical_ambiguity (F H : Signed → Signed) (U : ι → Link) :
    (∀ i, tests F H (opposite (U i)) = tests F H (U i)) ∧
    comparison (phases (opposite ∘ U)) = comparison (phases U) ∧
    (∀ V : ι → Link, comparison (phases V) = comparison (phases U) →
      phases V = phases U ∨ phases V = phases (opposite ∘ U)) := by
  rw [link_reversal]
  exact ⟨fun i => invisible F H (U i),reversal_preserves _,fun V h => (relative_only _ _).mp h⟩

theorem fixed_phase_family (F H : Signed → Signed) [Nonempty ι] :
    Function.Surjective (differs
      (r := fun U : ι → Link => ((fun i => tests F H (U i)),comparison (phases U)))
      (fun U i => signed (U i))) := by
  let U : ι → Link := fun _ => exampleLink
  have h := physical_ambiguity F H U
  refine split_of_witness ⟨opposite ∘ U,U,Prod.ext (funext h.1) h.2.1,?_⟩
  intro eq
  have bad := congrFun eq (Classical.arbitrary ι)
  change (C exampleLink.val).det.im = exampleLink.val.det.im at bad
  rw [det_C] at bad
  norm_num [exampleLink,Matrix.det_fin_two] at bad

end
end Forcing.Phase

#print axioms Forcing.Phase.physical_ambiguity
#print axioms Forcing.Phase.fixed_phase_family
