import Std

namespace Boundary
variable {S : Type} (edge : S → S → Prop) (load : S → Prop)

inductive Reach (edge : S → S → Prop) (load : S → Prop) : S → Prop
  | base {x} : load x → Reach edge load x
  | step {x y} : Reach edge load x → edge x y → Reach edge load y

def Used (y : S) := ∃ x, Reach edge load x ∧ edge x y

-- A proposed answer need only satisfy two local constraints on attained rows.
def Check (P : S → Prop) :=
  (∀ x, load x → ¬ P x) ∧ (∀ x y, Reach edge load x → edge x y → P y)

theorem exact :
    (∃ P, Check edge load P) ↔ ∀ y, load y → ¬ Used edge load y := by
  constructor
  · rintro ⟨P,f,u⟩ y l ⟨x,r,h⟩
    exact f y l (u x y r h)
  · intro h
    exact ⟨Used edge load,h,fun x y r a => ⟨x,r,a⟩⟩

theorem forced {P : S → Prop} (c : Check edge load P) {y : S}
    (r : Reach edge load y) : P y ↔ Used edge load y := by
  constructor
  · intro h
    cases r with
    | base j => exact False.elim (c.1 _ j h)
    | step f a => exact ⟨_,f,a⟩
  · rintro ⟨x,t,d⟩
    exact c.2 x y t d

-- Two realizations force incompatible equalities on any proposed common coarse code.
-- a vs axx in the quadratic model, axx vs aaa in the degree model.
theorem noLeast {C : Type} (s0 s1 s2 s3 other : C) (a : C → C)
    (push : a s0 = s1) (push' : a s2 = s3)
    (cancel : ∀ x y, a x = a y → x = y)
    (quadratic : s1 = other) (degree : other = s3)
    (detect : s0 ≠ s2) : False := by
  apply detect
  apply cancel
  rw [push,push',quadratic,degree]

-- One-step separation across one cut characterizes a nonrecurrent repeated step.
def it (f : S → S) : Nat → S → S
  | 0,x => x
  | n+1,x => f (it f n x)
theorem oneCut (f : S → S) (x : S) :
    (∃ U : S → Prop, U x ∧ (∀ y, U y → U (f y)) ∧ (∀ y, U y → f y ≠ x)) ↔
    ∀ n, it f (n+1) x ≠ x := by
  constructor
  · rintro ⟨U,h,c,d⟩ n
    have all (m : Nat) : U (it f m x) := by
      induction m with
      | zero => exact h
      | succ k ih => exact c _ ih
    exact d _ (all n)
  · intro h
    refine ⟨fun y => ∃ n, it f n x = y, ⟨0,rfl⟩, ?_, ?_⟩
    · rintro y ⟨m,rfl⟩
      exact ⟨m+1,rfl⟩
    · rintro y ⟨m,rfl⟩
      exact h m

#print axioms exact
#print axioms forced
#print axioms noLeast
#print axioms oneCut
end Boundary
