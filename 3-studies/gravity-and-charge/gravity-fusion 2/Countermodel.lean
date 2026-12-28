import Mathlib
import Obelisk.Recovery

/- Two opposite settings in the ABC circle. The geometry giving these
components is independently differentiated in verify.py. -/
namespace GravityCountermodel
noncomputable section

def energy (ρ : ℝ) (_ : Bool) := ρ*(5/2:ℝ)^2

/-- x-component of the spatial velocity at the two ends of the probe.
The sign of the transverse direction is reversed by flipping the setting. -/
def ux (s : Bool) := (5:ℝ)/4 + (if s then 1 else -1)*(3:ℝ)/4/Real.sqrt 2

def deficit (K : ℝ) (s : Bool) := K*((5/2:ℝ)^2 - (ux s)^2)
def dGap (K : ℝ) (s : Bool) := deficit K s - deficit K (!s)
def eGap (ρ : ℝ) (s : Bool) := energy ρ s - energy ρ (!s)
def yes (K : ℝ) (s : Bool) := 1 ≤ dGap K s

theorem split : dGap 1 false = 15/(4*Real.sqrt 2) ∧
    dGap 1 true = -15/(4*Real.sqrt 2) := by
  have nz : Real.sqrt 2 ≠ 0 := by positivity
  norm_num [dGap,deficit,ux]
  constructor <;> field_simp <;> ring

theorem separated : yes 1 false ∧ ¬yes 1 true := by
  unfold yes
  rw [split.1,split.2]
  have p : 0 < Real.sqrt 2 := by positivity
  have z : Real.sqrt 2 < 2 := by nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
  constructor
  · rw [le_div_iff₀ (by positivity)]
    linarith
  · rw [le_div_iff₀ (by positivity)]
    linarith

/-- No choice of decoder works, including one that knows the density. -/
theorem impossible (ρ : ℝ) :
    ¬ (∃ f : {r // ∃ s, eGap ρ s = r} → Prop,
          ∀ s, f ⟨eGap ρ s,s,rfl⟩ = yes 1 s) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact separated.2 ((h false true rfl) ▸ separated.1)

/-- Any amount of common ancillary information can be retained intact in
the flat and curved alternatives. -/
theorem twin {C : Type} (c : C) (ρ : ℝ) :
    ¬ ∃ f : C × ℝ → Prop, ∀ K : ℝ, f (c,eGap ρ false) = yes K false := by
  rintro ⟨f,h⟩
  have e := (h 0).symm.trans (h 1)
  have g : yes 0 false := e.symm ▸ separated.1
  norm_num [yes,dGap,deficit] at g

#print axioms split
#print axioms impossible
#print axioms twin
end
end GravityCountermodel

namespace GravityCountermodel
noncomputable section
/-- ABC has midpoint spatial x=1 and direction x=8/sqrt(66).
CAD has midpoint spatial x=-1 and direction x=3/sqrt(66).
The temporal components agree for each of the two individual observers. -/
def timeAt (s : ℝ) := (5:ℝ)/2 + s*3/Real.sqrt 66
def xAt (cad : Bool) (s : ℝ) :=
  (if cad then -(5:ℝ)/4 else 5/4) +
    s*(3:ℝ)/4*(if cad then 3 else 8)/Real.sqrt 66
def dustAt (ρ : ℝ) (_ : Bool) (s : ℝ) := ρ * (timeAt s)^2
def geomAt (cad : Bool) (s : ℝ) := (timeAt s)^2-(xAt cad s)^2
def contrast (f : ℝ → ℝ) := f 1 - f (-1)

theorem twoScans (ρ : ℝ) :
    dustAt ρ false = dustAt ρ true ∧
    contrast (dustAt ρ false) = 30 * ρ / Real.sqrt 66 ∧
    contrast (geomAt false) = 0 ∧
    contrast (geomAt true) = 165 / (4 * Real.sqrt 66) := by
  have nz : Real.sqrt 66 ≠ 0 := by positivity
  refine ⟨rfl,?_,?_,?_⟩ <;>
    norm_num [contrast,dustAt,geomAt,timeAt,xAt] <;> field_simp <;> ring

theorem twoScansImpossible (ρ : ℝ) :
    ¬ ∃ f : ℝ → Prop, ∀ cad, f (contrast (dustAt ρ cad)) = (1 ≤ contrast (geomAt cad)) := by
  rintro ⟨f,h⟩
  obtain ⟨same,_,p,q⟩ := twoScans ρ
  have e := h false
  rw [same,h true,p,q] at e
  have v : 1 ≤ 165 / (4 * Real.sqrt 66) := by
    rw [le_div_iff₀ (by positivity)]
    nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 66)]
  have bad := e ▸ v
  norm_num at bad

#print axioms twoScans
#print axioms twoScansImpossible
end
end GravityCountermodel
