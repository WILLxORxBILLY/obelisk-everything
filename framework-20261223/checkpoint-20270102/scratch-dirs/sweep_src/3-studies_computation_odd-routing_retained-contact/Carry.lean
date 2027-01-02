import Relay
/-! First put the low bit on the second right site, with two active
values. The retained participant then retires the old right source and
participates in every contact of the second bit reading. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}
def seedB (m : Device X) := send m (send m (send m m.start 2) 2) 2
def tag (m : Device X) (v : V) := send m m.start v
def saved (m : Device X) (v : V) := send m (tag m 3) (if lowBit v then 2 else 0)
def high (v : V) := decide (v.val ≥ 2)
def source (m : Device X) (x s f : X) := board x (seedB m) s f (tag m 3)
def first : Word := circuit ++ retire.map turn
def second : Word := circuit.map turn
def held (m : Device X) (x s f : X) := board x m.start s f (saved m (m.showV x))
def output (m : Device X) (v : V) :=
  tag m (if high v then m.showV (saved m v) else 0)
theorem tagV (m : Device X) (v : V) : m.showV (tag m v) = v := by
  unfold tag
  rw [sent,m.blank]; revert v; decide
theorem seedV (m : Device X) : m.showV (seedB m) = 2 := by
  unfold seedB
  rw [sent,sent,sent,m.blank]; rfl
theorem savedV (m : Device X) (v : V) : m.showV (saved m v) = if lowBit v then 1 else 3 := by
  unfold saved
  rw [sent,tagV]; revert v; decide
theorem live (m : Device X) (v : V) : m.showV (saved m v) ≠ 0 := by
  rw [savedV]; revert v; decide

theorem pair (m : Device X) (h : Four m.step) (x s f : X) (b : m.showV f = 0) :
    execute m (source m x s f) circuit = board x (seedB m) s f (saved m (m.showV x)) := by
  have e : m.showV (seedB m) ≠ 0 := by rw [seedV]; decide
  have u := fiveClean m h (prepare x (seedB m) s f) (tag m 3) e b
  have q : ∀ v : V, flag (sense v 2) = lowBit v := by decide
  change execute m (source m x s f) circuit =
    board x (seedB m) s f (send m (tag m 3)
      (if flag (sense (m.showV x) (m.showV (seedB m))) then m.showV (seedB m) else 0)) at u
  rw [seedV,q] at u
  exact u

theorem retain (m : Device X) (h : Four m.step) (x s f : X) (b : m.showV f = 0)
    (t : m.showV s = 2) : execute m (source m x s f) first = held m x s f := by
  have app (u : Board X) (p q : Word) : execute m u (p ++ q) =
      execute m (execute m u p) q := List.foldl_append
  rw [first,app,pair m h x s f b,flipRun,exchange]
  let a := saved m (m.showV x)
  have k : execute m (board x a s f (seedB m)) retire =
      board x a s f (send m (seedB m) (m.showV s)) :=
    pass m h (prepare x a s f) (seedB m) 2 (by decide) (by decide) (live m _) b
  rw [k,exchange,t]
  have reset : send m (seedB m) 2 = m.start := sendFour m h 2 m.start
  rw [reset]
  rfl

theorem readNext (m : Device X) (h : Four m.step) (x s f : X) (b : m.showV f = 0) :
    execute m (held m x s f) second =
      board x (output m (m.showV x)) s f (saved m (m.showV x)) := by
  rw [held,second,flipRun,exchange]
  let a := saved m (m.showV x)
  have u := fiveClean m h (prepare x a s f) m.start (live m _) b
  change execute m (board x a s f m.start) circuit =
    board x a s f (send m m.start
      (if flag (sense (m.showV x) (m.showV a)) then m.showV a else 0)) at u
  have q : flag (sense (m.showV x) (m.showV a)) = high (m.showV x) := by
    unfold a
    rw [savedV]
    exact (show ∀ v : V, flag (sense v (if lowBit v then 1 else 3)) = high v by decide) _
  rw [u,exchange,q]
  rfl

theorem decodePair (m : Device X) (v : V) :
    decide (m.showV (saved m v) = 1) = lowBit v ∧
    flag (m.showV (output m v)) = high v := by
  unfold output
  rw [tagV,savedV]
  revert v; decide

theorem allWires : legal (first ++ second) ∧ (first ++ second).length = 63 ∧
    second.all (fun w => w.r == none && w.d != none) = true := by
  exact ⟨rfl,rfl,rfl⟩
theorem returns (m : Device X) (h : Four m.step) (x s f : X) (b : m.showV f = 0) :
    execute m (board x (output m (m.showV x)) s f (saved m (m.showV x)))
      (Participation.reverse second) = held m x s f := by
  rw [← readNext m h x s f b]
  exact clean m h _ _
end Retained
