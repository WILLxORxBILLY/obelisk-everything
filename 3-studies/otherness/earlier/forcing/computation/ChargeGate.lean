import ChargeRefinements
import Mathlib.Data.Fintype.Prod

/-! Every edge is a call to the existing Obelisk otherness table.
The three reference roles may be any mutually other charges.
The functions giving the hidden values occur only in the proof. -/
namespace Obelisk.Computation
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

def frame (f t s : G) := chiB f t && chiB t s && chiB s f
def bit (f t : G) (i : Bool) := if i then t else f
def nandBit (i j : Bool) := !(i && j)

theorem available : frame gZ gX gXZ = true := by decide

theorem terminal : ∀ f t s : G, frame f t s = true →
    ∀ x : G, chiB s x = true ↔ x = f ∨ x = t := by decide

theorem distinct : ∀ f t s : G, frame f t s = true →
    Function.Injective (bit f t) := by
  change ∀ f t s : G, frame f t s = true → ∀ ⦃a b : Bool⦄,
    bit f t a = bit f t b → a = b
  decide

def front (f t x b c : G) :=
  chiB f b && chiB x b && chiB t c && chiB x c && chiB b c

def back (s y z a b d : G) :=
  chiB s z && chiB s a && chiB z a && chiB a b && chiB y d && chiB a d && chiB b d

def wire (f t s x y z a b c d : G) :=
  chiB s x && chiB s y && front f t x b c && back s y z a b d

def Gate (f t s x y z : G) : Prop :=
  ∃ a b c d, wire f t s x y z a b c d = true

def midB (t s : G) (i : Bool) := if i then s else t
def midC (f s : G) (i : Bool) := if i then f else s
def midD (f t s : G) (i j : Bool) := if i then bit f t (!j) else s

set_option maxHeartbeats 2400000 in
private theorem first : ∀ f t s : G, frame f t s = true → ∀ (i : Bool) (b c : G),
    front f t (bit f t i) b c = true ↔ b = midB t s i ∧ c = midC f s i := by
  decide

set_option maxHeartbeats 4000000 in
private theorem second : ∀ f t s : G, frame f t s = true → ∀ (i j : Bool) (z a d : G),
    back s (bit f t j) z a (midB t s i) d = true ↔
    z = bit f t (nandBit i j) ∧ a = bit f t (i && j) ∧ d = midD f t s i j := by
  decide

private theorem input : ∀ f t s : G, frame f t s = true → ∀ i, chiB s (bit f t i) = true := by
  decide

/-- For either input value the output and every hidden charge are forced. -/
theorem unique_wiring {f t s : G} (h : frame f t s = true) (i j : Bool) (z a b c d : G) :
    wire f t s (bit f t i) (bit f t j) z a b c d = true ↔
      b = midB t s i ∧ c = midC f s i ∧ z = bit f t (nandBit i j) ∧
      a = bit f t (i && j) ∧ d = midD f t s i j := by
  simp only [wire,input f t s h,Bool.true_and,Bool.and_eq_true,first f t s h]
  constructor
  · rintro ⟨⟨rfl,rfl⟩,e⟩
    exact ⟨rfl,rfl,(second f t s h i j z a d).mp e⟩
  · rintro ⟨rfl,rfl,e⟩
    exact ⟨⟨rfl,rfl⟩,(second f t s h i j z a d).mpr e⟩

theorem gate_iff {f t s : G} (h : frame f t s = true) (i j : Bool) (z : G) :
    Gate f t s (bit f t i) (bit f t j) z ↔ z = bit f t (nandBit i j) := by
  constructor
  · rintro ⟨a,b,c,d,w⟩
    exact ((unique_wiring h i j z a b c d).mp w).2.2.1
  · rintro rfl
    exact ⟨_,_,_,_,(unique_wiring h i j _ _ _ _ _).mpr ⟨rfl,rfl,rfl,rfl,rfl⟩⟩

end Obelisk.Computation
#print axioms Obelisk.Computation.unique_wiring
#print axioms Obelisk.Computation.gate_iff
