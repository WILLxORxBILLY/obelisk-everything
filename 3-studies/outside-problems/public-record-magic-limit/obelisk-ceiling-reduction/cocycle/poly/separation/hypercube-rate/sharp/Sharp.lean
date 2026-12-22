import ObeliskV6.Analysis.Information.Pair
open Matrix Finset
noncomputable section
namespace Clip
variable {I : Type} [Fintype I] [DecidableEq I]
abbrev Mat (I : Type) := Matrix I I ℝ

lemma rowSq {A : Mat I} (ha : A.IsHermitian) (i : I) :
    (A^2) i i = ∑ j, A i j ^ 2 := by
  rw [sq, Matrix.mul_apply]
  exact sum_congr rfl fun j _ => by
    rw [show A j i = A i j by simpa using ha.apply i j, sq]

structure Trial (N : I → Finset I) (A : Mat I) : Prop where
  herm : A.IsHermitian
  supp : ∀ i j, j ∉ N i → A i j = 0
  row : ∀ i, ∑ j, A i j ^ 2 ≤ 1

variable {N : I → Finset I} {A : Mat I}

theorem localFourth (h : Trial N A)
    (co : ∀ i j, i ≠ j → (N i ∩ N j).card ≤ 2) (i : I) : (A^4) i i ≤ 3 := by
  have sy (j k : I) : A j k = A k j := by simpa using h.herm.apply k j
  have pt (j : I) : (A^2) i j ^ 2 ≤ (if i=j then 1 else 0) +
      2 * ∑ k, (A i k * A k j)^2 := by
    split_ifs with e
    · subst j
      rw [rowSq h.herm]
      have l : 0 ≤ ∑ k, A i k ^ 2 := by positivity
      exact le_trans (by nlinarith [h.row i] : (∑ k, A i k ^ 2)^2 ≤ 1)
        (le_add_of_nonneg_right (by positivity))
    rw [zero_add,sq (a := A),Matrix.mul_apply]
    refine (PairShell.cs (fun k => A i k * A k j) (N i ∩ N j) ?_).trans ?_
    · intro k hk
      rw [sy k j]
      by_cases t : k ∈ N i
      · rw [h.supp j k (fun b => hk (mem_inter.mpr ⟨t,b⟩)),mul_zero]
      · rw [h.supp i k t,zero_mul]
    · exact mul_le_mul_of_nonneg_right (by exact_mod_cast co i j e) (by positivity)
  rw [show A^4 = (A^2)^2 by rw [← pow_mul],rowSq (h.herm.pow 2)]
  refine (sum_le_sum (fun j _ => pt j)).trans ?_
  rw [sum_add_distrib,← mul_sum, sum_comm (f := fun j k => (A i k * A k j)^2)]
  have t : ∑ k, ∑ j, (A i k * A k j)^2 ≤ 1 := by
    refine le_trans (sum_le_sum fun k _ => ?_) (h.row i)
    simp only [mul_pow,← mul_sum]
    exact mul_le_of_le_one_right (sq_nonneg _) (h.row k)
  simp only [sum_ite_eq,mem_univ,ite_true]
  linarith

def cut (x : ℝ) := max (-1) (min 1 x)
lemma cutBound (x : ℝ) : |cut x| ≤ 1 := by
  unfold cut
  exact abs_le.mpr ⟨le_max_left ..,max_le (by norm_num) (min_le_left ..)⟩

lemma tailBound (x : ℝ) : (x - cut x)^2 ≤ x^4 / 16 := by
  have h : |x - cut x| ≤ x^2 / 4 := by
    unfold cut
    rcases le_total x (-1) with l|l
    · rw [max_eq_left ((min_le_right ..).trans l)]
      exact abs_le.mpr ⟨by nlinarith [sq_nonneg (x+2)],by nlinarith⟩
    rcases le_total x 1 with u|u
    · rw [min_eq_right u,max_eq_right l,sub_self,abs_zero]; positivity
    rw [min_eq_left u,max_eq_right (by norm_num : (-1:ℝ) ≤ 1)]
    exact abs_le.mpr ⟨by nlinarith,by nlinarith [sq_nonneg (x-2)]⟩
  simpa only [sq_abs,div_pow,← pow_mul,show 2*2=4 by rfl,show (4:ℝ)^2=16 by norm_num]
    using pow_le_pow_left₀ (abs_nonneg _) h 2

