import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic
/-! # A link turns what is at its two ends. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 258)
Ways and links are of square length 2, as in the whole numbers of step 218, in any number of directions. A link w joins the places p and p + w. `turn w a` is a - (a.w) w, the register's turn (F18) for a that is other to w.
1. `turn_turn`, `along`, `length_kept`: it is its own way back, changes over the part along the link, and keeps the length. 2. `sum_kept_iff`: if all at both ends are turned, the sum of the ways over the two places stays just when the parts along the link add up to nothing. After the turn they still do (`along`), so the act is its own way back. 3. `turning_kept`: then the turning about any point stays too. (For each thing the area that its place and its way span, added up.)
4. `only_the_turn`: forced, in the plane, one thing at each end: if sum, turning and each length stay, then nothing happens or both are turned by the link, and were in balance. 5. `pair_holds`: two things whose ways are 60 degrees apart, side by side along b - a, change ways by that link, meet at one place, and stand side by side again. 6. `never_gathers`: a law that can be undone leaves the mean over all states of any count as it was. -/
open Finset
open scoped RealInnerProductSpace
namespace LinkTurns
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- the turn of a by w, in the whole numbers of step 218 -/
def turn (w a : E) : E := a - ⟪a, w⟫ • w
theorem turn_turn {w : E} (hw : ‖w‖ ^ 2 = 2) (a : E) : turn w (turn w a) = a := by
  have h : ⟪w, w⟫ = 2 := by rw [real_inner_self_eq_norm_sq, hw]
  unfold turn; rw [inner_sub_left, inner_smul_left, h]; simp only [RCLike.conj_to_real]; module
theorem along {w : E} (hw : ‖w‖ ^ 2 = 2) (a : E) : ⟪turn w a, w⟫ = -⟪a, w⟫ := by
  have h : ⟪w, w⟫ = 2 := by rw [real_inner_self_eq_norm_sq, hw]
  unfold turn; rw [inner_sub_left, inner_smul_left, h]; simp only [RCLike.conj_to_real]; ring
theorem length_kept {w : E} (hw : ‖w‖ ^ 2 = 2) (a : E) : ‖turn w a‖ ^ 2 = ‖a‖ ^ 2 := by
  unfold turn; rw [norm_sub_sq_real, norm_smul, mul_pow, hw, inner_smul_right, Real.norm_eq_abs, sq_abs]; ring
/-- a link w joins p and p + w. s, t: the things at its two ends. The sum of the ways over both ends stays just when the parts of the ways along the link add up to nothing -/
theorem sum_kept_iff {w : E} (hw : ‖w‖ ^ 2 = 2) {ι : Type*} (s t : Finset ι) (v : ι → E) :
    ∑ i ∈ s, turn w (v i) + ∑ i ∈ t, turn w (v i) = ∑ i ∈ s, v i + ∑ i ∈ t, v i ↔ ∑ i ∈ s, ⟪v i, w⟫ + ∑ i ∈ t, ⟪v i, w⟫ = 0 := by
  have w0 : w ≠ 0 := by rintro rfl; simp at hw
  simp only [turn, sum_sub_distrib, ← sum_smul]
  rw [show ∀ a b c d : E, a - b + (c - d) = a + c - (b + d) from fun a b c d => by abel, ← add_smul, sub_eq_self, smul_eq_zero]
  simp [w0]
