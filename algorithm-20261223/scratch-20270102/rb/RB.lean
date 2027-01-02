/-! Two record theorems, proved here independently of the record's own Lean files. -/
namespace RecordBits
/-- On one unresolved class, a sufficient one-bit record is the required answer or its complement
    (the record's `oneBit`, ALGORITHM.md section 1.1). -/
theorem oneBit {X : Type} (q r : X → Bool) (h0 : ∃ x, q x = false) (h1 : ∃ y, q y = true) :
    (∀ i j, r i = r j → q i = q j) ↔ ∃ c : Bool, ∀ x, r x = (q x ^^ c) := by
  constructor
  · intro h
    obtain ⟨x0, hx0⟩ := h0
    obtain ⟨y0, hy0⟩ := h1
    refine ⟨r x0, fun x => ?_⟩
    have hy : r y0 ≠ r x0 := fun e => by have := h _ _ e; rw [hx0, hy0] at this; exact Bool.noConfusion this
    by_cases e : r x = r x0
    · have := h _ _ e; rw [hx0] at this; rw [this, e]; simp
    · have ex : r x = r y0 := by
        revert e hy; cases r x <;> cases r x0 <;> cases r y0 <;> simp
      have := h _ _ ex; rw [hy0] at this; rw [this]
      revert e; cases r x <;> cases r x0 <;> simp
  · intro ⟨c, hc⟩ i j e
    rw [hc i, hc j] at e
    revert e; cases q i <;> cases q j <;> cases c <;> simp
def flip {I : Type} (s : I → Bool) : I → Bool := fun i => !(s i)
def relation {I : Type} (r : I) (s : I → Bool) : I → Bool := fun i => s r ^^ s i
/-- The Relative Route Theorem's core: two route strings have the same comparisons with a reference exactly when
    they are equal or complementary (the record's `relativeIff`). -/
theorem relative_iff {I : Type} (r : I) (s t : I → Bool) : relation r s = relation r t ↔ s = t ∨ s = flip t := by
  constructor
  · intro h
    have hi : ∀ i, (s r ^^ s i) = (t r ^^ t i) := fun i => congrFun h i
    by_cases e : s r = t r
    · left; funext i; have := hi i; rw [e] at this; revert this; cases t r <;> cases s i <;> cases t i <;> simp
    · right; funext i; have := hi i; simp only [flip]; revert this e
      cases s r <;> cases t r <;> cases s i <;> cases t i <;> simp
  · intro h
    rcases h with rfl | rfl
    · rfl
    · funext i; simp only [relation, flip]; cases t r <;> cases t i <;> rfl
/-- Each comparison pattern with a zero at the reference occurs, so the classes correspond to these patterns:
    2^(n-1) of them for n named pairs. -/
theorem pattern_occurs {I : Type} (r : I) (p : I → Bool) (hp : p r = false) : relation r p = p := by
  funext i; simp [relation, hp]
theorem relation_ref {I : Type} (r : I) (s : I → Bool) : relation r s r = false := by
  simp [relation]
end RecordBits
