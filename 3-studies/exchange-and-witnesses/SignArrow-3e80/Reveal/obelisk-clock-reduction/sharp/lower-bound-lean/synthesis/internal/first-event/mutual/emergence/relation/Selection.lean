open RelationLine
-- All bijective choices of a common atomic pairing at each relational class.
def picks (f : ℤ → ℤ) := ∀ z, f z = step false z ∨ f z = step true z
theorem dichotomy (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    f = step false ∨ f = step true := by
  have next (z : ℤ) : f z = -z ↔ f (z+1) = -(z+1) := by
    constructor
    · intro h
      obtain ⟨t,e⟩ := b.2 (-z-1)
      rcases p t with j|j
      · change f t = -1-t at j
        have : t=z := by omega
        subst t;omega
      · change f t = -t at j
        have : t=z+1 := by omega
        rw [← this];exact j
    · intro h
      rcases p z with a|a
      · change f z = -1-z at a
        have := b.1 (show f z = f (z+1) by omega)
        omega
      · exact a
  have fixed (z : ℤ) : f z = -z ↔ f 0 = -0 := by
    induction z using Int.induction_on with
    | zero => rfl
    | succ n h => exact (next n).symm.trans h
    | pred n h =>
      have j := next (-(n:ℤ)-1)
      rw [sub_add_cancel] at j;exact j.trans h
  by_cases q : f 0 = -0
  · exact Or.inr (funext fun z => (fixed z).mpr q)
  · exact Or.inl (funext fun z => (p z).resolve_right (mt (fixed z).mp q))
theorem onlyFree (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    (∀ z, f z ≠ z) ↔ f = step false := by
  constructor
  · intro a;exact (dichotomy f p b).resolve_right (fun h => a 0 (by rw [h];rfl))
  · rintro rfl z;change -1-z ≠ z;omega
theorem backtrack (f : ℤ → ℤ) (p : picks f) (b : Function.Bijective f) :
    Function.Involutive f := by
  rcases dichotomy f p b with rfl|rfl
  · exact inv false
  · exact inv true
