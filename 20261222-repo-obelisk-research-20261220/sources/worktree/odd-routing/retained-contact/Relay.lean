import Five
/-! The two right sites are 1 and none. The other three are on the left.
Changing the names of the two right sites does not move any state.
A five-contact relay uses a visibly empty flag, never a copy of its partner. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
abbrev I := Option V
abbrev Board (X : Type) := I → X
abbrev Word := List (Wire I)
variable {X : Type}
def side : I → Bool
  | none => true
  | some i => decide (i = 1)
def mixed (w : Wire I) : Bool := !side w.l && side w.r
def legal (p : Word) := p.all mixed = true
def swap : I → I
  | none => some 1
  | some i => if i = 1 then none else some i
theorem twice : ∀ i, swap (swap i) = i := by
  intro i; cases i with
  | none => rfl
  | some j => revert j; decide
def turn (w : Wire I) : Wire I :=
  ⟨swap w.l,swap w.r,swap w.d,
    fun e => w.dl (by simpa only [twice] using congrArg swap e),
    fun e => w.dr (by simpa only [twice] using congrArg swap e)⟩
theorem flipRun (m : Device X) (p : Word) (b : Board X) :
    execute m b (p.map turn) = execute m (b ∘ swap) p ∘ swap := by
  have eq (i j : I) : i = swap j ↔ swap i = j := by
    constructor <;> intro e <;> simpa only [twice] using congrArg swap e
  induction p generalizing b with
  | nil => funext i; exact (congrArg b (twice i)).symm
  | cons w p ih =>
    have step : gate m b (turn w) ∘ swap = gate m (b ∘ swap) w := by
      funext i
      simp only [Function.comp_apply,gate,turn,eq (swap i),twice]
    rw [List.map_cons]
    change execute m (gate m b (turn w)) (p.map turn) =
      execute m (gate m (b ∘ swap) w) p ∘ swap
    rw [ih,step]

def board (v a s f o : X) := Participation.pack (prepare v a s f) o
theorem exchange (v a s f o : X) :
    board v a s f o ∘ swap = board v o s f a := by
  funext i
  cases i with
  | none => rfl
  | some j =>
    have k : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by revert j; decide
    rcases k with rfl|rfl|rfl|rfl <;> rfl

def via (j : V) (h : j ≠ 3) (_k : j ≠ 1) : Wire I :=
  ⟨some j,some 1,some 3,fun e => h (Option.some.inj e).symm,by decide⟩
def relayWith (w : Wire I) : Word := [w,exportWire,w,w,w]
def relay := relayWith (via 0 (by decide) (by decide))
def retire := relayWith (via 2 (by decide) (by decide))

theorem viaStep (m : Device X) (z : V → X) (o : X) (j : V) (h : j ≠ 3) (k : j ≠ 1) :
    gate m (Participation.pack z o) (via j h k) = Participation.pack (fun i =>
      if i = 3 then send m (z 3) (F (m.showV (z j)) (m.showV (z 1))) else z i) o := by
  funext i
  cases i with
  | none => rfl
  | some i => by_cases e : i = 3 <;> simp [gate,via,Participation.pack,e]

theorem pass (m : Device X) (p : Four m.step) (z : V → X) (o : X) (j : V)
    (h : j ≠ 3) (k : j ≠ 1) (a : m.showV (z 1) ≠ 0) (f : m.showV (z 3) = 0) :
    execute m (Participation.pack z o) (relayWith (via j h k)) =
      Participation.pack z (send m o (m.showV (z j))) := by
  let w := via j h k
  let b := Participation.pack z o
  let d := send m o (m.showV (z j))
  have key : gate m (gate m b w) exportWire = gate m (Participation.pack z d) w := by
    unfold b w d
    rw [viaStep,viaStep]
    funext i
    cases i with
    | some i => rfl
    | none =>
      change send m o (F (m.showV (send m (z 3) (F (m.showV (z j)) (m.showV (z 1))))) (m.showV (z 1))) = _
      rw [sent,f]
      change send m o (F (0 ^^^ F (m.showV (z j)) (m.showV (z 1))) (m.showV (z 1))) =
        send m o (m.showV (z j))
      rw [(show ∀ u v : V, v ≠ 0 → F (0 ^^^ F u v) v = u by decide) _ _ a]
  change gate m (gate m (gate m (gate m (gate m b w) exportWire) w) w) w = _
  rw [key]
  exact gateFour m p w _
end Retained
