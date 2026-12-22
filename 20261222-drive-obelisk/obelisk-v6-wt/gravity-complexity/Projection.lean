import Walk
import Radius

/-!
# Robust prediction of all the entries of a linear response

The d real coordinates can list a whole operator. Subtract the unchanged
reference. At the one unknown address i the response is D*t²+L*t for t a
fair k-step walk. Every other address has response zero. Predictions may
differ at every address. No prior on k or i is used.
-/
set_option autoImplicit false
noncomputable section
namespace GravityProjection
open GravityRadius
variable {n d : ℕ}

def noise (D L : ℝ) (k : ℕ) : ℝ :=
  D^2 * (2*(k:ℝ)^2 - 2*k) + L^2*k

def cost (x : Fin n → ℝ) (D L : ℝ) (k : ℕ) (i : Fin n) : ℝ :=
  ∑ j, if j = i then GravityWalk.loss k 0 D L (x j) else (x j)^2

theorem split_cost (x : Fin n → ℝ) (D L : ℝ) (k : ℕ) (i : Fin n) :
    cost x D L k i = loss x (D*k) i + noise D L k := by
  have eqn (j : Fin n) :
      (if j = i then GravityWalk.loss k 0 D L (x j) else (x j)^2) =
        (x j - if j = i then D*k else 0)^2 + if j = i then noise D L k else 0 := by
    by_cases h : j = i
    · rw [ite_eq_left h, ite_eq_left h, ite_eq_left h, GravityWalk.squared_loss]
      unfold noise
      ring
    · simp [h]
  simp only [cost, eqn, loss, Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true]

theorem noise_mono (D L : ℝ) {k K : ℕ} (h : k ≤ K) :
    noise D L k ≤ noise D L K := by
  induction K, h using Nat.le_induction with
  | base => exact le_rfl
  | succ a _ ih =>
    apply ih.trans
    rw [← sub_nonneg]
    have h : noise D L (a+1) - noise D L a = 4*a*D^2 + L^2 := by
      unfold noise
      rw [Nat.cast_succ]
      ring
    rw [h]
    positivity

theorem upper_cost (hn : 2 ≤ n) (D L : ℝ) {k K : ℕ} (hk : k ≤ K) (i : Fin n) :
    cost (center n (D*K)) D L k i ≤ optimum n (D*K) + noise D L K := by
  rw [split_cost]
  refine add_le_add ?_ (noise_mono D L hk)
  rw [← sub_nonneg, center_gap hn]
  have h := sub_nonneg.mpr (upper hn (Nat.cast_nonneg (α := ℝ) K)
    (k:ℝ) (Nat.cast_nonneg _) (by exact_mod_cast hk) i)
  rw [center_gap hn] at h
  convert mul_nonneg (sq_nonneg D) h using 1
  ring

abbrev Prediction (d n : ℕ) := Fin d → Fin n → ℝ

def score (x : Prediction d n) (D L : Fin d → ℝ) (k : ℕ) (i : Fin n) :=
  ∑ a, cost (x a) (D a) (L a) k i

def best (n : ℕ) (D L : Fin d → ℝ) (K : ℕ) :=
  ∑ a, (optimum n (D a*K) + noise (D a) (L a) K)

def field (n : ℕ) (D : Fin d → ℝ) (K : ℕ) : Prediction d n :=
  fun a => center n (D a*K)

/-- Bound the cost of the proposed predictor for every compatible count. -/
theorem feasible (hn : 2 ≤ n) (D L : Fin d → ℝ) {k K : ℕ} (hk : k ≤ K) (i : Fin n) :
    score (field n D K) D L k i ≤ best n D L K :=
  Finset.sum_le_sum fun a _ => upper_cost hn (D a) (L a) hk i

/-- A bound on maximum-count histories already forces a penalty for
every coordinate that differs from the field, with no cancellation. -/
theorem penalty (hn : 2 ≤ n) (x : Prediction d n) (D L : Fin d → ℝ) (K : ℕ) (B : ℝ)
    (h : ∀ i, score x D L K i ≤ B) :
    best n D L K + (∑ a, deviation (x a) (D a*K)) ≤ B := by
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr (by omega)
  have hh := Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)
  unfold score at hh
  rw [Finset.sum_comm] at hh
  simp only [split_cost, Finset.sum_add_distrib, sum_identity hn, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Finset.mul_sum] at hh
  apply (mul_le_mul_iff_right₀ hn').mp
  unfold best
  rw [Finset.sum_add_distrib]
  linarith

/-- Simultaneous worst-case optimality and uniqueness. The feasible counts
can be any decidable or undecidable set, provided a maximum is attained. -/
theorem forced (hn : 2 ≤ n) (C : ℕ → Prop) {K : ℕ} (hK : C K)
    (hmax : ∀ k, C k → k ≤ K) (x : Prediction d n) (D L : Fin d → ℝ) :
    (∀ k, C k → ∀ i, score x D L k i ≤ best n D L K) ↔ x = field n D K := by
  constructor
  · intro h
    have hp := penalty hn x D L K _ (h K hK)
    have hδ : (∑ a, deviation (x a) (D a*K)) ≤ 0 := by linarith
    have nonneg (a : Fin d) (_ : a ∈ Finset.univ) : 0 ≤ deviation (x a) (D a*K) :=
      Finset.sum_nonneg fun _ _ => sq_nonneg _
    funext a j
    have ha := (Finset.single_le_sum nonneg (Finset.mem_univ a)).trans hδ
    have hj : (x a j - center n (D a*K) j)^2 ≤ deviation (x a) (D a*K) :=
      Finset.single_le_sum (fun t _ => sq_nonneg (x a t - center n (D a*K) t)) (Finset.mem_univ j)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp (le_antisymm (hj.trans ha) (sq_nonneg _)))
  · rintro rfl k hk i
    exact feasible hn D L (hmax k hk) i

#print axioms split_cost
#print axioms noise_mono
#print axioms upper_cost
#print axioms feasible
#print axioms penalty
#print axioms forced

end GravityProjection
