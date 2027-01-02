import Precision
namespace Spacing
open Obelisk Obelisk.One

/-- Each pair is sorted in a common affine chart. -/
abbrev Pair := ℤ × ℤ
abbrev Edge := Pair × Pair
def roles : List ℤ := [-2,-1,0,1,2]
def pairs : List Pair := [(-2,-1),(-2,1),(-2,2),(-1,1),(-1,2),(1,2)]
def den (e : Edge) := e.2.2-e.2.1
def width (e : Edge) := e.1.2-e.1.1
def gap (e : Edge) := e.1.1*e.2.2-e.1.2*e.2.1
def exactEdge (e : Edge) : Bool :=
  decide (0 < gap e) && roles.all fun z =>
    (z == e.2.1 || z == e.2.2) ||
      !(roles.contains ((gap e + z * width e) / den e) &&
        (gap e + z * width e) % den e == 0)
def edges := (pairs.flatMap fun p => pairs.map fun q => (p,q)).filter exactEdge

inductive Kind where | facing | opposite | mixed
  deriving DecidableEq
def kind (p : Pair) :=
  if p.1 = -p.2 then Kind.opposite else
  if 2*p.1 = p.2 ∨ 2*p.2 = p.1 then Kind.facing else Kind.mixed

def signature (e : Edge) := (kind e.1,kind e.2)
def inner (p : Pair) := decide (p.1.natAbs = 1)
def extra (e : Edge) :=
  if kind e.1 = Kind.opposite then inner e.1 else
  if kind e.2 = Kind.opposite then inner e.2 else
  decide (inner e.1 = inner e.2)

theorem enumeration : edges.length = 13 := by decide
theorem unique : edges.filter (fun e => decide (kind e.1 = kind e.2)) =
    [((1,2),(-2,-1))] := by decide

theorem listTest : ∀ a ∈ edges, ∀ b ∈ edges,
    signature a = signature b → extra a = extra b → a = b := by decide

abbrev Possible := {e // e ∈ edges}
def geometry (e : Possible) : ℚ × ℚ :=
  (gap e.val / (den e.val : ℚ),width e.val / (den e.val : ℚ))

theorem missing : ¬ Visibility.Rec (fun e : Possible => signature e.val) geometry := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  let a : Possible := ⟨((1,2),(-2,1)),by decide⟩
  let b : Possible := ⟨((1,2),(-1,2)),by decide⟩
  have diff : geometry a ≠ geometry b := by
    norm_num [a,b,geometry,gap,width,den]
  exact diff (ok a b (by rfl))

theorem repaired : Visibility.Rec (fun e : Possible => (signature e.val, extra e.val)) geometry := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro a b eq
  have same := listTest _ a.property _ b.property (congrArg Prod.fst eq) (congrArg Prod.snd eq)
  exact congrArg geometry (Subtype.ext same)

/-- Matching the two complementary roles fixes the scale and the center gap. -/
theorem facing {K : Type} [Field K] (m n d e : K)
    (p : m+d = n-2*e) (q : m+2*d = n-e) :
    d = e ∧ n-m = 3*d := by
  constructor
  · linear_combination q - p
  · linear_combination p - 2*q

theorem variation : ∀ a b c : Bool,
    ((if a then (1:ℤ) else 0) - 2*(if b then 1 else 0) +
       (if c then 1 else 0) = 0) ↔ (a = b ∧ b = c) := by decide

#print axioms enumeration
#print axioms unique
#print axioms missing
#print axioms repaired
#print axioms facing
#print axioms variation
end Spacing

namespace Spacing
open Obelisk.One
variable {P : Type} {H : Op P}

/-- Shared ports complete the two centers with no affine chart. -/
theorem centers (h : Axiom H) {u p q m n : P}
    (left : s H u p m = q) (right : s H u q n = p) :
    s H u p q = m ∧ s H u q p = n := by
  have k := (axiom_iff H).mp h
  exact ⟨by rw [← left,k.twice],by rw [← right,k.twice]⟩

/-- The same physical endpoint, with each cell using its own outer flag. -/
def selects (L R : Bool) : Prop :=
  (L = false ∧ R = true) ∨ (L = true ∧ R = false)

theorem complement : ∀ L R, selects L R ↔ L ≠ R := by
  intro L R
  unfold selects
  cases L <;> cases R <;> decide

def sq (d : ℚ) (b : Bool) := if b then (2*d)^2 else d^2
def change (d : ℚ) (b : Bool) := sq d (!b) - sq d b

theorem switched (d w : ℚ) (hd : d ≠ 0) (a b c : Bool)
    (ab : selects a b) (bc : selects b c) :
    w * (change d a - 2 * change d b + change d c) / (2 * (3*d)^2) =
    if b then 2*w/3 else -(2*w/3) := by
  rw [complement] at ab bc
  cases a <;> cases b <;> cases c <;> simp_all [change,sq] <;>
    field_simp <;> ring

theorem isolated (d w : ℚ) (hd : d ≠ 0) :
    w * (0 - 2*(4*d^2) + 0) / (2 * (3*d)^2) = -(4*w/9) := by
  field_simp
  ring

#print axioms centers
#print axioms complement
#print axioms switched
#print axioms isolated
end Spacing

namespace Spacing
open Obelisk.One
theorem toggle {P : Type} {H : Op P} (h : Axiom H) (room : Room P)
    {u p q : P} (up : u ≠ p) (uq : u ≠ q) (pq : p ≠ q) :
    s H u (s H p q u) p = q ∧ s H u (s H p q u) q = p := by
  have r := Acquisition.pairSwap h room pq up.symm uq.symm
  exact ⟨r.1,r.2.1⟩
#print axioms toggle
end Spacing
