import Obelisk
import Separate
namespace Succession
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 4000000
-- No selector. The isolated triple has two possible destinations.
structure Meet where
  l : X
  r : X
  b : X
def see (s : Meet) := (s.l.1,s.r.1,s.b.1)
def left (k : Law) (s : Meet) : Meet := {s with l := k.add s.l (F s.r.1 s.b.1)}
def right (k : Law) (s : Meet) : Meet := {s with r := k.add s.r (F s.l.1 s.b.1)}
def fire (k : Law) (i : Bool) : Meet → Meet := if i then left k else right k
def cmd (s : Meet) (i : Bool) := F (if i then s.r.1 else s.l.1) s.b.1
def selected (s : Meet) (i : Bool) := if i then s.l else s.r
def Full (s : Meet) := s.l.1 ≠ 0 ∧ s.r.1 ≠ 0 ∧ s.b.1 ≠ 0
def Joint (s : Meet) := Full s ∧ F s.l.1 s.b.1 = s.r.1
def Waiting (s : Meet) (i : Bool) :=
  (selected s i).1 = 0 ∧ cmd s i ≠ 0

theorem repeatable (k : Law) (s : Meet) (i : Bool) :
    cmd (fire k i s) i = cmd s i := by cases i <;> rfl

theorem retrace (k : Law) (s : Meet) (i : Bool) :
    fire k i (fire k i (fire k i (fire k i s))) = s := by
  cases i <;> simp [fire,left,right,k.cancel]

theorem square (k : Law) (s : Meet) (i : Bool) :
    see (fire k i (fire k i s)) = see s := by
  have e : ∀ a b : V, xor (xor a b) b = a := by decide
  cases i <;> simp [fire,left,right,see,k.showAdd,e]

theorem start (k : Law) {s : Meet} {i : Bool} (h : Waiting s i) :
    Joint (fire k i s) := by
  have aux : ∀ a b : V, F a b ≠ 0 →
    xor 0 (F a b) ≠ 0 ∧ a ≠ 0 ∧ b ≠ 0 ∧
      F (xor 0 (F a b)) b = a ∧ F a b = xor 0 (F a b) := by decide
  cases i
  · obtain ⟨z,n⟩ := h
    change s.r.1 = 0 at z
    obtain ⟨u,v,w,_,e⟩ := aux s.l.1 s.b.1 n
    simp only [Joint,Full,fire,Bool.false_eq_true,ite_false,right,k.showAdd,z]
    exact ⟨⟨v,u,w⟩,e⟩
  · obtain ⟨z,n⟩ := h
    change s.l.1 = 0 at z
    obtain ⟨u,v,w,e,_⟩ := aux s.r.1 s.b.1 n
    simp only [Joint,Full,fire,ite_true,left,k.showAdd,z]
    exact ⟨⟨u,v,w⟩,e⟩

theorem fork (k : Law) {s : Meet} (h : Joint s) (i : Bool) :
    cmd s i ≠ 0 ∧ Waiting (fire k i s) i ∧ cmd (fire k i s) (!i) = 0 := by
  obtain ⟨⟨a,b,c⟩,e⟩ := h
  have f := (by decide : ∀ x y z : V, z ≠ 0 → F x z = y → F y z = x)
    s.l.1 s.r.1 s.b.1 c e
  have t : ∀ v : V, xor v v = 0 := by decide
  have u : ∀ v : V, F 0 v = 0 := by decide
  cases i <;> simp [cmd,Waiting,selected,fire,left,right,k.showAdd,e,f,t,u,a,b]

def previous (k : Law) (s : Meet) (i : Bool) :=
  fire k i (fire k i (fire k i s))
theorem predecessor (k : Law) {s : Meet} (h : Joint s) (i : Bool) :
    Waiting (previous k s i) i ∧ fire k i (previous k s i) = s := by
  have m := (fork k h i).2.1
  refine ⟨?_,retrace k s i⟩
  have e := square k (fire k i s) i
  have e1 := congrArg Prod.fst e
  have e2 := congrArg (fun t => t.2.1) e
  have e3 := congrArg (fun t => t.2.2) e
  change (previous k s i).l.1 = (fire k i s).l.1 at e1
  change (previous k s i).r.1 = (fire k i s).r.1 at e2
  change (previous k s i).b.1 = (fire k i s).b.1 at e3
  unfold Waiting selected cmd at *
  cases i <;> simp only [Bool.false_eq_true,ite_false,ite_true,e1,e2,e3] at * <;> exact m

-- The former source to retire is the opposite of the last filled address.
-- Even a complete microscopic snapshot has two legal incoming histories.
theorem direction (k : Law) (s : Meet) {Y : Type} (obs : Meet → Y) :
    let read := fun i => obs (fire k i (previous k s i))
    ¬ Reads read Bool.not ∧ Reads (fun i => (read i,i)) Bool.not ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun i => (read i,tag i)) Bool.not →
      tag true ≠ tag false := by
  intro read
  have e : read true = read false := by simp only [read,previous,retrace]
  have n : (!true) ≠ (!false) := by decide
  refine ⟨fun h => n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j a;exact congrArg Bool.not (congrArg Prod.snd a)
  · intro Z tag h eq
    exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext e eq))
