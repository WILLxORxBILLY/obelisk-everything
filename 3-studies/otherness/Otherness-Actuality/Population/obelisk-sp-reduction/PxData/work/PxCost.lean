import PxWord
set_option autoImplicit false
noncomputable section
namespace PxCost
open PauliWord Obelisk.BinarySign Signed
abbrev W := Word 4
def fail (p : Prop) : ℕ := by classical exact if p then 0 else 1
theorem pos {p q s t : Prop} (h : p → q → s → t → False) :
    1 ≤ fail p + fail q + fail s + fail t := by
  classical
  unfold fail
  split_ifs <;> first | decide | solve_by_elim
theorem paid (p : Prop) : fail p ≥ 0 := Nat.zero_le _

theorem badB (p q s t : W)
    (b : Function.Involutive (U B q)) (ba : Function.Commute (U A p) (U B q))
    (bc : Function.Commute (U B q) (U C s)) (bd : Function.Commute (U B q) (U D t)) : False := by
  have bb : axis B := by unfold axis; apply dataInj; decide +kernel
  have h := (squareTest B radical q Z₂ bb (by decide) (by decide) (by decide)).mp (b _)
  have u := (commuteTest B A radical q p Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (ba _).symm
  have v := (commuteTest B C radical q s Z₃ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (bc _)
  have w := (commuteTest B D radical q t Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (bd _)
  have k := six q
  rw [h,u,v,w] at k
  contradiction

theorem badC (p q s t : W)
    (c : Function.Involutive (U C s)) (ca : Function.Commute (U A p) (U C s))
    (cb : Function.Commute (U B q) (U C s)) (cd : Function.Commute (U C s) (U D t)) : False := by
  have cc : axis C := by unfold axis; apply dataInj; decide +kernel
  have h := (squareTest C radical s Z₃ cc (by decide) (by decide) (by decide)).mp (c _)
  have u := (commuteTest C A radical s p Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (ca _).symm
  have v := (commuteTest C B radical s q Z₂ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (cb _).symm
  have w := (commuteTest C D radical s t Z₁ (by decide) (by decide) (by decide)
    (by decide) (by decide)).mp (cd _)
  have k := six s
  rw [h,u,v,w] at k
  contradiction

def cost (p q s t : W) :=
  fail (Function.Involutive (U A p)) + fail (Function.Involutive (U B q)) +
  fail (Function.Involutive (U C s)) + fail (Function.Involutive (U D t)) +
  fail (Function.Commute (U A p) (U B q)) + fail (Function.Commute (U A p) (U C s)) +
  fail (Function.Commute (U A p) (U D t)) + fail (Function.Commute (U B q) (U C s)) +
  fail (Function.Commute (U B q) (U D t)) + fail (Function.Commute (U C s) (U D t))

theorem lower (p q s t : W) : 2 ≤ cost p q s t := by
  have b := pos (badB p q s t)
  have c := pos (badC p q s t)
  have a : 1 ≤ fail (Function.Involutive (U A p)) + fail (Function.Commute (U A p) (U B q)) +
      fail (Function.Commute (U A p) (U C s)) + fail (Function.Commute (U A p) (U D t)) :=
    pos fun aa ab ac ad => impossible p q s t (aa Z₁) (ab Z₂) (ac Z₃) (ad Z₂)
  unfold cost
  omega

def residual := xword ![true,true,false,false]
def read (b : Bool) (w : W) := if b then skew w residual else false

theorem collision :
    ¬ Signed.Rec (fun b => fun w : {w : W // skew w residual = false} => read b w.val) := by
  rw [Signed.Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : true ≠ false) (h true false (funext fun w => w.property))

theorem repair {Y : Type} (f : Bool → Y) : Signed.Rec f ↔ f true ≠ f false := by
  rw [Signed.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => (by decide : true ≠ false) (h _ _ e)
  intro h i j e
  cases i <;> cases j <;> first | rfl | exact (h e).elim | exact (h e.symm).elim

theorem sufficient : Signed.Rec (fun b => read b Z₁) :=
  (repair _).mpr (by decide +kernel)
end PxCost
end
