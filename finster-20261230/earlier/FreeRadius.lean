/-
FreeRadius.lean — two cells, radius free. Agent-written, 2026-12-26. Lean 4.15.0, Mathlib v4.15.0.

Points: x = 1 + σ U on ℂ⁴, U Hermitian, U² = 1, trace 0, any σ ≥ 1. So each point has one positive and one
nonpositive eigenvalue, each double, with trace 4 and the radius σ free.

Main theorems
  free_radius         for 1/7 ≤ κ ≤ 1/6 the action is ≥ 16/5 + 144/5 κ
  radius_from_action  for 1/7 ≤ κ < 1/6 a measure that reaches this value has σ² = 2 at every point with weight
  words_reach, words_data  the ten signed words at σ² = 2 are such a measure and reach the value

NOT proved here, used on paper: for two such U, V the matrix xy has its four eigenvalues in two pairs,
fixed by two principal cosines a, b ∈ [-1,1] (two-projection theorem). `Data.t1, t2` state their link with
the traces, and `Lk` is Finster's Lagrangian plus κ(Σ|λ|)² written with a, b.
NOT covered: points whose two positive (or two negative) eigenvalues differ.
-/
import Mathlib
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxRecDepth 1000000

section SP2
open Finset BigOperators Matrix
namespace FinsterForced
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d]

/-- A weighted sum of vectors that all have the same pairing `α` with `e`. -/
theorem weighted_cs {X : Type*} [Fintype X] (c : ι → ℝ) (h1 : ∑ i, c i = 1) (T : ι → X → ℂ)
    (E : X → ℂ) (α ε : ℝ) (hE : ∑ x, E x * star (E x) = ε) (hε : 0 < ε)
    (hT : ∀ i, ∑ x, T i x * star (E x) = α) :
    α ^ 2 / ε ≤ (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)).re := by
  set l : ℝ := α / ε
  have hT' : ∀ i, ∑ x, E x * star (T i x) = α := by
    intro i
    have := congrArg star (hT i)
    simpa [star_sum, mul_comm] using this
  have hc : ∑ i, (c i : ℂ) = 1 := by exact_mod_cast h1
  have pos : 0 ≤ (∑ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)).re := by
    rw [Complex.re_sum]
    refine Finset.sum_nonneg fun x _ => ?_
    have : ∀ z : ℂ, 0 ≤ (z * star z).re := by
      intro z; rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg z
    exact this _
  have ex : ∑ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)
      = (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)) - 2 * l * α + l ^ 2 * ε := by
    have a : ∀ x, (∑ i, (c i : ℂ) * T i x - l * E x) * star (∑ i, (c i : ℂ) * T i x - l * E x)
        = (∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x)))
          - l * (∑ i, (c i : ℂ) * (T i x * star (E x))) - l * (∑ i, (c i : ℂ) * (E x * star (T i x)))
          + l ^ 2 * (E x * star (E x)) := by
      intro x
      have st : star (∑ i, (c i : ℂ) * T i x - l * E x) = ∑ i, (c i : ℂ) * star (T i x) - l * star (E x) := by
        simp [star_sum]
      rw [st, sub_mul, mul_sub, mul_sub, Finset.sum_mul_sum]
      have b1 : ∑ i, ∑ j, (c i : ℂ) * T i x * ((c j : ℂ) * star (T j x))
          = ∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x)) :=
        Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
      have b2 : (∑ i, (c i : ℂ) * T i x) * (l * star (E x)) = l * ∑ i, (c i : ℂ) * (T i x * star (E x)) := by
        rw [Finset.sum_mul, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
      have b3 : (l * E x) * (∑ i, (c i : ℂ) * star (T i x)) = l * ∑ i, (c i : ℂ) * (E x * star (T i x)) := by
        rw [Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
      rw [b1, b2, b3]; ring
    simp_rw [a, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, hE]
    have g1 : ∑ x, ∑ i, ∑ j, (c i * c j : ℂ) * (T i x * star (T j x))
        = ∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x) := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ => by rw [Finset.mul_sum]
    have g2 : ∀ (W : ι → X → ℂ), (∀ i, ∑ x, W i x = α) → ∑ x, ∑ i, (c i : ℂ) * W i x = α := by
      intro W hW
      rw [Finset.sum_comm]; simp_rw [← Finset.mul_sum, hW, ← Finset.sum_mul, hc, one_mul]
    rw [g1, g2 _ hT, g2 _ hT']; ring
  rw [ex] at pos
  have hl : l * ε = α := div_mul_cancel₀ α hε.ne'
  have re : ((∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)) - 2 * l * α + l ^ 2 * ε).re
      = (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, T i x * star (T j x)).re - 2 * l * α + l ^ 2 * ε := by
    have h1 : (2 * (l : ℂ) * α) = ((2 * l * α : ℝ) : ℂ) := by push_cast; ring
    have h2 : ((l : ℂ) ^ 2 * ε) = ((l ^ 2 * ε : ℝ) : ℂ) := by push_cast; ring
    rw [h1, h2, Complex.add_re, Complex.sub_re, Complex.ofReal_re, Complex.ofReal_re]
  rw [re] at pos
  have h3 : α ^ 2 / ε = l * α := by simp only [l]; ring
  have h4 : l ^ 2 * ε = l * α := by rw [sq, mul_assoc, hl]
  rw [h3]; linarith

/-- The symmetric square of `U`, as a four-index array. -/
def sq4 (U : Matrix d d ℂ) (x : (d × d) × (d × d)) : ℂ :=
  U x.1.1 x.1.2 * U x.2.1 x.2.2 + U x.1.1 x.2.2 * U x.2.1 x.1.2

theorem swap4 (f : d → d → d → d → ℂ) :
    ∑ a, ∑ b, ∑ e, ∑ g, f a g e b = ∑ a, ∑ b, ∑ e, ∑ g, f a b e g := by
  refine Finset.sum_congr rfl fun a _ => ?_
  calc ∑ b, ∑ e, ∑ g, f a g e b = ∑ e, ∑ b, ∑ g, f a g e b := Finset.sum_comm
    _ = ∑ e, ∑ g, ∑ b, f a g e b := Finset.sum_congr rfl fun e _ => Finset.sum_comm
    _ = ∑ g, ∑ e, ∑ b, f a g e b := Finset.sum_comm

theorem sq4_inner (U V : Matrix d d ℂ) (hV : V.IsHermitian) :
    ∑ x, sq4 U x * star (sq4 V x) = 2 * (U * V).trace ^ 2 + 2 * (U * V * (U * V)).trace := by
  have hs : ∀ a b, star (V a b) = V b a := fun a b => hV.apply b a
  have t1 : (U * V).trace ^ 2 = ∑ a, ∑ b, ∑ e, ∑ g, U a b * V b a * (U e g * V g e) := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, sq]
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun e _ => by rw [Finset.mul_sum]
  have t2 : (U * V * (U * V)).trace = ∑ a, ∑ b, ∑ e, ∑ g, U a b * V b e * (U e g * V g a) := by
    simp only [Matrix.trace, Matrix.diag]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Matrix.mul_apply, Finset.sum_comm]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_mul_sum]
  have ex : ∑ x, sq4 U x * star (sq4 V x)
      = ∑ a, ∑ b, ∑ e, ∑ g, (U a b * V b a * (U e g * V g e) + U a b * V b e * (U e g * V g a)
        + (U a g * V g a * (U e b * V b e) + U a g * V g e * (U e b * V b a))) := by
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun g _ => ?_
    simp only [sq4, star_add, star_mul', hs]; ring
  have s1 := swap4 (fun a b e g => U a b * V b a * (U e g * V g e))
  have s2 := swap4 (fun a b e g => U a b * V b e * (U e g * V g a))
  rw [ex]
  simp only [Finset.sum_add_distrib]
  rw [s1, s2, ← t1, ← t2]; ring

/-- **Second-moment bound.** For Hermitian involutions of trace zero on an `N`-dimensional space. -/
theorem second_moment (c : ι → ℝ) (h1 : ∑ i, c i = 1) (U : ι → Matrix d d ℂ)
    (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0)
    (hd : 0 < Fintype.card d) :
    (Fintype.card d : ℝ) / (Fintype.card d + 1) ≤
      (∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)).re := by
  set N : ℝ := (Fintype.card d : ℝ)
  have hN : 0 < N := by show (0 : ℝ) < (Fintype.card d : ℝ); exact_mod_cast hd
  have hE : ∑ x, sq4 (1 : Matrix d d ℂ) x * star (sq4 1 x) = ((2 * N * (N + 1) : ℝ) : ℂ) := by
    rw [sq4_inner _ _ Matrix.isHermitian_one]
    simp only [mul_one, Matrix.trace_one]; push_cast [N]; ring
  have hT : ∀ i, ∑ x, sq4 (U i) x * star (sq4 (1 : Matrix d d ℂ) x) = ((2 * N : ℝ) : ℂ) := by
    intro i
    rw [sq4_inner _ _ Matrix.isHermitian_one, mul_one, h0, hU, Matrix.trace_one]; push_cast [N]; ring
  have := weighted_cs c h1 (fun i => sq4 (U i)) (sq4 1) (2 * N) (2 * N * (N + 1)) hE (by positivity) hT
  have e : (∑ i, ∑ j, (c i * c j : ℂ) * ∑ x, sq4 (U i) x * star (sq4 (U j) x))
      = 2 * ∑ i, ∑ j, (c i * c j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [sq4_inner _ _ (hH j)]; ring
  rw [e] at this
  have e2 : ∀ z : ℂ, (2 * z).re = 2 * z.re := by intro z; simp
  rw [e2] at this
  have e3 : (2 * N) ^ 2 / (2 * N * (N + 1)) = 2 * (N / (N + 1)) := by field_simp; ring
  rw [e3] at this; linarith

theorem first_moment (c : ι → ℝ) (U : ι → Matrix d d ℂ) (hH : ∀ i, (U i).IsHermitian) :
    0 ≤ (∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace).re := by
  set M : Matrix d d ℂ := ∑ i, (c i : ℂ) • U i
  have hM : ∀ a b, star (M a b) = M b a := by
    intro a b
    simp only [M, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, star_sum, star_mul']
    refine Finset.sum_congr rfl fun i _ => ?_
    have := (hH i).apply b a
    rw [this]; simp
  have e : ∑ i, ∑ j, (c i * c j : ℂ) * (U i * U j).trace = (M * M).trace := by
    simp only [M, Finset.sum_mul, Finset.mul_sum, Matrix.trace_sum, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.trace_smul, smul_eq_mul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Matrix.trace_mul_comm (U i) (U j)]; ring
  rw [e]
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Complex.re_sum]
  refine Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => ?_
  rw [← hM a b, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg _
end FinsterForced
end SP2

section SPULL
open Finset BigOperators Matrix
namespace FinsterForced
theorem pull {ι : Type*} [Fintype ι] (K : ℝ) (f : ι → ι → ℝ) :
    ∑ i, ∑ j, K * f i j = K * ∑ i, ∑ j, f i j := by
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]

end FinsterForced
end SPULL

section SQ1
open Finset BigOperators Matrix
namespace FinsterForced
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d]

