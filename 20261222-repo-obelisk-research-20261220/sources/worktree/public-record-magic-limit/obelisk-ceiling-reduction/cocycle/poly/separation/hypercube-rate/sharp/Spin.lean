import Pauli
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
abbrev Spin := Bool → ℂ
def tens (f : X D → Spin) : Ket D :=
  WithLp.toLp 2 fun z => ∏ k, f k (z k)
def ip (v w : Spin) := ∑ b, w b * conj (v b)
def zz (v : Spin) : Spin := fun b => signZ b * v b
def xx (v : Spin) : Spin := fun b => v (!b)

lemma tensorDot (f g : X D → Spin) :
    ⟪tens f,tens g⟫_ℂ = ∏ k, ip (f k) (g k) := by
  rw [dot]
  unfold ip
  rw [Fintype.prod_sum (κ := fun _ : X D => Bool)
    (fun k b => g k b * conj (f k b))]
  simp [tens,prod_mul_distrib]

lemma unitTensor (v : Spin) (h : ip v v = 1) :
    ‖tens (D := D) (fun _ => v)‖ = 1 := by
  have e := tensorDot (D := D) (fun _ => v) (fun _ => v)
  rw [inner_self_eq_norm_sq_to_K] at e
  simp only [h,prod_const_one] at e
  have q : ‖tens (D := D) (fun _ => v)‖^2 = 1 := by
    have w := congrArg (fun z : ℂ => ‖z‖) e
    simpa [norm_pow,abs_of_nonneg] using w
  nlinarith [norm_nonneg (tens (D := D) (fun _ => v))]

lemma actL (v : Spin) (x : X D) : P (false,x) (tens (fun _ => v)) =
    tens (fun k => if x = k then zz v else v) := by
  ext z
  simp only [P,PiLp.toLp_apply,tens,Bool.false_eq_true,ite_false]
  have e (k : X D) :
      (if x = k then zz v else v) (z k) = (if x = k then signZ (z k) else 1) * v (z k) := by
    split <;> simp [zz]
  simp only [e,prod_mul_distrib,Fintype.prod_ite_eq]

lemma actR (v : Spin) (y : X D) : P (true,y) (tens (fun _ => v)) =
    tens (fun k => if k ∈ hood y then xx v else v) := by
  ext z
  simp only [P,PiLp.toLp_apply,tens,ite_true]
  apply prod_congr rfl
  intro k _
  by_cases h : k ∈ hood y <;> simp [xx,shift,h]

lemma lowerMix (x y : X D) (v : Spin) (s t : ℝ)
    (hs : 0 ≤ s) (hs1 : s ≤ 1) (ht : 0 ≤ t) (unit : ip v v = 1)
    (ha : ‖ip v (xx v)‖ = s) (hb : ‖ip (zz v) v‖ = t) (hc : ‖ip (zz v) (xx v)‖ = t) :
    t * s ^ Fintype.card D ≤ corr (tens (fun _ => v)) (false,x) (true,y) := by
  unfold corr
  rw [actL,actR,tensorDot,norm_prod]
  have a : (∏ k : X D, (if x = k then t else 1) * (if k ∈ hood y then s else 1)) =
      t * s ^ Fintype.card D := by
    rw [prod_mul_distrib,Fintype.prod_ite_eq x (fun _ => t),← prod_filter,
      filter_mem_eq_inter,univ_inter,prod_const,deg]
  rw [← a]
  refine prod_le_prod₀ (fun k _ => ?_) (fun k _ => ?_)
  · split_ifs <;> positivity
  · split_ifs <;> simp [unit,ha,hb,hc,mul_le_of_le_one_right ht hs1]

