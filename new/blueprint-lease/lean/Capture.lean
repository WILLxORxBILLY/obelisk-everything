import Init
namespace Blueprint20
set_option autoImplicit false

abbrev W := BitVec
abbrev Pairing (r : Nat) := W r → W r → Bool
variable {r : Nat} {B : Pairing r}

structure Form (B : Pairing r) : Prop where
  alt : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  linear : ∀ x y z, B x (y ^^^ z) = (B x y ^^ B x z)

def turn (B : Pairing r) (a x : W r) := if B a x then x ^^^ a else x

theorem twice (h : Form B) (a x : W r) : turn B a (turn B a x) = x := by
  cases t : B a x <;> simp [turn,t,h.linear,h.alt,BitVec.xor_assoc]

def diff (B : Pairing r) (a x : W r) := turn B a x ^^^ x

theorem measured (a x : W r) (p : B a x = true) : diff B a x = a := by
  rw [diff,turn,ite_eq_left p,BitVec.xor_comm x a,BitVec.xor_assoc,BitVec.xor_self,BitVec.xor_zero]

/-- A fresh write to the commissioned endpoint. The tag works even on w = 0. -/
theorem capture (h : Form B) (w e f : W r) (silent : B f w = false) (tag : B f e = true) :
    let a := w ^^^ e
    let d := diff B a f
    B f d = true ∧ d ^^^ e = w ∧ turn B a (turn B a f) = f ∧
    diff B a (turn B a f) = a := by
  have u : B f (w ^^^ e) = true := by simp [h.linear,silent,tag]
  have v : B (w ^^^ e) f = true := by rw [h.sym]; exact u
  have t : B (w ^^^ e) (turn B (w ^^^ e) f) = true := by
    rw [turn,ite_eq_left v,h.linear,h.alt,v]; rfl
  dsimp
  rw [measured _ _ v, measured _ _ t]
  simp [u,twice h,BitVec.xor_assoc]

theorem fixedMiss (h : Form B) (f : W r) : B f (f ^^^ f) = false := by
  rw [h.linear,h.alt]; rfl

theorem offSite (h : Form B) (a target f : W r)
    (different : B f a = false) : B f (diff B a target) = false := by
  cases t : B a target <;> simp only [diff,turn,t,Bool.false_eq_true,ite_true,ite_false,h.linear,different] <;> simp

theorem detached (h : Form B) (a copy f : W r) (same : a = copy) :
    diff B a f = diff B copy f ∧
    turn B a (turn B a f) = turn B copy (turn B copy f) := by
  simp [same,twice h]

def chain (B : Pairing r) (as : List (W r)) (x : W r) :=
  as.foldl (fun s a => turn B a s) x

theorem undo (h : Form B) (as : List (W r)) (x : W r) :
    chain B as.reverse (chain B as x) = x := by
  induction as generalizing x with
  | nil => rfl
  | cons a as ih =>
    unfold chain at *
    simp only [List.reverse_cons,List.foldl_append,List.foldl_cons,List.foldl_nil,ih,twice h]

theorem returnIff (h : Form B) (as : List (W r)) (x z : W r) :
    chain B as.reverse z = x ↔ z = chain B as x := by
  constructor
  · intro e
    rw [← e]
    simpa using (undo h as.reverse z).symm
  · intro e
    rw [e,undo h]

def triple {α β : Type} (g : α → β → Bool) (x y z : β) : List α → Bool
  | [] => false
  | v::vs => ((g v x && g v y && g v z) ^^ triple g x y z vs)

def product (B : Pairing r) (x y : W r) : List (W r) → W r
  | [] => 0
  | v::vs => (if B v x && B v y then v else 0) ^^^ product B x y vs

theorem directReply (h : Form B) (x y z : W r) (vs : List (W r)) :
    B z (product B x y vs) = triple B x y z vs := by
  have zero : B z 0 = false := by
    simpa using h.linear z z z
  induction vs with
  | nil => exact zero
  | cons v vs ih =>
    rw [product,h.linear,ih,triple,h.sym v z]
    cases u : B v x <;> cases t : B v y <;> simp only [Bool.false_and,Bool.true_and,ite_true,Bool.false_eq_true,ite_false,zero,Bool.false_xor]

/-- Retained lifts or one streamed lift at a time give exactly the same masked
    bit on every roster, even when no layout or width constraint is satisfied. -/
theorem scalarCompiler {α β : Type} (h : Form B) (g : α → β → Bool)
    (embed : α → W r) (D R : β → W r) (x y z : β)
    (calibrated : ∀ v a, B (embed v) (D a) = g v a)
    (orthogonal : ∀ v a, B (embed v) (R a) = false)
    (vs : List α) :
    B (D z ^^^ R z) (product B (D x ^^^ R x) (D y ^^^ R y) (vs.map embed)) =
    triple g x y z vs := by
  rw [directReply h]
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp only [List.map_cons,triple,ih,h.linear,calibrated,orthogonal,Bool.xor_false]

theorem doubleInvisible {α β : Type} (g : α → β → Bool) (x y z : β) (v : α) (vs : List α) :
    triple g x y z (v::v::vs) = triple g x y z vs ∧
    (v::v::vs).length ≠ vs.length := by
  simp [triple]; omega

#print axioms capture
#print axioms fixedMiss
#print axioms offSite
#print axioms detached
#print axioms undo
#print axioms returnIff
#print axioms directReply
#print axioms scalarCompiler
#print axioms doubleInvisible
end Blueprint20
