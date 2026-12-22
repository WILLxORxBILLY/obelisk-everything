import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace Repair2709
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K

-- X stacks L and the relevant nonconstant coefficients.
-- G is the transpose of the shared L. A is the known S cross term.
theorem shared {ι : Type} {d : Nat} (X : B 32 →ₗ[K] B d)
    (G : B 6 →ₗ[K] B 32) (A : ι → B 32 →ₗ[K] B 6)
    (F : ι → B d →ₗ[K] B 32) (Q : ι → B 32 →ₗ[K] B 32)
    (fac : ∀ i x, Q i x = G (A i x) + F i (X x)) :
    ∃ W U : Submodule K (B 32), 32 ≤ finrank K W + d ∧ finrank K U ≤ 6 ∧
    ∀ i x, x ∈ W → Q i x = G (A i x) ∧ Q i x ∈ U ∧ (A i x = 0 → Q i x = 0) := by
  refine ⟨LinearMap.ker X,LinearMap.range G,?_,?_,?_⟩
  · have eq := LinearMap.finrank_range_add_finrank_ker X
    have h := Submodule.finrank_le (LinearMap.range X)
    simp only [B, finrank_pi, Fintype.card_fin] at eq h
    exact (show ∀ a b : Nat, a + b = 32 → a ≤ d → 32 ≤ b + d from by intros; omega) _ _ eq h
  · have h := LinearMap.finrank_range_le G
    simp only [B, finrank_pi, Fintype.card_fin] at h
    exact h
  · intro i x hx
    rw [fac,LinearMap.mem_ker.mp hx,map_zero,add_zero]
    exact ⟨rfl,⟨_,rfl⟩,fun h => by rw [h,map_zero]⟩

theorem example24 : ∃ W U : Submodule K (B 32), 32 ≤ finrank K W + 24 ∧
    finrank K U ≤ 6 ∧ ∀ (_i : Fin 15) x, x ∈ W →
    (0 : B 32) = 0 ∧ (0 : B 32) ∈ U ∧ ((0 : B 6) = 0 → (0 : B 32) = 0) :=
  shared (d:=24) (ι:=Fin 15) 0 0 (fun _ => 0) (fun _ => 0) (fun _ => 0)
    (by intro i x; simp)

-- A diagonal completion gives the 3 slopes in each product of lines.
-- Encode its six off-diagonal bits by row. The odd plane is normalized to 111.
def rows (e y : Nat) : Nat × Nat × Nat :=
  ((y &&& 1) ||| ((e &&& 3) <<< 1),
   (y &&& 2) ||| ((e >>> 2) &&& 1) ||| ((e >>> 1) &&& 4),
   (y &&& 4) ||| ((e >>> 4) &&& 3))

def low (e y : Nat) : Bool :=
  let (a,b,c) := rows e y
  let dep := fun u v : Nat => u == 0 || v == 0 || u == v
  dep a b && dep b c && dep a c

def oddPlane (e y : Nat) : Bool :=
  let (a,b,c) := rows e y
  a != 0 && b != 0 && c != 0 && a != b && b != c && a != c && (a ^^^ b) != c

-- If completion y is invertible and y xor u, y xor v and y xor u xor v
-- are low, every coordinate varies. Exactly one completion is invertible.
def good (e y : Nat) : Bool :=
  !oddPlane e y || (List.range 8).all fun u =>
    !low e (y ^^^ u) || (List.range 8).all fun v =>
    u == 0 || v == 0 || u == v || !low e (y ^^^ v) || !low e (y ^^^ u ^^^ v) ||
    ((u ||| v) == 7 && (List.range 8).all (fun i => i == y || !oddPlane e i))

set_option maxRecDepth 8000 in
set_option maxHeartbeats 2000000 in
theorem completions : (List.range 64).all (fun e => (List.range 8).all (good e)) = true := by
  decide +kernel

theorem nonempty : oddPlane 0 7 && low 0 1 && low 0 2 && low 0 4 := by decide
#print axioms Obelisk.BinarySign.crossing_eq_and
#print axioms shared
#print axioms example24
#print axioms completions
#print axioms nonempty
end Repair2709
