import Mathlib.Analysis.InnerProductSpace.GramMatrix
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Obelisk.Recovery
open Finset Matrix

namespace PairShell
noncomputable section
variable {I : Type} [Fintype I] [DecidableEq I]

lemma keepTrace (U : unitary (Matrix I I ℝ)) (A : Matrix I I ℝ) :
    (Unitary.conjStarAlgAut ℝ _ (star U) A).trace = A.trace := by
  simp only [Unitary.conjStarAlgAut_apply,Unitary.coe_star,star_star]
  rw [trace_mul_cycle,U.property.2,one_mul]

lemma moment (M : Matrix I I ℝ) (hm : M.IsHermitian) (k : ℕ) :
    (M^k).trace = ∑ i, hm.eigenvalues i ^ k := by
  rw [← keepTrace hm.eigenvectorUnitary,map_pow,
    hm.conjStarAlgAut_star_eigenvectorUnitary,diagonal_pow,trace_diagonal]
  simp

lemma nuclear (M P : Matrix I I ℝ) (hm : M.IsHermitian)
    (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef) :
    ∑ i, |hm.eigenvalues i| ≤ P.trace := by
  let U := hm.eigenvectorUnitary
  let F := Unitary.conjStarAlgAut ℝ _ (star U)
  have pos (A : Matrix I I ℝ) (h : A.PosSemidef) : (F A).PosSemidef := by
    simp only [F,Unitary.conjStarAlgAut_apply,Unitary.coe_star,star_star]; exact h.conjTranspose_mul_mul_same (U : Matrix I I ℝ)
  have a := pos _ plus
  have b := pos _ minus
  have e : F M = diagonal hm.eigenvalues := by
    simpa [F,U] using hm.conjStarAlgAut_star_eigenvectorUnitary
  rw [map_add,e] at a
  rw [map_sub,e] at b
  rw [← keepTrace U P,trace]
  apply sum_le_sum
  intro i _
  have ha := a.diag_nonneg (i := i)
  have hb := b.diag_nonneg (i := i)
  simp only [Matrix.add_apply,Matrix.sub_apply,diagonal_apply_eq] at ha hb
  change |hm.eigenvalues i| ≤ F P i i
  exact abs_le.mpr ⟨by linarith,by linarith⟩

lemma scalar (x b : ℝ) (hb : 0 ≤ b) :
    3*b^2*x^2 ≤ 2*b^3*|x| + x^4 := by
  have z := mul_nonneg (sq_nonneg (|x|-b)) (show 0 ≤ |x|^2+2*b*|x| by positivity)
  have h : 3*b^2*|x|^2 ≤ 2*b^3*|x| + |x|^4 := by linarith only [z]
  simpa [show |x|^4 = x^4 by rw [show (4:ℕ) = 2*2 by decide,pow_mul,pow_mul x,sq_abs]] using h

