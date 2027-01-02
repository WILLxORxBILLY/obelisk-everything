import StarBlock
import Budget
open Finset Filter Topology
noncomputable section
namespace Cube

def baseCost (t : ℝ) := benchmark/2 + (1+t)*Real.exp (t^2-1)/(2*benchmark)
def cost (n K L : ℕ) (t : ℝ) :=
  baseCost t + (2/t^2)*((L:ℝ)^3/root n) +
    Real.sqrt (48*((K:ℝ)/(L*(root n)^2)+1/(root n)^2))

theorem obstruction {B : Type} [Fintype B] [DecidableEq B]
    (n K L : ℕ) (u : Ket (Dim n)) (hu : ‖u‖ = 1) (f : X (Dim n) → B)
    (cap : budget f K) (fac : factors u f)
    (t : ℝ) (ht : 0 < t) (hl : 0 < L) :
    root n * payoff (edges (Dim n)) u ≤ cost n K L t := by
  let R := root n
  let M := (Fintype.card (X (Dim n)):ℝ)
  have hm : 0 < M := by unfold M; positivity
  have hr : 0 < R := by unfold R root; positivity
  have hb : 0 < benchmark := by unfold benchmark; positivity
  have rr : (Fintype.card (Dim n):ℝ) = R^2 := (Real.sq_sqrt (by positivity)).symm
  let η := t / (L:ℝ)
  have hp : 0 < η := by unfold η; positivity
  have hL : (1:ℝ) ≤ L := by exact_mod_cast hl
  have he : η ≤ t := div_le_self ht.le hL
  let bad := discarded f (biases u f) (η^2) L
  let a := baseCost t + (2/t^2)*((L:ℝ)^3/R)
  let v := 48*((K:ℝ)/(L*R^2)+1/R^2)
  have sub (y) : bad y ⊆ hood y := filter_subset _ _
  have one (y : X (Dim n)) : (∑ x ∈ hood y, corr u (false,x) (true,y)) ≤
      R * a + ∑ x ∈ bad y, corr u (false,x) (true,y) := by
    rw [← sum_sdiff (sub y)]
    apply add_le_add_left
    refine (starBlock u hu f fac η (benchmark/R) hp (by positivity) L y).trans ?_
    rw [rr,show η*(L:ℝ) = t from div_mul_cancel₀ _ (by positivity)]
    have e := Real.exp_le_exp.mpr (show η^2-1 ≤ t^2-1 by linarith [pow_le_pow_left₀ hp.le he 2])
    apply le_trans (add_le_add_left (add_le_add_right
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left e
        (show 0 ≤ 1+t by positivity)) (show 0 ≤ 2*(benchmark/R) by positivity)) _) _)
    unfold a baseCost η
    exact le_of_eq (by field_simp)
  have ub := sum_le_sum (s := univ) fun y _ => one y
  rw [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul] at ub
  have p : (∑ y, ∑ x ∈ bad y, corr u (false,x) (true,y)) ≤ M*R*Real.sqrt v := by
    have z : loss bad ≤ (2*(K:ℝ)+2*L)*M/L := by
      rw [le_div_iff₀ (by positivity),mul_comm]
      exact budgetBound _ _ _ _ _ cap
    have w := (exceptionBound u hu bad sub).trans
      (mul_le_mul_of_nonneg_right z (by positivity))
    have hv : 0 ≤ v := by unfold v; positivity
    apply (sq_le_sq₀ (by unfold corr; positivity) (by positivity)).mp
    refine w.trans (le_of_eq ?_)
    rw [mul_pow,Real.sq_sqrt hv]
    change (2*(K:ℝ)+2*L)*M/L*(24*M) = _
    unfold v
    field_simp
    ring
  rw [payoffEdges,profileByStar,← mul_div_assoc,div_le_iff₀ (by positivity),rr]
  apply le_trans (mul_le_mul_of_nonneg_left (ub.trans (add_le_add_right p _)) hr.le)
  change R * (M*(R*a)+M*R*Real.sqrt v) ≤ (a+Real.sqrt v)*(M*R^2)
  exact le_of_eq (by ring)
