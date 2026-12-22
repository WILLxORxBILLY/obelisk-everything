import Scan
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube.Both
variable {E I A : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
abbrev Op (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E] := Module.End ℂ E
def chain (T : I → Op E) {k : ℕ} (w : Fin k → I) := (List.ofFn (fun i => T (w i))).prod
lemma consChain (T : I → Op E) {k : ℕ} (w : Fin (k+1) → I) :
    chain T w = T (w 0) * chain T (fun i : Fin k => w i.succ) := by
  simp [chain,List.ofFn_succ]
lemma foldPower [Fintype I] (T : I → Op E) (k : ℕ) :
    (∑ i, T i)^k = ∑ w : Fin k → I, chain T w := by
  induction k with
  | zero => simp [chain]
  | succ k ih =>
    let e := Fin.consEquiv (fun _ : Fin (k+1) => I)
    rw [pow_succ',ih,← Equiv.sum_comp e,Fintype.sum_prod_type,sum_mul]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun w _ => by rw [consChain]; rfl

lemma second (H : Op E) (h : H.IsSymmetric) (k : ℕ) (v : E) :
    ‖(H^k) v‖^2 = ‖⟪v,(H^(2*k)) v⟫_ℂ‖ := by
  rw [two_mul,pow_add,mul_apply_eq_comp,← h.pow k,inner_self_eq_norm_sq_to_K]
  simp [norm_pow]

lemma dyadic (H : Op E) (h : H.IsSymmetric) (p : ℕ) (v : E) (hv : ‖v‖ = 1) :
    ‖⟪v,H v⟫_ℂ‖^(2^p) ≤ ‖(H^(2^p)) v‖ := by
  induction p with
  | zero => simpa [hv] using norm_inner_le_norm (𝕜 := ℂ) v (H v)
  | succ p ih =>
    rw [pow_succ,pow_mul]
    refine (pow_le_pow_left₀ (by positivity) ih 2).trans ?_
    rw [second H h,mul_comm (2^p) 2]
    simpa [hv] using norm_inner_le_norm (𝕜 := ℂ) v ((H^(2*2^p)) v)

variable [Fintype I] [DecidableEq I]
def certificate (T : I → Op E) (v : E) (N : I → Finset I) (μ : I → ℝ) : Prop :=
  (∀ i, 0 ≤ μ i) ∧ ∀ (k : ℕ) (w : Fin k → I),
    ‖⟪v,chain T w v⟫_ℂ‖ ≤ weight N μ w

lemma concentration (T : I → Op E) (h : (∑ i, T i).IsSymmetric) (v : E)
    (N : I → Finset I) (μ : I → ℝ) (c : certificate T v N μ)
    (k d : ℕ) (cap : ∀ i, (N i).card ≤ d) (t : ℝ) (ht : 0 < t) :
    ‖((∑ i, T i)^k) v‖ ≤ charge μ t (2*k) d ^ k := by
  have a : 0 ≤ ∑ i, μ i := sum_nonneg fun i _ => c.1 i
  have z : 0 ≤ charge μ t (2*k) d := by unfold charge; positivity
  apply (sq_le_sq₀ (norm_nonneg _) (pow_nonneg z _)).mp
  rw [second _ h,foldPower,LinearMap.sum_apply,inner_sum,← pow_mul,mul_comm k 2]
  exact (norm_sum_le _ _).trans ((sum_le_sum (fun w _ => c.2 _ w)).trans
    (wordBound N μ t d _ cap c.1 ht))

lemma coherent [Fintype A] (H : Op E) (h : H.IsSymmetric)
    (v : E) (hv : ‖v‖ = 1) (u : A → E) (b : A → ℂ) (mix : v = ∑ a, b a • u a)
    (p : ℕ) (C : ℝ) (bound : ∀ a, ‖(H^(2^p)) (u a)‖ ≤ C^(2^p)) :
    ‖⟪v,H v⟫_ℂ‖^(2^p) ≤ (∑ a, ‖b a‖) * C^(2^p) := by
  refine (dyadic _ h p _ hv).trans ?_
  rw [mix,map_sum,sum_mul]
  refine (norm_sum_le _ _).trans (sum_le_sum fun a _ => ?_)
  rw [map_smul,norm_smul]
  exact mul_le_mul_of_nonneg_left (bound a) (norm_nonneg _)
end Cube.Both