theorem interpolation (M P : Matrix I I ℝ) (hm : M.IsHermitian)
    (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (n : ℝ) (hn : 0 < n) (tr : P.trace = n) :
    (M^2).trace ^ 3 ≤ n^2 * (M^4).trace := by
  rw [moment M hm 2,moment M hm 4]
  let s := ∑ i, (hm.eigenvalues i)^2
  let b := s/n
  have hb : 0 ≤ b := by unfold b s; positivity
  have a := sum_le_sum (s := univ) fun i _ => scalar (hm.eigenvalues i) b hb
  rw [sum_add_distrib,← mul_sum,← mul_sum] at a
  have h := nuclear M P hm plus minus
  rw [tr] at h
  have t := a.trans (add_le_add (mul_le_mul_of_nonneg_left h (by positivity)) le_rfl)
  have e : s = b*n := (div_mul_cancel₀ s hn.ne').symm
  change 3*b^2*s ≤ 2*b^3*n + _ at t
  change s^3 ≤ _
  rw [e] at t ⊢
  linarith only [mul_le_mul_of_nonneg_left t (sq_nonneg n)]

#print axioms interpolation

lemma energy (M : Matrix I I ℝ) (s : ∀ i j, M i j = M j i) :
    (M^2).trace = ∑ i, ∑ j, (M i j)^2 := by
  rw [sq,trace]
  apply sum_congr rfl
  intro i _
  rw [diag_apply,Matrix.mul_apply]
  exact sum_congr rfl fun j _ => by rw [s j i,sq]

lemma cs (f : I → ℝ) (t : Finset I) (z : ∀ i, i ∉ t → f i = 0) :
    (∑ i, f i)^2 ≤ t.card * ∑ i, (f i)^2 := by
  have h := sum_mul_sq_le_sq_mul_sq univ (fun i => if i ∈ t then (1:ℝ) else 0) f
  have e (i : I) : (if i ∈ t then (1:ℝ) else 0) * f i = f i := by
    by_cases a : i ∈ t <;> simp [a, z]
  simp only [e,ite_pow,one_pow,zero_pow (by decide : 2 ≠ 0),sum_boole] at h
  simpa using h

structure Sparse (M : Matrix I I ℝ) (r : ℕ) where
  nb : I → Finset I
  sym : ∀ i j, M i j = M j i
  cap : ∀ i j, |M i j| ≤ 1
  zero : ∀ i j, j ∉ nb i → M i j = 0
  reg : ∀ i, (nb i).card = r
  co : ∀ i j, i ≠ j → (nb i ∩ nb j).card ≤ 2

variable {M : Matrix I I ℝ} {r : ℕ}
theorem fourth (h : Sparse M r) :
    (M^4).trace ≤ 3*r*(M^2).trace := by
  have sy (i j : I) : (M^2) i j = (M^2) j i := by
    rw [sq,Matrix.mul_apply,Matrix.mul_apply]
    exact sum_congr rfl fun k _ => by rw [h.sym i k,h.sym k j,mul_comm]
  have cap (i j : I) : |(M^2) i j| ≤ ((h.nb i ∩ h.nb j).card : ℝ) := by
    rw [sq,Matrix.mul_apply]
    refine (abs_sum_le_sum_abs ..).trans ?_
    have e (k : I) : |M i k * M k j| ≤ if k ∈ h.nb i ∩ h.nb j then 1 else 0 := by
      rw [h.sym k j]
      split_ifs with a
      · rw [abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) (h.cap _ _)).trans (h.cap _ _)
      · simp only [mem_inter,not_and] at a
        by_cases b : k ∈ h.nb i
        · simp [h.zero _ _ (a b)]
        · simp [h.zero _ _ b]
    simpa only [sum_boole,filter_mem_eq_inter,univ_inter] using sum_le_sum (s := univ) fun k _ => e k
  have step (i j : I) : ((M^2) i j)^2 ≤
      (if i=j then (r:ℝ) * (M^2) i i else 0) + 2 * |(M^2) i j| := by
    split_ifs with a
    · subst j
      have b := cap i i
      rw [inter_self,h.reg] at b
      have e : 0 ≤ (M^2) i i := by
        rw [sq,Matrix.mul_apply]
        exact sum_nonneg fun k _ => by rw [h.sym k i]; exact mul_self_nonneg _
      rw [abs_of_nonneg e] at b
      exact (show ((M^2) i i)^2 ≤ (r:ℝ)*(M^2) i i by nlinarith).trans
        (le_add_of_nonneg_right (by positivity))
    · have b := (cap i j).trans (show ((h.nb i ∩ h.nb j).card : ℝ) ≤ 2 by exact_mod_cast h.co i j a)
      rw [zero_add,← sq_abs,sq]
      exact mul_le_mul_of_nonneg_right b (abs_nonneg _)
  have mass : ∑ i, ∑ j, |(M^2) i j| ≤ (r:ℝ) * (M^2).trace := by
    have e (i j : I) : |(M^2) i j| ≤ ∑ k, |M k i| * |M k j| := by
      rw [sq,Matrix.mul_apply]
      refine (abs_sum_le_sum_abs ..).trans_eq ?_
      exact sum_congr rfl fun k _ => by rw [abs_mul,h.sym i k]
    refine (sum_le_sum fun i _ => sum_le_sum fun j _ => e i j).trans ?_
    simp_rw [show ∀ i, (∑ j, ∑ k, |M k i| * |M k j|) =
       ∑ k, ∑ j, |M k i| * |M k j| from fun i => sum_comm]
    rw [sum_comm,energy M h.sym,mul_sum]
    apply sum_le_sum
    intro k _
    simp only [← mul_sum,← sum_mul]
    have b := cs (fun i => |M k i|) (h.nb k) (fun i a => by simp [h.zero k i a])
    simpa only [h.reg,sq_abs,← sq] using b
  rw [show (4:ℕ) = 2*2 by decide,pow_mul,energy _ sy]
  refine (sum_le_sum fun i _ => sum_le_sum fun j _ => step i j).trans ?_
  simp only [sum_add_distrib,sum_ite_eq,mem_univ,ite_true,← mul_sum]
  unfold Matrix.trace at *
  simp only [diag_apply] at *
  linarith

#print axioms fourth

theorem collapse [Nonempty I] (h : Sparse M r) (hr : 0 < r)
    (P : Matrix I I ℝ) (plus : (P+M).PosSemidef) (minus : (P-M).PosSemidef)
    (tr : P.trace = Fintype.card I) :
    ( (∑ i, ∑ j, |M i j|) / ((Fintype.card I : ℝ)*r))^4 * r ≤ 3 := by
  let n : ℝ := Fintype.card I
  have np : 0 < n := by unfold n; positivity
  have hm : M.IsHermitian := by
    ext i j
    simp [h.sym j i]
  let s := (M^2).trace
  have sp : 0 ≤ s := by unfold s; rw [energy M h.sym]; positivity
  have b : s^3 ≤ n^2*(3*r*s) :=
    (interpolation M P hm plus minus n np tr).trans
      (mul_le_mul_of_nonneg_left (fourth h) (sq_nonneg _))
  have bd : s^2 ≤ 3*r*n^2 := by
    rcases eq_or_lt_of_le sp with hz|hz
    · rw [← hz]; simp; positivity
    apply le_of_mul_le_mul_right _ hz
    linarith only [b]
  have a : (∑ i, ∑ j, |M i j|)^2 ≤ n * (r*s) := by
    refine (cs (fun i => ∑ j, |M i j|) univ (by simp)).trans ?_
    rw [card_univ]
    refine mul_le_mul_of_nonneg_left ?_ np.le
    unfold s
    rw [energy M h.sym,mul_sum]
    apply sum_le_sum
    intro i _
    simpa only [h.reg,sq_abs] using cs (fun j => |M i j|) (h.nb i)
      (fun j e => by simp [h.zero i j e])
  change (_ / (n * (r:ℝ)))^4 * r ≤ (3:ℝ)
  rw [div_pow,div_mul_eq_mul_div,div_le_iff₀ (by positivity),show (4:ℕ) = 2*2 by decide,
    pow_mul]
  calc
    _ ≤ (n * (r*s))^2 * r := by gcongr
    _ = (n*r)^2*s^2*r := by ring
    _ ≤ (n*r)^2*(3*r*n^2)*r := by gcongr
    _ = _ := by ring

#print axioms collapse
end
end PairShell

namespace Cube
open Finset
noncomputable section
variable {D : Type} [DecidableEq D]
abbrev X (D : Type) := D → Bool
def flip (x : X D) (i j : D) := if i=j then !x j else x j
def inc (x y : X D) := ∃ i, flip x i = y
@[simp] lemma twice (x : X D) (i : D) : flip (flip x i) i = x := by
  funext j
  by_cases a : i=j <;> simp [flip,a]
lemma swap (x : X D) (i j : D) : flip (flip x i) j = flip (flip x j) i := by
  funext k
  by_cases a : i=k <;> by_cases b : j=k <;> simp [flip,a,b]
lemma inj (x : X D) : Function.Injective (flip x) := by
  intro i j e
  by_contra a
  have := congrFun e j
  cases b : x j <;> simp [flip,a,b] at this

lemma edgeShape (x y : X D) (i j : D)
    (a : inc x (flip y j)) (b : ¬inc y (flip x i)) :
    ∃ k, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ y = flip (flip x k) j := by
  obtain ⟨k,h⟩ := a
  have e : y = flip (flip x k) j := by rw [h,twice]
  subst y
  refine ⟨k,?_,?_,?_,rfl⟩
  · rintro rfl
    exact b ⟨k,by rw [swap x k i,twice]⟩
  · rintro rfl
    exact b ⟨j,twice _ _⟩
  · rintro rfl
    exact b ⟨i,by simp⟩

variable [Fintype D]
abbrev Site (D : Type) := Bool × X D
def move (x : Site D) (i : D) : Site D := (!x.1,flip x.2 i)
def nb (x : Site D) : Finset (Site D) := univ.image (move x)
theorem regular (x : Site D) : (nb x).card = Fintype.card D := by
  apply Eq.trans (card_image_of_injective _ (show Function.Injective (move x) from
    fun _ _ h => inj x.2 (congrArg Prod.snd h)))
  exact card_univ

omit [Fintype D] in
lemma moveTwice (x : Site D) (i : D) : move (move x i) i = x := by
  simp [move]
theorem codegree (x y : Site D) (ne : x ≠ y) : (nb x ∩ nb y).card ≤ 2 := by
  by_cases z : (nb x ∩ nb y).Nonempty
  · obtain ⟨u,hu⟩ := z
    obtain ⟨a,b⟩ := mem_inter.mp hu
    obtain ⟨i,_,rfl⟩ := mem_image.mp a
    obtain ⟨j,_,e⟩ := mem_image.mp b
    have f : y = move (move x i) j := by rw [← e,moveTwice]
    have ij : i ≠ j := by rintro rfl; exact ne (by rw [f,moveTwice])
    have sub : nb x ∩ nb y ⊆ {move x i,move x j} := by
      intro v hv
      obtain ⟨c,d⟩ := mem_inter.mp hv
      obtain ⟨k,_,rfl⟩ := mem_image.mp c
      obtain ⟨l,_,g⟩ := mem_image.mp d
      by_cases a : k=i
      · simp [a]
      by_cases b : k=j
      · simp [b]
      have h : move (move x i) j = move (move x k) l := by rw [← f,← g,moveTwice]
      have t := congrFun (congrArg Prod.snd h) k
      have r := congrFun (congrArg Prod.snd h) i
      have lk : l ≠ k := by
        rintro rfl
        cases u : x.2 i <;> simp [move,flip,ij.symm,u] at r
      cases u : x.2 k <;> simp [move,flip,Ne.symm a,Ne.symm b,lk,u] at t
    exact (card_le_card sub).trans (by simpa using card_insert_le (move x i) {move x j})
  · simp [not_nonempty_iff_eq_empty.mp z]
#print axioms codegree

def atom (x : X D) (i k : D) (z : Fin 4) : ℝ :=
  (if x k && (z == 0) then -1 else 1) *
    (if k = i then (if z = 0 then 1 else 0) else 1/2)
def row (x : X D) (i : D) (z : D → Fin 4) := ∏ k, atom x i k (z k)
lemma dotRow (x y : X D) (i j : D) :
    (∑ z, row x i z * row y j z) =
    ∏ k, ∑ t, atom x i k t * atom y j k t := by
  simp only [row,← prod_mul_distrib]
  exact (Fintype.prod_sum (fun k t => atom x i k t * atom y j k t)).symm
lemma unitRow (x : X D) (i : D) : ∑ z, row x i z * row x i z = 1 := by
  rw [dotRow]
  apply prod_eq_one
  intro k _
  by_cases a : k=i <;> cases b : x k <;>
    norm_num [Fin.sum_univ_succ,atom,a,b] <;> split <;> norm_num
lemma edgeDot (x y : X D) (i j : D)
    (a : inc x (flip y j)) (b : ¬inc y (flip x i)) :
    ∑ z, row x i z * row y j z = -1/8 := by
  obtain ⟨k,ij,ik,jk,rfl⟩ := edgeShape x y i j a b
  rw [dotRow]
  let f := fun l => ∑ t, atom x i l t * atom (flip (flip x k) j) j l t
  have fi : f i = 1/2 := by
    cases e : x i <;> norm_num [f,Fin.sum_univ_succ,atom,flip,ij,ij.symm,ik.symm,e]
  have fj : f j = -1/2 := by
    cases e : x j <;> norm_num [f,Fin.sum_univ_succ,atom,flip,ij.symm,jk.symm,e]
  have fk : f k = 1/2 := by
    cases e : x k <;> norm_num [f,Fin.sum_univ_succ,atom,flip,ik.symm,jk,jk.symm,e]
  have rest : ∏ l ∈ ((univ.erase i).erase j).erase k, f l = 1 := by
    apply prod_eq_one
    intro l h
    simp only [mem_erase,mem_univ,and_true] at h
    obtain ⟨lk,lj,li⟩ := h
    cases e : x l <;> norm_num [f,Fin.sum_univ_succ,atom,flip,li,lj,lj.symm,lk.symm,e]
  change ∏ l, f l = _
  rw [← mul_prod_erase _ f (mem_univ i),← mul_prod_erase _ f
    (show j ∈ univ.erase i by simp [ij.symm]),← mul_prod_erase _ f
    (show k ∈ (univ.erase i).erase j by simp [ik.symm,jk.symm]),rest,fi,fj,fk]
  norm_num
#print axioms edgeDot

abbrev Col := Fin 2 × Fin 2
def tag (z : Fin 3) : Col := if z=0 then (1,0) else if z=1 then (0,1) else (1,1)
lemma cancel : ∀ z : Col, z+z=0 := by decide
lemma test : ∀ z w : Col, z+w=0 ↔ z=w := by decide
lemma choice2 : ∀ (t : Col) (u v : Fin 3),
    2 ≤ ∑ a : Fin 3, ∑ b : Fin 3, if tag (u+a)+tag (v+b)+t=0 then (1:ℕ) else 0 := by
  decide

def label (c : D → Fin 3) (x : X D) : Col :=
  ∑ i, if x i then tag (c i) else 0

def diff (x y : X D) := univ.filter (fun i => x i ≠ y i)
omit [DecidableEq D] in
lemma addLabel (c : D → Fin 3) (x y : X D) :
    label c x + label c y = ∑ i ∈ diff x y, tag (c i) := by
  unfold label diff
  rw [← sum_add_distrib,sum_filter]
  exact sum_congr rfl fun i _ => by cases x i <;> cases y i <;> simp [cancel]

lemma separate (c : D → Fin 3) (x y : X D) (a : inc x y) : label c x ≠ label c y := by
  obtain ⟨i,rfl⟩ := a
  have e : diff x (flip x i) = {i} := by
    ext j
    by_cases h : i=j
    · subst j; cases b : x i <;> simp [diff,flip]
    · simp [diff,flip,h,Ne.symm h]
  rw [Ne,← test,addLabel,e,sum_singleton]
  exact (show ∀ t : Fin 3, tag t ≠ 0 by decide) _

lemma many (s : Finset D) (i j : D) (hi : i ∈ s) (hj : j ∈ s) (ij : i ≠ j) :
    2 * Fintype.card (D → Fin 3) ≤ 9 *
      ∑ c : D → Fin 3, if (∑ k ∈ s, tag (c k))=0 then (1:ℕ) else 0 := by
  let f := fun c : D → Fin 3 => if (∑ k ∈ s, tag (c k))=0 then (1:ℕ) else 0
  let w := fun (a b : Fin 3) (k : D) => if k=i then a else if k=j then b else 0
  let t := (s.erase i).erase j
  have step (c : D → Fin 3) : 2 ≤ ∑ a : Fin 3, ∑ b : Fin 3, f (c+w a b) := by
    have e (a b : Fin 3) : ∑ k ∈ s, tag ((c+w a b) k) =
        tag (c i+a)+tag (c j+b)+∑ k ∈ t, tag (c k) := by
      rw [← add_sum_erase _ _ hi,← add_sum_erase _ _ (show j ∈ s.erase i by simp [ij.symm,hj])]
      rw [add_assoc]
      have e1 : (c + w a b) i = c i+a := by simp [w]
      have e2 : (c + w a b) j = c j+b := by simp [w,ij.symm]
      rw [e1,e2]
      congr 2
      apply sum_congr rfl
      intro k hk
      simp [w,(mem_erase.mp hk).1,(mem_erase.mp (mem_erase.mp hk).2).1]
    simp only [f,e]
    exact choice2 _ _ _
  have m := sum_le_sum (s := univ) fun c _ => step c
  rw [sum_comm] at m
  have e (a : Fin 3) : ∑ c, ∑ b, f (c+w a b) = ∑ _b : Fin 3, ∑ c, f c := by
    rw [sum_comm]
    exact sum_congr rfl fun b _ => Equiv.sum_comp (Equiv.addRight (w a b)) f
  simp_rw [e] at m
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at m
  change _ ≤ 9 * ∑ c, f c
  omega
#print axioms many

abbrev Seed (D : Type) := (D → Fin 3) × Col
def bucket (x y : X D) : Finset (Seed D) :=
  univ.filter fun u => label u.1 x = u.2 ∧ label u.1 y = u.2
lemma countBucket (x y : X D) :
    (bucket x y).card = ∑ c : D → Fin 3, if (∑ i ∈ diff x y, tag (c i))=0 then (1:ℕ) else 0 := by
  unfold bucket
  have val (s : Finset (Seed D)) : s.card = ∑ _ ∈ s, (1:ℕ) := by simp
  rw [val,sum_filter,Fintype.sum_prod_type]
  apply sum_congr rfl
  intro c _
  simp only [← addLabel,test]
  by_cases h : label c x = label c y
  · simp [h]
  · have e (a : Col) : ¬(label c x = a ∧ label c y = a) :=
      fun t => h (t.1.trans t.2.symm)
    simp [e,h]

lemma freq (x y : X D) (ne : ¬ inc x y) :
    Fintype.card (Seed D) ≤ 18 * (bucket x y).card := by
  rw [countBucket,Fintype.card_prod,show Fintype.card Col = 4 by decide]
  have a : (diff x y).card ≠ 1 := by
    intro h
    obtain ⟨i,t⟩ := card_eq_one.mp h
    apply ne
    refine ⟨i,?_⟩
    funext j
    have e : x j ≠ y j ↔ j=i := by
      simpa [diff] using (show j ∈ diff x y ↔ j=i by rw [t,mem_singleton])
    by_cases b : j=i
    · have z := e.mpr b
      simp only [flip,ite_eq_left b.symm]
      cases h1 : x j <;> cases h2 : y j <;> simp_all
    · simp [flip,Ne.symm b,not_not.mp (mt e.mp b)]
  by_cases b : (diff x y).card = 0
  · simp [card_eq_zero.mp b]; omega
  obtain ⟨i,hi,j,hj,ij⟩ := one_lt_card.mp (show 1 < (diff x y).card by omega)
  have := many _ i j hi hj ij
  omega

section Handles
variable {T U : Type}
def Cert (R : T → T → Prop) (b : ℝ) : Prop :=
  ∃ (K : Type) (_ : Fintype K) (v : T → K → ℝ) (h : K → ℝ),
    (∑ k, h k * h k = b) ∧
    (∀ t, ∑ k, v t k * v t k = 1) ∧
    (∀ t, 1 ≤ ∑ k, h k * v t k) ∧
    (∀ t s, R t s → ∑ k, v t k * v s k = 0)

theorem join {R : T ⊕ U → T ⊕ U → Prop} {a b : ℝ}
    (l : Cert (fun i j => R (.inl i) (.inl j)) a)
    (r : Cert (fun i j => R (.inr i) (.inr j)) b) : Cert R (a+b) := by
  obtain ⟨K,f,v,h,c,n,p,o⟩ := l
  obtain ⟨L,g,w,t,d,m,q,s⟩ := r
  let y : T ⊕ U → K ⊕ L → ℝ :=
    Sum.elim (fun i => Sum.elim (v i) (fun _ => 0))
      (fun j => Sum.elim (fun _ => 0) (w j))
  refine ⟨K ⊕ L,inferInstance,y,Sum.elim h t,?_,?_,?_,?_⟩
  · simp [Fintype.sum_sum_type,c,d]
  · rintro (i|i) <;> simp [y,Fintype.sum_sum_type,n,m]
  · rintro (i|i)
    · simpa [y,Fintype.sum_sum_type] using p i
    · simpa [y,Fintype.sum_sum_type] using q i
  · rintro (i|i) (j|j) e <;> simp [y,Fintype.sum_sum_type]
    · exact o i j e
    · exact s i j e

lemma trivialBlock (R : T → T → Prop) (h : ∀ i j, ¬R i j) : Cert R 1 := by
  exact ⟨Unit,inferInstance,fun _ _ => 1,fun _ => 1,by simp,by simp,by simp,
    fun i j e => (h i j e).elim⟩
end Handles

def conflict (x y z w : X D) : Prop :=
  (inc x w ∧ ¬inc z y) ∨ (inc z y ∧ ¬inc x w)
abbrev Near (D : Type) := X D × D
abbrev Far (D : Type) [DecidableEq D] := {p : X D × X D // ¬inc p.1 p.2}
def close (a b : Near D) := conflict a.1 (flip a.1 a.2) b.1 (flip b.1 b.2)
def remote (a b : Far D) := conflict a.val.1 a.val.2 b.val.1 b.val.2

theorem closeBound : Cert (close (D := D)) 9 := by
  let v := fun (a : Near D) => Sum.elim (fun _ : Unit => (1:ℝ)/3)
    (fun z => (Real.sqrt 8/3)*row a.1 a.2 z)
  let h := Sum.elim (fun _ : Unit => (3:ℝ)) (fun _ : D → Fin 4 => (0:ℝ))
  refine ⟨Unit ⊕ (D → Fin 4),inferInstance,v,h,?_,?_,?_,?_⟩
  · norm_num [Fintype.sum_sum_type,h]
  · intro a
    simp only [v,Fintype.sum_sum_type,Sum.elim_inl,Sum.elim_inr,Fintype.sum_unique]
    simp_rw [mul_mul_mul_comm (Real.sqrt 8/3) _ (Real.sqrt 8/3),← mul_sum,unitRow]
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 8 by norm_num)]
  · intro a
    norm_num [Fintype.sum_sum_type,h,v]
  · intro a b e
    have dot : ∑ z, row a.1 a.2 z * row b.1 b.2 z = -1/8 := by
      rcases e with ⟨u,w⟩|⟨u,w⟩
      · exact edgeDot _ _ _ _ u w
      · simp_rw [mul_comm (row a.1 a.2 _)]; exact edgeDot _ _ _ _ u w
    simp only [v,Fintype.sum_sum_type,Sum.elim_inl,Sum.elim_inr,Fintype.sum_unique]
    simp_rw [mul_mul_mul_comm (Real.sqrt 8/3) _ (Real.sqrt 8/3),← mul_sum,dot]
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 8 by norm_num)]
#print axioms closeBound

