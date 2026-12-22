import Recur
set_option autoImplicit false
namespace Otherness.Lift
open Otherness.Recur Otherness.Mask Third
variable {X : Type} {B : X → X → Bool} {a : X}
def row (B : X → X → Bool) (a : X) (w : List (Rem B a)) (p : X) :=
  w.foldr (fun x s => B x.val p ^^ s) false
abbrev Loop (B : X → X → Bool) (a : X) :=
  {w : List (Rem B a) // ∀ p : Rem B a, row B a w p.val = false}

theorem additive (w : List (Rem B a)) {p q z : X} (s : Third.sum B p q z)
    (T : Table B) : row B a w z = (row B a w p ^^ row B a w q) := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    change (B x.val z ^^ row B a w z) =
      ((B x.val p ^^ row B a w p) ^^ (B x.val q ^^ row B a w q))
    rw [ih,T.sym x.val z,s,T.sym p x.val,T.sym q x.val]
    cases B x.val p <;> cases B x.val q <;> cases row B a w p <;> cases row B a w q <;> rfl

theorem silent (T : Table B) (C : closed B) (w : Loop B a)
    {p : X} (k : B a p = false) : row B a w.val p = false := by
  by_cases g : Gap B a p
  · exact w.property ⟨p,g⟩
  have f (l : List (Rem B a)) : row B a l p = false := by
    induction l with
    | nil => rfl
    | cons x l ih =>
      have n : B x.val p ≠ true := fun h => g (internal T C x.property k h)
      change (B x.val p ^^ row B a l p) = false
      simp [ih,n]
  exact f w.val

theorem lift (T : Table B) (C : closed B) (w : Loop B a) {p : X}
    (ap : B a p = true) (q : X) :
    row B a w.val q = (row B a w.val p && B a q) := by
  have link (i j : X) (u : B a i = true) (v : B a j = true) (e : B i j = true) :
      row B a w.val i = row B a w.val j := by
    obtain ⟨z,h⟩ := C _ _ e
    have az : B a z = false := by rw [T.sym,h,T.sym i a,T.sym j a,u,v]; rfl
    have k := (additive w.val h T).symm.trans (silent T C w az)
    cases l : row B a w.val i <;> cases r : row B a w.val j <;> simp_all
  cases aq : B a q with
  | false => simp [silent T C w aq]
  | true =>
    rw [Bool.and_true]
    symm
    cases e : B p q with
    | true => exact link p q ap aq e
    | false =>
      obtain ⟨z,h⟩ := C a p ap
      have az : B a z = true := by rw [T.sym,h,T.diag,T.sym p a,ap]; rfl
      have pz : B p z = true := by rw [T.sym,h,ap,T.diag]; rfl
      have zq : B z q = true := by rw [h,aq,e]; rfl
      exact (link p z ap az pz).trans (link z q az aq zq)

theorem probe (T : Table B) (C : closed B) {p : X} (ap : B a p = true) :
    Rec (fun w : Loop B a => row B a w.val p) (fun w => row B a w.val) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro w v e
  funext q
  rw [lift T C w ap q,lift T C v ap q,e]

theorem exactProbe (T : Table B) (C : closed B)
    (visible : ∃ w : Loop B a, ∃ q, row B a w.val q = true) (p : X) :
    Rec (fun w : Loop B a => row B a w.val p) (fun w => row B a w.val) ↔ B a p = true := by
  refine ⟨?_,fun k => probe T C k⟩
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  cases k : B a p with
  | true => rfl
  | false =>
    obtain ⟨w,q,l⟩ := visible
    let z : Loop B a := ⟨[],fun _ => rfl⟩
    have e := congrFun (h w z (silent T C w k)) q
    exact (Bool.false_ne_true (e.symm.trans l)).elim
end Otherness.Lift
