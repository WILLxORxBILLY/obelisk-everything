import Alignment

/-! Determine the missing calibration. Allow a set of direction pairs, closed
under a cyclic renaming of the three axes. The device is fixed for that set.
Its output must work for arbitrary mixtures of the four legal witnesses. -/
namespace Anon.Fan
open Anon Anon.Corner Word Obelisk Forcing
noncomputable section
set_option autoImplicit false

abbrev Admissible := Dir → Dir → Prop
abbrev Hidden (S : Admissible) := {z : Dir × Dir // S z.1 z.2}

def rotate (u : Dir) : Dir where
  v := ![u.v 1, u.v 2, u.v 0]
  unit := by
    have h := u.unit
    simp [Fin.sum_univ_three] at h ⊢
    linarith

def closed (S : Admissible) :=
  ∀ u v, S u v → S (rotate u) (rotate v)

def observe (a b : ℝ) (w : Device) (S : Admissible) (x : Word × Hidden S) :=
  byName a b (separatedRead w x.2.val.1 x.2.val.2) x.1

def worksOn (a b : ℝ) (w : Device) (S : Admissible) :=
  Recovers (avg (observe a b w S)) (avg (fun x : Word × Hidden S => fraction x.1))

def weight (w : Device) (j : Axis) := w.p.cross j * coeff (w.xy j)
def mixed (w : Device) (u v : Dir) := ∑ j, weight w j * u.v j * v.v j

theorem rectangle (a b : ℝ) (w : Device) (u v : Dir) :
    let f := byName a b (separatedRead w u v)
    f bacc - f iccc = (b-a)^2/8 * mixed w u v := by
  have term (j : Axis) :
      kernel w j (b*u.v j) (b*v.v j) + kernel w j (a*u.v j) (a*v.v j) -
      kernel w j (b*u.v j) (a*v.v j) - kernel w j (a*u.v j) (b*v.v j)
      = (b-a)^2/2 * (weight w j * u.v j * v.v j) := by
    simp only [kernel,weight,coeff,out]
    ring
  have total := Finset.sum_congr (s₁ := Finset.univ) rfl (fun j _ => term j)
  simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum] at total
  simp only [byName,mean,labels,point,separatedRead,mixed]
  linear_combination total/4

theorem rotation_sum (w : Device) (u v : Dir) :
    mixed w u v + mixed w (rotate u) (rotate v) +
      mixed w (rotate (rotate u)) (rotate (rotate v)) =
      (∑ j, weight w j) * dot u v := by
  simp [mixed,dot,rotate,Fin.sum_univ_three]
  ring

theorem necessary {a b : ℝ} {w : Device} {S : Admissible} (hs : closed S)
    (hne : ∃ u v, S u v) (h : worksOn a b w S) :
    ∃ t : ℝ, t ≠ 0 ∧ ∀ u v, S u v → dot u v = t := by
  obtain ⟨u,v,huv⟩ := hne
  let z : Hidden S := ⟨(u,v),huv⟩
  let f := observe a b w S
  let g := fun x : Word × Hidden S => fraction x.1
  have diff : g (bacc,z) ≠ g (iccc,z) := by
    change fraction bacc ≠ fraction iccc
    rw [gap.1,gap.2]
    norm_num
  let d := f (bacc,z) - f (iccc,z)
  have hd : d ≠ 0 := by
    apply sub_ne_zero.mpr
    intro same
    let t : Set.Icc (0:ℝ) 1 := ⟨0,le_rfl,zero_le_one⟩
    have recov := (recovery_iff_constant_on_fibres _ _).mp h
    have e := recov ((bacc,z),(bacc,z),t) ((iccc,z),(iccc,z),t)
      (by simp only [avg,show observe a b w S (bacc,z) = observe a b w S (iccc,z) from same])
    exact diff (by simpa [avg,g,t] using e)
  have fixed (p q : Dir) (hpq : S p q) : (b-a)^2/8 * mixed w p q = d := by
    let r : Hidden S := ⟨(p,q),hpq⟩
    rw [← rectangle]
    exact congrArg₂ (· - ·)
      (flat h (bacc,r) (bacc,z) (iccc,z) rfl diff)
      (flat h (iccc,r) (iccc,z) (bacc,z) rfl diff.symm)
  let scale := (b-a)^2/8 * (∑ j, weight w j)
  have all (p q : Dir) (hpq : S p q) : scale * dot p q = 3*d := by
    unfold scale
    rw [mul_assoc,← rotation_sum,mul_add,mul_add,
        fixed p q hpq,fixed _ _ (hs _ _ hpq),fixed _ _ (hs _ _ (hs _ _ hpq))]
    ring
  have n : scale * dot u v ≠ 0 := (all u v huv).symm ▸ mul_ne_zero (by norm_num : (3:ℝ) ≠ 0) hd
  refine ⟨dot u v, right_ne_zero_of_mul n, fun p q hpq => ?_⟩
  exact mul_left_cancel₀ (left_ne_zero_of_mul n) ((all p q hpq).trans (all u v huv).symm)
end
end Anon.Fan
#print axioms Anon.Fan.rectangle
#print axioms Anon.Fan.necessary
