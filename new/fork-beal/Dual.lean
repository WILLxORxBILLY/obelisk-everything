import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Cube
import Mathlib.LinearAlgebra.Dual.Lemmas

namespace Passage
open Finset
set_option autoImplicit false
variable {X T Y : Type} [Fintype X] [Fintype T] [Fintype Y]

def mix (a : T → Y → K) (c : T → K) : Y → K := fun y => ∑ t, c t * a t y

def linearMix (a : T → Y → K) : (T → K) →ₗ[K] (Y → K) where
  toFun := mix a
  map_add' := by intros; ext; simp [mix,add_mul,sum_add_distrib]
  map_smul' := by intros; ext; simp [mix,mul_sum,mul_assoc]

theorem basisValues [DecidableEq Y] (l : Module.Dual K (Y → K)) (b : Y → K) :
    l b = ∑ y, b y * l (Pi.single y (1 : K)) := by
  have e : (∑ y, b y • (Pi.single y (1 : K) : Y → K)) = b := by
    ext i
    simp [Pi.single_apply, mul_ite]
  conv => lhs; rw [← e]
  simp

theorem alternative (a : T → Y → K) (b : Y → K) :
    (∃ c, mix a c = b) ↔
    ∀ h : Y → K, (∑ y, b y * h y) ≠ 0 → ∃ t, (∑ y, a t y * h y) ≠ 0 := by
  classical
  constructor
  · rintro ⟨c,rfl⟩ h ne
    by_contra! z
    apply ne
    simp only [mix, sum_mul, mul_assoc]
    rw [sum_comm]
    simp [← mul_sum,z]
  · intro detect
    by_contra none
    have miss : b ∉ LinearMap.range (linearMix a) := none
    obtain ⟨l,ne,zero⟩ := Submodule.exists_dual_map_eq_bot_of_notMem miss inferInstance
    rw [basisValues l b] at ne
    obtain ⟨t,nt⟩ := detect _ ne
    apply nt
    rw [← basisValues]
    have ha : a t ∈ LinearMap.range (linearMix a) := by
      refine ⟨Pi.single t 1, ?_⟩
      change mix a _ = _
      ext y
      simp [mix, Pi.single_apply, ite_mul]
    have mem : l (a t) ∈ (LinearMap.range (linearMix a)).map l := ⟨_,ha,rfl⟩
    rwa [zero, Submodule.mem_bot] at mem

variable [DecidableEq Y]
def parity (g : X → K) (f : X → Y) (p : X → K) (y : Y) :=
  ∑ x, if f x = y then p x * g x else 0

theorem duality (g : X → K) (f : X → Y) (p : X → K) (h : Y → K) :
    (∑ y, parity g f p y * h y) = ∑ x, p x * g x * h (f x) := by
  simp only [parity, sum_mul, ite_mul, zero_mul]
  rw [sum_comm]
  simp

omit [Fintype Y] in
theorem transfer (g : X → K) (f : X → Y) (v : T → X → K) (c : T → K) :
    parity g f (mix v c) = mix (fun t => parity g f (v t)) c := by
  ext y
  simp only [parity, mix, sum_mul, mul_sum, mul_assoc, mul_ite, mul_zero]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  split <;> simp_all

theorem oppositeTests (g : X → K) (f : X → Y) (v : T → X → K) :
    (∃ c, parity g f (mix v c) = fun _ => 1) ↔
    ∀ h : Y → K, (∑ y, h y) ≠ 0 → ∃ t, (∑ x, v t x * g x * h (f x)) ≠ 0 := by
  simp only [transfer]
  rw [alternative]
  simp only [one_mul, duality]

omit [Fintype Y] in
theorem everyWord {g p : X → K} {f : X → Y} (cert : parity g f p = fun _ => 1) (y : Y) :
    ∃ x, g x = 1 ∧ f x = y ∧ p x = 1 := by
  by_contra none
  have z : parity g f p y = 0 := by
    apply sum_eq_zero
    intro x _
    split
    · rename_i h
      rcases bit (p x) with a|a
      · rw [a,zero_mul]
      rcases bit (g x) with b|b
      · rw [b,mul_zero]
      exact (none ⟨x,b,h,a⟩).elim
    · rfl
  rw [cert] at z
  exact one_ne_zero z

#print axioms alternative
#print axioms duality
#print axioms transfer
#print axioms oppositeTests
#print axioms everyWord
end Passage