theorem con3 (A B C P Q R : Matrix d d ℂ) (i j k i' j' k' : d) :
    ∑ x, ∑ y, ∑ z, A i x * B j y * C k z * (P x i' * Q y j' * R z k')
      = (A * P) i i' * (B * Q) j j' * (C * R) k k' := by
  rw [Matrix.mul_apply, Matrix.mul_apply, Matrix.mul_apply, Finset.sum_mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun z _ => by ring

theorem tr3 (X Y Z : Matrix d d ℂ) : ∑ a, ∑ b, ∑ c, X a b * Y b c * Z c a = (X * Y * Z).trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_comm

theorem tr2 (X Y : Matrix d d ℂ) : ∑ a, ∑ b, X a b * Y b a = (X * Y).trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply]

/-- `U ⊗ Sym²U`. -/
def TT (U : Matrix d d ℂ) (a b c x y z : d) : ℂ := U a x * U b y * U c z + U a x * U c y * U b z
/-- The six test terms. -/
def BB (U : Matrix d d ℂ) (a b c x y z : d) : ℂ :=
  U a x * (1 : Matrix d d ℂ) b y * (1 : Matrix d d ℂ) c z + U a x * (1 : Matrix d d ℂ) c y * (1 : Matrix d d ℂ) b z
  + (1 : Matrix d d ℂ) c x * (1 : Matrix d d ℂ) a y * U b z + (1 : Matrix d d ℂ) c x * U b y * (1 : Matrix d d ℂ) a z
  + (1 : Matrix d d ℂ) b x * (1 : Matrix d d ℂ) a y * U c z + (1 : Matrix d d ℂ) b x * U c y * (1 : Matrix d d ℂ) a z
def TS (V : Matrix d d ℂ) (a b c x y z : d) : ℂ := V x a * V y b * V z c + V x a * V y c * V z b
def BS (V : Matrix d d ℂ) (a b c x y z : d) : ℂ :=
  V x a * (1 : Matrix d d ℂ) y b * (1 : Matrix d d ℂ) z c + V x a * (1 : Matrix d d ℂ) y c * (1 : Matrix d d ℂ) z b
  + (1 : Matrix d d ℂ) x c * (1 : Matrix d d ℂ) y a * V z b + (1 : Matrix d d ℂ) x c * V y b * (1 : Matrix d d ℂ) z a
  + (1 : Matrix d d ℂ) x b * (1 : Matrix d d ℂ) y a * V z c + (1 : Matrix d d ℂ) x b * V y c * (1 : Matrix d d ℂ) z a


theorem tt2 (A B : Matrix d d ℂ) : ∑ x, ∑ y, A x y * B y x = (A * B).trace := tr2 A B
theorem p1 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, ∑ z, A x x * B z y * C y z = A.trace * (C * B).trace := by
  rw [← tr2 C B, Matrix.trace, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun z _ => by simp only [Matrix.diag]; ring
theorem p2 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, ∑ z, A x x * B y z * C z y = A.trace * (B * C).trace := by
  rw [← tr2 B C, Matrix.trace, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun z _ => by simp only [Matrix.diag]; ring
theorem p3 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, ∑ z, A x z * B y x * C z y = (B * A * C).trace := by
  rw [← tr3 B A C, Finset.sum_comm]
  exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => by ring
theorem p4 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, ∑ z, A x z * B y y * C z x = B.trace * (A * C).trace := by
  rw [Finset.sum_comm, ← tr2 A C, Matrix.trace, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun z _ => by simp only [Matrix.diag]; ring
theorem p5 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, (∑ i, A x i * B i y) * C y x = (A * B * C).trace := by
  rw [← tr2 (A * B) C]; rfl
theorem p6 (A B C : Matrix d d ℂ) : ∑ x, ∑ y, ∑ z, A x y * B z x * C y z = (A * C * B).trace := by
  rw [← tr3 A C B]
  exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => by ring
theorem p7 (A B : Matrix d d ℂ) (t : ℂ) : ∑ x, ∑ y, A x y * t * B y x = t * (A * B).trace := by
  rw [← tr2 A B, Finset.mul_sum]; refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun y _ => by ring

variable (U V : Matrix d d ℂ)

theorem TT_BS (hd : Fintype.card d = 4) (hU : U * U = 1) (h0 : U.trace = 0) :
    ∑ a, ∑ b, ∑ c, ∑ x, ∑ y, ∑ z, TT U a b c x y z * BS V a b c x y z = 28 * (U * V).trace := by
  have hc : (Fintype.card d : ℂ) = 4 := by exact_mod_cast hd
  have t0 : ∑ a, U a a = 0 := h0
  have t1 : ∑ a, (U * V) a a = (U * V).trace := rfl
  have u : (U * U).trace = 4 := by rw [hU, Matrix.trace_one, hc]
  have c1 : (U * U * (U * V)).trace = (U * V).trace := by rw [hU, one_mul]
  have c2 : (U * (U * V) * U).trace = (U * V).trace := by
    rw [Matrix.trace_mul_comm, ← mul_assoc, hU, one_mul]
  simp only [TT, BS, add_mul, mul_add, Finset.sum_add_distrib, con3, mul_one, hU]
  simp only [Matrix.one_apply, mul_ite, ite_mul, mul_one, one_mul, mul_zero, zero_mul, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, ← Finset.mul_sum, ← Finset.sum_mul, t0, t1, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, hc]
  rw [p1, p2, p3, p4, p5, p6, tr3, p7, tr2, u, c1, c2]; ring

theorem pull_ite (p : Prop) [Decidable p] (F : d → ℂ) :
    ∑ z, (if p then F z else 0) = if p then ∑ z, F z else 0 := by split_ifs <;> simp

theorem BB_BS (hd : Fintype.card d = 4) (h0 : U.trace = 0) (h1 : V.trace = 0) :
    ∑ a, ∑ b, ∑ c, ∑ x, ∑ y, ∑ z, BB U a b c x y z * BS V a b c x y z = 148 * (U * V).trace := by
  have hc : (Fintype.card d : ℂ) = 4 := by exact_mod_cast hd
  have t0 : ∑ a, U a a = 0 := h0
  have t2 : ∑ a, V a a = 0 := h1
  have t1 : ∑ a, (U * V) a a = (U * V).trace := rfl
  simp only [BB, BS, add_mul, mul_add, Finset.sum_add_distrib, con3, mul_one, one_mul]
  simp only [Matrix.one_apply, mul_ite, ite_mul, mul_one, one_mul, mul_zero, zero_mul, Finset.sum_ite_eq,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, ← Finset.mul_sum, ← Finset.sum_mul, t0, t1, t2, Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, hc, pull_ite]
  have k1 : ∑ x, ∑ y, U x y * V y x = (U * V).trace := tr2 U V
  have k2 : ∑ x, ∑ y, V y x * U x y = (U * V).trace := by
    rw [← k1]; exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => mul_comm _ _
  have k3 : ∑ x, ∑ y, U y x * V x y = (U * V).trace := by rw [Finset.sum_comm]; exact k1
  have k4 : ∑ x, ∑ y, V x y * U y x = (U * V).trace := by rw [Finset.sum_comm]; exact k2
  have k5 : ∑ x, ∑ y, U y x * (4 * V x y) = 4 * (U * V).trace := by
    rw [← k3, Finset.mul_sum]; refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun y _ => by ring
  have k6 : ∑ x, ∑ y, V x y * (4 * U y x) = 4 * (U * V).trace := by
    rw [← k4, Finset.mul_sum]; refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun y _ => by ring
  simp only [k1, k2, k3, k4, k5, k6]
  ring

/-- `‖Σ f R‖² ≥ 0` written out for `R = T - (7/37) B`. -/
theorem gram_nonneg {X : Type*} [Fintype X] (f : ι → ℝ) (R : ι → X → ℂ) :
    0 ≤ (∑ i, ∑ j, (f i * f j : ℂ) * ∑ x, R i x * star (R j x)).re := by
  have e : ∑ i, ∑ j, (f i * f j : ℂ) * ∑ x, R i x * star (R j x)
      = ∑ x, (∑ i, (f i : ℂ) * R i x) * star (∑ i, (f i : ℂ) * R i x) := by
    have b : ∀ x, (∑ i, (f i : ℂ) * R i x) * star (∑ i, (f i : ℂ) * R i x)
        = ∑ i, ∑ j, (f i * f j : ℂ) * (R i x * star (R j x)) := by
      intro x
      have st : star (∑ i, (f i : ℂ) * R i x) = ∑ i, (f i : ℂ) * star (R i x) := by simp [star_sum]
      rw [st, Finset.sum_mul_sum]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    simp_rw [b]; symm
    rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun j _ => by rw [Finset.mul_sum]
  rw [e, Complex.re_sum]
  refine Finset.sum_nonneg fun x _ => ?_
  rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re]; exact Complex.normSq_nonneg _

theorem TT_TS :
    ∑ a, ∑ b, ∑ c, ∑ x, ∑ y, ∑ z, TT U a b c x y z * TS V a b c x y z
      = 2 * (U * V).trace * ((U * V).trace ^ 2 + (U * V * (U * V)).trace) := by
  have t1 : ∑ a, (U * V) a a = (U * V).trace := rfl
  simp only [TT, TS, add_mul, mul_add, Finset.sum_add_distrib, con3]
  have q1 : ∑ x, ∑ y, ∑ z, (U * V) x x * (U * V) y y * (U * V) z z = (U * V).trace ^ 3 := by
    simp only [← Finset.mul_sum, ← Finset.sum_mul, t1]
    have : ∑ x, ∑ y, (U * V) x x * (U * V) y y = (U * V).trace * (U * V).trace := by
      simp only [← Finset.mul_sum, ← Finset.sum_mul, t1]
    ring
  have q2 : ∑ x, ∑ y, ∑ z, (U * V) x x * (U * V) z z * (U * V) y y = (U * V).trace ^ 3 := by
    rw [← q1]; exact Finset.sum_congr rfl fun x _ => Finset.sum_comm
  rw [q1, p1, p2, q2]; ring

theorem star_TT (hV : V.IsHermitian) (a b c x y z : d) : star (TT V a b c x y z) = TS V a b c x y z := by
  have hs : ∀ a b, star (V a b) = V b a := fun a b => hV.apply b a
  simp only [TT, TS, star_add, star_mul', hs]
theorem star_BB (hV : V.IsHermitian) (a b c x y z : d) : star (BB V a b c x y z) = BS V a b c x y z := by
  have hs : ∀ a b, star (V a b) = V b a := fun a b => hV.apply b a
  have h1 : ∀ a b, star ((1 : Matrix d d ℂ) a b) = (1 : Matrix d d ℂ) b a :=
    fun a b => (Matrix.isHermitian_one (n := d) (α := ℂ)).apply b a
  simp only [BB, BS, star_add, star_mul', hs, h1]

theorem BB_TS (hd : Fintype.card d = 4) (hU : U.IsHermitian) (hV : V.IsHermitian) (h2 : V * V = 1)
    (h0 : V.trace = 0) :
    ∑ a, ∑ b, ∑ c, ∑ x, ∑ y, ∑ z, BB U a b c x y z * TS V a b c x y z = 28 * (U * V).trace := by
  have h := congrArg star (TT_BS V U hd h2 h0)
  have e : star (V * U).trace = (U * V).trace := by
    rw [← Matrix.trace_conjTranspose, Matrix.conjTranspose_mul, hU.eq, hV.eq]
  have s28 : star (28 : ℂ) = 28 := by rw [Complex.star_def, Complex.conj_ofNat]
  rw [star_mul', e, s28] at h
  rw [← h]
  simp only [star_sum, star_mul', ← star_TT V hV, ← star_BB U hU, star_star]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ =>
    Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => mul_comm _ _

/-- **Third moment.** For Hermitian involutions of trace 0 on `ℂ⁴` and any real weights. -/
theorem third_moment (hd : Fintype.card d = 4) (f : ι → ℝ) (U : ι → Matrix d d ℂ)
    (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0) :
    0 ≤ (∑ i, ∑ j, (f i * f j : ℂ) * ((U i * U j).trace * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
      - 98 / 37 * (U i * U j).trace)).re := by
  have g := gram_nonneg f (fun i (x : d × d × d × d × d × d) =>
    TT (U i) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2
      - 7 / 37 * BB (U i) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2)
  have k : ∀ i j, ∑ x : d × d × d × d × d × d,
      (TT (U i) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2
        - 7 / 37 * BB (U i) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2)
      * star (TT (U j) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2
        - 7 / 37 * BB (U j) x.1 x.2.1 x.2.2.1 x.2.2.2.1 x.2.2.2.2.1 x.2.2.2.2.2)
      = 2 * ((U i * U j).trace * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
        - 98 / 37 * (U i * U j).trace) := by
    intro i j
    have s7 : star (7 / 37 : ℂ) = 7 / 37 := by
      have : (7 / 37 : ℂ) = ((7 / 37 : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.star_def, Complex.conj_ofReal]
    have p : ∀ a b c x y z, (TT (U i) a b c x y z - 7 / 37 * BB (U i) a b c x y z)
        * star (TT (U j) a b c x y z - 7 / 37 * BB (U j) a b c x y z)
        = TT (U i) a b c x y z * TS (U j) a b c x y z - 7 / 37 * (TT (U i) a b c x y z * BS (U j) a b c x y z)
          - 7 / 37 * (BB (U i) a b c x y z * TS (U j) a b c x y z)
          + 49 / 1369 * (BB (U i) a b c x y z * BS (U j) a b c x y z) := by
      intro a b c x y z
      rw [star_sub, star_mul', s7, star_TT _ (hH j), star_BB _ (hH j)]; ring
    simp only [Fintype.sum_prod_type, p, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [TT_TS, TT_BS _ _ hd (hU i) (h0 i), BB_TS _ _ hd (hH i) (hH j) (hU j) (h0 j), BB_BS _ _ hd (h0 i) (h0 j)]
    ring
  simp only [k] at g
  have e : ∑ i, ∑ j, (f i * f j : ℂ) * (2 * ((U i * U j).trace * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
        - 98 / 37 * (U i * U j).trace))
      = ((2 : ℝ) : ℂ) * ∑ i, ∑ j, (f i * f j : ℂ) * ((U i * U j).trace * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace)
        - 98 / 37 * (U i * U j).trace) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by push_cast; ring
  rw [e, Complex.re_ofReal_mul] at g
  linarith

/-- Second moment with any real weights. -/
theorem second_moment' (hd : Fintype.card d = 4) (f : ι → ℝ) (U : ι → Matrix d d ℂ)
    (hH : ∀ i, (U i).IsHermitian) (hU : ∀ i, U i * U i = 1) (h0 : ∀ i, (U i).trace = 0) :
    0 ≤ (∑ i, ∑ j, (f i * f j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace - 4 / 5)).re := by
  have g := gram_nonneg f (fun i (x : (d × d) × (d × d)) => sq4 (U i) x - 1 / 5 * sq4 1 x)
  have k : ∀ i j, ∑ x : (d × d) × (d × d), (sq4 (U i) x - 1 / 5 * sq4 1 x) * star (sq4 (U j) x - 1 / 5 * sq4 1 x)
      = 2 * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace - 4 / 5) := by
    intro i j
    have s5 : star (1 / 5 : ℂ) = 1 / 5 := by
      have : (1 / 5 : ℂ) = ((1 / 5 : ℝ) : ℂ) := by push_cast; ring
      rw [this, Complex.star_def, Complex.conj_ofReal]
    have p : ∀ x, (sq4 (U i) x - 1 / 5 * sq4 1 x) * star (sq4 (U j) x - 1 / 5 * sq4 1 x)
        = sq4 (U i) x * star (sq4 (U j) x) - 1 / 5 * (sq4 (U i) x * star (sq4 1 x))
          - 1 / 5 * (sq4 1 x * star (sq4 (U j) x)) + 1 / 25 * (sq4 1 x * star (sq4 (1 : Matrix d d ℂ) x)) := by
      intro x; rw [star_sub, star_mul', s5]; ring
    simp only [p, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [sq4_inner _ _ (hH j), sq4_inner _ _ Matrix.isHermitian_one, sq4_inner _ _ (hH j),
      sq4_inner _ _ Matrix.isHermitian_one]
    have hc : (Fintype.card d : ℂ) = 4 := by exact_mod_cast hd
    simp only [mul_one, one_mul, h0, hU, Matrix.trace_one, hc]; ring
  simp only [k] at g
  have e : ∑ i, ∑ j, (f i * f j : ℂ) * (2 * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace - 4 / 5))
      = ((2 : ℝ) : ℂ) * ∑ i, ∑ j, (f i * f j : ℂ) * ((U i * U j).trace ^ 2 + (U i * U j * (U i * U j)).trace - 4 / 5) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by push_cast; ring
  rw [e, Complex.re_ofReal_mul] at g
  linarith
end FinsterForced
end SQ1

section SK0
namespace FinsterForced
/-! A verified positivity checker on the unit square, in integer arithmetic. -/
def ev : List ℤ → ℝ → ℝ
  | [], _ => 0
  | c :: l, y => c + y * ev l y
def ev2 : List (List ℤ) → ℝ → ℝ → ℝ
  | [], _, _ => 0
  | r :: L, x, y => ev r y + x * ev2 L x y
def add : List ℤ → List ℤ → List ℤ
  | [], m => m
  | a :: l, [] => a :: l
  | a :: l, b :: m => (a + b) :: add l m
theorem ev_add (l m : List ℤ) (y : ℝ) : ev (add l m) y = ev l y + ev m y := by
  induction l generalizing m with
  | nil => simp [add, ev]
  | cons a l ih => cases m with
    | nil => simp [add, ev]
    | cons b m => simp only [add, ev, ih]; push_cast; ring
def add2 : List (List ℤ) → List (List ℤ) → List (List ℤ)
  | [], m => m
  | a :: l, [] => a :: l
  | a :: l, b :: m => add a b :: add2 l m
theorem ev2_add (l m : List (List ℤ)) (x y : ℝ) : ev2 (add2 l m) x y = ev2 l x y + ev2 m x y := by
  induction l generalizing m with
  | nil => simp [add2, ev2]
  | cons a l ih => cases m with
    | nil => simp [add2, ev2]
    | cons b m => simp only [add2, ev2, ih, ev_add]; ring

/-- `l(y+1)` -/
def sh : List ℤ → List ℤ
  | [] => []
  | c :: l => let s := sh l; add (c :: s) s
theorem ev_sh (l : List ℤ) (y : ℝ) : ev (sh l) y = ev l (y + 1) := by
  induction l with
  | nil => simp [sh, ev]
  | cons c l ih => simp only [sh, ev_add, ev, ih]; ring
def sh2 : List (List ℤ) → List (List ℤ)
  | [] => []
  | r :: L => let s := sh2 L; add2 (r :: s) s
theorem ev2_sh (L : List (List ℤ)) (x y : ℝ) : ev2 (sh2 L) x y = ev2 L (x + 1) y := by
  induction L with
  | nil => simp [sh2, ev2]
  | cons c l ih => simp only [sh2, ev2_add, ev2, ih]; ring

/-- `2^(length) * l(y/2)` -/
def hf : List ℤ → List ℤ
  | [] => []
  | c :: l => (2 ^ (l.length + 1) * c) :: hf l
theorem ev_hf (l : List ℤ) (y : ℝ) : ev (hf l) y = 2 ^ l.length * ev l (y / 2) := by
  induction l with
  | nil => simp [hf, ev]
  | cons c l ih => simp only [hf, ev, ih, List.length_cons]; push_cast; ring
def hf2 : List (List ℤ) → List (List ℤ)
  | [] => []
  | r :: L => (r.map (2 ^ (L.length + 1) * ·)) :: hf2 L
theorem ev_map (k : ℤ) (l : List ℤ) (y : ℝ) : ev (l.map (k * ·)) y = k * ev l y := by
  induction l with
  | nil => simp [ev]
  | cons c l ih => simp only [List.map, ev, ih]; push_cast; ring
theorem ev2_hf (L : List (List ℤ)) (x y : ℝ) : ev2 (hf2 L) x y = 2 ^ L.length * ev2 L (x / 2) y := by
  induction L with
  | nil => simp [hf2, ev2]
  | cons c l ih => simp only [hf2, ev2, ih, ev_map, List.length_cons]; push_cast; ring
/-- halve in `y`, all rows padded to the common length `n` -/
def hfr (n : ℕ) : List ℤ → List ℤ
  | [] => []
  | c :: l => (2 ^ n * c) :: hfr (n - 1) l
theorem ev_hfr (n : ℕ) (l : List ℤ) (h : l.length ≤ n + 1) (y : ℝ) : ev (hfr n l) y = 2 ^ n * ev l (y / 2) := by
  induction l generalizing n with
  | nil => simp [hfr, ev]
  | cons c l ih =>
    simp only [hfr, ev]
    cases l with
    | nil => simp [hfr, ev]
    | cons d l =>
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by simp at h; omega⟩
      rw [Nat.add_sub_cancel, ih m (by simp at h ⊢; omega)]; push_cast; ring
theorem ev2_hfr (n : ℕ) (L : List (List ℤ)) (h : ∀ r ∈ L, r.length ≤ n + 1) (x y : ℝ) :
    ev2 (L.map (hfr n)) x y = 2 ^ n * ev2 L x (y / 2) := by
  induction L with
  | nil => simp [ev2]
  | cons r L ih =>
    simp only [List.map, ev2]
    rw [ev_hfr n r (h r (List.mem_cons_self _ _)), ih fun s hs => h s (List.mem_cons_of_mem _ hs)]; ring
theorem ev2_shr (L : List (List ℤ)) (x y : ℝ) : ev2 (L.map sh) x y = ev2 L x (y + 1) := by
  induction L with
  | nil => simp [ev2]
  | cons r L ih => simp only [List.map, ev2, ih, ev_sh]

/-! Bernstein test: rewrite `p(u)` as `Σ B_i u^i v^(n-i)` with `v = 1 - u`. -/
def evh : List ℤ → ℝ → ℝ → ℝ
  | [], _, _ => 0
  | c :: l, u, v => c * v ^ l.length + u * evh l u v
def pw : ℕ → List ℤ
  | 0 => [1]
  | k + 1 => add (0 :: pw k) (pw k ++ [0])
theorem add_len (l m : List ℤ) (h : l.length = m.length) : (add l m).length = l.length := by
  induction l generalizing m with
  | nil => simp [add]; simpa using h.symm
  | cons a l ih => cases m with
    | nil => simp at h
    | cons b m => simp only [add, List.length_cons]; rw [ih m (by simpa using h)]
theorem evh_add (l m : List ℤ) (h : l.length = m.length) (u v : ℝ) : evh (add l m) u v = evh l u v + evh m u v := by
  induction l generalizing m with
  | nil => simp [add, evh]
  | cons a l ih => cases m with
    | nil => simp at h
    | cons b m =>
      have h' : l.length = m.length := by simpa using h
      simp only [add, evh, ih m h', add_len l m h']; rw [← h']; push_cast; ring
theorem evh_app (l : List ℤ) (u v : ℝ) : evh (l ++ [0]) u v = v * evh l u v := by
  induction l with
  | nil => simp [evh]
  | cons c l ih =>
    rw [List.cons_append, evh, ih, evh, List.length_append, List.length_singleton]; ring
theorem pw_len (k : ℕ) : (pw k).length = k + 1 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pw, add_len _ _ (by simp)]; simp [ih]
theorem evh_pw (k : ℕ) (u v : ℝ) : evh (pw k) u v = (u + v) ^ k := by
  induction k with
  | zero => simp [pw, evh]
  | succ k ih => rw [pw, evh_add _ _ (by simp), evh_app, evh, ih]; push_cast; ring
def hom : List ℤ → List ℤ
  | [] => []
  | c :: l => add ((pw l.length).map (c * ·)) (0 :: hom l)
theorem hom_len (l : List ℤ) : (hom l).length = l.length := by
  induction l with
  | nil => rfl
  | cons c l ih => rw [hom, add_len _ _ (by simp [pw_len, ih])]; simp [pw_len]
theorem evh_map (c : ℤ) (l : List ℤ) (u v : ℝ) : evh (l.map (c * ·)) u v = c * evh l u v := by
  induction l with
  | nil => simp [evh]
  | cons a l ih => simp only [List.map, evh, ih, List.length_map]; push_cast; ring
theorem evh_hom (l : List ℤ) {u v : ℝ} (h : u + v = 1) : evh (hom l) u v = ev l u := by
  induction l with
  | nil => simp [hom, evh, ev]
  | cons c l ih =>
    rw [hom, evh_add _ _ (by simp [pw_len, hom_len]), evh_map, evh_pw, h, evh, ih, ev]; push_cast; ring
def nn (l : List ℤ) : Bool := l.all fun c => decide (0 ≤ c)
theorem evh_nn (l : List ℤ) (h : nn l = true) {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 ≤ evh l u v := by
  induction l with
  | nil => simp [evh]
  | cons c l ih =>
    simp only [nn, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have hc : (0 : ℝ) ≤ c := by exact_mod_cast h.1
    have := ih h.2
    simp only [evh]; positivity
def evh2 : List (List ℤ) → ℝ → ℝ → ℝ → ℝ
  | [], _, _, _ => 0
  | r :: L, u, v, y => ev r y * v ^ L.length + u * evh2 L u v y
theorem add2_len (l m : List (List ℤ)) (h : l.length = m.length) : (add2 l m).length = l.length := by
  induction l generalizing m with
  | nil => simp [add2]; simpa using h.symm
  | cons a l ih => cases m with
    | nil => simp at h
    | cons b m => simp only [add2, List.length_cons]; rw [ih m (by simpa using h)]
theorem evh2_add (l m : List (List ℤ)) (h : l.length = m.length) (u v y : ℝ) :
    evh2 (add2 l m) u v y = evh2 l u v y + evh2 m u v y := by
  induction l generalizing m with
  | nil => cases m with
    | nil => simp [add2, evh2]
    | cons b m => simp at h
  | cons a l ih => cases m with
    | nil => simp at h
    | cons b m =>
      have h' : l.length = m.length := by simpa using h
      simp only [add2, evh2, ih m h', add2_len l m h', ev_add]; rw [← h']; ring
def hom2 : List (List ℤ) → List (List ℤ)
  | [] => []
  | r :: L => add2 ((pw L.length).map fun b => r.map (b * ·)) ([] :: hom2 L)
theorem hom2_len (L : List (List ℤ)) : (hom2 L).length = L.length := by
  induction L with
  | nil => rfl
  | cons c l ih => rw [hom2, add2_len _ _ (by simp [pw_len, ih])]; simp [pw_len]
theorem evh2_map (r : List ℤ) (l : List ℤ) (u v y : ℝ) :
    evh2 (l.map fun b => r.map (b * ·)) u v y = ev r y * evh l u v := by
  induction l with
  | nil => simp [evh2, evh]
  | cons a l ih => simp only [List.map, evh2, evh, ih, List.length_map, ev_map]; ring
theorem evh2_hom (L : List (List ℤ)) {u v : ℝ} (h : u + v = 1) (y : ℝ) : evh2 (hom2 L) u v y = ev2 L u y := by
  induction L with
  | nil => simp [hom2, evh2, ev2]
  | cons r L ih =>
    rw [hom2, evh2_add _ _ (by simp [pw_len, hom2_len]), evh2_map, evh_pw, h, evh2, ih, ev2]; simp [ev]
def bt (L : List (List ℤ)) : Bool := (hom2 L).all fun r => nn (hom r)
theorem evh2_nn (L : List (List ℤ)) (h : (L.all fun r => nn (hom r)) = true) {u v y : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h2 : 0 ≤ y) (h3 : y ≤ 1) : 0 ≤ evh2 L u v y := by
  induction L with
  | nil => simp [evh2]
  | cons r L ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    have a : 0 ≤ ev r y := by rw [← evh_hom r (show y + (1 - y) = 1 by ring)]; exact evh_nn _ h.1 h2 (by linarith)
    have := ih h.2
    simp only [evh2]; positivity
theorem bt_sound (L : List (List ℤ)) (h : bt L = true) {x y : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (h2 : 0 ≤ y) (h3 : y ≤ 1) :
    0 ≤ ev2 L x y := by
  rw [← evh2_hom L (show x + (1 - x) = 1 by ring) y]; exact evh2_nn _ h h0 (by linarith) h2 h3

inductive T | l | x (a b : T) | y (a b : T)
/-- the checker: `n` bounds the row lengths -/
def chk (n : ℕ) : T → List (List ℤ) → Bool
  | .l, L => bt L
  | .x a b, L => let h := hf2 L; chk n a h && chk n b (sh2 h)
  | .y a b, L => L.all (fun r => decide (r.length ≤ n + 1)) && (let h := L.map (hfr n); chk n a h && chk n b (h.map sh))

theorem chk_sound (n : ℕ) (t : T) (L : List (List ℤ)) (h : chk n t L = true) {x y : ℝ}
    (h0 : 0 ≤ x) (h1 : x ≤ 1) (h2 : 0 ≤ y) (h3 : y ≤ 1) : 0 ≤ ev2 L x y := by
  induction t generalizing L x y with
  | l =>
    exact bt_sound L (by simpa [chk] using h) h0 h1 h2 h3
  | x a b iha ihb =>
    simp only [chk, Bool.and_eq_true] at h
    have p : (0 : ℝ) < 2 ^ L.length := by positivity
    rcases le_total x (1 / 2) with k | k
    · have := iha _ h.1 (x := 2 * x) (by linarith) (by linarith) h2 h3
      rw [ev2_hf, show 2 * x / 2 = x by ring] at this; exact nonneg_of_mul_nonneg_right this p
    · have := ihb _ h.2 (x := 2 * x - 1) (by linarith) (by linarith) h2 h3
      rw [ev2_sh, ev2_hf, show (2 * x - 1 + 1) / 2 = x by ring] at this; exact nonneg_of_mul_nonneg_right this p
  | y a b iha ihb =>
    simp only [chk, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
    have p : (0 : ℝ) < 2 ^ n := by positivity
    rcases le_total y (1 / 2) with k | k
    · have := iha _ h.2.1 (y := 2 * y) h0 h1 (by linarith) (by linarith)
      rw [ev2_hfr n L h.1, show 2 * y / 2 = y by ring] at this; exact nonneg_of_mul_nonneg_right this p
    · have := ihb _ h.2.2 (y := 2 * y - 1) h0 h1 (by linarith) (by linarith)
      rw [ev2_shr, ev2_hfr n L h.1, show (2 * y - 1 + 1) / 2 = y by ring] at this; exact nonneg_of_mul_nonneg_right this p
end FinsterForced
end SK0

section SK1
namespace FinsterForced
noncomputable def GO (x y : ℝ) : ℝ := (117/88) + (-3806397/2200000)*y + (-4967163/2200000)*y^2 + (25659/32000)*y^3 + (-3806397/2200000)*x + (225231/100000)*x*y + (73469/25000)*x*y^2 + (-2609/2500)*x*y^3 + (-4967163/2200000)*x^2 + (73469/25000)*x^2*y + (191771/50000)*x^2*y^2 + (-68089/50000)*x^2*y^3 + (25659/32000)*x^3 + (-2609/2500)*x^3*y + (-68089/50000)*x^3*y^2 + (4843/10000)*x^3*y^3
def mGO : List (List ℤ) := [[104624, -350220, 403506, -151173], [-350220, 3211941744, -4328121600, 1116551304], [403506, -4328121600, 5832414720, -1504727928], [-151173, 1116551304, -1504727928, 388360170]]
def tGO : T := (T.x (T.y T.l T.l) T.l)
theorem cGO : chk 3 tGO mGO = true := by decide +kernel
theorem GO_nonneg (x y : ℝ) (h1 : (-1) ≤ x) (h2 : x ≤ (1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ (1/2)) : 0 ≤ GO x y := by
  have h := chk_sound _ _ _ cGO (x := (x - (-1)) / (3/2)) (y := (y - (-1)) / (3/2))
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGO ((x - (-1)) / (3/2)) ((y - (-1)) / (3/2)) = 70400000 * GO x y := by
    simp only [mGO, ev2, ev, GO]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def GF2 (x y : ℝ) : ℝ := (23/88) + (292933/440000)*y + (3977881/4400000)*y^2 + (12878269/26400000)*y^3 + (19009/960000)*y^4 + (292933/440000)*x + (1450211/2200000)*x*y + (-17087023/13200000)*x*y^2 + (-6813251/4800000)*x*y^3 + (-8243/30000)*x*y^4 + (3977881/4400000)*x^2 + (-17087023/13200000)*x^2*y + (-183101/100000)*x^2*y^2 + (-208957/150000)*x^2*y^3 + (-113599/60000)*x^2*y^4 + (12878269/26400000)*x^3 + (-6813251/4800000)*x^3*y + (-208957/150000)*x^3*y^2 + (208717/75000)*x^3*y^3 + (219619/75000)*x^3*y^4 + (19009/960000)*x^4 + (-8243/30000)*x^4*y + (-113599/60000)*x^4*y^2 + (219619/75000)*x^4*y^3 + (266091/50000)*x^4*y^4
def mGF2 : List (List ℤ) := [[149883136, -1366498704, 5051376036, -7184217078, 3399276375], [-1366498704, 35231661576, -120289969350, 145261281231, -57676839264], [5051376036, -120289969350, 406389704688, -495148102416, 204511860828], [-7184217078, 145261281231, -495148102416, 620728208496, -264997862712], [3399276375, -57676839264, 204511860828, -264997862712, 115224321366]]
def tGF2 : T := (T.x (T.y (T.x (T.y T.l T.l) T.l) (T.y T.l (T.y (T.x (T.y T.l T.l) T.l) T.l))) (T.x (T.y T.l T.l) (T.y (T.x (T.y (T.x T.l T.l) T.l) T.l) T.l)))
theorem cGF2 : chk 4 tGF2 mGF2 = true := by decide +kernel
theorem GF2_nonneg (x y : ℝ) (h1 : (-1) ≤ x) (h2 : x ≤ (1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ (1/2)) : 0 ≤ GF2 x y := by
  have h := chk_sound _ _ _ cGF2 (x := (x - (-1)) / (3/2)) (y := (y - (-1)) / (3/2))
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF2 ((x - (-1)) / (3/2)) ((y - (-1)) / (3/2)) = 844800000 * GF2 x y := by
    simp only [mGF2, ev2, ev, GF2]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def GF1 (x y : ℝ) : ℝ := (3232921/4400000) + (-6558907/6600000)*y + (3232921/4400000)*y^2 + (-258929/600000)*x + (-20956121/39600000)*x*y + (-20956121/39600000)*x*y^2 + (-258929/600000)*x*y^3 + (-190069/960000)*x^2 + (48422509/52800000)*x^2*y + (-610037/450000)*x^2*y^2 + (48422509/52800000)*x^2*y^3 + (-190069/960000)*x^2*y^4 + (857911/1440000)*x^3*y + (52192/28125)*x^3*y^2 + (52192/28125)*x^3*y^3 + (857911/1440000)*x^3*y^4 + (1871981/900000)*x^4*y^2 + (-3637/1800)*x^4*y^3 + (1871981/900000)*x^4*y^4 + (-1434233/450000)*x^5*y^3 + (-1434233/450000)*x^5*y^4 + (-592651/112500)*x^6*y^4
def mGF1n : List (List ℤ) := [[592670256, -776415497, 176376062, 236028268, 118189104], [234954056, -497373605, -896251496, 2117606408, -1022416824], [59099900, -787605519, 2585729510, -3299479620, 1360395872], [32036224, -598803227, 2175847388, -2731650416, 1037757512], [-268775496, 2079421036, -5861179984, 7092483376, -3075207168], [156459864, -1188572660, 3376399224, -4249440624, 1998507808], [-26076644, 208613152, -625839456, 834452608, -417226304]]
def tGF1n : T := T.l
theorem cGF1n : chk 4 tGF1n mGF1n = true := by decide +kernel
theorem GF1n_nonneg (x y : ℝ) (h1 : (-1/2) ≤ x) (h2 : x ≤ 0) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF1 x y := by
  have h := chk_sound _ _ _ cGF1n (x := (x - (-1/2)) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF1n ((x - (-1/2)) / (1/2)) ((y - (-1)) / 2) = 316800000 * GF1 x y := by
    simp only [mGF1n, ev2, ev, GF1]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
def mGF1p : List (List ℤ) := [[780368160, -1560736320, 931081248, 0, 0], [0, -242494568, 484989136, -546858048, 0], [-283995424, 1135981696, -1677407830, 1082852268, -250891080], [0, 5417357, -21669428, -167070992, 377480840], [122374164, -734244984, 1633224296, -1637930624, 658937312], [0, 63106252, -378637512, 757275024, -504850016], [-26076644, 208613152, -625839456, 834452608, -417226304]]
def tGF1p : T := (T.x T.l (T.x T.l (T.y T.l (T.x T.l (T.y T.l T.l)))))
theorem cGF1p : chk 4 tGF1p mGF1p = true := by decide +kernel
theorem GF1p_nonneg (x y : ℝ) (h1 : 0 ≤ x) (h2 : x ≤ (1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF1 x y := by
  have h := chk_sound _ _ _ cGF1p (x := (x - 0) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF1p ((x - 0) / (1/2)) ((y - (-1)) / 2) = 316800000 * GF1 x y := by
    simp only [mGF1p, ev2, ev, GF1]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def RF1 (x y : ℝ) : ℝ := (3232921/4400000)*y^2 + (-258929/600000)*y^3 + (-190069/960000)*y^4 + (-6558907/6600000)*x*y + (-20956121/39600000)*x*y^2 + (48422509/52800000)*x*y^3 + (857911/1440000)*x*y^4 + (3232921/4400000)*x^2 + (-20956121/39600000)*x^2*y + (-610037/450000)*x^2*y^2 + (52192/28125)*x^2*y^3 + (1871981/900000)*x^2*y^4 + (-258929/600000)*x^3 + (48422509/52800000)*x^3*y + (52192/28125)*x^3*y^2 + (-3637/1800)*x^3*y^3 + (-1434233/450000)*x^3*y^4 + (-190069/960000)*x^4 + (857911/1440000)*x^4*y + (1871981/900000)*x^4*y^2 + (-1434233/450000)*x^4*y^3 + (-592651/112500)*x^4*y^4
def mDF1 : List (List ℤ) := [[694916864, 1365870960, -5049274716, 7181796042, -3398369337], [455290320, -11742381688, 33671615730, -39763478025, 16992359307], [-561030524, 11223871910, -38312935584, 48941104608, -21348204372], [265992446, -4418164225, 16313701536, -21673119600, 9561241404], [-41955177, 629346641, -2372022708, 3187080468, -1408138776]]
def tDF1 : T := T.l
theorem cDF1 : chk 4 tDF1 mDF1 = true := by decide +kernel
theorem DF1_nonneg (x y : ℝ) (h1 : (-1) ≤ x) (h2 : x ≤ (-1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ (1/2)) : 0 ≤ RF1 x y := by
  have h := chk_sound _ _ _ cDF1 (x := (x - (-1)) / (1/2)) (y := (y - (-1)) / (3/2))
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mDF1 ((x - (-1)) / (1/2)) ((y - (-1)) / (3/2)) = 844800000 * RF1 x y := by
    simp only [mDF1, ev2, ev, RF1]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def GF3 (x y : ℝ) : ℝ := (33937/9900000) + (-533/206250)*y + (33937/9900000)*y^2 + (23971/7425000)*x + (25039/19800000)*x*y + (25039/19800000)*x*y^2 + (23971/7425000)*x*y^3 + (1120219/4950000)*x^2 + (536809/11880000)*x^2*y + (-279251/450000)*x^2*y^2 + (536809/11880000)*x^2*y^3 + (1120219/4950000)*x^2*y^4 + (295751/5400000)*x^3 + (1941107/19800000)*x^3*y + (-14869/56250)*x^3*y^2 + (-14869/56250)*x^3*y^3 + (1941107/19800000)*x^3*y^4 + (295751/5400000)*x^3*y^5 + (106469/1350000)*x^4*y + (5281/7500)*x^4*y^2 + (-494483/450000)*x^4*y^3 + (5281/7500)*x^4*y^4 + (106469/1350000)*x^4*y^5 + (261401/1800000)*x^5*y^2 + (635399/900000)*x^5*y^3 + (635399/900000)*x^5*y^4 + (261401/1800000)*x^5*y^5 + (2782493/1800000)*x^6*y^3 + (-498599/150000)*x^6*y^4 + (2782493/1800000)*x^6*y^5 + (-286261/150000)*x^7*y^4 + (-286261/150000)*x^7*y^5 + (-248923/100000)*x^8*y^5
def mGF3n : List (List ℤ) := [[8947671, 1312167730, -1874813920, 5353844544, -10362399728, 5567799776], [497936912, -11592206800, 47723582336, -98565049312, 97938758272, -36005402752], [-3155086352, 40202328800, -165499022520, 311359909904, -272098098336, 89242481856], [6637789576, -63514303496, 231743321152, -401116859648, 330054068096, -104102007680], [-5141154898, 41589337548, -131598069944, 202834079536, -152325521920, 45186841216], [432989568, -73295904, -12582668736, 42891988128, -52869624192, 22149714048], [1307864184, -13015969824, 51078613080, -98717537424, 93808692384, -34972276416], [-591441048, 5687691768, -21843892224, 41874034752, -40060285056, 15298614144], [73930131, -739301310, 2957205240, -5914410480, 5914410480, -2365764192]]
def tGF3n : T := (T.x T.l T.l)
theorem cGF3n : chk 5 tGF3n mGF3n = true := by decide +kernel
theorem GF3n_nonneg (x y : ℝ) (h1 : (-1/2) ≤ x) (h2 : x ≤ 0) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF3 x y := by
  have h := chk_sound _ _ _ cGF3n (x := (x - (-1/2)) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF3n ((x - (-1/2)) / (1/2)) ((y - (-1)) / 2) = 7603200000 * GF3 x y := by
    simp only [mGF3n, ev2, ev, GF3]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
def mGF3p : List (List ℤ) := [[71775744, -143551488, 104254464, 0, 0, 0], [0, 64023936, -128047872, 98185216, 0, 0], [-491006912, 1964027648, 4575040128, -13078135552, 6882625536, 0], [0, -540970304, 2163881216, -827179264, -2673403904, 1665669632], [1116428192, -6698569152, 14135921536, -11886558464, 2355499520, 1199266816], [0, -128461080, 770766480, -1265493504, -76469184, 1104157824], [-762179484, 6097435872, -19026885768, 28797212400, -21009809568, 5876625216], [0, -226718712, 1813749696, -5441249088, 7254998784, -3627499392], [73930131, -739301310, 2957205240, -5914410480, 5914410480, -2365764192]]
def tGF3p : T := (T.y (T.y (T.x T.l (T.y (T.x T.l T.l) T.l)) T.l) (T.x T.l (T.x T.l T.l)))
theorem cGF3p : chk 5 tGF3p mGF3p = true := by decide +kernel
theorem GF3p_nonneg (x y : ℝ) (h1 : 0 ≤ x) (h2 : x ≤ (1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF3 x y := by
  have h := chk_sound _ _ _ cGF3p (x := (x - 0) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF3p ((x - 0) / (1/2)) ((y - (-1)) / 2) = 7603200000 * GF3 x y := by
    simp only [mGF3p, ev2, ev, GF3]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def RF3 (x y : ℝ) : ℝ := (33937/9900000)*y^2 + (23971/7425000)*y^3 + (1120219/4950000)*y^4 + (295751/5400000)*y^5 + (-533/206250)*x*y + (25039/19800000)*x*y^2 + (536809/11880000)*x*y^3 + (1941107/19800000)*x*y^4 + (106469/1350000)*x*y^5 + (33937/9900000)*x^2 + (25039/19800000)*x^2*y + (-279251/450000)*x^2*y^2 + (-14869/56250)*x^2*y^3 + (5281/7500)*x^2*y^4 + (261401/1800000)*x^2*y^5 + (23971/7425000)*x^3 + (536809/11880000)*x^3*y + (-14869/56250)*x^3*y^2 + (-494483/450000)*x^3*y^3 + (635399/900000)*x^3*y^4 + (2782493/1800000)*x^3*y^5 + (1120219/4950000)*x^4 + (1941107/19800000)*x^4*y + (5281/7500)*x^4*y^2 + (635399/900000)*x^4*y^3 + (-498599/150000)*x^4*y^4 + (-286261/150000)*x^4*y^5 + (295751/5400000)*x^5 + (106469/1350000)*x^5*y + (261401/1800000)*x^5*y^2 + (2782493/1800000)*x^5*y^3 + (-286261/150000)*x^5*y^4 + (-248923/100000)*x^5*y^5
def mDF3 : List (List ℤ) := [[7433216, 5529381888, 23959143936, -113911920000, 150383666880, -64963950480], [1843127296, -77687825152, 262857242112, -340955208576, 166661221248, -14881261032], [2662127104, 87619080704, -431233735680, 773253014688, -603307590336, 172240314840], [-4218960000, -37883912064, 257751004896, -535731698304, 471402528300, -151201554174], [1856588480, 6172637824, -67034176704, 157134176100, -149059342476, 50701298274], [-267341360, -183719272, 6379270920, -16800172686, 16900432758, -5988340611]]
def tDF3 : T := (T.y (T.y (T.x (T.y T.l T.l) (T.x (T.y T.l T.l) T.l)) (T.x T.l (T.y (T.x T.l (T.y (T.x T.l T.l) (T.x T.l T.l))) T.l))) T.l)
theorem cDF3 : chk 5 tDF3 mDF3 = true := by decide +kernel
theorem DF3_nonneg (x y : ℝ) (h1 : (-1) ≤ x) (h2 : x ≤ (-1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ (1/2)) : 0 ≤ RF3 x y := by
  have h := chk_sound _ _ _ cDF3 (x := (x - (-1)) / (1/2)) (y := (y - (-1)) / (3/2))
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mDF3 ((x - (-1)) / (1/2)) ((y - (-1)) / (3/2)) = 10137600000 * RF3 x y := by
    simp only [mDF3, ev2, ev, RF3]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def GF4 (x y : ℝ) : ℝ := (20473/9900000) + (-113/33000)*y + (20473/9900000)*y^2 + (93119/14850000)*x + (-127003/19800000)*x*y + (-127003/19800000)*x*y^2 + (93119/14850000)*x*y^3 + (794653/9900000)*x^2 + (3009887/59400000)*x^2*y + (-10639/45000)*x^2*y^2 + (3009887/59400000)*x^2*y^3 + (794653/9900000)*x^2*y^4 + (97457/5400000)*x^3 + (312467/6600000)*x^3*y + (-41641/450000)*x^3*y^2 + (-41641/450000)*x^3*y^3 + (312467/6600000)*x^3*y^4 + (97457/5400000)*x^3*y^5 + (200987/1350000)*x^4*y + (991/3750)*x^4*y^2 + (-569233/450000)*x^4*y^3 + (991/3750)*x^4*y^4 + (200987/1350000)*x^4*y^5 + (7863/200000)*x^5*y^2 + (33967/100000)*x^5*y^3 + (33967/100000)*x^5*y^4 + (7863/200000)*x^5*y^5 + (3090931/1800000)*x^6*y^3 + (-466093/450000)*x^6*y^4 + (3090931/1800000)*x^6*y^5 + (-15023/12500)*x^7*y^4 + (-15023/12500)*x^7*y^5 + (-1105697/300000)*x^8*y^5
def mGF4n : List (List ℤ) := [[9791151, 452353258, -2999904304, 11049945504, -15201754160, 6725775584], [141254432, -4527271384, 27388540928, -72444893536, 82141674112, -33051132928], [-973011512, 13710893192, -66313314888, 146198659760, -148026278112, 56762228160], [1647947752, -12935034272, 41824025344, -67325944256, 54680855168, -19875037952], [407482790, -11639204940, 67841334616, -161938643504, 172382534720, -66553342592], [-2943675504, 32705658216, -139212938304, 285910602912, -284174174592, 109316528640], [2533940640, -25402059144, 101042841768, -199322882352, 194928069600, -75560498112], [-875712024, 8614341648, -33886252224, 66630275712, -65488046976, 25738327296], [109464003, -1094640030, 4378560120, -8757120240, 8757120240, -3502848096]]
def tGF4n : T := (T.x (T.y (T.y T.l T.l) (T.y T.l T.l)) T.l)
theorem cGF4n : chk 5 tGF4n mGF4n = true := by decide +kernel
theorem GF4n_nonneg (x y : ℝ) (h1 : (-1/2) ≤ x) (h2 : x ≤ 0) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF4 x y := by
  have h := chk_sound _ _ _ cGF4n (x := (x - (-1/2)) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF4n ((x - (-1/2)) / (1/2)) ((y - (-1)) / 2) = 7603200000 * GF4 x y := by
    simp only [mGF4n, ev2, ev, GF4]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
def mGF4p : List (List ℤ) := [[57481728, -114963456, 62893056, 0, 0, 0], [0, 191799936, -383599872, 190707712, 0, 0], [-336877376, 1347509504, 708398976, -4111816960, 2441174016, 0], [0, -274338752, 1097355008, -771219712, -652270592, 548877824], [710774240, -4264645440, 7899650176, -3167631104, -3650521600, 2263917568], [0, -105363720, 632182320, -1189634688, 543989952, 298919808], [-531051444, 4248411552, -13561240440, 21889680912, -18288892512, 6528046272], [0, -142778592, 1142228736, -3426686208, 4568914944, -2284457472], [109464003, -1094640030, 4378560120, -8757120240, 8757120240, -3502848096]]
def tGF4p : T := (T.y (T.x T.l (T.y (T.y T.l T.l) T.l)) (T.x T.l T.l))
theorem cGF4p : chk 5 tGF4p mGF4p = true := by decide +kernel
theorem GF4p_nonneg (x y : ℝ) (h1 : 0 ≤ x) (h2 : x ≤ (1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ 1) : 0 ≤ GF4 x y := by
  have h := chk_sound _ _ _ cGF4p (x := (x - 0) / (1/2)) (y := (y - (-1)) / 2)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mGF4p ((x - 0) / (1/2)) ((y - (-1)) / 2) = 7603200000 * GF4 x y := by
    simp only [mGF4p, ev2, ev, GF4]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
noncomputable def RF4 (x y : ℝ) : ℝ := (20473/9900000)*y^2 + (93119/14850000)*y^3 + (794653/9900000)*y^4 + (97457/5400000)*y^5 + (-113/33000)*x*y + (-127003/19800000)*x*y^2 + (3009887/59400000)*x*y^3 + (312467/6600000)*x*y^4 + (200987/1350000)*x*y^5 + (20473/9900000)*x^2 + (-127003/19800000)*x^2*y + (-10639/45000)*x^2*y^2 + (-41641/450000)*x^2*y^3 + (991/3750)*x^2*y^4 + (7863/200000)*x^2*y^5 + (93119/14850000)*x^3 + (3009887/59400000)*x^3*y + (-41641/450000)*x^3*y^2 + (-569233/450000)*x^3*y^3 + (33967/100000)*x^3*y^4 + (3090931/1800000)*x^3*y^5 + (794653/9900000)*x^4 + (312467/6600000)*x^4*y + (991/3750)*x^4*y^2 + (33967/100000)*x^4*y^3 + (-466093/450000)*x^4*y^4 + (-15023/12500)*x^4*y^5 + (97457/5400000)*x^5 + (200987/1350000)*x^5*y + (7863/200000)*x^5*y^2 + (3090931/1800000)*x^5*y^3 + (-15023/12500)*x^5*y^4 + (-1105697/300000)*x^5*y^5
def mDF4 : List (List ℤ) := [[7433216, 27347625984, -117961122816, 205535387520, -166896899712, 51972058512], [9115875328, -179574084352, 733845094656, -1283207733504, 1043554966272, -323292300408], [-13106791424, 244615031552, -1023639889536, 1827947933856, -1509077861280, 472157886024], [7612421760, -142578637056, 609315977952, -1106105818752, 924587061156, -291878988786], [-2060455552, 38650183936, -167675317920, 308195687052, -260324899164, 82883309454], [213876784, -3991262968, 17487329112, -32430998754, 27627769818, -8866584243]]
def tDF4 : T := (T.y (T.y T.l (T.x T.l (T.y T.l T.l))) (T.y T.l (T.x (T.y T.l (T.x (T.y T.l T.l) T.l)) T.l)))
theorem cDF4 : chk 5 tDF4 mDF4 = true := by decide +kernel
theorem DF4_nonneg (x y : ℝ) (h1 : (-1) ≤ x) (h2 : x ≤ (-1/2)) (h3 : (-1) ≤ y) (h4 : y ≤ (1/2)) : 0 ≤ RF4 x y := by
  have h := chk_sound _ _ _ cDF4 (x := (x - (-1)) / (1/2)) (y := (y - (-1)) / (3/2))
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
    (by apply div_nonneg <;> linarith) (by rw [div_le_one (by norm_num)]; linarith)
  have e : ev2 mDF4 ((x - (-1)) / (1/2)) ((y - (-1)) / (3/2)) = 10137600000 * RF4 x y := by
    simp only [mDF4, ev2, ev, RF4]; push_cast; ring
  rw [e] at h; exact nonneg_of_mul_nonneg_right h (by norm_num)
end FinsterForced
end SK1

section SC0
namespace FinsterForced
/-! Exact certificate at `κ = 1/7`. `x = 3/(1+s) - 1`. -/
noncomputable def W (x y : ℝ) : ℝ := (13/44) + (-341683/1100000)*y + (1369/10000)*y^2 + (-1250021/3300000)*y^3 + (-18413/120000)*y^4 + (-341683/1100000)*x + (-83323/100000)*x*y + (1579/5000)*x*y^2 + (57193/50000)*x*y^3 + (4487/10000)*x*y^4 + (1369/10000)*x^2 + (1579/5000)*x^2*y + (-8541/20000)*x^2*y^2 + (138167/100000)*x^2*y^3 + (53007/25000)*x^2*y^4 + (-1250021/3300000)*x^3 + (57193/50000)*x^3*y + (138167/100000)*x^3*y^2 + (-3113/1250)*x^3*y^3 + (-300897/100000)*x^3*y^4 + (-18413/120000)*x^4 + (4487/10000)*x^4*y + (53007/25000)*x^4*y^2 + (-300897/100000)*x^4*y^3 + (-266091/50000)*x^4*y^4
noncomputable def O (x y : ℝ) : ℝ := (117/88) + (-3806397/2200000)*y + (-4967163/2200000)*y^2 + (25659/32000)*y^3 + (-3806397/2200000)*x + (225231/100000)*x*y + (73469/25000)*x*y^2 + (-2609/2500)*x*y^3 + (-4967163/2200000)*x^2 + (73469/25000)*x^2*y + (191771/50000)*x^2*y^2 + (-68089/50000)*x^2*y^3 + (25659/32000)*x^3 + (-2609/2500)*x^3*y + (-68089/50000)*x^3*y^2 + (4843/10000)*x^3*y^3
noncomputable def Y (x y : ℝ) : ℝ := (13/396) + (-10017/100000)*y + (8149/100000)*y^2 + (-3863/50000)*y^3 + (-1077/12500)*y^4 + (-231/100000)*y^5 + (-10017/100000)*x + (17979/100000)*x*y + (1087/20000)*x*y^2 + (15401/100000)*x*y^3 + (-5141/12500)*x*y^4 + (-14089/50000)*x*y^5 + (8149/100000)*x^2 + (1087/20000)*x^2*y + (-3241/25000)*x^2*y^2 + (15651/50000)*x^2*y^3 + (-7349/50000)*x^2*y^4 + (-18201/50000)*x^2*y^5 + (-3863/50000)*x^3 + (15401/100000)*x^3*y + (15651/50000)*x^3*y^2 + (2533/25000)*x^3*y^3 + (-4021/25000)*x^3*y^4 + (-41/2000)*x^3*y^5 + (-1077/12500)*x^4 + (-5141/12500)*x^4*y + (-7349/50000)*x^4*y^2 + (-4021/25000)*x^4*y^3 + (11369/6250)*x^4*y^4 + (140043/100000)*x^4*y^5 + (-231/100000)*x^5 + (-14089/50000)*x^5*y + (-18201/50000)*x^5*y^2 + (-41/2000)*x^5*y^3 + (140043/100000)*x^5*y^4 + (72219/100000)*x^5*y^5
noncomputable def De (x y : ℝ) : ℝ := (-153/50000)*y^2 + (761/100000)*y^3 + (-33049/100000)*y^4 + (-189/100000)*x*y + (-401/25000)*x*y^2 + (323/25000)*x*y^3 + (-1543/50000)*x*y^4 + (-153/50000)*x^2 + (-401/25000)*x^2*y + (43569/50000)*x^2*y^2 + (7873/50000)*x^2*y^3 + (-101489/100000)*x^2*y^4 + (761/100000)*x^3 + (323/25000)*x^3*y + (7873/50000)*x^3*y^2 + (-1679/100000)*x^3*y^3 + (-48759/100000)*x^3*y^4 + (-33049/100000)*x^4 + (-1543/50000)*x^4*y + (-101489/100000)*x^4*y^2 + (-48759/100000)*x^4*y^3 + (67299/12500)*x^4*y^4
noncomputable def H (x y : ℝ) : ℝ := (1+x)/6 + (1+y)/6 - (1+x)*(1+y)/9
noncomputable def PP (x y : ℝ) : ℝ := (1+x)*(1+y)/9
noncomputable def QQ (x y : ℝ) : ℝ := (2-x)*(2-y)/9
noncomputable def MM (x y : ℝ) : ℝ := (1-2*x)*(1-2*y)/9
noncomputable def L2 (x y : ℝ) : ℝ := 1 - W x y + 2*(PP x y*O x y)
noncomputable def L1 (x y : ℝ) : ℝ := 6*(1 - W x y) + O x y*(3*PP x y + 123/148*QQ x y - 3*MM x y) + 3*De x y
noncomputable def L0 (x y : ℝ) : ℝ :=
  6*PP x y*(1 - W x y) + 6/5*QQ x y*L2 x y + 6*Y x y - 42/11*MM x y - 384/55*PP x y
noncomputable def dO : Fin 4 → ℝ := ![117/88, 550747599/715000000000, 8745915559/11014951980000, 24051819585427/34983662236000000]
noncomputable def gO (k : Fin 4) (x : ℝ) : ℝ := (![(1) + (-422933/325000)*x + (-551907/325000)*x^2 + (31361/52000)*x^3, (1)*x + (436250921/550747599)*x^2 + (-385592075/2202990396)*x^3, (1)*x^2 + (-415858223/174918311180)*x^3, (1)*x^3] : Fin 4 → ℝ) k
theorem dO_pos : ∀ k, 0 < dO k := by
  intro k; fin_cases k <;> norm_num [dO]
theorem O_ldl (x y : ℝ) : O x y = ∑ k, dO k * (gO k x * gO k y) := by
  have e : O x y = (117/88)*(((1) + (-422933/325000)*x + (-551907/325000)*x^2 + (31361/52000)*x^3)*((1) + (-422933/325000)*y + (-551907/325000)*y^2 + (31361/52000)*y^3)) + (550747599/715000000000)*(((1)*x + (436250921/550747599)*x^2 + (-385592075/2202990396)*x^3)*((1)*y + (436250921/550747599)*y^2 + (-385592075/2202990396)*y^3)) + (8745915559/11014951980000)*(((1)*x^2 + (-415858223/174918311180)*x^3)*((1)*y^2 + (-415858223/174918311180)*y^3)) + (24051819585427/34983662236000000)*(((1)*x^3)*((1)*y^3)) := by
    simp only [O]; ring
  rw [e]; simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, dO, gO]; simp; ring
noncomputable def dL2 : Fin 5 → ℝ := ![1, 47110213/58080000, 174900582506350501/87448332881250000, 322106683415111663969501671/221634018152047354867200000, 12892085475074528241574425739823/5797920301472009951451030078000000]
noncomputable def gL2 (k : Fin 5) (x : ℝ) : ℝ := (![(1) + (39/176)*x + (-112543/110000)*x^2 + (29171/528000)*x^3 + (79591/240000)*x^4, (1)*x + (155305877/706653195)*x^2 + (-491822345/376881704)*x^3 + (-802771937/1130645112)*x^4, (1)*x^2 + (-170232093352724865/2798409320101608016)*x^3 + (-3062708654051612863/2798409320101608016)*x^4, (1)*x^3 + (423530650503737636336952585/322106683415111663969501671)*x^4, (1)*x^4] : Fin 5 → ℝ) k
theorem dL2_pos : ∀ k, 0 < dL2 k := by
  intro k; fin_cases k <;> norm_num [dL2]
theorem L2_ldl (x y : ℝ) : L2 x y = ∑ k, dL2 k * (gL2 k x * gL2 k y) := by
  have e : L2 x y = (1)*(((1) + (39/176)*x + (-112543/110000)*x^2 + (29171/528000)*x^3 + (79591/240000)*x^4)*((1) + (39/176)*y + (-112543/110000)*y^2 + (29171/528000)*y^3 + (79591/240000)*y^4)) + (47110213/58080000)*(((1)*x + (155305877/706653195)*x^2 + (-491822345/376881704)*x^3 + (-802771937/1130645112)*x^4)*((1)*y + (155305877/706653195)*y^2 + (-491822345/376881704)*y^3 + (-802771937/1130645112)*y^4)) + (174900582506350501/87448332881250000)*(((1)*x^2 + (-170232093352724865/2798409320101608016)*x^3 + (-3062708654051612863/2798409320101608016)*x^4)*((1)*y^2 + (-170232093352724865/2798409320101608016)*y^3 + (-3062708654051612863/2798409320101608016)*y^4)) + (322106683415111663969501671/221634018152047354867200000)*(((1)*x^3 + (423530650503737636336952585/322106683415111663969501671)*x^4)*((1)*y^3 + (423530650503737636336952585/322106683415111663969501671)*y^4)) + (12892085475074528241574425739823/5797920301472009951451030078000000)*(((1)*x^4)*((1)*y^4)) := by
    simp only [L2, W, O, PP]; ring
  rw [e]; simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, dL2, gL2]; simp; ring
noncomputable def dL1 : Fin 5 → ℝ := ![15363/3256, 2320422384373439/3473745000000000, 303510985601936626047/75552952835199173840000, 876207014684487634066042178933/40023386649356179003565796000000, 9774542369831097881554688041906204943/33646349363884325148136019671027200000]
noncomputable def gL1 (k : Fin 5) (x : ℝ) : ℝ := (![(1) + (62641331/128025000)*x + (-11125337/17070000)*x^2 + (244509953/1536300000)*x^3 + (379607591/3072600000)*x^4, (1)*x + (15375901224415705/4640844768746878)*x^2 + (-103304652214704943/27845068612481268)*x^3 + (-387558817626156121/55690137224962536)*x^4, (1)*x^2 + (-39459836824723022537893/13657994352087148172115)*x^3 + (-2008020667226864667185039/54631977408348592688460)*x^4, (1)*x^3 + (73019550932693735892588266603689/3504828058737950536264168715732)*x^4, (1)*x^4] : Fin 5 → ℝ) k
theorem dL1_pos : ∀ k, 0 < dL1 k := by
  intro k; fin_cases k <;> norm_num [dL1]
theorem L1_ldl (x y : ℝ) : L1 x y = ∑ k, dL1 k * (gL1 k x * gL1 k y) := by
  have e : L1 x y = (15363/3256)*(((1) + (62641331/128025000)*x + (-11125337/17070000)*x^2 + (244509953/1536300000)*x^3 + (379607591/3072600000)*x^4)*((1) + (62641331/128025000)*y + (-11125337/17070000)*y^2 + (244509953/1536300000)*y^3 + (379607591/3072600000)*y^4)) + (2320422384373439/3473745000000000)*(((1)*x + (15375901224415705/4640844768746878)*x^2 + (-103304652214704943/27845068612481268)*x^3 + (-387558817626156121/55690137224962536)*x^4)*((1)*y + (15375901224415705/4640844768746878)*y^2 + (-103304652214704943/27845068612481268)*y^3 + (-387558817626156121/55690137224962536)*y^4)) + (303510985601936626047/75552952835199173840000)*(((1)*x^2 + (-39459836824723022537893/13657994352087148172115)*x^3 + (-2008020667226864667185039/54631977408348592688460)*x^4)*((1)*y^2 + (-39459836824723022537893/13657994352087148172115)*y^3 + (-2008020667226864667185039/54631977408348592688460)*y^4)) + (876207014684487634066042178933/40023386649356179003565796000000)*(((1)*x^3 + (73019550932693735892588266603689/3504828058737950536264168715732)*x^4)*((1)*y^3 + (73019550932693735892588266603689/3504828058737950536264168715732)*y^4)) + (9774542369831097881554688041906204943/33646349363884325148136019671027200000)*(((1)*x^4)*((1)*y^4)) := by
    simp only [L1, W, O, De, PP, QQ, MM]; ring
  rw [e]; simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, dL1, gL1]; simp; ring
noncomputable def dL0 : Fin 5 → ℝ := ![58421/112500, 252584140262339/2862921105000000, 2752247029328139724913/75017489657914683000000, 430910417023338834044488147/90824151967828610922129000000, 87235685004458786690058011101/129273125107001650213346444100000]
noncomputable def gL0 (k : Fin 5) (x : ℝ) : ℝ := (![(1)*x + (61925351/38557860)*x^2 + (-86726711/77115720)*x^3 + (-192728497/30846288)*x^4 + (-9230339/2804208)*x^5, (1)*x^2 + (2502531138498301/505168280524678)*x^3 + (-4342004213899505/1010336561049356)*x^4 + (-5846996697307865/1010336561049356)*x^5, (1)*x^3 + (-1324469909086153527247/5504494058656279449826)*x^4 + (-4189832547299063475833/5504494058656279449826)*x^5, (1)*x^4 + (264733130160711461525947264/430910417023338834044488147)*x^5, (1)*x^5] : Fin 5 → ℝ) k
theorem dL0_pos : ∀ k, 0 < dL0 k := by
  intro k; fin_cases k <;> norm_num [dL0]
theorem L0_ldl (x y : ℝ) : L0 x y = ∑ k, dL0 k * (gL0 k x * gL0 k y) := by
  have e : L0 x y = (58421/112500)*(((1)*x + (61925351/38557860)*x^2 + (-86726711/77115720)*x^3 + (-192728497/30846288)*x^4 + (-9230339/2804208)*x^5)*((1)*y + (61925351/38557860)*y^2 + (-86726711/77115720)*y^3 + (-192728497/30846288)*y^4 + (-9230339/2804208)*y^5)) + (252584140262339/2862921105000000)*(((1)*x^2 + (2502531138498301/505168280524678)*x^3 + (-4342004213899505/1010336561049356)*x^4 + (-5846996697307865/1010336561049356)*x^5)*((1)*y^2 + (2502531138498301/505168280524678)*y^3 + (-4342004213899505/1010336561049356)*y^4 + (-5846996697307865/1010336561049356)*y^5)) + (2752247029328139724913/75017489657914683000000)*(((1)*x^3 + (-1324469909086153527247/5504494058656279449826)*x^4 + (-4189832547299063475833/5504494058656279449826)*x^5)*((1)*y^3 + (-1324469909086153527247/5504494058656279449826)*y^4 + (-4189832547299063475833/5504494058656279449826)*y^5)) + (430910417023338834044488147/90824151967828610922129000000)*(((1)*x^4 + (264733130160711461525947264/430910417023338834044488147)*x^5)*((1)*y^4 + (264733130160711461525947264/430910417023338834044488147)*y^5)) + (87235685004458786690058011101/129273125107001650213346444100000)*(((1)*x^5)*((1)*y^5)) := by
    simp only [L0, L2, W, O, Y, PP, QQ, MM]; ring
  rw [e]; simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, dL0, gL0]; simp; ring
end FinsterForced
end SC0

section SK2
namespace FinsterForced

theorem blow (F G : ℝ → ℝ → ℝ) (hs : ∀ x y, F x y = F y x) (hG : ∀ x t, F x (x * t) = x ^ 2 * G x t)
    (hn : ∀ x t, -(1/2) ≤ x → x ≤ 0 → -1 ≤ t → t ≤ 1 → 0 ≤ G x t)
    (hp : ∀ x t, 0 ≤ x → x ≤ 1/2 → -1 ≤ t → t ≤ 1 → 0 ≤ G x t)
    (hd : ∀ x y, -1 ≤ x → x ≤ -(1/2) → -1 ≤ y → y ≤ 1/2 → 0 ≤ F x y)
    (x y : ℝ) (h1 : -1 ≤ x) (h2 : x ≤ 1/2) (h3 : -1 ≤ y) (h4 : y ≤ 1/2) : 0 ≤ F x y := by
  have key : ∀ x y : ℝ, -1 ≤ x → x ≤ 1/2 → -1 ≤ y → y ≤ 1/2 → |y| ≤ |x| → 0 ≤ F x y := by
    intro x y h1 h2 h3 h4 h
    rcases le_total x (-(1/2)) with k | k
    · exact hd x y h1 k h3 h4
    · by_cases x0 : x = 0
      · have y0 : y = 0 := by rw [x0, abs_zero] at h; exact abs_nonpos_iff.mp h
        have := hG x 0; rw [mul_zero] at this; rw [y0, this, x0]; simp
      · have hx : 0 < |x| := abs_pos.mpr x0
        have e : y = x * (y / x) := by field_simp
        have ht : |y / x| ≤ 1 := by rw [abs_div, div_le_one hx]; exact h
        have ht' := abs_le.mp ht
        rw [e, hG]
        refine mul_nonneg (sq_nonneg _) ?_
        rcases le_total x 0 with q | q
        · exact hn _ _ k q ht'.1 ht'.2
        · exact hp _ _ q h2 ht'.1 ht'.2
  rcases le_total |y| |x| with h | h
  · exact key x y h1 h2 h3 h4 h
  · rw [hs]; exact key y x h3 h4 h1 h2 h

variable (x y : ℝ) (h1 : -1 ≤ x) (h2 : x ≤ 1/2) (h3 : -1 ≤ y) (h4 : y ≤ 1/2)
include h1 h2 h3 h4
theorem O_nn : 0 ≤ O x y := by
  have := GO_nonneg x y (by linarith) (by linarith) (by linarith) (by linarith)
  have e : O x y = GO x y := by simp only [O, GO]
  rw [e]; exact this
theorem F2_nn : 0 ≤ 1 - W x y - (PP x y + H x y) * O x y := by
  have := GF2_nonneg x y (by linarith) (by linarith) (by linarith) (by linarith)
  have e : 1 - W x y - (PP x y + H x y) * O x y = GF2 x y := by simp only [W, PP, H, O, GF2]; ring
  rw [e]; exact this
theorem F1_nn : 0 ≤ W x y - H x y * O x y := by
  refine blow (fun x y => W x y - H x y * O x y) GF1 ?_ ?_ ?_ ?_ ?_ x y h1 h2 h3 h4
  · intro x y; simp only [W, H, O]; ring
  · intro x t; simp only [W, H, O, GF1]; ring
  · intro x t a b c d; exact GF1n_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x t a b c d; exact GF1p_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x y a b c d
    have := DF1_nonneg x y (by linarith) (by linarith) (by linarith) (by linarith)
    have e : W x y - H x y * O x y = RF1 x y := by simp only [W, H, O, RF1]; ring
    show 0 ≤ W x y - H x y * O x y; rw [e]; exact this
theorem F3_nn : 0 ≤ W x y * MM x y - Y x y - H x y * De x y := by
  refine blow (fun x y => W x y * MM x y - Y x y - H x y * De x y) GF3 ?_ ?_ ?_ ?_ ?_ x y h1 h2 h3 h4
  · intro x y; simp only [W, H, MM, Y, De]; ring
  · intro x t; simp only [W, H, MM, Y, De, GF3]; ring
  · intro x t a b c d; exact GF3n_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x t a b c d; exact GF3p_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x y a b c d
    have := DF3_nonneg x y (by linarith) (by linarith) (by linarith) (by linarith)
    have e : W x y * MM x y - Y x y - H x y * De x y = RF3 x y := by simp only [W, H, MM, Y, De, RF3]; ring
    show 0 ≤ W x y * MM x y - Y x y - H x y * De x y; rw [e]; exact this
theorem F4_nn : 0 ≤ W x y * MM x y - Y x y + H x y * De x y := by
  refine blow (fun x y => W x y * MM x y - Y x y + H x y * De x y) GF4 ?_ ?_ ?_ ?_ ?_ x y h1 h2 h3 h4
  · intro x y; simp only [W, H, MM, Y, De]; ring
  · intro x t; simp only [W, H, MM, Y, De, GF4]; ring
  · intro x t a b c d; exact GF4n_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x t a b c d; exact GF4p_nonneg x t (by linarith) (by linarith) (by linarith) (by linarith)
  · intro x y a b c d
    have := DF4_nonneg x y (by linarith) (by linarith) (by linarith) (by linarith)
    have e : W x y * MM x y - Y x y + H x y * De x y = RF4 x y := by simp only [W, H, MM, Y, De, RF4]; ring
    show 0 ≤ W x y * MM x y - Y x y + H x y * De x y; rw [e]; exact this
end FinsterForced
end SK2

section SM0
namespace FinsterForced
/-- Lagrangian plus `κ` times the boundedness term, two cells (`n = 2`), points `1 + σU`, `1 + τV` with
principal cosines `a, b`: `Σ|λ|² - (1/4 - κ)(Σ|λ|)²`, where the four moduli come in two pairs. -/
noncomputable def um (σ τ a : ℝ) : ℝ := max |1 + σ * τ * a| (Real.sqrt ((σ ^ 2 - 1) * (τ ^ 2 - 1)))
noncomputable def Lk (κ σ τ a b : ℝ) : ℝ :=
  4 * (um σ τ a ^ 2 + um σ τ b ^ 2) - 4 * ((σ ^ 2 - 1) * (τ ^ 2 - 1)) - (1 - 4 * κ) * (um σ τ a + um σ τ b) ^ 2

theorem um_facts {σ τ : ℝ} (a : ℝ) (hσ : 1 ≤ σ) (hτ : 1 ≤ τ) :
    0 ≤ um σ τ a ∧ (1 + σ * τ * a) ^ 2 ≤ um σ τ a ^ 2 ∧ (σ ^ 2 - 1) * (τ ^ 2 - 1) ≤ um σ τ a ^ 2 ∧
      1 + σ * τ * a ≤ um σ τ a := by
  have m0 : 0 ≤ (σ ^ 2 - 1) * (τ ^ 2 - 1) := mul_nonneg (by nlinarith) (by nlinarith)
  have h0 : 0 ≤ um σ τ a := le_max_of_le_left (abs_nonneg _)
  refine ⟨h0, ?_, ?_, (le_abs_self _).trans (le_max_left _ _)⟩
  · rw [← sq_abs (1 + σ * τ * a)]; exact pow_le_pow_left (abs_nonneg _) (le_max_left _ _) 2
  · calc _ = Real.sqrt ((σ ^ 2 - 1) * (τ ^ 2 - 1)) ^ 2 := (Real.sq_sqrt m0).symm
      _ ≤ _ := pow_le_pow_left (Real.sqrt_nonneg _) (le_max_right _ _) 2

/-- The pointwise step. `Wt, J ≥ 0`, `Wt + J ≤ 1`: a mixture of three easy lower bounds. -/
theorem mix {u v T1 T2 M Wt J : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (h1 : T1 ^ 2 ≤ u ^ 2) (h2 : T2 ^ 2 ≤ v ^ 2)
    (l1 : |T1| ≤ u) (l2 : |T2| ≤ v) (m1 : M ≤ u ^ 2) (m2 : M ≤ v ^ 2) (m3 : M ≤ u * v)
    (w0 : 0 ≤ Wt) (j0 : 0 ≤ J) (wj : Wt + J ≤ 1) :
    22 / 21 * ((1 - Wt) * ((T1 + T2) ^ 2 + T1 ^ 2 + T2 ^ 2) + J * (T1 - T2) ^ 2 + 6 * M * Wt)
      ≤ 4 * (u ^ 2 + v ^ 2) - 3 / 7 * (u + v) ^ 2 := by
  have t12 : T1 * T2 ≤ u * v := by
    calc T1 * T2 ≤ |T1 * T2| := le_abs_self _
      _ = |T1| * |T2| := abs_mul _ _
      _ ≤ u * v := mul_le_mul l1 l2 (abs_nonneg _) hu
  have s : (T1 + T2) ^ 2 + T1 ^ 2 + T2 ^ 2 ≤ (u + v) ^ 2 + u ^ 2 + v ^ 2 := by nlinarith
  have b1 : 22 / 21 * ((T1 + T2) ^ 2 + T1 ^ 2 + T2 ^ 2) ≤ 4 * (u ^ 2 + v ^ 2) - 3 / 7 * (u + v) ^ 2 := by
    nlinarith [sq_nonneg (u - v)]
  have b2 : 22 / 21 * ((T1 + T2) ^ 2 + T1 ^ 2 + T2 ^ 2 + (T1 - T2) ^ 2) ≤ 4 * (u ^ 2 + v ^ 2) - 3 / 7 * (u + v) ^ 2 := by
    nlinarith [sq_nonneg (u - v)]
  have b3 : 22 / 21 * (6 * M) ≤ 4 * (u ^ 2 + v ^ 2) - 3 / 7 * (u + v) ^ 2 := by nlinarith [sq_nonneg (u - v)]
  have c1 := mul_le_mul_of_nonneg_left b1 (by linarith : 0 ≤ 1 - Wt - J)
  have c2 := mul_le_mul_of_nonneg_left b2 j0
  have c3 := mul_le_mul_of_nonneg_left b3 w0
  linarith
end FinsterForced
end SM0

section SM1
namespace FinsterForced

set_option maxHeartbeats 1000000 in
/-- The pointwise bound with the kernel values as numbers. -/
theorem core {z h P N M w o Y e a b u v : ℝ} (hz : 0 ≤ z) (hh : z ≤ h) (hP : 0 < P) (hN : N * P = 1)
    (o0 : 0 ≤ o) (f1 : 0 ≤ w - h * P * o) (f2 : 0 ≤ 1 - w - (P + h * P) * o)
    (f3 : 0 ≤ w * (M * P) - Y - h * P * e) (f4 : 0 ≤ w * (M * P) - Y + h * P * e)
    (ha : |a| ≤ 1) (hb : |b| ≤ 1) (hu : 0 ≤ u) (hv : 0 ≤ v) (l1 : |1 + z * a| ≤ u) (l2 : |1 + z * b| ≤ v)
    (m1 : M ≤ u ^ 2) (m2 : M ≤ v ^ 2) (m3 : M ≤ u * v) :
    22 / 21 * (6 * (1 - w) + 6 * (Y * N) - 42 / 11 * M
        + z * (6 * (1 - w) + 3 * P * o - 3 * (M * P) * o + 3 * e) * (a + b)
        + z ^ 2 * (1 - w + 2 * (P * o)) * ((a + b) ^ 2 + a ^ 2 + b ^ 2)
        + z ^ 3 * P * o / 2 * ((a + b) * ((a + b) ^ 2 + a ^ 2 + b ^ 2)))
      ≤ 4 * (u ^ 2 + v ^ 2) - 4 * M - 3 / 7 * (u + v) ^ 2 := by
  have a1 := abs_le.mp ha; have b1 := abs_le.mp hb
  have N0 : 0 < N := by
    by_contra hc; have := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp hc) hP.le; linarith
  have q0 : 0 ≤ P * o := mul_nonneg hP.le o0
  have zq : z * (P * o) ≤ h * (P * o) := mul_le_mul_of_nonneg_right hh q0
  have zq0 : 0 ≤ z * (P * o) := mul_nonneg hz q0
  obtain ⟨C, hC⟩ : ∃ C, C = (a + b) / 2 := ⟨_, rfl⟩
  have C1 : C ≤ 1 := by rw [hC]; linarith
  have C2 : -1 ≤ C := by rw [hC]; linarith
  have hab : a + b = 2 * C := by rw [hC]; ring
  obtain ⟨Wt, hW⟩ : ∃ Wt, Wt = w - z * (P * o) * C := ⟨_, rfl⟩
  have c1 : z * (P * o) * C ≤ z * (P * o) := by
    simpa using mul_le_mul_of_nonneg_left C1 zq0
  have c2 : -(z * (P * o)) ≤ z * (P * o) * C := by
    have := mul_le_mul_of_nonneg_left C2 zq0; linarith
  have W0 : 0 ≤ Wt := by rw [hW]; linarith
  have W1 : Wt + P * o ≤ 1 := by rw [hW]; linarith
  have mx := mix (T1 := 1 + z * a) (T2 := 1 + z * b) hu hv
    (by rw [← sq_abs (1 + z * a)]; exact pow_le_pow_left (abs_nonneg _) l1 2)
    (by rw [← sq_abs (1 + z * b)]; exact pow_le_pow_left (abs_nonneg _) l2 2) l1 l2 m1 m2 m3 W0 q0 W1
  -- the remaining slack
  have g3 : 0 ≤ w * M - Y * N - h * e := by
    have := mul_nonneg N0.le f3
    have e1 : N * (w * (M * P) - Y - h * P * e) = w * M - Y * N - h * e := by linear_combination (w * M - h * e) * hN
    rwa [e1] at this
  have g4 : 0 ≤ w * M - Y * N + h * e := by
    have := mul_nonneg N0.le f4
    have e1 : N * (w * (M * P) - Y + h * P * e) = w * M - Y * N + h * e := by linear_combination (w * M + h * e) * hN
    rwa [e1] at this
  have g5 : 0 ≤ w * M - Y * N - z * e * C := by
    rcases le_total 0 e with k | k
    · have : z * e * C ≤ h * e := by
        calc z * e * C ≤ z * e * 1 := mul_le_mul_of_nonneg_left C1 (mul_nonneg hz k)
          _ ≤ h * e := by rw [mul_one]; exact mul_le_mul_of_nonneg_right hh k
      linarith
    · have : z * e * C ≤ -(h * e) := by
        have k1 : z * (-e) * (-C) ≤ z * (-e) * 1 := mul_le_mul_of_nonneg_left (by linarith) (mul_nonneg hz (by linarith))
        have k2 : z * (-e) ≤ h * (-e) := mul_le_mul_of_nonneg_right hh (by linarith)
        have k3 : z * (-e) * (-C) = z * e * C := by ring
        have k4 : z * (-e) * 1 = z * (-e) := by ring
        have k5 : h * (-e) = -(h * e) := by ring
        linarith
      linarith
  have id : 6 * (1 - w) + 6 * (Y * N) - 42 / 11 * M
        + z * (6 * (1 - w) + 3 * P * o - 3 * (M * P) * o + 3 * e) * (a + b)
        + z ^ 2 * (1 - w + 2 * (P * o)) * ((a + b) ^ 2 + a ^ 2 + b ^ 2)
        + z ^ 3 * P * o / 2 * ((a + b) * ((a + b) ^ 2 + a ^ 2 + b ^ 2))
      = ((1 - Wt) * ((1 + z * a + (1 + z * b)) ^ 2 + (1 + z * a) ^ 2 + (1 + z * b) ^ 2)
          + P * o * (1 + z * a - (1 + z * b)) ^ 2 + 6 * M * Wt)
        - 42 / 11 * M - 6 * (w * M - Y * N - z * e * C) := by
    rw [hW, hC]; ring
  rw [id]; linarith

noncomputable def X (σ : ℝ) : ℝ := 3 / (1 + σ ^ 2) - 1
theorem X_mem {σ : ℝ} (h : 1 ≤ σ) : -1 ≤ X σ ∧ X σ ≤ 1 / 2 := by
  have p : 0 < 1 + σ ^ 2 := by positivity
  constructor
  · unfold X; have : 0 < 3 / (1 + σ ^ 2) := by positivity
    linarith
  · unfold X; have : 3 / (1 + σ ^ 2) ≤ 3 / 2 := by
      apply div_le_div_of_nonneg_left (by norm_num) (by norm_num); nlinarith
    linarith

set_option maxHeartbeats 1000000 in
/-- **Pointwise certificate at `κ = 1/7`.** -/
theorem pointwise {σ τ a b : ℝ} (hσ : 1 ≤ σ) (hτ : 1 ≤ τ) (ha : |a| ≤ 1) (hb : |b| ≤ 1) :
    22 / 21 * (384 / 55 + (1 + σ ^ 2) * (1 + τ ^ 2) * L0 (X σ) (X τ) + σ * τ * L1 (X σ) (X τ) * (a + b)
        + (σ * τ) ^ 2 * L2 (X σ) (X τ) * ((a + b) ^ 2 + a ^ 2 + b ^ 2 - 6 / 5)
        + (σ * τ) ^ 3 * PP (X σ) (X τ) * O (X σ) (X τ) / 2
          * ((a + b) * ((a + b) ^ 2 + a ^ 2 + b ^ 2) - 123 / 74 * (a + b)))
      ≤ Lk (1 / 7) σ τ a b := by
  obtain ⟨x1, x2⟩ := X_mem hσ
  obtain ⟨y1, y2⟩ := X_mem hτ
  have p1 : 0 < 1 + σ ^ 2 := by positivity
  have p2 : 0 < 1 + τ ^ 2 := by positivity
  set P := 1 / ((1 + σ ^ 2) * (1 + τ ^ 2))
  have hP : 0 < P := by positivity
  have hN : (1 + σ ^ 2) * (1 + τ ^ 2) * P = 1 := by simp only [P]; field_simp
  have ePP : PP (X σ) (X τ) = P := by simp only [PP, X, P]; field_simp; ring
  have eQQ : QQ (X σ) (X τ) = (σ * τ) ^ 2 * P := by simp only [QQ, X, P]; field_simp; ring
  have eMM : MM (X σ) (X τ) = (σ ^ 2 - 1) * (τ ^ 2 - 1) * P := by simp only [MM, X, P]; field_simp; ring
  have eH : H (X σ) (X τ) = (σ ^ 2 + τ ^ 2) / 2 * P := by simp only [H, X, P]; field_simp; ring
  have f0 := O_nn _ _ x1 x2 y1 y2
  have f1 := F1_nn _ _ x1 x2 y1 y2
  have f2 := F2_nn _ _ x1 x2 y1 y2
  have f3 := F3_nn _ _ x1 x2 y1 y2
  have f4 := F4_nn _ _ x1 x2 y1 y2
  rw [eH] at f1 f2 f3 f4; rw [ePP] at f2; rw [eMM] at f3 f4
  obtain ⟨u0, _, m1, _⟩ := um_facts a hσ hτ
  obtain ⟨v0, _, m2, _⟩ := um_facts b hσ hτ
  have m0 : 0 ≤ (σ ^ 2 - 1) * (τ ^ 2 - 1) := mul_nonneg (by nlinarith) (by nlinarith)
  have m3 : (σ ^ 2 - 1) * (τ ^ 2 - 1) ≤ um σ τ a * um σ τ b := by
    calc _ = Real.sqrt ((σ ^ 2 - 1) * (τ ^ 2 - 1)) * Real.sqrt ((σ ^ 2 - 1) * (τ ^ 2 - 1)) :=
          (Real.mul_self_sqrt m0).symm
      _ ≤ _ := mul_le_mul (le_max_right _ _) (le_max_right _ _) (Real.sqrt_nonneg _) u0
  have c := core (z := σ * τ) (h := (σ ^ 2 + τ ^ 2) / 2) (by positivity) (by nlinarith [sq_nonneg (σ - τ)]) hP hN
    f0 f1 f2 f3 f4 ha hb u0 v0 (le_max_left _ _) (le_max_left _ _) m1 m2 m3
  refine le_trans (le_of_eq ?_) (c.trans (le_of_eq ?_))
  · simp only [L0, L1, L2, ePP, eQQ, eMM]
    generalize W (X σ) (X τ) = w; generalize O (X σ) (X τ) = o
    generalize Y (X σ) (X τ) = yy; generalize De (X σ) (X τ) = e
    linear_combination (22 / 21) * (6 * (1 - w) + 6 / 5 * (σ * τ) ^ 2 * (1 - w + 2 * (P * o))
      - 42 / 11 * ((σ ^ 2 - 1) * (τ ^ 2 - 1)) - 384 / 55) * hN
  · unfold Lk; ring
end FinsterForced
end SM1

section SM2
open Finset BigOperators Matrix
namespace FinsterForced
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d]

theorem re_sum (f : ι → ℝ) (T : ι → ι → ℂ) (g : ι → ι → ℝ) (h : ∀ i j, T i j = ((g i j : ℝ) : ℂ)) :
    (∑ i, ∑ j, (f i * f j : ℂ) * T i j).re = ∑ i, ∑ j, f i * f j * g i j := by
  have e : ∀ i j, (f i * f j : ℂ) * T i j = ((f i * f j * g i j : ℝ) : ℂ) := by
    intro i j; rw [h]; push_cast; ring
  simp_rw [e, ← Complex.ofReal_sum, Complex.ofReal_re]

/-- A kernel that is nonnegative against `f f'` stays nonnegative against a positive sum of squares. -/
theorem psd_sum {K : Type*} [Fintype K] (e : K → ℝ) (he : ∀ k, 0 < e k) (g : K → ι → ℝ) (Z : ι → ι → ℝ)
    (hZ : ∀ f : ι → ℝ, 0 ≤ ∑ i, ∑ j, f i * f j * Z i j) (m : ι → ι → ℝ)
    (hm : ∀ i j, m i j = ∑ k, e k * (g k i * g k j)) : 0 ≤ ∑ i, ∑ j, m i j * Z i j := by
  have r : ∑ i, ∑ j, m i j * Z i j = ∑ k, e k * ∑ i, ∑ j, g k i * g k j * Z i j := by
    have s1 : ∀ i j, m i j * Z i j = ∑ k, e k * (g k i * g k j * Z i j) := by
      intro i j; rw [hm, Finset.sum_mul]; exact Finset.sum_congr rfl fun k _ => by ring
    calc ∑ i, ∑ j, m i j * Z i j = ∑ i, ∑ k, ∑ j, e k * (g k i * g k j * Z i j) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          simp_rw [s1]; exact Finset.sum_comm
      _ = ∑ k, ∑ i, ∑ j, e k * (g k i * g k j * Z i j) := Finset.sum_comm
      _ = _ := by
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]
  rw [r]; exact Finset.sum_nonneg fun k _ => mul_nonneg (he k).le (hZ _)

/-- The data of a finite measure on the points `1 + σ U` for two cells. `a, b` are the two principal
cosines of each pair, characterised by the traces of `U_i U_j` and `(U_i U_j)²`. -/
structure Data (c σ : ι → ℝ) (U : ι → Matrix d d ℂ) (a b : ι → ι → ℝ) : Prop where
  card : Fintype.card d = 4
  c0 : ∀ i, 0 ≤ c i
  c1 : ∑ i, c i = 1
  s1 : ∀ i, 1 ≤ σ i
  herm : ∀ i, (U i).IsHermitian
  sq : ∀ i, U i * U i = 1
  tr : ∀ i, (U i).trace = 0
  ha : ∀ i j, |a i j| ≤ 1
  hb : ∀ i j, |b i j| ≤ 1
  t1 : ∀ i j, (U i * U j).trace = ((2 * (a i j + b i j) : ℝ) : ℂ)
  t2 : ∀ i j, (U i * U j * (U i * U j)).trace = ((4 * (a i j ^ 2 + b i j ^ 2) - 4 : ℝ) : ℂ)

variable {c σ : ι → ℝ} {U : ι → Matrix d d ℂ} {a b : ι → ι → ℝ}

theorem Data.k1 (D : Data c σ U a b) (f : ι → ℝ) : 0 ≤ ∑ i, ∑ j, f i * f j * (a i j + b i j) := by
  have h := first_moment f U D.herm
  rw [re_sum f _ _ D.t1] at h
  have e : ∑ i, ∑ j, f i * f j * (2 * (a i j + b i j)) = 2 * ∑ i, ∑ j, f i * f j * (a i j + b i j) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  linarith
theorem Data.k2 (D : Data c σ U a b) (f : ι → ℝ) :
    0 ≤ ∑ i, ∑ j, f i * f j * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5) := by
  have h := second_moment' D.card f U D.herm D.sq D.tr
  rw [re_sum f _ (fun i j => 4 * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5))
    (fun i j => by rw [D.t1, D.t2]; push_cast; ring)] at h
  have e : ∑ i, ∑ j, f i * f j * (4 * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5))
      = 4 * ∑ i, ∑ j, f i * f j * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  linarith
theorem Data.k3 (D : Data c σ U a b) (f : ι → ℝ) :
    0 ≤ ∑ i, ∑ j, f i * f j * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)
      - 123 / 74 * (a i j + b i j)) := by
  have h := third_moment D.card f U D.herm D.sq D.tr
  rw [re_sum f _ (fun i j => 8 * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)
      - 123 / 74 * (a i j + b i j)))
    (fun i j => by rw [D.t1, D.t2]; push_cast; ring)] at h
  have e : ∑ i, ∑ j, f i * f j * (8 * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)
      - 123 / 74 * (a i j + b i j))) = 8 * ∑ i, ∑ j, f i * f j * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)
      - 123 / 74 * (a i j + b i j)) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  linarith

/-- The action with boundedness multiplier `κ`. -/
noncomputable def Act (κ : ℝ) (c σ : ι → ℝ) (a b : ι → ι → ℝ) : ℝ :=
  ∑ i, ∑ j, c i * c j * Lk κ (σ i) (σ j) (a i j) (b i j)

/-- **The bound at `κ = 1/7`, with its remainder.** No radius is fixed. -/
theorem seventh (D : Data c σ U a b) :
    256 / 35 + 22 / 21 * ∑ k, dL0 k * (∑ i, c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) ^ 2 ≤ Act (1 / 7) c σ a b := by
  have W : ∑ i, ∑ j, c i * c j = 1 := by rw [← Finset.sum_mul_sum, D.c1, one_mul]
  have low : ∑ i, ∑ j, c i * c j * (22 / 21 * (384 / 55 + (1 + σ i ^ 2) * (1 + σ j ^ 2) * L0 (X (σ i)) (X (σ j))
        + σ i * σ j * L1 (X (σ i)) (X (σ j)) * (a i j + b i j)
        + (σ i * σ j) ^ 2 * L2 (X (σ i)) (X (σ j)) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5)
        + (σ i * σ j) ^ 3 * PP (X (σ i)) (X (σ j)) * O (X (σ i)) (X (σ j)) / 2
          * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2) - 123 / 74 * (a i j + b i j)))) ≤ Act (1 / 7) c σ a b :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
      mul_le_mul_of_nonneg_left (pointwise (D.s1 i) (D.s1 j) (D.ha i j) (D.hb i j)) (mul_nonneg (D.c0 i) (D.c0 j))
  refine le_trans ?_ low
  have q1 : 0 ≤ ∑ i, ∑ j, c i * c j * (σ i * σ j * L1 (X (σ i)) (X (σ j))) * (a i j + b i j) :=
    psd_sum dL1 dL1_pos (fun k i => c i * σ i * gL1 k (X (σ i))) _ D.k1 _ fun i j => by
      rw [L1_ldl, Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
  have q2 : 0 ≤ ∑ i, ∑ j, c i * c j * ((σ i * σ j) ^ 2 * L2 (X (σ i)) (X (σ j)))
      * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5) :=
    psd_sum dL2 dL2_pos (fun k i => c i * σ i ^ 2 * gL2 k (X (σ i))) _ D.k2 _ fun i j => by
      rw [L2_ldl, Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
  have q3 : 0 ≤ ∑ i, ∑ j, c i * c j * ((σ i * σ j) ^ 3 * PP (X (σ i)) (X (σ j)) * O (X (σ i)) (X (σ j)) / 2)
      * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2) - 123 / 74 * (a i j + b i j)) :=
    psd_sum dO dO_pos (fun k i => c i * σ i ^ 3 * ((1 + X (σ i)) / 3) * gO k (X (σ i)) / Real.sqrt 2) _ D.k3 _ fun i j => by
      have r2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
      have r0 : Real.sqrt 2 ≠ 0 := by positivity
      rw [O_ldl, Finset.mul_sum, Finset.sum_div, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [div_mul_div_comm, r2]; unfold PP; ring
  have q0 : ∑ i, ∑ j, c i * c j * ((1 + σ i ^ 2) * (1 + σ j ^ 2) * L0 (X (σ i)) (X (σ j)))
      = ∑ k, dL0 k * (∑ i, c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) ^ 2 := by
    have s1 : ∀ i j, c i * c j * ((1 + σ i ^ 2) * (1 + σ j ^ 2) * L0 (X (σ i)) (X (σ j)))
        = ∑ k, dL0 k * ((c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) * (c j * (1 + σ j ^ 2) * gL0 k (X (σ j)))) := by
      intro i j; rw [L0_ldl, Finset.mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
    calc _ = ∑ i, ∑ k, ∑ j, dL0 k * ((c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) * (c j * (1 + σ j ^ 2) * gL0 k (X (σ j)))) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          simp_rw [s1]; exact Finset.sum_comm
      _ = ∑ k, ∑ i, ∑ j, dL0 k * ((c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) * (c j * (1 + σ j ^ 2) * gL0 k (X (σ j)))) :=
          Finset.sum_comm
      _ = _ := by
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [sq, Finset.sum_mul_sum, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]
  have split : ∑ i, ∑ j, c i * c j * (22 / 21 * (384 / 55 + (1 + σ i ^ 2) * (1 + σ j ^ 2) * L0 (X (σ i)) (X (σ j))
        + σ i * σ j * L1 (X (σ i)) (X (σ j)) * (a i j + b i j)
        + (σ i * σ j) ^ 2 * L2 (X (σ i)) (X (σ j)) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5)
        + (σ i * σ j) ^ 3 * PP (X (σ i)) (X (σ j)) * O (X (σ i)) (X (σ j)) / 2
          * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2) - 123 / 74 * (a i j + b i j))))
      = 22 / 21 * (384 / 55 * (∑ i, ∑ j, c i * c j)
        + ∑ i, ∑ j, c i * c j * ((1 + σ i ^ 2) * (1 + σ j ^ 2) * L0 (X (σ i)) (X (σ j)))
        + ∑ i, ∑ j, c i * c j * (σ i * σ j * L1 (X (σ i)) (X (σ j))) * (a i j + b i j)
        + ∑ i, ∑ j, c i * c j * ((σ i * σ j) ^ 2 * L2 (X (σ i)) (X (σ j)))
            * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5)
        + ∑ i, ∑ j, c i * c j * ((σ i * σ j) ^ 3 * PP (X (σ i)) (X (σ j)) * O (X (σ i)) (X (σ j)) / 2)
            * ((a i j + b i j) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2) - 123 / 74 * (a i j + b i j))) := by
    rw [← pull (384 / 55) fun i j => c i * c j]
    simp only [← Finset.sum_add_distrib]
    rw [← pull (22 / 21)]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  rw [split, W, q0]; linarith
end FinsterForced
end SM2

section SM3
open Finset BigOperators Matrix
namespace FinsterForced
variable {ι d : Type*} [Fintype ι] [Fintype d] [DecidableEq d]
variable {c σ : ι → ℝ} {U : ι → Matrix d d ℂ} {a b : ι → ι → ℝ}

theorem easy {κ σ τ a b : ℝ} (hκ : κ ≤ 5 / 4) (hσ : 1 ≤ σ) (hτ : 1 ≤ τ) (hκ0 : 0 ≤ 4 + 16 * κ) :
    (4 + 16 * κ) / 6 * (6 + 6 * (σ * τ * (a + b)) + (σ * τ) ^ 2 * ((a + b) ^ 2 + a ^ 2 + b ^ 2))
      - 4 * ((σ ^ 2 - 1) * (τ ^ 2 - 1)) ≤ Lk κ σ τ a b := by
  obtain ⟨u0, u1, _, _⟩ := um_facts a hσ hτ
  obtain ⟨v0, v1, _, _⟩ := um_facts b hσ hτ
  have l1 : |1 + σ * τ * a| ≤ um σ τ a := le_max_left _ _
  have l2 : |1 + σ * τ * b| ≤ um σ τ b := le_max_left _ _
  unfold Lk
  generalize um σ τ a = u at *; generalize um σ τ b = v at *
  have t12 : (1 + σ * τ * a) * (1 + σ * τ * b) ≤ u * v := by
    calc _ ≤ |(1 + σ * τ * a) * (1 + σ * τ * b)| := le_abs_self _
      _ = |1 + σ * τ * a| * |1 + σ * τ * b| := abs_mul _ _
      _ ≤ u * v := mul_le_mul l1 l2 (abs_nonneg _) u0
  have s : 6 + 6 * (σ * τ * (a + b)) + (σ * τ) ^ 2 * ((a + b) ^ 2 + a ^ 2 + b ^ 2) ≤ (u + v) ^ 2 + u ^ 2 + v ^ 2 := by
    have : 6 + 6 * (σ * τ * (a + b)) + (σ * τ) ^ 2 * ((a + b) ^ 2 + a ^ 2 + b ^ 2)
      = 2 * (1 + σ * τ * a) ^ 2 + 2 * (1 + σ * τ * b) ^ 2 + 2 * ((1 + σ * τ * a) * (1 + σ * τ * b)) := by ring
    rw [this]; nlinarith
  have s' := mul_le_mul_of_nonneg_left s (by linarith : 0 ≤ (4 + 16 * κ) / 6)
  have id : 4 * (u ^ 2 + v ^ 2) - (1 - 4 * κ) * (u + v) ^ 2
      = (4 + 16 * κ) / 6 * ((u + v) ^ 2 + u ^ 2 + v ^ 2) + (10 - 8 * κ) / 6 * (u - v) ^ 2 := by ring
  have : 0 ≤ (10 - 8 * κ) / 6 * (u - v) ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  linarith

/-- mean radius squared -/
noncomputable def Sm (c σ : ι → ℝ) : ℝ := ∑ i, c i * σ i ^ 2

theorem mm_sum (D : Data c σ U a b) : ∑ i, ∑ j, c i * c j * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1)) = (Sm c σ - 1) ^ 2 := by
  have h : Sm c σ - 1 = ∑ i, c i * (σ i ^ 2 - 1) := by
    unfold Sm; simp_rw [mul_sub, mul_one, Finset.sum_sub_distrib, D.c1]
  rw [h, sq, Finset.sum_mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem simple_bound (D : Data c σ U a b) {κ : ℝ} (hκ : κ ≤ 5 / 4) (hκ0 : 0 ≤ κ) :
    (4 + 16 * κ) * (1 + Sm c σ ^ 2 / 5) - 4 * (Sm c σ - 1) ^ 2 ≤ Act κ c σ a b := by
  have W : ∑ i, ∑ j, c i * c j = 1 := by rw [← Finset.sum_mul_sum, D.c1, one_mul]
  have low : ∑ i, ∑ j, c i * c j * ((4 + 16 * κ) / 6 * (6 + 6 * (σ i * σ j * (a i j + b i j))
        + (σ i * σ j) ^ 2 * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)) - 4 * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1)))
      ≤ Act κ c σ a b :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
      mul_le_mul_of_nonneg_left (easy hκ (D.s1 i) (D.s1 j) (by linarith)) (mul_nonneg (D.c0 i) (D.c0 j))
  refine le_trans ?_ low
  have q1 := D.k1 fun i => c i * σ i
  have q2 := D.k2 fun i => c i * σ i ^ 2
  have q3 : ∑ i, ∑ j, c i * σ i ^ 2 * (c j * σ j ^ 2) = Sm c σ ^ 2 := by
    rw [sq]; unfold Sm; rw [Finset.sum_mul_sum]
  have split : ∑ i, ∑ j, c i * c j * ((4 + 16 * κ) / 6 * (6 + 6 * (σ i * σ j * (a i j + b i j))
        + (σ i * σ j) ^ 2 * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2)) - 4 * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1)))
      = (4 + 16 * κ) * (∑ i, ∑ j, c i * c j)
        + (4 + 16 * κ) * (∑ i, ∑ j, c i * σ i * (c j * σ j) * (a i j + b i j))
        + (4 + 16 * κ) / 6 * (∑ i, ∑ j, c i * σ i ^ 2 * (c j * σ j ^ 2) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5))
        + (4 + 16 * κ) / 5 * (∑ i, ∑ j, c i * σ i ^ 2 * (c j * σ j ^ 2))
        - 4 * (∑ i, ∑ j, c i * c j * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1))) := by
    rw [← pull (4 + 16 * κ) fun i j => c i * c j,
      ← pull (4 + 16 * κ) fun i j => c i * σ i * (c j * σ j) * (a i j + b i j),
      ← pull ((4 + 16 * κ) / 6) fun i j => c i * σ i ^ 2 * (c j * σ j ^ 2) * ((a i j + b i j) ^ 2 + a i j ^ 2 + b i j ^ 2 - 6 / 5),
      ← pull ((4 + 16 * κ) / 5) fun i j => c i * σ i ^ 2 * (c j * σ j ^ 2),
      ← pull 4 fun i j => c i * c j * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1))]
    simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  rw [split, W, q3, mm_sum D]
  have r1 := mul_nonneg (by linarith : 0 ≤ 4 + 16 * κ) q1
  have r2 := mul_nonneg (by linarith : 0 ≤ (4 + 16 * κ) / 6) q2
  linarith

