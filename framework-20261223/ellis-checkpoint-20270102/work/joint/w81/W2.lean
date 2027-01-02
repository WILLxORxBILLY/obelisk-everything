import Mathlib
/-! # Why a least price? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 81.
A reading (a gap) is a count of alike pieces, each of which goes one way or the other. A way = what every piece of every reading does. All ways are there, and each counts once. -/
open Finset Matrix
namespace Ways
section pieces
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {N : ℕ}
/-- one piece: + 1 or - 1 -/
def piece (b : Bool) : ℝ := if b then 1 else -1
/-- the reading i in the way w: the sum of its N pieces -/
def reading (w : ι × Fin N → Bool) (i : ι) : ℝ := ∑ n, piece (w (i, n))
theorem piece_sq (b : Bool) : piece b * piece b = 1 := by cases b <;> norm_num [piece]
theorem piece_not (b : Bool) : piece (!b) = - piece b := by cases b <;> norm_num [piece]
/-- two different pieces have nothing to do with each other: over all ways their product adds up to nothing -/
theorem two_pieces {κ : Type*} [Fintype κ] [DecidableEq κ] (a b : κ) : ∑ w : κ → Bool, piece (w a) * piece (w b) = if a = b then (Fintype.card (κ → Bool) : ℝ) else 0 := by
  by_cases h : a = b
  · subst h; rw [if_pos rfl, sum_congr rfl fun w _ => piece_sq (w a)]; simp
  · rw [if_neg h]
    let flip : (κ → Bool) ≃ (κ → Bool) := Function.Involutive.toPerm (fun w => Function.update w a (!(w a))) (by intro w; ext x; by_cases e : x = a <;> simp [Function.update, e])
    have s := Equiv.sum_comp flip fun w => piece (w a) * piece (w b)
    have t : ∀ w, piece (flip w a) * piece (flip w b) = - (piece (w a) * piece (w b)) := by
      intro w
      have ha : flip w a = !(w a) := by simp [flip, Function.Involutive.toPerm]
      have hb : flip w b = w b := by simp [flip, Function.Involutive.toPerm, Function.update, Ne.symm h]
      rw [ha, hb, piece_not]; ring
    rw [sum_congr rfl fun w _ => t w, sum_neg_distrib] at s; linarith
/-- **1. Over all ways, two different readings have nothing to do with each other,** however near or far they are. And each reading has the same mean square. So "what two gaps cost together does not go by their distance" is no demand here. It comes out. -/
theorem two_readings (i j : ι) : ∑ w : ι × Fin N → Bool, reading w i * reading w j = if i = j then (N : ℝ) * Fintype.card (ι × Fin N → Bool) else 0 := by
  have e : ∀ w : ι × Fin N → Bool, reading w i * reading w j = ∑ n, ∑ m, piece (w (i, n)) * piece (w (j, m)) := fun w => by rw [reading, reading, sum_mul_sum]
  rw [sum_congr rfl fun w _ => e w, sum_comm, sum_congr rfl fun n _ => sum_comm, sum_congr rfl fun n _ => sum_congr rfl fun m _ => two_pieces (i, n) (j, m)]
  by_cases h : i = j
  · subst h; simp [Prod.ext_iff]
  · simp [Prod.ext_iff, h]
