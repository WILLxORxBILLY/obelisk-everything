import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Row capacities, and the inverse path between the sharp entropy bounds.
The capacity of a row means twice its largest possible aligned off-diagonal. -/
set_option autoImplicit false
noncomputable section
namespace ForkFlags
open Finset

variable {ι : Type*} [Fintype ι] (p s : ι → ℝ) {S U : ℝ}

theorem shortfall (hp : ∑ i, p i = 1) (hs : ∑ i, p i * s i = S)
    (hu : ∑ i, p i * s i ^ 2 = U) :
    U - S^2 = ∑ i, p i * (s i - S)^2 := by
  symm
  calc
    _ = ∑ i, (p i * s i ^ 2 - p i * s i * (2*S) + p i*S^2) := by
      apply sum_congr rfl
      intro i _
      ring
    _ = _ := by
      rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, hp, hs, hu]
      ring

/-- A collection of signed transverse components within the row capacities
can reach the RMS target if and only if all row capacities equal the target. -/
theorem readable (hp : ∑ i, p i = 1) (pos : ∀ i, 0 < p i)
    (hs : ∀ i, 0 ≤ s i) (hu : ∑ i, p i * s i ^ 2 = U) (hU : 0 ≤ U) :
    (∃ z : ι → ℝ, (∀ i, z i ^ 2 ≤ s i ^ 2) ∧ ∑ i, p i*z i = Real.sqrt U) ↔
      ∀ i, s i = Real.sqrt U := by
  constructor
  · rintro ⟨z,hz,he⟩
    let S := ∑ i, p i * s i
    have top : Real.sqrt U ≤ S := by
      rw [← he]
      apply sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left _ (pos i).le
      by_contra! hh
      nlinarith [hz i, hs i]
    have h := shortfall p s hp (show ∑ i, p i * s i = S from rfl) hu
    have h0 : ∀ i ∈ univ, 0 ≤ p i * (s i - S)^2 :=
      fun i _ => mul_nonneg (pos i).le (sq_nonneg _)
    have l := sum_nonneg h0
    have eq : S = Real.sqrt U := by
      nlinarith [Real.sq_sqrt hU, Real.sqrt_nonneg U]
    have hz0 : (∑ i, p i * (s i - S)^2) = 0 := by
      rw [← h, eq, Real.sq_sqrt hU, sub_self]
    intro i
    have a := (sum_eq_zero_iff_of_nonneg h0).mp hz0 i (mem_univ i)
    have b := (mul_eq_zero.mp a).resolve_left (pos i).ne'
    rw [← eq]
    nlinarith
  · intro h
    refine ⟨s, fun i => le_rfl, ?_⟩
    simp_rw [h]
    rw [← sum_mul, hp, one_mul]

/-- Un-tilt a two-point distribution. First three moments of the path. -/
theorem path {d q x y : ℝ} (hx : -1 < x) (hy : x < y)
    (hd : 0 ≤ d) (hq : d^2 < q) (ha : 0 ≤ x+y)
    (hc : (1+d)*(x*y+q) = (d+q)*(x+y))
    (lo : x*(1+d) < d+q) (hi : d+q < y*(1+d)) :
    let A := (y*(1+d)-(d+q))/((y-x)*(1+x))
    let B := ((d+q)-x*(1+d))/((y-x)*(1+y))
    let C := 1-A-B
    0 < A ∧ 0 < B ∧ 0 ≤ C ∧ (0 < x+y → 0 < C) ∧
    -C+A*x+B*y=d ∧ C+A*x^2+B*y^2=q ∧ -C+A*x^3+B*y^3=d*q := by
  have u : 0 < 1+x := by linarith
  have v : 0 < 1+y := by linarith
  have h : 0 < y-x := by linarith
  have w : 0 < 1+d := by linarith
  intro A B C
  have a : 0 < A := div_pos (sub_pos.mpr hi) (mul_pos h u)
  have b : 0 < B := div_pos (sub_pos.mpr lo) (mul_pos h v)
  have first : -C+A*x+B*y=d := by
    unfold C A B
    field_simp
    ring
  have second : C+A*x^2+B*y^2=q := by
    unfold C A B
    field_simp
    ring
  have third : -C+A*x^3+B*y^3=d*q := by
    have e : (-C+A*x^3+B*y^3) + (C+A*x^2+B*y^2) =
        (x+y)*(C+A*x^2+B*y^2 + (-C+A*x+B*y)) - x*y*(1+(-C+A*x+B*y)) := by
      unfold C
      ring
    rw [first,second] at e
    nlinarith
  have num : C*((1+x)*(1+y)*(1+d)) = (q-d^2)*(x+y) := by
    have e : C*(1+x)*(1+y) = q - d*(x+y)+x*y := by
      rw [← first, ← second]
      unfold C
      ring
    rw [show C*((1+x)*(1+y)*(1+d))=C*(1+x)*(1+y)*(1+d) by ring,e]
    nlinarith
  have r := mul_pos (mul_pos u v) w
  have z := mul_nonneg (sub_pos.mpr hq).le ha
  refine ⟨a,b,nonneg_of_mul_nonneg_left (num.symm ▸ z) r,?_,first,second,third⟩
  intro hh
  exact pos_of_mul_pos_left (num.symm ▸ mul_pos (sub_pos.mpr hq) hh) r.le

#print axioms shortfall
#print axioms readable
#print axioms path
end ForkFlags