theorem far_bound (D : Data c σ U a b) : 8 * (Sm c σ - 1) ^ 2 ≤ Act (1 / 2) c σ a b := by
  rw [← mm_sum D, ← pull 8 fun i j => c i * c j * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1))]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  have : 8 * ((σ i ^ 2 - 1) * (σ j ^ 2 - 1)) ≤ Lk (1 / 2) (σ i) (σ j) (a i j) (b i j) := by
    obtain ⟨u0, _, u1, _⟩ := um_facts (a i j) (D.s1 i) (D.s1 j)
    obtain ⟨v0, _, v1, _⟩ := um_facts (b i j) (D.s1 i) (D.s1 j)
    unfold Lk; nlinarith [sq_nonneg (um (σ i) (σ j) (a i j) - um (σ i) (σ j) (b i j)), mul_nonneg u0 v0]
  have h := mul_le_mul_of_nonneg_left this (mul_nonneg (D.c0 i) (D.c0 j))
  linarith

theorem half_bound (D : Data c σ U a b) (h : 2 ≤ Sm c σ) : 88 / 5 ≤ Act (1 / 2) c σ a b := by
  rcases le_total (Sm c σ) 3 with k | k
  · have := simple_bound D (κ := 1 / 2) (by norm_num) (by norm_num); nlinarith
  · have := far_bound D; nlinarith

