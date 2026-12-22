import Word
import Concrete


/-!
Connect the concrete table over any ordered field to the projective determinant test.
No assumption that two matrices inducing the same permutation differ by
scale is needed. The three test ports already force the relevant scale.
-/
namespace Obelisk.Duplication.Projective
open Obelisk.Recursion
open Word Line
open scoped Matrix

variable {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
local notation "P" => Option K
local notation "M" => Mat K

def col : P → Fin 2 → K
  | none => ![0,1]
  | some x => ![1,x]

def Fits (A : M) (f : P → P) :=
  ∀ p, ∃ k : K, k ≠ 0 ∧ A *ᵥ col p = k • col (f p)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem id_fit : Fits (1 : M) id := fun p => ⟨1, one_ne_zero, by simp⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem comp_fit {A B : M} {f g : P → P} (fa : Fits A f) (fb : Fits B g) :
    Fits (A*B) (f ∘ g) := by
  intro p
  obtain ⟨b,bn,hb⟩ := fb p
  obtain ⟨a,an,ha⟩ := fa (g p)
  exact ⟨b*a,mul_ne_zero bn an, by
    rw [← Matrix.mulVec_mulVec,hb,Matrix.mulVec_smul,ha,mul_smul,Function.comp_apply]⟩

theorem refl_fit (a : K) : Fits (harmonic 0 1 1 a) (S none (some a)) := by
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

theorem finite_fit (a b : K) (h : a ≠ b) :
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
  have refl (x : K) : Letter (harmonic 0 1 1 x) :=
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
    ∃ k : K, k ≠ 0 ∧ (A = k • act 1 1 ∨ A = k • Word.swap 1 1) := by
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

theorem quarter_of_three (l : List (P × P))
    (ho : Linear.run S l (some 0) = some 1) (hi : Linear.run S l none = some (-1))
    (he : Linear.run S l (some 1) = none ∨ Linear.run S l (some 1) = some 0) :
    ∃ t : K, HalfAt 1 1 t := by
  obtain ⟨L,letters,fit⟩ := compile l
  obtain ⟨k,hk,choice⟩ := three_points fit ho hi he
  exact half_of_word (choice.imp (fun x => ⟨L,letters,k,hk,x⟩) (fun x => ⟨L,letters,k,hk,x⟩))

end Obelisk.Duplication.Projective
#print axioms Obelisk.Duplication.Projective.compile
#print axioms Obelisk.Duplication.Projective.quarter_of_three