section Bucket
variable {T K : Type} [Fintype K] [Nonempty K]
lemma coverBound (R : T → T → Prop) (A : T → Finset K)
    (mass : ∀ t, Fintype.card K ≤ 18*(A t).card)
    (sep : ∀ t u, R t u → ∀ k ∈ A t, k ∉ A u) :
    Cert R 18 := by
  classical
  let n := (Fintype.card K : ℝ)
  have hn : 0 < n := by unfold n; positivity
  let a := fun t => ((A t).card : ℝ)
  have h (t : T) : n ≤ 18*a t := by unfold n a; exact_mod_cast mass t
  have ha (t : T) : 0 < a t := by linarith [h t]
  let v := fun t k => if k ∈ A t then (Real.sqrt (a t))⁻¹ else 0
  let g := fun _ : K => Real.sqrt (18/n)
  refine ⟨K,inferInstance,v,g,?_,?_,?_,?_⟩
  · simp only [g,← sq,Real.sq_sqrt (show 0 ≤ 18/n by positivity),sum_const,card_univ,
      nsmul_eq_mul]
    change n*(18/n) = 18
    field_simp
  · intro t
    simp only [v,← sq,ite_pow,zero_pow (by decide : 2 ≠ 0),← sum_filter,
      filter_mem_eq_inter,univ_inter,sum_const,nsmul_eq_mul,inv_pow,
      Real.sq_sqrt (ha t).le]
    exact mul_inv_cancel₀ (ha t).ne'
  · intro t
    simp only [v,g,mul_ite,mul_zero,← sum_filter,filter_mem_eq_inter,univ_inter,
      sum_const,nsmul_eq_mul]
    change 1 ≤ a t * (Real.sqrt (18/n) * (Real.sqrt (a t))⁻¹)
    have hp := ha t
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,mul_pow,inv_pow,Real.sq_sqrt hp.le,Real.sq_sqrt (by positivity)]
    field_simp
    linarith [h t]
  · intro t u e
    apply sum_eq_zero
    intro k _
    by_cases b : k ∈ A t
    · simp [v,sep t u e k b]
    · simp [v,b]
