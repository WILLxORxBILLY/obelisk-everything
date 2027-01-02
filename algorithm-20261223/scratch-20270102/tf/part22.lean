
/-! ## 69. The One Bit Witness Theorem, abstract part (`3-studies/exchange-and-witnesses/transport-cost/README.md`,
    lines 21 to 27). A detector reads 1 exactly on a list M of marked states. A positive pair a, b is detected when some
    preparation x gives different readings after T_a T_b and after T_b T_a. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- With B(a, b) = 1, the two orders are inverse up to one more product: T_b T_a T_b T_a = T_a T_b. -/
theorem braid_square (a b y : V) (hab : C.B a b = true) :
    C.T b (C.T a (C.T b (C.T a y))) = C.T a (C.T b y) := by
  have tab : C.T a b = C.add b a := by unfold T; rw [hab]; rfl
  have tba : C.T b a = C.add a b := by unfold T; rw [C.B_symm, hab]; rfl
  rw [C.conj b a (C.T a y), tba]
  conv => rhs; rw [← C.T_invol a y]
  rw [C.conj a b (C.T a y), tab, C.add_comm]
/-- Marks perpendicular to a positive pair hide it: both orders fix every mark. -/
theorem detect_fails (M : List V) (a b : V) (ha : ∀ e ∈ M, C.B e a = false) (hb : ∀ e ∈ M, C.B e b = false) (x : V) :
    (C.T a (C.T b x) ∈ M ↔ C.T b (C.T a x) ∈ M) := by
  have fa : ∀ e ∈ M, C.T a e = e := fun e he => C.turn_keeps a e (by rw [C.B_symm]; exact ha e he)
  have fb : ∀ e ∈ M, C.T b e = e := fun e he => C.turn_keeps b e (by rw [C.B_symm]; exact hb e he)
  constructor
  · intro h
    have hx : x = C.T a (C.T b x) := by
      calc x = C.T b (C.T a (C.T a (C.T b x))) := by rw [C.T_invol, C.T_invol]
        _ = C.T b (C.T a (C.T b x)) := by rw [fa _ h]
        _ = C.T a (C.T b x) := fb _ h
    have hxM : x ∈ M := hx ▸ h
    rw [fa x hxM, fb x hxM]; exact hxM
  · intro h
    have hx : x = C.T b (C.T a x) := by
      calc x = C.T a (C.T b (C.T b (C.T a x))) := by rw [C.T_invol, C.T_invol]
        _ = C.T a (C.T b (C.T a x)) := by rw [fb _ h]
        _ = C.T b (C.T a x) := fa _ h
    have hxM : x ∈ M := hx ▸ h
    rw [fb x hxM, fa x hxM]; exact hxM
/-- Pairwise silent marks whose perpendicular holds no positive pair detect every positive pair, with the
    preparation T_b T_a e for any mark e active with a or b. -/
theorem detect_works (M : List V) (silent : ∀ e ∈ M, ∀ e' ∈ M, C.B e e' = false)
    (lag : ∀ a b, (∀ e ∈ M, C.B e a = false) → (∀ e ∈ M, C.B e b = false) → C.B a b = false)
    (a b : V) (hab : C.B a b = true) : ∃ x, ¬ (C.T a (C.T b x) ∈ M ↔ C.T b (C.T a x) ∈ M) := by
  obtain ⟨e, he, hact⟩ : ∃ e ∈ M, C.B e a = true ∨ C.B e b = true := by
    apply Classical.byContradiction; intro hno
    have ha : ∀ e ∈ M, C.B e a = false := fun e h => by
      cases q : C.B e a
      · rfl
      · exact absurd ⟨e, h, Or.inl q⟩ hno
    have hb : ∀ e ∈ M, C.B e b = false := fun e h => by
      cases q : C.B e b
      · rfl
      · exact absurd ⟨e, h, Or.inr q⟩ hno
    rw [lag a b ha hb] at hab; cases hab
  refine ⟨C.T b (C.T a e), fun iff => ?_⟩
  have out1 : C.T a (C.T b (C.T b (C.T a e))) = e := by rw [C.T_invol, C.T_invol]
  rw [out1, C.braid_square a b e hab] at iff
  have hs := iff.mp he
  -- T_a T_b e is active with e, so it is not a mark
  have act : C.B (C.T a (C.T b e)) e = true := by
    rw [C.B_T_left, C.B_T_left, C.B_self, C.B_T, hab, C.B_symm a e, C.B_symm b e]
    revert hact; cases C.B e a <;> cases C.B e b <;> simp
  rw [silent _ hs e he] at act; cases act
end Comparison
