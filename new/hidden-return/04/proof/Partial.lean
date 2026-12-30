import Std
namespace Partial
variable {X Y A : Type}
def agrees (read : X → A → Option Y) (x y : X) :=
  ∀ a u v, read x a = some u → read y a = some v → u = v

theorem inherited (read : X → A → Option Y) (step : X → X)
    (ahead : A → A) (law : ∀ x a, read (step x) a = read x (ahead a))
    (x y : X) (h : agrees read x y) : agrees read (step x) (step y) := by
  intro a u v p q
  rw [law] at p q
  exact h (ahead a) u v p q

def hole (x : Nat) (_ : Unit) : Option Bool :=
  if x = 1 then none else some (x = 0)

theorem bridge : agrees hole 0 1 ∧ agrees hole 1 2 ∧ ¬ agrees hole 0 2 := by
  refine ⟨?_,?_,?_⟩
  · intro a u v _ bad
    simp [hole] at bad
  · intro a u v bad
    simp [hole] at bad
  · intro h
    have bad := h () true false (by rfl) (by rfl)
    contradiction

theorem inverse_split (code : X → Y) (go undo : Y → Y)
    (law : ∀ y, undo (go y) = y) (x y : X) (ne : code x ≠ code y) :
    go (code x) ≠ go (code y) := by
  intro e
  have z := congrArg undo e
  rw [law,law] at z
  exact ne z

theorem reverse_read (go undo : X → X) (law : ∀ x, undo (go x) = x)
    (read : X → Y) (x : X) : read (undo (go x)) = read x := by
  rw [law]

theorem first_return (go : X → Nat → X) (read : X → Y) (d : Nat) (r : ∀ x, go x d = x)
    (x : X) : read (go x d) = read x := by rw [r]

theorem triangle (x y z : Bool) :
    (x == y) || (y == z) || (z == x) = true := by
  cases x <;> cases y <;> cases z <;> decide

def violations : List Bool → Bool → Nat
| [], _ => 0
| y :: ys, x => (if x = y then 1 else 0) + violations ys y

def walk : List Bool → Bool → Bool
| [], x => x
| y :: ys, _ => walk ys y

theorem all_flip (w : List Bool) (x : Bool) (h : violations w x = 0) :
    walk w x = (if w.length % 2 = 0 then x else !x) := by
  induction w generalizing x with
  | nil => simp [walk]
  | cons a w ih =>
    simp only [violations] at h
    have ne : x ≠ a := by intro e; simp [e] at h
    have tail : violations w a = 0 := by omega
    simp only [walk, ih a tail, List.length_cons]
    split <;> split <;> cases x <;> cases a <;> simp_all <;> omega

theorem odd_obstruction (w : List Bool) (x : Bool) (odd : w.length % 2 = 1)
    (closed : walk w x = x) : 1 ≤ violations w x := by
  by_cases h : violations w x = 0
  · have z := all_flip w x h
    rw [closed,odd] at z
    cases x <;> simp at z
  · omega

-- A ledger can contain many overlapping obligations at a single tuple state.
-- Preserve every requested branch and its mass ratio on that same tuple.
structure Ledger (P Q S L : Type) where
  has : P → Q → S → Prop
  move : P → L → P
  next : Q → L → Q
  legal : Q → L → Prop
  keep : P → S → L → S
  mass : S → Nat
  num : Q → L → Nat
  den : Q → L → Nat
  advance : ∀ p q s a, has p q s → legal q a →
    has (move p a) (next q a) (keep p s a)
  exactStep : ∀ p q s a, has p q s → legal q a →
    mass (keep p s a) * den q a = mass s * num q a

namespace Ledger
variable {P Q S L : Type} (D : Ledger P Q S L)
def allowed (q : Q) : List L → Prop
| [] => True
| a :: w => D.legal q a ∧ allowed (D.next q a) w

def factor (g : Q → L → Nat) (q : Q) : List L → Nat
| [] => 1
| a :: w => g q a * factor g (D.next q a) w

def terminal (p : P) (s : S) : List L → S
| [] => s
| a :: w => terminal (D.move p a) (D.keep p s a) w

theorem cylinder (w : List L) (p : P) (q : Q) (s : S)
    (h : D.has p q s) (ok : D.allowed q w) :
    D.mass (D.terminal p s w) * D.factor D.den q w = D.mass s * D.factor D.num q w := by
  induction w generalizing p q s with
  | nil => simp [terminal,factor]
  | cons a w ih =>
    simp only [allowed] at ok
    have rest := ih _ _ _ (D.advance p q s a h ok.1) ok.2
    have first := D.exactStep p q s a h ok.1
    rw [terminal,factor,factor,Nat.mul_comm (D.den q a),← Nat.mul_assoc,rest]
    rw [Nat.mul_assoc,Nat.mul_comm _ (D.den q a),← Nat.mul_assoc,first,Nat.mul_assoc]
end Ledger
#print axioms inherited
#print axioms bridge
#print axioms inverse_split
#print axioms reverse_read
#print axioms first_return
#print axioms triangle
#print axioms all_flip
#print axioms odd_obstruction
#print axioms Ledger.cylinder
end Partial
