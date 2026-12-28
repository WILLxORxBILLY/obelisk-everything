import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Once the fixed axis is chosen, a bisection squares a plane multiplier.
Positive retained contrast on successive halves picks a unique branch. -/
namespace Obelisk.Dynamics.Clock
noncomputable section

def angle : ℕ → ℝ
  | 0 => Real.pi / 2
  | n+1 => angle n / 2

theorem angle_eq (n : ℕ) : angle n = Real.pi / 2 ^ (n+1) := by
  induction n with
  | zero => simp [angle]
  | succ n ih => rw [angle,ih, pow_succ (2 : ℝ) (n+1), div_mul_eq_div_div]

theorem bounds (n : ℕ) : 0 < angle n ∧ angle n ≤ Real.pi / 2 := by
  induction n with
  | zero => simp only [angle]; constructor <;> linarith [Real.pi_pos]
  | succ n ih => rw [angle]; constructor <;> linarith

theorem positive (n : ℕ) : 0 < Real.cos (angle (n+1)) := by
  have h := bounds n
  rw [angle]
  apply Real.cos_pos_of_mem_Ioo
  constructor <;> linarith [Real.pi_pos]

def Halves (c s : ℕ → ℝ) : Prop :=
  c 0 = 0 ∧ s 0 = 1 ∧ ∀ n,
    c n = 2*(c (n+1))^2-1 ∧ s n = 2*s (n+1)*c (n+1)

theorem exists_clock : Halves (fun n => Real.cos (angle n)) (fun n => Real.sin (angle n)) := by
  refine ⟨Real.cos_pi_div_two, Real.sin_pi_div_two, ?_⟩
  intro n
  have a : 2 * angle (n+1) = angle n := by rw [angle]; ring
  exact ⟨by simpa only [a] using Real.cos_two_mul (angle (n+1)),
         by simpa only [a] using Real.sin_two_mul (angle (n+1))⟩

theorem unique_clock (c s : ℕ → ℝ) (h : Halves c s) (keep : ∀ n, 0 < c (n+1))
    (n : ℕ) : c n = Real.cos (angle n) ∧ s n = Real.sin (angle n) := by
  induction n with
  | zero => simp [angle,h.1,h.2.1]
  | succ n ih =>
    obtain ⟨hc,hs⟩ := h.2.2 n
    obtain ⟨hC,hS⟩ := exists_clock.2.2 n
    have eq : c (n+1) = Real.cos (angle (n+1)) := by
      have same : (c (n+1)-Real.cos (angle (n+1))) *
          (c (n+1)+Real.cos (angle (n+1))) = 0 := by linarith [ih.1]
      exact sub_eq_zero.mp ((mul_eq_zero.mp same).resolve_right
        (ne_of_gt (add_pos (keep n) (positive n))))
    refine ⟨eq, ?_⟩
    rw [eq] at hs
    apply mul_right_cancel₀ (ne_of_gt (positive n))
    linarith [ih.2]

end
end Obelisk.Dynamics.Clock
#print axioms Obelisk.Dynamics.Clock.angle_eq
#print axioms Obelisk.Dynamics.Clock.exists_clock
#print axioms Obelisk.Dynamics.Clock.positive
#print axioms Obelisk.Dynamics.Clock.unique_clock
