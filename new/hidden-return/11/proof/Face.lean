import OneWait
namespace Face

-- On any positive atom a repetition forbids agreement at every remote date.
theorem constant_on_repeat {D : Nat → Prop} (a c : Nat → Bool)
    (excluded : ∀ i j, D i → a j ≠ c i) (repeats : ∃ i, D i) :
    ∀ x y, a x=a y := by
  obtain ⟨i,hi⟩ := repeats
  intro x y
  have hx := excluded i x hi
  have hy := excluded i y hi
  cases hc : c i <;> cases ax : a x <;> cases ay : a y <;> grind

theorem no_repeat (c : Nat → Bool) (alt : ∀ i, c (i+1) ≠ c i) :
    ∀ i, c (i+2) = c i := by
  intro i
  have h := alt i
  have k := alt (i+1)
  cases h0 : c i <;> cases h1 : c (i+1) <;> cases h2 : c (i+2) <;> grind

theorem cancel (c d k : Rat) (same : c+d=k) (next : c-d=k) :
    d=0 ∧ c=k := by grind

theorem orbit_four (a b : Nat → Rat)
    (u : ∀ i, a i=b (i+1)) (v : ∀ i, b i= -a (i+1)) :
    ∀ i, a (i+2)= -a i ∧ a (i+4)=a i := by
  intro i
  have := u i
  have e := v (i+1)
  have := u (i+2)
  have f := v (i+3)
  grind

#print axioms constant_on_repeat
#print axioms no_repeat
#print axioms cancel
#print axioms orbit_four
end Face
