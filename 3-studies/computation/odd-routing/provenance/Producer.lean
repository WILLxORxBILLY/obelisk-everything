import Contacts
namespace Provenance
open Compatibility Continuing Act
open Moving (axis active compose)
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 120000000
set_option maxRecDepth 12000

inductive Port where
  | direct | form | cross
  deriving DecidableEq, Repr
open Port
def cmd : Port → Act
  | direct => D
  | form => F
  | cross => C

-- 0,1 before B forms. With B in place the seven possibilities for A
-- are 0, direct, cross, direct-cross, cross-direct, -direct, -cross.
abbrev Idx := Fin 9
def next (i : Idx) : Port → Option Idx
  | direct => [some 1,none,some 3,none,some 6,some 4,some 8,some 2,some 5][i.val]!
  | form => [some 2,some 3,none,none,none,none,none,none,none][i.val]!
  | cross => [none,none,some 4,some 5,none,some 7,some 3,some 6,some 2][i.val]!
def go (i : Idx) (p : Port) := (next i p).getD i
def code (u v : G) (k r : Bool) (i : Idx) : Sites :=
  let a := compose r u v
  let b := compose r v u
  let y := [0,a,0,a,v,mark (k == r) u,mark (!(k == r)) u,minus a,minus v][i.val]!
  ⟨u,y,v,if i.val < 2 then 0 else b⟩

def view (s : Sites) := [axis s.u,axis s.a,axis s.v,axis s.b]

theorem transitions (u v : G) (h : active u v) (k r : Bool) (i : Idx) (p : Port) :
    let s := code u v k r i
    allow k r s (cmd p) = (next i p).isSome ∧
    attempt k r s (cmd p) = code u v k r (go i p) := by
  cases p <;> revert i r k h v u <;> decide +kernel

theorem looks : ∀ u v, active u v → ∀ k r i,
    view (code u v k r i) = view (code u v true true i) := by decide +kernel

def logAt (k r : Bool) (s : Sites) : List Port →
    List (List Obelisk.Readings.MixedWrites.Persistent.V × Bool)
  | [] => [(view s,false)]
  | p :: ps => (view s,allow k r s (cmd p)) :: logAt k r (attempt k r s (cmd p)) ps

theorem blind (u v : G) (h : active u v) (k r : Bool) (i : Idx) (ps : List Port) :
    logAt k r (code u v k r i) ps = logAt true true (code u v true true i) ps := by
  induction ps generalizing i with
  | nil => rw [logAt,logAt,looks u v h k r i]
  | cons p ps ih =>
    have a := transitions u v h k r i p
    have b := transitions u v h true true i p
    rw [logAt,logAt,looks u v h k r i,a.1,b.1,a.2,b.2,ih]

theorem reach (u v : G) (h : active u v) (k r : Bool) (ps : List Port) :
    act k r (initial u v) (ps.map cmd) = code u v k r (ps.foldl go 0) := by
  suffices ∀ i, act k r (code u v k r i) (ps.map cmd) = code u v k r (ps.foldl go i) from
    this 0
  induction ps with
  | nil => intro i;rfl
  | cons p ps ih =>
    intro i
    change act k r (attempt k r (code u v k r i) (cmd p)) (ps.map cmd) =
      code u v k r (ps.foldl go (go i p))
    rw [(transitions u v h k r i p).2, ih]

theorem comparable : ∀ u v, active u v → ∀ k r i,
    let s := code u v k r i
    axis s.a = axis s.u → s = seat r u v (extendsNow s) := by decide +kernel