/-- **1b. The squared gap is a count of comparings.** Compare each piece of a gap with each piece of the same gap. Then the square of the gap is N * N, less twice the number of comparings that come out "other". So the sum of squared gaps is least just when the most pieces of a gap are other to each other. (Asked for by the framework session.) -/
theorem square_is_a_count (N : ℕ) (b : Fin N → Bool) : (∑ n, piece (b n)) ^ 2 = (N : ℝ) ^ 2 - 2 * ((univ.filter fun p : Fin N × Fin N => b p.1 ≠ b p.2).card : ℝ) := by
  have e : ∀ x y : Bool, piece x * piece y = 1 - 2 * (if x ≠ y then (1:ℝ) else 0) := by intro x y; cases x <;> cases y <;> norm_num [piece]
  rw [sq, sum_mul_sum, ← sum_product', sum_congr rfl fun p _ => e (b p.1) (b p.2), sum_sub_distrib, ← mul_sum, sum_boole]
  simp [sq]
end pieces
section mean
variable {W ι κ : Type*} [Fintype W] [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
omit [DecidableEq ι] [DecidableEq κ] in
/-- what is left over tells nothing of what was told: from "the mean of the ways that tell the same" -/
theorem left_over (g : W → ι → ℝ) (A : Matrix κ ι ℝ) (R : Matrix ι κ ℝ) (mean : ∀ t i, ∑ w ∈ univ.filter (fun w => A *ᵥ g w = t), (g w i - (R *ᵥ t) i) = 0) (f : (κ → ℝ) → ℝ) (i : ι) :
    ∑ w, (g w i - (R *ᵥ (A *ᵥ g w)) i) * f (A *ᵥ g w) = 0 := by
  classical
  rw [← sum_fiberwise_of_maps_to (s := univ) (t := univ.image fun w => A *ᵥ g w) (g := fun w => A *ᵥ g w) (fun w _ => mem_image_of_mem _ (mem_univ w))]
  refine sum_eq_zero fun t _ => ?_
  have h : ∀ w ∈ univ.filter (fun w => A *ᵥ g w = t), (g w i - (R *ᵥ (A *ᵥ g w)) i) * f (A *ᵥ g w) = (g w i - (R *ᵥ t) i) * f t := fun w hw => by rw [(mem_filter.1 hw).2]
  rw [sum_congr rfl h, ← sum_mul, mean t i, zero_mul]
/-- **2. The mean of all ways is the way with the least squares.** g w = the readings in the way w. Over all ways two different readings have nothing to do with each other, and all have the same mean square c (theorem 1). A y = what is told of y: what was told, and what the law asks. Say that news adds: the mean of all ways that tell t is R t, a sum in t. Then for any y: R (A y) tells just what y tells, and its sum of squares is the least of all that tell so. Only it has the least. -/
theorem mean_is_least (g : W → ι → ℝ) (c : ℝ) (hc : 0 < c) (alike : ∀ i j, ∑ w, g w i * g w j = if i = j then c else 0) (A : Matrix κ ι ℝ) (R : Matrix ι κ ℝ)
    (mean : ∀ t i, ∑ w ∈ univ.filter (fun w => A *ᵥ g w = t), (g w i - (R *ᵥ t) i) = 0) (y : ι → ℝ) :
    A *ᵥ (R *ᵥ (A *ᵥ y)) = A *ᵥ y ∧ ∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 ≤ ∑ i, y i ^ 2 ∧ (∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 = ∑ i, y i ^ 2 → R *ᵥ (A *ᵥ y) = y) := by
  obtain ⟨P, hPd⟩ : ∃ P : Matrix ι ι ℝ, P = R * A := ⟨_, rfl⟩
  have hP : ∀ x, R *ᵥ (A *ᵥ x) = P *ᵥ x := fun x => by rw [mulVec_mulVec, hPd]
  -- sums over all ways of a product of two sums of readings
  have pair : ∀ (u v : ι → ℝ), ∑ w, (∑ i, u i * g w i) * (∑ j, v j * g w j) = c * ∑ i, u i * v i := by
    intro u v
    have e : ∀ w, (∑ i, u i * g w i) * (∑ j, v j * g w j) = ∑ i, ∑ j, u i * v j * (g w i * g w j) := fun w => by
      rw [sum_mul_sum]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
    rw [sum_congr rfl fun w _ => e w, sum_comm, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [sum_comm, sum_congr rfl fun j _ => by rw [← mul_sum, alike i j], sum_eq_single i]
    · simp; ring
    · intro j _ hj; rw [if_neg (Ne.symm hj), mul_zero]
    · intro h; exact absurd (mem_univ i) h
  have one : ∀ (w : W) (i : ι), g w i = ∑ k, (1 : Matrix ι ι ℝ) i k * g w k := fun w i => by simp [one_apply]
  -- the left over has nothing to do with any sum of what is told
  have key : ∀ (i : ι) (v : κ → ℝ), ∑ k, (1 - P) i k * (v ᵥ* A) k = 0 := by
    intro i v
    have h := left_over g A R mean (fun t => v ⬝ᵥ t) i
    have e : ∀ w, (g w i - (R *ᵥ (A *ᵥ g w)) i) * (v ⬝ᵥ A *ᵥ g w) = (∑ k, (1 - P) i k * g w k) * (∑ k, (v ᵥ* A) k * g w k) := fun w => by
      congr 1
      · rw [hP]; simp only [sub_apply, sub_mul, sum_sub_distrib]; rw [← one w i]; rfl
      · rw [dotProduct_mulVec]; rfl
    rw [sum_congr rfl fun w _ => e w, pair] at h
    exact (mul_eq_zero.1 h).resolve_left hc.ne'
  have k1 : (1 - P) * Aᵀ = 0 := by
    ext i k
    have h := key i (Pi.single k 1)
    simp only [single_one_vecMul] at h
    simpa [mul_apply, transpose_apply] using h
  have k2 : (1 - P) * Pᵀ = 0 := by
    have e : Pᵀ = Aᵀ * Rᵀ := by rw [hPd, transpose_mul]
    rw [e, ← Matrix.mul_assoc, k1, Matrix.zero_mul]
  have sym : Pᵀ = P * Pᵀ := by rw [Matrix.sub_mul, Matrix.one_mul, sub_eq_zero] at k2; exact k2
  have sP : Pᵀ = P := by
    have h := congrArg transpose sym; rw [transpose_mul, transpose_transpose, ← sym] at h; exact h.symm
  have pp : P * P = P := by rw [sP] at sym; exact sym.symm
  have tells : A * P = A := by
    have h : (A * (1 - P)) * (A * (1 - P))ᵀ = 0 := by
      rw [transpose_mul, transpose_sub, transpose_one, sP, Matrix.mul_assoc, ← Matrix.mul_assoc (1 - P) (1 - P)]
      have q : (1 - P) * (1 - P) = 1 - P := by rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, pp]; simp
      rw [q, k1, Matrix.mul_zero]
    have z : A * (1 - P) = 0 := by
      have := Matrix.self_mul_conjTranspose_eq_zero (A := A * (1 - P)); rw [conjTranspose_eq_transpose_of_trivial] at this; exact this.1 h
    rw [Matrix.mul_sub, Matrix.mul_one, sub_eq_zero] at z; exact z.symm
  -- the square of y is the square of P y and the square of the rest
  have split : ∑ i, y i ^ 2 = ∑ i, (P *ᵥ y) i ^ 2 + ∑ i, (y i - (P *ᵥ y) i) ^ 2 := by
    have o : (P *ᵥ y) ⬝ᵥ y = (P *ᵥ y) ⬝ᵥ (P *ᵥ y) := by
      have a : (P *ᵥ y) ⬝ᵥ (P *ᵥ y) = (P *ᵥ (P *ᵥ y)) ⬝ᵥ y := by
        rw [dotProduct_mulVec, ← mulVec_transpose, sP]
      rw [a, mulVec_mulVec, pp]
    simp only [dotProduct] at o
    have e : ∀ i, (y i - (P *ᵥ y) i) ^ 2 = y i ^ 2 - 2 * ((P *ᵥ y) i * y i) + (P *ᵥ y) i * (P *ᵥ y) i := fun i => by ring
    rw [sum_congr rfl fun i _ => e i, sum_add_distrib, sum_sub_distrib, ← mul_sum, o]
    have f : ∑ i, (P *ᵥ y) i ^ 2 = ∑ i, (P *ᵥ y) i * (P *ᵥ y) i := sum_congr rfl fun i _ => by ring
    rw [f]; ring
  rw [hP]
  refine ⟨by rw [mulVec_mulVec, tells], ?_, ?_⟩
  · rw [split]; have := sum_nonneg fun (i : ι) (_ : i ∈ univ) => sq_nonneg (y i - (P *ᵥ y) i); linarith
  · intro h; rw [split] at h
    have z : ∑ i, (y i - (P *ᵥ y) i) ^ 2 = 0 := by linarith
    have a := (sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (y i - (P *ᵥ y) i)).1 z
    ext i; have := pow_eq_zero_iff (two_ne_zero) |>.1 (a i (mem_univ i)); linarith
/-- **2b. Two alike readings share what is told evenly, in the mean of all ways, for any number of pieces.** So the premise "the mean is a sum in t" of theorem 2 is met here exactly. -/
theorem two_alike (N : ℕ) (t : ℝ) : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 0 - t / 2) = 0 := by
  let swap : (Fin 2 × Fin N → Bool) ≃ (Fin 2 × Fin N → Bool) := Equiv.arrowCongr (Equiv.prodCongr (Equiv.swap 0 1) (Equiv.refl _)) (Equiv.refl _)
  have r0 : ∀ w, reading (swap w) 0 = reading w 1 := fun w => by simp [reading, swap, Equiv.arrowCongr]
  have r1 : ∀ w, reading (swap w) 1 = reading w 0 := fun w => by simp [reading, swap, Equiv.arrowCongr]
  have h : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 0 - t / 2) = ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 1 - t / 2) := by
    refine sum_equiv swap (fun w => ?_) fun w _ => by rw [r1]
    simp only [mem_filter, mem_univ, true_and, r0, r1, add_comm]
  have s : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), ((reading w 0 - t / 2) + (reading w 1 - t / 2)) = 0 := sum_eq_zero fun w hw => by have := (mem_filter.1 hw).2; linarith
  rw [sum_add_distrib, ← h] at s; linarith
