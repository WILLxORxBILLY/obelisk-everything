
/-! ## 40. XOR is forced at fusion (replay 18), for arbitrary domains: two readings f(a,h), g(b,h) share a variable h
    that is essential to both. If a nonconstant decoder D(f, g) never depends on h, then D is XOR or its complement,
    and f and g carry one common field u(h). -/
section Fusion
variable {A B H : Type}
/-- h is essential to f: some private value sees two different h give different readings. -/
def Essential (f : A → H → Bool) : Prop := ∃ a h h', f a h ≠ f a h'
theorem bool_ne (x y : Bool) (h : x ≠ y) : y = !x := by cases x <;> cases y <;> simp_all
/-- The AND case collapses to a constant output. -/
theorem and_collapses (f : A → H → Bool) (g : B → H → Bool) (hf : Essential f) (hg : Essential g)
    (hind : ∀ a b h h', (f a h && g b h) = (f a h' && g b h')) : ∀ a b h, (f a h && g b h) = false := by
  obtain ⟨a0, h1, h2, e⟩ := hf
  -- a zero and a one of f at a0
  have ⟨hz, hp, ez, ep⟩ : ∃ hz hp, f a0 hz = false ∧ f a0 hp = true := by
    cases c : f a0 h1
    · exact ⟨h1, h2, c, by have := bool_ne _ _ e; rw [c] at this; simpa using this⟩
    · exact ⟨h2, h1, by have := bool_ne _ _ e; rw [c] at this; simpa using this, c⟩
  have gz : ∀ b, g b hp = false := fun b => by
    have := hind a0 b hp hz; rw [ep, ez] at this; simpa using this
  obtain ⟨b0, h3, h4, e'⟩ := hg
  have ⟨hq, eq⟩ : ∃ hq, g b0 hq = true := by
    cases c : g b0 h3
    · exact ⟨h4, by have := bool_ne _ _ e'; rw [c] at this; simpa using this⟩
    · exact ⟨h3, c⟩
  have fz : ∀ a, f a hq = false := fun a => by
    have := hind a b0 hq hp; rw [eq, gz b0] at this; simpa using this
  intro a b h
  rw [hind a b h hq, fz a]; rfl
theorem fusion_forced (f : A → H → Bool) (g : B → H → Bool) (D : Bool → Bool → Bool) (hf : Essential f)
    (hg : Essential g) (hind : ∀ a b h h', D (f a h) (g b h) = D (f a h') (g b h'))
    (hnc : ∃ a b h a' b' h', D (f a h) (g b h) ≠ D (f a' h') (g b' h')) :
    ((∀ x y, D x y = xor x y) ∨ (∀ x y, D x y = !xor x y)) ∧
    ∀ h0 : H, ∃ u : H → Bool, (∀ a h, f a h = xor (f a h0) (u h)) ∧ (∀ b h, g b h = xor (g b h0) (u h)) := by
  obtain ⟨a1, b1, k1, a2, b2, k2, hne⟩ := hnc
  -- a decoder that ignores its second argument is constant along f's essential variable, hence constant
  have no_x_only : ¬ ∀ x, D x false = D x true := by
    intro hy
    have dy : ∀ x y, D x y = D x false := fun x y => by cases y; rfl; exact (hy x).symm
    obtain ⟨a0, h1, h2, e⟩ := hf
    have := hind a0 b1 h1 h2; rw [dy, dy (f a0 h2)] at this
    have key : D true false = D false false := by
      cases c : f a0 h1
      · have c2 : f a0 h2 = true := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this.symm
      · have c2 : f a0 h2 = false := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this
    have dc : ∀ x, D x false = D false false := fun x => by cases x; rfl; exact key
    exact hne (by rw [dy, dy (f a2 k2), dc (f a1 k1), dc (f a2 k2)])
  have no_y_only : ¬ ∀ y, D false y = D true y := by
    intro hx
    have dx : ∀ x y, D x y = D false y := fun x y => by cases x; rfl; exact (hx y).symm
    obtain ⟨b0, h1, h2, e⟩ := hg
    have := hind a1 b0 h1 h2; rw [dx, dx (f a1 h2)] at this
    have key : D false true = D false false := by
      cases c : g b0 h1
      · have c2 : g b0 h2 = true := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this.symm
      · have c2 : g b0 h2 = false := by have := bool_ne _ _ e; rw [c] at this; simpa using this
        rw [c, c2] at this; exact this
    have dc : ∀ y, D false y = D false false := fun y => by cases y; rfl; exact key
    exact hne (by rw [dx, dx (f a2 k2), dc (g b1 k1), dc (g b2 k2)])
  -- an AND-like decoder collapses
  have no_and : ∀ c1 c2 c3 : Bool, ¬ ∀ x y, D x y = xor (xor x c1 && xor y c2) c3 := by
    intro c1 c2 c3 hD
    have col := and_collapses (fun a h => xor (f a h) c1) (fun b h => xor (g b h) c2)
      (by obtain ⟨a, h, h', e⟩ := hf; exact ⟨a, h, h', fun q => e (by cases c1 <;> simpa using q)⟩)
      (by obtain ⟨b, h, h', e⟩ := hg; exact ⟨b, h, h', fun q => e (by cases c2 <;> simpa using q)⟩)
      (fun a b h h' => by
        have := hind a b h h'; rw [hD, hD] at this
        revert this; cases xor (f a h) c1 && xor (g b h) c2 <;> cases xor (f a h') c1 && xor (g b h') c2 <;> cases c3 <;> simp)
    exact hne (by rw [hD, hD, col a1 b1 k1, col a2 b2 k2])
  have hD : (∀ x y, D x y = xor x y) ∨ (∀ x y, D x y = !xor x y) := by
    cases e1 : D false false <;> cases e2 : D false true <;> cases e3 : D true false <;> cases e4 : D true true
    all_goals first
      | (left; intro x y; cases x <;> cases y <;> simp_all; done)
      | (right; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_x_only; intro x; cases x <;> simp_all; done)
      | (exfalso; apply no_y_only; intro y; cases y <;> simp_all; done)
      | (exfalso; apply no_and false false false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false false true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false true false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and false true true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true false false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true false true; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true true false; intro x y; cases x <;> cases y <;> simp_all; done)
      | (exfalso; apply no_and true true true; intro x y; cases x <;> cases y <;> simp_all; done)
  refine ⟨hD, fun h0 => ?_⟩
  -- with XOR (or its complement), f a h + g b h never depends on h
  have hx : ∀ a b h, xor (f a h) (g b h) = xor (f a h0) (g b h0) := by
    intro a b h
    rcases hD with d | d
    · have := hind a b h h0; rwa [d, d] at this
    · have := hind a b h h0; rw [d, d] at this; simpa using this
  refine ⟨fun h => xor (f a1 h) (f a1 h0), fun a h => ?_, fun b h => ?_⟩
  · show f a h = xor (f a h0) (xor (f a1 h) (f a1 h0))
    have e1 := hx a b1 h; have e2 := hx a1 b1 h
    revert e1 e2
    generalize f a h = p; generalize f a h0 = q; generalize f a1 h = r; generalize f a1 h0 = s
    generalize g b1 h = t; generalize g b1 h0 = w
    revert p q r s t w; decide
  · show g b h = xor (g b h0) (xor (f a1 h) (f a1 h0))
    have e1 := hx a1 b h
    revert e1
    generalize g b h = p; generalize g b h0 = q; generalize f a1 h = r; generalize f a1 h0 = s
    revert p q r s; decide
end Fusion
section Fusion2
variable {A B H : Type}
/-- The converse: readings with a common field, decoded by XOR, never depend on the shared variable. -/
theorem fusion_xor_works (F : A → Bool) (G : B → Bool) (u : H → Bool) :
    ∀ a b h h', xor (xor (F a) (u h)) (xor (G b) (u h)) = xor (xor (F a) (u h')) (xor (G b) (u h')) := by
  intro a b h h'; cases F a <;> cases G b <;> cases u h <;> cases u h' <;> rfl
end Fusion2
