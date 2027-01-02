import Sharp
open Matrix Finset
open scoped ComplexConjugate InnerProductSpace
noncomputable section
open scoped Classical
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
abbrev Bits (D : Type) := X D → Bool
abbrev Ket (D : Type) := EuclideanSpace ℂ (Bits D)

def hood (x : X D) : Finset (X D) := univ.image (flip x)
lemma deg (x : X D) : (hood x).card = Fintype.card D :=
  (card_image_of_injective _ (inj x)).trans card_univ

lemma near (x y : X D) : x ∈ hood y ↔ inc x y := by
  rw [incSym]
  simp [hood,inc]

def shift (y : X D) (z : Bits D) : Bits D :=
  fun x => if x ∈ hood y then !z x else z x
@[simp] lemma twiceShift (y : X D) (z : Bits D) : shift y (shift y z) = z := by
  funext x
  by_cases h : x ∈ hood y <;> simp [shift,h]
def swapBits (y : X D) : Bits D ≃ Bits D := ⟨shift y,shift y,twiceShift y,twiceShift y⟩
def signZ (b : Bool) : ℂ := if b then -1 else 1
def P (i : Site D) (u : Ket D) : Ket D :=
  WithLp.toLp 2 fun z => if i.1 then u (shift i.2 z) else signZ (z i.2) * u z
def T (i : Site D) (u : Ket D) := if i.1 then Complex.I • P i u else P i u
def corr (u : Ket D) (i j : Site D) := ‖⟪P i u,P j u⟫_ℂ‖

lemma dot (u v : Ket D) : ⟪u,v⟫_ℂ = ∑ z, v z * conj (u z) := by
  rw [EuclideanSpace.inner_eq_star_dotProduct]
  rfl

lemma normP (i : Site D) (u : Ket D) : ‖P i u‖ = ‖u‖ := by
  have t : ⟪P i u,P i u⟫_ℂ = ⟪u,u⟫_ℂ := by
    rw [dot,dot]
    cases e : i.1
    · apply sum_congr rfl
      intro z _
      cases a : z i.2 <;> simp [P,e,signZ,a]
    · exact Fintype.sum_equiv (swapBits i.2) _ _ fun z => by simp [P,e,swapBits]
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K] at t
  have q : ‖P i u‖^2 = ‖u‖^2 := by exact_mod_cast t
  nlinarith [norm_nonneg (P i u),norm_nonneg u]

lemma normT (i : Site D) (u : Ket D) : ‖T i u‖ = ‖u‖ := by
  unfold T
  split <;> simp [norm_smul,normP]

lemma phase (x y : X D) (u : Ket D) :
    conj ⟪P (false,x) u,P (true,y) u⟫_ℂ =
      (if x ∈ hood y then -1 else 1) * ⟪P (false,x) u,P (true,y) u⟫_ℂ := by
  rw [dot,map_sum,mul_sum]
  apply Fintype.sum_equiv (swapBits y)
  intro z
  simp only [P,PiLp.toLp_apply,swapBits,Equiv.coe_fn_mk,twiceShift]
  by_cases h : x ∈ hood y <;> cases e : z x <;>
    simp [signZ,shift,h,e,mul_comm]

lemma cross (x y : X D) (u : Ket D) :
    |⟪T (false,x) u,T (true,y) u⟫_ℝ| =
    if inc x y then corr u (false,x) (true,y) else 0 := by
  let a := ⟪P (false,x) u,P (true,y) u⟫_ℂ
  have p : conj a = (if x ∈ hood y then -1 else 1) * a := phase x y u
  have e : ⟪T (false,x) u,T (true,y) u⟫_ℝ = -a.im := by
    have k (f g : Ket D) : ⟪f,g⟫_ℝ = (⟪f,g⟫_ℂ).re := by
      rw [PiLp.inner_apply,PiLp.inner_apply,Complex.re_sum]
      exact sum_congr rfl fun i _ => rfl
    rw [k]
    simp [T,inner_smul_right,a]
  rw [e,abs_neg]
  simp only [← near]
  split_ifs with h
  · rw [ite_eq_left h,neg_one_mul] at p
    have k := congrArg Complex.re p
    simp at k
    change _ = ‖a‖
    have t := Complex.sq_norm a
    rw [Complex.normSq_apply,show a.re = 0 by linarith] at t
    nlinarith [sq_abs a.im,norm_nonneg a,abs_nonneg a.im]
  · rw [ite_eq_right h,one_mul] at p
    have k := congrArg Complex.im p
    simp at k
    rw [show a.im = 0 by linarith,abs_zero]

lemma corrSym (u : Ket D) (i j : Site D) : corr u i j = corr u j i := by
  unfold corr
  rw [← inner_conj_symm (P j u) (P i u),RCLike.norm_conj]

lemma support (i j : Site D) : j ∈ nb i ↔ i.1 ≠ j.1 ∧ inc i.2 j.2 := by
  constructor
  · intro h
    obtain ⟨k,_,rfl⟩ := mem_image.mp h
    exact ⟨by simp [move],k,rfl⟩
  · rintro ⟨a,k,h⟩
    refine mem_image.mpr ⟨k,mem_univ k,Prod.ext ?_ h⟩
    change (!i.1) = j.1
    cases b : i.1 <;> cases c : j.1 <;> simp_all

lemma maskedEq (u : Ket D) (i j : Site D) :
    |masked (gram ℝ (fun k => T k u)) i j| = if j ∈ nb i then corr u i j else 0 := by
  simp only [support]
  obtain ⟨a,x⟩ := i
  obtain ⟨b,y⟩ := j
  cases a <;> cases b <;> simp [masked,gram_apply,cross]
  rw [real_inner_comm,cross,corrSym]
  simp only [incSym y x]

theorem incident [Nonempty D] (u : Ket D) (hu : ‖u‖ = 1) :
    (∑ i, ∑ j ∈ nb i, corr u i j) /
      ((Fintype.card (Site D):ℝ)*Fintype.card D) ≤ 2 / Real.sqrt (Fintype.card D) := by
  let v := fun i => T i u
  have b (i : Site D) : ‖v i‖ = 1 := (normT i u).trans hu
  have z (i j : Site D) (h : i.1 ≠ j.1) (a : ¬inc i.2 j.2) : gram ℝ v i j = 0 := by
    have t := maskedEq u i j
    simp only [support] at t
    simpa [masked,h,a,v] using t
  have p := strongMatrix (gram ℝ v) (posSemidef_gram ℝ v)
    (fun i => by simp [gram_apply,b]) (fun i j => by
      simpa [b] using abs_real_inner_le_norm (v i) (v j)) z
  simpa only [v,maskedEq,← sum_filter,filter_mem_eq_inter,univ_inter] using p
end Cube
#print axioms Cube.deg
#print axioms Cube.near
#print axioms Cube.dot
#print axioms Cube.normP
#print axioms Cube.normT
#print axioms Cube.phase
#print axioms Cube.cross
#print axioms Cube.corrSym
#print axioms Cube.support
#print axioms Cube.maskedEq
#print axioms Cube.incident
#print axioms Cube.twiceShift
