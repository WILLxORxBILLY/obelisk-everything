import Obelisk
import ForceDictionary
open ObeliskDictionary
open ObeliskV6.Bridges.FourStates (Bq)
namespace FreeRef
set_option maxHeartbeats 10000000
set_option maxRecDepth 20000
abbrev P := Fin 2 → Bool
abbrev T := P × P × P
def d (i j : Fin 2) := decide (i ≠ j)
def m (x y : P) := otherProfile x y
def b (x y : P) := pairD d x y
def turn (x y : P) := turnProfile d x y
def advance (p : T) : T :=
  let (x,y,z) := p
  let u := turn (m x y) (m y z)
  let v := turn x (m z u)
  (v,m y (m u v),y)
def look (p : T) : Bool × Bool :=
  let (x,y,z) := p
  (b (m x y) z,b x (m y z))
def rot (a : Bool × Bool) := (a.2,!a.1)
def code (v : Bool × Bool) : Nat × Nat :=
  match v with
  | (false,true) => (0,1)
  | (true,true) => (3,0)
  | (true,false) => (2,3)
  | (false,false) => (1,2)
theorem bridge (v : Bool × Bool) : code (rot v) = Bq (code v) := by
  rcases v with ⟨i,j⟩
  cases i <;> cases j <;> decide
def a : P := atomProfile 0
def e : P := atomProfile 1
def c := m a e
def names := [a,e,c]
def active := names.flatMap fun x => names.flatMap fun y =>
  (names.map fun z => (x,y,z)).filter fun ⟨u,v,w⟩ => b u v || b u w
def flatten (p : T) := [p.1 0,p.1 1,p.2.1 0,p.2.1 1,p.2.2 0,p.2.2 1]
def ok (p : T) : Bool :=
  let s := advance p
  let t := advance s
  let u := advance t
  let v := advance u
  (look s == rot (look p)) && (flatten v == flatten p) &&
  (flatten t != flatten p)
theorem activeCheck : active.length = 24 ∧ active.all ok = true := by decide +kernel
theorem half (v : Bool × Bool) :
    rot (rot v) = (!v.1,!v.2) := rfl
-- Any sign function reversed by the symmetry fails recovery from invariant observations.
theorem noOrientation {X Y : Type} (mirror : X → X) (obs : X → Y)
    (sense : X → Bool) (p : X) (invariant : obs p = obs (mirror p))
    (reversed : sense (mirror p) = !(sense p)) :
    ¬ (∃ f : {r // ∃ x, obs x = r} → Bool,
         ∀ x, f ⟨obs x,x,rfl⟩ = sense x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres obs sense]
  intro h
  have he := (h _ _ invariant).trans reversed
  cases hc : sense p <;> simp [hc] at he
-- Reality is closed under any real update respecting conjugation.
theorem fixed {X : Type} (conj : X → X) (act : X → X)
    (comm : ∀ x, conj (act x) = act (conj x)) (x : X) (h : conj x = x) :
    conj (act x) = act x := by rw [comm, h]
#print axioms FreeRef.fixed
#print axioms FreeRef.bridge
#print axioms FreeRef.activeCheck
#print axioms FreeRef.half
#print axioms FreeRef.noOrientation
#print axioms Obelisk.recovery_iff_constant_on_fibres
end FreeRef
