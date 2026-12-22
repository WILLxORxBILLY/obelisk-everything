import StarBlock
open Finset
open scoped ComplexConjugate InnerProductSpace
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]
def splice (f : X D → B) (l : B) (z w : Bits D) : Bits D :=
  fun i => if f i = l then w i else z i
def blockState (u : Ket D) (f : X D → B) : Prop :=
  ∀ l z w, u (splice f l z w) * u (splice f l w z) = u z * u w

theorem pureTensor (a : X D → Spin) (f : X D → B) : blockState (tens a) f := by
  intro l z w
  simp only [tens,PiLp.toLp_apply,← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  by_cases e : f i = l <;> simp [splice,e,mul_comm]

def exchangeBits (f : X D → B) (l : B) : Bits D × Bits D ≃ Bits D × Bits D :=
  let g := fun p : Bits D × Bits D => (splice f l p.1 p.2,splice f l p.2 p.1)
  have h : Function.Involutive g := by
    intro p
    ext i <;> by_cases e : f i = l <;> simp [g,splice,e]
  ⟨g,g,h,h⟩

def localDot (u : Ket D) (i : X D) (s : Finset (X D)) :=
  ⟪leftZ u i,parity s u⟫_ℂ

lemma splitDot (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (h : blockState u f)
    (i : X D) (l : B) (ne : f i ≠ l) (s t : Finset (X D))
    (a : ∀ j ∈ s, f j ≠ l) (b : ∀ j ∈ t, f j = l) :
    localDot u i (s ∪ t) = localDot u i s * ⟪u,parity t u⟫_ℂ := by
  have unit : ⟪u,u⟫_ℂ = 1 := by rw [inner_self_eq_norm_sq_to_K,hu]; simp
  unfold localDot
  conv_lhs => rw [← mul_one ⟪_,_⟫_ℂ,← unit]
  simp only [dot,sum_mul,mul_sum,← Fintype.sum_prod_type']
  apply Fintype.sum_equiv (exchangeBits f l)
  rintro ⟨w,z⟩
  have e : change s (splice f l z w) = splice f l (change (s ∪ t) z) w := by
    funext j
    by_cases k : f j = l
    · simp [change,splice,k,show j ∉ s from fun m => a j m k]
    · simp [change,splice,k,show j ∉ t from fun m => k (b j m)]
  have d : change t (splice f l w z) = splice f l w (change (s ∪ t) z) := by
    funext j
    by_cases k : f j = l
    · simp [change,splice,k,show j ∉ s from fun m => a j m k]
    · simp [change,splice,k,show j ∉ t from fun m => k (b j m)]
  simp only [exchangeBits,Equiv.coe_fn_mk,parity,PiLp.toLp_apply,leftZ,P,
    Bool.false_eq_true,ite_false,e,d,show splice f l z w i = z i from ite_eq_right ne,map_mul]
  have hc := congrArg (fun x : ℂ => conj x) (h l z w)
  simp only [map_mul] at hc
  linear_combination (conj (signZ (z i)) * conj (u z) * conj (u w)) * (h l (change (s ∪ t) z) w).symm + (conj (signZ (z i)) * u (splice f l (change (s ∪ t) z) w) * u (splice f l w (change (s ∪ t) z))) * hc.symm

lemma biasNorm (u : Ket D) (s : Finset (X D)) :
    ‖⟪u,parity s u⟫_ℂ‖ = bias u s := by
  have k : conj ⟪u,parity s u⟫_ℂ = ⟪u,parity s u⟫_ℂ := by
    rw [dot,map_sum]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp [perm,parity,twicePartial,mul_comm]
  have t := congrArg Complex.im k
  simp only [Complex.conj_im] at t
  have v : ⟪u,parity s u⟫_ℂ = ((⟪u,parity s u⟫_ℂ).re:ℂ) := by
    apply Complex.ext
    · rw [Complex.ofReal_re]
    · rw [Complex.ofReal_im]; linarith
  unfold bias
  rw [reDot]
  conv_lhs => rw [v]
  simp

lemma responseNorm (u : Ket D) (i : X D) (s : Finset (X D)) (hi : i ∈ s) :
    ‖localDot u i s‖ = response u s i := by
  let a := localDot u i s
  have k : conj a = -a := by
    unfold a localDot
    rw [dot,map_sum,← sum_neg_distrib]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp only [P,leftZ,PiLp.toLp_apply,parity,perm,Equiv.coe_fn_mk,twicePartial]
    cases e : z i <;> simp [change,hi,e,signZ,mul_comm]
  have t := congrArg Complex.re k
  simp only [Complex.conj_re,Complex.neg_re] at t
  have c := Complex.sq_norm a
  rw [Complex.normSq_apply,show a.re = 0 by linarith] at c
  unfold response
  rw [reDot,inner_smul_right,Complex.mul_re]
  simp only [Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,abs_neg]
  change ‖a‖ = |a.im|
  nlinarith [sq_abs a.im,norm_nonneg a,abs_nonneg a.im]

variable [Fintype B]
theorem factorization (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (h : blockState u f) :
    factors u f := by
  intro y i hi
  let S := fun (s : Finset B) => (hood y).filter fun x => f x = f i ∨ f x ∈ s
  have split (s : Finset B) (hs : f i ∉ s) :
      ‖localDot u i (S s)‖ = response u (part f y (f i)) i * ∏ j ∈ s, biases u f y j := by
    induction s using Finset.induction_on with
    | empty =>
      rw [show S ∅ = part f y (f i) by simp [S,part],responseNorm u i (part f y (f i)) (mem_filter.mpr ⟨hi,rfl⟩)]
      simp
    | @insert l s hl ih =>
      simp only [mem_insert,not_or] at hs
      have eq : S (insert l s) = S s ∪ part f y l := by
        ext x
        simp only [S,part,mem_filter,mem_union,mem_insert]
        tauto
      have m (j) (hj : j ∈ S s) : f j ≠ l := by
        rcases (mem_filter.mp hj).2 with a|a
        · exact a ▸ hs.1
        · exact fun e => hl (e ▸ a)
      rw [eq,splitDot u hu f h i l hs.1 (S s) (part f y l) m (fun _ h => (mem_filter.mp h).2),
        norm_mul,ih hs.2,biasNorm,prod_insert hl]
      unfold biases
      ring
  have eq : S (univ.erase (f i)) = hood y := by
    ext x
    by_cases e : f x = f i <;> simp [S,e]
  have a := split (univ.erase (f i)) (notMem_erase _ _)
  rw [eq] at a
  exact a
