import Std
namespace Split
set_option autoImplicit false
inductive Parse (A : Type) where
  | leaf : A → Parse A
  | fork : Parse A → Parse A → Parse A

open Parse
variable {A E U : Type}
def size : Parse A → Nat
  | leaf _ => 1
  | fork l r => size l + size r

variable (tag : Nat → Nat → U)
/-- Distinct cuts can be distinguished by the returned lengths.
At equal cuts recurse. -/
def together : Parse A → Parse A → Prop
  | leaf _, leaf _ => True
  | fork l r, fork x y =>
      tag (size l) (size r) = tag (size x) (size y) ∧
      (size l = size x → together l x ∧ together r y)
  | _, _ => False

structure Audit (R : Parse A → E → Prop) (back : U → E → E × E) : Prop where
  duration : ∀ p q e, R p e → R q e → size p = size q
  actor : ∀ a b e, R (leaf a) e → R (leaf b) e → a = b
  split : ∀ l r e, R (fork l r) e →
    R l (back (tag (size l) (size r)) e).1 ∧ R r (back (tag (size l) (size r)) e).2

theorem distinguish {R : Parse A → E → Prop} {back : U → E → E × E}
    (h : Audit tag R back) (p q : Parse A) (e : E)
    (r : R p e) (s : R q e) (agree : together tag p q) : p = q := by
  induction p generalizing q e with
  | leaf a =>
    cases q with
    | leaf b => exact congrArg leaf (h.actor a b e r s)
    | fork _ _ => exact False.elim agree
  | fork a b ih jh =>
    cases q with
    | leaf _ => exact False.elim agree
    | fork x y =>
      rw [together] at agree
      have u := h.split a b e r
      have v := h.split x y e s
      rw [agree.1] at u
      have w := agree.2 (h.duration a x _ u.1 v.1)
      rw [ih x _ u.1 v.1 w.1, jh y _ u.2 v.2 w.2]

theorem anonymousCut (p q : Parse A) (e : size p = size q) :
    together (fun _ _ => ()) p q := by
  have pos (x : Parse A) : 0 < size x := by
    induction x <;> simp [size] <;> omega
  induction p generalizing q with
  | leaf a =>
    cases q with
    | leaf _ => trivial
    | fork x y =>
      have i := pos x
      have j := pos y
      simp [size] at e
      omega
  | fork l r ih jh =>
    cases q with
    | leaf _ =>
      have i := pos l
      have j := pos r
      simp [size] at e
      omega
    | fork x y =>
      refine ⟨rfl,fun s => ⟨ih x s,jh y ?_⟩⟩
      simp [size] at e
      omega

theorem collapse (join : E → E → E) (undo : E → E × E)
    (inv : ∀ x y, undo (join x y) = (x,y))
    (assoc : ∀ x y z, join (join x y) z = join x (join y z)) (x y : E) : x = y := by
  have equal (a b c : E) : (join a b,c) = (a,join b c) := by rw [← inv,assoc,inv]
  exact (congrArg Prod.fst (equal x y y)).symm.trans (congrArg Prod.snd (equal x x y)).symm

end Split
#print axioms Split.distinguish
#print axioms Split.anonymousCut
#print axioms Split.collapse
