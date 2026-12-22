import RawInterchange

/-! The other two order tests are used only to enter the earlier
three-pair classification. Reversibility and all triangle rotations
are already consequences. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def OtherOrders (f : Rules) := ∀ y,
  f 0 (f 2 y) ≠ f 2 (f 0 y) ∧ f 1 (f 2 y) ≠ f 2 (f 1 y)

def machine (r : Tests f x) (p : OtherOrders f) : Machine where
  P := f 0
  Q := f 1
  R := f 2
  p := covers r 0
  q := covers r 1
  r := covers r 2
  repeats y := by
    have a (i) (e : f i (f i y) = y) := r.rep i ⟨y,all_slots r y⟩ (Subtype.ext e)
    exact ⟨a 0,a 1,a 2⟩
  persists y := by
    have a (z) : f 0 (f 1 (f 2 z)) ≠ z :=
      fun e => (r.tri ⟨z,all_slots r z⟩).1 (Subtype.ext e)
    have b (z) : f 1 (f 0 (f 2 z)) ≠ z :=
      fun e => (r.tri ⟨z,all_slots r z⟩).2.1 (Subtype.ext e)
    exact ⟨a y,b y,fun e => b _ (congrArg (fun t => f 1 (f 0 t)) e),
      fun e => a _ (congrArg (fun t => f 0 (f 1 t)) e)⟩
  order y := by
    obtain ⟨z,rfl⟩ := (covers r 2).2.2 y
    exact fun e => (r.tri ⟨z,all_slots r z⟩).2.2 (Subtype.ext e)
  pr y := (p y).1
  qr y := (p y).2

theorem agrees (r : Tests f x) (p : OtherOrders f) (y : X) (w : Path) :
    Joint.actual (machine r p) y w = run f y w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [Joint.actual,ih]
    rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl <;> rfl

theorem composed (r : Tests f x) (p : OtherOrders f) : Reuse (machine r p) x := by
  unfold Reuse
  simp only [agrees]
  exact r.reuse

theorem from_machine {m : Machine} (r : Reuse m x) : Tests (step m) x := by
  have h (w : Path) : run (step m) x w = Joint.actual m x w := by
    induction w with
    | nil => rfl
    | cons i w ih => exact congrArg (step m i) ih
  refine ⟨fun i y => projection m i _,fun i y e => square m i _ (congrArg Subtype.val e),
    fun y => ?_,by simp only [h]; exact r⟩
  exact ⟨fun e => (m.persists y.val).1 (congrArg Subtype.val e),
    fun e => (m.persists y.val).2.1 (congrArg Subtype.val e),
    fun e => m.order (m.R y.val) (congrArg Subtype.val e)⟩

#print axioms machine
#print axioms agrees
#print axioms composed
#print axioms from_machine
end TwistStudy.Memory.React.Formation.Raw