end Bucket

theorem remoteBound : Cert (remote (D := D)) 18 := by
  apply coverBound _ (fun t => bucket t.val.1 t.val.2) (fun t => freq _ _ t.property)
  rintro t u e k a b
  obtain ⟨c,d⟩ := (mem_filter.mp a).2
  obtain ⟨f,g⟩ := (mem_filter.mp b).2
  rcases e with ⟨i,_⟩|⟨i,_⟩
  · exact separate _ _ _ i (c.trans g.symm)
  · exact separate _ _ _ i (f.trans d.symm)
#print axioms remoteBound

abbrev Inside (D : Type) := X D × X D
abbrev Test (D : Type) [DecidableEq D] := Inside D ⊕ (Inside D ⊕ (Near D ⊕ Far D))

/-- Ordered endpoints for each class, allowing redundant representatives within each side. -/
def ends : Test D → Site D × Site D
  | .inl (x,y) => ((false,x),(false,y))
  | .inr (.inl (x,y)) => ((true,x),(true,y))
  | .inr (.inr (.inl (x,i))) => ((false,x),(true,flip x i))
  | .inr (.inr (.inr t)) => ((false,t.val.1),(true,t.val.2))

def adjacent (x y : Site D) := x.1 ≠ y.1 ∧ inc x.2 y.2
def xorP (a b : Prop) := (a ∧ ¬b) ∨ (b ∧ ¬a)
def anti (x y : Site D × Site D) :=
  xorP (xorP (adjacent x.1 y.1) (adjacent x.1 y.2))
    (xorP (adjacent x.2 y.1) (adjacent x.2 y.2))

