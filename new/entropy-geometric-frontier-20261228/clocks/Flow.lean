import Slots
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
set_option autoImplicit false

/-! Exposure, exit flux and a test valid on every stationary flow. -/
namespace ClockFlow
open Finset
noncomputable section
variable {I E V : Type*}

def norm [Fintype I] (w : I → ℝ) (i : I) := w i / ∑ j, w j

theorem ratio [Fintype I] [Nonempty I] {w : I → ℝ} (p : ∀ i, 0 < w i) (i j : I) :
    norm w i / norm w j = w i / w j := by
  have t : 0 < ∑ x, w x := sum_pos (fun x _ => p x) univ_nonempty
  unfold norm
  have u := p j
  field_simp

theorem constant [Fintype I] [Nonempty I] {w : I → ℝ} (p : ∀ i, 0 < w i) :
    (∀ i j, norm w i = norm w j) ↔ ∀ i j, w i = w j := by
  have t : 0 < ∑ x, w x := sum_pos (fun x _ => p x) univ_nonempty
  simp only [norm, div_left_inj₀ t.ne']

/-- Joint crossing of the cut into a held name. ν is the measured slot mass,
b the empty mass, u the entry probability and h the conditional exit hazard. -/
theorem cut {ν u h : I → ℝ} {b : ℝ} (pos : 0 < b) (hz : ∀ i, 0 < h i)
    (bal : ∀ i, ν i*h i = b*u i) :
    (∀ i j, ν i = ν j) ↔ ∀ i j, u i / h i = u j / h j := by
  have f (i : I) : ν i = b * (u i / h i) := by
    rw [← mul_div_assoc, ← bal, mul_div_cancel_right₀ _ (hz i).ne']
  simp only [f, mul_right_inj' pos.ne']

/-- One always-served name calibrates the common value. -/
theorem anchor {ν p s : I → ℝ} {b : ℝ} (pos : 0 < b) (hp : ∀ i, 0 < p i)
    (bal : ∀ i, ν i * (p i * s i) = b * p i) (a : I) (full : s a = 1) :
    (∀ i j, ν i = ν j) ↔ ∀ i, s i = 1 := by
  have f (i : I) : ν i * s i = b := by
    apply mul_right_cancel₀ (hp i).ne'
    rw [mul_assoc, mul_comm (s i), bal]
  have ha := f a
  rw [full, mul_one] at ha
  constructor
  · intro e i
    have y := f i
    rw [e i a,ha] at y
    exact mul_left_cancel₀ pos.ne' (y.trans (mul_one b).symm)
  · intro e i j
    have g (k : I) : ν k = b := by simpa [e] using f k
    exact (g i).trans (g j).symm

theorem no_hidden_loss [Fintype I] {w s : I → ℝ}
    (hw : ∀ i, 0 < w i) (hs : ∀ i, s i ≤ 1) (one : ∑ i, w i = 1)
    (eq : ∑ i, w i * s i = 1) (i : I) : s i = 1 := by
  have z : ∑ j, w j * (1-s j) = 0 := by
    simp only [mul_sub, mul_one, sum_sub_distrib, eq, one, sub_self]
  have h := (sum_eq_zero_iff_of_nonneg (fun j _ =>
    mul_nonneg (hw j).le (sub_nonneg.mpr (hs j)))).mp z i (mem_univ i)
  exact (sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (hw i).ne')).symm

/-- Every potential difference has zero pairing with stationary edge flow. -/
theorem potential [Fintype E] (tail head : E → V) (flow reward cost : E → ℝ)
    (bal : ∀ f : V → ℝ, ∑ e, flow e * f (head e) = ∑ e, flow e * f (tail e))
    (r : ℝ) (g : V → ℝ)
    (dec : ∀ e, reward e - r * cost e = g (head e) - g (tail e)) :
    ∑ e, flow e * reward e = r * ∑ e, flow e * cost e := by
  have u : ∑ e, flow e * (reward e - r * cost e) = 0 := by
    simp only [dec, mul_sub, sum_sub_distrib, bal, sub_self]
  simp only [mul_sub, sum_sub_distrib, mul_left_comm (flow _) r, ← mul_sum] at u
  exact sub_eq_zero.mp u

/-- Gate a transition by state-dependent acceptance h. The displayed
identity uses unnormalized mass, including neutral holds. -/
theorem slow [DecidableEq I] [Fintype I] (π h : I → ℝ) (P : I → I → ℝ)
    (pos : ∀ i, 0 < h i) (inv : ∀ j, ∑ i, π i * P i j = π j) (j : I) :
    ∑ i, (π i / h i) * ((if i = j then 1 - h i else 0) + h i * P i j) =
      π j / h j := by
  have e (i : I) : π i / h i * (h i * P i j) = π i * P i j := by
    rw [← mul_assoc,div_mul_cancel₀ _ (pos i).ne']
  simp only [mul_add,e,sum_add_distrib,inv,mul_ite,mul_zero,sum_ite_eq',
    mem_univ,ite_true]
  have t := pos j
  field_simp
  ring

#print axioms ratio
#print axioms constant
#print axioms cut
#print axioms anchor
#print axioms no_hidden_loss
#print axioms potential
#print axioms slow
end
end ClockFlow
