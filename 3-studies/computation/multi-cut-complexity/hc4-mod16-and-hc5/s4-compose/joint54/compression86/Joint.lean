import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace Repair2709
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K

-- The restriction to zero first readings lands in the projected nullspace
-- of the first bank. The codomain can store every matrix at once.
theorem commonLift {n m d k : Nat}
    (Y : B n →ₗ[K] B m) (P : B n →ₗ[K] B d) (X : B 32 →ₗ[K] B n)
    (F : B d →ₗ[K] B k) (Q : B 32 →ₗ[K] B k)
    (h : ∀ x, Y (X x) = 0 → Q x = F (P (X x))) :
    finrank K ((LinearMap.ker (Y.comp X)).map Q) ≤
    finrank K ((LinearMap.ker Y).map P) := by
  let A := (LinearMap.ker Y).map P
  have sub : (LinearMap.ker (Y.comp X)).map Q ≤ A.map F := by
    rintro _ ⟨x,hx,rfl⟩
    have hz : Y (X x) = 0 := LinearMap.mem_ker.mp hx
    exact ⟨_,⟨X x,LinearMap.mem_ker.mpr hz,rfl⟩,(h x hz).symm⟩
  exact le_trans (Submodule.finrank_mono sub) (Submodule.finrank_map_le F A)

-- Multiple right factors, all seen through one fixed P X.
theorem stack {n m d : Nat} (Y : B n →ₗ[K] B m)
    (P : B n →ₗ[K] B d) (X : B 32 →ₗ[K] B n)
    (F : Fin 15 → B d →ₗ[K] B 32) (Q : Fin 15 → B 32 →ₗ[K] B 32)
    (h : ∀ i x, Y (X x) = 0 → Q i x = F i (P (X x))) :
    finrank K ((LinearMap.ker (Y.comp X)).map (LinearMap.pi Q)) ≤
    finrank K ((LinearMap.ker Y).map P) := by
  let A := (LinearMap.ker Y).map P
  have sub : (LinearMap.ker (Y.comp X)).map (LinearMap.pi Q) ≤
      A.map (LinearMap.pi F) := by
    rintro _ ⟨x,hx,rfl⟩
    have hz : Y (X x) = 0 := LinearMap.mem_ker.mp hx
    exact ⟨_,⟨X x,LinearMap.mem_ker.mpr hz,rfl⟩,funext fun i => (h i x hz).symm⟩
  exact le_trans (Submodule.finrank_mono sub) (Submodule.finrank_map_le _ _)

-- One affine family of three varying columns. If they agree modulo a
-- fixed plane at three indices and each bit varies, all eight agree.
theorem vary (a b c : Bool) (f : Bool → B 6)
    (diff : a ≠ b ∨ a ≠ c) (ha : f a = 0) (hb : f b = 0) (hc : f c = 0) :
    ∀ t, f t = 0 := by
  cases a <;> cases b <;> cases c <;> intro t <;> cases t <;> simp_all

theorem affineFourth (a b c x y z : K) (ha : a + x = 0) (hb : b + y = 0)
    (hc : c + z = 0) : (a+b+c) + (x+y+z) = 0 := by
  calc
    _ = (a+x)+(b+y)+(c+z) := by ac_rfl
    _ = 0 := by rw [ha,hb,hc,add_zero,add_zero]

#print axioms commonLift
#print axioms stack
#print axioms vary
#print axioms affineFourth
end Repair2709
