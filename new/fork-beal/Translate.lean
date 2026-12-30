import Half
import Gates
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace Passage
open ForkBeal Matrix
set_option autoImplicit false
variable {X Y I : Type} {A : Bank X} {B : Bank Y} {s : Nat}
         {u v : Wire X} {O : I → Wire X}

def tr (add : X → X → X) (f : X → K) : Matrix X X K :=
  Matrix.of fun x y => f (add x y)

def affineAt (add : X → X → X) (o : X) (a : Wire X) : Prop :=
  ∀ x y, a (add x y) = ((a x ^^ a y) ^^ a o)

theorem affineFree {add : X → X → X} {o : X}
    (h : ∀ a, A a → affineAt add o a) (q : Free A u) : affineAt add o u := by
  induction q with
  | raw m => exact h _ m
  | bit b => intro x y; cases b <;> rfl
  | @other a b _ _ l r =>
    intro x y
    simp only [l x y, r x y]
    cases a x <;> cases a y <;> cases a o <;> cases b x <;> cases b y <;> cases b o <;> rfl

def Pull (i : X → Y) (A : Bank X) (B : Bank Y) :=
  ∀ a, A a → ∃ b, Free B b ∧ ∀ x, b (i x) = a x

theorem pullFree {i : X → Y} (h : Pull i A B) (q : Free A u) :
    ∃ b, Free B b ∧ ∀ x, b (i x) = u x := by
  induction q with
  | raw m => exact h _ m
  | bit b => exact ⟨_,.bit b,fun _ => rfl⟩
  | other _ _ l r =>
    obtain ⟨b,hb,eb⟩ := l
    obtain ⟨c,hc,ec⟩ := r
    exact ⟨_,hb.other hc,fun x => by simp only [eb,ec]⟩

/-- Simulate the remaining program on independent gate inputs. No
    assumption about values off the original graph is required. -/
theorem pullProgram {i : X → Y} (h : Pull i A B) (q : Can A s O) :
    ∃ R : I → Wire Y, Can B s R ∧ ∀ j x, R j (i x) = O j x := by
  induction q generalizing B with
  | done m =>
    choose r hr er using fun j => pullFree h (m j)
    exact ⟨r,.done hr,er⟩
  | @pay A O s a b l r _ ih =>
    obtain ⟨u,hu,eu⟩ := pullFree h l
    obtain ⟨v,hv,ev⟩ := pullFree h r
    have p : Pull i (adjoin A (change a b)) (adjoin B (change u v)) := by
      rintro z (m|rfl)
      · obtain ⟨w,mw,ew⟩ := h _ m
        exact ⟨w,mw.extend,ew⟩
      · exact ⟨_,.raw (.inr rfl),fun x => by simp [change,eu,ev]⟩
    obtain ⟨R,prog,eq⟩ := ih p
    exact ⟨R,.pay hu hv prog,eq⟩

variable [Fintype X]

theorem subadd (M N : Matrix X X K) : (M + N).rank ≤ M.rank + N.rank := by
  unfold Matrix.rank
  rw [mulVecLin_add]
  exact (Submodule.finrank_mono (LinearMap.range_add_le _ _)).trans
    (Submodule.finrank_add_le_finrank_add_finrank _ _)

theorem toggle (F : Bool → K) (c i j : Bool) :
    F ((c ^^ i) ^^ j) = F c + value i * (F false + F true) +
                               value j * (F false + F true) := by
  cases c <;> cases i <;> cases j <;>
    rcases bit (F false) with a|a <;> rcases bit (F true) with b|b <;>
    simp only [Bool.false_xor,Bool.true_xor,Bool.not_true,Bool.not_false,a,b] <;> decide

theorem boolProd (a b c d e f : Bool) :
    (((a ^^ b) ^^ c) && ((d ^^ e) ^^ f)) =
    (((((a && d) ^^ (c && f)) ^^ (b && e)) ^^ ((a ^^ c) && (e ^^ f))) ^^
      ((d ^^ f) && (b ^^ c))) := by decide +kernel +revert

theorem andValue (a b : Bool) : value (a && b) = value a * value b := by decide +revert

/-- Substituting one product costs at most a factor two, even for
    an arbitrary function of the other inputs and this gate. -/
theorem double {add : X → X → X} {o : X} (hu : affineAt add o u)
    (hv : affineAt add o v) (f : X × Bool → K) :
    (tr add (fun x => f (x,change u v x))).rank ≤ 2 * (lifted add f).rank := by
  classical
  let p := change u v
  let i := fun x => (x,p x ^^ p o)
  let j := fun x => (x,p x)
  let a := fun x => value (u x ^^ u o)
  let b := fun x => value (v x ^^ v o)
  let D := diffMat add f
  let T := (lifted add f).submatrix i j
  let W := fun c d : X → K => diagonal c * D * diagonal d
  have low (c d) : (W c d).rank ≤ D.rank :=
    (rank_mul_le_left _ _).trans (rank_mul_le_right _ _)
  have eq : tr add (fun x => f (x,change u v x)) = T + W a b + W b a := by
    ext x y
    simp only [tr,of_apply,T,submatrix_apply,lifted,i,j,p,change,hu x y,hv x y,
      Matrix.add_apply,W,mul_diagonal,diagonal_mul,D,diffMat,a,b]
    rw [boolProd]
    have e := toggle (fun t => f (add x y,t)) (((u x && v x) ^^ (u o && v o)) ^^ (u y && v y))
      ((u x ^^ u o) && (v y ^^ v o)) ((v x ^^ v o) && (u y ^^ u o))
    simp only [andValue] at e
    refine e.trans ?_
    ac_rfl
  rw [eq]
  have m : T.rank ≤ (lifted add f).rank := rank_submatrix_le _ i j
  have n : 2 * D.rank ≤ (lifted add f).rank := half add f
  exact (subadd _ _).trans (by
    have h₁ := subadd T (W a b)
    have h₂ := low a b
    have h₃ := low b a
    omega)

#print axioms pullProgram
#print axioms double
end Passage
