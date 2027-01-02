/-
  Theorems 2, 3 and 4 (c) of GAUSSIAN.md, as statements about real numbers and real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  Part A has three numbers with sum 1. Part B has the four numbers of the tetrahedron. Part C has real matrices: Y and W are the blocks of a covariance whose A block is 0.
  M.PosSemidef says that M is symmetric and that v·Mv is at least 0 for every vector v.
  One proof differs from the note: equality in Theorem 2 does not compare ranks here.
  Not in this file: fermionic states, Theorem 1, and the blocks of a state that is built from pairs.
-/
import Mathlib

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

-- Part A. Three numbers with sum 1 (Theorem 4 (c), on one common eigenvector).

/-- **Theorem 4 (c), equation (5).** The product of the three factors is (s + 2t)² + 4t², where s is the sum of the squares and t the product. -/
theorem gap_identity (a b c : ℝ) (h : a + b + c = 1) :
    (a ^ 2 + (1 - a) ^ 2) * (b ^ 2 + (1 - b) ^ 2) * (c ^ 2 + (1 - c) ^ 2)
      = ((a ^ 2 + b ^ 2 + c ^ 2) + 2 * (a * b * c)) ^ 2 + 4 * (a * b * c) ^ 2 := by
  obtain rfl : c = 1 - a - b := by linarith
  ring

/-- three numbers that are not negative and have sum 1: the product is at most a ninth of the sum of the squares -/
theorem nine_mul_le (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (h : a + b + c = 1) : 9 * (a * b * c) ≤ a ^ 2 + b ^ 2 + c ^ 2 := by
  have e : (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2) - 9 * (a * b * c)
      = (a + b + c) / 2 * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) + (a * (b - c) ^ 2 + b * (c - a) ^ 2 + c * (a - b) ^ 2) := by ring
  have p : 0 ≤ (a + b + c) / 2 * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) + (a * (b - c) ^ 2 + b * (c - a) ^ 2 + c * (a - b) ^ 2) := by positivity
  rw [← e, h, one_mul] at p
  linarith