theorem splitTrial (h : Trial N A) (co : ∀ i j, i ≠ j → (N i ∩ N j).card ≤ 2)
    (M P : Mat I) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef) :
    ∃ B : Mat I, (B*M).trace ≤ P.trace ∧ (A-B).IsHermitian ∧
      ∀ i, ∑ j, (A-B) i j ^ 2 ≤ 3/16 := by
  let U := h.herm.eigenvectorUnitary
  let F := Unitary.conjStarAlgAut ℝ _ U
  let x := h.herm.eigenvalues
  let b := fun i => cut (x i)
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
    rw [← tr (B*M),← tr P,map_mul,show F.symm B = diagonal b from F.symm_apply_apply _,trace,trace]
    apply sum_le_sum
    intro i _
    have hp := p.diag_nonneg (i := i)
    have hm := m.diag_nonneg (i := i)
    simp only [Matrix.add_apply,Matrix.sub_apply] at hp hm
    simp only [diag_apply,diagonal_mul]
    have t : |F.symm M i i| ≤ F.symm P i i := abs_le.mpr ⟨by linarith,by linarith⟩
    exact (le_abs_self _).trans (by rw [abs_mul]; exact
      (mul_le_of_le_one_left (abs_nonneg _) (cutBound _)).trans t)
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
    refine le_trans ?_ (div_le_div_of_nonneg_right e (by norm_num : (0:ℝ) ≤ 16))
    rw [sum_div]
    exact sum_le_sum fun k _ => by
      rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_left (tailBound _) (sq_nonneg _)

theorem dual (M P : Mat I) (hm : M.IsHermitian)
    (z : ∀ i j, j ∉ N i → M i j = 0)
    (co : ∀ i j, i ≠ j → (N i ∩ N j).card ≤ 2)
    (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (h : Trial N A) : (A*M).trace ≤ 2*P.trace := by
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
  have upper : sSup S ≤ P.trace + sSup S / 2 := by
    apply csSup_le ⟨_,mem⟩
    rintro _ ⟨Q,q,rfl⟩
    obtain ⟨B,b,s,t⟩ := splitTrial q co M P plus minus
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

theorem sharp [Nonempty I] {M : Mat I} {r : ℕ} (h : PairShell.Sparse M r) (hr : 0 < r)
    (P : Mat I) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (tr : P.trace = Fintype.card I) :
    (∑ i, ∑ j, |M i j|) / ((Fintype.card I:ℝ)*r) ≤ 2 / Real.sqrt r := by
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
  have d := dual M P hm h.zero h.co plus minus q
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
  change _ ≤ 2 / t
  rw [div_le_iff₀ (by positivity),div_mul_eq_mul_div,le_div_iff₀ ht]
  have e := (div_le_iff₀ ht).mp d
  calc
    _ ≤ 2 * (Fintype.card I:ℝ) * t * t := mul_le_mul_of_nonneg_right e ht.le
    _ = _ := by rw [← ht2]; ring
#print axioms rowSq
#print axioms localFourth
#print axioms cutBound
#print axioms tailBound
#print axioms splitTrial
#print axioms dual
#print axioms sharp
end Clip

namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]
theorem strongMatrix [Nonempty D] (A : Matrix (Site D) (Site D) ℝ) (ap : A.PosSemidef)
    (unit : ∀ i, A i i = 1)
    (cap : ∀ i j, |A i j| ≤ 1)
    (zero : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → A i j = 0) :
    (∑ i, ∑ j, |masked A i j|) /
      ((Fintype.card (Site D) : ℝ)*Fintype.card D) ≤ 2 / Real.sqrt (Fintype.card D) := by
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
  exact Clip.sharp sp Fintype.card_pos P p m tr

#print axioms strongMatrix
end Cube
