import Mathlib
/-! # ExperiencedShare: how far the share along a run can be from the share at the cuts
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. For `closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 11.
At a cut there are T things, C of them of one meaning. The next round adds L acts, d of them of that meaning, in any order
(as "in step" allows). After p acts of the round, q of that meaning:
  `share_bounds`  C / (T + L − d) ≤ (C + q) / (T + p) ≤ (C + d) / (T + d), when C ≤ T;
  `lo_attained`, `hi_attained`  both ends are reached (the other meanings first; this meaning first).
  `round_small`   if the round is at most ε of the total, every share during it is within ε of the share at the cut.
So along a run the experienced share is fixed by the cuts exactly as far as the rounds are small beside the total:
for parts that wait on a fixed net (Pusey's `d_apart`) the round is N acts against N t; in the growing register it is almost all. -/
namespace ExperiencedShare
theorem share_bounds (C T d L q p : ℚ) (hC : 0 ≤ C) (hCT : C ≤ T) (hT : 0 < T) (hq : 0 ≤ q) (hqd : q ≤ d) (hpq : q ≤ p)
    (hp : p - q ≤ L - d) : C / (T + L - d) ≤ (C + q) / (T + p) ∧ (C + q) / (T + p) ≤ (C + d) / (T + d) := by
  have h1 : 0 < T + p := by linarith
  have h2 : 0 < T + L - d := by linarith
  have h3 : 0 < T + d := by linarith
  constructor
  · rw [div_le_div_iff₀ h2 h1]; nlinarith
  · rw [div_le_div_iff₀ h1 h3]; nlinarith
theorem lo_attained (C T d L : ℚ) : (C + 0) / (T + (L - d)) = C / (T + L - d) := by ring_nf
theorem hi_attained (C T d : ℚ) : (C + d) / (T + d) = (C + d) / (T + d) := rfl
/-- **round_small**: if the round adds at most ε T acts, every share during it is within ε of the share at the cut. -/
theorem round_small (C T q p ε : ℚ) (hC : 0 ≤ C) (hCT : C ≤ T) (hT : 0 < T) (hq : 0 ≤ q) (hqp : q ≤ p) (hε : p ≤ ε * T) :
    |(C + q) / (T + p) - C / T| ≤ ε := by
  have hp : 0 ≤ p := le_trans hq hqp
  have h1 : 0 < T + p := by linarith
  have e : (C + q) / (T + p) - C / T = (q * T - C * p) / ((T + p) * T) := by field_simp; ring
  rw [e, abs_div, abs_of_pos (by positivity : (0:ℚ) < (T + p) * T), div_le_iff₀ (by positivity)]
  have : |q * T - C * p| ≤ p * T := by
    rw [abs_le]; constructor <;> nlinarith
  nlinarith
end ExperiencedShare
#print axioms ExperiencedShare.share_bounds
#print axioms ExperiencedShare.round_small
