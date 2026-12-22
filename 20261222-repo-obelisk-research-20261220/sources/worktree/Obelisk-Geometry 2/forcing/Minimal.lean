import Context

/-!
# Each omission admits a Cohen projection
The inputs witnessing each separation are already the two eigenpreparations
of the omitted charge. Each argument uses the same two exchanges, with an
arbitrary fixed orientation for each.
-/
namespace Forcing.Quantum
open Matrix
noncomputable section

def pair (s : M) (b : Bool) : M :=
  if b then ((1:ℂ)/2) • (1 - s) else ((1:ℂ)/2) • (1 + s)

theorem loseZ :
    cross (pair Z false) = cross (pair Z true) ∧
    probe (pair Z false) = probe (pair Z true) ∧
    charge (pair Z false) ≠ charge (pair Z true) := by
  rw [cross_iff, probe_iff, Ne, charge_iff]
  norm_num [pair,Z,Matrix.one_apply,Matrix.trace,Matrix.diag,Fin.sum_univ_two]

theorem loseY :
    charge (pair Y false) = charge (pair Y true) ∧
    probe (pair Y false) = probe (pair Y true) ∧
    cross (pair Y false) ≠ cross (pair Y true) := by
  refine ⟨witness.1.trans witness.2.1.symm, ?_, ?_⟩
  · rw [probe_iff]
    norm_num [pair,Y,Matrix.one_apply,Matrix.trace,Matrix.diag,Fin.sum_univ_two]
  · exact (relative false true).mpr (by decide)

theorem loseX :
    charge (pair X false) = charge (pair X true) ∧
    cross (pair X false) = cross (pair X true) ∧
    probe (pair X false) ≠ probe (pair X true) := by
  have h : charge (pair X false) = charge (pair X true) ∧
      cross (pair X false) = cross (pair X true) := by
    rw [two_iff]
    norm_num [pair,X,Matrix.one_apply]
  refine ⟨h.1,h.2,fun p => ?_⟩
  have same := (full_iff _ _).mp ⟨h.1,h.2,p⟩
  have h01 := congrArg (fun t : M => t 0 1) same
  norm_num [pair,X,Matrix.one_apply] at h01

/-- Fix a single calibration. Every omission already fails on the
two corresponding preparations, and thus admits Cohen disagreements. -/
theorem every_omission {F H : Signed → Signed} (hf : AroundX F) (hh : AroundZ H) :
    let y := measure (F Forcing.Z)
    let x := measure (H (F Forcing.Z))
    Function.Surjective (differs (r := fun b => (y (pair Z b), x (pair Z b))) (charge ∘ pair Z)) ∧
    Function.Surjective (differs (r := fun b => (charge (pair Y b), x (pair Y b))) (y ∘ pair Y)) ∧
    Function.Surjective (differs (r := fun b => (charge (pair X b), y (pair X b))) (x ∘ pair X)) := by
  obtain ⟨e,f,_⟩ := coverage hf hh
  refine ⟨split_of_witness ⟨false,true,?_,?_⟩, split_of_witness ⟨false,true,?_,?_⟩,
    split_of_witness ⟨false,true,?_,?_⟩⟩
  · exact Prod.ext ((detectsY e _ _).mpr loseZ.1) ((detectsX f _ _).mpr loseZ.2.1)
  · exact loseZ.2.2
  · exact Prod.ext loseY.1 ((detectsX f _ _).mpr loseY.2.1)
  · exact fun h => loseY.2.2 ((detectsY e _ _).mp h)
  · exact Prod.ext loseX.1 ((detectsY e _ _).mpr loseX.2.1)
  · exact fun h => loseX.2.2 ((detectsX f _ _).mp h)

end
end Forcing.Quantum
#print axioms Forcing.Quantum.every_omission