theorem act_affine (κ : ℝ) : Act κ c σ a b
    = (7 / 5 - 14 / 5 * κ) * Act (1 / 7) c σ a b + (14 / 5 * κ - 2 / 5) * Act (1 / 2) c σ a b := by
  unfold Act
  rw [← pull (7 / 5 - 14 / 5 * κ), ← pull (14 / 5 * κ - 2 / 5)]
  simp only [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by unfold Lk; ring

theorem rem_nonneg (c σ : ι → ℝ) : 0 ≤ ∑ k, dL0 k * (∑ i, c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) ^ 2 :=
  Finset.sum_nonneg fun k _ => mul_nonneg (dL0_pos k).le (sq_nonneg _)

/-- **Free radius.** Two cells, any finite measure on the points `1 + σ U` with `U` a Hermitian involution of
trace 0 and every radius `σ ≥ 1` allowed: for `1/7 ≤ κ ≤ 1/6` the action is at least the words' value. -/
theorem free_radius (D : Data c σ U a b) {κ : ℝ} (h1 : 1 / 7 ≤ κ) (h2 : κ ≤ 1 / 6) :
    16 / 5 + 144 / 5 * κ ≤ Act κ c σ a b := by
  rcases le_total (Sm c σ) 2 with k | k
  · have g := simple_bound D (κ := κ) (by linarith) (by linarith)
    have S1 : 1 ≤ Sm c σ := by
      unfold Sm; rw [← D.c1]
      exact Finset.sum_le_sum fun i _ => by nlinarith [D.c0 i, D.s1 i, mul_nonneg (D.c0 i) (by nlinarith [D.s1 i] : 0 ≤ σ i ^ 2 - 1)]
    generalize Sm c σ = S at *
    have p1 : 0 ≤ 16 / 5 * (1 - κ) * S - 8 / 5 - 32 / 5 * κ := by nlinarith
    have p2 := mul_nonneg (by linarith : 0 ≤ 2 - S) p1
    have e : (4 + 16 * κ) * (1 + S ^ 2 / 5) - 4 * (S - 1) ^ 2 - (16 / 5 + 144 / 5 * κ)
        = (2 - S) * (16 / 5 * (1 - κ) * S - 8 / 5 - 32 / 5 * κ) := by ring
    linarith
  · have g1 := seventh D
    have g2 := half_bound D k
    have g3 := rem_nonneg c σ
    rw [act_affine κ]
    have g4 : 256 / 35 ≤ Act (1 / 7) c σ a b := by linarith
    have r1 := mul_le_mul_of_nonneg_left g4 (by linarith : 0 ≤ 7 / 5 - 14 / 5 * κ)
    have r2 := mul_le_mul_of_nonneg_left g2 (by linarith : 0 ≤ 14 / 5 * κ - 2 / 5)
    linarith

theorem one_le_Sm (D : Data c σ U a b) : 1 ≤ Sm c σ := by
  unfold Sm; rw [← D.c1]
  exact Finset.sum_le_sum fun i _ => by nlinarith [mul_nonneg (D.c0 i) (by nlinarith [D.s1 i] : 0 ≤ σ i ^ 2 - 1)]

theorem sq_from_g (x : ℝ) : x ^ 2 = gL0 1 x + (-2502531138498301/505168280524678) * gL0 2 x + 17094780773990419223181/5504494058656279449826 * gL0 3 x + 46762062879652464770914829/430910417023338834044488147 * gL0 4 x := by
  simp [gL0]; ring

/-- **The radius is forced by the action.** For `1/7 ≤ κ < 1/6`, a measure that reaches the bound has
`σ² = 2` at every point that carries weight. -/
theorem radius_from_action (D : Data c σ U a b) {κ : ℝ} (h1 : 1 / 7 ≤ κ) (h2 : κ < 1 / 6)
    (h : Act κ c σ a b = 16 / 5 + 144 / 5 * κ) (i : ι) (hi : 0 < c i) : σ i ^ 2 = 2 := by
  have S1 := one_le_Sm D
  have k : 2 ≤ Sm c σ := by
    by_contra hc; push_neg at hc
    have g := simple_bound D (κ := κ) (by linarith) (by linarith)
    generalize Sm c σ = S at *
    have p1 : 0 < 16 / 5 * (1 - κ) * S - 8 / 5 - 32 / 5 * κ := by nlinarith
    have p2 := mul_pos (by linarith : 0 < 2 - S) p1
    have e : (4 + 16 * κ) * (1 + S ^ 2 / 5) - 4 * (S - 1) ^ 2 - (16 / 5 + 144 / 5 * κ)
        = (2 - S) * (16 / 5 * (1 - κ) * S - 8 / 5 - 32 / 5 * κ) := by ring
    linarith
  have g1 := seventh D
  have g2 := half_bound D k
  have g3 := rem_nonneg c σ
  rw [act_affine κ] at h
  have r2 := mul_le_mul_of_nonneg_left g2 (by linarith : 0 ≤ 14 / 5 * κ - 2 / 5)
  have g4 : Act (1 / 7) c σ a b ≤ 256 / 35 := by
    have p : 0 < 7 / 5 - 14 / 5 * κ := by linarith
    have : (7 / 5 - 14 / 5 * κ) * Act (1 / 7) c σ a b ≤ (7 / 5 - 14 / 5 * κ) * (256 / 35) := by linarith
    exact le_of_mul_le_mul_left this p
  have z : ∑ k, dL0 k * (∑ i, c i * (1 + σ i ^ 2) * gL0 k (X (σ i))) ^ 2 = 0 := by linarith
  have z' : ∀ k, ∑ i, c i * (1 + σ i ^ 2) * gL0 k (X (σ i)) = 0 := by
    intro k
    have := (Finset.sum_eq_zero_iff_of_nonneg fun k _ => mul_nonneg (dL0_pos k).le (sq_nonneg _)).mp z k (Finset.mem_univ k)
    exact pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp this).resolve_left (dL0_pos k).ne')
  have q : ∑ i, c i * (1 + σ i ^ 2) * X (σ i) ^ 2 = 0 := by
    have e : ∀ i, c i * (1 + σ i ^ 2) * X (σ i) ^ 2 = c i * (1 + σ i ^ 2) * gL0 1 (X (σ i))
        + (-2502531138498301/505168280524678) * (c i * (1 + σ i ^ 2) * gL0 2 (X (σ i))) + (17094780773990419223181/5504494058656279449826) * (c i * (1 + σ i ^ 2) * gL0 3 (X (σ i)))
        + (46762062879652464770914829/430910417023338834044488147) * (c i * (1 + σ i ^ 2) * gL0 4 (X (σ i))) := by
      intro i; rw [sq_from_g (X (σ i))]; ring
    simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum, z']; ring
  have t := (Finset.sum_eq_zero_iff_of_nonneg fun i _ =>
    mul_nonneg (mul_nonneg (D.c0 i) (by positivity : 0 ≤ 1 + σ i ^ 2)) (sq_nonneg _)).mp q i (Finset.mem_univ i)
  have p : 0 < 1 + σ i ^ 2 := by positivity
  have x0 : X (σ i) = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp t).resolve_left (mul_pos hi p).ne')
  unfold X at x0
  have : 3 / (1 + σ i ^ 2) = 1 := by linarith
  rw [div_eq_one_iff_eq p.ne'] at this; linarith
end FinsterForced
end SM3

section SM4
open Finset BigOperators Matrix
namespace FinsterForced
/-- Five mutually other words on two cells, `X⊗1, Z⊗1, Y⊗X, Y⊗Y, Y⊗Z`, over the Gaussian integers. -/
def G0 : Fin 5 → Matrix (Fin 4) (Fin 4) GaussianInt := ![
  !![0,0,1,0; 0,0,0,1; 1,0,0,0; 0,1,0,0],
  !![1,0,0,0; 0,1,0,0; 0,0,-1,0; 0,0,0,-1],
  !![0,0,0,⟨0,-1⟩; 0,0,⟨0,-1⟩,0; 0,⟨0,1⟩,0,0; ⟨0,1⟩,0,0,0],
  !![0,0,0,-1; 0,0,1,0; 0,1,0,0; -1,0,0,0],
  !![0,0,⟨0,-1⟩,0; 0,0,0,⟨0,1⟩; ⟨0,1⟩,0,0,0; 0,⟨0,-1⟩,0,0]]
theorem G0_sq : ∀ i, G0 i * G0 i = 1 := by decide +kernel
theorem G0_other : ∀ i j, i ≠ j → G0 i * G0 j = -(G0 j * G0 i) := by decide +kernel
theorem G0_herm : ∀ i r s, star (G0 i s r) = G0 i r s := by decide +kernel
theorem G0_tr : ∀ i, (G0 i).trace = 0 := by decide +kernel
noncomputable def Gam (i : Fin 5) : Matrix (Fin 4) (Fin 4) ℂ := (G0 i).map GaussianInt.toComplex
noncomputable def sg (b : Bool) : ℝ := if b then 1 else -1
theorem sg2 (b : Bool) : (sg b : ℂ) * sg b = 1 := by cases b <;> simp [sg]
theorem Gam_herm (i : Fin 5) : (Gam i).IsHermitian := by
  ext r s
  rw [Matrix.conjTranspose_apply]; simp only [Gam, Matrix.map_apply]
  rw [← G0_herm i r s, GaussianInt.toComplex_star]; rfl
theorem Gam_mul (i j : Fin 5) : Gam i * Gam j = (G0 i * G0 j).map GaussianInt.toComplex :=
  (Matrix.map_mul (f := GaussianInt.toComplex)).symm
theorem Gam_sq (i : Fin 5) : Gam i * Gam i = 1 := by
  rw [Gam_mul, G0_sq]; exact Matrix.map_one _ (map_zero _) (map_one _)
theorem Gam_tr (i : Fin 5) : (Gam i).trace = 0 := by
  have h := congrArg GaussianInt.toComplex (G0_tr i)
  rw [map_zero, Matrix.trace, map_sum] at h; exact h
theorem Gam_other (i j : Fin 5) (h : i ≠ j) : Gam i * Gam j = -(Gam j * Gam i) := by
  rw [Gam_mul, Gam_mul, G0_other i j h]; ext r s
  rw [Matrix.map_apply, Matrix.neg_apply, Matrix.neg_apply, map_neg, Matrix.map_apply]

/-- The ten signed words. -/
noncomputable def Wd (k : Fin 5 × Bool) : Matrix (Fin 4) (Fin 4) ℂ := (sg k.2 : ℂ) • Gam k.1
noncomputable def cw (k l : Fin 5 × Bool) : ℝ := if k.1 = l.1 then sg k.2 * sg l.2 else 0

theorem Wd_mul (k l : Fin 5 × Bool) : Wd k * Wd l = ((sg k.2 * sg l.2 : ℝ) : ℂ) • (Gam k.1 * Gam l.1) := by
  unfold Wd; rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul]; push_cast; rfl
