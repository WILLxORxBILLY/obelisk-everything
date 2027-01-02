import Word
import Concrete
import Inverse

/-!
Connect the concrete rational table to the projective determinant test.
No assumption that two matrices inducing the same permutation differ by
scale is needed. The three test ports already force the relevant scale.
-/
namespace Obelisk.Recursion.Bound
open Word Line
open scoped Matrix

abbrev P := Option ℚ
abbrev M := Mat ℚ

def col : P → Fin 2 → ℚ
  | none => ![0,1]
  | some x => ![1,x]

def Fits (A : M) (f : P → P) :=
  ∀ p, ∃ k : ℚ, k ≠ 0 ∧ A *ᵥ col p = k • col (f p)

theorem id_fit : Fits 1 id := fun p => ⟨1, one_ne_zero, by simp⟩

theorem comp_fit {A B : M} {f g : P → P} (fa : Fits A f) (fb : Fits B g) :
    Fits (A*B) (f ∘ g) := by
  intro p
  obtain ⟨b,bn,hb⟩ := fb p
  obtain ⟨a,an,ha⟩ := fa (g p)
  exact ⟨b*a,mul_ne_zero bn an, by
    rw [← Matrix.mulVec_mulVec,hb,Matrix.mulVec_smul,ha,mul_smul,Function.comp_apply]⟩

theorem refl_fit (a : ℚ) : Fits (harmonic 0 1 1 a) (S none (some a)) := by
  intro p
  cases p with
  | none =>
    refine ⟨-1,by norm_num,?_⟩
    funext j
    fin_cases j <;> simp [harmonic,S,col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
  | some t =>
    refine ⟨1,one_ne_zero,?_⟩
    funext j
    fin_cases j <;> simp [harmonic,S,col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
    ring

theorem finite_fit (a b : ℚ) (h : a ≠ b) :
    Fits (harmonic 1 a 1 b) (S (some a) (some b)) := by
  intro p
  cases p with
  | none =>
    refine ⟨-2,by norm_num,?_⟩
    funext j
    fin_cases j <;> simp [harmonic,S,h,col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
    ring
  | some x =>
    by_cases d : 2*x-a-b = 0
    · have e : 2*a*b-(a+b)*x ≠ 0 := by
        intro he
        have eq : (a-b)^2 = 0 := by linear_combination -(a+b)*d - 2*he
        exact h (sub_eq_zero.mp (sq_eq_zero_iff.mp eq))
      refine ⟨_,e,?_⟩
      funext j
      fin_cases j <;> simp [harmonic,S,h,ray,d,col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
      · linarith
      · ring
    · refine ⟨_,neg_ne_zero.mpr d,?_⟩
      funext j
      fin_cases j <;> simp [harmonic,S,h,ray,d,col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
      · ring
      · field_simp
        ring

theorem table (a b : P) : ∃ A : M, Letter A ∧ Fits A (S a b) := by
  by_cases e : a = b
  · subst b
    exact ⟨1,.inl rfl,by rw [show S a a = id from funext (laws.diag a)]; exact id_fit⟩
  have refl (x : ℚ) : Letter (harmonic 0 1 1 x) :=
    .inr ⟨0,1,1,x,by norm_num,rfl⟩
  cases a with
  | none =>
    cases b with
    | none => contradiction
    | some x => exact ⟨_,refl x,refl_fit x⟩
  | some a =>
    cases b with
    | none =>
      rw [show S (some a) none = S none (some a) from funext (laws.sym _ _)]
      exact ⟨_,refl a,refl_fit a⟩
    | some b =>
      have h : a ≠ b := fun eq => e (congrArg some eq)
      exact ⟨_,.inr ⟨1,a,1,b,by simpa using sub_ne_zero.mpr h.symm,rfl⟩,finite_fit a b h⟩

theorem compile (l : List (P × P)) :
    ∃ L : List M, (∀ A ∈ L, Letter A) ∧ Fits L.prod (Linear.run S l) := by
  induction l with
  | nil => exact ⟨[],by simp,id_fit⟩
  | cons p l ih =>
    obtain ⟨a,b⟩ := p
    obtain ⟨A,ha,fa⟩ := table a b
    obtain ⟨L,hl,fl⟩ := ih
    refine ⟨A::L,?_,comp_fit fa fl⟩
    simpa using And.intro ha hl

theorem three_points {A : M} {f : P → P} (h : Fits A f)
    (ho : f (some 0) = some 1) (hi : f none = some (-1))
    (he : f (some 1) = none ∨ f (some 1) = some 0) :
    ∃ k : ℚ, k ≠ 0 ∧ (A = k • act 1 1 ∨ A = k • Word.swap 1 1) := by
  obtain ⟨k,hk,h0⟩ := h (some 0)
  obtain ⟨b,_,hb⟩ := h none
  obtain ⟨c,_,hc⟩ := h (some 1)
  rw [ho] at h0
  rw [hi] at hb
  have aa := congrFun h0 0
  have ba := congrFun h0 1
  have ab := congrFun hb 0
  have bb := congrFun hb 1
  simp [col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ] at aa ba ab bb
  refine ⟨k,hk,?_⟩
  rcases he with he|he
  · left
    rw [he] at hc
    have eq := congrFun hc 0
    simp [col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ] at eq
    ext i j
    fin_cases i <;> fin_cases j <;> simp [act] <;> linarith
  · right
    rw [he] at hc
    have eq := congrFun hc 1
    simp [col,Matrix.mulVec,dotProduct,Fin.sum_univ_succ] at eq
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Word.swap] <;> linarith

theorem exclude {f : P → P} (inj : Function.Injective f)
    (ho : f (some 0) = some 1) (hi : f none = some (-1))
    (he : f (some 1) = none ∨ f (some 1) = some 0) :
    ¬ ∃ t : Linear.Term P, f = Linear.eval S t := by
  intro term
  obtain ⟨l,hl⟩ := (Linear.single_use_iff_word laws f).mp ⟨inj,term⟩
  obtain ⟨L,letters,fit⟩ := compile l
  rw [← hl] at fit
  obtain ⟨k,hk,hk'⟩ := three_points fit ho hi he
  apply rational_quarter
  exact hk'.imp (fun x => ⟨L,letters,k,hk,x⟩) (fun x => ⟨L,letters,k,hk,x⟩)

theorem no_translation :
    ¬ ∃ t : Linear.Term P, Twice.F S = Linear.eval S t := by
  rw [Line.translation]
  apply exclude Twice.translate_injective
  · norm_num [Twice.translate]
  · rfl
  · left; norm_num [Twice.translate]

theorem no_swap :
    ¬ ∃ t : Linear.Term P, Twice.J S = Linear.eval S t := by
  rw [Line.swap]
  apply exclude Twice.reverseTranslate_injective
  · norm_num [Twice.reverseTranslate]
  · rfl
  · right; norm_num [Twice.reverseTranslate]

end Obelisk.Recursion.Bound
#print axioms Obelisk.Recursion.Bound.table
#print axioms Obelisk.Recursion.Bound.compile
#print axioms Obelisk.Recursion.Bound.exclude
#print axioms Obelisk.Recursion.Bound.no_translation
#print axioms Obelisk.Recursion.Bound.no_swap
