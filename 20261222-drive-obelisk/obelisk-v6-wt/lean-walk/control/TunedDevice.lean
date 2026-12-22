import Alignment

/-! A concrete device for any known nonzero alignment. The sign determines
the cross channel. All sampling probabilities depend only on its magnitude. -/
namespace Anon.Fan
open Anon Pooled
noncomputable section
set_option autoImplicit false

private def off : Set.Icc (0:ℝ) 1 := ⟨0,le_rfl,zero_le_one⟩
private def onBit : Set.Icc (0:ℝ) 1 := ⟨1,zero_le_one,le_rfl⟩
def agreeChannel : Channel := ⟨onBit,off,off,onBit⟩
def differChannel : Channel := ⟨off,onBit,onBit,off⟩

private theorem agree_out (x y : ℝ) : out agreeChannel x y = 1 - other x y := by
  simp only [out,agreeChannel,onBit,off,other]
  ring

private theorem differ_out (x y : ℝ) : out differChannel x y = other x y := by
  simp only [out,differChannel,onBit,off,other]
  ring

variable {a b t : ℝ}

def tunedPlan (ha : 0 < a) (hab : a < b) (ht : 0 < t) : Plan where
  cross := fun _ => 1/3/(1+t)
  left := fun _ => t*b/(a+b)/3/(1+t)
  right := fun _ => t*a/(a+b)/3/(1+t)
  pos := by
    have hb := ha.trans hab
    intro j
    exact ⟨by positivity,by positivity,by positivity⟩
  mass := by
    have hb := ha.trans hab
    rw [Fin.sum_univ_three]
    field_simp
    ring

def tunedDevice (ha : 0 < a) (hab : a < b) (ht : 0 < t) (cross : Channel) : Device :=
  ⟨tunedPlan ha hab ht,fun _ => cross,fun _ => agreeChannel,fun _ => agreeChannel⟩

theorem implements_tuned (ha : 0 < a) (hab : a < b) (ht : 0 < t)
    (u v : Dir) (x y : ℝ) :
    separatedRead (tunedDevice ha hab ht differChannel) u v x y = tuned a b t x y u v := by
  simp only [separatedRead,kernel,tunedDevice,tunedPlan,agree_out,differ_out,
    tuned,pairRate,Fin.sum_univ_three]
  ring

def oppositeDir (v : Dir) : Dir :=
  ⟨fun j => -v.v j, by simp only [neg_sq]; exact v.unit⟩

private theorem flip_cross (ha : 0 < a) (hab : a < b) (ht : 0 < t)
    (u v : Dir) (x y : ℝ) :
    separatedRead (tunedDevice ha hab ht agreeChannel) u v x y =
    separatedRead (tunedDevice ha hab ht differChannel) u (oppositeDir v) x y := by
  apply Finset.sum_congr rfl
  intro j _
  simp only [kernel,tunedDevice,agree_out,differ_out,oppositeDir,other]
  ring

/-- A negative alignment changes only the cross output, leaving the gain positive. -/
theorem device_gain (ha : 0 < a) (hab : a < b) (ht : t ≠ 0) :
    ∃ w : Device, ∀ u v : Dir, dot u v = t → ∀ c : Corner,
      separatedRead w u v (point a b c).1 (point a b c).2 =
        1/2 + |t| * (b-a)^2/(6*(1 + |t|)) * inside (c,u) := by
  rcases lt_or_gt_of_ne ht with h | h
  · rw [abs_of_neg h]
    have hp := neg_pos.mpr h
    refine ⟨tunedDevice ha hab hp agreeChannel, ?_⟩
    intro u v he c
    have flip : dot u (oppositeDir v) = -t := by
      simp only [dot,oppositeDir,mul_neg,Finset.sum_neg_distrib]
      exact congrArg Neg.neg he
    rw [flip_cross,implements_tuned]
    exact tuned_corners ha hab hp flip c
  · rw [abs_of_pos h]
    refine ⟨tunedDevice ha hab h differChannel, ?_⟩
    intro u v he c
    rw [implements_tuned]
    exact tuned_corners ha hab h he c

theorem exists_device (ha : 0 < a) (hab : a < b) (ht : t ≠ 0) :
    ∃ (w : Device) (g : ℝ), g ≠ 0 ∧ ∀ u v : Dir, dot u v = t → ∀ c : Corner,
      separatedRead w u v (point a b c).1 (point a b c).2 = 1/2 + g * inside (c,u) := by
  obtain ⟨w,hw⟩ := device_gain ha hab ht
  refine ⟨w, |t| * (b-a)^2/(6*(1 + |t|)), ?_, hw⟩
  have hp := abs_pos.mpr ht
  have hd := sub_pos.mpr hab
  positivity

end
end Anon.Fan
#print axioms Anon.Fan.implements_tuned
#print axioms Anon.Fan.device_gain
#print axioms Anon.Fan.exists_device
