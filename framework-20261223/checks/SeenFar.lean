import Mathlib.Analysis.Convex.Function
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # A charge seen from far is weaker, never stronger. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 578)
Things that can be in many states. A state v costs a v, and s times b v more if a charge (or light) of size s is there. What is found is the least cost g s.
1. `bends_down`   the least of straight lines bends down, whatever the things are.
2. `things_help`  so with s and -s together the things give something back, and never take: g s + g (-s) is at most 2 g 0.
3. `never_stronger`  light with a count of its own k and with what the things add, p, not below 0: the strength seen is 1 / (k + p), at most 1 / k. And with k = 0 it is 1 / p: then the things alone say how strong a charge is. -/
namespace SeenFar
variable {State : Type*}
def Least (a b : State → ℝ) (g : ℝ → ℝ) : Prop := ∀ s, (∃ v, g s = a v + s * b v) ∧ ∀ v, g s ≤ a v + s * b v
theorem bends_down {a b : State → ℝ} {g : ℝ → ℝ} (h : Least a b g) : ConcaveOn ℝ Set.univ g := by
  refine ⟨convex_univ, fun x _ y _ p q hp hq pq => ?_⟩
  obtain ⟨v, e⟩ := (h (p • x + q • y)).1
  have hx := mul_le_mul_of_nonneg_left ((h x).2 v) hp
  have hy := mul_le_mul_of_nonneg_left ((h y).2 v) hq
  simp only [smul_eq_mul] at e ⊢
  rw [e]
  calc p * g x + q * g y ≤ p * (a v + x * b v) + q * (a v + y * b v) := add_le_add hx hy
    _ = (p + q) * a v + (p * x + q * y) * b v := by ring
    _ = _ := by rw [pq, one_mul]
theorem things_help {a b : State → ℝ} {g : ℝ → ℝ} (h : Least a b g) (s : ℝ) : g s + g (-s) ≤ 2 * g 0 := by
  obtain ⟨v, e⟩ := (h 0).1
  have := (h s).2 v; have := (h (-s)).2 v
  rw [e]; linarith
theorem never_stronger {k p : ℝ} (hk : 0 < k) (hp : 0 ≤ p) : 1 / (k + p) ≤ 1 / k := one_div_le_one_div_of_le hk (by linarith)
end SeenFar
#print axioms SeenFar.bends_down
#print axioms SeenFar.things_help
#print axioms SeenFar.never_stronger
