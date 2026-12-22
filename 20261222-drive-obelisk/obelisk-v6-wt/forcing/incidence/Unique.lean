import Cone

/-! The response at an interior intersection is well-defined. -/
namespace ExchangeIncidence
open Obelisk.ExteriorField
noncomputable section

set_option maxHeartbeats 3500000 in
/-- Repetition recovers the same projective port. The lift retains a sign. -/
theorem twice (a b p t : P) :
    let k := -(2 * bracket a b * bracket a p * bracket b p)^2
    J a b p (J a b p t) = ⟨k*t.u,k*t.v⟩ := by
  let k := -(2 * bracket a b * bracket a p * bracket b p)^2
  have e (d : P) : bracket (J a b p (J a b p t)) d = k * bracket t d := by
    rw [evaluate]
    have h1 : bracket a (J a b p t) = -bracket (J a b p t) a := by
      simp only [bracket]; ring
    have h2 : bracket b (J a b p t) = -bracket (J a b p t) b := by
      simp only [bracket]; ring
    rw [h1,h2,evaluate,evaluate]
    have pl : bracket a t * bracket b d - bracket a d * bracket b t = bracket a b * bracket t d := by
      simp only [bracket]; ring
    have za : bracket a a = 0 := by simp [bracket,mul_comm]
    have zb : bracket b b = 0 := by simp [bracket,mul_comm]
    have ba : bracket b a = -bracket a b := by simp only [bracket]; ring
    rw [za,zb,ba]
    dsimp only [k]
    linear_combination (-4 * bracket a b * bracket a p ^ 2 * bracket b p ^ 2) * pl
  change J a b p (J a b p t) = ⟨k*t.u,k*t.v⟩
  have hu := e ⟨0,1⟩
  have hv := e ⟨1,0⟩
  simp only [bracket,mul_zero,mul_one,sub_zero,zero_sub,mul_neg,neg_inj] at hu hv
  exact (Port.mk.injEq _ _ _ _).mpr ⟨hu,hv⟩

/-- The signed scaling is nonzero for a valid triple. -/
theorem strict_return {a b p : P} (h : Proper a b p) :
    ∃ k : ℝ, k < 0 ∧ ∀ t, J a b p (J a b p t) = ⟨k*t.u,k*t.v⟩ := by
  refine ⟨_, neg_neg_of_pos (sq_pos_of_ne_zero
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (show (2:ℝ) ≠ 0 by norm_num) h.1) h.2.1) h.2.2)), twice a b p⟩

private theorem ratio_free {x y u v m n : ℝ} (hx : x ≠ 0)
    (e : u*x + v*y = 0) (f : m*x + n*y = 0) : u*n = m*v := by
  apply mul_right_cancel₀ hx
  linear_combination n * e - v * f

/-- Two witnesses for the same meeting answer every test identically. -/
theorem independent {a b c d p q : P} (hac : Distinct a c) (had : Distinct a d)
    (hp : Distinct a p) (hq : Distinct a q)
    (ep : Match (J a b p c) d) (eq : Match (J a b q c) d)
    (t w : P) : Match (J a b p t) w ↔ Match (J a b q t) w := by
  unfold Match at ep eq ⊢
  rw [evaluate] at ep eq
  have r := ratio_free (mul_ne_zero hac had)
    ((mul_eq_zero.mp ep).resolve_left (by norm_num))
    ((mul_eq_zero.mp eq).resolve_left (by norm_num))
  have e : bracket a q ^ 2 * bracket (J a b p t) w =
      bracket a p ^ 2 * bracket (J a b q t) w := by
    rw [evaluate,evaluate]
    linear_combination (-2 * bracket a t * bracket a w) * r
  have left : bracket a q ^ 2 ≠ 0 := pow_ne_zero _ hq
  have right : bracket a p ^ 2 ≠ 0 := pow_ne_zero _ hp
  constructor
  · intro k
    rw [k, mul_zero] at e
    exact (mul_eq_zero.mp e.symm).resolve_left right
  · intro k
    rw [k, mul_zero] at e
    exact (mul_eq_zero.mp e).resolve_left left

end
end ExchangeIncidence
#print axioms ExchangeIncidence.independent
#print axioms ExchangeIncidence.strict_return

