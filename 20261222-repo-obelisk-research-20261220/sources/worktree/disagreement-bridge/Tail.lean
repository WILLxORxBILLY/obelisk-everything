import Mathlib

/-!
Exact histogram recovery from one probability. Entry c of the supplied list
counts feasible assignments with c interiors, including zeros for missing
costs. The inputs to the model are uniform proposals and independent bits
with probabilities 1/2 and 95/192 of zero outside and inside, respectively.
The calculation addresses identifiability with exact arithmetic.
-/
namespace DisagreementBridge.Tail
noncomputable section

/-- Horner evaluation, constant coefficient first. -/
def value (t : ℝ) : List ℕ → ℝ
  | [] => 0
  | n :: l => n + t * value t l

/-- The acceptance contribution starts at p per assignment and is multiplied
by t each time the number of interior names increases by one. -/
def weighted (t : ℝ) (p : ℝ) : List ℕ → ℝ
  | [] => 0
  | n :: l => n * p + weighted t (p * t) l

theorem weighted_eq (t p : ℝ) (l : List ℕ) : weighted t p l = p * value t l := by
  induction l generalizing p with
  | nil => simp [weighted, value]
  | cons n l ih => rw [weighted, value, ih]; ring

theorem bounds {t : ℝ} (ht : 0 ≤ t) (hu : t ≤ 1) (l : List ℕ) :
    0 ≤ value t l ∧ value t l ≤ (l.sum : ℝ) := by
  induction l with
  | nil => simp [value]
  | cons n l ih =>
    rw [value, List.sum_cons, Nat.cast_add]
    exact ⟨add_nonneg (Nat.cast_nonneg n) (mul_nonneg ht ih.1),
      add_le_add_right (le_trans (mul_le_of_le_one_left ih.1 hu) ih.2) _⟩

theorem digit {t : ℝ} (ht : 0 < t) (hu : t ≤ 1) (n : ℕ) (l : List ℕ)
    (h : t * (l.sum : ℝ) < 1) : ⌊value t (n :: l)⌋₊ = n := by
  have b := bounds ht.le hu l
  rw [Nat.floor_eq_iff (bounds ht.le hu (n :: l)).1, value]
  exact ⟨le_add_of_nonneg_right (mul_nonneg ht.le b.1),
    add_lt_add_right (lt_of_le_of_lt (mul_le_mul_of_nonneg_left b.2 ht.le) h) _⟩

def recover (t : ℝ) : ℕ → ℝ → List ℕ
  | 0, _ => []
  | k + 1, x => ⌊x⌋₊ :: recover t k ((x - ⌊x⌋₊) / t)

theorem recover_all {t : ℝ} (ht : 0 < t) (hu : t ≤ 1) (l : List ℕ)
    (h : t * (l.sum : ℝ) < 1) : recover t l.length (value t l) = l := by
  induction l with
  | nil => rfl
  | cons n l ih =>
    have tail : t * (l.sum : ℝ) < 1 := by
      rw [List.sum_cons, Nat.cast_add] at h
      exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left
        (le_add_of_nonneg_left (Nat.cast_nonneg n)) ht.le) h
    rw [List.length_cons, recover, digit ht hu n l tail, value, add_sub_cancel_left,
      mul_div_cancel_left₀ _ ht.ne', ih tail]

def ratio (N : ℕ) : ℝ := (95 / 96 : ℝ) ^ (192 * N)
def scale (N : ℕ) : ℝ := 4 ^ N * 2 ^ (192 * N * N)
def acceptance (N : ℕ) (l : List ℕ) : ℝ := weighted (ratio N) (1 / scale N) l

/-- Probability that every bit is zero conditional on a legal assignment.
There are k independent repetitions per name and c interior names. -/
theorem conditional (N c k : ℕ) (hc : c ≤ N) :
    (1/2 : ℝ) ^ (k * (N-c)) * (95/192 : ℝ) ^ (k*c) =
    (1/2 : ℝ) ^ (k*N) * ((95/96 : ℝ) ^ k) ^ c := by
  rw [show (95/192 : ℝ) = (1/2) * (95/96) by norm_num, mul_pow,
      ← mul_assoc, ← pow_add, ← Nat.mul_add, Nat.sub_add_cancel hc, pow_mul (95/96 : ℝ)]

theorem separation {N : ℕ} (hN : 0 < N) : ratio N * (4 : ℝ) ^ N < 1 := by
  rw [ratio, pow_mul, ← mul_pow]
  apply pow_lt_one₀ (by positivity) _ hN.ne'
  norm_num

theorem normalized (N : ℕ) (l : List ℕ) :
    scale N * acceptance N l = value (ratio N) l := by
  have hs : scale N ≠ 0 := by unfold scale; positivity
  rw [acceptance, weighted_eq, ← mul_assoc, one_div, mul_inv_cancel₀ hs, one_mul]

/-- One exact probability and the histogram length recover all counts. -/
theorem recover_histogram {N : ℕ} (hN : 0 < N) (l : List ℕ) (mass : l.sum ≤ 4^N) :
    recover (ratio N) l.length (scale N * acceptance N l) = l := by
  have ht : 0 < ratio N := by unfold ratio; positivity
  have hu : ratio N ≤ 1 := by
    exact pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 95/96) (by norm_num)
  rw [normalized]
  apply recover_all ht hu
  exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left (by exact_mod_cast mass) ht.le)
    (separation hN)

/-- The constant coefficient counts assignments with no interior names. -/
theorem zero_feasible {N : ℕ} (hN : 0 < N) (n : ℕ) (l : List ℕ)
    (mass : (n :: l).sum ≤ 4^N) :
    0 < n ↔ 1 ≤ scale N * acceptance N (n :: l) := by
  have decoded := recover_histogram hN (n :: l) mass
  rw [List.length_cons, recover] at decoded
  have first := (List.cons.inj decoded).1
  have nonneg : 0 ≤ scale N * acceptance N (n :: l) := by
    rw [normalized]
    exact (bounds (by positivity)
      (pow_le_one₀ (by norm_num : (0 : ℝ) ≤ 95/96) (by norm_num)) (n :: l)).1
  have criterion : (1 : ℕ) ≤ ⌊scale N * acceptance N (n :: l)⌋₊ ↔
      (1 : ℝ) ≤ scale N * acceptance N (n :: l) := by
    rw [Nat.le_floor_iff nonneg, Nat.cast_one]
  rw [first] at criterion
  exact criterion

end
end DisagreementBridge.Tail
open DisagreementBridge.Tail
#print axioms conditional
#print axioms separation
#print axioms normalized
#print axioms recover_histogram
#print axioms zero_feasible
