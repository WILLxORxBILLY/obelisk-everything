import Kernels
import Mathlib.Tactic.Ring

/-!
A single varying signed collection may occur any number of times.
The only operations are addition, subtraction, the prior H and constants.
-/
namespace Obelisk.Composition.AffineWord
open Obelisk.Duplication.Names Obelisk.Composition.Kernels

inductive Expr where
  | input
  | fixed (v : Bag)
  | plus (l r : Expr)
  | minus (l r : Expr)
  | applyH (p : Expr)

def eval : Expr → Bag → Bag
  | .input, x => x
  | .fixed v, _ => v
  | .plus p q, x => eval p x + eval q x
  | .minus p q, x => eval p x - eval q x
  | .applyH p, x => H (eval p x)

def affine (c : Bag) (n m : ℤ) (x : Bag) : Bag :=
  fun j => c j + n * x j + m * H x j

theorem form (p : Expr) : ∃ c n m, eval p = affine c n m := by
  induction p with
  | input => exact ⟨0,1,0,by funext x j; simp [eval,affine]⟩
  | fixed v => exact ⟨v,0,0,by funext x j; simp [eval,affine]⟩
  | plus p q ih ig =>
    obtain ⟨c,n,m,h⟩ := ih
    obtain ⟨d,u,v,g⟩ := ig
    refine ⟨c+d,n+u,m+v,?_⟩
    funext x j
    simp only [eval,h,g,affine,Pi.add_apply]
    ring
  | minus p q ih ig =>
    obtain ⟨c,n,m,h⟩ := ih
    obtain ⟨d,u,v,g⟩ := ig
    refine ⟨c-d,n-u,m-v,?_⟩
    funext x j
    simp only [eval,h,g,affine,Pi.sub_apply]
    ring
  | applyH p ih =>
    obtain ⟨c,n,m,h⟩ := ih
    refine ⟨H c,-2*m,n,?_⟩
    funext x j
    rw [eval,h]
    fin_cases j <;> simp [affine,H] <;> ring

def copies (p : Expr) : ℕ → Expr
  | 0 => .fixed 0
  | n+1 => .plus (copies p n) p

theorem eval_copies (p : Expr) (n : ℕ) (x : Bag) (j : Fin 4) :
    eval (copies p n) x j = (n : ℤ) * eval p x j := by
  induction n with
  | zero => simp [copies,eval]
  | succ n ih =>
    simp only [copies,eval,Pi.add_apply,ih,Nat.cast_succ]
    ring

def scale (p : Expr) : ℤ → Expr
  | .ofNat n => copies p n
  | .negSucc n => .minus (.fixed 0) (copies p (n+1))

theorem eval_scale (p : Expr) (n : ℤ) (x : Bag) (j : Fin 4) :
    eval (scale p n) x j = n * eval p x j := by
  cases n with
  | ofNat n => exact eval_copies p n x j
  | negSucc n =>
    simp only [scale,eval,Pi.sub_apply,Pi.zero_apply,eval_copies]
    rw [Int.negSucc_eq]
    push_cast
    ring

theorem realize (c : Bag) (n m : ℤ) : ∃ p, eval p = affine c n m := by
  refine ⟨.plus (.plus (.fixed c) (scale .input n)) (scale (.applyH .input) m),?_⟩
  funext x j
  simp only [eval,Pi.add_apply,eval_scale,affine]

theorem displacement (p : Expr) (x y : Bag) :
    eval p x - eval p y = eval p (x-y) - eval p 0 := by
  obtain ⟨c,n,m,h⟩ := form p
  rw [h]
  funext j
  fin_cases j <;> simp [affine,H] <;> ring

theorem H_sub (x y : Bag) : H (x-y) = H x - H y := by
  funext j
  fin_cases j <;> simp [H] <;> omega

/-- Every legal impossible set is preserved on differences, even when
the input appears more than once inside the expression. -/
theorem preserves {z : Bag} {N : Bag → Prop} (k : Closed z N)
    (p : Expr) {x y : Bag} (d : N (x-y)) : N (eval p x - eval p y) := by
  induction p with
  | input => exact d
  | fixed v => simpa [eval] using k.zero
  | plus p q ih ig =>
    rw [eval,eval,show eval p x + eval q x - (eval p y + eval q y) =
        (eval p x - eval p y) + (eval q x - eval q y) by abel]
    exact k.add ih ig
  | minus p q ih ig =>
    rw [eval,eval,show eval p x - eval q x - (eval p y - eval q y) =
        (eval p x - eval p y) - (eval q x - eval q y) by abel]
    exact k.sub ih ig
  | applyH p ih =>
    rw [eval,eval,← H_sub]
    exact k.lift ih

/-- A single offset test is complete for all signed-expression contexts
when comparing two individual inputs at a fixed detector label. -/
theorem contextual_iff (z x y : Bag) :
    (∀ p : Expr, Same z (eval p x) (eval p y)) ↔ Same z (x-y) 0 := by
  constructor
  · intro h
    simpa [eval] using h (.minus .input (.fixed y))
  · intro h p
    have k : Same z (eval p x - eval p y) 0 :=
      (zero_class _ _).mpr (fun _ s => preserves s p ((zero_class _ _).mp h _ s))
    simpa only [sub_add_cancel,add_sub_cancel] using add_fixes k (eval p y)

end Obelisk.Composition.AffineWord
#print axioms Obelisk.Composition.AffineWord.form
#print axioms Obelisk.Composition.AffineWord.realize
#print axioms Obelisk.Composition.AffineWord.displacement
#print axioms Obelisk.Composition.AffineWord.preserves
#print axioms Obelisk.Composition.AffineWord.contextual_iff
