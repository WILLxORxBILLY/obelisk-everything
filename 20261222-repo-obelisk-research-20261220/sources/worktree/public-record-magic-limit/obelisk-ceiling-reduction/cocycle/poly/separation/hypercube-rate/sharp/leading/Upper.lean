import Optimal
open Matrix Finset
noncomputable section
namespace Clip
variable {I : Type} [Fintype I] [DecidableEq I]
variable {N : I → Finset I} {A : Mat I}

def level := Real.sqrt 3 / 2
lemma posL : 0 < level := by unfold level; positivity
lemma sqL : level^2 = 3/4 := by
  rw [level,div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]
  norm_num
def clipL (x : ℝ) := level * cut (x / level)
lemma cutL (x : ℝ) : |clipL x| ≤ level := by
  rw [clipL,abs_mul,abs_of_pos posL]
  exact mul_le_of_le_one_right posL.le (cutBound _)
lemma tailL (x : ℝ) : (x - clipL x)^2 ≤ x^4/12 := by
  have p := posL
  have e : x - clipL x = level * (x/level - cut (x/level)) := by
    unfold clipL
    field_simp
  rw [e,mul_pow]
  refine (mul_le_mul_of_nonneg_left (tailBound (x/level)) (sq_nonneg level)).trans ?_
  rw [div_pow,show level^4 = (3/4)^2 by rw [show 4 = 2*2 by rfl,pow_mul,sqL],sqL]
  exact le_of_eq (by ring)

theorem splitL (h : Trial N A) (co : ∀ i j, i ≠ j → (N i ∩ N j).card ≤ 2)
    (M P : Mat I) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef) :
    ∃ B : Mat I, (B*M).trace ≤ level * P.trace ∧ (A-B).IsHermitian ∧
      ∀ i, ∑ j, (A-B) i j ^ 2 ≤ 3/12 := by
  let U := h.herm.eigenvectorUnitary
  let F := Unitary.conjStarAlgAut ℝ _ U
  let x := h.herm.eigenvalues
  let b := fun i => clipL (x i)
  let B := F (diagonal b)
  have a : A = F (diagonal x) := by simpa [F,x,U] using h.herm.spectral_theorem
  have hb : B.IsHermitian := by
    change star (F (diagonal b)) = _
    rw [← map_star,Matrix.star_eq_conjTranspose,(isHermitian_diagonal b).eq]
  refine ⟨B,?_,h.herm.sub hb,?_⟩
  · have pos (Q : Mat I) (hq : Q.PosSemidef) : (F.symm Q).PosSemidef := by
      simp only [F,Unitary.conjStarAlgAut_symm,Unitary.conjStarAlgAut_apply,
        Unitary.coe_star,star_star]
      exact hq.conjTranspose_mul_mul_same (U : Mat I)
    have p := pos _ plus
    have m := pos _ minus
    rw [map_add] at p
    rw [map_sub] at m
    have tr (Q : Mat I) : (F.symm Q).trace = Q.trace := by
      rw [show F.symm = _ from Unitary.conjStarAlgAut_symm U]
      exact PairShell.keepTrace U Q
    rw [← tr (B*M),← tr P,map_mul,show F.symm B = diagonal b from F.symm_apply_apply _,trace,trace,mul_sum]
    apply sum_le_sum
    intro i _
    have hp := p.diag_nonneg (i := i)
    have hm := m.diag_nonneg (i := i)
    simp only [Matrix.add_apply,Matrix.sub_apply] at hp hm
    simp only [diag_apply,diagonal_mul]
    have t : |F.symm M i i| ≤ F.symm P i i := abs_le.mpr ⟨by linarith,by linarith⟩
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul (cutL _) t (abs_nonneg _) posL.le
  · intro i
    rw [← rowSq (h.herm.sub hb)]
    have eq (f : I → ℝ) : F (diagonal f) i i = ∑ k, (U.val i k)^2 * f k := by
      simp only [F,Unitary.conjStarAlgAut_apply,star_eq_conjTranspose]
      rw [Matrix.mul_apply]
      simp only [mul_diagonal,conjTranspose_apply,star_trivial]
      exact sum_congr rfl fun k _ => by ring
    have c : (A-B)^2 = F (diagonal fun k => (x k - b k)^2) := by
      conv_lhs => rw [a]
      unfold B
      rw [← map_sub,← map_pow,diagonal_sub,diagonal_pow]
      rfl
    have d : A^4 = F (diagonal fun k => x k ^ 4) := by
      conv_lhs => rw [a]
      rw [← map_pow,diagonal_pow]
      rfl
    have e := localFourth h co i
    rw [d,eq] at e
    rw [c,eq]
    refine le_trans ?_ (div_le_div_of_nonneg_right e (by norm_num : (0:ℝ) ≤ 12))
    rw [sum_div]
    exact sum_le_sum fun k _ => by
      rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_left (tailL _) (sq_nonneg _)

