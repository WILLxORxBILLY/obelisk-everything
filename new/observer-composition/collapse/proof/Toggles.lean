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
end Toggles
