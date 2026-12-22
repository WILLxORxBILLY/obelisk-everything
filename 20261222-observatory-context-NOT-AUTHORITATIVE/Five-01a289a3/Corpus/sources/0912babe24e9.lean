import Boundary
set_option autoImplicit false
noncomputable section
namespace Otherness.Capacity
open Otherness.Return
variable {V I : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V}

def load (u v : V) (w : I → F) (i : I) := (u, w i • v)
def pairRead (B : LinearMap.BilinForm F V) (m : I → V × V) (i : I) :=
  B (m i).1 (m i).2
def moveBoth (B : LinearMap.BilinForm F V) (q : V) (m : I → V × V) (i : I) :=
  (turn B q (m i).1,turn B q (m i).2)

theorem readback {u v : V} (h : B u v = 1) (w : I → F) :
    pairRead B (load u v w) = w := by
  funext i
  change B u (w i • v) = w i
  rw [map_smul,h,smul_eq_mul,mul_one]

theorem protectedBits (a : B.IsAlt) (q : V) (m : I → V × V) :
    pairRead B (moveBoth B q m) = pairRead B m :=
  funext fun _ => isometry a q _ _

theorem unlimited (w : ℕ → F) (q : Space) :
    pairRead form (moveBoth form q (load (mark 0) (sensor 0) w)) = w := by
  rw [protectedBits alt,readback (by simp [readBit] : form (mark 0) (sensor 0) = 1)]

theorem delayed (a : B.IsAlt) (nd : B.Nondegenerate) {x : V} (hx : x ≠ 0) (n : ℕ) :
    ∃ f : ℕ → V → V, (∀ i, Function.Bijective (f i)) ∧
      (∀ i y z, B (f i y) (f i z) = B y z) ∧
      (∀ i < n, f i = id) ∧ f n x ≠ x := by
  obtain ⟨q,h,_⟩ := reachableChange a nd hx
  refine ⟨fun i => if i = n then turn B q else id,?_,?_,?_,by simpa⟩
  · intro i
    dsimp only
    split
    · exact (involutive a q).bijective
    · exact Function.bijective_id
  · intro i y z
    dsimp only
    split
    · exact isometry a q y z
    · rfl
  · intro i hi
    simp [Nat.ne_of_lt hi]
end Otherness.Capacity
