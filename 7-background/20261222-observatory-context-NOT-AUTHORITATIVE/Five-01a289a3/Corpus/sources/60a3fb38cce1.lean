import LiveEndpoint
import Obelisk.Pairs

/-! A meridian chart for the word experiments. The coordinate functions
are the two actual setpoint depths. Projection closure means the feet
themselves occur among the experiments. The chart and its compatibility
with the fusion transports are additional data, separate from IsCell. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}

abbrev Site := Obelisk.Pt Rat Unit
abbrev Chart := Path → Site
abbrev Depth := Path → Rat
def left (P : Chart) : Depth := fun u => Obelisk.pairX (P u)
def right (P : Chart) : Depth := fun u => Obelisk.pairY (P u)
def point (f h : Depth) : Chart := fun u => Obelisk.ofPair (f u) (h u) ()
def Diagonal (P : Chart) (u : Path) := left P u = right P u
def Inside (P : Chart) := ∀ u, (0 < left P u ∧ left P u ≤ 1) ∧
  (0 < right P u ∧ right P u ≤ 1)
def Feet (P : Chart) := ∀ u,
    (∃ v, P v = Obelisk.radialSetpoint (P u)) ∧
    (∃ v, P v = Obelisk.verticalSetpoint (P u))
def OpenPair (P : Chart) := ∃ u, ¬Diagonal P u
def OrderTest {B : Type} (F : Path → B) := ∃ u v, F (u ++ v) ≠ F (v ++ u)
def FromKit (c : Kit) (f : Depth) :=
  ∀ u v, Equivalent c u v → f u = f v
def FromState (m : Return.Machine) (x : Point) (P : Chart) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → P u = P v
def FaithfulPoint (m : Return.Machine) (x : Point) (P : Chart) :=
  ∀ u v, P u = P v ↔ Joint.actual m x u = Joint.actual m x v
structure Join (m : Return.Machine) (x : Point) (A : Dec) (P : Chart) (c e : Kit) : Prop where
  bounds : Inside P
  state : FromState m x P
  first : Joint.Legal A c
  second : Joint.Legal A e
  radial : FromKit c (left P)
  vertical : FromKit e (right P)

variable {P : Chart} {f h : Depth}
theorem coords (f h : Depth) : left (point f h) = f ∧ right (point f h) = h :=
  ⟨funext fun u => (Obelisk.pair_ofPair (f u) (h u) ()).1,rfl⟩

theorem ext (P : Chart) (u v : Path) :
    P u = P v ↔ left P u = left P v ∧ right P u = right P v :=
  ⟨fun k => ⟨congrArg Obelisk.pairX k,congrArg Obelisk.pairY k⟩,
   fun k => Obelisk.pair_injective _ _ k.1 k.2 (Subsingleton.elim _ _)⟩

theorem siteEq (p q : Site) : p = q ↔ p.r = q.r ∧ p.h = q.h := by
  rcases p with ⟨r,⟨⟩,h⟩; rcases q with ⟨s,⟨⟩,k⟩; simp

theorem region (p : Inside P) (u : Path) :
    (Obelisk.IsCell (P u) ↔ left P u ≤ right P u) ∧
    (Obelisk.InStrictInterior (P u) ↔ right P u < left P u) ∧
    (Obelisk.OnLateralInterface (P u) ↔ Diagonal P u) ∧
    (Obelisk.swap (P u) = P u ↔ Diagonal P u) := by
  have a := p u
  let q := P u
  change (Obelisk.IsCell q ↔ _) ∧ _
  rw [← Obelisk.ofPair_pair q,Obelisk.isCell_ofPair_iff]
  simp only [q,Obelisk.InStrictInterior,Obelisk.OnLateralInterface,
    Obelisk.swap,siteEq,Diagonal,left,right,Obelisk.pairX,Obelisk.pairY] at a ⊢
  grind

theorem feet_iff (P : Chart) : Feet P ↔ ∀ u,
    (∃ v, left P v = left P u ∧ right P v = left P u) ∧
    (∃ v, left P v = right P u ∧ right P v = right P u) := by
  have x (u v) : P v = Obelisk.radialSetpoint (P u) ↔
      left P v = left P u ∧ right P v = left P u := by
    simp only [siteEq,Obelisk.radialSetpoint,left,right,Obelisk.pairX,Obelisk.pairY]
    grind
  have y (u v) : P v = Obelisk.verticalSetpoint (P u) ↔
      left P v = right P u ∧ right P v = right P u := by
    simp only [siteEq,Obelisk.verticalSetpoint,left,right,Obelisk.pairX,Obelisk.pairY]
    grind
  simp only [Feet,x,y]

#print axioms coords
#print axioms ext
#print axioms siteEq
#print axioms region
#print axioms feet_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian
