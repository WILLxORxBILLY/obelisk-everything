import Reuse
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic.Abel
noncomputable section
set_option autoImplicit false
namespace Otherness.Capacity
open Otherness.Return Module LinearMap
abbrev W := ℕ → F
abbrev Space := W × (W →ₗ[F] F)
def evalPair (x y : Space) := x.2 y.1 + y.2 x.1

def form : LinearMap.BilinForm F Space :=
  LinearMap.mk₂ F evalPair
    (by intros; simp [evalPair]; abel)
    (by intros; simp [evalPair,mul_add])
    (by intros; simp [evalPair]; abel)
    (by intros; simp [evalPair,mul_add])

theorem alt : form.IsAlt := by
  intro x
  exact double _

theorem left (x : Space) (h : ∀ y, form x y = 0) : x = 0 := by
  change ∀ y, evalPair x y = 0 at h
  apply Prod.ext
  · funext i
    have k := h (0,LinearMap.proj i)
    simpa [evalPair] using k
  · ext y
    simpa [evalPair] using h (y,0)

theorem nondegenerate : form.Nondegenerate := by
  refine ⟨left,?_⟩
  intro x h
  exact left x fun y => (Otherness.Return.symm alt x y).trans (h y)

def mark (i : ℕ) : Space := (fun j => if j = i then 1 else 0,0)
def sensor (i : ℕ) : Space := (0,LinearMap.proj i)

theorem readBit (i j : ℕ) : form (mark i) (sensor j) = if j = i then 1 else 0 := by
  change evalPair _ _ = _
  simp [evalPair,mark,sensor]

theorem unbounded : Infinite Space := by
  apply Infinite.of_injective mark
  intro i j h
  by_contra ne
  have eq := readBit i i
  rw [h,readBit,ite_eq_right ne,ite_eq_left rfl] at eq
  contradiction

variable {V : Type} [AddCommGroup V] [Module F V]
  {B : LinearMap.BilinForm F V} (a : B.IsAlt) (nd : B.Nondegenerate)

theorem count [FiniteDimensional F V] : Nat.card V = 2 ^ finrank F V := by
  rw [Module.natCard_eq_pow_finrank (K:=F),Nat.card_eq_fintype_card,ZMod.card]

include a in
theorem fixedSpace (H : Submodule F V) (x : V) :
    (∀ q ∈ H, turn B q x = x) ↔ x ∈ B.orthogonal H := by
  rw [BilinForm.mem_orthogonal_iff]
  simp only [fixed, Otherness.Return.symm a x]

include nd in
theorem dormant [FiniteDimensional F V] (H : Submodule F V) (k : ℕ) :
    Nat.card (Fin k → B.orthogonal H) = 2 ^ ((finrank F V - finrank F H) * k) := by
  rw [Nat.card_fun, Nat.card_fin, count, BilinForm.finrank_orthogonal nd, pow_mul]

include nd in
theorem still (x : V) : (∀ q, turn B q x = x) ↔ x = 0 := by
  constructor
  · intro h
    exact nd.1 x (fun q => (fixed _ _).mp (h q))
  · rintro rfl; exact zero B

end Otherness.Capacity
