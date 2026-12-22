import Leading
open Finset
open scoped ComplexConjugate InnerProductSpace
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

def change (s : Finset (X D)) (z : Bits D) : Bits D :=
  fun i => if i ∈ s then !z i else z i
omit [DecidableEq D] in
lemma twicePartial (s : Finset (X D)) (z : Bits D) : change s (change s z) = z := by
  funext i
  by_cases h : i ∈ s <;> simp [change,h]
def perm (s : Finset (X D)) : Bits D ≃ Bits D := ⟨_,_,twicePartial s,twicePartial s⟩
def parity (s : Finset (X D)) (u : Ket D) : Ket D :=
  WithLp.toLp 2 fun z => u (change s z)
def leftZ (u : Ket D) (i : X D) := P (false,i) u
def bias (u : Ket D) (s : Finset (X D)) := |⟪u, parity s u⟫_ℝ|
def response (u : Ket D) (s : Finset (X D)) (i : X D) :=
  |⟪leftZ u i, Complex.I • parity s u⟫_ℝ|

lemma reDot (u v : Ket D) : ⟪u,v⟫_ℝ = (⟪u,v⟫_ℂ).re := by
  rw [PiLp.inner_apply,PiLp.inner_apply,Complex.re_sum]
  exact sum_congr rfl fun _ _ => rfl

lemma parityNorm (s : Finset (X D)) (u : Ket D) : ‖parity s u‖ = ‖u‖ := by
  have t : ⟪parity s u,parity s u⟫_ℂ = ⟪u,u⟫_ℂ := by
    rw [dot,dot]
    exact Fintype.sum_equiv (perm s) _ _ fun _ => rfl
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K] at t
  have q : ‖parity s u‖^2 = ‖u‖^2 := by exact_mod_cast t
  nlinarith [norm_nonneg (parity s u),norm_nonneg u]

lemma biasCap (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) : bias u s ≤ 1 := by
  simpa [bias,parityNorm,hu] using abs_real_inner_le_norm u (parity s u)

lemma residual {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (a b : E) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    ‖b - ⟪a,b⟫_ℝ • a‖^2 = 1 - |⟪a,b⟫_ℝ|^2 := by
  rw [norm_sub_sq_real,real_inner_smul_right,real_inner_comm a b,norm_smul,
    Real.norm_eq_abs,ha,hb,mul_one,sq_abs]
  ring

lemma separatedGram (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) (i j : X D)
    (hi : i ∈ s) (hj : j ∉ s) :
    |⟪leftZ u i,leftZ u j⟫_ℝ|^2 ≤ 1 - bias u s ^ 2 := by
  let v := leftZ (leftZ u j) i
  have nv : ‖v‖ = 1 := by simp [v,leftZ,normP,hu]
  have a : ⟪v,u⟫_ℝ = ⟪leftZ u i,leftZ u j⟫_ℝ := by
    rw [reDot,reDot,dot,dot]
    congr 1
    apply sum_congr rfl
    intro z _
    cases e : z i <;> cases f : z j <;> simp [v,leftZ,P,signZ,e,f]
  have b : conj ⟪v,parity s u⟫_ℂ = -⟪v,parity s u⟫_ℂ := by
    rw [dot,map_sum,← sum_neg_distrib]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp only [v,leftZ,P,PiLp.toLp_apply,parity,perm,Equiv.coe_fn_mk,twicePartial]
    cases e : z i <;> cases f : z j <;> simp [change,hi,hj,signZ,e,f,mul_comm]
  have c : ⟪v,parity s u⟫_ℝ = 0 := by
    rw [reDot]
    have t := congrArg Complex.re b
    simp only [Complex.conj_re,Complex.neg_re] at t
    linarith
  have p := (parityNorm s u).trans hu
  have w := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm v
    (u - ⟪parity s u,u⟫_ℝ • parity s u)) 2
  rw [inner_sub_right,real_inner_smul_right,c,mul_zero,sub_zero,a,nv,one_mul,
    residual _ _ p hu,real_inner_comm u (parity s u)] at w
  exact w

lemma tangent (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) :
    ∃ v : Ket D, ‖v‖^2 = 1 - bias u s ^ 2 ∧
    ∀ i, response u s i = |⟪leftZ u i,v⟫_ℝ| := by
  let a := Complex.I • u
  let b := Complex.I • parity s u
  have eq : ⟪a,b⟫_ℝ = ⟪u,parity s u⟫_ℝ := by
    rw [reDot,reDot]
    simp [a,b,inner_smul_left,inner_smul_right,← mul_assoc]
  refine ⟨b - ⟪a,b⟫_ℝ • a,?_,?_⟩
  · rw [residual _ _ (by simp [a,norm_smul,hu]) (by simp [b,norm_smul,parityNorm,hu]),eq]
    rfl
  · intro i
    have z : ⟪leftZ u i,a⟫_ℝ = 0 := by
      rw [reDot,dot,Complex.re_sum]
      apply sum_eq_zero
      intro w _
      cases e : w i <;> simp [leftZ,a,P,signZ,e] <;> ring
    rw [inner_sub_right,real_inner_smul_right,z,mul_zero,sub_zero]
    rfl

lemma gram {I E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset I) (w : I → E) (v : E) (η : ℝ) (hp : 0 ≤ η)
    (h : ∀ i ∈ s, ‖w i‖ = 1)
    (off : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → |⟪w i,w j⟫_ℝ| ≤ η) :
    (∑ i ∈ s, |⟪w i,v⟫_ℝ|)^2 ≤ (s.card:ℝ) * (1 + η * s.card) * ‖v‖^2 := by
  classical
  let f := fun i => if 0 ≤ ⟪w i,v⟫_ℝ then w i else -w i
  have e (i) : ⟪f i,v⟫_ℝ = |⟪w i,v⟫_ℝ| := by
    unfold f
    split
    · exact (abs_of_nonneg ‹_›).symm
    · rw [inner_neg_left,abs_of_neg (lt_of_not_ge ‹_›)]
  have b (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      ⟪f i,f j⟫_ℝ ≤ (if i = j then 1 else 0) + η := by
    by_cases a : i = j
    · subst j
      unfold f
      split <;> simp [h i hi,hp]
    · rw [ite_eq_right a,zero_add]
      obtain ⟨l,r⟩ := abs_le.mp (off i hi j hj a)
      unfold f
      split_ifs <;> first | exact r | (simp only [inner_neg_left,inner_neg_right]; linarith)
  have t := sum_le_sum (s := s) fun i hi => sum_le_sum (s := s) fun j hj => b i hi j hj
  simp only [← inner_sum,← sum_inner,sum_add_distrib,sum_ite_eq,sum_const,
    nsmul_eq_mul] at t
  have q := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm (∑ i ∈ s, f i) v) 2
  rw [sq_abs,sum_inner,mul_pow,← real_inner_self_eq_norm_sq] at q
  simp only [e] at q
  refine q.trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _))
  refine t.trans ?_
  simp [mul_add,mul_comm,mul_left_comm]