theorem dualL (M P : Mat I) (hm : M.IsHermitian)
    (z : ∀ i j, j ∉ N i → M i j = 0)
    (co : ∀ i j, i ≠ j → (N i ∩ N j).card ≤ 2)
    (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (h : Trial N A) : (A*M).trace ≤ 2*level*P.trace := by
  let S : Set ℝ := {v | ∃ Q : Mat I, Trial N Q ∧ (Q*M).trace = v}
  have mem : (A*M).trace ∈ S := ⟨A,h,rfl⟩
  have bd : BddAbove S := by
    refine ⟨∑ i, ∑ j, |M j i|,?_⟩
    rintro _ ⟨Q,q,rfl⟩
    simp only [trace,diag_apply,Matrix.mul_apply]
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have a := (single_le_sum (f := fun k => Q i k ^ 2)
      (fun k _ => sq_nonneg _) (mem_univ j)).trans (q.row i)
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) (by nlinarith [sq_abs (Q i j)])
  have upper : sSup S ≤ level * P.trace + sSup S / 2 := by
    apply csSup_le ⟨_,mem⟩
    rintro _ ⟨Q,q,rfl⟩
    obtain ⟨B,b,s,t⟩ := splitL q co M P plus minus
    let R : Mat I := Matrix.of fun i j => if M i j = 0 then 0 else 2 * (Q-B) i j
    have sy (i j : I) : M i j = M j i := by simpa using hm.apply j i
    have r : Trial N R := by
      constructor
      · change Rᴴ = R
        ext i j
        have e : (Q-B) j i = (Q-B) i j := by simpa using s.apply i j
        simp only [conjTranspose_apply,star_trivial,R,of_apply,sy j i,e]
      · intro i j a
        simp [R,z _ _ a]
      · intro i
        have e (j : I) : R i j ^ 2 ≤ 4 * (Q-B) i j ^ 2 := by
          simp only [R,of_apply]
          split <;> nlinarith [sq_nonneg ((Q-B) i j)]
        refine (sum_le_sum (fun j _ => e j)).trans ?_
        rw [← mul_sum]
        linarith [t i]
    have l : (R*M).trace ≤ sSup S := le_csSup bd ⟨R,r,rfl⟩
    have d : (R*M).trace = 2 * ((Q*M).trace - (B*M).trace) := by
      simp only [trace,diag_apply,Matrix.mul_apply,← sum_sub_distrib,mul_sum]
      refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
      simp only [R,of_apply,Matrix.sub_apply,sy j i]
      split <;> first | ring1 | simp_all only [mul_zero,sub_self]
    linarith
  linarith [le_csSup bd mem]

