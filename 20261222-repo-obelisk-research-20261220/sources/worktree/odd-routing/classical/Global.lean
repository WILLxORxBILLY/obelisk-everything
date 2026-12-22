import Conflict
/-! A reduction reads a state and commutes with every named update.
This permits different output types and arbitrarily many reductions.
Context selection reads a subset of the joint assignment. -/
namespace Joint
open Shared Spare ObeliskV6.Bridges.ReturnRecovery
variable {X Y Z I : Type} {m : Device X} {a : Device Y}
structure Reduction (m : Device X) (a : Device Y) where
  get : X → Y
  start : get m.start = a.start
  visible : ∀ x, a.showV (get x) = m.showV x
  step : ∀ x b, get (m.step x b) = a.step (get x) b

theorem later (r : Reduction m a) (x : X) (w : W) :
    r.get (run m.step x w) = run a.step (r.get x) w := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih => exact (ih _).trans (congrArg (fun y => run a.step y w) (r.step x b))

theorem trajectory (r : Reduction m a) (w : W) : r.get (read m w) = read a w := by
  unfold Shared.read
  rw [later,r.start]

variable {Y' : I → Type} {d : ∀ i, Device (Y' i)}
def joint (r : ∀ i, Reduction m (d i)) (x : X) : ∀ i, Y' i := fun i => (r i).get x
theorem allWords (r : ∀ i, Reduction m (d i)) (x : X) (w : W) :
    joint r (run m.step x w) = fun i => run (d i).step (joint r x i) w := by
  funext i
  exact later (r i) x w

theorem jointMinimum (r : ∀ i, Reduction m (d i)) (f : X → Z) :
    Decode f (joint r) ↔ ∀ i, Decode f (r i).get := by
  constructor
  · intro h i
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact congrFun ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e) i
  · intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact funext fun i => (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h i) x y e

def restriction (C : I → Prop) (p : ∀ i, Y' i) := fun i : {i // C i} => p i.val
theorem commonValues (r : ∀ i, Reduction m (d i)) (x : X) (C D : I → Prop)
    (i : I) (h : C i) (k : D i) :
    restriction C (joint r x) ⟨i,h⟩ = restriction D (joint r x) ⟨i,k⟩ := rfl

theorem preservedComparison (r : ∀ i, Reduction m (d i)) (i : I)
    (x : X) (u v : W)
    (sep : run (d i).step (joint r x i) u ≠ run (d i).step (joint r x i) v) :
    joint r (run m.step x u) ≠ joint r (run m.step x v) := by
  refine fun e => sep ?_
  rw [allWords,allWords] at e
  exact congrFun e i

def first : Reduction (enlarged 3) Q := ⟨plain,rfl,fun _ => rfl,fun _ _ => rfl⟩
def other : Reduction (enlarged 3) second := ⟨twist,rfl,fun _ => rfl,hom⟩
def both (x : Big) := (plain x,twist x)
def recover (p : Cell × Half) : Big :=
  (p.1,⟨p.2.2.val + if p.1.2 = p.2.1.2 then 0 else 2,by split <;> omega⟩)
theorem recovered (x : Big) : recover (both x) = x := by
  have e : ∀ i j : V, ∀ k : Fin 4, recover (both ((i,j),k)) = ((i,j),k) := by decide +kernel
  exact e x.1.1 x.1.2 x.2
theorem lossless : Decode both id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (recovered x).symm.trans ((congrArg recover e).trans (recovered y))
theorem exactCost (f : Big → Z) :
    (Decode f plain ∧ Decode f twist) ↔ ∀ x y, f x = f y → x = y := by
  constructor
  · rintro ⟨h,k⟩ x y e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp lossless x y
    exact Prod.ext ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp k x y e)
  · intro h
    constructor <;> apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr <;>
      intro x y e <;> rw [h x y e]
end Joint
