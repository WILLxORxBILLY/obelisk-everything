import Example
set_option autoImplicit false
open Recursive Recursive.Term Presence Four TwoWorlds
namespace Visibility.Switch

def a := diff (atom (1 : Idx)) (diff (atom 4) (atom 6))
def b := diff (atom (1 : Idx)) (diff (atom 4) (atom 38))
def c := diff (atom (4 : Idx)) (diff (atom 12) (atom 16))
def atBit (s : Term Idx) (i : Idx) := pair D s (atom i)
def termIf (bit : Bool) (s : Term Idx) := if bit then s else diff s s
abbrev Corner := Bool × Bool

def recipe (p : Bool) (w : Corner) :=
  diff (diff (diff f (termIf w.1 a)) (termIf w.2 b))
    (termIf (xor (xor w.1 w.2) p) c)

def world (p : Bool) := extend D (recipe p)
def bit (p : Bool) (w : Corner) (i : Idx) := atBit (recipe p w) i

theorem evalIf (x : Bool) (s : Term Idx) (i : Idx) :
    atBit (termIf x s) i = (x && atBit s i) := by
  unfold termIf atBit
  cases x
  · simp [left]
  · rfl

def offset (p : Bool) (w : Corner) (x y z : Bool) :=
  xor (xor (w.1 && x) (w.2 && y)) ((xor (xor w.1 w.2) p) && z)

theorem formula (p : Bool) (w : Corner) (i : Idx) :
    bit p w i = xor (atBit f i) (offset p w (atBit a i) (atBit b i) (atBit c i)) := by
  have e (x y : Term Idx) : atBit (diff x y) i = xor (atBit x i) (atBit y i) := rfl
  unfold bit recipe offset
  rw [e,e,e,evalIf,evalIf,evalIf]
  simp

def shift (u v : Bool) (w : Corner) : Corner := (xor w.1 u,xor w.2 v)
theorem involution (u v : Bool) (w : Corner) : shift u v (shift u v w) = w := by
  rcases w with ⟨x,y⟩
  cases u <;> cases v <;> cases x <;> cases y <;> rfl

abbrev isolated (x y z : Bool) := (x && y || x && z || y && z) = false

theorem disjoint : ∀ i, isolated (atBit a i) (atBit b i) (atBit c i) := by
  decide +kernel

theorem rematch : ∀ x y z l m n, isolated x y z → isolated l m n →
    ∃ u v, ∀ i j, offset false (i,j) x y z = offset true (shift u v (i,j)) x y z ∧
      offset false (i,j) l m n = offset true (shift u v (i,j)) l m n := by
  decide +kernel

/-- A pair-dependent bijection of the four additions preserves both answers. -/
theorem samePairs (i j : Idx) :
    ∃ u v, ∀ w, bit false w i = bit true (shift u v w) i ∧
      bit false w j = bit true (shift u v w) j := by
  obtain ⟨u,v,h⟩ := rematch _ _ _ _ _ _ (disjoint i) (disjoint j)
  refine ⟨u,v,?_⟩
  rintro ⟨x,y⟩
  obtain ⟨hi,hj⟩ := h x y
  rw [formula,formula,formula,formula,hi,hj]
  exact ⟨rfl,rfl⟩

/-- On probes 20, 5 and 2 the parity of the three answers is the world bit. -/
theorem split : ∀ p x y, xor (xor (bit p (x,y) 20) (bit p (x,y) 5))
    (bit p (x,y) 2) = p := by decide +kernel

theorem oppositeMembership : present (world false) (old f) ∧
    ¬ present (world true) (old f) := by
  unfold world
  rw [exactPresence,exactPresence]
  constructor
  · right
    refine ⟨(false,false),?_⟩
    intro i
    change atBit f i = bit false (false,false) i
    rw [formula]; simp [offset]
  · rintro (h|⟨⟨x,y⟩,h⟩)
    · exact missing h
    have eq (i : Idx) : bit true (x,y) i = atBit f i := (h i).symm
    have e := split true x y
    rw [eq,eq,eq] at e
    exact Bool.false_ne_true e

theorem endpoints : ∀ x y, bit false (x,y) 4 = bit true (x,y) 4 ∧
    bit false (x,y) 39 = bit true (x,y) 39 := by decide +kernel

end Visibility.Switch
#print axioms Visibility.Switch.disjoint
#print axioms Visibility.Switch.involution
#print axioms Visibility.Switch.samePairs
#print axioms Visibility.Switch.split
#print axioms Visibility.Switch.oppositeMembership
#print axioms Visibility.Switch.endpoints
