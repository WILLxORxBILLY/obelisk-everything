import Std
/- Standalone arithmetic of the witness family, in coordinates 1,2,4,8.
   The abstract packing and equality proofs are in Theorems.md. -/
set_option autoImplicit false
namespace Six
abbrev W := Bool × Bool × Bool × Bool
def add (x y : W) : W :=
  (xor x.1 y.1,xor x.2.1 y.2.1,xor x.2.2.1 y.2.2.1,xor x.2.2.2 y.2.2.2)
def Q (x : W) :=
  (x.1 && x.2.1) ^^ (x.2.1 && x.2.2.1) ^^ (x.2.2.1 && x.2.2.2)
def dot (c x : W) :=
  (c.1 && x.1) ^^ (c.2.1 && x.2.1) ^^ (c.2.2.1 && x.2.2.1) ^^ (c.2.2.2 && x.2.2.2)
def polar (x y : W) := Q (add x y) ^^ Q x ^^ Q y
def value (c : W) (b : Bool) (x : W) := Q x ^^ dot c x ^^ b
def pt : Fin 6 → W
 | 0 => (false,false,false,false)
 | 1 => (true,false,false,false)
 | 2 => (false,true,false,false)
 | 3 => (false,false,true,false)
 | 4 => (false,false,false,true)
 | 5 => (true,true,true,true)
theorem odd (c : W) (b : Bool) :
    let f := fun i => value c b (pt i)
    (f 0 ^^ f 1 ^^ f 2 ^^ f 3 ^^ f 4 ^^ f 5) = true := by
  rcases c with ⟨_|_,_|_,_|_,_|_⟩ <;> cases b <;> decide

def delta : Fin 6 → W
 | 0 => pt 5
 | 1 => pt 1
 | 2 => pt 2
 | 3 => pt 3
 | 4 => pt 4
 | 5 => pt 0
theorem single_omission : ∀ i j : Fin 6, value (delta i) (decide (i ≠ 0)) (pt j) = decide (i ≠ j) := by
  decide

theorem impossible (c : W) (b : Bool) (h : ∀ j, value c b (pt j) = true) : False := by
  have u := odd c b
  simp [h] at u

-- This proof uses only parity of the six residual bits and the correction at a seventh.
theorem opposite (a b c d e f h : Bool) (bad : (a ^^ b ^^ c ^^ d ^^ e ^^ f) = true) :
    (a ^^ b ^^ c ^^ h) ≠ (d ^^ e ^^ f ^^ h) := by
  revert bad
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases h <;> decide

-- An affine relation in the lifted address space yields a binary contradiction exactly when its last bit differs.
theorem parity_shift (t a b c d : Bool) :
    ((a ^^ t) ^^ (b ^^ t) ^^ (c ^^ t) ^^ (d ^^ t)) = (a ^^ b ^^ c ^^ d) := by
  cases t <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms odd
#print axioms single_omission
#print axioms impossible
#print axioms opposite
#print axioms parity_shift
end Six

namespace Six
-- The ten partitions are indexed by the two members other than A on A's side.
def tri : Fin 10 → Fin 6 × Fin 6 × Fin 6 × Fin 6 × Fin 6
  | 0 => (1,2,3,4,5)
  | 1 => (1,3,2,4,5)
  | 2 => (1,4,2,3,5)
  | 3 => (1,5,2,3,4)
  | 4 => (2,3,1,4,5)
  | 5 => (2,4,1,3,5)
  | 6 => (2,5,1,3,4)
  | 7 => (3,4,1,2,5)
  | 8 => (3,5,1,2,4)
  | 9 => (4,5,1,2,3)
def triple (a b c : Fin 6) := add (add (pt a) (pt b)) (pt c)
def newPt (i : Fin 10) := triple 0 (tri i).1 (tri i).2.1
def predicted (a b c : Fin 6) := true ^^ Q (pt a) ^^ Q (pt b) ^^ Q (pt c) ^^ Q (triple a b c)
set_option maxRecDepth 4096 in
theorem ten : ∀ i : Fin 10,
    let (a,b,c,d,e) := tri i
    newPt i = triple c d e ∧ predicted 0 a b ≠ predicted c d e ∧
    (∀ j : Fin 6, newPt i ≠ pt j) ∧ (∀ j : Fin 10, newPt i = newPt j → i = j) := by
  decide

theorem seventh (x : W) : (∃ j : Fin 6, x = pt j) ∨ (∃ i : Fin 10, x = newPt i) := by
  rcases x with ⟨_|_,_|_,_|_,_|_⟩ <;> decide

theorem separated (x : W) (h : ∀ y, polar x y = false) : x = pt 0 := by
  have h1 := h (pt 1)
  have h2 := h (pt 2)
  have h3 := h (pt 3)
  have h4 := h (pt 4)
  clear h
  revert h1 h2 h3 h4
  rcases x with ⟨_|_,_|_,_|_,_|_⟩ <;> decide
#print axioms ten
#print axioms seventh
#print axioms separated
end Six
