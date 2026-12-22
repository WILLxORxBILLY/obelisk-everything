import Std

/-!
Six original profiles in a 16-element comparison algebra. The two planes
use the binary determinant as their dual pairing (swap the two coordinates
of the second plane for the usual dot-product presentation). Moving every
nonzero profile is weaker than preserving originality under every symmetry.
-/
set_option autoImplicit false
namespace Six

abbrev U := Bool × Bool
abbrev W := U × U
def o : U := (false,false)
def zero : W := (o,o)
def plus (a b : U) : U := (xor a.1 b.1, xor a.2 b.2)
def join (a b : W) : W := (plus a.1 b.1, plus a.2 b.2)
def det (a b : U) : Bool := xor (a.1 && b.2) (a.2 && b.1)
def test (a b : W) : Bool := xor (det a.1 b.2) (det a.2 b.1)

def turn (p : U) : U := (p.2, xor p.1 p.2)
def rot (x : W) : W := (turn x.1,turn x.2)
def step (x : W) : W := (turn x.2,turn x.1)

def node : Fin 6 → W
  | 0 => ((true,false),o)
  | 1 => (o,(false,true))
  | 2 => ((true,true),o)
  | 3 => (o,(true,false))
  | 4 => ((false,true),o)
  | 5 => (o,(true,true))

theorem form :
    (∀ x : W, test x x = false) ∧
    (∀ x y : W, test x y = test y x) ∧
    (∀ x y z : W, test (join x y) z = xor (test x z) (test y z)) := by
  simp only [W,U,Prod.forall]
  decide +kernel

/-- The six old probes separate all sixteen profiles. -/
theorem separated :
    ∀ x y : W, (∀ i, test x (node i) = test y (node i)) → x = y := by
  simp only [W,U,Prod.forall]
  decide +kernel

/-- Each profile is a sum of just two originals, allowing repeated inputs.
Even each original has an expression not mentioning itself. -/
theorem generated :
    ∀ x : W, ∃ i j, node i ≠ x ∧ node j ≠ x ∧ join (node i) (node j) = x := by
  simp only [W,U,Prod.forall]
  decide +kernel

theorem cycle :
    (∀ i j, node i = node j → i = j) ∧
    (∀ i j, test (node i) (node j) = true ↔ i + 1 = j ∨ j + 1 = i) ∧
    (∀ i j, test (node i) (node j) = true →
      ∀ k, join (node i) (node j) ≠ node k) := by
  decide +kernel

theorem bipartite :
    ∀ i j, test (node i) (node j) = true →
    decide ((node i).1 = o) ≠ decide ((node j).1 = o) := by decide +kernel

def Preserves (f : W → W) : Prop :=
  (∀ x y, test (f x) (f y) = test x y) ∧
  (∀ x y, f (join x y) = join (f x) (f y))

/-- One order-three permutation preserves comparison, composition and
the original set, and moves every nonzero member of the whole algebra. -/
theorem no_preferred :
    Preserves rot ∧ (∀ x, rot (rot (rot x)) = x) ∧
    (∀ x, x ≠ zero → rot x ≠ x) ∧ (∀ i, rot (node i) = node (i+4)) := by
  unfold Preserves
  simp only [W,U,Prod.forall]
  decide +kernel

/-- The original vertices themselves are transitive under the six-step cycle. -/
theorem vertex_transitive :
    Preserves step ∧ (∀ i, step (node i) = node (i+1)) ∧
    (∀ x, step (step (step (step (step (step x))))) = x) := by
  unfold Preserves
  simp only [W,U,Prod.forall]
  decide +kernel

end Six
#print axioms Six.form
#print axioms Six.separated
#print axioms Six.generated
#print axioms Six.cycle
#print axioms Six.bipartite
#print axioms Six.no_preferred
#print axioms Six.vertex_transitive
