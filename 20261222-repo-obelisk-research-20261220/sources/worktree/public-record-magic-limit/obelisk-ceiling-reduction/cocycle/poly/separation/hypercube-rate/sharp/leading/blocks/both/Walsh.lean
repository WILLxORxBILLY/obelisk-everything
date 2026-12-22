import Extent
open Finset
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

lemma evenCross (x y : X D) (ne : x ≠ y) : Even (hood x ∩ hood y).card := by
  by_cases h : (hood x ∩ hood y).Nonempty
  · obtain ⟨z,hz⟩ := h
    obtain ⟨a,b⟩ := mem_inter.mp hz
    obtain ⟨i,_,rfl⟩ := mem_image.mp a
    obtain ⟨j,_,rfl⟩ := mem_image.mp (revH b)
    have d : i ≠ j := by rintro rfl; simp at ne
    have s : {flip x i,flip x j} ⊆ hood x ∩ hood (flip (flip x i) j) := by
      have e : flip x j ∈ hood (flip (flip x i) j) := by
        rw [swap x i j]
        exact revH (mem_image.mpr ⟨i,mem_univ _,rfl⟩)
      exact insert_subset hz (singleton_subset_iff.mpr (mem_inter.mpr
        ⟨mem_image.mpr ⟨_,mem_univ _,rfl⟩,e⟩))
    have l := card_le_card s
    rw [card_pair (fun h => d (inj x h))] at l
    rw [le_antisymm (hoodOverlap _ _ ne) l]
    exact even_two
  · simp [not_nonempty_iff_eq_empty.mp h]

def bit (z : Bits D) (x : X D) := ∏ y ∈ hood x, signZ (z y)
def kernel (z w : Bits D) := ∏ x, if z x then bit w x else 1

lemma toggle (odd : Odd (Fintype.card D)) (y x : X D) (z : Bits D) :
    bit (shift y z) x = (if x = y then -1 else 1) * bit z x := by
  have e (i) : signZ (shift y z i) =
      (if i ∈ hood y then (-1:ℂ) else 1) * signZ (z i) := by
    by_cases h : i ∈ hood y <;> simp [shift,h,phaseBool]
  simp only [bit,e,prod_mul_distrib,← prod_filter,filter_mem_eq_inter,prod_const]
  by_cases a : x = y
  · subst x; simp [deg,odd.neg_one_pow]
  · rw [(evenCross _ _ a).neg_one_pow,ite_eq_right a]

lemma kernelShift (odd : Odd (Fintype.card D)) (z w : Bits D) (y : X D) :
    kernel z (shift y w) = signZ (z y) * kernel z w := by
  have p (x : X D) : (if z x then bit (shift y w) x else 1) =
      (if x=y then signZ (z y) else 1) * (if z x then bit w x else 1) := by
    by_cases e : x = y
    · subst x; cases h : z y <;> simp [toggle odd,signZ]
    · simp [toggle odd,e]
  simp only [kernel,p,prod_mul_distrib,Fintype.prod_ite_eq']

lemma kernelSym (z w : Bits D) : kernel z w = kernel w z := by
  have p (a b : Bits D) : kernel a b =
      ∏ x, ∏ y, if y ∈ hood x ∧ a x = true ∧ b y = true then (-1:ℂ) else 1 := by
    unfold kernel
    refine prod_congr rfl fun x _ => ?_
    cases h : a x
    · simp
    · simp only [ite_true, true_and,bit]
      have e : (hood x) = univ.filter (fun y => y ∈ hood x) := by simp
      conv_lhs => rw [e,prod_filter]
      exact prod_congr rfl fun y _ => by by_cases k : y ∈ hood x <;> simp [k,signZ]
  rw [p,p w z,prod_comm]
  apply prod_congr rfl
  intro x _
  apply prod_congr rfl
  intro y _
  by_cases a : x ∈ hood y
  · simp [a,revH a,and_comm]
  · simp [a,show y ∉ hood x from fun h => a (revH h)]

lemma kReal (z w : Bits D) : conj (kernel z w) = kernel z w := by
  unfold kernel
  rw [map_prod]
  refine prod_congr rfl fun x _ => ?_
  split
  · unfold bit
    rw [map_prod]
    exact prod_congr rfl fun y _ => by cases a : w y <;> simp [signZ]
  · simp

lemma kSq (z w : Bits D) : kernel z w * kernel z w = 1 := by
  unfold kernel
  rw [← prod_mul_distrib]
  apply prod_eq_one
  intro i _
  split
  · simp [bit,← prod_mul_distrib,phaseSq]
  · simp

lemma deltaK (odd : Odd (Fintype.card D)) (z w : Bits D) :
    (∑ t, kernel z t * kernel t w) = if z = w then (Fintype.card (Bits D):ℂ) else 0 := by
  split_ifs with h
  · subst w
    simp only [kernelSym _ z,kSq,sum_const,card_univ,nsmul_eq_mul,mul_one]
  obtain ⟨y,hy⟩ := Function.ne_iff.mp h
  have e : (∑ t, kernel z t * kernel t w) = -(∑ t, kernel z t * kernel t w) := by
    rw [← sum_neg_distrib]
    apply Fintype.sum_equiv (swapBits y)
    intro t
    change _ = -(kernel z (shift y t) * kernel (shift y t) w)
    rw [kernelSym (shift y t),kernelSym t w,kernelShift odd,kernelShift odd]
    cases a : z y <;> cases b : w y <;> simp_all only [signZ, Bool.false_eq_true,ite_false,
      ite_true,one_mul,neg_mul,mul_neg,neg_neg,ne_eq,not_true_eq_false]
  linear_combination e / 2

def raw : Op (Ket D) where
  toFun u := WithLp.toLp 2 fun z => ∑ w, kernel z w * u w
  map_add' u v := by ext z; simp [mul_add,sum_add_distrib]
  map_smul' c u := by ext z; simp [mul_sum,mul_left_comm]
lemma rawApply (u : Ket D) (z : Bits D) : raw u z = ∑ w, kernel z w * u w := rfl
lemma rawSym : (raw (D := D)).IsSymmetric := by
  intro u v
  rw [dot,dot]
  simp only [rawApply,map_sum,map_mul,kReal,mul_sum,sum_mul]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [kernelSym]; ring
lemma rawSquare (odd : Odd (Fintype.card D)) (u : Ket D) :
    raw (raw u) = (Fintype.card (Bits D) : ℂ) • u := by
  ext z
  simp only [rawApply,mul_sum,← mul_assoc]
  rw [sum_comm]
  simp only [← sum_mul,deltaK odd,ite_mul,zero_mul,Fintype.sum_ite_eq]
  rfl

def dual : Op (Ket D) := ((Real.sqrt (Fintype.card (Bits D)):ℂ)⁻¹) • raw
lemma dualInner (odd : Odd (Fintype.card D)) (u v : Ket D) :
    ⟪dual u,dual v⟫_ℂ = ⟪u,v⟫_ℂ := by
  have e : (Real.sqrt (Fintype.card (Bits D)):ℂ)^2 = Fintype.card (Bits D) := by
    exact_mod_cast Real.sq_sqrt (show (0:ℝ) ≤ Fintype.card (Bits D) by positivity)
  let d : ℂ := Real.sqrt (Fintype.card (Bits D))
  have n : d ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt (Real.sqrt_pos.mpr (by positivity)))
  change ⟪d⁻¹ • raw u,d⁻¹ • raw v⟫_ℂ = _
  rw [inner_smul_left,inner_smul_right,rawSym,rawSquare odd,inner_smul_right]
  change conj (d⁻¹) * _ = _
  have cd : conj (d⁻¹) = d⁻¹ := by rw [map_inv₀,show conj d = d from Complex.conj_ofReal _]
  rw [cd,← show d^2 = _ from e]
  field_simp

