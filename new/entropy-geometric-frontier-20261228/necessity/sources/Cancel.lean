/-! Prefix cancellation is incompatible with a nonconstant answer on
    a transitive physical state space when each command is idle somewhere. -/
set_option autoImplicit false
namespace Cancel
variable {X A Y : Type} (act : A → X → X) (read : X → Y)
def run (x : X) (w : List A) : X := w.foldl (fun s a => act a s) x
def protect : Prop :=
  ∀ x a u v, read (run act (act a x) u) = read (run act (act a x) v) →
    read (run act x u) = read (run act x v)

theorem cancel (h : protect act read) (x : X) (w u v : List A)
    (e : read (run act (run act x w) u) = read (run act (run act x w) v)) :
    read (run act x u) = read (run act x v) := by
  induction w generalizing x with
  | nil => exact e
  | cons a w ih => exact h x a u v (ih (act a x) e)

theorem constant (h : protect act read) (reach : ∀ x y, ∃ w, run act x w = y)
    (idle : ∀ a, ∃ z, act a z = z) (x y : X) : read x = read y := by
  have step (s : X) (a : A) : read s = read (act a s) := by
    obtain ⟨z,hz⟩ := idle a
    obtain ⟨w,hw⟩ := reach s z
    apply cancel act read h s w [] [a]
    rw [hw]
    change read z = read (act a z)
    rw [hz]
  obtain ⟨w,hw⟩ := reach x y
  rw [← hw]
  clear hw
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact (step x a).trans (ih (act a x))

#print axioms cancel
#print axioms constant
end Cancel
