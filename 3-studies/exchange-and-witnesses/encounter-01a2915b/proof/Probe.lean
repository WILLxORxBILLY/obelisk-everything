import Obelisk
open ObeliskV6.Bridges.FourStates
open ObeliskV6.Bridges.YetterDrinfeldR4
namespace Encounter
abbrev Triple := Nat × Nat × Nat
def at3 (t : Triple) (d : Nat) : Nat :=
  match d with
  | 0 => 0
  | 1 => t.1
  | 2 => t.2.1
  | _ => t.2.2
def perms : List Triple := [(1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1)]
def offsets : List Triple := L4.flatMap fun x => L4.flatMap fun y => L4.map fun z => (x,y,z)
abbrev Rule := Nat × Nat → Nat × Nat
def law (p f : Triple) : Rule := fun z =>
  let d := (z.2 + 4 - z.1) % 4
  let u := (z.1 + at3 f d) % 4
  (u, (u + at3 p d) % 4)

def onL (R : Rule) (z : Triple) : Triple :=
  let t := R (z.1,z.2.1)
  (t.1,t.2,z.2.2)
def onR (R : Rule) (z : Triple) : Triple :=
  let t := R (z.2.1,z.2.2)
  (z.1,t)
def ok (R : Rule) (t : Triple) :=
  onL R (onR R (onL R t)) == onR R (onL R (onR R t))
def panel (R : Rule) :=
  ok R (0,1,0) && ok R (0,2,1) && ok R (0,2,3)
def twice (R : Rule) := L4.any fun d => R (R (0,d)) != (0,d)
def agrees (R F : Rule) := pairs4.all fun z => R z == F z
def cert (p f : Triple) : Bool :=
  let R := law p f
  if panel R && twice R then agrees R Bq || agrees R Bqinv else true
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000
theorem classification : perms.all (fun p => offsets.all (cert p)) = true := by
  decide +kernel

def code (u v : Bool) := u.toNat + 2*v.toNat
theorem subtract (u v s t : Bool) :
    Bq (code u v, code s t) = (code s (t ^^ (u ^^ s)), code u v) := by
  cases u <;> cases v <;> cases s <;> cases t <;> rfl

theorem linking (u v s t : Bool) :
    Bq (Bq (code u v,code s t)) =
      (code u (v ^^ (u ^^ s)), code s (t ^^ (u ^^ s))) := by
  cases u <;> cases v <;> cases s <;> cases t <;> rfl
theorem diagonalPhase (e f : Bool) (x y : Bool) :
   (Obelisk.BinarySign.crossing e (x ^^ y) ^^ Obelisk.BinarySign.crossing f (x ^^ y)) =
    ((e ^^ f) && (x ^^ y)) := by
  simp only [Obelisk.BinarySign.crossing_eq_and]
  cases e <;> cases f <;> cases x <;> cases y <;> rfl

def mark (p : Nat × Nat) : Bool := decide (Bq (Bq p) ≠ p)
theorem view (p : Nat × Nat) (hp : p.1 < 4) (hq : p.2 < 4) :
    Bq p = (act (deg p.1) p.2, p.1) :=
  braiding_is_B p.1 hp p.2 hq
