import Mathlib.Algebra.Group.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

namespace InternalHistory
inductive Label where
  | o | a | b | c
  deriving DecidableEq
open Label

def plus : Label → Label → Label
  | o, x => x
  | x, o => x
  | a, b | b, a => c
  | a, c | c, a => b
  | b, c | c, b => a
  | _, _ => o

def hit (x y : Label) : Bool := decide (x ≠ o ∧ y ≠ o ∧ x ≠ y)

def endpoint : List Label → Label
  | [] => o
  | i :: w => plus i (endpoint w)

variable {M : Type} [Monoid M]

def word (f : Label → M) : List Label → M
  | [] => 1
  | i :: w => f i * word f w

def symmetry (f : Label → M) :=
  f a * f b = f c → ∀ i j, hit i j = true → f i * f j = f (plus i j)

theorem collapse (f : Label → M) (neutral : f o = 1) (sym : symmetry f)
    (cancel : ∀ m : M, m * f a = f a → m = 1)
    (silent : f a * f b = f c) :
    ∀ w, word f w = f (endpoint w) := by
  have law := sym silent
  have ab : f a * f b = f c := silent
  have ba : f b * f a = f c := law b a rfl
  have ac : f a * f c = f b := law a c rfl
  have ca : f c * f a = f b := law c a rfl
  have bc : f b * f c = f a := law b c rfl
  have cb : f c * f b = f a := law c b rfl
  have bb : f b * f b = 1 := cancel _ (by rw [mul_assoc,ba,bc])
  have cc : f c * f c = 1 := cancel _ (by rw [mul_assoc,ca,cb])
  have aa : f a * f a = 1 := by
    calc
      _ = f b * (f c * f a) := by rw [← mul_assoc,bc]
      _ = 1 := by rw [ca,bb]
  have mul (i j : Label) : f i * f j = f (plus i j) := by
    cases i <;> cases j <;> simp [plus,neutral,aa,bb,cc,ab,ba,ac,ca,bc,cb]
  intro w
  induction w with
  | nil => exact neutral.symm
  | cons i w ih => rw [word,endpoint,ih,mul]

theorem history (f : Label → M) (neutral : f o = 1) (sym : symmetry f)
    (cancel : ∀ m : M, m * f a = f a → m = 1) :
    f a * f b ≠ f c ↔ ∃ u v, endpoint u = endpoint v ∧ word f u ≠ word f v := by
  constructor
  · intro h
    refine ⟨[a,b],[c],rfl,?_⟩
    simpa [word] using h
  · rintro ⟨u,v,e,d⟩ silent
    have h := collapse f neutral sym cancel silent
    exact d (by rw [h,h,e])

theorem order (a b c : M) (mirror : a*b = c → b*a = c) (h : a*b ≠ b*a) :
    a*b ≠ c := fun e => h (e.trans (mirror e).symm)

theorem quantitative (p q r s : ℝ) (h : |p-r| ≤ s) (k : |q-r| ≤ s) :
    |p-q| ≤ 2*s := by
  rw [abs_le] at h k ⊢
  constructor <;> linarith

def step (q : Label) (s : Label × Bool) :=
  (plus s.1 q, xor s.2 (hit s.1 q))

theorem reversible : ∀ q s, step q (step q s) = s := by
  rintro q ⟨x,y⟩; cases q <;> cases x <;> cases y <;> rfl
theorem record : ∀ s, (step b (step a s)).1 = (step c s).1 ∧
    (step b (step a s)).2 ≠ (step c s).2 := by
  rintro ⟨x,y⟩; cases x <;> cases y <;> decide +kernel
theorem blindOrder : ∀ s, step b (step a s) = step a (step b s) := by
  rintro ⟨x,y⟩; cases x <;> cases y <;> decide +kernel
theorem noRecord : ∀ x, plus (plus x a) b = plus x c := by
  intro x; cases x <;> rfl

#print axioms history
#print axioms order
#print axioms quantitative
#print axioms reversible
#print axioms record
#print axioms blindOrder
#print axioms noRecord
end InternalHistory