omit [Fintype D] in
lemma incSym (x y : X D) : inc x y ↔ inc y x := by
  constructor <;> rintro ⟨i,rfl⟩ <;> exact ⟨i,twice _ _⟩
omit [Fintype D] in
lemma mixed (x y z w : X D) :
    anti ((false,x),(true,y)) ((false,z),(true,w)) ↔ conflict x y z w := by
  simp [anti,xorP,adjacent,conflict,incSym y z]

omit [Fintype D] in
lemma exhaustive (x y : X D) : ∃ t : Test D, ends t = ((false,x),(true,y)) := by
  by_cases a : inc x y
  · obtain ⟨i,rfl⟩ := a
    exact ⟨.inr (.inr (.inl (x,i))),rfl⟩
  · exact ⟨.inr (.inr (.inr ⟨(x,y),a⟩)),rfl⟩

theorem vectorCertificate :
    Cert (fun i j : Test D => anti (ends i) (ends j)) 29 := by
  rw [show (29:ℝ) = 1 + (1 + (9+18)) by norm_num]
  apply join
  · apply trivialBlock; rintro ⟨_,_⟩ ⟨_,_⟩; simp [ends,anti,xorP,adjacent]
  apply join
  · apply trivialBlock; rintro ⟨_,_⟩ ⟨_,_⟩; simp [ends,anti,xorP,adjacent]
  apply join
  · have e : (fun i j : Near D => anti (ends (.inr (.inr (.inl i))))
        (ends (.inr (.inr (.inl j))))) = close := by
      funext i j
      exact propext (mixed _ _ _ _)
    rw [e]
    exact closeBound
  · have e : (fun i j : Far D => anti (ends (.inr (.inr (.inr i))))
        (ends (.inr (.inr (.inr j))))) = remote := by
      funext i j
      exact propext (mixed _ _ _ _)
    rw [e]
    exact remoteBound
