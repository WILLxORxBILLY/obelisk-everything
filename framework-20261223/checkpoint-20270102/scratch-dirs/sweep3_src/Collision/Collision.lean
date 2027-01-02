import Std
namespace Collision
variable {D : Type} (f : D → D → D)
def SD := ∀ q x y, f q (f x y) = f (f q x) (f q y)

theorem silence (law : SD f) {q x a : D}
    (qa : f q a = a) (xa : f x a = a) : f (f q x) a = a := by
  have h := law q x a
  rwa [xa, qa, eq_comm] at h

-- If q absorbs x, then applying x to a fixed point of q must
-- stay in that point's fiber under q.
theorem fiber (law : SD f) {q x y : D}
    (collapse : f q x = q) (quiet : f q y = y) : f q (f x y) = y := by
  rw [law, collapse, quiet, quiet]

-- The two admissible outputs for x acting on y are x and z=x+y.
-- In the second case q acting on z must return q or w=q+z.
theorem exclude (law : SD f) {q x y z w : D}
    (quiet : f q y = y) (xy : f x y = x ∨ f x y = z)
    (qz : f q z = q ∨ f q z = w) (qy : q ≠ y) (wy : w ≠ y) :
    f q x ≠ q := by
  intro h
  have k := fiber f law h quiet
  rcases xy with e|e
  · rw [e,h] at k
    exact qy k
  · rw [e] at k
    rcases qz with u|u
    · exact qy (u.symm.trans k)
    · exact wy (u.symm.trans k)

-- Absorption on every distinct pair in the 3-active-charge plane.
theorem plane : SD (fun (a _ : Fin 3) => a) := by
  intro q x y
  rfl
#print axioms silence
#print axioms fiber
#print axioms exclude
#print axioms plane
end Collision
