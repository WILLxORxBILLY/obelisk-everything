import Std
/- The generated words operate on one live recipient. No external tables. -/
namespace Toggles
set_option autoImplicit false

def bit (x j : Nat) := (x / 2^j) % 2
def turn (a x : Nat) :=
  if (bit x 0 * bit a 1 + bit x 1 * bit a 0 + bit x 2 * bit a 3 + bit x 3 * bit a 2) % 2 = 1
  then x ^^^ a else x

def rail (b : Bool) : Nat := if b then 2 else 1
def act (w : List Nat) (x : Nat) := w.foldl (fun z a => turn a z) x
def carry (x : Nat) := [5,x,5,3,8,5,x,5,8,3,5,x,5,3]
def product (x y : Nat) := [x,5,8,x,3,y,5,x,3,y,5,y,3,x,8,5,x]
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000
theorem inversion (b : Bool) : act [3] (rail b) = rail (!b) := by cases b <;> decide
theorem add (a b : Bool) :
    act (carry (rail a)) (rail b) = rail (b ^^ a) := by
  cases a <;> cases b <;> decide
theorem nonlinear (a b c : Bool) :
    act (product (rail a) (rail b)) (rail c) = rail (c ^^ (a && b)) := by
  cases a <;> cases b <;> cases c <;> decide
theorem reversible (a b c : Bool) :
    act (product (rail a) (rail b)).reverse (act (product (rail a) (rail b)) (rail c)) =
      rail c := by
  rw [nonlinear]
  cases a <;> cases b <;> cases c <;> decide

/- Selector construction. Each factor acts identically off its designated rows.
A reverse word is the actual inverse on the whole physical alphabet. -/
variable {X S : Type}
abbrev Device (X S : Type) := X → S → S
def localized (A : X → Prop) (g : S → S) (u : Device X S) :=
  ∀ x z, (A x → u x z = g z) ∧ (¬ A x → u x z = z)
def join (u v : Device X S) : Device X S := fun x z => v x (u x z)

theorem support {A B : X → Prop} {g h gi hi : S → S} {u v r t : Device X S}
    (U : localized A g u) (V : localized B h v)
    (R : localized A gi r) (T : localized B hi t)
    (G : ∀ z, gi (g z) = z) (H : ∀ z, hi (h z) = z) :
    localized (fun x => A x ∧ B x) (fun z => hi (gi (h (g z))))
      (join (join (join u v) r) t) := by
  intro x z
  simp only [join]
  by_cases a : A x <;> by_cases b : B x
  · simp [a,b]
    rw [(U x _).1 a, (V x _).1 b, (R x _).1 a, (T x _).1 b]
  · simp [a,b, (fun y => (U x y).1 a), (fun y => (V x y).2 b),
      (fun y => (R x y).1 a), (fun y => (T x y).2 b), G]
  · simp [a,b, (fun y => (U x y).2 a), (fun y => (V x y).1 b),
      (fun y => (R x y).2 a), (fun y => (T x y).1 b), H]
  · simp [a,b, (fun y => (U x y).2 a), (fun y => (V x y).2 b),
      (fun y => (R x y).2 a), (fun y => (T x y).2 b)]

#print axioms inversion
#print axioms add
#print axioms nonlinear
#print axioms reversible
#print axioms support

def narrowX (x : Nat) := [x,3,5,8,x,5,x,5,x,8,5,3,x,3]
def narrowXY (x y : Nat) := [x,5,x,5,3,8,x,3,5,8,y,5,x,8,5,3,y,8,3,5,y,5,y]
def enter (x : Nat) := [3,5,3,x,3,5,3,x,5,x,5,8]
theorem smallAdd (a b : Bool) :
    act (narrowX (rail a)) (rail b) = rail (b ^^ a) := by
  cases a <;> cases b <;> decide
theorem smallAnd (a b c : Bool) :
    act (narrowXY (rail a) (rail b)) (rail c) = rail (c ^^ (a && b)) := by
  cases a <;> cases b <;> cases c <;> decide
theorem starEntry (a b : Bool) :
    act (enter (rail a)) (rail b) = (if b then 13 else 14) := by
  cases a <;> cases b <;> decide

/- After padding up to a three-letter alphabet, each step has a sign depending
   on one bit. A product of those signs cannot select a nonlinear rectangle. -/
def rect (f : Bool → Bool → Bool) :=
  (f false false ^^ f false true) = (f true false ^^ f true true)
def signs : List (Bool → Bool → Bool) → Bool → Bool → Bool
  | [], _, _ => false
  | h :: t, i, j => h i j ^^ signs t i j
theorem rectSum (w : List (Bool → Bool → Bool)) (h : ∀ f ∈ w, rect f) : rect (signs w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have s := h a (by simp)
    have t := ih (fun f m => h f (by simp [m]))
    unfold rect at s t ⊢
    simp only [signs]
    revert s t
    generalize a false false = b₁
    generalize a false true = b₂
    generalize a true false = b₃
    generalize a true true = b₄
    generalize signs w false false = c₁
    generalize signs w false true = c₂
    generalize signs w true false = c₃
    generalize signs w true true = c₄
    cases b₁ <;> cases b₂ <;> cases b₃ <;> cases b₄ <;> cases c₁ <;>
      cases c₂ <;> cases c₃ <;> cases c₄ <;> decide

#print axioms smallAdd
#print axioms smallAnd
#print axioms starEntry
#print axioms rectSum
end Toggles
