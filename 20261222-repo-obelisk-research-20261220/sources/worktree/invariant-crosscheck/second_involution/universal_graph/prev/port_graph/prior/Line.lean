import Obelisk.Readings.PortAxiom
import Models
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp

namespace PortPairs.Line
open Obelisk.One Universal.Models Classical
noncomputable section
abbrev Pt := Option ℚ

def d : Pt → Pt → ℚ
  | none, none => 0
  | none, some _ => 1
  | some _, none => -1
  | some x, some y => x-y

def Harm (a b x y : Pt) := d a x * d b y + d a y * d b x = 0
def Pres (f : Pt → Pt) := ∀ a b x y, Harm (f a) (f b) (f x) (f y) ↔ Harm a b x y

def shift (t : ℚ) := Equiv.optionCongr (Equiv.subRight t)
theorem shift_pres (t : ℚ) : Pres (shift t) := by
  have same (a b) : d (shift t a) (shift t b) = d a b := by
    cases a <;> cases b <;> simp [shift,d]
  intro a b x y
  simp only [Harm,same]

def invPt : Pt → Pt
  | none => some 0
  | some x => if x = 0 then none else some x⁻¹
def weight : Pt → ℚ
  | none => 1
  | some x => if x = 0 then 1 else x⁻¹

theorem invInv : Function.Involutive invPt := by
  rintro (_ | x)
  · simp [invPt]
  by_cases h : x = 0 <;> simp [invPt,h]

theorem weight_ne (x) : weight x ≠ 0 := by
  cases x with
  | none => exact one_ne_zero
  | some x => by_cases h : x = 0 <;> simp [weight,h]

theorem inv_d (a b : Pt) :
    d (invPt a) (invPt b) = -(weight a * weight b) * d a b := by
  cases a with
  | none =>
    cases b with
    | none => simp [d,invPt,weight]
    | some y => by_cases hy : y = 0 <;> simp [hy,d,invPt,weight]
  | some x =>
    cases b with
    | none => by_cases hx : x = 0 <;> simp [hx,d,invPt,weight]
    | some y =>
      by_cases hx : x = 0
      · by_cases hy : y = 0 <;> simp [hx,hy,d,invPt,weight]
      by_cases hy : y = 0
      · simp [hx,hy,d,invPt,weight]
      simp only [invPt,hx,hy,ite_false,d,weight]
      field_simp
      ring

theorem inv_pres : Pres invPt := by
  intro a b x y
  unfold Harm
  simp only [inv_d]
  have k : weight a * weight b * weight x * weight y ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (weight_ne a) (weight_ne b)) (weight_ne x)) (weight_ne y)
  refine Iff.trans ?_ (mul_eq_zero_iff_right k)
  apply iff_of_eq; congr 1
  ring

theorem neg_pres : Pres (F (K := ℚ)) := by
  let twist (p : Pt) : ℚ := if p = none then -1 else 1
  have same (a b) : d (F a) (F b) = -(twist a * twist b) * d a b := by
    cases a <;> cases b <;> simp [twist,d,F]; ring
  have nz (p) : twist p ≠ 0 := by cases p <;> simp [twist]
  intro a b x y
  unfold Harm
  simp only [same]
  have k : twist a * twist b * twist x * twist y ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (nz a) (nz b)) (nz x)) (nz y)
  refine Iff.trans ?_ (mul_eq_zero_iff_right k)
  apply iff_of_eq; congr 1
  ring