theorem tr_other (i j : Fin 5) (h : i ≠ j) : (Gam i * Gam j).trace = 0 := by
  have e := congrArg Matrix.trace (Gam_other i j h)
  rw [Matrix.trace_neg, Matrix.trace_mul_comm (Gam j)] at e
  have : (2 : ℂ) * (Gam i * Gam j).trace = 0 := by linear_combination e
  simpa using this
theorem sq_other (i j : Fin 5) (h : i ≠ j) : Gam i * Gam j * (Gam i * Gam j) = -1 := by
  have e := Gam_other j i h.symm
  calc Gam i * Gam j * (Gam i * Gam j) = Gam i * (Gam j * Gam i) * Gam j := by simp only [mul_assoc]
    _ = -(Gam i * Gam i * (Gam j * Gam j)) := by rw [e]; simp only [mul_neg, neg_mul, mul_assoc]
    _ = -1 := by rw [Gam_sq, Gam_sq, one_mul]
theorem sgsq (a b : Bool) : (sg a * sg b) ^ 2 = 1 := by cases a <;> cases b <;> norm_num [sg]
theorem sgabs (a b : Bool) : |sg a * sg b| = 1 := by cases a <;> cases b <;> norm_num [sg]

theorem words_data : Data (ι := Fin 5 × Bool) (d := Fin 4) (fun _ => 1 / 10) (fun _ => Real.sqrt 2) Wd cw cw where
  card := by simp
  c0 := fun _ => by norm_num
  c1 := by simp [Fintype.card_prod]
  s1 := fun _ => by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
  herm := fun k => by
    unfold Matrix.IsHermitian Wd
    rw [Matrix.conjTranspose_smul, (Gam_herm k.1).eq, Complex.star_def, Complex.conj_ofReal]
  sq := fun k => by
    rw [Wd_mul, Gam_sq]
    have : sg k.2 * sg k.2 = 1 := by cases k.2 <;> norm_num [sg]
    rw [this]; simp
  tr := fun k => by unfold Wd; rw [Matrix.trace_smul, Gam_tr, smul_zero]
  ha := fun k l => by unfold cw; split_ifs; exacts [(sgabs _ _).le, by simp]
  hb := fun k l => by unfold cw; split_ifs; exacts [(sgabs _ _).le, by simp]
  t1 := fun k l => by
    rw [Wd_mul, Matrix.trace_smul]; unfold cw
    by_cases h : k.1 = l.1
    · rw [if_pos h, h, Gam_sq, Matrix.trace_one, smul_eq_mul]; simp only [Fintype.card_fin]; push_cast; ring
    · rw [if_neg h, tr_other _ _ h]; simp
  t2 := fun k l => by
    rw [Wd_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.trace_smul]; unfold cw
    have e : ((sg k.2 * sg l.2 : ℝ) : ℂ) * ((sg k.2 * sg l.2 : ℝ) : ℂ) = 1 := by
      rw [← Complex.ofReal_mul, ← sq, sgsq]; simp
    rw [e]
    by_cases h : k.1 = l.1
    · rw [if_pos h, h, Gam_sq, one_mul, Matrix.trace_one, sgsq, smul_eq_mul]; simp only [Fintype.card_fin]; push_cast; ring
    · rw [if_neg h, sq_other _ _ h, Matrix.trace_neg, Matrix.trace_one, smul_eq_mul]; simp only [Fintype.card_fin]; push_cast; ring

