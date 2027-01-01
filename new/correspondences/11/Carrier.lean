import Std
namespace Carrier
set_option maxRecDepth 10000
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 8192
set_option synthInstance.maxHeartbeats 2000000
abbrev C := Fin 3
abbrev Row := C × C
abbrev Tri := C × C × C
def L : Tri → Tri | (a,b,c) => (a+a-b,a,c)
def R : Tri → Tri | (a,b,c) => (a,b+b-c,b)
def p (w : Tri) := R (R (L w))
def q (w : Tri) := L (R (R w))
def d (w : Tri) := p (p w)
def cmp : Tri → Bool × Bool × Bool
 | (a,b,c) => (a != b,b != c,a != c)
def drive (s : Bool) (w : Tri) :=
 let f := if s then R else L
 f (f (L w))
theorem toggle (s : Bool) (w : Tri) :
    drive s w = (if s then p w else w) := by rcases w with ⟨a,b,c⟩; decide +revert +kernel
theorem quaternion (w : Tri) :
    q (q w) = d w ∧ p (q w) = d (q (p w)) ∧ d (d w) = w ∧ cmp (d w) = cmp w := by
  rcases w with ⟨a,b,c⟩; decide +revert +kernel
def flip (a : Bool) (x : C) := if a then 2 else x
def state (a b : Bool) : Tri × Tri :=
 ((flip a 0,flip a 0,1),(flip b 1,flip b 1,0))
def detect (s : Tri × Tri) :=
 (s.1.1 != s.2.2.2, s.1.2.2 != s.2.1)
def mark (s : Tri × Tri) :=
 let c := s.1.2.2+s.1.2.2-s.2.1
 (s.1.2.1+s.1.2.1-c == s.2.2.2)
theorem panel (a b : Bool) :
    detect (state a b) = (a,b) ∧ mark (state a b) = (a ^^ b) ∧
    (d (state a b).1,(state a b).2) = state (!a) b ∧
    ((state a b).1,d (state a b).2) = state a (!b) := by
  decide +revert +kernel
def X (v : Row) : Row := (2*v.1+v.2,v.1+v.2)
def Y (v : Row) : Row := (v.1+v.2,v.1+2*v.2)
def neg (v : Row) : Row := (-v.1,-v.2)
def A (i : Fin 4) (v : Row) : Row :=
 if i=0 then v else if i=1 then X v else if i=2 then Y v else Y (X v)
def back (i : Fin 4) (v : Row) : Row := if i=0 then v else neg (A i v)
theorem signed (i j : Fin 4) (v : Row) :
    A i (back i v) = v ∧ back i (A i v) = v ∧
    (i ≠ j → A j (back i v) = neg (A i (back j v)) ∧
      back j (A i v) = neg (back i (A j v))) := by
  rcases v with ⟨a,b⟩; decide +revert +kernel
-- Partial implementation of a central extension on an item must not identify
-- either square with an observed nontrivial central involution at a fixed point.
theorem fixed {T : Type} (u z : T → T) (h : ∀ x, u (u x) = z x)
    (x : T) (m : z x ≠ x) : u x ≠ x := by
  intro e
  exact m (by rw [← h x, e, e])
-- Every continued computation with only the adjoint interface collapses z.
theorem collapse {T : Type} (f g z : T → T)
    (eq : ∀ x, g (f x) = f (g x)) (law : ∀ x, g (f x) = z (f (g x)))
    (onto : ∀ y, ∃ x, f (g x) = y) (y : T) : z y = y := by
  obtain ⟨x,rfl⟩ := onto y
  exact (law x).symm.trans (eq x)
#print axioms toggle
#print axioms quaternion
#print axioms panel
#print axioms signed
#print axioms fixed
#print axioms collapse
-- At a positive sum the two orbit tags merge by the same affine
-- update as the refinement constraint. The contradiction is preserved.
theorem reduce (p q a b m : Bool) :
    ((p ^^ q ^^ m) ^^ (a ^^ b ^^ m)) = ((p ^^ a) ^^ (q ^^ b)) := by
  decide +revert +kernel
-- Values on four independent hitting shifts determine the sum. The
-- successive polar terms are one, zero, one respectively.
theorem fifth (a b c d : Bool) :
    ¬ (a = true ∧ b = true ∧ c = true ∧ d = true ∧
       (a ^^ b ^^ true ^^ c ^^ false ^^ d ^^ true) = true) := by
  decide +revert +kernel
-- The left actor consumes the second coordinate of the visible square.
abbrev Vertex := Bool × Bool × Bool
def left (x : Vertex) : Vertex := (!x.1,x.2.1,x.2.2 ^^ x.2.1)
def right (x : Vertex) : Vertex := (x.1,!x.2.1,x.2.2)
def minus (x : Vertex) : Vertex := (x.1,x.2.1,!x.2.2)
theorem square (i j s : Bool) :
    let x := (i,j,s)
    left (left x) = x ∧ right (right x) = x ∧
    left (right x) = minus (right (left x)) ∧
    right (left (right (left x))) = minus x := by
  decide +revert +kernel
#print axioms reduce
#print axioms fifth
#print axioms square
end Carrier
