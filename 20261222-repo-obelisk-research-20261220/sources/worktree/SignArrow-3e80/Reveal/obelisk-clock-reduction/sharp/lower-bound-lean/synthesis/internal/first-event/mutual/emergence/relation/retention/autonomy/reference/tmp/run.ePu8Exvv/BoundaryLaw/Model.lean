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
theorem affine (a z : ℚ) : s op none (some a) (some z) = some (2*a-z) := by
  rw [harmonic (by simp)]
  simp only [form,det];ring
theorem pole (a : ℚ) : s op none (some a) none = none := by
  rw [harmonic (by simp)];simp [form,det]
theorem midpoint (p : ℚ) (n : p ≠ 0) : s op (some 0) (some p) none = some (p/2) := by
  rw [harmonic (by simp [Ne.symm n])]
  simp only [form,det];ring
theorem normalSample {t : ℚ} {u : Pt}
    (k : sample op none (some 0) (s op none (some 0)) (s op none (some t)) u) :
    ∃ p : ℚ, u = some p ∧ 0 ≤ p*t ∧ (t=0 → p=0) := by
  rcases k with rfl|⟨n,v,i,j,e⟩
  · exact ⟨0,rfl,by simp,fun _ => rfl⟩
  rcases u with _|p
  · exact (n rfl).elim
  rcases v with _|x
  · exact (i rfl).elim
  have nx : x ≠ 0 := fun g => j (congrArg some g)
  have sep : some x ≠ some (-x) := by intro h;apply nx;linarith [Option.some.inj h]
  rw [affine,affine,show (2:ℚ)*0-x= -x by ring,sub_zero,harmonic sep] at e
  simp only [form,det] at e
  refine ⟨p,rfl,?_,?_⟩
  · nlinarith [sq_nonneg x]
  · intro h;subst t;exfalso;nlinarith [sq_pos_of_ne_zero nx]
theorem moving (p z : ℚ) :
    pull op none (some 0) (some p) (some z) = some (z-p) ∧
    push op none (some 0) (some p) (some z) = some (z+p) := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp only [pull,push,Option.some.injEq,n,ite_false,midpoint p n,affine]
  constructor <;> ring
theorem fixed (p : ℚ) :
    pull op none (some 0) (some p) none = none ∧ push op none (some 0) (some p) none = none := by
  by_cases n : p=0
  · simp [n,pull,push]
  simp [pull,push,n,midpoint p n,pole]
theorem normalTest (t : ℚ) {p q : Pt}
    (i : sample op none (some 0) (s op none (some 0)) (s op none (some t)) p)
    (j : sample op none (some 0) (s op none (some 0)) (s op none (some t)) q) (z : Pt) :
    s op none (some 0) (s op none (some t) (pull op none (some 0) p z)) =
      push op none (some 0) q z ↔ some (0:ℚ) = some t ∨ z=none := by
  obtain ⟨x,rfl,u,v⟩ := normalSample i
  obtain ⟨y,rfl,w,k⟩ := normalSample j
  rcases z with _|z
  · simp [(fixed x).1,(fixed y).2,pole]
  rw [(moving x z).1,(moving y z).2,affine,affine]
  simp only [Option.some.injEq,reduceCtorEq,or_false]
  constructor
  · intro e
    by_contra r
    nlinarith only [u,w,congrArg (fun a : ℚ => a*t) e,sq_pos_of_ne_zero (Ne.symm r)]
  · intro e;rw [v e.symm,k e.symm,← e];ring
theorem transportSample {e : Pt ≃ Pt} (g : good e) {a b c p : Pt}
    (k : sample op a b (s op a b) (s op a c) p) :
    sample op (e a) (e b) (s op (e a) (e b)) (s op (e a) (e c)) (e p) := by
  rcases k with rfl|⟨n,t,i,j,rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨e.injective.ne n,e t,e.injective.ne i,e.injective.ne j,
      by simp only [natural g]⟩
theorem reduced {a b c p q : Pt} (ab : a ≠ b) (ac : a ≠ c)
    (i : sample op a b (s op a b) (s op a c) p)
    (j : sample op a b (s op a b) (s op a c) q) (z : Pt) :
    s op a b (s op a c (pull op a b p z)) = push op a b q z ↔ b=c ∨ z=a := by
  obtain ⟨e,g,u,v⟩ := normal ab
  have x := transportSample g i
  have y := transportSample g j
  have f : e (pull op a b p z) = pull op (e a) (e b) (e p) (e z) := by
    by_cases k : p=b <;> simp [pull,k,natural g]
  have k : e (push op a b q z) = push op (e a) (e b) (e q) (e z) := by
    by_cases l : q=b <;> simp [push,l,natural g]
  rw [← e.injective.eq_iff,← e.injective.eq_iff (a:=b) (b:=c),
      ← e.injective.eq_iff (a:=z) (b:=a),natural g,natural g,f,k]
  cases w : e c with
  | none => exact (ac (e.injective (u.trans w.symm))).elim
  | some t =>
    rw [u,v] at x y ⊢
    rw [w] at x y
    exact normalTest t x y _
theorem sentence : Axiom op := by
  apply (axiom_iff _).mpr
  intro a b c ab ac f g hf hg p q hp hq x y z
  have select (u : Pt) (l : Pt → Pt) (k : atPair op a u l) : l = s op a u := by
    rcases k with rfl|rfl
    · rfl
    · exact funext (symmetry _ _)
  rw [select _ _ hf,select _ _ hg] at hp hq ⊢
  have law (r t i : Pt) : s op a b (s op r t i) =
      s op (s op a b r) (s op a b t) (s op a b i) := by
    obtain ⟨e,G,F⟩ := motion a b
    simp only [F,natural G]
  obtain ⟨e,_,F⟩ := motion (s op a b x) (s op a b y)
  rw [law,F,F,e.injective.eq_iff]
  exact reduced ab ac hp hq z

end
end RationalPorts
#print axioms RationalPorts.compose
#print axioms RationalPorts.undo
#print axioms RationalPorts.translated
#print axioms RationalPorts.twice
#print axioms RationalPorts.nz
#print axioms RationalPorts.flipDet
#print axioms RationalPorts.inverted
#print axioms RationalPorts.reflected
#print axioms RationalPorts.normal
#print axioms RationalPorts.frameSpec
#print axioms RationalPorts.harmonic
#print axioms RationalPorts.natural
#print axioms RationalPorts.symmetry
#print axioms RationalPorts.motion
#print axioms RationalPorts.affine
#print axioms RationalPorts.pole
#print axioms RationalPorts.midpoint
#print axioms RationalPorts.normalSample
#print axioms RationalPorts.moving
#print axioms RationalPorts.fixed
#print axioms RationalPorts.normalTest
#print axioms RationalPorts.transportSample
#print axioms RationalPorts.reduced
#print axioms RationalPorts.sentence