/-- **Theorem 4 (c), the bounds.** The product of the three factors lies between s² and 125/81 s², and it is s² exactly if abc = 0. -/
theorem gap_bounds (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (h : a + b + c = 1) :
    (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 ≤ (a ^ 2 + (1 - a) ^ 2) * (b ^ 2 + (1 - b) ^ 2) * (c ^ 2 + (1 - c) ^ 2) ∧
    81 * ((a ^ 2 + (1 - a) ^ 2) * (b ^ 2 + (1 - b) ^ 2) * (c ^ 2 + (1 - c) ^ 2)) ≤ 125 * (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 ∧
    ((a ^ 2 + (1 - a) ^ 2) * (b ^ 2 + (1 - b) ^ 2) * (c ^ 2 + (1 - c) ^ 2) = (a ^ 2 + b ^ 2 + c ^ 2) ^ 2 ↔ a * b * c = 0) := by
  rw [gap_identity a b c h]
  have n := nine_mul_le a b c ha hb hc h
  have t0 : 0 ≤ a * b * c := by positivity
  have s0 : 0 ≤ a ^ 2 + b ^ 2 + c ^ 2 := by positivity
  generalize a * b * c = t at *
  generalize a ^ 2 + b ^ 2 + c ^ 2 = s at *
  have st := mul_nonneg s0 t0
  refine ⟨by nlinarith, by nlinarith [mul_le_mul_of_nonneg_left n s0, mul_le_mul_of_nonneg_left n t0], fun e => ?_, fun e => by rw [e]; ring⟩
  have : t ^ 2 = 0 := le_antisymm (by nlinarith) (sq_nonneg t)
  exact pow_eq_zero_iff two_ne_zero |>.1 this

-- Part B. The tetrahedron (Theorem 3).

/-- the contraction Z at the point (p0, p1, p2, p3) of the tetrahedron -/
def Tetra.Z (p0 p1 p2 p3 : ℝ) : ℝ := (p0 ^ 2 + p1 ^ 2 + p2 ^ 2 + p3 ^ 2) ^ 2 + 16 * p0 * p1 * p2 * p3

/-- the purity of party A there -/
def Tetra.EA (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p1) ^ 2 + (p2 + p3) ^ 2

/-- the purity of party B there -/
def Tetra.EB (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p2) ^ 2 + (p1 + p3) ^ 2

/-- the purity of party C there -/
def Tetra.EC (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p3) ^ 2 + (p1 + p2) ^ 2

/-- one of six parts of the difference: it belongs to the pair a, b, and c, d are the other two numbers -/
def Tetra.part (a b c d : ℝ) : ℝ := c * d * (a - b) ^ 2 * (3 * a ^ 2 + 4 * a * b + 3 * b ^ 2 + 3 * (a + b) * (c + d) + 2 * c * d)

/-- the product of the purities minus Z is 4/3 of the sum of the six parts -/
theorem Tetra.low_identity (a b c d : ℝ) (hs : a + b + c + d = 1) :
    3 * (Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d - Tetra.Z a b c d)
      = 4 * (Tetra.part a b c d + Tetra.part a c b d + Tetra.part a d b c + Tetra.part b c a d + Tetra.part b d a c + Tetra.part c d a b) := by
  have h : 3 * (Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d - (a + b + c + d) ^ 2 * Tetra.Z a b c d)
      = 4 * (Tetra.part a b c d + Tetra.part a c b d + Tetra.part a d b c + Tetra.part b c a d + Tetra.part b d a c + Tetra.part c d a b) := by
    unfold Tetra.Z Tetra.EA Tetra.EB Tetra.EC Tetra.part; ring
  rwa [hs, one_pow, one_mul] at h

/-- no part is negative -/
theorem Tetra.part_nonneg {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) : 0 ≤ Tetra.part a b c d := by
  unfold Tetra.part; positivity

/-- if a part is 0 and the other two numbers are positive, then the two numbers of the pair are equal -/
theorem Tetra.part_zero {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c) (hd : 0 < d) (h : Tetra.part a b c d = 0) : a = b := by
  have p : 0 < 3 * a ^ 2 + 4 * a * b + 3 * b ^ 2 + 3 * (a + b) * (c + d) + 2 * c * d := by positivity
  have q : (a - b) ^ 2 = 0 := by simpa [Tetra.part, hc.ne', hd.ne', p.ne'] using h
  exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 q)

/-- a statement about four numbers that survives each exchange of two neighbours is true if it is true for falling lists -/
theorem of_falling {P : ℝ → ℝ → ℝ → ℝ → Prop} (s1 : ∀ a b c d, P a b c d → P b a c d) (s2 : ∀ a b c d, P a b c d → P a c b d)
    (s3 : ∀ a b c d, P a b c d → P a b d c) (h : ∀ a b c d, d ≤ c → c ≤ b → b ≤ a → P a b c d) (a b c d : ℝ) : P a b c d := by
  -- put d in its place, then c, then b
  have h3 : ∀ a b c d, c ≤ b → b ≤ a → P a b c d := by
    intro a b c d cb ba
    rcases le_total d c with dc | cd
    · exact h a b c d dc cb ba
    · apply s3
      rcases le_total d b with db | bd
      · exact h a b d c cd db ba
      · apply s2
        rcases le_total d a with da | ad
        · exact h a d b c cb bd da
        · exact s1 _ _ _ _ (h d a b c cb ba ad)
  have h2 : ∀ a b c d, b ≤ a → P a b c d := by
    intro a b c d ba
    rcases le_total c b with cb | bc
    · exact h3 a b c d cb ba
    · apply s2
      rcases le_total c a with ca | ac
      · exact h3 a c b d bc ca
      · exact s1 _ _ _ _ (h3 c a b d ba ac)
  rcases le_total b a with ba | ab
  · exact h2 a b c d ba
  · exact s1 _ _ _ _ (h2 b a c d ab)

/-- the second expansion of Theorem 3: in the gaps x, y, z, w of a falling list all 81 coefficients are positive; three of the monomials are kept here -/
theorem Tetra.high_falling {x y z w : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hw : 0 ≤ w) :
    22528 * x ^ 6 + 704 * z ^ 6 + 44 * w ^ 6 ≤
      125 * (((x + y + z + w) + (x + y + z) + (x + y) + x) ^ 2 * Tetra.Z (x + y + z + w) (x + y + z) (x + y) x)
        - 81 * (Tetra.EA (x + y + z + w) (x + y + z) (x + y) x * Tetra.EB (x + y + z + w) (x + y + z) (x + y) x
          * Tetra.EC (x + y + z + w) (x + y + z) (x + y) x) := by
  unfold Tetra.Z Tetra.EA Tetra.EB Tetra.EC
  rw [← sub_nonneg]
  ring_nf
  positivity

/-- the upper bound for the list a, b, c, d, and where it can be reached -/
def Tetra.High (a b c d : ℝ) : Prop :=
  0 ≤ a → 0 ≤ b → 0 ≤ c → 0 ≤ d → a + b + c + d = 1 →
    81 * (Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d) ≤ 125 * Tetra.Z a b c d ∧
    (81 * (Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d) = 125 * Tetra.Z a b c d →
      (a = 0 ∧ b = 1 / 3 ∧ c = 1 / 3 ∧ d = 1 / 3) ∨ (a = 1 / 3 ∧ b = 0 ∧ c = 1 / 3 ∧ d = 1 / 3) ∨
      (a = 1 / 3 ∧ b = 1 / 3 ∧ c = 0 ∧ d = 1 / 3) ∨ (a = 1 / 3 ∧ b = 1 / 3 ∧ c = 1 / 3 ∧ d = 0))

/-- the upper bound is true for every list -/
theorem Tetra.high_all (a b c d : ℝ) : Tetra.High a b c d := by
  apply of_falling (P := Tetra.High)
  · intro a b c d h hb ha hc hd hs
    have e : Tetra.EA b a c d * Tetra.EB b a c d * Tetra.EC b a c d = Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d := by
      unfold Tetra.EA Tetra.EB Tetra.EC; ring
    have f : Tetra.Z b a c d = Tetra.Z a b c d := by unfold Tetra.Z; ring
    obtain ⟨h1, h2⟩ := h ha hb hc hd (by linarith)
    rw [e, f]
    exact ⟨h1, fun g => by rcases h2 g with k | k | k | k <;> simp [k]⟩
  · intro a b c d h ha hc hb hd hs
    have e : Tetra.EA a c b d * Tetra.EB a c b d * Tetra.EC a c b d = Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d := by
      unfold Tetra.EA Tetra.EB Tetra.EC; ring
    have f : Tetra.Z a c b d = Tetra.Z a b c d := by unfold Tetra.Z; ring
    obtain ⟨h1, h2⟩ := h ha hb hc hd (by linarith)
    rw [e, f]
    exact ⟨h1, fun g => by rcases h2 g with k | k | k | k <;> simp [k]⟩
  · intro a b c d h ha hb hd hc hs
    have e : Tetra.EA a b d c * Tetra.EB a b d c * Tetra.EC a b d c = Tetra.EA a b c d * Tetra.EB a b c d * Tetra.EC a b c d := by
      unfold Tetra.EA Tetra.EB Tetra.EC; ring
    have f : Tetra.Z a b d c = Tetra.Z a b c d := by unfold Tetra.Z; ring
    obtain ⟨h1, h2⟩ := h ha hb hc hd (by linarith)
    rw [e, f]
    exact ⟨h1, fun g => by rcases h2 g with k | k | k | k <;> simp [k]⟩
  · intro a b c x xc cb ba _ _ _ hx hs
    obtain ⟨y, rfl⟩ : ∃ y, c = x + y := ⟨c - x, by ring⟩
    obtain ⟨z, rfl⟩ : ∃ z, b = x + y + z := ⟨b - (x + y), by ring⟩
    obtain ⟨w, rfl⟩ : ∃ w, a = x + y + z + w := ⟨a - (x + y + z), by ring⟩
    have k := Tetra.high_falling hx (y := y) (z := z) (w := w) (by linarith) (by linarith) (by linarith)
    rw [hs, one_pow, one_mul] at k
    have kx : 0 ≤ x ^ 6 := by positivity
    have kz : 0 ≤ z ^ 6 := by positivity
    have kw : 0 ≤ w ^ 6 := by positivity
    refine ⟨by linarith, fun e => ?_⟩
    have ex : x = 0 := pow_eq_zero_iff (n := 6) (by norm_num) |>.1 (by linarith)
    have ez : z = 0 := pow_eq_zero_iff (n := 6) (by norm_num) |>.1 (by linarith)
    have ew : w = 0 := pow_eq_zero_iff (n := 6) (by norm_num) |>.1 (by linarith)
    subst ex ez ew
    exact Or.inr (Or.inr (Or.inr ⟨by linarith, by linarith, by linarith, rfl⟩))

/-- **Theorem 3, lower bound.** Z is at most the product of the three purities. -/
theorem tetrahedron_low (p0 p1 p2 p3 : ℝ) (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3) (hs : p0 + p1 + p2 + p3 = 1) :
    Tetra.Z p0 p1 p2 p3 ≤ Tetra.EA p0 p1 p2 p3 * Tetra.EB p0 p1 p2 p3 * Tetra.EC p0 p1 p2 p3 := by
  have := Tetra.low_identity p0 p1 p2 p3 hs
  linarith [Tetra.part_nonneg h0 h1 h2 h3, Tetra.part_nonneg h0 h2 h1 h3, Tetra.part_nonneg h0 h3 h1 h2,
    Tetra.part_nonneg h1 h2 h0 h3, Tetra.part_nonneg h1 h3 h0 h2, Tetra.part_nonneg h2 h3 h0 h1]

/-- **Theorem 3, zero.** Z is equal to the product exactly if two of the four numbers are 0 (an edge) or all four are 1/4 (the centre). -/
theorem tetrahedron_zero (p0 p1 p2 p3 : ℝ) (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3) (hs : p0 + p1 + p2 + p3 = 1) :
    Tetra.Z p0 p1 p2 p3 = Tetra.EA p0 p1 p2 p3 * Tetra.EB p0 p1 p2 p3 * Tetra.EC p0 p1 p2 p3 ↔
      ((p0 = 0 ∧ p1 = 0) ∨ (p0 = 0 ∧ p2 = 0) ∨ (p0 = 0 ∧ p3 = 0) ∨ (p1 = 0 ∧ p2 = 0) ∨ (p1 = 0 ∧ p3 = 0) ∨ (p2 = 0 ∧ p3 = 0))
        ∨ (p0 = 1 / 4 ∧ p1 = 1 / 4 ∧ p2 = 1 / 4 ∧ p3 = 1 / 4) := by
  constructor
  · intro e
    have i := Tetra.low_identity p0 p1 p2 p3 hs
    rw [← e, sub_self, mul_zero] at i
    have n1 := Tetra.part_nonneg h0 h1 h2 h3
    have n2 := Tetra.part_nonneg h0 h2 h1 h3
    have n3 := Tetra.part_nonneg h0 h3 h1 h2
    have n4 := Tetra.part_nonneg h1 h2 h0 h3
    have n5 := Tetra.part_nonneg h1 h3 h0 h2
    have n6 := Tetra.part_nonneg h2 h3 h0 h1
    -- each part is 0, so a pair is equal when the other two numbers are positive
    have a01 : 0 < p2 → 0 < p3 → p0 = p1 := fun c d => Tetra.part_zero h0 h1 c d (by linarith)
    have a02 : 0 < p1 → 0 < p3 → p0 = p2 := fun c d => Tetra.part_zero h0 h2 c d (by linarith)
    have a23 : 0 < p0 → 0 < p1 → p2 = p3 := fun c d => Tetra.part_zero h2 h3 c d (by linarith)
    rcases h0.eq_or_lt with z0 | z0 <;> rcases h1.eq_or_lt with z1 | z1 <;> rcases h2.eq_or_lt with z2 | z2 <;>
      rcases h3.eq_or_lt with z3 | z3
    all_goals first
      | (left; simp [← z0, ← z1])
      | (left; simp [← z0, ← z2])
      | (left; simp [← z0, ← z3])
      | (left; simp [← z1, ← z2])
      | (left; simp [← z1, ← z3])
      | (left; simp [← z2, ← z3])
      | (exfalso; have := a01 z2 z3; linarith)
      | (exfalso; have := a23 z0 z1; linarith)
      | (right; have b1 := a01 z2 z3; have b2 := a02 z1 z3; have b3 := a23 z0 z1; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith)
  · unfold Tetra.Z Tetra.EA Tetra.EB Tetra.EC
    rintro ((⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) | ⟨rfl, rfl, rfl, rfl⟩)
    · obtain rfl : p3 = 1 - p2 := by linarith
      ring
    · obtain rfl : p3 = 1 - p1 := by linarith
      ring
    · obtain rfl : p2 = 1 - p1 := by linarith
      ring
    · obtain rfl : p3 = 1 - p0 := by linarith
      ring
    · obtain rfl : p2 = 1 - p0 := by linarith
      ring
    · obtain rfl : p1 = 1 - p0 := by linarith
      ring
    · norm_num

/-- **Theorem 3, upper bound.** The product of the three purities is at most 125/81 times Z. -/
theorem tetrahedron_high (p0 p1 p2 p3 : ℝ) (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3) (hs : p0 + p1 + p2 + p3 = 1) :
    81 * (Tetra.EA p0 p1 p2 p3 * Tetra.EB p0 p1 p2 p3 * Tetra.EC p0 p1 p2 p3) ≤ 125 * Tetra.Z p0 p1 p2 p3 :=
  (Tetra.high_all p0 p1 p2 p3 h0 h1 h2 h3 hs).1

/-- **Theorem 3, top.** The upper bound is reached exactly if one number is 0 and the other three are 1/3 (the centre of a face). -/
theorem tetrahedron_top (p0 p1 p2 p3 : ℝ) (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3) (hs : p0 + p1 + p2 + p3 = 1) :
    81 * (Tetra.EA p0 p1 p2 p3 * Tetra.EB p0 p1 p2 p3 * Tetra.EC p0 p1 p2 p3) = 125 * Tetra.Z p0 p1 p2 p3 ↔
      (p0 = 0 ∧ p1 = 1 / 3 ∧ p2 = 1 / 3 ∧ p3 = 1 / 3) ∨ (p0 = 1 / 3 ∧ p1 = 0 ∧ p2 = 1 / 3 ∧ p3 = 1 / 3) ∨
      (p0 = 1 / 3 ∧ p1 = 1 / 3 ∧ p2 = 0 ∧ p3 = 1 / 3) ∨ (p0 = 1 / 3 ∧ p1 = 1 / 3 ∧ p2 = 1 / 3 ∧ p3 = 0) := by
  refine ⟨(Tetra.high_all p0 p1 p2 p3 h0 h1 h2 h3 hs).2, ?_⟩
  unfold Tetra.Z Tetra.EA Tetra.EB Tetra.EC
  rintro (⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩) <;> norm_num

-- Part C. Matrices (Theorem 2).

variable {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

/-- det (1 + P) is the product of the numbers 1 + d, where d runs over the eigenvalues of P -/
theorem det_one_add_eq {P : Matrix m m ℝ} (hP : P.PosSemidef) : det (1 + P) = ∏ i, (1 + hP.1.eigenvalues i) := by
  set U : Matrix m m ℝ := (hP.1.eigenvectorUnitary : Matrix m m ℝ) with hU
  have u : U * star U = 1 := (Matrix.mem_unitaryGroup_iff).1 hP.1.eigenvectorUnitary.2
  have s : 1 + P = U * diagonal (fun i => 1 + hP.1.eigenvalues i) * star U := by
    have e : diagonal (fun i => 1 + hP.1.eigenvalues i) = (1 : Matrix m m ℝ) + diagonal (RCLike.ofReal ∘ hP.1.eigenvalues) := by
      rw [← diagonal_one, diagonal_add]; rfl
    rw [e, mul_add, add_mul, mul_one, u, hU, ← hP.1.spectral_theorem]
  have d : det U * det (star U) = 1 := by rw [← det_mul, u, det_one]
  rw [s, det_mul, det_mul, det_diagonal, mul_right_comm, d, one_mul]

/-- if no d is negative, then the product of the numbers 1 + d is at least 1 + the sum of the d -/
theorem one_add_sum_le {ι : Type*} (s : Finset ι) (d : ι → ℝ) (h : ∀ i, 0 ≤ d i) : 1 + ∑ i ∈ s, d i ≤ ∏ i ∈ s, (1 + d i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert ha ih =>
    rename_i a s
    rw [Finset.sum_insert ha, Finset.prod_insert ha]
    have p : 0 ≤ ∑ i ∈ s, d i := Finset.sum_nonneg fun i _ => h i
    nlinarith [h a, mul_nonneg (h a) p, mul_le_mul_of_nonneg_left ih (h a)]

/-- det (1 + P) is at least 1 if P is positive semidefinite -/
theorem one_le_det_one_add {P : Matrix m m ℝ} (hP : P.PosSemidef) : 1 ≤ det (1 + P) := by
  rw [det_one_add_eq hP]
  have := one_add_sum_le Finset.univ hP.1.eigenvalues hP.eigenvalues_nonneg
  linarith [Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => hP.eigenvalues_nonneg i]

/-- and it is 1 only if P = 0 -/
theorem eq_zero_of_det_one_add {P : Matrix m m ℝ} (hP : P.PosSemidef) (h : det (1 + P) = 1) : P = 0 := by
  rw [det_one_add_eq hP] at h
  have := one_add_sum_le Finset.univ hP.1.eigenvalues hP.eigenvalues_nonneg
  have z : ∑ i, hP.1.eigenvalues i = 0 := le_antisymm (by linarith) (Finset.sum_nonneg fun i _ => hP.eigenvalues_nonneg i)
  have z' : hP.1.eigenvalues = 0 := by
    funext i
    exact (Finset.sum_eq_zero_iff_of_nonneg fun i _ => hP.eigenvalues_nonneg i).1 z i (Finset.mem_univ i)
  have e : diagonal (RCLike.ofReal ∘ (0 : m → ℝ)) = (0 : Matrix m m ℝ) := by ext i j; simp [diagonal]
  have k := hP.1.spectral_theorem
  rwa [z', e, mul_zero, zero_mul] at k

/-- B A Bᵀ is positive semidefinite if A is -/
theorem sandwich {A : Matrix n n ℝ} (hA : A.PosSemidef) (B : Matrix m n ℝ) : (B * A * Bᵀ).PosSemidef := by
  have := hA.mul_mul_conjTranspose_same B
  rwa [conjTranspose_eq_transpose_of_trivial] at this

/-- N Nᵀ is positive semidefinite -/
theorem gram_posSemidef (N : Matrix m n ℝ) : (N * Nᵀ).PosSemidef := by
  have := posSemidef_self_mul_conjTranspose N
  rwa [conjTranspose_eq_transpose_of_trivial] at this

/-- a multiple r A with r at least 0 is positive semidefinite if A is -/
theorem smul_posSemidef {A : Matrix m m ℝ} (hA : A.PosSemidef) {r : ℝ} (hr : 0 ≤ r) : (r • A).PosSemidef := by
  refine ⟨?_, fun v => ?_⟩
  · have := hA.1
    unfold IsHermitian at *
    rw [conjTranspose_smul, this, star_trivial]
  · rw [smul_mulVec_assoc, dotProduct_smul, smul_eq_mul]
    exact mul_nonneg hr (hA.2 v)

/-- an M with M Mᵀ = 0 is 0 -/
theorem eq_zero_of_gram {M : Matrix m n ℝ} (h : M * Mᵀ = 0) : M = 0 := by
  rwa [← conjTranspose_eq_transpose_of_trivial, self_mul_conjTranspose_eq_zero] at h

/-- two positive semidefinite matrices with sum 0 are both 0 -/
theorem both_zero {A B : Matrix m m ℝ} (hA : A.PosSemidef) (hB : B.PosSemidef) (h : A + B = 0) : A = 0 ∧ B = 0 := by
  have k : ∀ v : m → ℝ, A *ᵥ v = 0 := by
    intro v
    have := congrArg (fun M : Matrix m m ℝ => star v ⬝ᵥ M *ᵥ v) h
    simp only [add_mulVec, dotProduct_add, zero_mulVec, dotProduct_zero] at this
    exact (hA.dotProduct_mulVec_zero_iff v).1 (le_antisymm (by linarith [hB.2 v]) (hA.2 v))
  have z : A = 0 := by
    ext i j
    simpa using congrFun (k (Pi.single j 1)) i
  exact ⟨z, by rwa [z, zero_add] at h⟩

/-- if A is positive semidefinite and B A Bᵀ = 0, then A Bᵀ = 0 -/
theorem mul_zero_of_sandwich {A : Matrix n n ℝ} (hA : A.PosSemidef) {B : Matrix m n ℝ} (h : B * A * Bᵀ = 0) : A * Bᵀ = 0 := by
  obtain ⟨R, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  rw [conjTranspose_eq_transpose_of_trivial] at *
  have k : R * Bᵀ = 0 := by
    rw [← conjTranspose_mul_self_eq_zero, conjTranspose_eq_transpose_of_trivial, transpose_mul, transpose_transpose, ← h]
    simp only [Matrix.mul_assoc]
  rw [Matrix.mul_assoc, k, Matrix.mul_zero]

/-- C Cᵀ + P = C (1 + C⁻¹ P C⁻ᵀ) Cᵀ -/
theorem add_eq_sandwich {C : Matrix m m ℝ} (hC : IsUnit C.det) (P : Matrix m m ℝ) : C * Cᵀ + P = C * (1 + C⁻¹ * P * C⁻¹ᵀ) * Cᵀ := by
  have a : C * C⁻¹ = 1 := mul_nonsing_inv C hC
  have b : C⁻¹ᵀ * Cᵀ = 1 := by rw [← transpose_mul, a, transpose_one]
  calc C * Cᵀ + P = C * Cᵀ + (C * C⁻¹) * P * (C⁻¹ᵀ * Cᵀ) := by rw [a, b, one_mul, mul_one]
    _ = C * (1 + C⁻¹ * P * C⁻¹ᵀ) * Cᵀ := by noncomm_ring

/-- the determinant is monotone: a positive semidefinite P added to C Cᵀ does not lower it -/
theorem det_le_det_add {C P : Matrix m m ℝ} (hC : IsUnit C.det) (hP : P.PosSemidef) : det (C * Cᵀ) ≤ det (C * Cᵀ + P) := by
  rw [add_eq_sandwich hC, det_mul, det_mul, det_mul, mul_right_comm]
  have h := one_le_det_one_add (sandwich hP C⁻¹)
  have s : 0 ≤ C.det * Cᵀ.det := by rw [det_transpose]; exact mul_self_nonneg _
  nlinarith

/-- and if the determinant stays the same, then P = 0 -/
theorem eq_zero_of_det_add {C P : Matrix m m ℝ} (hC : IsUnit C.det) (hP : P.PosSemidef) (h : det (C * Cᵀ + P) = det (C * Cᵀ)) : P = 0 := by
  have e := add_eq_sandwich hC P
  have s : C.det * Cᵀ.det ≠ 0 := by rw [det_transpose]; exact mul_ne_zero hC.ne_zero hC.ne_zero
  have q : C⁻¹ * P * C⁻¹ᵀ = 0 := by
    apply eq_zero_of_det_one_add (sandwich hP C⁻¹)
    rw [e, det_mul, det_mul, det_mul, mul_right_comm] at h
    exact mul_left_cancel₀ s (by rw [h, mul_one])
  rw [q, add_zero, mul_one] at e
  simpa using e

/-- if the symmetric part of N is positive semidefinite, then det (1 + N) is positive: on the way from 1 to 1 + N it is never 0 -/
theorem det_one_add_pos {N : Matrix m m ℝ} (h : ((1 / 2 : ℝ) • (N + Nᵀ)).PosSemidef) : 0 < det (1 + N) := by
  have q : ∀ v : m → ℝ, 0 ≤ v ⬝ᵥ N *ᵥ v := by
    intro v
    have := h.2 v
    have t : v ⬝ᵥ Nᵀ *ᵥ v = v ⬝ᵥ N *ᵥ v := by rw [mulVec_transpose, dotProduct_comm, dotProduct_mulVec]
    rw [smul_mulVec_assoc, add_mulVec, dotProduct_smul, dotProduct_add, star_trivial, t, smul_eq_mul] at this
    linarith
  have ne : ∀ t : ℝ, 0 ≤ t → det (1 + t • N) ≠ 0 := by
    intro t ht h0
    obtain ⟨v, hv, e⟩ := exists_mulVec_eq_zero_iff.2 h0
    have e' : v ⬝ᵥ (1 + t • N) *ᵥ v = 0 := by rw [e, dotProduct_zero]
    rw [add_mulVec, one_mulVec, smul_mulVec_assoc, dotProduct_add, dotProduct_smul, smul_eq_mul] at e'
    have p : 0 ≤ v ⬝ᵥ v := by simpa using dotProduct_star_self_nonneg v
    exact hv (dotProduct_self_eq_zero.1 (le_antisymm (by linarith [mul_nonneg ht (q v)]) p))
  by_contra hn
  have c : Continuous fun t : ℝ => det (1 + t • N) := (continuous_const.add (continuous_id.smul continuous_const)).matrix_det
  obtain ⟨t, ht, e⟩ := intermediate_value_Icc' (zero_le_one (α := ℝ)) c.continuousOn (show (0 : ℝ) ∈ Set.Icc _ _ by
    simpa using not_lt.1 hn)
  exact ne t ht.1 e

/-- if X = N Nᵀ is below the symmetric part of N, then X² is below X -/
theorem sub_sq_posSemidef {N : Matrix m m ℝ} (h : ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ).PosSemidef) :
    (N * Nᵀ - N * Nᵀ * (N * Nᵀ)).PosSemidef := by
  set X := N * Nᵀ with hX
  have tX : Xᵀ = X := by rw [hX, transpose_mul, transpose_transpose]
  have o : (1 - X).PosSemidef := by
    have e : 1 - X = (1 - N) * (1 - N)ᵀ + (2 : ℝ) • ((1 / 2 : ℝ) • (N + Nᵀ) - X) := by
      rw [transpose_sub, transpose_one, sub_mul, mul_sub, mul_sub, ← hX, smul_sub, smul_smul]
      norm_num
      rw [two_smul]
      abel
    rw [e]
    exact (gram_posSemidef _).add (smul_posSemidef h (by norm_num))
  have e : X - X * X = X * (1 - X) * Xᵀ + (1 - X) * X * (1 - X)ᵀ := by
    rw [transpose_sub, transpose_one, tX]
    noncomm_ring
  rw [e]
  exact (sandwich o X).add (sandwich (gram_posSemidef N) (1 - X))

/-- with X = N Nᵀ and S the symmetric part of N: (1 + N)(1 + N)ᵀ = (1 + X)(1 + X)ᵀ + (X - X²) + 2 (S - X) -/
theorem square_split (N : Matrix m m ℝ) :
    (1 + N) * (1 + N)ᵀ = (1 + N * Nᵀ) * (1 + N * Nᵀ)ᵀ
      + ((N * Nᵀ - N * Nᵀ * (N * Nᵀ)) + (2 : ℝ) • ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ)) := by
  set X := N * Nᵀ with hX
  have tX : Xᵀ = X := by rw [hX, transpose_mul, transpose_transpose]
  rw [transpose_add, transpose_add, transpose_one, tX, smul_sub, smul_smul]
  norm_num
  simp only [add_mul, mul_add, one_mul, mul_one, ← hX, two_smul]
  abel

/-- **Theorem 2, inequality (3).** If N Nᵀ is below the symmetric part of N, then det (1 + N) is positive and at least det (1 + N Nᵀ). -/
theorem det_of_dominated (N : Matrix m m ℝ) (h : ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ).PosSemidef) :
    0 < det (1 + N) ∧ det (1 + N * Nᵀ) ≤ det (1 + N) := by
  have p : 0 < det (1 + N) := by
    apply det_one_add_pos
    have := h.add (gram_posSemidef N)
    rwa [sub_add_cancel] at this
  refine ⟨p, ?_⟩
  have o := one_le_det_one_add (gram_posSemidef N)
  have k := det_le_det_add (C := 1 + N * Nᵀ) (isUnit_iff_ne_zero.2 (by linarith))
    ((sub_sq_posSemidef h).add (smul_posSemidef h (r := 2) (by norm_num)))
  rw [← square_split, det_mul, det_mul, det_transpose, det_transpose] at k
  nlinarith

/-- if the two determinants are equal, then N is symmetric, N N = N, and N Nᵀ is the symmetric part of N -/
theorem projection_of_equal {N : Matrix m m ℝ} (h : ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ).PosSemidef)
    (e : det (1 + N * Nᵀ) = det (1 + N)) : Nᵀ = N ∧ N * N = N ∧ (1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ = 0 := by
  have o := one_le_det_one_add (gram_posSemidef N)
  have h2 : ((2 : ℝ) • ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ)).PosSemidef := smul_posSemidef h (by norm_num)
  have z := eq_zero_of_det_add (C := 1 + N * Nᵀ) (isUnit_iff_ne_zero.2 (by linarith)) ((sub_sq_posSemidef h).add h2)
    (by rw [← square_split, det_mul, det_mul, det_transpose, det_transpose, e])
  obtain ⟨z1, z2⟩ := both_zero (sub_sq_posSemidef h) h2 z
  have z3 : (1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ = 0 := (smul_eq_zero.1 z2).resolve_left (by norm_num)
  set X := N * Nᵀ with hX
  have tX : Xᵀ = X := by rw [hX, transpose_mul, transpose_transpose]
  have xx : X * X = X := (sub_eq_zero.1 z1).symm
  have s : N + Nᵀ = X + X := by rw [← sub_eq_zero.1 z3, ← two_smul ℝ, smul_smul]; norm_num
  -- X N = N, because (1 - X) N times its transpose is (1 - X) X (1 - X) = 0
  have xn : X * N = N := by
    have k : (1 - X) * N = 0 := by
      apply eq_zero_of_gram
      rw [transpose_mul, transpose_sub, transpose_one, tX]
      calc (1 - X) * N * (Nᵀ * (1 - X)) = (1 - X) * (N * Nᵀ) * (1 - X) := by noncomm_ring
        _ = 0 := by rw [← hX, sub_mul, xx, one_mul, sub_self, zero_mul]
    rw [sub_mul, one_mul] at k
    exact (sub_eq_zero.1 k).symm
  have nx' : Nᵀ * X = Nᵀ := by rw [← tX, ← transpose_mul, xn]
  have nx : N * X = N := by
    have k : (N + Nᵀ) * X = (X + X) * X := by rw [s]
    rw [add_mul, add_mul, xx, nx', ← s] at k
    exact add_right_cancel k
  have nn : N * N = N + N - X := by
    have k : N * (N + Nᵀ) = N * (X + X) := by rw [s]
    rw [mul_add, mul_add, nx, ← hX] at k
    exact eq_sub_of_add_eq k
  -- N - X is antisymmetric and has square 0
  have j : N - X = 0 := by
    apply eq_zero_of_gram
    have t : (N - X)ᵀ = -(N - X) := by rw [transpose_sub, tX, neg_sub, sub_eq_sub_iff_add_eq_add, add_comm, s]
    rw [t, mul_neg, mul_sub, sub_mul, sub_mul, nn, xn, nx, xx]
    abel
  have nX : N = X := sub_eq_zero.1 j
  exact ⟨by rw [nX, tX], by rw [nX, xx], z3⟩

/-- 1 - W is invertible if W is antisymmetric -/
theorem isUnit_one_sub {W : Matrix n n ℝ} (hW : Wᵀ = -W) : IsUnit (1 - W) := by
  rw [isUnit_iff_isUnit_det]
  have h : 1 ≤ det (1 + W * Wᵀ) := one_le_det_one_add (gram_posSemidef W)
  have e : 1 + W * Wᵀ = (1 - W) * (1 - W)ᵀ := by rw [transpose_sub, transpose_one, hW]; noncomm_ring
  rw [e, det_mul] at h
  apply isUnit_iff_ne_zero.2
  intro z
  rw [z, zero_mul] at h
  linarith

/-- the symmetric part of b = (1 - W)⁻¹ is b bᵀ -/
theorem inv_add_transpose {W : Matrix n n ℝ} (hW : Wᵀ = -W) :
    (1 / 2 : ℝ) • ((1 - W)⁻¹ + ((1 - W)⁻¹)ᵀ) = (1 - W)⁻¹ * ((1 - W)⁻¹)ᵀ := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hW)
  set b := (1 - W)⁻¹ with hb
  have l : b * (1 - W) = 1 := nonsing_inv_mul _ u
  have r : (1 - W)ᵀ * bᵀ = 1 := by rw [← transpose_mul, l, transpose_one]
  have t : (1 - W) + (1 - W)ᵀ = (2 : ℝ) • (1 : Matrix n n ℝ) := by rw [transpose_sub, transpose_one, hW, two_smul]; abel
  have k : b * ((1 - W) + (1 - W)ᵀ) * bᵀ = b + bᵀ := by rw [mul_add, add_mul, l, one_mul, Matrix.mul_assoc b, r, mul_one, add_comm]
  rw [← k, t]
  simp [smul_smul]

/-- the symmetric part of N minus N Nᵀ is (Y b)(1 - Yᵀ Y)(Y b)ᵀ, where b = (1 - W)⁻¹ -/
theorem sym_sub_eq {Y : Matrix m n ℝ} {W : Matrix n n ℝ} (hW : Wᵀ = -W) {N : Matrix m m ℝ} (hN : N = Y * (1 - W)⁻¹ * Yᵀ) :
    (1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ = (Y * (1 - W)⁻¹) * (1 - Yᵀ * Y) * (Y * (1 - W)⁻¹)ᵀ := by
  have k := inv_add_transpose hW
  set b := (1 - W)⁻¹ with hb
  have t : Nᵀ = Y * bᵀ * Yᵀ := by rw [hN, transpose_mul, transpose_mul, transpose_transpose, Matrix.mul_assoc]
  have s : (1 / 2 : ℝ) • (N + Nᵀ) = Y * (b * bᵀ) * Yᵀ := by
    rw [← k, t, hN]
    simp only [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul]
  rw [s, t, hN, transpose_mul]
  simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc, Matrix.mul_one]

/-- **Theorem 2, inequality (2).** 1 - W is invertible, and N Nᵀ is below the symmetric part of N = Y (1 - W)⁻¹ Yᵀ. -/
theorem sym_dominates (Y : Matrix m n ℝ) (W : Matrix n n ℝ) (hW : Wᵀ = -W) (hY : (1 - Yᵀ * Y).PosSemidef)
    (N : Matrix m m ℝ) (hN : N = Y * (1 - W)⁻¹ * Yᵀ) :
    IsUnit (1 - W) ∧ ((1 / 2 : ℝ) • (N + Nᵀ) - N * Nᵀ).PosSemidef := by
  refine ⟨isUnit_one_sub hW, ?_⟩
  rw [sym_sub_eq hW hN]
  exact sandwich hY _

/-- **Theorem 2, the bound.** The ratio det (1 + N Nᵀ) / det (1 + N) is at most 1. -/
theorem one_party_mixed (Y : Matrix m n ℝ) (W : Matrix n n ℝ) (hW : Wᵀ = -W) (hY : (1 - Yᵀ * Y).PosSemidef)
    (N : Matrix m m ℝ) (hN : N = Y * (1 - W)⁻¹ * Yᵀ) :
    det (1 + N * Nᵀ) ≤ det (1 + N) :=
  (det_of_dominated N (sym_dominates Y W hW hY N hN).2).2

/-- **Theorem 2, equality.** The ratio is 1 exactly if Yᵀ Y is a projection and W is 0 on its range. -/
theorem one_party_mixed_zero (Y : Matrix m n ℝ) (W : Matrix n n ℝ) (hW : Wᵀ = -W) (hY : (1 - Yᵀ * Y).PosSemidef)
    (N : Matrix m m ℝ) (hN : N = Y * (1 - W)⁻¹ * Yᵀ) :
    det (1 + N * Nᵀ) = det (1 + N) ↔ (Yᵀ * Y) * (Yᵀ * Y) = Yᵀ * Y ∧ W * (Yᵀ * Y) = 0 := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hW)
  constructor
  · intro e
    obtain ⟨nt, nn, z⟩ := projection_of_equal (sym_dominates Y W hW hY N hN).2 e
    rw [sym_sub_eq hW hN] at z
    have k := mul_zero_of_sandwich hY z
    set b := (1 - W)⁻¹ with hb
    have l : (1 + W) * bᵀ = 1 := by
      have t : (1 - W)ᵀ = 1 + W := by rw [transpose_sub, transpose_one, hW, sub_neg_eq_add]
      rw [← t, ← transpose_mul, hb, nonsing_inv_mul _ u, transpose_one]
    -- equality in (2) says bᵀ Yᵀ = Yᵀ N, so Yᵀ = (1 + W) Yᵀ N
    have k1 : bᵀ * Yᵀ = Yᵀ * N := by
      rw [transpose_mul, Matrix.sub_mul, Matrix.one_mul] at k
      rw [sub_eq_zero.1 k, ← nt, hN, transpose_mul, transpose_mul, transpose_transpose]
      simp only [Matrix.mul_assoc]
    have k2 : Yᵀ = (1 + W) * (Yᵀ * N) := by rw [← k1, ← Matrix.mul_assoc, l, Matrix.one_mul]
    -- N N = N, so Yᵀ N = Yᵀ
    have k3 : Yᵀ * N = Yᵀ := by
      conv_lhs => rw [k2]
      rw [Matrix.mul_assoc, Matrix.mul_assoc, nn, ← k2]
    have k4 : W * Yᵀ = 0 := by
      rw [k3, Matrix.add_mul, Matrix.one_mul] at k2
      exact self_eq_add_right.1 k2
    have k5 : N = Y * Yᵀ := by
      rw [k3] at k1
      rw [← nt, hN, transpose_mul, transpose_mul, transpose_transpose, k1]
    refine ⟨?_, by rw [← Matrix.mul_assoc, k4, Matrix.zero_mul]⟩
    calc Yᵀ * Y * (Yᵀ * Y) = Yᵀ * (Y * Yᵀ) * Y := by simp only [Matrix.mul_assoc]
      _ = Yᵀ * Y := by rw [← k5, k3]
  · rintro ⟨g, w⟩
    have w' : W * Yᵀ = 0 := by
      apply eq_zero_of_gram
      rw [transpose_mul, transpose_transpose]
      calc W * Yᵀ * (Y * Wᵀ) = W * (Yᵀ * Y) * Wᵀ := by simp only [Matrix.mul_assoc]
        _ = 0 := by rw [w, Matrix.zero_mul]
    have b' : (1 - W)⁻¹ * Yᵀ = Yᵀ := by
      have t : (1 - W) * Yᵀ = Yᵀ := by rw [Matrix.sub_mul, Matrix.one_mul, w', sub_zero]
      conv_lhs => rw [← t]
      rw [← Matrix.mul_assoc, nonsing_inv_mul _ u, Matrix.one_mul]
    have y' : Yᵀ * Y * Yᵀ = Yᵀ := by
      rw [← sub_eq_zero]
      apply eq_zero_of_gram
      rw [transpose_sub, transpose_mul, transpose_mul, transpose_transpose, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub]
      have a1 : Yᵀ * Y * Yᵀ * (Y * (Yᵀ * Y)) = Yᵀ * Y := by
        calc Yᵀ * Y * Yᵀ * (Y * (Yᵀ * Y)) = (Yᵀ * Y) * (Yᵀ * Y) * (Yᵀ * Y) := by simp only [Matrix.mul_assoc]
          _ = Yᵀ * Y := by rw [g, g]
      have a2 : Yᵀ * Y * Yᵀ * Y = Yᵀ * Y := by rw [Matrix.mul_assoc, g]
      have a3 : Yᵀ * (Y * (Yᵀ * Y)) = Yᵀ * Y := by rw [← Matrix.mul_assoc, g]
      rw [a1, a2, a3, sub_self]
    have n' : N * Nᵀ = N := by
      rw [hN, Matrix.mul_assoc Y, b', transpose_mul, transpose_transpose]
      calc Y * Yᵀ * (Y * Yᵀ) = Y * (Yᵀ * Y * Yᵀ) := by simp only [Matrix.mul_assoc]
        _ = Y * Yᵀ := by rw [y']
    rw [n']

/-- **Theorem 2, equation (1).** The ratio as Theorem 1 gives it, det (1 + Γ) det ½(1 + O_A O_Aᵀ) / det (1 + W), is det (1 + N Nᵀ) / det (1 + N). -/
theorem ratio_formula (Y : Matrix m n ℝ) (W : Matrix n n ℝ) (hW : Wᵀ = -W) (N : Matrix m m ℝ) (hN : N = Y * (1 - W)⁻¹ * Yᵀ)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = fromBlocks 0 Y (-Yᵀ) W) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 + Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * det (1 + N) = det (1 + W) * det (1 + N * Nᵀ) := by
  have uW := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hW)
  have tΓ : Γᵀ = -Γ := by rw [hΓ, fromBlocks_transpose, fromBlocks_neg, hW]; simp
  have uΓ := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub tΓ)
  have dW : det (1 + W) = det (1 - W) := by rw [← det_transpose, transpose_add, transpose_one, hW, sub_eq_add_neg]
  have dΓ : det (1 + Γ) = det (1 - Γ) := by rw [← det_transpose, transpose_add, transpose_one, tΓ, sub_eq_add_neg]
  have bl : 1 - Γ = fromBlocks 1 (-Y) Yᵀ (1 - W) := by
    rw [hΓ, ← fromBlocks_one, sub_eq_add_neg, fromBlocks_neg, fromBlocks_add]; simp [sub_eq_add_neg]
  -- the Schur complement
  have s : det (1 - Γ) = det (1 - W) * det (1 + N) := by
    letI := invertibleOfIsUnitDet (1 - W) uW
    rw [bl, det_fromBlocks₂₂, invOf_eq_nonsing_inv, hN]
    congr 2
    simp only [Matrix.neg_mul, sub_neg_eq_add]
  -- the A block of (1 - Γ)⁻¹ is the inverse of 1 + N
  have k : (1 + N) * ((1 - Γ)⁻¹).toBlocks₁₁ = 1 := by
    have e := mul_nonsing_inv (1 - Γ) uΓ
    generalize (1 - Γ)⁻¹ = M at e ⊢
    rw [bl, ← fromBlocks_toBlocks M, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_inj] at e
    obtain ⟨e1, -, e3, -⟩ := e
    have l : M.toBlocks₂₁ = -((1 - W)⁻¹ * Yᵀ * M.toBlocks₁₁) := by
      have := congrArg (fun M => (1 - W)⁻¹ * M) e3
      simp only [Matrix.mul_add, Matrix.mul_zero, ← Matrix.mul_assoc, nonsing_inv_mul _ uW, Matrix.one_mul] at this
      exact eq_neg_of_add_eq_zero_right this
    rw [l, Matrix.one_mul] at e1
    rw [Matrix.add_mul, Matrix.one_mul, hN]
    simpa [Matrix.mul_assoc] using e1
  -- so (1 + N) O_A = 1 - N
  have o : (1 + N) * O.toBlocks₁₁ = 1 - N := by
    have t : O = (2 : ℝ) • (1 - Γ)⁻¹ - 1 := by
      have h : 1 + Γ = (2 : ℝ) • (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ) - (1 - Γ) := by rw [two_smul]; abel
      rw [hO, h, sub_mul, mul_nonsing_inv _ uΓ, smul_mul_assoc, one_mul]
    have b : O.toBlocks₁₁ = (2 : ℝ) • ((1 - Γ)⁻¹).toBlocks₁₁ - 1 := by
      rw [t]; ext i j; simp [toBlocks₁₁, one_apply]
    rw [b, mul_sub, mul_smul_comm, k, mul_one, two_smul]; abel
  have f : (1 + N) * ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * (1 + N)ᵀ = 1 + N * Nᵀ := by
    have f1 : (1 + N) * (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ) * (1 + N)ᵀ
        = (1 + N) * (1 + N)ᵀ + ((1 + N) * O.toBlocks₁₁) * ((1 + N) * O.toBlocks₁₁)ᵀ := by
      rw [transpose_mul]; noncomm_ring
    have f2 : (1 + N) * (1 + Nᵀ) + (1 - N) * (1 - Nᵀ) = (2 : ℝ) • (1 + N * Nᵀ) := by
      rw [two_smul]; noncomm_ring
    rw [mul_smul_comm, smul_mul_assoc, f1, o, transpose_add, transpose_sub, transpose_one, f2, smul_smul]; norm_num
  have g := congrArg det f
  rw [det_mul, det_mul, det_transpose] at g
  rw [dΓ, s, dW, ← g]; ring

end Obelisk

#print axioms Obelisk.gap_identity
#print axioms Obelisk.gap_bounds
#print axioms Obelisk.tetrahedron_low
#print axioms Obelisk.tetrahedron_zero
#print axioms Obelisk.tetrahedron_high
#print axioms Obelisk.tetrahedron_top
#print axioms Obelisk.sym_dominates
#print axioms Obelisk.det_of_dominated
#print axioms Obelisk.one_party_mixed
#print axioms Obelisk.one_party_mixed_zero
#print axioms Obelisk.ratio_formula
