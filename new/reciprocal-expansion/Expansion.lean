import Std
set_option autoImplicit false
namespace Expansion

-- A new reading detects exactly the failure of the old equality.
section
variable {X E : Type} (add : E → E → E) (B : E → E → Bool)
  (lin : ∀ u v w, B u (add v w) = (B u v ^^ B u w))

theorem defect (linear : ∀ u v w, B u (add v w) = (B u v ^^ B u w))
    (s : X → E) (f : X → Bool) (c : E) (read : ∀ x, B c (s x) = f x)
    (x y z : X) :
    B c (add (add (s x) (s y)) (s z)) = ((f x ^^ f y) ^^ f z) := by
  rw [linear,linear,read,read,read]

theorem strict (linear : ∀ u v w, B u (add v w) = (B u v ^^ B u w))
    (a b h c : E) (ha : B c a = false) (hb : B c b = false) (hh : B c h = true) :
    h ≠ add a b := by
  intro he
  rw [he,linear,ha,hb] at hh
  contradiction

theorem oldSilent (linear : ∀ u v w, B u (add v w) = (B u v ^^ B u w))
    (s : X → E) (D : X → X → Bool) (same : ∀ x y, B (s x) (s y) = D x y)
    (a b h : X) (sum : ∀ x, D x h = (D x a ^^ D x b)) (x : X) :
    B (s x) (add (add (s a) (s b)) (s h)) = false := by
  rw [linear,linear,same,same,same,sum]
  simp
end

-- Pairing of the two added coordinates. This construction keeps every
-- old comparison and makes an arbitrary new bit available reciprocally.
abbrev Lift (X : Type) := X × Bool × Bool
def extend {X : Type} (D : X → X → Bool) (x y : Lift X) :=
  (D x.1 y.1 ^^ (x.2.1 && y.2.2)) ^^ (x.2.2 && y.2.1)
def mark {X : Type} (f : X → Bool) (x : X) : Lift X := (x,f x,false)
theorem preserve {X : Type} (D : X → X → Bool) (f : X → Bool) (x y : X) :
    extend D (mark f x) (mark f y) = D x y := by simp [extend,mark]
theorem readBoth {X : Type} (D : X → X → Bool) (f : X → Bool) (z : X)
    (left : ∀ x, D z x = false) (right : ∀ x, D x z = false) (x : X) :
    extend D (z,false,true) (mark f x) = f x ∧
    extend D (mark f x) (z,false,true) = f x := by simp [extend,mark,left,right]

-- Conditions under which the lift can keep a literal old turn.
theorem turnRule (a x hit res : Bool) :
    ((if hit then x ^^ a else x) = res) ↔ (res = (x ^^ (hit && a))) := by
  cases hit <;> simp [eq_comm]

-- Polar form of an AND of two linear questions.
theorem polar (a b c d : Bool) :
    ((((a ^^ c) && (b ^^ d)) ^^ (a && b)) ^^ (c && d)) =
      ((a && d) ^^ (b && c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

-- The complete block table for pure tensors, without a chosen basis.
def tensor {X : Type} (D : X → X → Bool) (p q : X × X) :=
  D p.1 q.1 && D p.2 q.2
theorem diagonal {X : Type} (D : X → X → Bool) (x y : X) :
    tensor D (x,x) (y,y) = D x y := by simp [tensor]
theorem promote {X : Type} (D : X → X → Bool) (a b x : X) :
    tensor D (a,b) (x,x) = (D a x && D b x) := rfl
theorem transport {X : Type} (D : X → X → Bool) (g : X → X)
    (iso : ∀ x y, D (g x) (g y) = D x y) (a b c d : X) :
    tensor D (g a,g b) (g c,g d) = tensor D (a,b) (c,d) := by
  simp [tensor,iso]
theorem composition {X : Type} (g k : X → X) (p : X × X) :
    Prod.map (g ∘ k) (g ∘ k) p = Prod.map g g (Prod.map k k p) := rfl

-- Direct finite witness that four named points generate rank at least four.
-- The table has edges ab, ah, bh, hc. Its row combination kernel is zero.
theorem kernel (a b h c : Bool) (q1 : (b ^^ h) = false)
    (q2 : (a ^^ h) = false) (q3 : (a ^^ b ^^ c) = false)
    (q4 : h = false) : a = false ∧ b = false ∧ h = false ∧ c = false := by
  simp_all
#print axioms defect
#print axioms strict
#print axioms oldSilent
#print axioms preserve
#print axioms readBoth
#print axioms turnRule
#print axioms polar
#print axioms diagonal
#print axioms promote
#print axioms transport
#print axioms composition
#print axioms kernel
end Expansion
