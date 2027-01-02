import Relay
namespace Birth
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open Wire
set_option maxHeartbeats 24000000
set_option maxRecDepth 5000

def occupied (x : Quad V) : Bool := x.1 != 0 && x.2.1 != 0 && x.2.2.1 != 0 && x.2.2.2 != 0
def wires := [bac,dac,bad,cad,abc,dbc,abd,cbd]
def matchNow (x : Quad V) := wires.any fun g => !occupied (face g x)
def allow (x : Quad V) (g : Wire) :=
  occupied x && (!matchNow x || !occupied (face g x))
def stage (x : Quad V) : Nat := if occupied x then (if matchNow x then 1 else 2) else 0

theorem anyWire (g : Wire) : g ∈ wires := by cases g <;> simp [wires]
theorem handle (x : Quad V) (h : occupied x = true) : ∃ g, allow x g = true := by
  cases e : matchNow x with
  | false => exact ⟨bac,by simp [allow,h,e]⟩
  | true =>
    obtain ⟨g,_,a⟩ := List.any_eq_true.mp e
    exact ⟨g,by simp only [allow,h,e,a];rfl⟩

def descends (x : Quad V) (g : Wire) : Bool :=
  !allow x g || (decide (stage (face g x) < stage x) &&
    (occupied (face g x) || zeros (face g x) == 1))

theorem rankCheck : ∀ a b c d : V, (wires.all (descends (a,b,c,d))) = true := by decide +kernel

theorem rank (x : Quad V) (g : Wire) (h : allow x g) :
    stage (face g x) < stage x ∧ (occupied (face g x) ∨ zeros (face g x) = 1) := by
  obtain ⟨a,b,c,d⟩ := x
  have r := List.all_eq_true.mp (rankCheck a b c d) g (anyWire g)
  simpa [descends,h] using r

-- Anonymous rules on a single ordered triple can see the same-side
-- source, other-side source and target, including the full equality pattern.
def triple (g : Wire) (x : Quad V) : V × V × V :=
  let (a,b,c,d) := x
  match g with
  | bac => (a,c,b)
  | dac => (c,a,d)
  | bad => (a,d,b)
  | cad => (d,a,c)
  | abc => (b,c,a)
  | dbc => (c,b,d)
  | abd => (b,d,a)
  | cbd => (d,b,c)

inductive Pattern where
 | same | own | other | parents | different
 deriving DecidableEq
def shape (g : Wire) (x : Quad V) :=
  let (a,b,t) := triple g x
  if a = b then (if a = t then Pattern.same else Pattern.parents)
  else if a = t then Pattern.own else if b = t then Pattern.other else Pattern.different
def menu (r : Pattern → Bool) (x : Quad V) := ∃ g, r (shape g x) = true
def circle (r : Pattern → Bool) :=
  ∃ (x : Quad V) (g : Wire), occupied x ∧ occupied (face g x) ∧
    r (shape g x) ∧ r (shape g (face g x)) ∧ face g (face g x) = x

theorem obstruction (r : Pattern → Bool) (progress : ∀ x, occupied x → menu r x) :
    circle r := by
  have own : r .own = true := by
    obtain ⟨g,q⟩ := progress (1,1,2,2) rfl
    cases g <;> exact q
  have alternatives : r .parents = true ∨ r .other = true := by
    obtain ⟨g,q⟩ := progress (1,2,1,2) rfl
    cases g <;> first | exact .inl q | exact .inr q
  rcases alternatives with p|o
  · exact ⟨(1,1,1,2),dac,rfl,rfl,p,p,rfl⟩
  · exact ⟨(1,1,1,2),bad,rfl,rfl,own,o,rfl⟩

theorem threeClosed : ∀ a b c : V, a ≠ 0 → b ≠ 0 → c ≠ 0 → b ≠ F a c →
    (xor b (F a c) ≠ 0 ∧ xor b (F a c) ≠ F a c) ∧
    (xor a (F b c) ≠ 0 ∧ b ≠ F (xor a (F b c)) c) := by decide +kernel
