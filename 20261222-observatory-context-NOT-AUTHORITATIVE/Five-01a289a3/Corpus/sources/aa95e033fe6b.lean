import FeedControl

/-! A closed strict handoff. A Boolean rule on the persistent endpoint chooses which slot to replace. The resulting pair itself emits the next mixed write. No sequence of commands is supplied. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

abbrev State := G × Key
abbrev Rule := G → Bool

def seed (s : Key) : State := (mark s,s)
def phase (g : G) := aa g == 0
def issue (x : State) (d : Bool) := answer x.2 (phase x.1) d
def go (x : State) (d : Bool) : State :=
  let j := issue x d
  (gmul (mark j) x.1,j)
def tick (r : Rule) (x : State) := go x (r x.1)
def orbit (r : Rule) (x : State) : Nat → State
  | 0 => x
  | n+1 => tick r (orbit r x n)
def point (r : Rule) (s : Key) (n : Nat) := (orbit r (seed s) n).1
def emits (r : Rule) (s : Key) (n : Nat) := (orbit r (seed s) (n+1)).2
def Covers (r : Rule) (s : Key) := ∀ g, ∃ n, point r s n = g
def Local (r : Rule) (s : Key) := Recovers (point r s) (emits r s)
def Complete (r : Rule) := ∃ s, Covers r s ∧ Local r s

/-- The initial order is arbitrary. Reversing it complements the controller
in normalized coordinates. -/
def orient (b : Bool) (r : Rule) : Rule := fun g => b ^^ r g
def physical (b : Bool) (x : State) := pair x.2 (b ^^ phase x.1)

theorem begins : ∀ s b, physical b (seed s) = pair s b := by decide

theorem handoff (r : Rule) (b : Bool) (x : State) :
    let y := tick (orient b r) x
    physical b y = write x.2 (b ^^ phase x.1) (r x.1) ∧
    mix (symbol (physical b y).1) (symbol (physical b y).2) = symbol y.2 ∧
    y.2 ≠ x.2 := by
  have q : ∀ g i b d, let y := go (g,i) (b ^^ d)
      physical b y = write i (b ^^ phase g) d ∧ y.2 ≠ i := by decide +kernel
  have e := q x.1 x.2 b (r x.1)
  exact ⟨e.1,(pair_law _ _).1,e.2⟩

theorem cancel (r : Rule) (x y : State) (e : tick r x = tick r y) : x = y := by
  have k : issue x (r x.1) = issue y (r y.1) := congrArg Prod.snd e
  have m : gmul (mark (issue x (r x.1))) x.1 =
      gmul (mark (issue y (r y.1))) y.1 := congrArg Prod.fst e
  rw [k] at m
  have d := (by decide +kernel : ∀ i g h, gmul (mark i) g = gmul (mark i) h → g = h)
    _ _ _ m
  unfold issue at k
  rw [d] at k
  exact Prod.ext d ((by decide : ∀ b a i j, answer i b a = answer j b a → i = j) _ _ _ _ k)

theorem current (r : Rule) (s : Key) :
    Local r s ↔ Recovers (point r s) (orbit r (seed s)) := by
  constructor
  · intro h
    apply criterion.mpr
    intro i j a
    have t := criterion.mp h i j a
    apply cancel r
    change issue _ _ = issue _ _ at t
    apply Prod.ext _ t
    change gmul (mark (emits r s i)) (point r s i) = gmul (mark (emits r s j)) (point r s j)
    rw [show emits r s i = emits r s j from t,a]
  · intro h
    exact criterion.mpr fun i j a => congrArg (fun y => (tick r y).2) (criterion.mp h i j a)

def graphBit (i : Fin 4) (g : G) := decide (g = ObeliskV6.Bridges.QuaternionBoundaries.emb i (pq g))

theorem graph_true (i : Fin 4) (g : G) : graphBit i g = true ↔ Graph i g :=
  decide_eq_true_iff

def modes : List (Fin 4 × Bool) :=
  [(1,false),(1,true),(2,false),(2,true),(3,false),(3,true)]
def gate (p : Fin 4 × Bool) := orient p.2 (graphBit p.1)

theorem included : ∀ p, p ∈ modes ↔ p.1 ≠ 0 := by
  intro p
  cases p
  rename_i i d
  revert i d
  decide

#print axioms begins
#print axioms handoff
#print axioms cancel
#print axioms current
#print axioms graph_true
#print axioms included
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