#print axioms vectorCertificate

def masked (A : Matrix (Site D) (Site D) ℝ) : Matrix (Site D) (Site D) ℝ :=
  Matrix.of fun i j => if i.1 = j.1 then 0 else A i j

theorem matrixBound [Nonempty D] (A : Matrix (Site D) (Site D) ℝ) (ap : A.PosSemidef)
    (unit : ∀ i, A i i = 1)
    (cap : ∀ i j, |A i j| ≤ 1)
    (zero : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → A i j = 0) :
    ((∑ i, ∑ j, |masked A i j|) /
      ((Fintype.card (Site D) : ℝ)*Fintype.card D))^4 * Fintype.card D ≤ 3 := by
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
  exact PairShell.collapse sp Fintype.card_pos P p m tr

#print axioms matrixBound

section Quantum
variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
open scoped RealInnerProductSpace
theorem quantum [Nonempty D] (T : Site D → E → E)
    (iso : ∀ i x, ‖T i x‖ = ‖x‖)
    (adj : ∀ i x y, ⟪T i x,y⟫ = (if i.1 then (-1:ℝ) else 1) * ⟪x,T i y⟫)
    (comm : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → ∀ u, T i (T j u) = T j (T i u))
    (u : E) (hu : ‖u‖ = 1) :
    ((∑ i, ∑ j, |if i.1 = j.1 then 0 else ⟪T i u,T j u⟫|) /
      ((Fintype.card (Site D) : ℝ)*Fintype.card D))^4 * Fintype.card D ≤ 3 := by
  let v := fun i => T i u
  have b (i : Site D) : ‖v i‖ = 1 := (iso i u).trans hu
  apply matrixBound (gram ℝ v) (posSemidef_gram ℝ v)
  · intro i
    simp [gram_apply,b]
  · intro i j
    simpa [b] using abs_real_inner_le_norm (v i) (v j)
  · intro i j a e
    change ⟪T i u,T j u⟫ = 0
    have x := adj i u (T j u)
    rw [comm i j a e u] at x
    have y := adj j u (T i u)
    rw [real_inner_comm (T i u)] at y
    have s : (if i.1 then (-1:ℝ) else 1) = -(if j.1 then (-1:ℝ) else 1) := by
      exact (show ∀ b c : Bool, b ≠ c → (if b then (-1:ℝ) else 1) = -(if c then (-1:ℝ) else 1) by intro b c; cases b <;> cases c <;> simp) _ _ a
    rw [s] at x
    linarith only [x,y]