lemma dualLeft (odd : Odd (Fintype.card D)) (x : X D) (u : Ket D) :
    P (false,x) (dual u) = dual (P (true,x) u) := by
  simp only [dual,LinearMap.smul_apply,pScale]
  apply congrArg (fun v : Ket D => ((Real.sqrt (Fintype.card (Bits D)):ℂ)⁻¹) • v)
  ext z
  simp only [P,PiLp.toLp_apply,Bool.false_eq_true,ite_false,ite_true,rawApply,mul_sum]
  apply Fintype.sum_equiv (swapBits x)
  intro w
  simp [swapBits,kernelShift odd,mul_assoc]

lemma dualRight (odd : Odd (Fintype.card D)) (x : X D) (u : Ket D) :
    P (true,x) (dual u) = dual (P (false,x) u) := by
  simp only [dual,LinearMap.smul_apply,pScale]
  apply congrArg (fun v : Ket D => ((Real.sqrt (Fintype.card (Bits D)):ℂ)⁻¹) • v)
  ext z
  simp only [P,PiLp.toLp_apply,Bool.false_eq_true,ite_false,ite_true,rawApply]
  apply sum_congr rfl
  intro w _
  rw [kernelSym,kernelShift odd,kernelSym w z]; ring

lemma dualNorm (odd : Odd (Fintype.card D)) (u : Ket D) : ‖dual u‖ = ‖u‖ := by
  have e := dualInner odd u u
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K] at e
  have q : ‖dual u‖^2 = ‖u‖^2 := by exact_mod_cast e
  nlinarith [norm_nonneg (dual u), norm_nonneg u]
theorem dualReads (odd : Odd (Fintype.card D)) (u : Ket D) : reads u (dual u) true := by
  constructor
  · intro i; rw [dualLeft odd,dualInner odd]
  · intro i j; rw [corr,corr,dualLeft odd,dualLeft odd,dualInner odd]

def turn (e : Edge D) : Edge D := (tip e,e.2)
omit [Fintype D] in
lemma turnTwo (e : Edge D) : turn (turn e) = e := by simp [turn,tip]

lemma dualGate (odd : Odd (Fintype.card D)) (b : Edge D → ℂ) (x : Ket D) (e : Edge D) :
    gate b e (dual x) = dual (gate (fun j => -b (turn j)) (turn e) x) := by
  have neg : P (r (turn e)) (P (l (turn e)) x) = -P (l (turn e)) (P (r (turn e)) x) := by
    ext z
    have a : tip (turn e) ∈ hood (turn e).1 := inside _
    simp [P,r,l,shift,a,phaseBool]
  change b e • P (false,tip e) (P (true,e.1) (dual x)) =
    dual ((-b (turn (turn e))) • P (l (turn e)) (P (r (turn e)) x))
  rw [dualRight odd,dualLeft odd,turnTwo,neg_smul,← smul_neg,← neg,map_smul]
  simp [l,r,turn,tip]

theorem dualBranch (odd : Odd (Fintype.card D)) (f : X D → Spin)
    (hf : ∀ i, ip (f i) (f i) = 1) : branch (dual (tens f)) := by
  refine ⟨dual,f,hf,rfl,dualNorm odd,?_⟩
  intro b hb h
  refine ⟨fun j => -b (turn j),fun i => by simp [hb],fun i => by simp [h],?_⟩
  intro x
  rw [H,H,LinearMap.sum_apply,LinearMap.sum_apply,map_sum]
  exact Fintype.sum_equiv (Equiv.mk turn turn turnTwo turnTwo) _ _ (dualGate odd b x)
end Cube.Both
