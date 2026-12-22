import Incidence
namespace Incidence.Net
variable (N : Net)

-- All four incidences are positive tests on existing records.
def partner (x y : N.Point) := N.links x y ∧
  ∀ a b, N.links x a → N.links y b → N.links a b
def sameRow (a b : N.Point) := ∀ t, N.links a t ↔ N.links b t

-- The common neighbors of every neighbor of x are precisely its covers.
theorem two (x z : N.Point) :
    (∀ t, N.links x t → N.links t z) ↔ N.covered x z :=
  ⟨fun h t e => N.flip (h t e),fun h t e => N.flip (h t e)⟩

-- The return test uses only x and existing incidences.
theorem three (x z : N.Point) :
    (∀ a, N.covered x a → N.links a z) ↔ N.links x z :=
  ⟨fun h => h x (N.self x),fun h _ k => k z h⟩

theorem reciprocal {x y : N.Point} (h : N.partner x y) : N.partner y x :=
  ⟨N.flip h.1,fun a b p q => N.flip (h.2 b a q p)⟩

theorem least (x y : N.Point) : N.partner x y ↔
    N.links x y ∧ ∀ a, N.links x a → N.covered y a :=
  ⟨fun h => ⟨h.1,fun a p b q => h.2 a b p q⟩,
   fun h => ⟨h.1,fun a b p q => h.2 a p b q⟩⟩

theorem represent (x y : N.Point) :
    N.partner x y ↔ ∀ a, N.links x a ↔ N.covered y a := by
  rw [N.least]
  exact ⟨fun h a => ⟨h.2 a,fun p => N.flip (p x (N.flip h.1))⟩,
    fun h => ⟨(h y).mpr (N.self _),fun a => (h a).mp⟩⟩

theorem unique {x y z : N.Point} (h : N.partner x y) (k : N.partner x z) :
    N.sameRow y z :=
  fun t => ⟨(N.least x y |>.mp h).2 z k.1 t,(N.least x z |>.mp k).2 y h.1 t⟩

theorem returnRow {x y z : N.Point} (h : N.partner x y) (k : N.partner y z) :
    N.sameRow x z := N.unique (N.reciprocal h) k

theorem reverseOrder {x y a b : N.Point} (p : N.partner x y) (q : N.partner a b) :
    N.covered x a ↔ N.covered b y := by
  constructor
  · intro h
    exact ((N.represent a b).mp q y).mp (h y p.1)
  · intro h
    exact ((N.represent y x).mp (N.reciprocal p) a).mp (h a (N.flip q.1))

theorem apart (d : N.clean) {x y : N.Point} (p : N.partner x y)
    (z : N.Point) (a : N.links x z) (b : N.links y z) : False :=
  N.silent d z (p.2 z z a b)

theorem noFixed (d : N.clean) {x y : N.Point} (p : N.partner x y) :
    ¬ N.sameRow x y := fun e => N.silent d y ((e y).mp p.1)
end Incidence.Net
#print axioms Incidence.Net.three
#print axioms Incidence.Net.represent
#print axioms Incidence.Net.returnRow
#print axioms Incidence.Net.reverseOrder
