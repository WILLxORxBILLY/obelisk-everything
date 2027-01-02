import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel

namespace Obelisk.OneExtra
abbrev F := ZMod 2

/-- A factor that can be toggled by one of the admissible errors.
    Compare copies where that factor vanishes. -/
theorem toggle (d g g' r l h : Bool)
    (clean : h = (d && g) ^^ r)
    (error : h = ((!d) && g') ^^ r ^^ l) : h = r ^^ (d && l) := by
  cases d <;> cases r <;> cases l <;> simp_all

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : V →ₗ[F] V →ₗ[F] F) (q : V → F)
def polar (B : V →ₗ[F] V →ₗ[F] F) (q : V → F) : Prop :=
  ∀ x y, q (x+y) = q x + q y + B x y

/-- If the linear correction is fixed, comparing two invariant quadratic
    copies makes their clean displacement a radical vector. -/
theorem radical (hp : polar B q) (l : V →ₗ[F] F) (x y : V)
    (E : Set V) (full : Submodule.span F E = ⊤)
    (hx : ∀ e ∈ E, q (x+e) + l (x+e) = q x + l x)
    (hy : ∀ e ∈ E, q (y+e) + l (y+e) = q y + l y) :
    B (y-x) = 0 := by
  have h : E ⊆ LinearMap.ker (B (y-x)) := by
    intro e he
    have f (u : V) (hu : q (u+e) + l (u+e) = q u + l u) :
        q e + B u e + l e = 0 := by
      apply add_left_cancel (a := q u + l u)
      rw [hp, map_add] at hu
      calc
        _ = q u + q e + B u e + (l u + l e) := by abel
        _ = _ := by simpa using hu
    have h1 := f x (hx e he)
    have h2 := f y (hy e he)
    change e ∈ LinearMap.ker (B (y-x))
    rw [LinearMap.mem_ker, map_sub, LinearMap.sub_apply, sub_eq_zero]
    exact add_left_cancel (add_right_cancel (h2.trans h1.symm))
  have w := Submodule.span_le.mpr h
  rw [full] at w
  ext t
  exact LinearMap.mem_ker.mp (w (Submodule.mem_top : t ∈ (⊤ : Submodule F V)))

theorem correctedDifference (hp : polar B q)
    (symm : ∀ u v, B u v = B v u) (x y : V)
    (l r : V →ₗ[F] F) (lin : ∀ u, l u + B x u = r u)
    (hz : B (y-x) = 0) :
    (q y + l y) - (q x + l x) = q (y-x) + r (y-x) := by
  have z : B x (y-x) = 0 := by rw [symm, hz];rfl
  have t := hp x (y-x)
  rw [add_sub_cancel, z, add_zero] at t
  rw [← lin, z, add_zero, map_sub, t]
  abel

theorem radicalAdd (hp : polar B q) (r : V →ₗ[F] F) (x y : V) (h : B x = 0) :
    q (x+y) + r (x+y) = (q x + r x) + (q y + r y) := by
  rw [hp, map_add, h, LinearMap.zero_apply]
  abel

theorem twoPerCoset (m : Nat) (capacity : Nat) (bound : m + 1 ≤ 2 * capacity)
    (short : capacity ≤ 8) (size : 16 ≤ m) : False := by omega

#print axioms toggle
#print axioms radical
#print axioms correctedDifference
#print axioms radicalAdd
#print axioms twoPerCoset
end Obelisk.OneExtra