theorem Lk_words (κ : ℝ) (e : ℝ) (he : e = 0 ∨ e = 1 ∨ e = -1) :
    Lk κ (Real.sqrt 2) (Real.sqrt 2) e e = if e = 1 then 32 + 144 * κ else 16 * κ := by
  have s : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have m : Real.sqrt ((Real.sqrt 2 ^ 2 - 1) * (Real.sqrt 2 ^ 2 - 1)) = 1 := by rw [s2]; norm_num
  unfold Lk um; rw [m, s, s2]
  rcases he with rfl | rfl | rfl
  · norm_num; ring
  · norm_num; ring
  · norm_num; ring

/-- The ten signed words at `σ² = 2` reach the bound, for every `κ`. -/
theorem words_reach (κ : ℝ) :
    Act κ (ι := Fin 5 × Bool) (fun _ => 1 / 10) (fun _ => Real.sqrt 2) cw cw = 16 / 5 + 144 / 5 * κ := by
  have v : ∀ k l, Lk κ (Real.sqrt 2) (Real.sqrt 2) (cw k l) (cw k l)
      = if k = l then 32 + 144 * κ else 16 * κ := by
    rintro ⟨i, s⟩ ⟨j, t⟩
    have h : cw (i, s) (j, t) = 0 ∨ cw (i, s) (j, t) = 1 ∨ cw (i, s) (j, t) = -1 := by
      unfold cw; by_cases h : i = j
      · cases s <;> cases t <;> simp [h, sg]
      · simp [h]
    rw [Lk_words κ _ h]
    have : cw (i, s) (j, t) = 1 ↔ (i, s) = (j, t) := by
      unfold cw; by_cases h : i = j
      · subst h; cases s <;> cases t <;> simp [sg] <;> norm_num
      · simp [h]
    simp only [this]
  unfold Act; simp only [v]
  have r : ∀ k : Fin 5 × Bool, ∑ l, (1 / 10 : ℝ) * (1 / 10) * (if k = l then 32 + 144 * κ else 16 * κ)
      = 1 / 100 * (32 + 288 * κ) := by
    intro k
    have : ∀ l, (1 / 10 : ℝ) * (1 / 10) * (if k = l then 32 + 144 * κ else 16 * κ)
        = 1 / 100 * (16 * κ) + if k = l then 1 / 100 * (32 + 128 * κ) else 0 := by
      intro l; split_ifs <;> ring
    simp_rw [this, Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool,
      nsmul_eq_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
    push_cast; ring
  simp_rw [r]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool, nsmul_eq_mul]
  push_cast; ring
