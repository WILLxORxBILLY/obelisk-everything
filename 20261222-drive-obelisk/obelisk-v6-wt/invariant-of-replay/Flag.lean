import Span

/-! A persistent distinction inside an observably irreversible system.
The neutral readout is false. X flips one coordinate. Z sets a flag. -/
namespace ChangeQuestion.Flag
open Return Triangle Cut Record
set_option autoImplicit false
def X := false
def Z := true
def origin := (false,false)
def system : Machine Bool (Bool × Bool) where
  step q s := if q then (s.1,true) else (!s.1,s.2)
  answer q s := if q then s.2 else s.1

def select (q : Bool) := !q

theorem state (u : List Bool) : (go system origin u).1 = parity select u := by
  have aux (p : Bool × Bool) (v : List Bool) :
      (go system p v).1 = xor p.1 (parity select v) := by
    induction v generalizing p with
    | nil => simp [go,parity]
    | cons q v ih =>
      rw [go,ih,parity]
      cases q <;> cases a : p.1 <;> cases b : parity select v <;> simp [system,select,a]
  simpa [origin] using aux origin u

theorem observed (p t : Bool × Bool) (e : Same system p t) : p = t := by
  have a : diff system p Z Z = diff system t Z Z := e [Z,Z] [] Z Z [] rfl
  have b : diff system p X Z = diff system t X Z := e [X,Z] [] X Z [] rfl
  revert a b
  rcases p with ⟨i,j⟩
  rcases t with ⟨k,l⟩
  cases i <;> cases j <;> cases k <;> cases l <;> decide

theorem lost (v : List Bool) : ¬ Same system (go system origin (Z::v)) origin := by
  have flag (u : List Bool) (p : Bool × Bool) (hit : p.2 = true) :
      (go system p u).2 = true := by
    induction u generalizing p with
    | nil => exact hit
    | cons q u ih =>
      apply ih
      cases q
      · exact hit
      · rfl
  intro e
  have h := flag v (system.step Z origin) rfl
  exact Bool.noConfusion (h.symm.trans (congrArg Prod.snd (observed _ _ e)))

theorem readable_iff (f : Bool → Bool) : readable system origin f ↔ f Z = false := by
  constructor
  · intro h
    have a := h [Z] [Z,Z] (same_refl _ _)
    simpa [parity] using a
  · intro e u v h
    have a := congrArg Prod.fst (observed _ _ h)
    rw [state,state] at a
    cases g : f X with
    | true =>
      have eq : f = select := by funext i; cases i; exact g; exact e
      rwa [eq]
    | false =>
      have none (w : List Bool) : parity f w = false := by
        induction w with
        | nil => rfl
        | cons q w ih =>
          rw [parity,ih,Bool.xor_false]
          cases q; exact g; exact e
      rw [none,none]

theorem surviving (u v : List Bool) :
    Linked system origin u v ↔ (go system origin u).1 = (go system origin v).1 := by
  rw [linked_iff,state,state]
  constructor
  · intro h
    exact h select ((readable_iff select).mpr rfl)
  · intro h f ok
    have e := (readable_iff f).mp ok
    have factor (w : List Bool) : parity f w = (parity select w && f X) := by
      induction w with
      | nil => rfl
      | cons q w ih =>
        rw [parity,parity,ih]
        unfold X at *
        unfold Z at e
        cases q <;> cases g : f false <;> cases b : parity select w <;> simp [select,e]
    rw [factor,factor,h]

end ChangeQuestion.Flag
#print axioms ChangeQuestion.Flag.state
#print axioms ChangeQuestion.Flag.observed
#print axioms ChangeQuestion.Flag.lost
#print axioms ChangeQuestion.Flag.readable_iff
#print axioms ChangeQuestion.Flag.surviving