#print axioms quantum
end Quantum

omit [Fintype D] in
theorem allPairs (a b : Site D) :
    ∃ t : Test D, ends t = (a,b) ∨ ends t = (b,a) := by
  rcases a with ⟨a,x⟩
  rcases b with ⟨b,y⟩
  cases a <;> cases b
  · exact ⟨.inl (x,y),Or.inl rfl⟩
  · obtain ⟨t,e⟩ := exhaustive x y
    exact ⟨t,Or.inl e⟩
  · obtain ⟨t,e⟩ := exhaustive y x
    exact ⟨t,Or.inr e⟩
  · exact ⟨.inr (.inl (x,y)),Or.inl rfl⟩

theorem Wfloor {L : Type} [Fintype L] (q : L → Test D) (w : L → ℝ)
    (pos : ∀ i, 0 ≤ w i) (total : ∑ i, w i = 1) :
    ∃ (K : Type) (_ : Fintype K) (v : L → K → ℝ),
      (∀ i, ∑ k, v i k * v i k = 1) ∧
      (∀ i j, anti (ends (q i)) (ends (q j)) → ∑ k, v i k * v j k = 0) ∧
      1 ≤ 29 * ∑ k, (∑ i, w i * v i k)^2 := by
  obtain ⟨K,f,v,h,b,n,p,o⟩ := vectorCertificate (D := D)
  refine ⟨K,f,fun i => v (q i),fun i => n _,fun i j => o _ _,?_⟩
  let u := fun k => ∑ i, w i * v (q i) k
  have t : 1 ≤ ∑ k, h k * u k := by
    unfold u
    simp only [mul_sum]
    rw [sum_comm]
    apply total.symm.le.trans
    apply sum_le_sum
    intro i _
    simp_rw [← mul_assoc,mul_comm (h _) (w i),mul_assoc,← mul_sum]
    exact le_mul_of_one_le_right (pos i) (p _)
  have a := sum_mul_sq_le_sq_mul_sq univ h u
  have e : ∑ k, (h k)^2 = 29 := by simpa only [sq] using b
  rw [e] at a
  exact (show (1:ℝ) ≤ (∑ k, h k * u k)^2 by nlinarith).trans a

