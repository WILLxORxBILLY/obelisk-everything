import Std
set_option autoImplicit false
namespace Core

structure System where
  S : Type
  A : Type
  read : S → A
  join : S → S → S

def RightCongruence (T : System) : Prop :=
  ∀ x y z, T.read x = T.read y → T.read (T.join x z) = T.read (T.join y z)

def Congruence (T : System) : Prop :=
  ∀ x x' y y', T.read x = T.read x' → T.read y = T.read y' →
    T.read (T.join x y) = T.read (T.join x' y')

theorem induced_right (T : System) (h : RightCongruence T)
    {x x' z : T.S} (hx : T.read x = T.read x') :
    T.read (T.join x z) = T.read (T.join x' z) := by
  exact h x x' z hx

theorem induced_full (T : System) (h : Congruence T)
    {x x' y y' : T.S} (hx : T.read x = T.read x') (hy : T.read y = T.read y') :
    T.read (T.join x y) = T.read (T.join x' y') := by
  exact h x x' y y' hx hy

theorem hidden (T : System) (x y z : T.S)
    (_same : T.read x = T.read y)
    (different : T.read (T.join x z) ≠ T.read (T.join y z)) :
    x ≠ y := by
  intro e
  apply different
  rw [e]

theorem summary_separates
    (T : System) (M : Type) (summary : T.S → M)
    (combine : M → M → M) (out : M → T.A)
    (_read_ok : ∀ x, out (summary x) = T.read x)
    (join_ok : ∀ x z, out (combine (summary x) (summary z)) =
      T.read (T.join x z))
    (x y z : T.S) (_same : T.read x = T.read y)
    (different : T.read (T.join x z) ≠ T.read (T.join y z)) :
    summary x ≠ summary y := by
  intro e
  apply different
  rw [← join_ok x z, ← join_ok y z, e]

abbrev Three : System where
  S := Fin 3
  A := Bool
  read := fun x => x == 2
  join := fun x y => if x == 1 && y == 2 then 2 else 0

theorem three_witness :
    Three.read (0 : Fin 3) = Three.read (1 : Fin 3) ∧
    Three.read (Three.join (0 : Fin 3) (2 : Fin 3)) ≠ Three.read (Three.join (1 : Fin 3) (2 : Fin 3)) := by
  decide +kernel

theorem right_congruence_fails :
    ¬ (∀ x y z : Fin 3, Three.read x = Three.read y →
      Three.read (Three.join x z) = Three.read (Three.join y z)) := by
  intro h
  have q := h (0 : Fin 3) 1 2 (by decide)
  simp [Three] at q

#print axioms induced_right
#print axioms induced_full
#print axioms hidden
#print axioms summary_separates
#print axioms three_witness
#print axioms right_congruence_fails
end Core
