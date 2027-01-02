import Mathlib.Tactic.IntervalCases
import Symbols
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Operations

/- BPZ principal symbols in the actual nonreduced commutative quotient.
The argument never divides by a symbol or assumes the coefficient ring is a domain. -/
noncomputable section
open Polynomial Finset
set_option autoImplicit false
namespace Ward
variable {d : ℕ} {A : Type} [CommRing A] [Algebra ℂ A]
abbrev Site (d : ℕ) := Fin (d+2)
variable (z : Site d → ℂ) (x : Site d → A)
abbrev Z (r : ℂ) : A := algebraMap ℂ A r
def fac (i : Site d) : A[X] := X - C (Z (z i))
def D (i : Site d) : A[X] := ∏ j ∈ univ.erase i, fac z j
def delta : A[X] := ∏ i, fac z i
def q : A[X] := ∑ i, C (x i) * D z i

theorem factor (i : Site d) : (D z i : A[X]) * (X - C (Z (z i))) = delta z :=
  prod_erase_mul _ (fac z) (mem_univ i)

theorem cross (i j : Site d) :
    C (Z (z i - z j)) * (D z i * D z j : A[X]) = (D z i - D z j) * delta z := by
  simp only [Z,map_sub]
  linear_combination D (A := A) z i * factor (A := A) z j - D (A := A) z j * factor (A := A) z i

theorem square (hz : Function.Injective z) (double : ∀ i, x i*x i=0)
    (simple : ∀ i, ∑ j, (z i - z j)⁻¹ • (x i * x j) = 0) : q z x * q z x = 0 := by
  let b (i j : Site d) := C ((z i-z j)⁻¹ • (x i*x j)) * D z i * delta z
  have rows (i : Site d) : ∑ j, b i j = 0 := by
    simp only [b,← Finset.sum_mul,← map_sum,simple,map_zero,zero_mul]
  have part (i j : Site d) :
      C (x i)*D z i*(C (x j)*D z j) = b i j + b j i := by
    by_cases e : i = j
    · subst j
      rw [mul_mul_mul_comm, ← map_mul,double]
      simp [b]
    have k : C (Z ((z i - z j)⁻¹)) * C (Z (z i - z j)) = (1 : A[X]) := by
      rw [← map_mul,Z, Z,← map_mul,inv_mul_cancel₀ (sub_ne_zero.mpr (hz.ne e)),map_one,map_one]
    have h := congrArg (fun f : A[X] => C (Z ((z i-z j)⁻¹)) * f) (cross z i j)
    rw [← mul_assoc,k,one_mul] at h
    rw [mul_mul_mul_comm,h]
    simp only [b,Algebra.smul_def,show z j - z i = -(z i-z j) by ring,inv_neg,
      map_neg,map_mul,Z]
    ring
  unfold q
  rw [Finset.sum_mul]
  simp only [Finset.mul_sum,part,Finset.sum_add_distrib,rows,zero_add]
  rw [Finset.sum_comm]
  simp [rows]

theorem bound [Nontrivial A] (pos : 0 < d)
    (trans : ∑ i, x i = 0) (scale : ∑ i, z i • x i = 0) : (q z x).natDegree < d := by
  have step (y : Site d → A) (h : ∑ i, y i = 0) :
      X * q z y = q z (fun i => z i • y i) := by
    have rel (i : Site d) : X * (C (y i) * D z i) =
        C (z i • y i)*D z i + C (y i)*delta z := by
      rw [Algebra.smul_def,map_mul]
      linear_combination C (y i) * factor (A := A) z i
    unfold q
    rw [Finset.mul_sum]
    simp only [rel,Finset.sum_add_distrib,← Finset.sum_mul,← map_sum,h,map_zero,
      zero_mul,add_zero]
  by_cases g : q z x = 0
  · simpa [g]
  have b (y : Site d → A) : (q z y).natDegree ≤ d+1 := by
    apply natDegree_sum_le_of_forall_le
    intro i _
    apply (natDegree_C_mul_le _ _).trans
    refine (natDegree_prod_le _ _).trans ?_
    simp [fac,card_erase_of_mem]
  have H : (X^2*q z x).natDegree ≤ d+1 := by
    rw [pow_two,mul_assoc,step x trans,step _ scale]
    exact b _
  rw [natDegree_X_pow_mul _ g] at H
  omega

