import Mathlib
/-! # The words of two charge planes as real matrices, and a comparison with Einstein's equation at one point. Lean 4.15.0, Mathlib v4.15.0.
Agent-written, Dec 26, 2026; explanations rewritten Dec 27. L k is a charged word of the first plane, R k of the second (F8, step 28).
Sections 3, 4 and the fluid compare with physics. Nothing in the chain rests on them. -/
open Matrix
namespace Gravity
section words
variable (K : Type*) [Field K]
abbrev M := Matrix (Fin 4) (Fin 4) K
def L : Fin 3 → M K := ![!![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0], !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0], !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0]]
def R : Fin 3 → M K := ![!![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0], !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0], !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]]
variable {K} in
theorem mul4 (a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K) :
    !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] * !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1] =
    !![a*a1+b*e1+c*i1+d*m1, a*b1+b*f1+c*j1+d*n1, a*c1+b*g1+c*k1+d*o1, a*d1+b*h1+c*l1+d*p1;
       e*a1+f*e1+g*i1+h*m1, e*b1+f*f1+g*j1+h*n1, e*c1+f*g1+g*k1+h*o1, e*d1+f*h1+g*l1+h*p1;
       i*a1+j*e1+k*i1+l*m1, i*b1+j*f1+k*j1+l*n1, i*c1+j*g1+k*k1+l*o1, i*d1+j*h1+k*l1+l*p1;
       m*a1+n*e1+o*i1+p*m1, m*b1+n*f1+o*j1+p*n1, m*c1+n*g1+o*k1+p*o1, m*d1+n*h1+o*l1+p*p1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rw [Matrix.mul_apply, Fin.sum_univ_four] <;> rfl
theorem one4 : (1 : M K) = !![1,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
variable {K} in
theorem neg4 (a b c d e f g h i j k l m n o p : K) : -!![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![-a,-b,-c,-d; -e,-f,-g,-h; -i,-j,-k,-l; -m,-n,-o,-p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
variable {K} in
theorem add4 (a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K) :
    !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] + !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1] =
    !![a+a1,b+b1,c+c1,d+d1; e+e1,f+f1,g+g1,h+h1; i+i1,j+j1,k+k1,l+l1; m+m1,n+n1,o+o1,p+p1] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
variable {K} in
theorem smul4 (s a b c d e f g h i j k l m n o p : K) : s • !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![s*a,s*b,s*c,s*d; s*e,s*f,s*g,s*h; s*i,s*j,s*k,s*l; s*m,s*n,s*o,s*p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
omit [Field K] in
variable {K} in
theorem ext4 {a b c d e f g h i j k l m n o p a1 b1 c1 d1 e1 f1 g1 h1 i1 j1 k1 l1 m1 n1 o1 p1 : K} (q1 : a=a1) (q2 : b=b1) (q3 : c=c1) (q4 : d=d1) (q5 : e=e1) (q6 : f=f1) (q7 : g=g1) (q8 : h=h1) (q9 : i=i1) (q10 : j=j1) (q11 : k=k1) (q12 : l=l1) (q13 : m=m1) (q14 : n=n1) (q15 : o=o1) (q16 : p=p1) :
    !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p] = !![a1,b1,c1,d1; e1,f1,g1,h1; i1,j1,k1,l1; m1,n1,o1,p1] := by
  subst_vars; rfl
theorem L0 : L K 0 = !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0] := rfl
theorem L1 : L K 1 = !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0] := rfl
theorem L2 : L K 2 = !![0,0,0,-1; 0,0,-1,0; 0,1,0,0; 1,0,0,0] := rfl
theorem R0 : R K 0 = !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0] := rfl
theorem R1 : R K 1 = !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0] := rfl
theorem R2 : R K 2 = !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0] := rfl
/-- each charged word squares to -1 (step 23); two of one plane are other; words of different planes are silent -/
theorem charged_sq (i : Fin 3) : L K i * L K i = -1 ∧ R K i * R K i = -1 := by
  fin_cases i <;> constructor <;> simp [L0, L1, L2, R0, R1, R2, mul4, one4, neg4]
theorem other_inside (i j : Fin 3) (h : i ≠ j) : L K i * L K j = -(L K j * L K i) ∧ R K i * R K j = -(R K j * R K i) := by
  fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | (constructor <;> simp [L0, L1, L2, R0, R1, R2, mul4, neg4])