theorem frame {a b : Pt} (ab : a ≠ b) :
    ∃ f : Pt ≃ Pt, Pres f ∧ f a = none ∧ f b = some 0 := by
  have first : ∃ e : Pt ≃ Pt, Pres e ∧ e a = none := by
    cases a with
    | none => exact ⟨Equiv.refl _,fun _ _ _ _ => Iff.rfl,rfl⟩
    | some x =>
      refine ⟨(shift x).trans invInv.toPerm,fun u v p q =>
        (inv_pres _ _ _ _).trans (shift_pres x u v p q),?_⟩
      change invPt (some (x-x)) = none
      simp [invPt]
  obtain ⟨e,he,ea⟩ := first
  obtain ⟨x,hx⟩ : ∃ x, e b = some x := by
    cases h : e b with
    | none => exact (ab (e.injective (ea.trans h.symm))).elim
    | some x => exact ⟨x,rfl⟩
  refine ⟨e.trans (shift x),fun u v p q =>
    (shift_pres x _ _ _ _).trans (he u v p q),?_,?_⟩
  · rw [Equiv.trans_apply,ea]; rfl
  · rw [Equiv.trans_apply,hx]; change some (x-x) = some 0; rw [sub_self]

theorem infinity (a : ℚ) (x y : Pt) :
    Harm none (some a) x y ↔ G a x = y := by
  cases x <;> cases y <;> simp [Harm,d,G]; constructor <;> intro h <;> linarith

theorem unique {a b : Pt} (ab : a ≠ b) (x : Pt) : ∃! y, Harm a b x y := by
  obtain ⟨f,hf,fa,fb⟩ := frame ab
  have eq (y) : Harm a b x y ↔ G 0 (f x) = f y := by
    rw [← hf,fa,fb,infinity]
  refine ⟨f.symm (G 0 (f x)),(eq _).mpr (f.apply_symm_apply _).symm,?_⟩
  intro y hy
  exact f.injective (((eq _).mp hy).symm.trans (f.apply_symm_apply _).symm)

def table (a b x : Pt) : Pt :=
  if ab : a = b then x else choose (unique ab x).exists

theorem spec {a b : Pt} (ab : a ≠ b) (x y : Pt) :
    s table a b x = y ↔ Harm a b x y := by
  simp only [s,ite_eq_right ab,table,dite_eq_right ab]
  have k := choose_spec (unique ab x).exists
  exact ⟨fun e => e ▸ k,fun e => (unique ab x).unique k e⟩

theorem commute {f : Pt → Pt} (hf : Pres f) (inj : Function.Injective f) (a b x) :
    f (s table a b x) = s table (f a) (f b) (f x) := by
  by_cases ab : a = b
  · simp [ab]
  exact ((spec (inj.ne ab) _ _).mpr ((hf _ _ _ _).mpr ((spec ab _ _).mp rfl))).symm

theorem invol (a b : Pt) : Function.Involutive (s table a b) := by
  intro x
  by_cases ab : a = b
  · simp [ab]
  apply (spec ab _ _).mpr
  have k := (spec ab x _).mp rfl
  unfold Harm at *
  rwa [add_comm]

theorem swap (a b : Pt) : s table a b = s table b a := by
  by_cases ab : a = b
  · rw [ab]
  funext x
  apply (spec ab _ _).mpr
  have k := (spec (Ne.symm ab) x _).mp rfl
  unfold Harm at *
  simpa only [mul_comm,add_comm,add_left_comm,add_assoc] using k

theorem reflect (a : ℚ) : s table none (some a) = G a := by
  funext x
  exact (infinity a x _).mp ((spec (by simp : (none : Pt) ≠ some a) x _).mp rfl) |>.symm

theorem reflect_zero : s table none (some 0) = F := by
  rw [reflect]
  funext x
  cases x <;> simp [G,F]

end
end PortPairs.Line
-- AUDIT
#print axioms PortPairs.Line.shift_pres
#print axioms PortPairs.Line.invInv
#print axioms PortPairs.Line.weight_ne
#print axioms PortPairs.Line.inv_d
#print axioms PortPairs.Line.inv_pres
#print axioms PortPairs.Line.neg_pres
#print axioms PortPairs.Line.frame
#print axioms PortPairs.Line.infinity
#print axioms PortPairs.Line.unique
#print axioms PortPairs.Line.spec
#print axioms PortPairs.Line.commute
#print axioms PortPairs.Line.invol
#print axioms PortPairs.Line.swap
#print axioms PortPairs.Line.reflect
#print axioms PortPairs.Line.reflect_zero
