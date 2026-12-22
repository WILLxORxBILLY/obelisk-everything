import Upper
import Product
open Matrix Finset
noncomputable section
namespace Clip
variable {I : Type} [Fintype I] [DecidableEq I]
theorem energy {M : Mat I} {r : ℕ} (h : PairShell.Sparse M r)
    (P : Mat I) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (diag : ∀ i, P i i = 1) :
    ∑ i, ∑ j, M i j ^ 2 ≤ 12 * Fintype.card I := by
  let d := fun i => ∑ j, M i j ^ 2
  let t := fun i => Real.sqrt (12 + d i)
  have dp (i) : 0 ≤ d i := by unfold d; positivity
  have tp (i) : 0 < t i := Real.sqrt_pos.mpr (by linarith [dp i])
  have tt (i) : t i ^ 2 = 12 + d i := Real.sq_sqrt (by linarith [dp i])
  let k := 2*Real.sqrt 3
  have kp : 0 < k := by unfold k; positivity
  have kk : k^2 = 12 := by unfold k; rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]; norm_num
  let W := diagonal t
  let lift := fun A : Mat I => Wᴴ * A * W
  have val (A : Mat I) (i j : I) : lift A i j = t i * A i j * t j := by
    simp [lift,W,mul_diagonal,diagonal_mul]
  have sy (i j : I) : lift M i j = lift M j i := by rw [val,val,h.sym i j]; ring
  have hm : (lift M).IsHermitian := by
    change (lift M)ᴴ = lift M
    ext i j
    simpa using sy j i
  have z (i j : I) (a : j ∉ h.nb i) : lift M i j = 0 := by simp [val,h.zero i j a]
  have p : (lift P + lift M).PosSemidef := by
    simpa only [lift,mul_add,add_mul] using plus.conjTranspose_mul_mul_same W
  have m : (lift P - lift M).PosSemidef := by
    simpa only [lift,mul_sub,sub_mul] using minus.conjTranspose_mul_mul_same W
  let Q : Mat I := Matrix.of fun i j => k * M i j / (t i * t j)
  have trial : Trial h.nb Q := by
    constructor
    · change Qᴴ = Q
      ext i j
      simp only [Q,conjTranspose_apply,of_apply,star_trivial,h.sym j i,mul_comm (t j) (t i)]
    · intro i j a
      simp [Q,h.zero i j a]
    · intro i
      have b (j : I) : Q i j ^ 2 ≤ M i j ^ 2 / t i ^ 2 := by
        simp only [Q,of_apply,div_pow,mul_pow,kk]
        have u := tp i
        have v := tp j
        field_simp
        nlinarith [mul_nonneg (sq_nonneg (M i j)) (dp j),
          congrArg (fun z : ℝ => z * M i j ^ 2) (tt j)]
      refine (sum_le_sum (fun j _ => b j)).trans ?_
      rw [← sum_div,div_le_iff₀ (pow_pos (tp i) 2),one_mul,tt]
      exact le_add_of_nonneg_left (by norm_num)
  have bound := dualL (lift M) (lift P) hm z h.co p m trial
  have e (i j : I) : Q i j * lift M j i = k * M i j ^ 2 := by
    rw [sy,val]
    simp only [Q,of_apply]
    have a := tp i
    have b := tp j
    field_simp
  have tr (i : I) : lift P i i = 12 + d i := by rw [val,diag,mul_one,← sq,tt]
  simp only [trace,diag_apply,Matrix.mul_apply,e,← mul_sum,tr,sum_add_distrib,sum_const,
    card_univ,nsmul_eq_mul] at bound
  change k * (∑ i, d i) ≤ 2 * level * _ at bound
  have l : 2*level = k/2 := by unfold k level; ring
  rw [l] at bound
  change (∑ i, d i) ≤ _
  apply le_of_mul_le_mul_left _ kp
  linarith
