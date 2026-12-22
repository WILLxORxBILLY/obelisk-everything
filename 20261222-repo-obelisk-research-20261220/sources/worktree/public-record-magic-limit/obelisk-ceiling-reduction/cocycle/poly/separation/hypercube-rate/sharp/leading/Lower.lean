import Optimal
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
open Finset Filter Topology
open scoped InnerProductSpace
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

theorem edgeSpin (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) (h : s^2+t^2 = 1) :
    ∃ v : Spin, ip v v = 1 ∧ ‖ip v (xx v)‖ = s ∧ ‖ip (zz v) (xx v)‖ = t := by
  let d := Real.sqrt 2
  have hd : 0 < d := by unfold d; positivity
  have dd : d^2 = 2 := Real.sq_sqrt (by norm_num)
  let v : Spin := fun b => if b then ⟨s/d,t/d⟩ else ⟨1/d,0⟩
  have a : ip v v = 1 := by
    apply Complex.ext <;> simp [ip,v] <;> field_simp <;> nlinarith
  have b : ip v (xx v) = (s:ℂ) := by
    apply Complex.ext <;> simp [ip,v,xx] <;> field_simp <;> nlinarith [congrArg (fun r : ℝ => s*r) dd]
  have e : ip (zz v) (xx v) = (t:ℂ)*Complex.I := by
    apply Complex.ext <;> simp [ip,v,zz,signZ,xx] <;> field_simp <;> nlinarith [congrArg (fun r : ℝ => t*r) dd]
  exact ⟨v,a,by simp [b,abs_of_nonneg hs],by simp [e,abs_of_nonneg ht]⟩

lemma edgeFactor (v : Spin) (hv : ip v v = 1) (x y : X D) (h : inc x y) :
    corr (tens (fun _ => v)) (false,x) (true,y) =
      ‖ip (zz v) (xx v)‖ * ‖ip v (xx v)‖ ^ (Fintype.card D - 1) := by
  unfold corr
  rw [actL,actR,tensorDot,norm_prod]
  have mem := (near x y).mpr h
  rw [← mul_prod_erase _ _ (mem_univ x)]
  simp only [ite_eq_left mem,ite_true]
  congr 1
  have e : (univ.erase x ∩ hood y) = (hood y).erase x := by ext i; simp
  have z : (∏ i ∈ univ.erase x, if i ∈ hood y then ‖ip v (xx v)‖ else 1) =
      ‖ip v (xx v)‖ ^ (Fintype.card D - 1) := by
    rw [← prod_filter,filter_mem_eq_inter,e,prod_const,card_erase_of_mem mem,deg]
  refine Eq.trans ?_ z
  refine prod_congr rfl fun i hi => ?_
  by_cases b : i ∈ hood y <;> simp [b,Ne.symm (mem_erase.mp hi).1,hv]

lemma edgeTrial [Nonempty D] (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) (h : s^2+t^2 = 1) :
    t*s^(Fintype.card D-1) ≤ g (edges D) := by
  obtain ⟨v,hv,a,b⟩ := edgeSpin s t hs ht h
  refine le_trans ?_ (valueBound (edges D) _ (unitTensor v hv))
  rw [payoffEdges]
  have p (k : D) : profile (tens (fun _ => v)) k =
      (Fintype.card (X D):ℝ) * (t*s^(Fintype.card D-1)) := by
    have e (x : X D) := edgeFactor v hv x (flip x k) ⟨k,rfl⟩
    simp [profile,e,a,b]
  simp only [p,sum_const,card_univ,nsmul_eq_mul]
  exact le_of_eq (by field_simp)

def productValue (n : ℕ) :=
  Real.sqrt (1 - 1 / ((n:ℝ)+1)) ^ n

theorem lowerEdge (n : ℕ) : productValue n ≤ root n * uniform n := by
  let r := (n:ℝ)+1
  have h : 0 < r := by unfold r; positivity
  have z : 0 ≤ 1-1/r := sub_nonneg.mpr ((div_le_iff₀ h).mpr (by unfold r; linarith))
  have e : (Real.sqrt (1-1/r))^2 + (1/Real.sqrt r)^2 = 1 := by
    rw [Real.sq_sqrt z,div_pow,Real.sq_sqrt h.le]
    ring
  have a := edgeTrial (D := Dim n) _ _ (Real.sqrt_nonneg _) (by positivity) e
  simp only [Dim,Fintype.card_fin,Nat.add_sub_cancel] at a
  have t : root n = Real.sqrt r := by simp [root,r,Dim]
  rw [t,mul_comm,← div_le_iff₀ (by positivity)]
  simpa [productValue,uniform,Dim,div_eq_mul_inv,mul_comm] using a

theorem productLimit : Tendsto productValue atTop (𝓝 (Real.sqrt (Real.exp (-1)))) := by
  have a := (Real.tendsto_one_add_div_pow_exp 1).inv₀ (Real.exp_pos 1).ne'
  rw [← Real.exp_neg] at a
  refine (a.sqrt).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have p : (0:ℝ) < n := by exact_mod_cast hn
  have e : (1 + 1/(n:ℝ))⁻¹ = 1-1/((n:ℝ)+1) := by field_simp; ring
  simp only [productValue,← inv_pow,e]
  have z : 0 ≤ 1-1/((n:ℝ)+1) :=
    sub_nonneg.mpr ((div_le_iff₀ (by positivity)).mpr (by linarith))
  have k := Real.sqrt_sq (show 0 ≤ Real.sqrt (1-1/((n:ℝ)+1))^n by positivity)
  rw [← pow_mul,mul_comm n 2,pow_mul,Real.sq_sqrt z] at k
  exact k

theorem possibleConstant (c : ℝ)
    (hc : Tendsto (fun n => root n * optimum n) atTop (𝓝 c)) :
    Real.sqrt (Real.exp (-1)) ≤ c :=
  le_of_tendsto_of_tendsto productLimit ((sameLimit c).mp hc) (Eventually.of_forall lowerEdge)

#print axioms possibleConstant
#print axioms edgeSpin
#print axioms edgeFactor
#print axioms edgeTrial
#print axioms lowerEdge
#print axioms productLimit
end Cube
