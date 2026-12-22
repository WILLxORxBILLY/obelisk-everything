import HistoryCost

/-! Sharpness. The second asymmetric control uses the generalized
quaternion group of order sixteen. The visible bits record the two
exponents modulo two. The hidden slot holds the high rotation bits. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

set_option maxHeartbeats 18000000
set_option synthInstance.maxSize 4096
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨p,h⟩ => ⟨p.1,p.2,h⟩⟩

namespace Long
def rot (a : X) := a.1.val%2 + 2*a.2.val
def mul (a b : X) : X :=
  let p := a.1.val / 2
  let q := b.1.val / 2
  let n := (rot a + (if p = 0 then rot b else 8-rot b) + 4*p*q)%8
  (⟨n%2 + 2*((p+q)%2),by omega⟩,⟨n/2,by omega⟩)

theorem laws : (∀ a b c, mul (mul a b) c = mul a (mul b c)) ∧
    (∀ a b c, mul a c = mul b c → a = b) := by decide +kernel

def machine : Machine where
  P := mul (1,0)
  Q := mul (2,0)
  R := mul (3,0)
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

theorem right (w : Path) (x : X) :
    act machine w x = mul (act machine w (0,0)) x := by
  induction w with
  | nil => exact (by decide +kernel : ∀ y, y = mul (0,0) y) _
  | cons i w ih =>
    change step machine i (act machine w x) = mul (step machine i (act machine w (0,0))) _
    rw [ih]
    exact (by decide +kernel : ∀ i a b,
      step machine i (mul a b) = mul (step machine i a) b) _ _ _

theorem reuse (x : X) : Reuse machine x := by
  apply reusable
  intro u v y e z
  change act machine u y = act machine v y at e
  change act machine u z = act machine v z
  rw [right u y,right v y] at e
  rw [right u z,right v z,laws.2 _ _ _ e]

theorem bad : ¬machine.Regular := by
  intro ok
  have e := (same machine (machine.regular_iff.mpr ok) (0,0) [2] [0,1]).mp (by decide)
  exact (by decide : home [2] ≠ home [0,1]) e

theorem difference : Swap machine 0 1 [0,0] ∧ ¬CentralTwo machine [0,0] := by
  refine ⟨by unfold Swap; decide +kernel,fun c => ?_⟩
  exact (by decide : act machine [0,0] (act machine [0,0] (0,0)) ≠ (0,0)) (c.1 _)
end Long

theorem witnesses (x : X) :
    (Reuse example16 x ∧ Swap example16 0 1 [0,0] ∧ Exact example16 x [0,0] 1) ∧
    (Reuse Control.machine x ∧ Swap Control.machine 0 1 [0,0] ∧
      Exact Control.machine x [0,0] 2) ∧
    (Reuse Long.machine x ∧ Swap Long.machine 0 1 [0,0] ∧
      Exact Long.machine x [0,0] 4) := by
  have a := reuse_test realized x
  have b := reusable Rival.uniform_control x
  have c := Long.reuse x
  have h : Swap example16 0 1 [0,0] := by unfold Swap; decide +kernel
  have l : Swap Control.machine 0 1 [0,0] := by unfold Swap; decide +kernel
  have ct : CentralTwo Control.machine [0,0] := by unfold CentralTwo; decide +kernel
  exact ⟨⟨a,h,small a ((works_iff a h).mpr (example16.regular_iff.mp realized))⟩,
    ⟨b,l,medium b Control.failure.2 l ct⟩,
    c,Long.difference.1,large c Long.bad Long.difference.1 Long.difference.2⟩

#print axioms Long.laws
#print axioms Long.machine
#print axioms Long.reuse
#print axioms Long.difference
#print axioms witnesses
#print axioms Long.right
#print axioms Long.bad
end TwistStudy.Memory.React
