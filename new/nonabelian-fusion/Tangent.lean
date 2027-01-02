import CombLine
noncomputable section
set_option autoImplicit false
namespace CombLine
open Fibers Grading Radial
variable {d : ℕ}
theorem emptySupport (d : ℕ) : Germ.support (top d) = ∅ := by
  ext i
  simp [show label (top d) i = true from List.getElem_replicate _]

theorem oneSupport (i : Fin d) : Germ.support (single i) = {i} := by
  ext j
  rw [Germ.mem,single_label,Finset.mem_singleton,eq_comm]

def tailFactor (g : ℂ) (a : Ch d) (s : Base d) :=
  (vector g s (top d))⁻¹ * F g (coarse s) a

theorem factorize (g : ℂ) (s : Base d) (a : Ch d) :
    chart g s a = (∏ i ∈ Germ.support a, s i) * tailFactor g a s := by
  change (vector g s (top d))⁻¹ * (Germ.col s (Germ.support (top d)) a * F g (coarse s) a) = _
  simp [tailFactor,Germ.col,emptySupport]
  ring

theorem zeroCoarse : coarse (0 : Base d) = 0 := by ext; simp [coarse]
theorem tailOrigin (g : ℂ) (a : Ch d) :
    tailFactor g a 0 = g^vacua a.val := by
  unfold tailFactor
  rw [first,zeroCoarse]
  simp [ket,F,atZero (controlled _),(equations _).1]

theorem tailAnalytic (g : ℂ) (a : Ch d) : AnalyticAt ℂ (tailFactor g a) 0 := by
  have h := hol g (0 : Base d) (by simp [zeroCoarse])
  let p (i : Ch d) := ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Ch d => ℂ) i
  have k : AnalyticAt ℂ (fun s : Base d => vector g s (top d)) 0 :=
    ((p (top d)).analyticAt (vector g 0)).comp h
  have u : vector g (0 : Base d) (top d) ≠ 0 := by rw [first]; simp [ket]
  have c : AnalyticAt ℂ (coarse (d:=d)) 0 := AnalyticAt.pi fun i =>
    ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin d => ℂ) i).analyticAt 0).pow 5
  have e := (evaluate (controlled a) (coarse 0) (by simp [zeroCoarse])).1
  exact (k.inv u).mul (analyticAt_const.mul (e.comp c))

def projection (i : Fin d) := ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin d => ℂ) i

theorem tangent (g : ℂ) (i : Fin d) :
    HasFDerivAt (fun s : Base d => chart g s (single i)) (g • projection i) 0 := by
  have h := ((projection i).hasFDerivAt (x := 0)).mul
    (tailAnalytic g (single i)).differentiableAt.hasFDerivAt
  rw [map_zero,tailOrigin,single_grade,pow_one] at h
  simp_rw [factorize,oneSupport,Finset.prod_singleton]
  convert h using 1
  · rfl
  · ext t; simp

theorem immersion (g : ℂ) (nz : g ≠ 0) : Function.Injective (fderiv ℂ (chart (d:=d) g) 0) := by
  have h : AnalyticAt ℂ (chart g) (0 : Base d) := ((line d g).self_of_nhds).1
  intro u v e
  ext i
  let p := ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Ch d => ℂ) (single i)
  have k : HasFDerivAt (fun s : Base d => chart g s (single i))
      (p.comp (fderiv ℂ (chart g) 0)) 0 :=
    p.hasFDerivAt.comp 0 h.differentiableAt.hasFDerivAt
  have y := (tangent g i).unique k
  have z := congrArg p e
  change (p.comp (fderiv ℂ (chart g) 0)) u = (p.comp (fderiv ℂ (chart g) 0)) v at z
  rw [← y] at z
  exact mul_left_cancel₀ nz z

#print axioms factorize
#print axioms tailOrigin
#print axioms tangent
#print axioms immersion
end CombLine
