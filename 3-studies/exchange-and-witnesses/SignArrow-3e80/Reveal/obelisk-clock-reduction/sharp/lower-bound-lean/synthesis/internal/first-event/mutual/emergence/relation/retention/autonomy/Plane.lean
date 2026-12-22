import Obelisk.Readings.PortAxiom
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
namespace RationalPorts
noncomputable section
open Obelisk.One
abbrev Pt := Option ℚ
def det : Pt → Pt → ℚ
  | none, none => 0
  | none, some _ => 1
  | some _, none => -1
  | some x, some y => x-y
def form (a b x y : Pt) := det a x * det b y + det a y * det b x
def good (e : Pt ≃ Pt) := ∀ a b x y, form (e a) (e b) (e x) (e y) = 0 ↔ form a b x y = 0
theorem compose {e f : Pt ≃ Pt} (a : good e) (b : good f) : good (e.trans f) :=
  fun x y z t => (b _ _ _ _).trans (a x y z t)
theorem undo {e : Pt ≃ Pt} (a : good e) : good e.symm := by
  intro w x y z
  simpa only [Equiv.apply_symm_apply] using (a (e.symm w) (e.symm x) (e.symm y) (e.symm z)).symm
def tr (t : ℚ) : Pt ≃ Pt :=
  ⟨Option.map (fun z => z-t),Option.map (fun z => z+t),
    by rintro (_|x) <;> simp,by rintro (_|x) <;> simp⟩
theorem translated (t : ℚ) : good (tr t) := by
  have d (x y : Pt) : det (tr t x) (tr t y) = det x y := by
    cases x <;> cases y <;> simp [det,tr]
  intro a b x y;simp only [form,d]
def neg : Pt ≃ Pt :=
  ⟨Option.map Neg.neg,Option.map Neg.neg,by rintro (_|x) <;> simp,by rintro (_|x) <;> simp⟩
def flip : Pt → Pt
  | none => some 0
  | some x => if x=0 then none else some x⁻¹
theorem twice (x : Pt) : flip (flip x) = x := by
  rcases x with _|x
  · simp [flip]
  · by_cases e : x=0 <;> simp [flip,e]
def inversion : Pt ≃ Pt := ⟨flip,flip,twice,twice⟩
def scale : Pt → ℚ
  | none => 1
  | some x => if x=0 then 1 else x
theorem nz (x : Pt) : scale x ≠ 0 := by
  cases x with
  | none => exact one_ne_zero
  | some x => by_cases h : x=0 <;> simp [scale,h]
theorem flipDet (x y : Pt) :
    det (inversion x) (inversion y) * (scale x * scale y) = -det x y := by
  change det (flip x) (flip y) * _ = _
  rcases x with _|x <;> rcases y with _|y
  · simp [flip,scale,det]
  · by_cases e : y=0 <;> simp [flip,scale,det,e]
  · by_cases e : x=0 <;> simp [flip,scale,det,e]
  · by_cases e : x=0 <;> by_cases f : y=0 <;> simp [flip,scale,det,e,f]
    field_simp
theorem inverted : good inversion := by
  intro a b x y
  have h : form (inversion a) (inversion b) (inversion x) (inversion y) *
      (scale a*scale b*scale x*scale y) = form a b x y := by
    calc
      _ = (det (inversion a) (inversion x) * (scale a * scale x)) *
          (det (inversion b) (inversion y) * (scale b * scale y)) +
          (det (inversion a) (inversion y) * (scale a * scale y)) *
          (det (inversion b) (inversion x) * (scale b * scale x)) := by unfold form;ring
      _ = _ := by simp only [flipDet,neg_mul_neg,form]
  rw [← h,mul_eq_zero]
  simp only [mul_eq_zero,nz,or_false]
def sign : Pt → ℚ
  | none => -1
  | some _ => 1
theorem reflected : good neg := by
  have d (x y : Pt) : det (neg x) (neg y) = -det x y * sign x * sign y := by
    cases x <;> cases y <;> simp [det,neg,sign];ring
  have k (x : Pt) : sign x ≠ 0 := by cases x <;> simp [sign]
  intro a b x y
  have f : form (neg a) (neg b) (neg x) (neg y) =
      form a b x y * (sign a*sign b*sign x*sign y) := by
    simp only [form,d];ring
  rw [f];simp only [mul_eq_zero,k,or_false]
theorem normal {a b : Pt} (ab : a ≠ b) :
    ∃ e : Pt ≃ Pt, good e ∧ e a = none ∧ e b = some 0 := by
  obtain ⟨f,k,f0⟩ : ∃ f : Pt ≃ Pt, good f ∧ f a = none := by
    rcases a with _|a
    · exact ⟨Equiv.refl _,fun _ _ _ _ => Iff.rfl,rfl⟩
    · exact ⟨(tr a).trans inversion,compose (translated _) inverted,by simp [tr,inversion,flip]⟩
  cases fb : f b with
  | none => exact (ab (f.injective (f0.trans fb.symm))).elim
  | some t => exact ⟨f.trans (tr t),compose k (translated _),by simp [f0,tr],by simp [fb,tr]⟩
def frame (a b : Pt) : Pt ≃ Pt :=
  if h : a=b then Equiv.refl _ else (normal h).choose
theorem frameSpec {a b : Pt} (h : a ≠ b) :
    good (frame a b) ∧ frame a b a = none ∧ frame a b b = some 0 := by
  rw [frame,dite_eq_right h];exact (normal h).choose_spec
def op : Op Pt := fun a b x => (frame a b).symm (neg (frame a b x))
theorem harmonic {a b : Pt} (ab : a ≠ b) (x y : Pt) :
    s op a b x = y ↔ form a b x y = 0 := by
  have f := frameSpec ab
  rw [s,ite_eq_right ab,← (frame a b).injective.eq_iff,← f.1 a b x y,f.2.1,f.2.2]
  unfold op;rw [Equiv.apply_symm_apply]
  generalize frame a b x = i;generalize frame a b y = j
  rcases i with _|u <;> rcases j with _|v <;> simp [neg,form,det];constructor <;> intro h <;> linarith
theorem natural {e : Pt ≃ Pt} (g : good e) (a b x : Pt) :
    e (s op a b x) = s op (e a) (e b) (e x) := by
  by_cases h : a=b
  · simp [h]
  symm;rw [harmonic (e.injective.ne h),g,← harmonic h]
theorem symmetry (a b x : Pt) : s op a b x = s op b a x := by
  by_cases h : a=b
  · rw [h]
  rw [harmonic h,show ∀ y, form a b x y = form b a x y from fun _ => by unfold form;ring,
    ← harmonic (Ne.symm h)]
theorem motion (a b : Pt) : ∃ e : Pt ≃ Pt, good e ∧ ∀ x, s op a b x = e x := by
  by_cases h : a=b
  · exact ⟨Equiv.refl _,fun _ _ _ _ => Iff.rfl,by simp [h]⟩
  have f := (frameSpec h).1
  refine ⟨((frame a b).trans neg).trans (frame a b).symm,
    compose (compose f reflected) (undo f),?_⟩
  intro x;rw [s,ite_eq_right h];rfl
