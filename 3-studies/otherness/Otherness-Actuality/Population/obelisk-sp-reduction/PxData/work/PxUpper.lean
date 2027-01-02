import PxKernel
import PxLower
set_option autoImplicit false
noncomputable section
namespace Px
open Otherness.Return Twisted Module PxKernel
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- K is a Pauli subspace accepted as undetectable under the relaxation.
It must remain undetectable after any generator. -/
def Stable (K : Submodule F E) := ∀ x : V, x ≠ 0 → ∀ z ∈ K, D.L x z ∈ K

theorem leastLocal [FiniteDimensional F V] (dim : 6 ≤ finrank F V)
    (d : V → E) (K : Submodule F E) (s : Stable D K) :
    localOK D d K ↔ perp D ≤ K := by
  constructor
  · intro h
    exact fun w p => invariant D dim K s (escapeLine D dim d K h) w p
  intro i
  exact ⟨fun x _ => i (show sq D x (d x) ∈ perp D from sqInside D x _),
    fun x y _ _ _ _ => i (show cm D x y (d x) (d y) ∈ perp D from cmInside D x y _ _)⟩

theorem stablePerp : Stable D (perp D) := by
  intro x _ w hw
  change D.Ω (D.L x w) D.r = 0
  rw [← (D.LCover x).fix,(D.LCover x).iso]
  exact hw

/-- k is a choice of ordered Weyl multiplication cocycle. -/
def Chart (k : Form E) := ∀ x y, k x y + k y x = D.Ω x y

theorem chartExists [FiniteDimensional F E] : ∃ k : Form E, Chart D k := by
  let b := finBasis F E
  let C : Form E := b.constr F fun i =>
    b.constr F fun j => if i < j then D.Ω (b i) (b j) else 0
  have pol : C + LinearMap.flip C = D.Ω := by
    apply b.ext
    intro i
    apply b.ext
    intro j
    simp only [C,LinearMap.add_apply,LinearMap.flip_apply,Basis.constr_basis]
    rcases lt_trichotomy i j with h|h|h
    · simp [h,not_lt_of_ge h.le]
    · subst j; simp [D.altE.self_eq_zero]
    · simp [h,not_lt_of_ge h.le,symm D.altE (b j) (b i)]
  exact ⟨C,fun x y => congrArg (fun k : Form E => k x y) pol⟩

abbrev P4 := ZMod 4
def phaseOf (p t s : F) : P4 :=
  if p = 0 then 0 else 1 + (if s = 0 then 0 else 1) + phase2 t

/-- Phase equation for an automorphism of the Weyl words
(x,p)(y,q) = (x+y, p+q+2 k(x,y)). -/
def Compatible (k : Form E) (G : Aut E) (f : E → P4) : Prop :=
  ∀ x y, f (x+y) = f x + f y + (phase2 (k (G x) (G y)) - phase2 (k x y))

def phaseTurn (k : Form E) (a y : E) := phaseOf (D.Ω y a) (k y a) (k a a)

theorem turnCompat (k : Form E) (h : Chart D k) (a : E) :
    Compatible k (T D.altE a) (phaseTurn D k a) := by
  intro x y
  simp only [phaseTurn,T_apply,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
    smul_eq_mul]
  have sw : k a y = D.Ω y a + k y a := by
    rw [← h,add_right_comm,double,zero_add]
  rw [sw]
  exact (by decide +kernel : ∀ p q t u s v : F,
    phaseOf (p+q) (t+u) s =
      phaseOf p t s + phaseOf q u s +
      (phase2 (v + p*(q+u) + q*(t+p*s)) - phase2 v))
      (D.Ω x a) (D.Ω y a) (k x a) (k y a) (k a a) (k x y)

theorem compatMul {k : Form E} {G H : Aut E} {f g : E → P4}
    (a : Compatible k G f) (b : Compatible k H g) :
    Compatible k (G*H) (fun x => f (H x) + g x) := by
  intro x y
  simp only [map_add,b x y,mul_apply_eq_comp]
  rw [a (H x) (H y),add_add_add_comm (f (H x) + f (H y)) _ (g x + g y),
    sub_add_sub_cancel,add_add_add_comm (f (H x)) (f (H y)) (g x)]

def basePhase (k : Form E) (x : V) (w : E) :=
  phaseTurn D k (D.sec x) (D.Z w) + phaseTurn D k D.r w

theorem baseCompatible (k : Form E) (h : Chart D k) (x : V) :
    Compatible k (D.L x) (basePhase D k x) :=
  compatMul (turnCompat D k h (D.sec x)) (turnCompat D k h D.r)

theorem fixesR (k : Form E) (x : V) : basePhase D k x D.r = 0 := by
  unfold basePhase
  rw [D.ZCover.fix]
  simp [phaseTurn,phaseOf,symm D.altE D.r (D.sec x),D.sec_r,D.altE.self_eq_zero]

def wordPhase (k : Form E) : List V → E → P4
  | [] => fun _ => 0
  | x::l => fun w => basePhase D k x ((l.map D.L).prod w) + wordPhase k l w

theorem wordCompat (k : Form E) (h : Chart D k) (l : List V) :
    Compatible k (l.map D.L).prod (wordPhase D k l) ∧ wordPhase D k l D.r = 0 ∧
      (l.map D.L).prod D.r = D.r := by
  induction l with
  | nil =>
    refine ⟨?_,rfl,rfl⟩
    intro x y
    change (0:P4) = 0 + 0 + (phase2 (k x y) - phase2 (k x y))
    simp
  | cons x l ih =>
    refine ⟨compatMul (baseCompatible D k h x) ih.1,?_,?_⟩
    · simp only [wordPhase,ih.2.2,fixesR,ih.2.1,add_zero]
    · rw [List.map_cons,List.prod_cons,mul_apply_eq_comp,ih.2.2,(D.LCover x).fix]

theorem underlying [FiniteDimensional F V] [FiniteDimensional F E] (l : List V) :
    (l.map D.L).prod = D.sectionHom (l.map D.τ).prod := by
  rw [map_list_prod,List.map_map,show D.sectionHom ∘ D.τ = D.L from funext D.onTurns]

/-- Two words with the same base action differ by conjugation with a Pauli
in r-perpendicular. This proves sufficiency for every relation at once. -/
theorem allRelations [FiniteDimensional F V] [FiniteDimensional F E]
    (k : Form E) (h : Chart D k) (l m : List V)
    (eq : (l.map D.τ).prod = (m.map D.τ).prod) :
    ∃ z ∈ perp D, ∀ x, wordPhase D k l x - wordPhase D k m x = phase2 (D.Ω z x) := by
  have e : (l.map D.L).prod = (m.map D.L).prod := by rw [underlying,underlying,eq]
  obtain ⟨a,b,_⟩ := wordCompat D k h l
  obtain ⟨c,d,_⟩ := wordCompat D k h m
  apply upper D (fun x => wordPhase D k l x - wordPhase D k m x)
  · intro x y
    rw [a,c,e,add_sub_add_right_eq_sub,add_sub_add_comm]
  · rw [b,d,sub_self]

end Px
