import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Any number of independent record roots with a common conditional
replication count. The raw fibre size per tuple is an explicit hypothesis. -/
set_option autoImplicit false
noncomputable section
namespace Replica
open Finset
variable {I R : Type*} [Fintype I]
def grade (c : R → Bool) (x : I → R) : ℕ :=
  ∑ i, if c (x i) then 1 else 0
def weight (c : R → Bool) (a t : ℝ) (x : I → R) :=
  ∏ i, a * t^(if c (x i) then 1 else 0 : ℕ)

/-- A bijection between complete fibres cannot change the number of
active roots. B is the per-active-root multiplicity (512^r on r copies).
h counts any fixed common ancillary multiplicity. -/
theorem conserved {B h : ℕ} {c : R → Bool} {x y : I → R}
    {X Y : Type*} [Fintype X] [Fintype Y]
    (hb : 1 < B) (hh : 0 < h)
    (hx : Fintype.card X = h * B^(grade c x))
    (hy : Fintype.card Y = h * B^(grade c y)) (e : X ≃ Y) :
    grade c x = grade c y := by
  have q := Fintype.card_congr e
  rw [hx,hy] at q
  exact (pow_right_strictMono₀ hb).injective (Nat.eq_of_mul_eq_mul_left hh q)

theorem tensor (c : R → Bool) (a t : ℝ) (x : I → R) :
    weight c a t x = a^Fintype.card I * t^grade c x := by
  unfold weight grade
  rw [prod_mul_distrib, prod_const, card_univ, prod_pow_eq_pow_sum]

theorem gauge {B h : ℕ} {c : R → Bool} {x y : I → R}
    {X Y : Type*} [Fintype X] [Fintype Y]
    (hb : 1 < B) (hh : 0 < h)
    (hx : Fintype.card X = h * B^(grade c x))
    (hy : Fintype.card Y = h * B^(grade c y)) (e : X ≃ Y)
    (a t : ℝ) :
    weight c a t x = weight c a t y := by
  rw [tensor,tensor,conserved hb hh hx hy e]

/-- Fixed asymmetric incidence. Two singles and one double can interchange
active and inert at unchanged fibre size. -/
theorem asymmetric (m : ℕ) : m * m * 1^2 = 1 * 1 * m^2 := by ring

#print axioms conserved
#print axioms tensor
#print axioms gauge
#print axioms asymmetric
end Replica