def coef (p : A[X]) (i : Fin d) := p.coeff i.val

omit [Algebra ℂ A] in
theorem grouped (p : A[X]) (deg : p.natDegree < d) (n : ℕ) :
    (p*p).coeff n = ∑ q ∈ Symbols.pairs d n, Symbols.term (coef p) q := by
  let a := coef (d := d) p
  let f (i j : Fin d) := if i.val+j.val=n then a i*a j else 0
  have rep : p = ∑ i : Fin d, C (a i) * X^i.val := by
    exact (p.as_sum_range_C_mul_X_pow' deg).trans (Fin.sum_univ_eq_sum_range (fun i => C (p.coeff i) * X^i) d).symm
  have eq : (p*p).coeff n = ∑ i, ∑ j, f i j := by
    rw [rep,Finset.sum_mul]
    simp only [Finset.mul_sum,finsetSum_coeff, mul_mul_mul_comm (C _) (X^_) (C _),
      ← map_mul,← pow_add,coeff_C_mul_X_pow]
    simp [f,eq_comm]
  let u (i j : Fin d) := if i ≤ j then f i j else 0
  let v (i j : Fin d) := if i < j then f i j else 0
  have decomp (i j : Fin d) : f i j = u i j + v j i := by
    by_cases h : i ≤ j
    · simp [u,v,h,not_lt.mpr h]
    · simp [u,v,h,lt_of_not_ge h,f,add_comm j.val i.val,mul_comm (a j) (a i)]
  have split : (∑ i, ∑ j, f i j) = ∑ i, ∑ j, (u i j+v j i) := by
    apply Finset.sum_congr rfl
    intro i _
    exact Finset.sum_congr rfl fun j _ => decomp i j
  rw [eq,split]
  simp only [Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun i j => v j i),← Finset.sum_add_distrib]
  unfold Symbols.pairs
  rw [Finset.sum_filter, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rcases lt_trichotomy i j with h|h|h
  · simp [u,v,h,h.le,Symbols.term,h.ne,f,a]
    split <;> simp
  · subst j
    simp [u,v,Symbols.term,f,a]
  · simp [u,v,h.not_ge,h.not_gt]

open Symbols
theorem interpolate (hz : Function.Injective z) (p : Site d) :
    ∃ b : ℂ, b ≠ 0 ∧ eval (Z (z p)) (q z x) = b • x p := by
  let b := ∏ j ∈ univ.erase p, (z p - z j)
  have nz : b ≠ 0 := prod_ne_zero_iff.mpr fun j h =>
    sub_ne_zero.mpr (hz.ne (mem_erase.mp h).1.symm)
  refine ⟨b,nz,?_⟩
  have ev (i : Site d) : eval (Z (z p)) (C (x i)*D z i) =
      x i * Z (∏ j ∈ univ.erase i, (z p - z j)) := by
    simp [D,fac,eval_prod,Z,map_prod]
  unfold q
  rw [eval_finsetSum,Finset.sum_eq_single p]
  · rw [ev,Algebra.smul_def,mul_comm]
  · intro i _ h
    rw [ev,Finset.prod_eq_zero (mem_erase.mpr ⟨h.symm,mem_univ p⟩) (by simp)]
    simp [Z]
  · simp

/-- Every order-j differential monomial lies in the span of the
separated current coefficients, without any genericity assumption. -/
theorem jets [Nontrivial A] (pos : 0 < d) (hz : Function.Injective z)
    (trans : ∑ i, x i = 0) (scale : ∑ i, z i • x i = 0)
    (double : ∀ i, x i*x i=0)
    (simple : ∀ i, ∑ j, (z i - z j)⁻¹ • (x i * x j) = 0)
    (xs : List (Site d)) : (xs.map x).prod ∈ grade (coef (d := d) (q z x)) xs.length := by
  let a := coef (d := d) (q z x)
  have deg := bound z x pos trans scale
  have sq : SquareZero a := by
    intro n
    rw [show a = coef (d := d) (q z x) from rfl,← grouped _ deg,square z x hz double simple]
    simp
  have expr (i : Site d) : ∃ b : Fin d → ℂ, x i = ∑ j, b j • a j := by
    obtain ⟨c,nz,he⟩ := interpolate z x hz i
    have rep : q z x = ∑ j : Fin d, C (a j) * X^j.val :=
      ((q z x).as_sum_range_C_mul_X_pow' deg).trans
        (Fin.sum_univ_eq_sum_range (fun j => C ((q z x).coeff j)*X^j) d).symm
    rw [rep,eval_finsetSum] at he
    refine ⟨fun j => c⁻¹ * (z i)^j.val,?_⟩
    rw [← inv_smul_smul₀ nz (x i),← he,Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_smul,eval_mul,eval_C,eval_pow,eval_X,Algebra.smul_def ((z i)^_),map_pow,mul_comm]
  have aux (w : Word d) : mon a w * (xs.map x).prod ∈ grade a (w.card+xs.length) := by
    induction xs generalizing w with
    | nil => simpa using straighten a sq w
    | cons i xs ih =>
      rw [List.map_cons,List.prod_cons,(expr i).choose_spec,← mul_assoc,
          Finset.mul_sum,Finset.sum_mul]
      apply Submodule.sum_mem
      intro j _
      rw [mul_smul_comm,smul_mul_assoc]
      apply Submodule.smul_mem
      simpa only [mon,Multiset.map_cons,Multiset.prod_cons,Multiset.card_cons,
        List.length_cons,add_assoc,add_comm 1 xs.length,mul_comm (a j) _] using ih (j ::ₘ w)
  simpa [mon,a] using aux 0

def separated (d n : ℕ) : Finset (Finset (Fin d)) := univ.powerset.filter fun s =>
  s.card = n ∧ ∀ i ∈ s, ∀ j ∈ s, i < j → i.val+1 < j.val

theorem index {s : Word d} (h : basis s) :
    ∃ t ∈ separated d s.card, t.val = s := by
  have nd : s.Nodup := Multiset.nodup_iff_ne_cons_cons.mpr fun i t e =>
    (Nat.not_lt_of_ge (Nat.le_succ _)) (h i i t e le_rfl)
  let t : Finset (Fin d) := ⟨s,nd⟩
  refine ⟨t,mem_filter.mpr ⟨mem_powerset.mpr (subset_univ _),rfl,?_⟩,rfl⟩
  intro i hi j hj lt
  change i ∈ s at hi
  change j ∈ s at hj
  obtain ⟨u,e⟩ := Multiset.exists_cons_of_mem hi
  rw [e,Multiset.mem_cons] at hj
  obtain ⟨w,f⟩ := Multiset.exists_cons_of_mem (hj.resolve_left lt.ne')
  exact h i j w (by rw [e,f]) lt.le

theorem span (a : Fin d → A) (n : ℕ) :
    grade a n ≤ Submodule.span ℂ ((fun t : Finset (Fin d) => mon a t.val) '' ↑(separated d n)) := by
  apply Submodule.span_le.mpr
  rintro v ⟨s,rfl,h,rfl⟩
  obtain ⟨t,m,e⟩ := index h
  exact Submodule.subset_span ⟨t,m,congrArg (mon a) e⟩

set_option maxHeartbeats 4000000 in
theorem nine (n : ℕ) : (separated 6 n).card =
    if n = 0 then 1 else if n = 1 then 6 else if n = 2 then 10 else if n = 3 then 4 else 0 := by
  by_cases h : n ≤ 6
  · interval_cases n <;> decide
  have g : separated 6 n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro t ht
    have e := (mem_filter.mp ht).2.1
    have b := card_le_univ t
    simp only [Fintype.card_fin] at b
    omega
  rw [g,card_empty]
  split_ifs <;> omega

#print axioms grouped
#print axioms square
#print axioms bound
#print axioms interpolate
#print axioms jets
#print axioms index
#print axioms span
#print axioms nine
end Ward
