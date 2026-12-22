import SharedProduct

/-! Put the C4 semidirect C4 control into the very same Machine type.
The repair below adds one parity bit to its endpoint. It costs extra
storage and does not turn that sixteen-state machine into a quaternion one. -/
namespace TwistStudy.Memory.Return
open Circuit
set_option maxHeartbeats 9000000
namespace Control
abbrev W := WithoutRenaming.G
def unpack (w : W) : X :=
  (⟨w.1.val%2 + 2*(w.2.val%2),by omega⟩,⟨w.1.val/2 + 2*(w.2.val/2),by omega⟩)
def pack (x : X) : W :=
  (⟨x.1.val%2 + 2*(x.2.val%2),by omega⟩,⟨x.1.val/2 + 2*(x.2.val/2),by omega⟩)
def move (g : W) (x : X) := unpack (WithoutRenaming.mul g (pack x))
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨x,h⟩ => ⟨x.1,x.2,h⟩⟩

def machine : Machine where
  P := move WithoutRenaming.A
  Q := move WithoutRenaming.B
  R := move WithoutRenaming.C
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

def raw (x : X) := panel (machine.T x) (machine.U x) (machine.S x)
  (machine.Q (machine.Q x)) (machine.R (machine.R x))
def lengthBit (i : Fin 5) := ((panel 3 3 2 2 2 i : Nat)%2 == 1)
theorem minimum (x : X) :
    raw x 0 = raw x 3 ∧ ¬ Reads (raw x) tri ∧
    Reads (fun i => (raw x i,lengthBit i)) tri ∧
    ∀ (Y : Type) (tag : Fin 5 → Y), Reads (fun i => (raw x i,tag i)) tri → tag 0 ≠ tag 3 := by
  have eq : raw x 0 = raw x 3 := (by decide +kernel : ∀ y, raw y 0 = raw y 3) x
  have ne : tri 0 ≠ tri 3 := by decide
  have e : lengthBit = tri := funext (by decide)
  rw [e]
  exact ⟨eq,fun h => ne ((fibres _ _).mp h _ _ eq),
    (repair _ _ _).mpr (fun _ _ _ n => n),fun _ _ h => (repair _ _ _).mp h _ _ eq ne⟩

theorem failure : ¬ machine.Test ∧ ¬ machine.Regular :=
  have n : ¬ machine.Test := fun h => (minimum (0,0)).2.1 (h (0,0))
  ⟨n,fun h => n (machine.regular_iff.mpr h)⟩
#print axioms machine
#print axioms minimum
#print axioms failure
end Control
end TwistStudy.Memory.Return
