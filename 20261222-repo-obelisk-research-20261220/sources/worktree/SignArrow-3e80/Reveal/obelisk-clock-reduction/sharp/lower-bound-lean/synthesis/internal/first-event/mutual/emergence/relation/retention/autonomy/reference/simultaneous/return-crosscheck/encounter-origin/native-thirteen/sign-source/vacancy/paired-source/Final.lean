import Ports
import Device

namespace Bound
open Vacancy FirstVisit BoundaryFoundation
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 19000

-- The ten possible forward writes, plus the identity for padding.
-- Fixed inputs x,v,f on the left and y on the right. Blank targets L,R.
abbrev Gate := Fin 11
def act (x y v f : V) (z : V × V) (g : Gate) : V × V :=
  let l := fun a b => (xor z.1 (F a b),z.2)
  let r := fun a => (z.1,xor z.2 (F a y))
  match g.val with
  | 0 => l x y | 1 => l v y | 2 => l f y
  | 3 => l x z.2 | 4 => l v z.2 | 5 => l f z.2
  | 6 => r x | 7 => r v | 8 => r f | 9 => r z.1
  | _ => z
def output (x y : V) (q : Q) (g : List Gate) :=
  let p := Native.picture x y (q,false)
  let f := Pulse.color x (Pulse.sense x y p.v.2)
  (g.foldl (act x y p.v.1 f) (0,0)).2
def meets (x y : V) (g : List Gate) :=
  ∀ b : Bool,
   (compare x y (output x y 0 g) b=Paired.record [b]) ∧
   (compare x y (output x y 2 g) b=Paired.record (B++[b])) ∧
   (compare x y (output x y 7 g) b=Paired.record (BA++[b]))
theorem threeWrites (x y : V) (hx : x≠0) (hy : y≠0) (ne : x≠y) :
    (∀ g : List Gate, meets x y g → 3≤g.length) ∧
    meets x y [1,6,9] ∧
    (∀ q : Q, output x y q [1,6,9]=PairedDevice.ref x y (Native.picture x y (q,false)).v.1) := by
  have bad : ∀ i j : V, i≠0 → j≠0 → i≠j → ∀ a b : Gate, ¬meets i j [a,b] := by
    unfold meets
    decide +kernel
  have good : ∀ i j : V, i≠0 → j≠0 → i≠j → meets i j [1,6,9] ∧
      (∀ q : Q, output i j q [1,6,9]=PairedDevice.ref i j (Native.picture i j (q,false)).v.1) := by
    unfold meets
    decide +kernel
  refine ⟨?_,good x y hx hy ne⟩
  intro g h
  cases g with
  | nil => exact (bad x y hx hy ne 10 10 h).elim
  | cons a g =>
    cases g with
    | nil => exact (bad x y hx hy ne a 10 h).elim
    | cons b t =>
      cases t with
      | nil => exact (bad x y hx hy ne a b h).elim
      | cons => simp

open Obelisk.One
theorem joint {P : Type} {H : Op P} (h : Axiom H) (o a x : P)
    (oa : o≠a) (ox : o≠x) (ax : a≠x) (s : Native.Seed) :
    Paired.onPorts H o a x=PairedDevice.observed s ∧
    Admissible (PairedDevice.observed s) ∧
    Paired.ExactPair (PairedDevice.observed s) A BAB ∧
    (∀ n, Encounter.run (PairedDevice.hold s) (n*8) (Native.startBox s) =
      Native.embed s (FirstVisit.State (Paired.onPorts H o a x) (path (Paired.onPorts H o a x) n))) := by
  obtain ⟨e,_,_,d⟩ := Paired.onTriple h o a x oa ox ax
  obtain ⟨g,k,_⟩ := PairedDevice.complete s
  have r := e.trans g.symm
  refine ⟨r,r ▸ d,k,fun n => ?_⟩
  rw [e]
  exact PairedDevice.physical s n

theorem countermodel :
    ∃ (H : Op PortPairs.Line.Pt) (o a x : PortPairs.Line.Pt),
      Axiom H ∧ o≠a ∧ o≠x ∧ a≠x ∧
      Paired.onPorts H o a x=PairedDevice.observed Native.seed ∧
      Admissible (Paired.onPorts H o a x) ∧
      Paired.ExactPair (Paired.onPorts H o a x) A BAB ∧
      ¬OneSource (Paired.onPorts H o a x) := by
  obtain ⟨H,o,a,x,h,b,c,d,e,f,g⟩ := Paired.inhabited
  exact ⟨H,o,a,x,h,b,c,d,(joint h o a x b c d Native.seed).1,f,e,g⟩
end Bound
