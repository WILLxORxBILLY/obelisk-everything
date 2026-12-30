import Std
/- A positive construction may be associated to the left, preserving the
   multiplicity of each leaf and choosing any one of them to start.
   Neither its name, its sign, nor its physical execution is identified. -/
namespace Positive
structure Law (X : Type) where
  add : X → X → X
  cmp : X → X → Bool
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  sym : ∀ x y, cmp x y = cmp y x
  alt : ∀ x, cmp x x = false
  bil : ∀ x y z, cmp (add x y) z = xor (cmp x z) (cmp y z)
  undo : ∀ x y, add (add x y) y = x

variable {X A : Type} (B : Law X) (f : A → X)

inductive Tree : X → List A → Prop
| leaf (a : A) : Tree (f a) [a]
| join {x y s t} : Tree x s → Tree y t → B.cmp x y = true → Tree (B.add x y) (s ++ t)

inductive Walk : X → X → List A → Prop
| nil (x : X) : Walk x x []
| step {x y s} (a : A) : Walk x y s → B.cmp y (f a) = true →
    Walk x (B.add y (f a)) (s ++ [a])

theorem concat {x y z s t} (u : Walk B f x y s) (v : Walk B f y z t) :
    Walk B f x z (s ++ t) := by
  induction v with
  | nil => simpa
  | step a _ pos ih => simpa using Walk.step a ih pos

theorem rejoin {x y z} (h : B.cmp x (B.add y z) = true) (k : B.cmp y z = true) :
    (B.cmp x y = true ∧ B.cmp (B.add x y) z = true) ∨
    (B.cmp x z = true ∧ B.cmp (B.add x z) y = true) := by
  rw [B.sym, B.bil, B.sym y x, B.sym z x] at h
  rw [B.bil, B.bil, B.sym z y,k]
  cases a : B.cmp x y <;> cases b : B.cmp x z <;> simp_all

theorem appendTree {y t} (v : Tree B f y t) :
    ∀ x, B.cmp x y = true → ∃ u, u.Perm t ∧ Walk B f x (B.add x y) u := by
  induction v with
  | leaf a =>
    intro x h
    exact ⟨[a], .refl _, Walk.step a (.nil _) h⟩
  | @join y z s t _ _ k l r =>
    intro x h
    rcases rejoin B h k with ⟨a,b⟩|⟨a,b⟩
    · obtain ⟨u,p,w⟩ := l x a
      obtain ⟨v,q,d⟩ := r _ b
      exact ⟨u++v, p.append q, by rw [← B.assoc]; exact concat B f w d⟩
    · obtain ⟨u,p,w⟩ := r x a
      obtain ⟨v,q,d⟩ := l _ b
      exact ⟨u++v, (p.append q).trans List.perm_append_comm,
        by rw [B.comm y z, ← B.assoc]; exact concat B f w d⟩

theorem flatten {x s} (v : Tree B f x s) (a : A) (h : a ∈ s) :
    ∃ u, (a :: u).Perm s ∧ Walk B f (f a) x u := by
  induction v with
  | leaf b =>
    simp at h
    subst b
    exact ⟨[],.refl _,.nil _⟩
  | @join x y s t l r k ih jh =>
    rcases List.mem_append.mp h with e|e
    · obtain ⟨u,p,w⟩ := ih e
      obtain ⟨v,q,d⟩ := appendTree B f r x k
      exact ⟨u++v,p.append q,concat B f w d⟩
    · obtain ⟨u,p,w⟩ := jh e
      obtain ⟨v,q,d⟩ := appendTree B f l y (by rw [B.sym]; exact k)
      exact ⟨u++v,(p.append q).trans List.perm_append_comm, by rw [B.comm]; exact concat B f w d⟩

theorem unfoldWalk {x y s} (a : A) (v : Walk B f x y s) (h : x = f a) :
    Tree B f y (a :: s) := by
  induction v with
  | nil => rw [h]; exact .leaf a
  | step b _ pos ih => exact Tree.join ih (.leaf b) pos

theorem backtrack (x : X) (a : A) (h : B.cmp x (f a) = true) :
    Walk B f x x [a,a] := by
  have p : B.cmp (B.add x (f a)) (f a) = true := by rw [B.bil,h,B.alt]; rfl
  have d := Walk.step a (Walk.step a (Walk.nil (B:=B) (f:=f) x) h) p
  rw [B.undo] at d
  exact d

theorem reverse {x y s} (w : Walk B f x y s) : Walk B f y x s.reverse := by
  induction w with
  | nil => exact .nil _
  | @step y s a _ pos ih =>
    have p : B.cmp (B.add y (f a)) (f a) = true := by rw [B.bil,pos,B.alt]; rfl
    have d := Walk.step a (Walk.nil (B:=B) (f:=f) (B.add y (f a))) p
    rw [B.undo] at d
    simpa using concat B f d ih
end Positive
#print axioms Positive.concat
#print axioms Positive.rejoin
#print axioms Positive.appendTree
#print axioms Positive.flatten
#print axioms Positive.unfoldWalk
#print axioms Positive.backtrack
#print axioms Positive.reverse

namespace Positive
variable {X A : Type} (B : Law X) (f : A → X)
-- The total dictionary operation on arbitrary trees. A nonzero output forces
-- positivity of every join as soon as zero is silent.
inductive Term (A : Type) where
  | atom : A → Term A
  | pair : Term A → Term A → Term A

def leaves : Term A → List A
  | .atom a => [a]
  | .pair u v => leaves u ++ leaves v

def eval (o : X) : Term A → X
  | .atom a => f a
  | .pair u v =>
      let x := eval o u
      let y := eval o v
      if B.cmp x y then B.add x y else o

theorem nonzero (o : X) (silent : ∀ x, B.cmp o x = false) (t : Term A)
    (nz : eval B f o t ≠ o) : Tree B f (eval B f o t) (leaves t) := by
  induction t with
  | atom a => exact .leaf a
  | pair u v ih jh =>
    simp only [eval,leaves] at nz ⊢
    split at nz
    next h =>
      have a : eval B f o u ≠ o := by
        intro e; rw [e,silent] at h; contradiction
      have b : eval B f o v ≠ o := by
        intro e; rw [e,B.sym,silent] at h; contradiction
      rw [ite_eq_left h]
      exact Tree.join (ih a) (jh b) h
    next => exact False.elim (nz rfl)
end Positive
#print axioms Positive.nonzero
