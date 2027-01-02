import FeedForm

/-! The finite comparison is on quaternion outputs. It uses both signs of the generators, so the same test applies to incoming and outgoing neighbours. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

def move (k : Bool) (i : Key) (x : E) := H (output k [i]) x

def hidden (i : Key) (a b : Bool) := if a == b then i+2 else i+1

theorem apply_letter (k : Bool) (i : Key) (u : Path) :
    output k (i::u) = move k i (output k u) := multiply k [i] u

theorem undo : ∀ k i x, move (!k) i (move k i x) = x := by decide +kernel

theorem before (k : Bool) (i : Key) (u : Path) :
    output k u = move (!k) i (output k (i::u)) := by
  rw [apply_letter,undo]

theorem inject : ∀ k i l x, move k i x = move k l x → i = l := by decide +kernel

theorem other : ∀ i a b, hidden i a b ≠ i := by decide

/-- For each equal-depth pair of distinct middle outputs, one member has
only one possible label for a neighbour that can be matched by the other.
This member and label work on both sides of the middle. -/
theorem pinned : ∀ i a b x y, x ≠ y → code i a b x = code i a b y →
    (∀ k p q, code i a b (move k p x) = code i a b (move k q y) → p = hidden i a b) ∨
    (∀ k p q, code i a b (move k p x) = code i a b (move k q y) → q = hidden i a b) := by
  decide +kernel

theorem moves : ∀ i a b x y, x ≠ y → code i a b x = code i a b y →
    ∀ k l, code i a b (move k l x) = code i a b (move k l y) ↔ l = hidden i a b := by
  decide +kernel

theorem diverge : ∀ i a b k x p q, p ≠ q →
    code i a b (move k p x) = code i a b (move k q x) → p ≠ i ∧ q ≠ i := by
  decide +kernel

theorem fork : ∀ i a b k, ∃ x,
    code i a b (move k (i+1) x) = code i a b (move k (i+2) x) := by
  decide +kernel

theorem mark_separates : ∀ i j p q : Key, i ≠ j → p ≠ i → q ≠ i →
    decide (p = j) = decide (q = j) → p = q := by decide

theorem both_options : ∀ i p q : Key, p ≠ q → p ≠ i → q ≠ i →
    (p = i+1 ∧ q = i+2) ∨ (p = i+2 ∧ q = i+1) := by decide

theorem free_key : ∀ i j : Key, ∃ l, l ≠ i ∧ l ≠ j := by decide

#print axioms apply_letter
#print axioms undo
#print axioms before
#print axioms inject
#print axioms other
#print axioms pinned
#print axioms moves
#print axioms diverge
#print axioms fork
#print axioms mark_separates
#print axioms both_options
#print axioms free_key
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
