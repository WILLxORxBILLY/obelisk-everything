import Trade

/-! A record closed on ticks exposes the exits of every visible run.
    Their nonzero charge is an obstruction for every such refinement. -/
namespace C42
open Finset
open scoped Classical
noncomputable section
variable {X O Y : Type*} [Fintype X]

def exits (r : X → O) (t : X → X) (x : X) : Option O :=
  if r x = r (t x) then none else some (r x)

omit [Fintype X] in
theorem exitCovered (r : X → O) (t : X → X) (s : X → Y)
    (hr : Covers s r) (ht : Covers s (s ∘ t)) : Covers s (exits r t) := by
  intro i j h
  have h₂ : r (t i) = r (t j) := hr (t i) (t j) (ht i j h)
  simp only [exits, hr i j h, h₂]

theorem exitObstruction (r : X → O) (t : X → X) (s : X → Y)
    (hr : Covers s r) (ht : Covers s (s ∘ t)) (w : X → ℤ) (o : O)
    (h : ∑ i ∈ fibre (exits r t) (some o), w i ≠ 0) :
    ¬ Balanced s w :=
  fun b => h (hidden s _ (exitCovered r t s hr ht) w b (some o))

#print axioms exitCovered
#print axioms exitObstruction
end
end C42
