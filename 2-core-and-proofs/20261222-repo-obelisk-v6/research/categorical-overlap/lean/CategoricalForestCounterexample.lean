import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two obstructions for categorical overlap

These research lemmas for Theorems 2 and 3 verify the arithmetic and braid
steps given the stated SU(2)₄ fusion data. They do not construct a fusion
category. Number the tree vertices as Q₁ = {1}, P₁ = {1,2}, Q₂ = {2,3},
P₂ = {3}. The three singleton cells give the successive edges of this path.
-/

set_option autoImplicit false

namespace CategoricalOverlap.Forest

theorem overlap_is_tree : (SimpleGraph.pathGraph 4).IsTree :=
  SimpleGraph.isTree_pathGraph.mpr (by decide)

/-- The same word evaluated in the permutation and operator representations. -/
def word {A : Type*} [Monoid A] (x y : A) : A := x * y ^ 4 * x ^ 3

/-- Adjacent transpositions are involutions. -/
theorem word_pure {A : Type*} [Monoid A] (x y : A) (hx : x ^ 2 = 1) (hy : y ^ 2 = 1) :
    word x y = 1 := by
  have h4 : y ^ 4 = 1 := by rw [show 4 = 2 + 2 from rfl, pow_add, hy, one_mul]
  unfold word
  rw [h4, mul_one, pow_succ x 2, hx, one_mul, ← sq, hx]

/-- Projectively normalize each generator by dividing by the channel-1 phase. -/
theorem word_intertwines {A : Type*} [Monoid A] (x y : A)
    (hx : x ^ 3 = 1) (hy : y ^ 3 = 1) (braid : x * y * x = y * x * y) :
    word x y = x * y ∧ word x y * x = y * word x y := by
  have hg : word x y = x * y := by
    unfold word
    rw [pow_succ y 3, hy, hx, one_mul, mul_one]
  exact ⟨hg, by rw [hg, braid, mul_assoc]⟩

open Complex in
/-- Ratio of spin-0 and spin-1 exchange phases in the positive chirality. -/
theorem phase_ratio :
    IsPrimitiveRoot ((-Complex.exp (-(Real.pi * I) / 4)) / Complex.exp (Real.pi * I / 12)) 3 := by
  rw [neg_div, ← Complex.exp_sub, ← neg_one_mul, ← Complex.exp_pi_mul_I, ← Complex.exp_add]
  convert Complex.isPrimitiveRoot_exp 3 (by decide) using 2
  push_cast
  ring

section Channels

variable {A : Type*} [Ring A] [Algebra ℂ A]

/-- The two-channel operator with eigenvalues u and 1. -/
noncomputable def exchange (u : ℂ) (P : A) : A := u • P + (1 - P)

theorem exchange_mul (u v : ℂ) (P : A) (hP : P * P = P) :
    exchange u P * exchange v P = exchange (u * v) P := by
  have hL : P * (1 - P) = 0 := by rw [mul_sub, mul_one, hP, sub_self]
  have hR : (1 - P) * P = 0 := by rw [sub_mul, one_mul, hP, sub_self]
  have hC : (1 - P) * (1 - P) = 1 - P := by rw [mul_sub, mul_one, hR, sub_zero]
  unfold exchange
  rw [add_mul, mul_add, mul_add, smul_mul_assoc, mul_smul_comm, hP, smul_smul,
    smul_mul_assoc, hL, mul_smul_comm, hR, hC, smul_zero, smul_zero, add_zero, zero_add]

theorem exchange_cube {u : ℂ} (hu : IsPrimitiveRoot u 3) {P : A} (hP : P * P = P) :
    exchange u P ^ 3 = 1 := by
  rw [pow_succ _ 2, sq, exchange_mul _ _ _ hP, exchange_mul _ _ _ hP,
    ← sq, ← pow_succ, hu.pow_eq_one]
  simp [exchange]

/-- The pure word identifies the pair-channel projections when the normalized
exchanges obey the braid relation. -/
theorem projector_intertwining {u : ℂ} (hu : IsPrimitiveRoot u 3) {P Q : A}
    (hP : P * P = P) (hQ : Q * Q = Q)
    (braid : exchange u P * exchange u Q * exchange u P =
      exchange u Q * exchange u P * exchange u Q) :
    let g := word (exchange u P) (exchange u Q)
    g * P = Q * g := by
  let g := word (exchange u P) (exchange u Q)
  have h : g * exchange u P = exchange u Q * g :=
    (word_intertwines _ _ (exchange_cube hu hP) (exchange_cube hu hQ) braid).2
  have form (X : A) : exchange u X = (u - 1) • X + 1 := by
    unfold exchange
    rw [sub_smul, one_smul, sub_eq_add_neg, sub_eq_add_neg, add_assoc, add_comm (-X)]
  rw [form P, form Q, mul_add, mul_smul_comm, mul_one, add_mul, smul_mul_assoc, one_mul] at h
  exact (smul_right_inj (sub_ne_zero.mpr (hu.ne_one (by decide)))).mp (add_right_cancel h)

