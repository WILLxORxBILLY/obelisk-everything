
/-! ## 45. The Turn Forcing Theorem. In a comparison space whose comparison separates (B(v, ·) = 0 only for v = 0),
    any onto map that keeps every comparison and fixes everything silent with a is the identity or the turn T_a.
    The dictionary (row 12): "unique nonidentity B-symmetry fixing a^⊥". -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem zero_add' (v : V) : C.add C.zero v = v := by rw [C.add_comm]; exact C.add_zero v
theorem eq_of_add_zero (u v : V) (h : C.add u v = C.zero) : u = v := by
  have e : u = C.add (C.add u v) v := by rw [C.add_assoc, C.add_self, C.add_zero]
  rw [e, h, C.zero_add']
theorem add_ne_zero (u v : V) (h : u ≠ v) : C.add u v ≠ C.zero := fun e => h (C.eq_of_add_zero u v e)
/-- With a separating comparison, two distinct nonzero vectors can be given any pair of comparison values. -/
theorem prescribe (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (p q : V) (hp : p ≠ C.zero) (hq : q ≠ C.zero)
    (hpq : p ≠ q) (c1 c2 : Bool) : ∃ z, C.B z p = c1 ∧ C.B z q = c2 := by
  have one_zero : ∀ p q : V, p ≠ C.zero → q ≠ C.zero → p ≠ q → ∃ z, C.B z p = true ∧ C.B z q = false := by
    intro p q hp hq hpq
    obtain ⟨z1, h1⟩ := nondeg p hp
    cases e1 : C.B z1 q
    · exact ⟨z1, h1, e1⟩
    · obtain ⟨z2, h2⟩ := nondeg (C.add p q) (C.add_ne_zero p q hpq)
      rw [C.B_add_right] at h2
      cases e2 : C.B z2 p
      · rw [e2] at h2
        refine ⟨C.add z1 z2, ?_, ?_⟩
        · rw [C.B_add_left, h1, e2]; rfl
        · rw [C.B_add_left, e1]; simp at h2; rw [h2]; rfl
      · rw [e2] at h2
        exact ⟨z2, e2, by simpa using h2⟩
  obtain ⟨u, hu1, hu2⟩ := one_zero p q hp hq hpq
  obtain ⟨w, hw1, hw2⟩ := one_zero q p hq hp (Ne.symm hpq)
  cases c1 <;> cases c2
  · exact ⟨C.zero, C.B_zero_left p, C.B_zero_left q⟩
  · exact ⟨w, hw2, hw1⟩
  · exact ⟨u, hu1, hu2⟩
  · exact ⟨C.add u w, by rw [C.B_add_left, hu1, hw2]; rfl, by rw [C.B_add_left, hu2, hw1]; rfl⟩
/-- Everything that compares with nothing silent with a lies in {0, a}. -/
theorem perp_perp (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a v : V) (ha : a ≠ C.zero)
    (h : ∀ y, C.B a y = false → C.B v y = false) : v = C.zero ∨ v = a := by
  apply Classical.byContradiction; intro hn
  have hv : v ≠ C.zero := fun e => hn (Or.inl e)
  have hva : v ≠ a := fun e => hn (Or.inr e)
  obtain ⟨z, hz1, hz2⟩ := C.prescribe nondeg a v ha hv (Ne.symm hva) false true
  have := h z (by rw [C.B_symm]; exact hz1)
  rw [C.B_symm] at this; rw [this] at hz2; cases hz2
/-- The Turn Forcing Theorem. -/
theorem turn_forced (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a : V) (ha : a ≠ C.zero) (g : V → V)
    (hsurj : ∀ v, ∃ w, g w = v) (hB : ∀ x y, C.B (g x) (g y) = C.B x y)
    (hfix : ∀ x, C.B a x = false → g x = x) : (∀ x, g x = x) ∨ (∀ x, g x = C.T a x) := by
  -- keeping every comparison and being onto makes g additive
  have additive : ∀ x y, g (C.add x y) = C.add (g x) (g y) := by
    intro x y
    apply C.eq_of_add_zero
    apply Classical.byContradiction; intro hne
    obtain ⟨w0, hw0⟩ := nondeg _ hne
    obtain ⟨z, rfl⟩ := hsurj w0
    rw [C.B_add_right, C.B_add_right, hB, hB, hB, C.B_add_right] at hw0
    revert hw0; cases C.B z x <;> cases C.B z y <;> simp
  let d := fun x => C.add (g x) x
  have dperp : ∀ x y, C.B a y = false → C.B (d x) y = false := by
    intro x y hy
    show C.B (C.add (g x) x) y = false
    rw [C.B_add_left]
    have := hB x y; rw [hfix y hy] at this; rw [this]; cases C.B x y <;> rfl
  have dval : ∀ x, d x = C.zero ∨ d x = a := fun x => C.perp_perp nondeg a (d x) ha (fun y hy => dperp x y hy)
  have dadd : ∀ x y, d (C.add x y) = C.add (d x) (d y) := by
    intro x y
    show C.add (g (C.add x y)) (C.add x y) = C.add (C.add (g x) x) (C.add (g y) y)
    rw [additive, C.add_assoc, C.add_assoc]; congr 1
    rw [← C.add_assoc, ← C.add_assoc, C.add_comm x (g y), C.add_assoc]
  have gx : ∀ x, g x = C.add (d x) x := fun x => by
    show g x = C.add (C.add (g x) x) x
    rw [C.add_assoc, C.add_self, C.add_zero]
  by_cases hall : ∀ x, d x = C.zero
  · left; intro x; rw [gx, hall x, C.zero_add']
  · right
    obtain ⟨x1, hx1⟩ : ∃ x1, d x1 ≠ C.zero := Classical.byContradiction fun h => hall fun x =>
      Classical.byContradiction fun h' => h ⟨x, h'⟩
    have dx1 : d x1 = a := (dval x1).resolve_left hx1
    have fwd : ∀ x, d x = a → C.B a x = true := by
      intro x hx
      cases e : C.B a x
      · have : d x = C.zero := by show C.add (g x) x = C.zero; rw [hfix x e, C.add_self]
        rw [this] at hx; exact absurd hx.symm ha
      · rfl
    have bx1 := fwd x1 dx1
    intro x
    rw [gx]; unfold T
    cases e : C.B a x
    · simp only [Bool.false_eq_true, if_false]
      rw [show d x = C.zero by show C.add (g x) x = C.zero; rw [hfix x e, C.add_self], C.zero_add']
    · simp only [if_true]
      rcases dval x with h0 | ha'
      · exfalso
        have hs : C.B a (C.add x x1) = false := by rw [C.B_add_right, e, bx1]; rfl
        have h1 : d (C.add x x1) = C.zero := by show C.add (g _) _ = C.zero; rw [hfix _ hs, C.add_self]
        rw [dadd, h0, dx1, C.zero_add'] at h1; exact ha h1
      · rw [ha', C.add_comm]
end Comparison