theorem silent_across (i j : Fin 3) : L K i * R K j = R K j * L K i := by
  fin_cases i <;> fin_cases j <;> simp [L0, L1, L2, R0, R1, R2, mul4]
/-- a table: t on the empty word, c i j on the uncharged word "charge i of the first plane with charge j of the second" -/
def table (t : K) (c : Fin 3 → Fin 3 → K) : M K := t • (1 : M K) + ∑ i, ∑ j, c i j • (L K i * R K j)
theorem table_entries (t : K) (c : Fin 3 → Fin 3 → K) : table K t c =
    !![t - c 0 0 - c 1 1 - c 2 2, c 1 2 - c 2 1, c 2 0 - c 0 2, c 0 1 - c 1 0;
       c 1 2 - c 2 1, t - c 0 0 + c 1 1 + c 2 2, -c 0 1 - c 1 0, -c 0 2 - c 2 0;
       c 2 0 - c 0 2, -c 0 1 - c 1 0, t + c 0 0 - c 1 1 + c 2 2, -c 1 2 - c 2 1;
       c 0 1 - c 1 0, -c 0 2 - c 2 0, -c 1 2 - c 2 1, t + c 0 0 + c 1 1 - c 2 2] := by
  simp only [table, Fin.sum_univ_three, L0, L1, L2, R0, R1, R2, mul4, smul4, add4, one4]
  apply ext4 <;> ring
end words

variable {K : Type*} [Field K] [CharZero K]
/-- **1. The six charged words span the antisymmetric matrices** (the directions of turning in four dimensions): each one is a sum of them. -/
theorem charged_words_are_turns (A : M K) (h : Aᵀ = -A) : ∃ a b : Fin 3 → K, A = ∑ i, (a i • L K i + b i • R K i) := by
  have e : ∀ i j, A j i = -A i j := fun i j => by have := congrFun (congrFun h i) j; simpa using this
  have d : ∀ i, A i i = 0 := fun i => by have := e i i; have : (2 : K) * A i i = 0 := by linear_combination this
                                         simpa using this
  refine ⟨![(A 1 0 + A 3 2) / 2, (A 2 0 - A 3 1) / 2, (A 3 0 + A 2 1) / 2], ![(A 1 0 - A 3 2) / 2, (A 2 0 + A 3 1) / 2, (A 3 0 - A 2 1) / 2], ?_⟩
  simp only [Fin.sum_univ_three, L0, L1, L2, R0, R1, R2, smul4, add4]
  ext a b
  fin_cases a <;> fin_cases b <;> simp [d, e 1 0, e 2 0, e 3 0, e 2 1, e 3 1, e 3 2] <;> ring
/-- **2. The empty word and the nine uncharged words span the symmetric matrices,** each in one way; the nine alone, those with trace 0. -/
theorem uncharged_words_are_symmetric (S : M K) (h : Sᵀ = S) : ∃ t c, S = table K t c := by
  have e : ∀ i j, S j i = S i j := fun i j => congrFun (congrFun h i) j
  refine ⟨(S 0 0 + S 1 1 + S 2 2 + S 3 3) / 4,
    ![![(S 2 2 + S 3 3 - S 0 0 - S 1 1) / 4, (S 0 3 - S 1 2) / 2, (-S 0 2 - S 1 3) / 2],
      ![(-S 0 3 - S 1 2) / 2, (S 1 1 + S 3 3 - S 0 0 - S 2 2) / 4, (S 0 1 - S 2 3) / 2],
      ![(S 0 2 - S 1 3) / 2, (-S 0 1 - S 2 3) / 2, (S 1 1 + S 2 2 - S 0 0 - S 3 3) / 4]], ?_⟩
  rw [table_entries]
  ext a b
  fin_cases a <;> fin_cases b <;> simp [e 0 1, e 0 2, e 0 3, e 1 2, e 1 3, e 2 3] <;> ring
omit [CharZero K] in
theorem table_symmetric (t : K) (c) : (table K t c)ᵀ = table K t c := by
  rw [table_entries]; ext a b; fin_cases a <;> fin_cases b <;> simp
omit [CharZero K] in
theorem table_trace (t : K) (c) : (table K t c).trace = 4 * t := by
  rw [table_entries, Matrix.trace, Fin.sum_univ_four]; simp; ring