end Channels

/-- The two free-charge channel weights are d and 2d. The common algebra
has a single scalar column with inclusion multiplicities (1,1). -/
theorem index_three {d : ℝ} (hd : 0 < d) :
    max ((d + 2 * d) / d) ((d + 2 * d) / (2 * d)) = 3 := by
  have h₀ : (d + 2 * d) / d = 3 := by field_simp; ring
  have h₁ : (d + 2 * d) / (2 * d) = 3 / 2 := by field_simp; ring
  rw [h₀, h₁, max_eq_left (by norm_num : (3 : ℝ) / 2 ≤ 3)]

end CategoricalOverlap.Forest

namespace CategoricalOverlap.FourCycle

/-- Edge characters in cyclic order for the tensor product of four copies
of the direct sum of the trivial and defining characters of ℤ/3. -/
abbrev Character := Fin 2 × Fin 2 × Fin 2 × Fin 2

/-- Restriction to the four vertex-diagonal generators. -/
def restrict (x : Character) : Fin 3 × Fin 3 × Fin 3 × Fin 3 :=
  let (a, b, c, d) := x
  (a.castSucc + b.castSucc, b.castSucc + c.castSucc,
    c.castSucc + d.castSucc, d.castSucc + a.castSucc)

def alt₁ : Character := (1, 0, 1, 0)
def alt₂ : Character := (0, 1, 0, 1)

theorem only_collision :
    ∀ x y : Character, restrict x = restrict y ↔
      x = y ∨ (x = alt₁ ∧ y = alt₂) ∨ (x = alt₂ ∧ y = alt₁) := by
  decide

open Finset

def fiber (x : Character) : Finset Character :=
  univ.filter (fun y => restrict x = restrict y)

/-- Every represented fiber is a singleton except the two alternating
characters, which share one fiber. -/
theorem fiber_size (x : Character) :
    (fiber x).card = if x = alt₁ ∨ x = alt₂ then 2 else 1 := by
  by_cases h : x = alt₁ ∨ x = alt₂
  · rw [ite_eq_left h]
    rcases h with rfl | rfl <;> decide
  · rw [ite_eq_right h]
    have single : fiber x = {x} := by
      ext y
      simp only [fiber, mem_filter, mem_univ, true_and, only_collision, mem_singleton]
      simp [(not_or.mp h).1, (not_or.mp h).2, eq_comm]
    rw [single, card_singleton]

theorem max_fiber : univ.sup (fun x => (fiber x).card) = 2 := by
  apply le_antisymm
  · apply Finset.sup_le_iff.mpr
    intro x _
    rw [fiber_size]
    split <;> decide
  · exact le_sup_of_le (mem_univ alt₁) (by rw [fiber_size, ite_eq_left (Or.inl rfl)])

abbrev EdgeGroup := Fin 3 × Fin 3 × Fin 3 × Fin 3

/-- The exponent of the represented character x on g. -/
def exponent (x : Character) (g : EdgeGroup) : Fin 3 :=
  let (a, b, c, d) := x
  let (p, q, r, s) := g
  a.castSucc * p + b.castSucc * q + c.castSucc * r + d.castSucc * s

/-- The four coordinate characters already separate the identity. -/
theorem faithful (g : EdgeGroup) (h : ∀ x, exponent x g = 0) : g = 0 := by
  obtain ⟨p,q,r,s⟩ := g
  have hp := h (1,0,0,0)
  have hq := h (0,1,0,0)
  have hr := h (0,0,1,0)
  have hs := h (0,0,0,1)
  simp [exponent] at hp hq hr hs
  rw [hp, hq, hr, hs]
  rfl

/-- Annihilator of the subgroup generated by vertex diagonals, computed on
the full dual before truncating to the represented support. -/
def annihilator : Finset EdgeGroup :=
  univ.filter (fun x =>
    let (a,b,c,d) := x
    a + b = 0 ∧ b + c = 0 ∧ c + d = 0 ∧ d + a = 0)

theorem full_order : annihilator.card = 3 := by
  decide

end CategoricalOverlap.FourCycle
