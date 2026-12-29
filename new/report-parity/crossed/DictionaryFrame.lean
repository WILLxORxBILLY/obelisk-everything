import Encounter
import ForceDictionary

/-!
Instantiate the encounter trace on the language's profile masks. As in
framework-20261223/checks/OblBridge.lean, assume only a symmetric port
table with silent diagonal. The dictionary definitions are used directly.
-/
namespace DictionaryFrame
open ObeliskDictionary Encounter
set_option autoImplicit false

abbrev V (n : Nat) := Fin n → Bool
variable {n : Nat}
private def total (l : List (Fin n)) (f : V n) := l.foldr (fun i p => f i ^^ p) false

private theorem fold (l : List (Fin n)) (f : V n) (b : Bool) :
    l.foldl (fun p i => p ^^ f i) b = (b ^^ total l f) := by
  induction l generalizing b with
  | nil => simp [total]
  | cons i l ih => rw [List.foldl_cons,ih,Bool.xor_assoc]; rfl

private theorem add (l : List (Fin n)) (f g : V n) :
    total l (fun i => f i ^^ g i) = (total l f ^^ total l g) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    change (f i ^^ g i ^^ total l _) = ((f i ^^ total l f) ^^ (g i ^^ total l g))
    rw [ih]
    exact (show ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d))
      by decide) _ _ _ _

private theorem cancel (l : List (Fin n)) (F : Fin n → Fin n → Bool)
    (hs : ∀ i j, F i j = F j i) (hd : ∀ i, F i i = false) :
    total l (fun j => total l (fun i => F i j)) = false := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change ((F a a ^^ total l (fun i => F i a)) ^^
      total l (fun j => F a j ^^ total l (fun i => F i j))) = false
    rw [add,ih,hd,show (fun i => F i a) = F a from funext fun i => hs i a]
    simp

variable (D : Fin n → Fin n → Bool)

private theorem expand (x y : V n) : pairD D x y =
    total (List.finRange n) (fun j => total (List.finRange n) (fun i => x i && D i j && y j)) := by
  have e (l : List (Fin n)) (f : V n) (b : Bool) :
      total l (fun i => f i && b) = (total l f && b) := by
    induction l with
    | nil => rfl
    | cons i l ih =>
      change ((f i && b) ^^ total l _) = ((f i ^^ total l f) && b)
      rw [ih]
      cases b <;> simp
  have h (x : V n) (l : List (Fin n)) :
      l.foldl (fun p i => p ^^ x i) false = total l x := by rw [fold,Bool.false_xor]
  unfold pairD
  rw [h (fun j => profileAt D x j && y j)]
  apply congrArg (total _)
  funext j
  rw [e _ (fun i => x i && D i j)]
  unfold profileAt
  rw [h (fun i => x i && D i j)]

