import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace Precision
open Finset

theorem threshold {O K R M t loss : ℕ}
    (pivot : K = O + R*M) (gap : loss < R) :
    (K+loss < O + R*t ↔ M < t) := by
  constructor
  · intro hi
    by_contra h
    have le := Nat.mul_le_mul_left R (show t ≤ M by omega)
    omega
  · intro ht
    have he := Nat.mul_le_mul_left R (show M+1 ≤ t by omega)
    rw [Nat.mul_add, Nat.mul_one] at he
    omega

theorem outside {X Y : Type} [DecidableEq Y] (map : X → Y)
    (support : Finset X) (target : Finset Y) (J : ℕ)
    (inj : Function.Injective map)
    (big : target.card + J < support.card) :
    J < (support.filter fun i => map i ∉ target).card := by
  have sub : (support.filter (fun i => map i ∈ target)).image map ⊆ target := by
    intro y hy
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
    exact (mem_filter.mp hi).2
  have le := card_le_card sub
  rw [card_image_of_injective _ inj] at le
  have add := card_filter_add_card_filter_not (s := support) (fun i => map i ∈ target)
  omega

theorem recovered {O R t u : ℕ} (hp : 0 < R) (lo : O+R*t ≤ u)
    (hi : u < O+R*t+R) : (u-O)/R = t := by
  apply Nat.div_eq_of_lt_le
  · rw [Nat.mul_comm]
    omega
  · rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm]
    omega

#print axioms threshold
#print axioms outside
#print axioms recovered
end Precision
