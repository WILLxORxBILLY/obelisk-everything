import Probe
import ClosedLoop

namespace Steering
open EncounterOrigin BoundaryFoundation
open ObeliskV6.Bridges.QuaternionClass (mul)
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 24000
abbrev cycleA : W := [false,true,false,true,false,true,false,true]
abbrev cycleB : W := [true,false,true,false,true,false,true,false]
def tour (w : W) :=
  code w=0 ∧ ((List.range 8).map (fun i => code (w.take i))).Nodup

theorem sweep : ∀ a b c d e f g h : Bool, let w := [a,b,c,d,e,f,g,h]
    tour w ↔ w=cycleA ∨ w=cycleB := by
  unfold tour
  decide +kernel

theorem alternating (w : W) (l : w.length=8) :
    tour w ↔ w=cycleA ∨ w=cycleB := by
  match w with
  | [a,b,c,d,e,f,g,h] => exact sweep a b c d e f g h
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | [_,_,_,_,_] | [_,_,_,_,_,_] |
    [_,_,_,_,_,_,_] | _::_::_::_::_::_::_::_::_::_ => simp at l

def Blind (w : W) := ∀ i j : Fin 8, code (w.take j.val) = mul (code (w.take i.val)) 4 →
    w[i.val]?=w[j.val]?
theorem signBlind (w : W) (l : w.length=8) (t : tour w) : Blind w := by
  rcases (alternating w l).mp t with rfl|rfl <;> unfold Blind <;> decide +kernel

theorem sameContacts (d : Seed) :
    SelfRoute.pair d.p.val.1 d.p.val.2 .A=d.p.val ∧
    SelfRoute.pair d.p.val.1 d.p.val.2 .C=(second d).val := by
  refine ⟨rfl,?_⟩
  have a : ∀ x y : V, x≠0 → y≠0 → x≠y → F (F x y) y=x := by decide +kernel
  change (F d.p.val.1 d.p.val.2,d.p.val.1)=((pair d).1.1,(pair d).2.1)
  simp only [pair,AgainQ.get,OrderSensor.put,push,d.ready.2.1,d.ready.2.2,Pulse.zero]
  exact Prod.ext rfl (a _ _ d.p.property.1 d.p.property.2 d.ready.1).symm

open SelfRoute in
theorem feedback (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k) (j : V) (h : Dirt) :
    let start := empty h k j
    let s := fun n => run (wired x y) n start
    (∀ n, s n=start ↔ n%64=0) ∧
    bare (s 8)=bare (s 24) ∧ select x y (s 8)=.A ∧ select x y (s 24)=.B ∧
    select x y (clear (s 24))=.A ∧
    (wired x y (s 24)).1.r.1 ≠ (wired x y (clear (s 24))).1.r.1 := by
  have r := circuit x y k lit hk j h
  have a := r.2.2.2.2.1
  exact ⟨fun n => (r.1 n).2.2.2.2,a.1,a.2.2.2.1,a.2.2.2.2.1,a.2.2.2.2.2,r.2.2.2.2.2.1⟩
#print axioms sweep
#print axioms alternating
#print axioms signBlind
#print axioms sameContacts
#print axioms feedback
#print axioms SelfRoute.circuit
#print axioms SelfRoute.inhabited
end Steering
