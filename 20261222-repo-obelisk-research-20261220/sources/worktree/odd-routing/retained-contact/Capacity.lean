import Carry
/-! All legal words on these two fields. A read is a change in an
ordinary output, with no direct observation of the protected signal.
An arbitrary initial offset is allowed for the destination. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}
def asleep (m : Device X) (z : Board X) := ∀ i, side i = true → m.showV (z i) = 0
theorem stationary (m : Device X) (z : Board X) (w : Wire I) (a : m.showV (z w.r) = 0) :
    gate m z w = z := by
  have t : ∀ v : V, F v 0 = 0 := by decide
  funext i
  simp [gate,a,t,send]
theorem frozen (m : Device X) (z : Board X) (w : Word) (g : legal w) (a : asleep m z) :
    execute m z w = z := by
  induction w with
  | nil => rfl
  | cons u w ih =>
    simp only [legal,List.all_cons,Bool.and_eq_true] at g
    change execute m (gate m z u) w = z
    rw [stationary m z u (a u.r ((Bool.and_eq_true _ _).mp g.1).2)]
    exact ih g.2
theorem staysLive (m : Device X) (z : Board X) (w : Word) (g : legal w) (a : ¬ asleep m z) :
    ¬ asleep m (execute m z w) := by
  induction w generalizing z with
  | nil => exact a
  | cons u w ih =>
    simp only [legal,List.all_cons,Bool.and_eq_true] at g
    apply ih _ g.2
    intro e
    have f := e u.r ((Bool.and_eq_true _ _).mp g.1).2
    simp only [gate,Ne.symm u.dr,ite_false] at f
    rw [stationary m z u f] at e
    exact a e

theorem necessary (m : Device X) (x s f a : X) (w : Wire I) (g : mixed w = true)
    (change : gate m (board x m.start s f a) w ≠ board x m.start s f a) :
    w.r = none := by
  have e : side w.r = true := (Bool.and_eq_true _ _ |>.mp g).2
  have d (i : I) : side i = true → i = none ∨ i = some 1 := by
    cases i with
    | none => simp
    | some j => revert j; decide
  rcases d _ e with h|h
  · exact h
  · exact False.elim (change (stationary m _ w (by rw [h]; exact m.blank)))

def dirty : Word := exportWire :: relay
theorem dirtyLaw (m : Device X) (h : Four m.step) (x a s f o : X)
    (l : m.showV a ≠ 0) :
    ∃ d, execute m (board x a s f o) dirty = board x a s f d ∧
      m.showV d = m.showV o ^^^ m.showV x := by
  let w := via 0 (by decide) (by decide)
  let f' := send m f (F (m.showV x) (m.showV a))
  let o' := send m o (F (m.showV f) (m.showV a))
  let d := send m o' (F (m.showV f') (m.showV a))
  refine ⟨d,?_,?_⟩
  · have step (u r : X) : gate m (board x a s u r) exportWire =
        board x a s u (send m r (F (m.showV u) (m.showV a))) := by
      funext i; cases i <;> rfl
    have tmp (r : X) : gate m (board x a s f r) w = board x a s f' r := by
      funext i
      cases i with
      | none => rfl
      | some j =>
        have t : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by revert j; decide
        rcases t with rfl|rfl|rfl|rfl <;> rfl
    change gate m (gate m (gate m (gate m (gate m (gate m (board x a s f o) exportWire)
      w) exportWire) w) w) w = _
    rw [step,tmp,step,← tmp]
    exact gateFour m h _ _
  · unfold d o' f'
    rw [sent,sent,sent]
    exact (show ∀ u v b t : V, t ≠ 0 →
      (u ^^^ F b t) ^^^ F (b ^^^ F v t) t = u ^^^ v by decide) _ _ _ _ l

def transmit := dirty.map turn
theorem wireCheck : legal transmit ∧ transmit.length = 6 ∧
    transmit.all (fun w => w.r == none && w.d != none) = true := ⟨rfl,rfl,rfl⟩

theorem transmitAll (m : Device X) (h : Four m.step) (x a s f o : X)
    (l : m.showV a ≠ 0) :
    ∃ d, execute m (board x o s f a) transmit = board x d s f a ∧
      m.showV d = m.showV o ^^^ m.showV x := by
  obtain ⟨d,k,t⟩ := dirtyLaw m h x a s f o l
  rw [transmit,flipRun,exchange,k,exchange]
  exact ⟨d,rfl,t⟩

theorem onlyActive (m : Device X) (z : Board X) (w : Word) (g : legal w)
    (l : ¬ asleep m z) (x s f a : X) (e : execute m z w = board x m.start s f a) :
    m.showV a ≠ 0 := by
  have k := staysLive m z w g l
  rw [e] at k
  intro q
  apply k
  intro i b
  cases i with
  | none => exact q
  | some j =>
    simp [side] at b
    subst j; exact m.blank

theorem forcedCapacity (m : Device X) (h : Four m.step) (z : Board X) (w : Word)
    (g : legal w) (l : ¬ asleep m z) (x s f a : X)
    (e : execute m z w = board x m.start s f a) :
    ∃ d, execute m (execute m z w) transmit = board x d s f a ∧ m.showV d = m.showV x := by
  obtain ⟨d,k,t⟩ := transmitAll m h x a s f m.start (onlyActive m z w g l x s f a e)
  rw [e]
  rw [m.blank,(show ∀ v : V, (0 ^^^ v) = v by decide)] at t
  exact ⟨d,k,t⟩
end Retained
