import Std
set_option autoImplicit false
namespace Live
variable {X : Type}

/-- Inputs and honest outputs must be on opposite sides of a cut
    constant on the orbits of all substitution words. -/
theorem cut (R : X → X → Prop) (eqv : Equivalence R)
    (A : X → X) (K : X → Prop) :
    (∀ x y, K x → K y → ¬ R y (A x)) ↔
    ∃ P : X → Prop, (∀ x y, R x y → (P x ↔ P y)) ∧
        (∀ x, K x → P x ∧ ¬ P (A x)) := by
  constructor
  · intro h
    refine ⟨fun z => ∃ x, K x ∧ R x z, ?_, ?_⟩
    · intro x y r
      constructor
      · rintro ⟨z,hz,t⟩
        exact ⟨z,hz,eqv.trans t r⟩
      · rintro ⟨z,hz,t⟩
        exact ⟨z,hz,eqv.trans t (eqv.symm r)⟩
    · intro x hx
      refine ⟨⟨x,hx,eqv.refl x⟩, ?_⟩
      rintro ⟨y,hy,t⟩
      exact h x y hx hy t
  · rintro ⟨P,stable,pass⟩ x y hx hy r
    exact (pass x hx).2 ((stable _ _ r).mp (pass y hy).1)

/-- A decoder promised the correct transformed payload even after a
    permitted suffix cannot combine two honest outputs in one orbit. -/
theorem post (R : X → X → Prop) (A : X → X) (K : X → Prop)
    (honest : X → X) (exact : ∀ x y, K x → R (A x) y → honest y = x)
    (refl : ∀ y, R y y) (x y : X) (hx : K x) (hy : K y)
    (move : R (A x) (A y)) : x = y := by
  exact (exact x _ hx move).symm.trans (exact y _ hy (refl _))

/-- Only the two charged orbits are relevant on moved inputs. -/
theorem singleton (R : X → X → Prop) (A : X → X) (K : X → Prop)
    (q : X → Bool) (safe : ∀ x y, K x → K y → ¬ R y (A x))
    (flip : ∀ x, K x → q (A x) = !(q x))
    (reach : ∀ x y, K x → K y → q y = q (A x) → R y (A x))
    (finish : ∀ x y, K x → K y → q (A x) = q (A y) → R (A x) (A y))
    (dist : ∀ x y, K x → K y → R (A x) (A y) → x = y)
    (x y : X) (hx : K x) (hy : K y) : x = y := by
  apply dist x y hx hy
  apply finish x y hx hy
  have h : q y ≠ q (A x) := fun e => safe x y hx hy (reach x y hx hy e)
  rw [flip x hx] at h
  rw [flip x hx, flip y hy]
  cases e : q x <;> cases f : q y <;> simp_all

theorem parity (q : X → Bool) (T : X → X → X) (b : X → X → Bool)
    (law : ∀ c z, q (T c z) = (q z ^^ (b c z && !(q c))))
    (cs : List X) (z : X) (all : ∀ c ∈ cs, q c = true) :
    q (cs.foldl (fun y c => T c y) z) = q z := by
  induction cs generalizing z with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.foldl_cons]
    rw [ih (T c z) (fun d hd => all d (by simp [hd])),law,all c (by simp)]
    simp

theorem orient : ∀ b r : Bool, ((b ^^ r) ^^ r = b) ∧
    ((b ^^ r ^^ true) ^^ (r ^^ true) = b) := by decide

#print axioms cut
#print axioms post
#print axioms singleton
#print axioms parity
#print axioms orient
end Live