end mean
section most
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- **3. The price is the number of ways, and it adds.** A way = which pieces of each reading go the one way. The ways in which reading i has k i such pieces, for all i, are as many as the product of the ways of each reading by itself. So the price (less the logarithm of the number of ways) is a sum over single readings. No two readings cost anything together. -/
theorem ways_multiply (N : ℕ) (k : ι → ℕ) : (univ.filter fun w : ι → Finset (Fin N) => ∀ i, (w i).card = k i).card = ∏ i, N.choose (k i) := by
  have h : (univ.filter fun w : ι → Finset (Fin N) => ∀ i, (w i).card = k i) = Fintype.piFinset fun i => powersetCard (k i) univ := by
    ext w; simp [Fintype.mem_piFinset, mem_powersetCard]
  rw [h, Fintype.card_piFinset]; simp
theorem price_adds (N : ℕ) (k : ι → ℕ) (hk : ∀ i, k i ≤ N) : - Real.log ((univ.filter fun w : ι → Finset (Fin N) => ∀ i, (w i).card = k i).card : ℝ) = ∑ i, - Real.log (N.choose (k i)) := by
  rw [ways_multiply, Nat.cast_prod, Real.log_prod _ _ fun i _ => by have := Nat.choose_pos (hk i); positivity, sum_neg_distrib]