theorem spinor (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) (u : s^2 + 2*t^2 = 1) :
    ∃ v : Spin, ip v v = 1 ∧ ‖ip v (xx v)‖ = s ∧
      ‖ip (zz v) v‖ = t ∧ ‖ip (zz v) (xx v)‖ = t := by
  let d := Real.sqrt (2*(1+t))
  have hd : 0 < d := by unfold d; positivity
  have dd : d^2 = 2*(1+t) := Real.sq_sqrt (by positivity)
  let v : Spin := fun b => if b then ⟨s/d,t/d⟩ else ⟨(1+t)/d,0⟩
  have a : ip v v = 1 := by
    apply Complex.ext <;> simp [ip,v] <;> field_simp <;> nlinarith
  have b : ip v (xx v) = (s:ℂ) := by
    apply Complex.ext <;> simp [ip,v,xx] <;> field_simp <;> nlinarith
  have c : ip (zz v) v = (t:ℂ) := by
    apply Complex.ext <;> simp [ip,v,zz,signZ] <;> field_simp <;>
      nlinarith [congrArg (fun r : ℝ => t*r) dd]
  have e : ip (zz v) (xx v) = (t:ℂ)*Complex.I := by
    apply Complex.ext <;> simp [ip,v,zz,signZ,xx] <;> field_simp <;> nlinarith
  exact ⟨v,a,by simp [b,abs_of_nonneg hs],by simp [c,abs_of_nonneg ht],
    by simp [e,abs_of_nonneg ht]⟩

theorem axes : ∃ a b : Ket D, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧
    (∀ x y, corr a (false,x) (false,y) = 1) ∧
    (∀ x y, corr b (true,x) (true,y) = 1) := by
  let f : Spin := fun b => if b then 0 else 1
  let g : Spin := fun _ => (Real.sqrt 2 : ℂ) / 2
  have e : zz f = f := by funext b; cases b <;> simp [zz,f,signZ]
  have a := unitTensor (D := D) f (by simp [ip,f])
  have b := unitTensor (D := D) g (by
    have q : (Real.sqrt 2 : ℂ)^2 = 2 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
    simp [ip,g,map_ofNat]
    linear_combination q / 2)
  refine ⟨_,_,a,b,?_,?_⟩
  · intro x y
    simp [corr,actL,e,inner_self_eq_norm_sq_to_K,a]
  · intro x y
    have eq : xx g = g := rfl
    simp [corr,actR,eq,inner_self_eq_norm_sq_to_K,b]

theorem allMixed [Nonempty D] :
    ∃ c : Ket D, ‖c‖ = 1 ∧ ∀ x y, 1 / (4 * Real.sqrt (Fintype.card D)) ≤
       corr c (false,x) (true,y) := by
  let r := (Fintype.card D:ℝ)
  have hr : 1 ≤ r := by unfold r; exact_mod_cast (show 1 ≤ Fintype.card D from Fintype.card_pos)
  have hr0 : 0 < r := by linarith
  let s := Real.sqrt (1-1/(2*r))
  let t := 1 / (2*Real.sqrt r)
  have l : 1/(2*r) ≤ 1 := (div_le_iff₀ (by positivity)).mpr (by linarith)
  have hs : 0 ≤ s := Real.sqrt_nonneg _
  have ht : 0 ≤ t := by unfold t; positivity
  have ss : s^2 = 1-1/(2*r) := Real.sq_sqrt (by linarith)
  have u : s^2 + 2*t^2 = 1 := by
    unfold t
    rw [ss,div_pow,mul_pow,Real.sq_sqrt hr0.le]
    field_simp
    ring
  have hs1 : s ≤ 1 := by nlinarith [sq_nonneg t]
  obtain ⟨v,a,b,c,d⟩ := spinor s t hs ht u
  refine ⟨_,unitTensor v a,?_⟩
  intro x y
  refine le_trans ?_ (lowerMix x y v s t hs hs1 ht a b c d)
  have power : 1/2 ≤ s^Fintype.card D := by
    have h := one_add_mul_le_pow (show -2 ≤ -(1/(2*r)) by linarith) (Fintype.card D)
    rw [← sub_eq_add_neg,← ss,← pow_mul,mul_comm 2 (Fintype.card D), pow_mul] at h
    have e : r * -(1/(2*r)) = -1/2 := by field_simp
    change 1 + r * _ ≤ _ at h
    rw [e] at h
    nlinarith [show 0 ≤ s^Fintype.card D by positivity]
  calc
    _ = t * (1/2) := by change 1 / (4 * Real.sqrt r) = _; unfold t; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left power ht
end Cube
#print axioms Cube.tensorDot
#print axioms Cube.unitTensor
#print axioms Cube.actL
#print axioms Cube.actR
#print axioms Cube.lowerMix
#print axioms Cube.spinor
#print axioms Cube.axes
#print axioms Cube.allMixed