/-- then the turning about any point stays too: X is any measure of area, x with itself is nothing -/
theorem turning_kept {w : E} {ι : Type*} (s t : Finset ι) (v : ι → E) (X : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (alt : ∀ x, X x x = 0) (p : E) (bal : ∑ i ∈ s, ⟪v i, w⟫ + ∑ i ∈ t, ⟪v i, w⟫ = 0) :
    ∑ i ∈ s, X p (turn w (v i)) + ∑ i ∈ t, X (p + w) (turn w (v i)) = ∑ i ∈ s, X p (v i) + ∑ i ∈ t, X (p + w) (v i) := by
  simp only [turn, map_sub, map_smul, map_add, LinearMap.add_apply, smul_eq_mul, sum_sub_distrib, sum_add_distrib, alt, mul_zero, add_zero, ← sum_mul]
  linear_combination (-(X p w)) * bal
/-- **Forced.** One thing at each end of a link w in the plane, ways a and b. Let the sum of the ways over the two stay, the turning about a point, and each its length. Then either nothing happens, or both are turned by the link, and then they were in balance -/
theorem only_the_turn (w a b a' b' p : ℝ × ℝ) (hw : w.1 ^ 2 + w.2 ^ 2 = 2) (s1 : a'.1 + b'.1 = a.1 + b.1) (s2 : a'.2 + b'.2 = a.2 + b.2)
    (turning : (p.1 * a'.2 - p.2 * a'.1) + ((p.1 + w.1) * b'.2 - (p.2 + w.2) * b'.1) = (p.1 * a.2 - p.2 * a.1) + ((p.1 + w.1) * b.2 - (p.2 + w.2) * b.1))
    (la : a'.1 ^ 2 + a'.2 ^ 2 = a.1 ^ 2 + a.2 ^ 2) (lb : b'.1 ^ 2 + b'.2 ^ 2 = b.1 ^ 2 + b.2 ^ 2) :
    (a' = a ∧ b' = b) ∨ ((a.1 * w.1 + a.2 * w.2) + (b.1 * w.1 + b.2 * w.2) = 0 ∧ a' = (a.1 - (a.1 * w.1 + a.2 * w.2) * w.1, a.2 - (a.1 * w.1 + a.2 * w.2) * w.2) ∧ b' = (b.1 - (b.1 * w.1 + b.2 * w.2) * w.1, b.2 - (b.1 * w.1 + b.2 * w.2) * w.2)) := by
  obtain ⟨w1, w2⟩ := w; obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b; obtain ⟨c1, c2⟩ := a'; obtain ⟨d1, d2⟩ := b'; obtain ⟨p1, p2⟩ := p
  simp only [Prod.mk.injEq] at *
  set c := ((c1 - a1) * w1 + (c2 - a2) * w2) / 2 with hc
  have par : w1 * (c2 - a2) - w2 * (c1 - a1) = 0 := by linear_combination -turning + (p1 + w1) * s2 - (p2 + w2) * s1
  have e1 : c1 = a1 + c * w1 := by rw [hc]; linear_combination (-(c1 - a1) / 2) * hw - w2 / 2 * par
  have e2 : c2 = a2 + c * w2 := by rw [hc]; linear_combination (-(c2 - a2) / 2) * hw + w1 / 2 * par
  have f1 : d1 = b1 - c * w1 := by linear_combination s1 - e1
  have f2 : d2 = b2 - c * w2 := by linear_combination s2 - e2
  have ka : c * (c + (a1 * w1 + a2 * w2)) = 0 := by rw [e1, e2] at la; linear_combination la / 2 - c ^ 2 / 2 * hw
  have kb : c * (c - (b1 * w1 + b2 * w2)) = 0 := by rw [f1, f2] at lb; linear_combination lb / 2 - c ^ 2 / 2 * hw
  rcases eq_or_ne c 0 with z | z
  · left; rw [e1, e2, f1, f2, z]; simp
  · right
    have ha : c + (a1 * w1 + a2 * w2) = 0 := (mul_eq_zero.1 ka).resolve_left z
    have hb : c - (b1 * w1 + b2 * w2) = 0 := (mul_eq_zero.1 kb).resolve_left z
    refine ⟨by linarith, ⟨?_, ?_⟩, ?_, ?_⟩
    · rw [e1]; linear_combination w1 * ha
    · rw [e2]; linear_combination w2 * ha
    · rw [f1]; linear_combination -w1 * hb
    · rw [f2]; linear_combination -w2 * hb
/-- **A pair that holds.** a at p and b at p + w, with w = b - a. The link w turns a into b and b into a. Both go to p + b. From there they go on, and are again a at a place q and b at q + w -/
theorem pair_holds (a b p : E) (la : ‖a‖ ^ 2 = 2) (lb : ‖b‖ ^ 2 = 2) (ab : ⟪a, b⟫ = 1) :
    ‖b - a‖ ^ 2 = 2 ∧ turn (b - a) a = b ∧ turn (b - a) b = a ∧ p + b = p + (b - a) + a ∧ p + b + b = p + b + a + (b - a) := by
  have aa : ⟪a, a⟫ = 2 := by rw [real_inner_self_eq_norm_sq, la]
  have bb : ⟪b, b⟫ = 2 := by rw [real_inner_self_eq_norm_sq, lb]
  have ba : ⟪b, a⟫ = 1 := by rw [real_inner_comm, ab]
  refine ⟨by rw [norm_sub_sq_real, la, lb, ba]; norm_num, ?_, ?_, by abel, by abel⟩
  · unfold turn; rw [inner_sub_right, ab, aa]; module
  · unfold turn; rw [inner_sub_right, bb, ba]; module
/-- **A law that can be run back never gathers.** All states of a crowd alike likely: then whatever is counted, bodies for one, is as often there after a beat as before -/
theorem never_gathers {S : Type*} [Fintype S] (law : S ≃ S) (count : S → ℝ) : ∑ s, count (law s) = ∑ s, count s := Equiv.sum_comp law count
end LinkTurns
#print axioms LinkTurns.turn_turn
#print axioms LinkTurns.sum_kept_iff
#print axioms LinkTurns.turning_kept
#print axioms LinkTurns.only_the_turn
#print axioms LinkTurns.pair_holds
#print axioms LinkTurns.never_gathers
