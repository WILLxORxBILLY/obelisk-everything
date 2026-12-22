import RegularReturn

/-! Link the sixteen histories to an eight-class product by an explicit
marked regular action. The link is an operational choice. The history
test by itself never inspects a bulk cochain. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Return
set_option maxHeartbeats 10000000

-- Use the existing G labels for both candidate direct products.
def index (g : G) : E := ([0,1,4,5,2,3,6,7] : List E)[g.val%8]!
def combine (t : Bool) (g h : G) : G :=
  ⟨(toQ (prod t (index g) (index h))).val + 8*((aa g + aa h)%2),by omega⟩

theorem product :
    (∀ g h, combine true g h = gmul g h) ∧
    (∀ t g h, index (combine t g h) = prod t (index g) (index h) ∧
      aa (combine t g h) = (aa g + aa h)%2) ∧
    (∀ g h, index g = index h → aa g = aa h → g = h) ∧
    (∀ u : E, ∀ k : Fin 2, ∃ g, index g = u ∧ aa g = k.val) := by decide +kernel

def output (t : Bool) (g : G) := panel
  (combine t a (combine t b (combine t c g))) (combine t b (combine t a (combine t c g)))
  (combine t a (combine t a g)) (combine t b (combine t b g)) (combine t c (combine t c g))

-- With an independent parity coordinate, triangle vs repeat alone
-- works even in D × C2. There BB and CC fail repeat persistence.
theorem parity_control (t : Bool) (g : G) :
    Reads (output t g) tri ∧
    (output t g 2 = output t g 3 ↔ t = true) ∧
    (output t g 3 ≠ g ↔ t = true) ∧ (output t g 4 ≠ g ↔ t = true) := by
  have p : ∀ t g, Apart (output t g 0) (output t g 1) (output t g 2)
      (output t g 3) (output t g 4) := by unfold Apart; decide +kernel
  refine ⟨(panel_iff _ _ _ _ _).mpr (p t g),?_⟩
  revert t g; decide +kernel

namespace Machine
def Uses (m : Machine) (t : Bool) :=
  ∃ f : G → X, (∀ y, ∃ g, f g = y) ∧ (∀ i j, f i = f j → i = j) ∧
    ∀ g, m.P (f g) = f (combine t a g) ∧ m.Q (f g) = f (combine t b g) ∧
      m.R (f g) = f (combine t c g)

theorem uses_iff (m : Machine) (t : Bool) : m.Uses t ↔ m.Test ∧ t = true := by
  cases t
  · have no : ¬ m.Uses false := by
      rintro ⟨f,_,_,p⟩
      apply (m.repeats (f 0)).2.1
      rw [(p 0).2.1,(p _).2.1]
      rfl
    simp [no]
  · simp only [Uses,product.1,regular_iff,Regular,Acts,and_true]

theorem forced (m : Machine) (h : m.Test) (t : Bool) : m.Uses t ↔ Round t := by
  rw [uses_iff,round_iff,and_iff_right h]

theorem history_iff (m : Machine) : m.Test ↔ ∃ t, m.Uses t := by
  simp only [uses_iff]
  exact ⟨fun h => ⟨true,h,rfl⟩,fun ⟨_,h,_⟩ => h⟩
end Machine

-- Non-vacuity on all sixteen preparations, with the same projection.
def state (g : G) : X := (⟨g.val%4,by omega⟩,⟨g.val/4,by omega⟩)
def name (x : X) : G := ⟨x.1.val+4*x.2.val,by omega⟩
def step (g : G) (x : X) := state (gmul g (name x))
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨x,h⟩ => ⟨x.1,x.2,h⟩⟩

def example16 : Machine where
  P := step a
  Q := step b
  R := step c
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

theorem realized : example16.Test := by
  apply example16.regular_iff.mpr
  exact ⟨state,by unfold Machine.Acts; decide +kernel⟩

#print axioms product
#print axioms parity_control
#print axioms Machine.uses_iff
#print axioms Machine.forced
#print axioms Machine.history_iff
#print axioms realized
end TwistStudy.Memory.Return