theorem table_unique (t t' : K) (c c') (h : table K t c = table K t' c') : t = t' ∧ c = c' := by
  rw [table_entries, table_entries] at h
  have e := fun i j => congrFun (congrFun h i) j
  have h00 := e 0 0; have h11 := e 1 1; have h22 := e 2 2; have h33 := e 3 3
  have h01 := e 0 1; have h02 := e 0 2; have h03 := e 0 3; have h12 := e 1 2; have h13 := e 1 3; have h23 := e 2 3
  simp at h00 h11 h22 h33 h01 h02 h03 h12 h13 h23
  have two : (2 : K) ≠ 0 := two_ne_zero
  have four : (4 : K) ≠ 0 := (by norm_num)
  refine ⟨mul_left_cancel₀ four (by linear_combination h00 + h11 + h22 + h33), ?_⟩
  funext i j
  fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
  · exact mul_left_cancel₀ four (by linear_combination h22 + h33 - h00 - h11)
  · exact mul_left_cancel₀ two (by linear_combination h03 - h12)
  · exact mul_left_cancel₀ two (by linear_combination -h02 - h13)
  · exact mul_left_cancel₀ two (by linear_combination -h03 - h12)
  · exact mul_left_cancel₀ four (by linear_combination h11 + h33 - h00 - h22)
  · exact mul_left_cancel₀ two (by linear_combination h01 - h23)
  · exact mul_left_cancel₀ two (by linear_combination h02 - h13)
  · exact mul_left_cancel₀ two (by linear_combination -h01 - h23)
  · exact mul_left_cancel₀ four (by linear_combination h11 + h22 - h00 - h33)

/-! ## 3. A table of pairs of charged words, fused. In physics such a table is curvature and its contraction is Ricci. Any size, any metric g. -/
section contraction
variable {n ι : Type*} [Fintype n] [DecidableEq n] [Fintype ι]
/-- a table of pairs of charged words (in physics: curvature with lower indices), built from words w and a table k -/
def riem (g : Matrix n n K) (w : ι → Matrix n n K) (k : ι → ι → K) (a b p q : n) : K :=
  ∑ A, ∑ B, k A B * (g * w A) a b * (g * w B) p q
/-- Ricci: contract the first and third index with the inverse metric h -/
def ricci (g h : Matrix n n K) (w : ι → Matrix n n K) (k : ι → ι → K) : Matrix n n K :=
  Matrix.of fun b q => ∑ a, ∑ p, h a p * riem g w k a b p q
