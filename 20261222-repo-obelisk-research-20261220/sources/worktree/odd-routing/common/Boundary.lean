import Forced
/-! Prepared sources on opposite fields and a separate destination.
The input is the chosen chronological list of active contacts.
Each source keeps its entire state. No sequence is inferred here. -/
namespace Shared
open ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X Y : Type}
def left (a : L) : L := a+1
def right (a : L) : L := a+2
def send (m : Device X) (x : X) (v : V) : X :=
  if v = 0 then x else m.step x ⟨v.val-1,by omega⟩
abbrev Bank (X : Type) := (L → X) × (L → X)
def pulse (m : Device X) (z : X × Bank X) (a : L) : X × Bank X :=
  (send m z.1 (F (m.showV (z.2.1 (left a))) (m.showV (z.2.2 (right a)))),z.2)
def init (m : Device X) : Bank X := (m.step m.start,m.step m.start)
theorem fire (m : Device X) (x : X) (a : L) :
    pulse m (x,init m) a = (m.step x a,init m) := by
  have v (l : L) : m.showV (m.step m.start l) = key l := by
    rw [m.cover,m.blank]; revert l; decide
  have k : ∀ i, left i ≠ right i ∧ F (key (left i)) (key (right i)) = key i := by decide
  change (send m x (F (m.showV (m.step m.start (left a))) (m.showV (m.step m.start (right a)))),init m) = _
  rw [v,v,(k a).2]
  have eq : ∀ i, send m x (key i) = m.step x i := by
    intro i
    have d : i = 0 ∨ i = 1 ∨ i = 2 := by revert i; decide
    rcases d with rfl|rfl|rfl <;> rfl
  rw [eq]
theorem pulseFour (m : Device X) (h : Four m.step) : Four (pulse m) := by
  intro z a
  let v := F (m.showV (z.2.1 (left a))) (m.showV (z.2.2 (right a)))
  have f (i : V) : send m (send m (send m (send m z.1 i) i) i) i = z.1 := by
    by_cases e : i = 0
    · simp [send,e]
    · simp only [send,e]; exact h _ _
  exact Prod.ext (f v) rfl

def board (m : Device X) (w : W) (x : X) := run (pulse m) (x,init m) w
theorem returned (m : Device X) (w : W) (x : X) :
    board m w x = (op m w x,init m) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    change run (pulse m) (pulse m (x,init m) a) w = _
    rw [fire]; exact ih _
theorem boardAll (t : W → Y) :
    (∀ (Z : Type) (m : Device Z), Strong m → Decode (board m) t) ↔ Decode vis t := by
  rw [← complete]
  constructor <;> intro h Z m s <;> apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  · intro u v e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h Z m s)
    funext x
    rw [returned,returned,e]
  · intro u v e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h Z m s)
    funext x
    have eq := congrFun e x
    rw [returned,returned] at eq
    exact congrArg (fun p : Z × Bank Z => p.1) eq

/-- Policy and implementation can change arbitrarily subject to visible output.
Necessity only needs the two full-board records in the comparison class. -/
theorem anyRecords (adm : (Z : Type) → (W → Z) → Prop)
    (visible : ∀ Z r, adm Z r → Decode r vis)
    (first : adm _ (board Q)) (second : adm _ (board alt)) (t : W → Y) :
    (∀ Z r, adm Z r → Decode r t) ↔ Decode vis t := by
  constructor
  · intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u w e
    obtain ⟨v,a,b⟩ := independent w (read Q u) ((project Q u).trans e)
    have q : board Q v = board Q u := by
      funext x
      rw [returned,returned,show op Q v x = op Q u x by apply faithful; rw [opQ,opQ,b]]
    have r : board alt v = board alt w := by
      funext x; rw [returned,returned,a]
    exact ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ _ first) v u q).symm.trans
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ _ second) v w r)
  · intro d Z r h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp d u v
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (visible Z r h) u v e)
end Shared