theorem sharpL [Nonempty I] {M : Mat I} {r : ℕ} (h : PairShell.Sparse M r) (hr : 0 < r)
    (P : Mat I) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (tr : P.trace = Fintype.card I) :
    (∑ i, ∑ j, |M i j|) / ((Fintype.card I:ℝ)*r) ≤ 2*level / Real.sqrt r := by
  let t := Real.sqrt r
  have ht : 0 < t := by unfold t; positivity
  have ht2 : t^2 = (r:ℝ) := Real.sq_sqrt (by positivity)
  let Q : Mat I := Matrix.of fun i j =>
    if M i j = 0 then 0 else (if 0 ≤ M i j then (1:ℝ) else -1) / t
  have hm : M.IsHermitian := by
    change Mᴴ = M
    ext i j
    simpa using h.sym j i
  have q : Trial h.nb Q := by
    constructor
    · change Qᴴ = Q
      ext i j
      simp only [Q,conjTranspose_apply,star_trivial,of_apply,h.sym j i]
    · intro i j e
      simp [Q,h.zero _ _ e]
    · intro i
      have bound (j : I) : Q i j ^ 2 ≤ if j ∈ h.nb i then 1/(r:ℝ) else 0 := by
        by_cases e : j ∈ h.nb i
        · simp only [Q,of_apply,ite_eq_left e]
          split
          · simp only [zero_pow (by decide : 2 ≠ 0)]; positivity
          rw [div_pow,ht2]
          split <;> norm_num
        simp [Q,e,h.zero i j e]
      refine (sum_le_sum (fun j _ => bound j)).trans ?_
      rw [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,nsmul_eq_mul,h.reg]
      exact le_of_eq (by field_simp)
  have d := dualL M P hm h.zero h.co plus minus q
  have f (i j : I) : Q i j * M j i = |M i j| / t := by
    rw [h.sym j i]
    simp only [Q,of_apply]
    split_ifs with a b
    · simp [a]
    · rw [abs_of_nonneg b]; ring
    · rw [abs_of_neg (lt_of_not_ge b)]; ring
  simp only [trace,diag_apply,Matrix.mul_apply,f,← sum_div] at d
  simp only [trace,diag_apply] at tr
  rw [tr] at d
  change _ ≤ 2*level / t
  rw [div_le_iff₀ (by positivity),div_mul_eq_mul_div,le_div_iff₀ ht]
  have e := (div_le_iff₀ ht).mp d
  calc
    _ ≤ 2*level * (Fintype.card I:ℝ) * t * t := mul_le_mul_of_nonneg_right e ht.le
    _ = _ := by rw [← ht2]; ring
#print axioms posL
#print axioms sqL
#print axioms cutL
#print axioms tailL
#print axioms splitL
#print axioms dualL
#print axioms sharpL
end Clip
open Clip
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
theorem matrixL [Nonempty D] (A : Matrix (Site D) (Site D) ℝ) (ap : A.PosSemidef)
    (unit : ∀ i, A i i = 1)
    (cap : ∀ i j, |A i j| ≤ 1)
    (zero : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → A i j = 0) :
    (∑ i, ∑ j, |masked A i j|) /
      ((Fintype.card (Site D) : ℝ)*Fintype.card D) ≤ 2*level / Real.sqrt (Fintype.card D) := by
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
  have tr : P.trace = Fintype.card (Site D) := by
    simp [P,trace,masked,unit]
  exact Clip.sharpL sp Fintype.card_pos P p m tr

#print axioms matrixL
open scoped InnerProductSpace Classical
theorem incidentL [Nonempty D] (u : Ket D) (hu : ‖u‖ = 1) :
    (∑ i, ∑ j ∈ nb i, corr u i j) /
      ((Fintype.card (Site D):ℝ)*Fintype.card D) ≤ 2*level / Real.sqrt (Fintype.card D) := by
  let v := fun i => T i u
  have b (i : Site D) : ‖v i‖ = 1 := (normT i u).trans hu
  have z (i j : Site D) (h : i.1 ≠ j.1) (a : ¬inc i.2 j.2) : gram ℝ v i j = 0 := by
    have t := maskedEq u i j
    simp only [support] at t
    simpa [masked,h,a,v] using t
  have p := matrixL (gram ℝ v) (posSemidef_gram ℝ v)
    (fun i => by simp [gram_apply,b]) (fun i j => by
      simpa [b] using abs_real_inner_le_norm (v i) (v j)) z
  simpa only [v,maskedEq,← sum_filter,filter_mem_eq_inter,univ_inter] using p
variable [Nonempty D]
lemma edgeUpperL : g (edges D) ≤ 2*level / Real.sqrt (Fintype.card D) := by
  obtain ⟨a,_,ha,_⟩ := axes (D := D)
  refine csSup_le (s := values (edges D)) ⟨_,a,ha,rfl⟩ ?_
  rintro _ ⟨u,hu,rfl⟩
  have e := incidentL u hu
  simpa only [payoff,edges,ite_mul,zero_mul,mul_one,← sum_filter,filter_mem_eq_inter,
    univ_inter,← mul_sum,div_eq_inv_mul] using e

theorem improved (n : ℕ) : root n * uniform n ≤ Real.sqrt 3 := by
  have e := edgeUpperL (D := Dim n)
  have p : 0 < root n := by unfold root; positivity
  have t := (le_div_iff₀ p).mp e
  unfold level at t
  unfold uniform
  linarith

#print axioms incidentL
#print axioms edgeUpperL
#print axioms improved
end Cube
