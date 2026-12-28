import Bridge

/-!
A prior is a test on the archived game, not a premise of its minimax theorem.
The two possible early counts are 0 and K. A location receives all the glides.
Flat histories may be aggregated arbitrarily by address since all have zero signal.
-/
set_option autoImplicit false
noncomputable section
namespace PacketPrior
open GravityRadius GravityProjection GravityBridge
variable {n : ℕ}

structure Law (n : ℕ) where
  curved : Fin n → ℝ
  flat : Fin n → ℝ
  hc : ∀ i, 0 ≤ curved i
  hf : ∀ i, 0 ≤ flat i
  total : ∑ i, (curved i + flat i) = 1

def risk (p : Law n) (K : ℕ) (x : Prediction 3 n) : ℝ :=
  ∑ i, (p.curved i * score x D L K i + p.flat i * score x D L 0 i)

def response (p : Law n) (K : ℕ) : Prediction 3 n :=
  fun a i => (D a * K) * p.curved i

def LeastFavourable (p : Law n) (K : ℕ) : Prop :=
  ∀ x, best n D L K ≤ risk p K x

private theorem scalar_gap (p : Law n) (K : ℕ) (u v : ℝ) (x : Fin n → ℝ) :
    let y := fun i => (u * K) * p.curved i
    (∑ i, (p.curved i * cost x u v K i + p.flat i * cost x u v 0 i)) -
      (∑ i, (p.curved i * cost y u v K i + p.flat i * cost y u v 0 i)) =
    ∑ i, (x i - y i)^2 := by
  intro y
  have e (i : Fin n) :
      (p.curved i * cost x u v K i + p.flat i * cost x u v 0 i) -
      (p.curved i * cost y u v K i + p.flat i * cost y u v 0 i) =
      (p.curved i + p.flat i) * ((∑ j, x j ^ 2) - (∑ j, y j ^ 2)) +
        ((x i - y i)^2 - (x i ^ 2 - y i ^ 2)) := by
    simp only [split_cost, expand_loss, Nat.cast_zero, y]
    ring
  rw [← Finset.sum_sub_distrib]
  simp only [e, Finset.sum_add_distrib, ← Finset.sum_mul, Finset.sum_sub_distrib, p.total]
  ring

/-- Unique Bayes rule and exact excess risk. -/
theorem gap (p : Law n) (K : ℕ) (x : Prediction 3 n) :
    risk p K x - risk p K (response p K) =
      ∑ a, ∑ i, (x a i - response p K a i)^2 := by
  have swap (z : Prediction 3 n) :
      risk p K z = ∑ a, ∑ i, (p.curved i * cost (z a) (D a) (L a) K i +
                              p.flat i * cost (z a) (D a) (L a) 0 i) := by
    unfold risk score
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    rw [Finset.sum_comm]
  rw [swap, swap, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun a _ => scalar_gap p K (D a) (L a) (x a)

/-- Upper bound at the archived robust predictor, for every prior. -/
theorem uniform_bound (hn : 2 ≤ n) (p : Law n) (K : ℕ) :
    risk p K (field n D K) ≤ best n D L K := by
  calc
    _ ≤ ∑ i, (p.curved i + p.flat i) * best n D L K := by
      apply Finset.sum_le_sum
      intro i _
      rw [add_mul]
      exact add_le_add (mul_le_mul_of_nonneg_left (feasible hn D L le_rfl i) (p.hc i))
        (mul_le_mul_of_nonneg_left (feasible hn D L (Nat.zero_le K) i) (p.hf i))
    _ = _ := by rw [← Finset.sum_mul, p.total, one_mul]

theorem least_iff (hn : 2 ≤ n) (p : Law n) {K : ℕ} (hK : 0 < K) :
    LeastFavourable p K ↔ (∀ i, p.curved i = 1 / (n : ℝ)) ∧ (∀ i, p.flat i = 0) := by
  have pos : (0 : ℝ) < n := Nat.cast_pos.mpr (by omega)
  constructor
  · intro h
    have hgap := gap p K (field n D K)
    have bound : (∑ a, ∑ i, (field n D K a i - response p K a i)^2) ≤ 0 := by
      rw [← hgap, sub_nonpos]
      exact (uniform_bound hn p K).trans (h (response p K))
    have eq (i : Fin n) : p.curved i = 1 / (n : ℝ) := by
      have nonneg (a : Fin 3) (j : Fin n) : 0 ≤ (field n D K a j - response p K a j)^2 :=
        sq_nonneg _
      have h0 := (Finset.single_le_sum (fun a _ => Finset.sum_nonneg
        (fun j _ => nonneg a j)) (Finset.mem_univ (0 : Fin 3))).trans bound
      have hi := (Finset.single_le_sum (fun j _ => nonneg 0 j) (Finset.mem_univ i)).trans h0
      have hh := sub_eq_zero.mp (sq_eq_zero_iff.mp (le_antisymm hi (nonneg 0 i)))
      simp [field, center, response, D] at hh
      apply mul_left_cancel₀ (show (K : ℝ) ≠ 0 by exact_mod_cast hK.ne')
      rw [← hh, mul_one_div]
    refine ⟨eq, fun i => ?_⟩
    have total := p.total
    simp only [eq, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one_div, div_self pos.ne'] at total
    have hi := Finset.single_le_sum (fun j _ => p.hf j) (Finset.mem_univ i)
    exact le_antisymm (by linarith) (p.hf i)
  · rintro ⟨hc,hf⟩ x
    have penalty' : 0 ≤ ∑ a, deviation (x a) (D a*K) :=
      Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _
    simp only [risk, hc, hf, zero_mul, add_zero, ← Finset.mul_sum, score]
    rw [Finset.sum_comm]
    simp only [split_cost, Finset.sum_add_distrib, sum_identity hn, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Finset.mul_sum]
    unfold best
    rw [Finset.sum_add_distrib]
    field_simp
    simp only [mul_comm (K : ℝ)]
    linarith

theorem exists_least (hn : 2 ≤ n) {K : ℕ} (hK : 0 < K) :
    ∃ p : Law n, LeastFavourable p K := by
  have pos : (0 : ℝ) < n := Nat.cast_pos.mpr (by omega)
  let p : Law n := {
    curved := fun _ => 1 / (n : ℝ)
    flat := fun _ => 0
    hc := fun _ => one_div_nonneg.mpr pos.le
    hf := fun _ => le_rfl
    total := by simp [nsmul_eq_mul, mul_inv_cancel₀ pos.ne'] }
  exact ⟨p, (least_iff hn p hK).mpr ⟨fun _ => rfl, fun _ => rfl⟩⟩

theorem packet_excludes (q : ℕ) (hq : 0 < q) (p : Law (6*q))
    (target : ∑ i, p.curved i = 4 / 147) :
    ¬LeastFavourable p (4*q) := by
  intro h
  obtain ⟨_, flat⟩ := (least_iff (by omega) p (show 0 < 4*q by omega)).mp h
  have total := p.total
  simp only [flat, add_zero, target] at total
  norm_num at total

#print axioms gap
#print axioms uniform_bound
#print axioms least_iff
#print axioms exists_least
#print axioms packet_excludes
end PacketPrior
