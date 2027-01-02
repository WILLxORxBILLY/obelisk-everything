
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem B_sm_right (b : Bool) (u r : V) : C.B r (C.sm b u) = (b && C.B r u) := by
  rw [C.B_symm, C.B_sm_left, C.B_symm]
theorem zero_of_perp (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (v : V) (h : ∀ z, C.B z v = false) :
    v = C.zero := Classical.byContradiction fun hv => by
  obtain ⟨y, hy⟩ := nondeg v hv; rw [h y] at hy; cases hy
/-- Three-way prescription: if r is outside the span of two distinct nonzero p, q, some z is silent with p and q and
    active with r. -/
theorem prescribe3 (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (p q r : V) (hp : p ≠ C.zero) (hq : q ≠ C.zero)
    (hpq : p ≠ q) (hr : ∀ c1 c2 : Bool, C.add (C.sm c1 p) (C.sm c2 q) ≠ r) :
    ∃ z, C.B z p = false ∧ C.B z q = false ∧ C.B z r = true := by
  apply Classical.byContradiction; intro hno
  have H : ∀ z, C.B z p = false → C.B z q = false → C.B z r = false := fun z h1 h2 => by
    cases h3 : C.B z r; rfl; exact absurd ⟨z, h1, h2, h3⟩ hno
  obtain ⟨u, hu1, hu2⟩ := C.prescribe nondeg p q hp hq hpq true false
  obtain ⟨w, hw1, hw2⟩ := C.prescribe nondeg p q hp hq hpq false true
  have law : ∀ z, C.B z r = xor (C.B z p && C.B u r) (C.B z q && C.B w r) := by
    intro z
    let z' := C.add (C.add z (C.sm (C.B z p) u)) (C.sm (C.B z q) w)
    have e1 : C.B z' p = false := by
      simp only [z', C.B_add_left, C.B_sm_left, hu1, hw1]; cases C.B z p <;> cases C.B z q <;> rfl
    have e2 : C.B z' q = false := by
      simp only [z', C.B_add_left, C.B_sm_left, hu2, hw2]; cases C.B z p <;> cases C.B z q <;> rfl
    have := H z' e1 e2
    simp only [z', C.B_add_left, C.B_sm_left] at this
    revert this; cases C.B z r <;> cases C.B z p <;> cases C.B z q <;> cases C.B u r <;> cases C.B w r <;> simp
  have hv := C.zero_of_perp nondeg (C.add r (C.add (C.sm (C.B u r) p) (C.sm (C.B w r) q))) (fun z => by
    rw [C.B_add_right, C.B_add_right, C.B_sm_right, C.B_sm_right, law z]
    cases C.B z p <;> cases C.B z q <;> cases C.B u r <;> cases C.B w r <;> rfl)
  exact hr _ _ (C.eq_of_add_zero _ _ hv).symm
theorem span2 (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x y v : V) (hx : x ≠ C.zero) (hy : y ≠ C.zero)
    (hxy : x ≠ y) (h : ∀ a, C.B a x = false → C.B a y = false → C.B a v = false) :
    ∃ c1 c2 : Bool, v = C.add (C.sm c1 x) (C.sm c2 y) := by
  apply Classical.byContradiction; intro hno
  obtain ⟨z, h1, h2, h3⟩ := C.prescribe3 nondeg x y v hx hy hxy (fun c1 c2 e => hno ⟨c1, c2, e.symm⟩)
  rw [h z h1 h2] at h3; cases h3
theorem turn_fixes (a v : V) (ha : a ≠ C.zero) (h : C.T a v = v) : C.B a v = false := by
  unfold T at h
  cases e : C.B a v
  · rfl
  · rw [e] at h; simp only [if_true] at h
    have e := congrArg (C.add v) h
    rw [← C.add_assoc, C.add_self, C.zero_add'] at e
    exact absurd e ha
theorem turn_moves (x x' : V) (h : C.B x x' = true) : C.T (C.add x x') x = x' := by
  unfold T
  rw [C.B_add_left, C.B_self, C.B_symm, h]
  simp only [Bool.false_xor, if_true]
  rw [← C.add_assoc, C.add_self, C.zero_add']
theorem turn_keeps (a v : V) (h : C.B a v = false) : C.T a v = v := by unfold T; rw [h]; rfl
/-- Turns act transitively on nonzero vectors (at most two turns). -/
theorem vec_trans (nondeg : ∀ v, v ≠ C.zero → ∃ y, C.B y v = true) (x x' : V) (hx : x ≠ C.zero) (hx' : x' ≠ C.zero) :
    ∃ a b, C.T a (C.T b x) = x' := by
  by_cases e : x = x'
  · exact ⟨C.zero, C.zero, by rw [C.T_by_zero, C.T_by_zero, e]⟩
  cases hb : C.B x x'
  · obtain ⟨z, hz1, hz2⟩ := C.prescribe nondeg x x' hx hx' e true true
    refine ⟨C.add z x', C.add x z, ?_⟩
    rw [C.turn_moves x z (by rw [C.B_symm]; exact hz1), C.turn_moves z x' hz2]
  · exact ⟨C.add x x', C.zero, by rw [C.T_by_zero, C.turn_moves x x' hb]⟩
end Comparison
