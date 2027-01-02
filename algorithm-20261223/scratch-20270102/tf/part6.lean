
/-! ## 49. The two forcing theorems are sharp. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- The turn is such a symmetry, and it is not the identity. With turn_forced: the unique nonidentity one. -/
theorem turn_exists (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a : V) (ha : a ≠ C.zero) :
    (∀ x y, C.B (C.T a x) (C.T a y) = C.B x y) ∧ (∀ v, ∃ w, C.T a w = v) ∧
    (∀ x, C.B a x = false → C.T a x = x) ∧ (∃ x, C.T a x ≠ x) := by
  refine ⟨C.T_preserves_B a, fun v => ⟨C.T a v, C.T_invol a v⟩, C.turn_keeps a, ?_⟩
  obtain ⟨y, hy⟩ := nondeg a ha
  refine ⟨y, fun e => ha ?_⟩
  unfold T at e; rw [C.B_symm, hy] at e; simp only [if_true] at e
  have e2 := congrArg (C.add y) e
  rwa [← C.add_assoc, C.add_self, C.zero_add'] at e2
/-- Nondegeneracy is needed: a nonzero radical vector r other than a gives a third symmetry fixing a^⊥. -/
theorem turn_needs_nondeg (a r : V) (hr : ∀ v, C.B r v = false) (hr0 : r ≠ C.zero) (hra : r ≠ a) (x0 : V)
    (hx0 : C.B a x0 = true) : let g := fun x => C.add x (C.sm (C.B a x) r)
    (∀ x y, C.B (g x) (g y) = C.B x y) ∧ (∀ v, ∃ w, g w = v) ∧ (∀ x, C.B a x = false → g x = x) ∧
    g x0 ≠ x0 ∧ g x0 ≠ C.T a x0 := by
  intro g
  have hr' : ∀ v, C.B v r = false := fun v => by rw [C.B_symm]; exact hr v
  have gg : ∀ x, g (g x) = x := fun x => by
    show C.add (C.add x (C.sm (C.B a x) r)) (C.sm (C.B a (C.add x (C.sm (C.B a x) r))) r) = x
    rw [C.B_add_right, C.B_sm_right, hr' a]
    simp only [Bool.and_false, Bool.xor_false]
    rw [C.add_assoc, C.add_self, C.add_zero]
  refine ⟨fun x y => ?_, fun v => ⟨g v, gg v⟩, fun x hx => ?_, ?_, ?_⟩
  · show C.B (C.add x (C.sm (C.B a x) r)) (C.add y (C.sm (C.B a y) r)) = C.B x y
    simp only [C.B_add_left, C.B_add_right, C.B_sm_left, C.B_sm_right, hr, hr', Bool.and_false, Bool.xor_false]
  · show C.add x (C.sm (C.B a x) r) = x; rw [hx]; exact C.add_zero x
  · show C.add x0 (C.sm (C.B a x0) r) ≠ x0
    rw [hx0]; intro e
    have e2 := congrArg (C.add x0) e
    rw [← C.add_assoc, C.add_self, C.zero_add'] at e2; exact hr0 e2
  · show C.add x0 (C.sm (C.B a x0) r) ≠ C.T a x0
    unfold T; rw [hx0]; simp only [if_true]; intro e
    have e2 := congrArg (C.add x0) e
    rw [← C.add_assoc, ← C.add_assoc, C.add_self, C.zero_add', C.zero_add'] at e2; exact hra e2
/-- Without productivity: silence respects every turn and cancels cyclically, and it never produces. -/
theorem silence_survives : let G : V → V → V := fun _ _ => C.zero
    (∀ a x y, G (C.T a x) (C.T a y) = C.T a (G x y)) ∧
    (∀ x y z, C.add (C.add (G (G x y) z) (G (G y z) x)) (G (G z x) y) = C.zero) ∧ ¬ ∃ a b, G a b ≠ C.zero := by
  intro G
  refine ⟨fun a _ _ => (C.T_zero a).symm, fun _ _ _ => ?_, fun ⟨_, _, h⟩ => h rfl⟩
  show C.add (C.add C.zero C.zero) C.zero = C.zero; rw [C.add_zero, C.add_zero]
/-- Without cyclic cancellation: the plain sum respects every turn and produces, but it does not cancel. -/
theorem sum_survives_but_fails (x y : V) (hxy : C.Ind2 x y) :
    (∀ a u v, C.add (C.T a u) (C.T a v) = C.T a (C.add u v)) ∧
    (C.add x y ≠ C.zero ∧ C.add x y ≠ x ∧ C.add x y ≠ y) ∧
    C.add (C.add (C.add (C.add x x) x) (C.add (C.add x x) x)) (C.add (C.add x x) x) ≠ C.zero := by
  refine ⟨fun a u v => (C.T_linear a u v).symm, ⟨C.add_ne_zero x y hxy.2.2, fun e => hxy.2.1 ?_, fun e => hxy.1 ?_⟩, ?_⟩
  · have e2 := congrArg (C.add x) e; rwa [← C.add_assoc, C.add_self, C.zero_add'] at e2
  · have e2 := congrArg (fun w => C.add w y) e
    simp only at e2; rwa [C.add_assoc, C.add_self, C.add_zero] at e2
  · rw [C.add_self, C.zero_add', C.add_self, C.zero_add']; exact hxy.1
section Seven
variable (F : V → V → V) (hF : ∀ a x y, F (C.T a x) (C.T a y) = C.T a (F x y))
  (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true)
include hF nondeg
/-- Every operation that respects every turn is fixed by seven bits: at most 2^3 · 4^2 = 128 operations. -/
theorem seven_bits : F C.zero C.zero = C.zero ∧
    (∃ al : Bool, ∀ a, a ≠ C.zero → F a C.zero = C.sm al a) ∧
    (∃ be : Bool, ∀ a, a ≠ C.zero → F C.zero a = C.sm be a) ∧
    (∃ ga : Bool, ∀ a, a ≠ C.zero → F a a = C.sm ga a) ∧
    (∃ p q : Bool, ∀ a b, C.Ind2 a b → C.B a b = false → F a b = C.add (C.sm p a) (C.sm q b)) ∧
    (∃ p q : Bool, ∀ a b, C.Ind2 a b → C.B a b = true → F a b = C.add (C.sm p a) (C.sm q b)) := by
  have bit : ∀ (v w : V), (w = C.zero ∨ w = v) → ∃ c : Bool, w = C.sm c v := fun v w h => by
    rcases h with h | h
    · exact ⟨false, h⟩
    · exact ⟨true, h⟩
  have one : ∀ (G : V → V) (inv : ∀ a a' c, a ≠ C.zero → a' ≠ C.zero → G a = C.sm c a → G a' = C.sm c a')
      (fm : ∀ a, a ≠ C.zero → G a = C.zero ∨ G a = a), ∃ c : Bool, ∀ a, a ≠ C.zero → G a = C.sm c a := by
    intro G inv fm
    by_cases h : ∃ a0, a0 ≠ C.zero
    · obtain ⟨a0, h0⟩ := h
      obtain ⟨c, hc⟩ := bit a0 (G a0) (fm a0 h0)
      exact ⟨c, fun a ha => inv a0 a c h0 ha hc⟩
    · exact ⟨false, fun a ha => absurd ⟨a, ha⟩ h⟩
  have two : ∀ b : Bool, ∃ p q : Bool, ∀ a a', C.Ind2 a a' → C.B a a' = b →
      F a a' = C.add (C.sm p a) (C.sm q a') := by
    intro b
    by_cases h : ∃ u v, C.Ind2 u v ∧ C.B u v = b
    · obtain ⟨u, v, i, e⟩ := h
      obtain ⟨p, q, hc⟩ := C.form_pair F hF nondeg u v i
      exact ⟨p, q, fun a a' i' e' => C.pair_invariant F hF nondeg u v a a' i i' (by rw [e, e']) p q hc⟩
    · exact ⟨false, false, fun a a' i e => absurd ⟨a, a', i, e⟩ h⟩
  exact ⟨C.form00 F hF nondeg,
    one (fun a => F a C.zero) (fun a a' c h h' => C.x0_invariant F hF nondeg a a' h h' c) (C.form_x0 F hF nondeg),
    one (fun a => F C.zero a) (fun a a' c h h' => C.y0_invariant F hF nondeg a a' h h' c) (C.form_0y F hF nondeg),
    one (fun a => F a a) (fun a a' c h h' => C.xx_invariant F hF nondeg a a' h h' c) (C.form_xx F hF nondeg),
    two false, two true⟩
end Seven
end Comparison