def plate (x : Bool × Bool) := (x.1 ^^ x.2)
def visible (x : Bool × Bool) := x.1
theorem ambiguity :
    ¬ (∃ dec : {r // ∃ x, visible x = r} → Bool, ∀ x,
      dec ⟨visible x,x,rfl⟩ = plate x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h (false,false) (false,true) rfl)
#print axioms Encounter.classification
#print axioms Encounter.subtract
#print axioms Encounter.linking
#print axioms Encounter.diagonalPhase
#print axioms Encounter.view
#print axioms Encounter.ambiguity
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Encounter

namespace Frame
open ObeliskV6.Bridges.FourStates
structure Cert where
  d : Nat
  key : List Nat
  phase : List Nat
  fee : List Nat
def data : List Cert := [
  ⟨2,[0, 1],[0, 0, 0, 2, 2, 0, 2, 2, 0, 2, 0, 0, 2, 2, 2, 0],[2, 3, 3, 0, 1, 1, 0, 0]⟩,
  ⟨2,[1, 0],[0, 0, 2, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 2, 0],[3, 0, 0, 1, 1, 1, 0, 0]⟩,
  ⟨2,[0, 1],[0, 1, 0, 1, 3, 0, 1, 2, 0, 3, 0, 3, 3, 2, 1, 0],[3, 2, 1, 0, 0, 0, 0, 0]⟩,
  ⟨2,[1, 0],[0, 1, 2, 3, 3, 0, 3, 0, 2, 1, 0, 3, 1, 0, 1, 0],[2, 1, 0, 3, 0, 0, 0, 0]⟩,
  ⟨2,[0, 1],[0, 2, 0, 0, 0, 0, 0, 2, 0, 0, 0, 2, 0, 2, 0, 0],[0, 3, 1, 0, 1, 1, 0, 0]⟩,
  ⟨2,[1, 0],[0, 2, 2, 2, 0, 0, 2, 0, 2, 2, 0, 2, 2, 0, 0, 0],[3, 2, 0, 3, 1, 1, 0, 0]⟩,
  ⟨2,[0, 1],[0, 3, 0, 3, 1, 0, 3, 2, 0, 1, 0, 1, 1, 2, 3, 0],[1, 2, 3, 0, 0, 0, 0, 0]⟩,
  ⟨2,[1, 0],[0, 3, 2, 1, 1, 0, 1, 0, 2, 3, 0, 1, 3, 0, 3, 0],[2, 3, 0, 1, 0, 0, 0, 0]⟩,
  ⟨4,[1, 2],[0, 0, 0, 0, 0, 0, 2, 2, 0, 2, 0, 2, 0, 2, 2, 0],[0, 0, 2, 2, 0, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0]⟩,
  ⟨4,[1, 2],[0, 0, 2, 2, 0, 0, 0, 0, 2, 0, 0, 2, 2, 0, 2, 0],[2, 2, 0, 0, 2, 0, 2, 0, 2, 2, 0, 0, 0, 0, 0, 0]⟩,
  ⟨4,[1, 2],[0, 1, 0, 3, 1, 0, 1, 2, 0, 3, 0, 1, 1, 2, 1, 0],[1, 1, 2, 2, 1, 3, 2, 0, 1, 1, 0, 0, 1, 1, 0, 0]⟩,
  ⟨4,[1, 2],[0, 1, 2, 1, 1, 0, 3, 0, 2, 1, 0, 1, 3, 0, 1, 0],[3, 3, 0, 0, 3, 1, 2, 0, 3, 3, 0, 0, 1, 1, 0, 0]⟩,
  ⟨4,[1, 2],[0, 2, 0, 2, 2, 0, 0, 2, 0, 0, 0, 0, 2, 2, 0, 0],[2, 0, 0, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]⟩,
  ⟨4,[1, 2],[0, 2, 2, 0, 2, 0, 2, 0, 2, 2, 0, 0, 0, 0, 0, 0],[0, 2, 2, 0, 0, 0, 0, 0, 2, 2, 0, 0, 0, 0, 0, 0]⟩,
  ⟨4,[1, 2],[0, 3, 0, 1, 3, 0, 3, 2, 0, 1, 0, 3, 3, 2, 3, 0],[3, 1, 0, 2, 3, 3, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]⟩,
  ⟨4,[1, 2],[0, 3, 2, 3, 3, 0, 1, 0, 2, 3, 0, 3, 1, 0, 3, 0],[1, 3, 2, 0, 1, 1, 0, 0, 3, 3, 0, 0, 1, 1, 0, 0]⟩]
def advance (t : Cert) (g x : Nat) : Nat := Nat.xor g (t.key[x%2]!)
def cost (t : Cert) (g x : Nat) := t.fee[4*g+x]!
def angle (t : Cert) (x y : Nat) := t.phase[4*x+y]!
def passes (t : Cert) : Bool :=
  (List.range t.d).all fun g => pairs4.all fun p =>
    let x := p.1
    let y := p.2
    let z := (Bq p).1
    let gx := advance t g x
    let gz := advance t g z
    gx < t.d && gz < t.d &&
    (advance t gx y == advance t gz x) &&
    ((cost t g x + cost t gx y)%4 == (cost t g z + cost t gz x + angle t x y)%4)
def fringe (t : Cert) :=
  (angle t 0 2 + angle t 1 1 + 4 - angle t 1 3 - angle t 0 0)%4
def depth (t : Cert) :=
  (angle t 0 1 + angle t 0 3 + 4 - angle t 0 2 - angle t 0 0)%4
theorem verifyLocal : data.all passes = true := by decide +kernel
theorem interference : data.all (fun t => fringe t == 2 && (t.d + depth t == 4)) = true := by
  decide +kernel

-- A prefix transformation that keeps total phase up to a difference of endpoint values.
inductive Walk {X : Type} (f : X → Int) : X → X → Int → Prop where
  | idle (a : X) : Walk f a a 0
  | step {a b : X} {v : Int} (h : (f a - f b - v) % 4 = 0) : Walk f a b v
  | rev {a b : X} {v : Int} : Walk f a b v → Walk f b a (-v)
  | seq {a b c : X} {v w : Int} : Walk f a b v → Walk f b c w → Walk f a c (v+w)
theorem total {X : Type} {f : X → Int} {a b : X} {v : Int} (h : Walk f a b v) :
    (f a - f b - v) % 4 = 0 := by
  induction h with
  | idle => omega
  | step e => exact e
  | rev _ ih => omega
  | seq _ _ h1 h2 => omega
theorem closed {X : Type} {f : X → Int} {a : X} {v : Int} (h : Walk f a a v) :
    v % 4 = 0 := by
  have h' := total h
  omega
#print axioms Frame.verifyLocal
#print axioms Frame.interference
#print axioms Frame.total
#print axioms Frame.closed
end Frame
