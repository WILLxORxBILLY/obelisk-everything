import V8Core
namespace ContactJoin
variable {X A R : Type}
def gated (f : X → X) (approve : A → Bool) (x : X) (a : A) :=
  if approve a then f x else x
theorem count (f : X → X) (approve : A → Bool) (w : List A) (x : X) :
    w.foldl (gated f approve) x = f^[(w.filter approve).length] x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [List.foldl_cons, ih]
    cases e : approve a <;> simp [gated, e, Function.iterate_succ_apply]
theorem stable (f : X → X) (approve : A → Bool) (a : A) (ha : approve a = true) (r : X → R) :
    V8.Stable (gated f approve) r ↔ ∀ x y, r x = r y → r (f x) = r (f y) := by
  constructor
  · intro h x y e
    simpa [gated, ha] using h x y e a
  · intro h x y e b
    cases g : approve b <;> simp [gated, g, e, h x y e]
theorem future (f : X → X) (approve : A → Bool) (r : X → R)
    (h : ∀ x y, r x = r y → r (f x) = r (f y)) (w : List A) :
    V8.Reads r (fun x => r (w.foldl (gated f approve) x)) := by
  apply (V8.fibre _ _).mpr
  apply V8.along
  intro x y e b
  cases g : approve b <;> simp [gated, g, e, h x y e]
#print axioms count
#print axioms stable
#print axioms future
end ContactJoin
