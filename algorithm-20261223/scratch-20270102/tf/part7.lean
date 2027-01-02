
/-! ## 50. The braid is forced (DICTIONARY.md row 13: "Effect-preserving passage R(a,x) = (T_a(x), a)"). -/
namespace Comparison
variable {V : Type} (C : Comparison V)
/-- With a separating comparison, a turn determines its vector. -/
theorem turns_determine (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (y w : V)
    (h : ∀ v, C.T y v = C.T w v) : y = w := by
  have half : ∀ y w : V, (∀ v, C.T y v = C.T w v) → y ≠ C.zero → y = w := by
    intro y w h hy
    obtain ⟨v, hv⟩ := nondeg y hy
    have e := h v
    unfold T at e; rw [C.B_symm, hv] at e; simp only [if_true] at e
    cases hw : C.B w v
    · rw [hw] at e; simp only [Bool.false_eq_true, if_false] at e
      have e2 := congrArg (C.add v) e
      rw [← C.add_assoc, C.add_self, C.zero_add'] at e2; exact absurd e2 hy
    · rw [hw] at e; simp only [if_true] at e
      have e2 := congrArg (C.add v) e
      rwa [← C.add_assoc, ← C.add_assoc, C.add_self, C.zero_add', C.zero_add'] at e2
  by_cases hy : y = C.zero
  · by_cases hw : w = C.zero
    · rw [hy, hw]
    · exact (half w y (fun v => (h v).symm) hw).symm
  · exact half y w h hy
/-- The braid is forced: the only y with T_y T_a = T_a T_x is y = T_a(x). -/
theorem braid_forced (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (a x y : V)
    (h : ∀ v, C.T y (C.T a v) = C.T a (C.T x v)) : y = C.T a x := by
  apply C.turns_determine nondeg
  intro v
  have e := h (C.T a v)
  rw [C.T_invol] at e
  rw [e, ← C.conj]
/-- And it works: T_{T_a x} T_a = T_a T_x. -/
theorem braid_works (a x v : V) : C.T (C.T a x) (C.T a v) = C.T a (C.T x v) := by
  rw [← C.conj, C.T_invol]
end Comparison
