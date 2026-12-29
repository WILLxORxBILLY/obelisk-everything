import Std
set_option autoImplicit false
namespace Marks
variable {A X : Type} [Mul X] [One X]

def Avoid (safe : A → Bool) (w : List A) := w.all safe

-- obs is the result of the word on the empty history.
theorem factors (obs : List A → X) (onto : ∀ x, ∃ w, obs w=x)
    (nil : obs []=1) (cat : ∀ u v, obs (u++v)=obs u * obs v)
    (safe : A → Bool) :
    (∃ f : X → Bool, ∀ w, f (obs w)=Avoid safe w) ↔
    (∃ b : X → Bool, b 1=true ∧ (∀ x y, b (x*y)=(b x && b y)) ∧
        ∀ a, b (obs [a])=safe a) := by
  constructor
  · rintro ⟨f,h⟩
    refine ⟨f,by rw [← nil,h]; rfl,?_,?_⟩
    · intro x y
      obtain ⟨u,rfl⟩ := onto x
      obtain ⟨v,rfl⟩ := onto y
      rw [← cat,h,h,h]
      exact List.all_append
    · intro a
      simp [h,Avoid]
  · rintro ⟨b,e,m,t⟩
    refine ⟨b,fun w => ?_⟩
    induction w with
    | nil => rw [nil,e]; rfl
    | cons a w ih =>
      have eq : obs (a::w)=obs [a]*obs w := cat [a] w
      rw [eq,m,t,ih]
      rfl

omit [Mul X] [One X] in
theorem anyEvent (obs : List A → X) :
    (∃ f : X → Prop, ∀ w, f (obs w) ↔ w ≠ []) ↔
    (∀ w, obs w = obs [] → w = []) := by
  constructor
  · rintro ⟨f,k⟩ w eq
    exact Classical.byContradiction fun ne =>
      (k []).mp (eq ▸ (k w).mpr ne) rfl
  · intro h
    refine ⟨fun x => x ≠ obs [],fun w => ?_⟩
    exact ⟨fun ne e => ne (congrArg obs e),fun ne e => ne (h w e)⟩

#print axioms factors
#print axioms anyEvent
end Marks
