import Mathlib
/-! The firing-gap obstruction, every size (framework session, Dec 24). Mathlib v4.15.0. -/
section sel
variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

def T (a x : M) : M := x + (B x a) • a

lemma self_add (v : M) : v + v = 0 := by
  have : (1 + 1 : ZMod 2) • v = 0 := by rw [show (1 + 1 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [add_smul, one_smul] at this

/-- The turn by the target x itself fixes x and moves every enabled actor a to a + x.
So no actor chosen by a law that commutes with the turns fixing x can stay fixed:
there is no deterministic name-independent choice of which actor fires. -/
theorem no_invariant_choice (hsymm : ∀ u v, B u v = B v u) (halt : ∀ u, B u u = 0)
    (x : M) (hx : x ≠ 0) (s : M) (hs : B s x = 1) :
    B x x = 0 ∧ T B x x = x ∧ T B x s ≠ s := by
  refine ⟨halt x, by simp [T, halt], ?_⟩
  intro h
  simp only [T, hs, one_smul] at h
  exact hx (by simpa using h)

/-- With any set of marks: if an enabled actor a is fixed by every turn whose actor lies in a set Act
of actors silent to x, then so is a + x, which is also enabled and different from a.
Fixed choices come in pairs, so a record of profiles never singles out one actor. -/
theorem fixed_actors_pair (halt : ∀ u, B u u = 0) (x a : M) (Act : Set M)
    (hAct : ∀ b ∈ Act, B x b = 0) (hx : x ≠ 0) (ha : B a x = 1)
    (hfix : ∀ b ∈ Act, T B b a = a) :
    (∀ b ∈ Act, T B b (a + x) = a + x) ∧ B (a + x) x = 1 ∧ a + x ≠ a := by
  refine ⟨fun b hb => ?_, ?_, ?_⟩
  · have h1 := hfix b hb
    simp only [T] at h1 ⊢
    have h2 : (B a b) • b = 0 := by simpa using h1
    rw [map_add, LinearMap.add_apply, hAct b hb, add_zero, h2, add_zero]
  · rw [map_add, LinearMap.add_apply, ha, halt, add_zero]
  · intro h; exact hx (by simpa using h)

/-- So whenever some enabled actor is fixed, it is never the only one. -/
theorem never_unique (halt : ∀ u, B u u = 0) (x : M) (Act : Set M)
    (hAct : ∀ b ∈ Act, B x b = 0) (hx : x ≠ 0) :
    ¬ ∃! a, B a x = 1 ∧ ∀ b ∈ Act, T B b a = a := by
  rintro ⟨a, ⟨ha, hfix⟩, huniq⟩
  obtain ⟨h1, h2, h3⟩ := fixed_actors_pair B halt x a Act hAct hx ha hfix
  exact h3 (huniq _ ⟨h2, h1⟩)
end sel

#print axioms no_invariant_choice
#print axioms never_unique