/-- **4. The more even, the more ways.** Two readings share what is told. If one has more than the other (a < b), then one piece handed over gives at least as many ways. So the commonest way is the even one, for any number of pieces, and not only for many. -/
theorem even_is_commonest (N a b : ℕ) (ab : a < b) (hb : b ≤ N) : N.choose a * N.choose b ≤ N.choose (a+1) * N.choose (b-1) := by
  obtain ⟨b, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have h1 := Nat.choose_succ_right_eq N a
  have h2 := Nat.choose_succ_right_eq N b
  have pos : 0 < (b + 1) * (N - a) := Nat.mul_pos (by omega) (by omega)
  have le : (a + 1) * (N - b) ≤ (b + 1) * (N - a) := Nat.mul_le_mul (by omega) (by omega)
  refine Nat.le_of_mul_le_mul_right ?_ pos
  calc N.choose a * N.choose (b+1) * ((b+1) * (N-a)) = (N.choose a * (N - a)) * (N.choose (b+1) * (b+1)) := by ring
    _ = (N.choose (a+1) * (a+1)) * (N.choose b * (N - b)) := by rw [h1, h2]
    _ = N.choose (a+1) * N.choose b * ((a+1) * (N-b)) := by ring
    _ ≤ N.choose (a+1) * N.choose b * ((b+1) * (N-a)) := Nat.mul_le_mul_left _ le
end most
end Ways
#print axioms Ways.two_readings
#print axioms Ways.square_is_a_count
#print axioms Ways.mean_is_least
#print axioms Ways.two_alike
#print axioms Ways.price_adds
#print axioms Ways.even_is_commonest