#print axioms Wfloor
#print axioms allPairs
#print axioms Obelisk.recovery_iff_constant_on_fibres
end
end Cube

namespace Cube
open scoped RealInnerProductSpace
variable {D E : Type} [DecidableEq D] [Fintype D] [Nonempty D]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Either orientation of every incident pair may carry its own sign.
This also covers the antisymmetric choice which counts each unordered edge twice. -/
theorem signedEstimate (T : Site D → E → E)
    (iso : ∀ i x, ‖T i x‖ = ‖x‖)
    (adj : ∀ i x y, ⟪T i x,y⟫ = (if i.1 then (-1:ℝ) else 1) * ⟪x,T i y⟫)
    (comm : ∀ i j, i.1 ≠ j.1 → ¬inc i.2 j.2 → ∀ u, T i (T j u) = T j (T i u))
    (u : E) (hu : ‖u‖ = 1) (s : Site D → Site D → ℝ)
    (sgn : ∀ i j, |s i j| ≤ 1) :
    (|∑ i, ∑ j ∈ nb i, s i j * ⟪u,T i (T j u)⟫| /
     ((Fintype.card (Site D) : ℝ)*Fintype.card D))^4 * Fintype.card D ≤ 3 := by
  refine le_trans ?_ (quantum T iso adj comm u hu)
  apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
  apply pow_le_pow_left₀ (by positivity)
  apply div_le_div_of_nonneg_right _ (by positivity)
  refine (abs_sum_le_sum_abs ..).trans (sum_le_sum fun i _ => ?_)
  refine (abs_sum_le_sum_abs ..).trans ?_
  let f := fun j : Site D => |if i.1 = j.1 then (0:ℝ) else ⟪T i u,T j u⟫|
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (f := f) (subset_univ (nb i))
    (fun _ _ _ => abs_nonneg _))
  apply sum_le_sum
  intro j h
  have e : i.1 ≠ j.1 := by
    obtain ⟨k,_,rfl⟩ := mem_image.mp h
    simp [move]
  unfold f
  rw [ite_eq_right e,adj,abs_mul,abs_mul]
  have a : |if i.1 then (-1:ℝ) else 1| = 1 := by split <;> norm_num
  rw [a,one_mul]
  exact mul_le_of_le_one_left (abs_nonneg _) (sgn _ _)

omit [DecidableEq D] [Nonempty D] in
theorem threshold (k : ℕ) (hk : 3*k^4 ≤ Fintype.card D) (t : ℝ)
    (a : t^4 * Fintype.card D ≤ 3) : (k:ℝ)*t ≤ 1 := by
  have b : 3*(k:ℝ)^4 ≤ Fintype.card D := by exact_mod_cast hk
  have h : ((k:ℝ)*t)^4 ≤ 1 := by
    rw [mul_pow]
    linarith only [a,mul_le_mul_of_nonneg_left b (show 0 ≤ t^4 by positivity)]
  by_contra! e
  exact (one_lt_pow₀ e (by decide : 4 ≠ 0)).not_ge h
#print axioms signedEstimate
#print axioms threshold
end Cube
