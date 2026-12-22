import Obelisk

namespace Cuts
-- A family of cuts can have unrelated carrier types. No ordering on the
-- cuts, step count, common chart, or dynamics is part of this theorem.
variable {W I : Type} {R : I → Type} (read : (i : I) → W → R i)

def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

inductive Chain (m : (i : I) → W → R i) : W → W → Prop where
  | stay (x) : Chain m x x
  | step {x y} (i : I) (h : m i x = m i y) : Chain m x y
  | join {x y z} (l : Chain m x y) (r : Chain m y z) : Chain m x z

def joint (x : W) := fun y => Chain read x y

theorem reverse {x y} (h : Chain read x y) : Chain read y x := by
  induction h with
  | stay a => exact .stay a
  | step i e => exact .step i e.symm
  | join _ _ p q => exact .join q p

theorem classes (x y : W) : joint read x = joint read y ↔ Chain read x y := by
  constructor
  · intro h
    change joint read x y
    rw [h]
    exact .stay _
  intro h
  funext z
  exact propext ⟨fun k => Chain.join (reverse read h) k,fun k => Chain.join h k⟩

theorem maximal {T : Type} (fact : W → T) :
    (∀ i, Rec (read i) fact) ↔ Rec (joint read) fact := by
  constructor
  · intro ok
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y eq
    have h := (classes read x y).mp eq
    clear eq
    induction h with
    | stay => rfl
    | step i e => exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (ok i) _ _ e
    | join _ _ a b => exact a.trans b
  intro ok i
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x y
    ((classes read x y).mpr (.step i e))

theorem attained (i : I) : Rec (read i) (joint read) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  exact fun x y e => (classes read x y).mpr (.step i e)

theorem survives (x y : W) :
    (∃ f : W → Prop, (∀ i, Rec (read i) f) ∧ f x ≠ f y) ↔ ¬ Chain read x y := by
  constructor
  · rintro ⟨f,h,d⟩ c
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      ((maximal read f).mp h) _ _ ((classes read x y).mpr c))
  intro h
  refine ⟨fun a => Chain read a y,?_,?_⟩
  · intro i
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    exact congrFun ((classes read a b).mpr (.step i e)) y
  · exact fun e => h (e.mpr (.stay y))

-- If the machine is not given the identity of a cut, the same decoder
-- must work on the union. No external choice of decoding time is free.
theorem unmarked {X Y : Type} (r : I → W → X) (t : W → Y) :
    Rec (fun p : I × W => r p.1 p.2) (fun p => t p.2) ↔
      ∀ i j x y, r i x = r j y → t x = t y := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h i j x y => h (i,x) (j,y),fun h a b => h a.1 b.1 a.2 b.2⟩

-- Both cuts can be nonconstant with no common nonconstant fact.
def axes (i : Bool) (x : Bool × Bool) := if i then x.1 else x.2

theorem transverse {Y : Type} (f : Bool × Bool → Y) (h : ∀ i, Rec (axes i) f)
    (x y : Bool × Bool) : f x = f y := by
  have a : Chain (R:=fun _ => Bool) axes x (x.1,y.2) := .step true rfl
  have b : Chain (R:=fun _ => Bool) axes (x.1,y.2) y := .step false rfl
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp
    ((maximal (R:=fun _ => Bool) axes f).mp h) _ _
    ((classes (R:=fun _ => Bool) axes x y).mpr (.join a b))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms reverse
#print axioms classes
#print axioms maximal
#print axioms attained
#print axioms survives
#print axioms unmarked
#print axioms transverse
end Cuts
