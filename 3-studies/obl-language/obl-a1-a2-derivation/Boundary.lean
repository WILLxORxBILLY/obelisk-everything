import Init
set_option autoImplicit false
namespace Boundary
variable {V : Type}
-- The actor a is fixed. addA x stands for x + a. b x is B(a,x).
-- shift follows from bilinearity, symmetry and alternation.
def step (addA : V → V) (f : V → Bool) (x : V) :=
  if f x then addA x else x

theorem rigidity (B : V → V → Bool) (addA : V → V) (b f : V → Bool)
    (shift : ∀ x y, B (addA x) y = (B x y ^^ b y))
    (right : ∀ x y, B x (addA y) = (B x y ^^ b x))
    (both : ∀ x y, B (addA x) (addA y) = (B x y ^^ b y ^^ b x))
    (visible : ∃ z, b z = true) :
    (∀ x y, B (step addA f x) (step addA f y) = B x y) ↔
      (∀ x, f x = false) ∨ (∀ x, f x = b x) := by
  constructor
  · intro h
    obtain ⟨z,hz⟩ := visible
    have all : ∀ x, f x = (f z && b x) := by
      intro x
      have k := h x z
      cases u : f x <;> cases v : f z <;> cases l : b x <;>
        simp [step,u,v] at k ⊢ <;>
        first | rw [both, hz, l] at k | rw [shift, hz] at k | rw [right,l] at k <;> skip
      all_goals cases e : B x z <;> simp [e] at k
    cases e : f z
    · exact Or.inl fun x => by rw [all x,e]; rfl
    · exact Or.inr fun x => by rw [all x,e]; simp
  · rintro (h | h) x y
    · simp [step,h]
    · cases u : b x <;> cases v : b y <;>
        simp [step,h,u,v] <;>
        first | rw [both, v, u] | rw [shift,v] | rw [right,u]
      all_goals cases B x y <;> decide

-- On one unresolved information class, a sufficient binary answer
-- is exactly the required bit up to exchanging its labels.
theorem oneBit {X : Type} (q r : X → Bool)
    (h0 : ∃ x, q x = false) (h1 : ∃ y, q y = true) :
    (∀ i j, r i = r j → q i = q j) ↔
      ∃ c : Bool, ∀ x, r x = (q x ^^ c) := by
  constructor
  · intro h
    obtain ⟨x,hx⟩ := h0
    obtain ⟨y,hy⟩ := h1
    refine ⟨r x, fun z => ?_⟩
    have a := h z x
    have b := h z y
    have d := h x y
    rw [hx] at a
    rw [hy] at b
    rw [hx,hy] at d
    cases e : r x <;> cases g : r y <;> cases l : r z <;> cases m : q z <;> simp [e,g,l,m] at a b d ⊢ <;> contradiction
  · rintro ⟨c,h⟩ i j e
    rw [h i,h j] at e
    cases c <;> simpa using e
end Boundary
#print axioms Boundary.rigidity
#print axioms Boundary.oneBit