end FinsterForced
end SM4

#print axioms FinsterForced.weighted_cs
#print axioms FinsterForced.swap4
#print axioms FinsterForced.sq4_inner
#print axioms FinsterForced.second_moment
#print axioms FinsterForced.first_moment
#print axioms FinsterForced.pull
#print axioms FinsterForced.con3
#print axioms FinsterForced.tr3
#print axioms FinsterForced.tr2
#print axioms FinsterForced.tt2
#print axioms FinsterForced.p1
#print axioms FinsterForced.p2
#print axioms FinsterForced.p3
#print axioms FinsterForced.p4
#print axioms FinsterForced.p5
#print axioms FinsterForced.p6
#print axioms FinsterForced.p7
#print axioms FinsterForced.TT_BS
#print axioms FinsterForced.pull_ite
#print axioms FinsterForced.BB_BS
#print axioms FinsterForced.gram_nonneg
#print axioms FinsterForced.TT_TS
#print axioms FinsterForced.star_TT
#print axioms FinsterForced.star_BB
#print axioms FinsterForced.BB_TS
#print axioms FinsterForced.third_moment
#print axioms FinsterForced.second_moment'
#print axioms FinsterForced.ev_add
#print axioms FinsterForced.ev2_add
#print axioms FinsterForced.ev_sh
#print axioms FinsterForced.ev2_sh
#print axioms FinsterForced.ev_hf
#print axioms FinsterForced.ev_map
#print axioms FinsterForced.ev2_hf
#print axioms FinsterForced.ev_hfr
#print axioms FinsterForced.ev2_hfr
#print axioms FinsterForced.ev2_shr
#print axioms FinsterForced.add_len
#print axioms FinsterForced.evh_add
#print axioms FinsterForced.evh_app
#print axioms FinsterForced.pw_len
#print axioms FinsterForced.evh_pw
#print axioms FinsterForced.hom_len
#print axioms FinsterForced.evh_map
#print axioms FinsterForced.evh_hom
#print axioms FinsterForced.evh_nn
#print axioms FinsterForced.add2_len
#print axioms FinsterForced.evh2_add
#print axioms FinsterForced.hom2_len
#print axioms FinsterForced.evh2_map
#print axioms FinsterForced.evh2_hom
#print axioms FinsterForced.evh2_nn
#print axioms FinsterForced.bt_sound
#print axioms FinsterForced.chk_sound
#print axioms FinsterForced.cGO
#print axioms FinsterForced.GO_nonneg
#print axioms FinsterForced.cGF2
#print axioms FinsterForced.GF2_nonneg
#print axioms FinsterForced.cGF1n
#print axioms FinsterForced.GF1n_nonneg
#print axioms FinsterForced.cGF1p
#print axioms FinsterForced.GF1p_nonneg
#print axioms FinsterForced.cDF1
#print axioms FinsterForced.DF1_nonneg
#print axioms FinsterForced.cGF3n
#print axioms FinsterForced.GF3n_nonneg
#print axioms FinsterForced.cGF3p
#print axioms FinsterForced.GF3p_nonneg
#print axioms FinsterForced.cDF3
#print axioms FinsterForced.DF3_nonneg
#print axioms FinsterForced.cGF4n
#print axioms FinsterForced.GF4n_nonneg
#print axioms FinsterForced.cGF4p
#print axioms FinsterForced.GF4p_nonneg
#print axioms FinsterForced.cDF4
#print axioms FinsterForced.DF4_nonneg
#print axioms FinsterForced.dO_pos
#print axioms FinsterForced.O_ldl
#print axioms FinsterForced.dL2_pos
#print axioms FinsterForced.L2_ldl
#print axioms FinsterForced.dL1_pos
#print axioms FinsterForced.L1_ldl
#print axioms FinsterForced.dL0_pos
#print axioms FinsterForced.L0_ldl
#print axioms FinsterForced.blow
#print axioms FinsterForced.O_nn
#print axioms FinsterForced.F2_nn
#print axioms FinsterForced.F1_nn
#print axioms FinsterForced.F3_nn
#print axioms FinsterForced.F4_nn
#print axioms FinsterForced.um_facts
#print axioms FinsterForced.mix
#print axioms FinsterForced.core
#print axioms FinsterForced.X_mem
#print axioms FinsterForced.pointwise
#print axioms FinsterForced.re_sum
#print axioms FinsterForced.psd_sum
#print axioms FinsterForced.Data.k1
#print axioms FinsterForced.Data.k2
#print axioms FinsterForced.Data.k3
#print axioms FinsterForced.seventh
#print axioms FinsterForced.easy
#print axioms FinsterForced.mm_sum
#print axioms FinsterForced.simple_bound
#print axioms FinsterForced.far_bound
#print axioms FinsterForced.half_bound
#print axioms FinsterForced.act_affine
#print axioms FinsterForced.rem_nonneg
#print axioms FinsterForced.free_radius
#print axioms FinsterForced.one_le_Sm
#print axioms FinsterForced.sq_from_g
#print axioms FinsterForced.radius_from_action
#print axioms FinsterForced.G0_sq
#print axioms FinsterForced.G0_other
#print axioms FinsterForced.G0_herm
#print axioms FinsterForced.G0_tr
#print axioms FinsterForced.sg2
#print axioms FinsterForced.Gam_herm
#print axioms FinsterForced.Gam_mul
#print axioms FinsterForced.Gam_sq
#print axioms FinsterForced.Gam_tr
#print axioms FinsterForced.Gam_other
#print axioms FinsterForced.Wd_mul
#print axioms FinsterForced.tr_other
#print axioms FinsterForced.sq_other
#print axioms FinsterForced.sgsq
#print axioms FinsterForced.sgabs
#print axioms FinsterForced.words_data
#print axioms FinsterForced.Lk_words
#print axioms FinsterForced.words_reach