#print axioms energy
end Clip
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
theorem matrixEnergy (A : Matrix (Site D) (Site D) ℝ) (ap : A.PosSemidef)
    (unit : ∀ i, A i i = 1)
    (cap : ∀ i j, |A i j| ≤ 1)
    (zero : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → A i j = 0) :
    ∑ i, ∑ j, masked A i j ^ 2 ≤ 12 * Fintype.card (Site D) := by
  let P := A - masked A
  have sp : PairShell.Sparse (masked A) (Fintype.card D) := by
    refine ⟨nb,?_,?_,?_,regular,codegree⟩
    · intro i j
      have t : A i j = A j i := by simpa using (ap.isHermitian.apply j i)
      simp [masked,t,eq_comm]
    · intro i j
      simp only [masked,of_apply]
      split
      · norm_num
      · exact cap _ _
    · intro i j a
      simp only [masked,of_apply]
      split_ifs with b
      · rfl
      refine zero _ _ b ?_
      rintro ⟨k,e⟩
      apply a
      refine mem_image.mpr ⟨k,mem_univ k,Prod.ext ?_ e⟩
      change (!i.1) = j.1
      cases u : i.1 <;> cases v : j.1 <;> simp_all
  have p : (P + masked A).PosSemidef := by simpa [P] using ap
  let s := fun i : Site D => if i.1 then (-1:ℝ) else 1
  have m : (P - masked A).PosSemidef := by
    have eq : P - masked A = (diagonal s)ᴴ * A * diagonal s := by
      ext i j
      have ds : (diagonal s)ᴴ = diagonal s := by simp
      simp only [P,Matrix.sub_apply,masked,of_apply,ds,mul_diagonal,diagonal_mul]
      cases u : i.1 <;> cases v : j.1 <;> simp [s,u,v]
    rw [eq]
    exact ap.conjTranspose_mul_mul_same _
  exact Clip.energy sp P p m (by intro i; simp [P,masked,unit])

#print axioms matrixEnergy
open scoped InnerProductSpace Classical
theorem incidentEnergy (u : Ket D) (hu : ‖u‖ = 1) :
    ∑ y : X D, ∑ x ∈ hood y, corr u (false,x) (true,y) ^ 2 ≤ 24 * Fintype.card (X D) := by
  let v := fun i => T i u
  have b (i : Site D) : ‖v i‖ = 1 := (normT i u).trans hu
  have z (i j : Site D) (h : i.1 ≠ j.1) (a : ¬inc i.2 j.2) : gram ℝ v i j = 0 := by
    have t := maskedEq u i j
    simp only [support] at t
    simpa [masked,h,a,v] using t
  have p := matrixEnergy (gram ℝ v) (posSemidef_gram ℝ v)
    (fun i => by simp [gram_apply,b]) (fun i j => by
      simpa [b] using abs_real_inner_le_norm (v i) (v j)) z
  rw [Fintype.sum_prod_type,Fintype.sum_bool] at p
  have a : 0 ≤ ∑ y : X D, ∑ j, masked (gram ℝ v) (false,y) j ^ 2 := by positivity
  have l := (le_add_of_nonneg_right a).trans p
  simp only [Site,Fintype.card_prod,Fintype.card_bool,Nat.cast_mul,Nat.cast_ofNat] at l
  refine le_trans ?_ (l.trans (le_of_eq (by ring)))
  refine sum_le_sum fun y _ => ?_
  rw [Fintype.sum_prod_type,Fintype.sum_bool]
  refine le_trans ?_ (le_add_of_nonneg_left (by positivity))
  refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (subset_univ (hood y))
    (fun _ _ _ => sq_nonneg _))
  refine sum_le_sum fun x hx => ?_
  have e : (false,x) ∈ nb (true,y) := by
    simp only [support]
    exact ⟨by decide,(incSym x y).mp ((near x y).mp hx)⟩
  rw [← sq_abs (masked _ _ _),show v = _ from (rfl : v = fun i => T i u),maskedEq,
    ite_eq_left e,corrSym u (true,y)]
#print axioms incidentEnergy
end Cube
