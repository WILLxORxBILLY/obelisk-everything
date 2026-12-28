import Bound
/-! Same four-register circuit for either requested bit or the parity.
Signal, scratch and output on one field, a selected active partner on
the other. The scratch can start at any full state. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}
def sense (v a : V) : V := v ^^^ F v a
def wireS : Wire V := ⟨0,1,2,by decide,by decide⟩
def wireT : Wire V := ⟨2,1,3,by decide,by decide⟩
def wireU : Wire V := ⟨0,1,3,by decide,by decide⟩
def taps : List (Wire V) := [wireT,wireS,wireT,wireU,wireS,wireS,wireS]
def visible (m : Device X) (z : V → X) (i : V) := m.showV (z i)

theorem fixed (m : Device X) (h : Four m.step) (z : V → X) :
    ∀ i, i ≠ 3 → execute m z taps i = z i := by
  have u : ∀ i : V, i ≠ 3 → i = 0 ∨ i = 1 ∨ i = 2 := by decide
  intro i hi
  rcases u i hi with rfl|rfl|rfl <;>
    simp [execute,taps,gate,wireT,wireS,wireU,sendFour m h]

theorem projectGate (m : Device X) (z : V → X) (g : Wire V) :
    visible m (gate m z g) = gate flat (visible m z) g := by
  funext i
  unfold gate visible
  by_cases e : i = g.d
  · simp only [e,ite_true,sent]
    exact (sent flat (m.showV (z g.d)) (F (m.showV (z g.l)) (m.showV (z g.r)))).symm
  · simp [e]

theorem projectWord (m : Device X) (z : V → X) (w : List (Wire V)) :
    visible m (execute m z w) = execute flat (visible m z) w := by
  induction w generalizing z with
  | nil => rfl
  | cons g w ih =>
    exact (ih (gate m z g)).trans (congrArg (fun t => execute flat t w) (projectGate m z g))

def prepare {Z : Type} (x a s d : Z) (i : V) : Z :=
  if i = 0 then x else if i = 1 then a else if i = 2 then s else d

theorem reads (m : Device X) (z : V → X) (e : m.showV (z 1) ≠ 0) :
    m.showV (execute m z taps 3) =
      m.showV (z 3) ^^^ sense (m.showV (z 0)) (m.showV (z 1)) := by
  have t : ∀ x a s d : V, a ≠ 0 →
      execute flat (prepare x a s d) taps 3 = d ^^^ sense x a := by
    set_option maxHeartbeats 12000000 in decide +kernel
  have f : prepare (visible m z 0) (visible m z 1) (visible m z 2) (visible m z 3) =
      visible m z := by
    funext i
    have u : ∀ j : V, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
    rcases u i with rfl|rfl|rfl|rfl <;> rfl
  have k := t (visible m z 0) (visible m z 1) (visible m z 2) (visible m z 3) e
  rw [f] at k
  exact (congrFun (projectWord m z taps) 3).trans k

def label (x y : Bool) : V := if x then (if y then 3 else 1) else if y then 2 else 0
def noisy (x y : Bool) (r : V) : V :=
  label x y ^^^ (if r = 2 then 1 else if r = 3 then 2 else 0)
def emit (m : Device X) (x y : Bool) (r : V) := send m m.start (noisy x y r)
def readBit (m : Device X) (x y : Bool) (r : V) (a s : X) :=
  flag (m.showV (execute m (prepare (emit m x y r) a s m.start) taps 3))

theorem physically (m : Device X) (x y : Bool) (r : V) (a s : X) (e : m.showV a ≠ 0) :
    readBit m x y r a s = flag (sense (noisy x y r) (m.showV a)) := by
  unfold readBit
  rw [reads m _ e]
  change flag (m.showV m.start ^^^ sense (m.showV (send m m.start _)) (m.showV a)) = _
  rw [sent,m.blank]
  have z : ∀ u : V, 0 ^^^ u = u := by decide
  rw [z,z]

def correct (x y : Bool) (a : V) (t : Bool) (r : V) := hit (flag (sense (noisy x y r) a)) t
def score4 (f : V → Nat) := f 0 + f 1 + f 2 + f 3
theorem scores : ∀ x y : Bool, score4 (correct x y 2 x) = 3 ∧
    score4 (correct x y 1 y) = 3 ∧ score4 (correct x y 3 (x ^^ y)) = 2 := by decide +kernel

theorem attained (m : Device X) (x y : Bool) (a b s : X) (ha : m.showV a = 2)
    (hb : m.showV b = 1) :
    score4 (fun r => hit (readBit m x y r a s) x) = 3 ∧
    score4 (fun r => hit (readBit m x y r b s) y) = 3 := by
  have l := fun r => physically m x y r a s (by rw [ha];decide)
  have t := fun r => physically m x y r b s (by rw [hb];decide)
  simp only [l,t,ha,hb]
  exact ⟨(scores x y).1,(scores x y).2.1⟩

def matchRow (i : Fin 8) : Fin 8 := if i = 0 then 3 else if i = 1 then 6 else if i = 2 then 4 else if i = 3 then 0 else if i = 4 then 2 else if i = 5 then 7 else if i = 6 then 1 else 5
def sample (p : Bool) (i : Fin 8) : V :=
  let x := decide (i.val ≥ 4)
  noisy x (x ^^ p) ⟨i.val%4,by omega⟩
theorem indistinguishable : ∀ i, matchRow (matchRow i) = i ∧
    sample false i = sample true (matchRow i) := by decide +kernel
theorem blindAll (m : Device X) {Z : Type} (observer : X → Z) (i : Fin 8) :
    observer (send m m.start (sample false i)) =
    observer (send m m.start (sample true (matchRow i))) := by rw [(indistinguishable i).2]
end Participation
