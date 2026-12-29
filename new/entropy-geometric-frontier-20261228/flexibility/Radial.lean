import Modal

/-!
Eight equally likely attained records are indexed by I, the four pairs
of records by X, and the possible completions in each row by J.
The variable u is the squared disk radius. The conditional law in row
i is v i and its largest atom is v i (j i).

The two bounds on sums in 'Inputs' are the combinatorial hypotheses.
They are not inferred from the row laws alone. This file derives both
radial lower bounds from them, and retains the nonnegative deficits of
the scalar entropy estimates and of the combinatorial estimates.
-/
set_option autoImplicit false
noncomputable section
namespace Radial
open Finset

variable {I X J : Type*} [Fintype I] [Fintype X] [Fintype J]

def P (b : ℝ) : ℝ := (1+b)/2
def Q (b : ℝ) : ℝ := (1-b)/2

def col (w : J → ℝ) : ℝ := ∑ y, w y ^ 2

def total (v : I → J → ℝ) : ℝ := 3 + (∑ i, Modal.bits (v i))/8

def tail (b : X → ℝ) : ℝ := ∑ x, b x * (1-b x)

structure Inputs (v : I → J → ℝ) (j : I → J) (b : X → ℝ) (u : ℝ) : Prop where
  rows : Fintype.card I = 8
  pairs : Fintype.card X = 4
  law : ∀ i, Modal.Row (v i) (j i)
  range : ∀ x, b x ∈ Set.Icc (0:ℝ) 1
  radius : ∑ x, b x ^ 2 = 4*(1-u)
  peaks : (∑ i, Modal.excess (v i (j i)) ^ 2) ≤ ∑ x, b x ^ 2
  collisions : (∑ i, col (v i)) ≤ ∑ x, (P (b x) ^ 2 + 5 * Q (b x) ^ 2)

variable {v : I → J → ℝ} {j : I → J} {b : X → ℝ} {u : ℝ}

theorem modal_identity (a : Inputs v j b u) :
    total v - (7/2 + u/2) =
      ((∑ x, b x ^ 2) - ∑ i, Modal.excess (v i (j i)) ^ 2)/8 +
      (∑ i, (Modal.bits (v i) - (1 - Modal.excess (v i (j i)) ^ 2)))/8 := by
  rw [total, a.radius, sum_sub_distrib, sum_sub_distrib]
  simp only [sum_const, card_univ, a.rows, nsmul_eq_mul, Nat.cast_ofNat]
  ring

theorem expansion (a : Inputs v j b u) :
    (∑ x, (P (b x) ^ 2 + 5 * Q (b x) ^ 2)) = 4 + 2*u - 2*tail b := by
  calc
    _ = ∑ x, ((3:ℝ)/2 - b x ^ 2/2 - 2*(b x*(1-b x))) := by
      refine sum_congr rfl fun x _ => ?_
      unfold P Q
      ring
    _ = _ := by
      simp only [sum_sub_distrib,div_eq_mul_inv,← sum_mul,← mul_sum,tail,a.radius,
        sum_const,card_univ,a.pairs,nsmul_eq_mul,Nat.cast_ofNat]
      ring

theorem collision_identity (a : Inputs v j b u) :
    total v - (4 - u/2 + tail b/2) =
      ((∑ x, (P (b x) ^ 2 + 5*Q (b x) ^ 2)) - ∑ i, col (v i))/4 +
      (∑ i, (Modal.bits (v i) - 2*(1-col (v i))))/8 := by
  rw [total, expansion a, sum_sub_distrib,← mul_sum,sum_sub_distrib]
  simp only [sum_const,card_univ,a.rows,nsmul_eq_mul,Nat.cast_ofNat]
  ring

theorem lower (a : Inputs v j b u) :
    7/2 + u/2 ≤ total v ∧ 4 - u/2 + tail b/2 ≤ total v := by
  constructor
  · rw [← sub_nonneg,modal_identity a]
    exact add_nonneg (div_nonneg (sub_nonneg.mpr a.peaks) (by norm_num))
      (div_nonneg (sum_nonneg fun i _ => sub_nonneg.mpr (Modal.square (a.law i)).1)
        (by norm_num))
  · rw [← sub_nonneg,collision_identity a]
    exact add_nonneg (div_nonneg (sub_nonneg.mpr a.collisions) (by norm_num))
      (div_nonneg (sum_nonneg fun i _ => sub_nonneg.mpr (Modal.collision (a.law i)))
        (by norm_num))

theorem tail_nonneg (a : Inputs v j b u) : 0 ≤ tail b :=
  sum_nonneg fun x _ => mul_nonneg (a.range x).1 (sub_nonneg.mpr (a.range x).2)

theorem radial (a : Inputs v j b u) :
    15/4 + |u-1/2|/2 ≤ total v := by
  have ⟨l,r⟩ := lower a
  have h := tail_nonneg a
  rcases le_total (1/2:ℝ) u with hu|hu
  · rw [abs_of_nonneg (sub_nonneg.mpr hu)]
    linarith only [l]
  · rw [abs_of_nonpos (sub_nonpos.mpr hu)]
    linarith only [r,h]

theorem equality (a : Inputs v j b u) (h : total v = 15/4) :
    u = 1/2 ∧ (∀ x, b x = 0 ∨ b x = 1) ∧ ∑ x, b x = 2 := by
  have ⟨l,r⟩ := lower a
  have t := tail_nonneg a
  have hu : u = 1/2 := by linarith
  have ht : tail b = 0 := by linarith
  have hz : ∀ x, b x = 0 ∨ b x = 1 := by
    intro x
    have nz : ∀ y ∈ univ, 0 ≤ b y * (1-b y) :=
      fun y _ => mul_nonneg (a.range y).1 (sub_nonneg.mpr (a.range y).2)
    have eq := (sum_eq_zero_iff_of_nonneg nz).mp ht x (mem_univ x)
    rcases mul_eq_zero.mp eq with eq|eq
    · exact Or.inl eq
    · right; linarith
  refine ⟨hu,hz,?_⟩
  calc
    _ = ∑ x, b x ^ 2 := by
      refine sum_congr rfl ?_
      intro x _
      rcases hz x with eq|eq <;> simp [eq]
    _ = 2 := by rw [a.radius,hu]; norm_num

#print axioms modal_identity
#print axioms expansion
#print axioms collision_identity
#print axioms lower
#print axioms tail_nonneg
#print axioms radial
#print axioms equality
end Radial
end