theorem add_right (x u v : V n) :
    pairD D x (otherProfile u v) = (pairD D x u ^^ pairD D x v) := by
  have e : ∀ a b c : Bool, (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by decide
  simp only [expand,otherProfile,e,add]

theorem add_left (u v x : V n) :
    pairD D (otherProfile u v) x = (pairD D u x ^^ pairD D v x) := by
  have e : ∀ a b c : Bool, ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by decide
  simp only [expand,otherProfile,e,add]

theorem zero_right (x : V n) : pairD D x (fun _ => false) = false :=
  (add_right D x (fun _ => false) (fun _ => false)).trans (Bool.xor_self _)

variable (symm : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
include symm diag

theorem alternating (x : V n) : pairD D x x = false := by
  rw [expand]
  apply cancel
  · intro i j
    rw [symm i j]
    exact (show ∀ a b c : Bool, (a && b && c) = (c && b && a) by decide) _ _ _
  · intro i
    simp [diag]

theorem symmetric (x y : V n) : pairD D x y = pairD D y x := by
  have h := alternating D symm diag (otherProfile x y)
  rw [add_left,add_right,add_right,alternating D symm diag,alternating D symm diag,
    Bool.false_xor,Bool.xor_false] at h
  exact (show ∀ a b : Bool, (a ^^ b) = false → a = b by decide) _ _ h

private theorem turn (x a : V n) :
    turnProfile D a x = fun i => x i ^^ (pairD D x a && a i) := by
  unfold turnProfile
  rw [symmetric D symm diag a x]
  funext i
  cases pairD D x a <;> simp [otherProfile]

theorem linear (x y a : V n) : pairD D (turnProfile D a x) y =
    (pairD D x y ^^ (pairD D x a && pairD D a y)) := by
  unfold turnProfile
  rw [symmetric D symm diag a x]
  cases pairD D x a <;> simp [add_left]

theorem both (x y a : V n) : pairD D (turnProfile D a x) (turnProfile D a y) = pairD D x y := by
  rw [linear D symm diag,symmetric D symm diag x (turnProfile D a y),linear D symm diag,
    symmetric D symm diag y x,symmetric D symm diag a (turnProfile D a y),
    linear D symm diag,alternating D symm diag,symmetric D symm diag a x]
  cases pairD D x a <;> cases pairD D y a <;> simp

theorem crossing (x y a : V n) :
    turnProfile D a (turnProfile D y x) =
      turnProfile D (turnProfile D a y) (turnProfile D a x) := by
  rw [turn D symm diag,turn D symm diag (turnProfile D a x) (turnProfile D a y),
    both D symm diag,linear D symm diag]
  simp only [turn D symm diag]
  funext i
  cases x i <;> cases y i <;> cases a i <;> cases pairD D x y <;>
    cases pairD D x a <;> cases pairD D y a <;> rfl

def frame : Frame (V n) where
  B := pairD D
  T := turnProfile D
  sym := symmetric D symm diag
  self := alternating D symm diag
  meet x a h := by
    rw [turn D symm diag,turn D symm diag,symmetric D symm diag a x,h]
    funext i
    simp [Bool.xor_comm]
  fixed x a h := by simp [turn D symm diag,h]
  inv a x := by
    rw [turn D symm diag,linear D symm diag,alternating D symm diag,turn D symm diag]
    funext i
    simp
  linear := linear D symm diag
  both := both D symm diag
  cross := crossing D symm diag

theorem parity_crossing (a y x : V n) (t : List (V n)) :
    let F := frame D symm diag
    (F.parity x ([y,a] ++ t) ^^ F.parity x ([a,turnProfile D a y] ++ t)) =
      (pairD D x y && pairD D y a) :=
  (frame D symm diag).defect a y x t

omit symm diag

def charge (i j : Fin 2) := decide (i ≠ j)
def plane : Frame (V 2) := frame charge (by decide) (by decide)
def X : V 2 := atomProfile 0
def Z : V 2 := atomProfile 1

theorem plane_pair (x y : V 2) : plane.B x y = ((x 0 && y 1) ^^ (x 1 && y 0)) := by
  change pairD charge x y = _
  have eq : pairD charge x y =
      (((false ^^ (x 0 && false) ^^ (x 1 && true)) && y 0) ^^
        ((false ^^ (x 0 && true) ^^ (x 1 && false)) && y 1)) := by
    unfold pairD profileAt
    change (false ^^ _ ^^ _) = _
    rw [Bool.false_xor]
    rfl
  rw [eq]
  simp [Bool.xor_comm]

theorem plane_crossing (t : List (V 2)) :
    (plane.parity X ([Z,X] ++ t) ^^ plane.parity X ([X,plane.T X Z] ++ t)) = true ∧
    (plane.parity Z ([Z,X] ++ t) ^^ plane.parity Z ([X,plane.T X Z] ++ t)) = false := by
  exact ⟨plane.defect X Z X t,plane.defect X Z Z t⟩

#print axioms add_left
#print axioms add_right
#print axioms zero_right
#print axioms alternating
#print axioms symmetric
#print axioms linear
#print axioms both
#print axioms crossing
#print axioms frame
#print axioms parity_crossing
#print axioms plane_pair
#print axioms plane_crossing

end DictionaryFrame
