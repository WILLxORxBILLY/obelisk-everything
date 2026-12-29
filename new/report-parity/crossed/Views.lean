import Loops

/-! Minimal future classes and an exact crossing test for views of
the target and its accumulated comparison parity. -/
namespace Encounter.Frame
open Future
set_option autoImplicit false
variable {V O : Type} (F : Encounter.Frame V)

def Answer (v : V × Bool → O) (x : V) (w : List V) := v (run F.logStep w (x,false))
def Respects (v : V × Bool → O) (x : V) :=
  ∀ h a y t, F.Answer v x (h ++ (left a y ++ t)) =
    F.Answer v x (h ++ (F.right a y ++ t))

def Active (x : V) := ∃ y, F.B x y = true

theorem forced (x y : V) (h : F.B x y = true) (v : V × Bool → O) (ok : F.Respects v x)
    (w : List V) : v (run F.logStep w (x,true)) = v (run F.logStep w (x,false)) := by
  have q := ok [] x y ((F.right x y).reverse ++ w)
  have act := (F.sym y x).trans h
  have e : run F.logStep (F.loop x y) (x,false) = (x,true) := by
    rw [F.split,F.loop_log,h,act,F.closes]; rfl
  unfold Answer at q
  rw [List.nil_append,List.nil_append,← List.append_assoc,← List.append_assoc,
    run_append,run_append _ (F.right _ _ ++ _),run_append _ (F.right _ _),
    F.undo] at q
  exact (congrArg (fun s => v (run F.logStep w s)) e.symm).trans q

/-- Exact even for a fixed start. The quotient consists of attainable
endpoints. Unreachable states play no part in the condition. -/
theorem factors (x : V) (v : V × Bool → O) :
    F.Respects v x ↔ ∀ w, F.Answer v x w = v (run F.T w x,false) := by
  constructor
  · intro ok w
    unfold Answer
    rw [F.split,Bool.false_xor]
    cases e : F.parity x w with
    | false => rfl
    | true =>
      have active : F.Active x := by
        apply Classical.byContradiction
        intro none
        have hold (u : List V) : run F.logStep u (x,false) = (x,false) := by
          induction u with
          | nil => rfl
          | cons a u ih =>
            have n : F.B x a = false := Bool.eq_false_iff.mpr (fun p => none ⟨a,p⟩)
            change run F.logStep u (F.logStep a (x,false)) = _
            rw [F.silent _ _ n,ih]
        unfold parity at e
        rw [hold] at e
        contradiction
      obtain ⟨y,b⟩ := active
      have q := F.forced x y b v ok w
      rw [F.split,F.split,e] at q
      exact q.symm
  · intro r h a y t
    rw [r,r,run_append,run_append _ h (F.right a y ++ t),F.profile]

theorem every_start (v : V × Bool → O) :
    (∀ x, F.Respects v x) ↔ ∀ x, F.Active x → v (x,true) = v (x,false) := by
  constructor
  · rintro h x ⟨y,b⟩
    exact F.forced x y b v (h x) []
  · intro h x
    apply (F.factors x v).mpr
    intro w
    have passive (z : V) (a : V) (inactive : ¬ F.Active (F.T a z)) :
        F.T a z = z ∧ ¬ F.Active z := by
      have e : F.B (F.T a z) a = false :=
        Bool.eq_false_iff.mpr (fun q => inactive ⟨a,q⟩)
      rw [F.linear,F.self,Bool.and_false,Bool.xor_false] at e
      rw [F.fixed _ _ e] at inactive ⊢
      exact ⟨rfl,inactive⟩
    have quiet (u : List V) (z : V) (inactive : ¬ F.Active (run F.T u z)) :
        F.parity z u = false ∧ ¬ F.Active z := by
      induction u generalizing z with
      | nil => exact ⟨rfl,inactive⟩
      | cons a u ih =>
        obtain ⟨p,n⟩ := ih (F.T a z) inactive
        obtain ⟨_,m⟩ := passive z a n
        refine ⟨?_,m⟩
        have e : F.B z a = false := Bool.eq_false_iff.mpr (fun q => m ⟨a,q⟩)
        change (run F.logStep u (F.T a z,false ^^ F.B z a)).2 = false
        rw [e]; exact p
    unfold Answer
    rw [F.split,Bool.false_xor]
    by_cases act : F.Active (run F.T w x)
    · cases F.parity x w
      · rfl
      · exact h _ act
    · rw [(quiet w x act).1]

theorem classes (x y : V) (p q : Bool) :
    Same F.logStep Prod.snd (x,p) (y,q) ↔
      p = q ∧ ∀ a, F.B x a = F.B y a := by
  constructor
  · intro ok
    have e : p = q := ok []
    subst q
    refine ⟨rfl,fun a => ?_⟩
    have f : (p ^^ F.B x a) = (p ^^ F.B y a) := ok [a]
    exact (show ∀ u v w : Bool, (u ^^ v) = (u ^^ w) → v = w by decide) _ _ _ f
  · rintro ⟨rfl,h⟩ w
    induction w generalizing p x y with
    | nil => rfl
    | cons a w ih =>
      change (run F.logStep w (F.T a x,p ^^ F.B x a)).2 =
        (run F.logStep w (F.T a y,p ^^ F.B y a)).2
      rw [h a]
      exact ih _ _ _ (fun b => by rw [F.linear,F.linear,h,h])

#print axioms forced
#print axioms factors
#print axioms every_start
#print axioms classes
end Encounter.Frame