omit [CharZero K] in
/-- **Ricci is fusion:** Ric = -g · Σ k(A,B) · (A then B). -/
theorem ricci_is_fusion (g h : Matrix n n K) (hg : h * g = 1) (w : ι → Matrix n n K) (hw : ∀ A, (g * w A)ᵀ = -(g * w A)) (k) :
    ricci g h w k = -(g * ∑ A, ∑ B, k A B • (w A * w B)) := by
  have one : ∀ A B, (g * w A)ᵀ * h * (g * w B) = -(g * (w A * w B)) := by
    intro A B
    rw [hw, neg_mul, neg_mul, Matrix.mul_assoc (g * w A) h, ← Matrix.mul_assoc h g, hg, Matrix.one_mul, Matrix.mul_assoc]
  have two : ∀ A B b q, ∑ a, ∑ p, h a p * ((g * w A) a b * (g * w B) p q) = -((g * (w A * w B)) b q) := by
    intro A B b q
    rw [← Matrix.neg_apply, ← one, Matrix.mul_apply]
    simp only [Matrix.mul_apply (M := (g * w A)ᵀ), Matrix.transpose_apply, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun a _ => by ring
  ext b q
  simp only [ricci, riem, Matrix.of_apply, Matrix.neg_apply, Finset.mul_sum, Matrix.mul_sum, Matrix.sum_apply, Matrix.mul_smul, Matrix.smul_apply, smul_eq_mul]
  calc ∑ a, ∑ p, ∑ A, ∑ B, h a p * (k A B * (g * w A) a b * (g * w B) p q)
      = ∑ A, ∑ B, ∑ a, ∑ p, h a p * (k A B * (g * w A) a b * (g * w B) p q) := by
        rw [Finset.sum_congr rfl fun a _ => Finset.sum_comm, Finset.sum_comm]
        refine Finset.sum_congr rfl fun A _ => ?_
        rw [Finset.sum_congr rfl fun a _ => Finset.sum_comm, Finset.sum_comm]
    _ = ∑ A, ∑ B, -(k A B * (g * (w A * w B)) b q) := by
        refine Finset.sum_congr rfl fun A _ => Finset.sum_congr rfl fun B _ => ?_
        rw [← mul_neg, ← two, Finset.mul_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun p _ => by ring
    _ = _ := by simp only [Finset.sum_neg_distrib]
end contraction

/-- the fusion of a table with own parts a, b and cross part c (a, b symmetric, c counted both ways) -/
def fused (a b c : Fin 3 → Fin 3 → K) : M K :=
  ∑ i, ∑ j, (a i j • (L K i * L K j) + b i j • (R K i * R K j) + c i j • (L K i * R K j) + c i j • (R K j * L K i))
/-- **4. What fusion keeps.** The part inside each plane leaves only its trace. The part across the planes comes through whole. -/
theorem fused_is_table (a b c : Fin 3 → Fin 3 → K) (ha : ∀ i j, a i j = a j i) (hb : ∀ i j, b i j = b j i) :
    fused a b c = table K (-(∑ i, a i i) - ∑ i, b i i) (fun i j => 2 * c i j) := by
  have own : ∀ (w : Fin 3 → M K) (a : Fin 3 → Fin 3 → K), (∀ i, w i * w i = -1) → (∀ i j, i ≠ j → w i * w j = -(w j * w i)) →
      (∀ i j, a i j = a j i) → ∑ i, ∑ j, a i j • (w i * w j) = (-∑ i, a i i) • (1 : M K) := by
    intro w a sq an sy
    simp only [Fin.sum_univ_three, sq, an 1 0 (by decide), an 2 0 (by decide), an 2 1 (by decide), sy 1 0, sy 2 0, sy 2 1]
    module
  have e1 := own (L K) a (fun i => (charged_sq K i).1) (fun i j h => (other_inside K i j h).1) ha
  have e2 := own (R K) b (fun i => (charged_sq K i).2) (fun i j h => (other_inside K i j h).2) hb
  have e3 : ∑ i, ∑ j, (2 * c i j) • (L K i * R K j) = (2 : K) • ∑ i, ∑ j, c i j • (L K i * R K j) := by
    simp only [Finset.smul_sum, smul_smul]
  simp only [fused, Finset.sum_add_distrib, e1, e2, table, ← silent_across, e3]
  module
/-- **5.** The fused table is a multiple of the metric exactly when no entry joins the two planes. (In physics: Einstein's equation for empty
space, any Λ.) -/
theorem einstein_iff_silent (a b c : Fin 3 → Fin 3 → K) (ha : ∀ i j, a i j = a j i) (hb : ∀ i j, b i j = b j i) :
    (∃ l : K, fused a b c = l • (1 : M K)) ↔ ∀ i j, c i j = 0 := by
  have z : ∀ l : K, l • (1 : M K) = table K l (fun _ _ => 0) := fun l => by simp [table]
  rw [fused_is_table a b c ha hb]
  constructor
  · rintro ⟨l, h⟩ i j
    rw [z] at h
    have := congrFun (congrFun (table_unique _ _ _ _ h).2 i) j
    simpa using this
  · intro h
    refine ⟨-(∑ i, a i i) - ∑ i, b i i, ?_⟩
    rw [z]; exact congrArg (table K _) (by funext i j; rw [h, mul_zero])
/-- **6. What fusion hides:** the trace-free parts inside each plane (5 + 5 numbers; in physics, the Weyl part). -/
theorem weyl_is_hidden (a b c a' b' : Fin 3 → Fin 3 → K) (ha : ∀ i j, a i j = a j i) (hb : ∀ i j, b i j = b j i)
    (ha' : ∀ i j, a' i j = a' j i) (hb' : ∀ i j, b' i j = b' j i) (ta : ∑ i, a i i = ∑ i, a' i i) (tb : ∑ i, b i i = ∑ i, b' i i) :
    fused a b c = fused a' b' c := by
  rw [fused_is_table a b c ha hb, fused_is_table a' b' c ha' hb', ta, tb]

/-! ## 7. A full silent set of two planes (step 66): all three meanings matched, L k · R k = -1 for k = 0, 1, 2. It leaves one direction of the
four alone: the first. -/
/-- the direction that a full silent set leaves alone, as a projection -/
def fullSet : M K := (1 / 4 : K) • (1 - ∑ k, L K k * R K k)
/-- **a full silent set of two planes leaves one direction out of four alone** -/
theorem full_set_is_one_direction : (fullSet : M K) = !![1,0,0,0; 0,0,0,0; 0,0,0,0; 0,0,0,0] := by
  have : (fullSet : M K) = table K (1 / 4) (fun i j => if i = j then -(1 / 4) else 0) := by
    simp only [fullSet, table, Fin.sum_univ_three]; simp; module
  rw [this, table_entries]
  apply ext4 <;> simp <;> norm_num
/-- **8.** 1 - 2·fullSet = diag(-1, 1, 1, 1) = half of (the empty word + its three matched members). -/
theorem metric_is_full_set : (1 : M K) - (2 : K) • fullSet = !![-1,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1] ∧
    (1 : M K) - (2 : K) • fullSet = (1 / 2 : K) • (1 + ∑ k, L K k * R K k) := by
  constructor
  · rw [full_set_is_one_direction, one4, smul4, sub_eq_add_neg, neg4, add4]; norm_num
  · simp only [fullSet]; module
/-- one member alone cannot do it: any uncharged word squares to 1 with trace 0, so it splits four directions 2 and 2 -/
theorem one_member_splits_two_two (i j : Fin 3) : (L K i * R K j) * (L K i * R K j) = 1 ∧ (L K i * R K j).trace = 0 := by
  constructor
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc (R K j), ← silent_across, Matrix.mul_assoc (L K i), (charged_sq K j).2, ← Matrix.mul_assoc, (charged_sq K i).1]; simp
  · have : L K i * R K j = table K 0 (fun a b => if a = i ∧ b = j then 1 else 0) := by
      fin_cases i <;> fin_cases j <;> simp [table, Fin.sum_univ_three]
    rw [this, table_trace, mul_zero]
/-- **9.** A comparison with physics: Ellis's perfect fluid (density r, pressure p, at rest) is the empty word plus the three matched members,
with strength r + p. With r + p = 0 only the empty word is left. -/
theorem fluid_is_full_set (r p : K) : !![-r,0,0,0; 0,p,0,0; 0,0,p,0; 0,0,0,p] =
    table K ((3 * p - r) / 4) (fun i j => if i = j then (r + p) / 4 else 0) := by
  rw [table_entries]; simp only [Fin.isValue]
  apply ext4 <;> simp <;> ring
end Gravity

/-! ## 10. Over ℂ turn the first direction by i. The same words are then antisymmetric for diag(-1,1,1,1). -/
namespace Real31
open Gravity
noncomputable def D : M ℂ := !![Complex.I,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1]
noncomputable def D' : M ℂ := !![-Complex.I,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1]
noncomputable def eta : M ℂ := !![-1,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,1]
theorem inv : D * D' = 1 ∧ D' * D = 1 := by
  constructor <;> simp only [D, D', mul4, one4] <;> simp
noncomputable def U (k : Fin 3) : M ℂ := D' * L ℂ k * D
noncomputable def W (k : Fin 3) : M ℂ := D' * R ℂ k * D
theorem t4 (a b c d e f g h i j k l m n o p : ℂ) : !![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p]ᵀ = !![a,e,i,m; b,f,j,n; c,g,k,o; d,h,l,p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
theorem c4 (a b c d e f g h i j k l m n o p : ℂ) : (!![a,b,c,d; e,f,g,h; i,j,k,l; m,n,o,p]).map (starRingEnd ℂ) =
    !![star a,star b,star c,star d; star e,star f,star g,star h; star i,star j,star k,star l; star m,star n,star o,star p] := by
  ext x y; fin_cases x <;> fin_cases y <;> rfl
theorem U0 : U 0 = !![0,Complex.I,0,0; Complex.I,0,0,0; 0,0,0,-1; 0,0,1,0] := by
  simp only [U, D, D', L0, mul4]; apply ext4 <;> simp
theorem U1 : U 1 = !![0,0,Complex.I,0; 0,0,0,1; Complex.I,0,0,0; 0,-1,0,0] := by
  simp only [U, D, D', L1, mul4]; apply ext4 <;> simp
theorem U2 : U 2 = !![0,0,0,Complex.I; 0,0,-1,0; 0,1,0,0; Complex.I,0,0,0] := by
  simp only [U, D, D', L2, mul4]; apply ext4 <;> simp
theorem W0 : W 0 = !![0,Complex.I,0,0; Complex.I,0,0,0; 0,0,0,1; 0,0,-1,0] := by
  simp only [W, D, D', R0, mul4]; apply ext4 <;> simp
theorem W1 : W 1 = !![0,0,Complex.I,0; 0,0,0,-1; Complex.I,0,0,0; 0,1,0,0] := by
  simp only [W, D, D', R1, mul4]; apply ext4 <;> simp
theorem W2 : W 2 = !![0,0,0,Complex.I; 0,0,1,0; 0,-1,0,0; Complex.I,0,0,0] := by
  simp only [W, D, D', R2, mul4]; apply ext4 <;> simp
/-- they are antisymmetric for diag(-1,1,1,1) -/
theorem turns_of_eta (k : Fin 3) : (eta * U k)ᵀ = -(eta * U k) ∧ (eta * W k)ᵀ = -(eta * W k) := by
  fin_cases k
  · show (eta * U 0)ᵀ = -(eta * U 0) ∧ (eta * W 0)ᵀ = -(eta * W 0)
    rw [U0, W0, eta, mul4, mul4, t4, t4, neg4, neg4]; constructor <;> apply ext4 <;> simp
  · show (eta * U 1)ᵀ = -(eta * U 1) ∧ (eta * W 1)ᵀ = -(eta * W 1)
    rw [U1, W1, eta, mul4, mul4, t4, t4, neg4, neg4]; constructor <;> apply ext4 <;> simp
  · show (eta * U 2)ᵀ = -(eta * U 2) ∧ (eta * W 2)ᵀ = -(eta * W 2)
    rw [U2, W2, eta, mul4, mul4, t4, t4, neg4, neg4]; constructor <;> apply ext4 <;> simp
/-- **the two planes are each other's mirror image:** conjugation carries one to minus the other -/
theorem mirror (k : Fin 3) : (U k).map (starRingEnd ℂ) = -(W k) := by
  fin_cases k
  · show (U 0).map _ = -(W 0); rw [U0, W0, c4, neg4]; apply ext4 <;> simp
  · show (U 1).map _ = -(W 1); rw [U1, W1, c4, neg4]; apply ext4 <;> simp
  · show (U 2).map _ = -(W 2); rw [U2, W2, c4, neg4]; apply ext4 <;> simp
/-- the fused curvature in the real signature -/
noncomputable def fused31 (a b c : Fin 3 → Fin 3 → ℂ) : M ℂ :=
  ∑ i, ∑ j, (a i j • (U i * U j) + b i j • (W i * W j) + c i j • (U i * W j) + c i j • (W j * U i))
theorem fused31_eq (a b c) : fused31 a b c = D' * fused a b c * D := by
  have k : ∀ X Y : M ℂ, (D' * X * D) * (D' * Y * D) = D' * (X * Y) * D := by
    intro X Y
    calc (D' * X * D) * (D' * Y * D) = D' * X * (D * D') * Y * D := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [inv.1, Matrix.mul_one]; simp only [Matrix.mul_assoc]
  simp only [fused31, fused, U, W, k, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]
/-- **5 again, for diag(-1,1,1,1).** -/
theorem einstein_iff_silent31 (a b c : Fin 3 → Fin 3 → ℂ) (ha : ∀ i j, a i j = a j i) (hb : ∀ i j, b i j = b j i) :
    (∃ l : ℂ, fused31 a b c = l • (1 : M ℂ)) ↔ ∀ i j, c i j = 0 := by
  rw [← einstein_iff_silent a b c ha hb, fused31_eq]
  constructor
  · rintro ⟨l, h⟩
    refine ⟨l, ?_⟩
    calc fused a b c = (D * D') * fused a b c * (D * D') := by rw [inv.1]; simp
      _ = D * (D' * fused a b c * D) * D' := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [h]; simp [inv.1]
  · rintro ⟨l, h⟩
    exact ⟨l, by rw [h]; simp [inv.2]⟩
end Real31
#print axioms Gravity.ricci_is_fusion
#print axioms Gravity.einstein_iff_silent
#print axioms Gravity.charged_words_are_turns
#print axioms Gravity.metric_is_full_set
#print axioms Gravity.fluid_is_full_set
#print axioms Real31.einstein_iff_silent31
#print axioms Real31.mirror
