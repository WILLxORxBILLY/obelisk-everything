namespace Four
-- Products chronological. Only cancellation, identity and associativity are used.
structure Law (X : Type) where
  m : X → X → X
  e : X
  assoc : ∀ a b c, m (m a b) c = m a (m b c)
  left : ∀ a, m e a = a
  right : ∀ a, m a e = a
  cancel : ∀ a b c, m a b = m a c → b = c
  cancelR : ∀ a b c, m b a = m c a → b = c

variable {X : Type} (L : Law X)
local infixl:70 " ⋆ " => L.m

-- Equalities supplied by closed histories under a nontrivial cycle and prefix reuse.
theorem identities (a b c : X)
    (ab : a ⋆ a = b ⋆ b) (ac : a ⋆ a = c ⋆ c)
    (pos : a ⋆ b ⋆ c = b ⋆ c ⋆ a)
    (neg : b ⋆ a ⋆ c = c ⋆ b ⋆ a) (neg' : b ⋆ a ⋆ c = a ⋆ c ⋆ b) :
    let s := a ⋆ a
    let u := a ⋆ b ⋆ c
    let v := b ⋆ a ⋆ c
    u ⋆ u = v ⋆ v ∧ u ⋆ v = s ⋆ s ⋆ s := by
  dsimp only
  constructor
  · calc
      _ = (b ⋆ c ⋆ a) ⋆ (a ⋆ b ⋆ c) := by rw [← pos]
      _ = (b ⋆ c) ⋆ (a ⋆ a) ⋆ (b ⋆ c) := by simp only [L.assoc]
      _ = (b ⋆ c) ⋆ (b ⋆ b) ⋆ (b ⋆ c) := by rw [ab]
      _ = (b ⋆ c ⋆ b) ⋆ (b ⋆ b) ⋆ c := by simp only [L.assoc]
      _ = (b ⋆ c ⋆ b) ⋆ (a ⋆ a) ⋆ c := by rw [ab]
      _ = b ⋆ (c ⋆ b ⋆ a) ⋆ (a ⋆ c) := by simp only [L.assoc]
      _ = b ⋆ (a ⋆ c ⋆ b) ⋆ (a ⋆ c) := by rw [← neg,neg']
      _ = _ := by simp only [L.assoc]
  · calc
      _ = a ⋆ b ⋆ (c ⋆ b ⋆ a) ⋆ c := by simp only [L.assoc]
      _ = a ⋆ b ⋆ (b ⋆ a ⋆ c) ⋆ c := by rw [← neg]
      _ = a ⋆ (b ⋆ b) ⋆ a ⋆ (c ⋆ c) := by simp only [L.assoc]
      _ = _ := by rw [← ab,← ac]; simp only [L.assoc]

theorem distinct (s u v : X)
    (hu : u ≠ L.e) (hv : v ≠ L.e) (ne : u ≠ v)
    (same : u ⋆ u = v ⋆ v) (pair : u ⋆ v = s ⋆ s ⋆ s) :
    s ≠ u ∧ s ≠ v := by
  constructor
  · intro h
    subst u
    have q := L.cancel s v (s ⋆ s) (pair.trans (L.assoc s s s))
    rw [q] at same
    have z := L.cancel (s ⋆ s) L.e (s ⋆ s) ((L.right _).trans same)
    exact hv (q.trans z.symm)
  · intro h
    subst v
    have q := L.cancelR s u (s ⋆ s) pair
    rw [q] at same
    have z := L.cancel (s ⋆ s) (s ⋆ s) L.e (same.trans (L.right _).symm)
    exact hu (q.trans z)

theorem minimum (s u v : X)
    (hs : s ≠ L.e) (hu : u ≠ L.e) (hv : v ≠ L.e) (ne : u ≠ v)
    (same : u ⋆ u = v ⋆ v) (pair : u ⋆ v = s ⋆ s ⋆ s)
    (slots : ∀ x, (x = s ∨ x = u) →
      x ⋆ x = L.e ∨ x ⋆ x = s ∨ x ⋆ x = u ∨ x ⋆ x = v) :
    s ⋆ s = L.e ∧ u ⋆ u = L.e ∧ v ⋆ v = L.e ∧ u ⋆ v = s := by
  obtain ⟨su,sv⟩ := distinct L s u v hu hv ne same pair
  have ss : s ⋆ s = L.e := by
    rcases slots s (.inl rfl) with h|h|h|h
    · exact h
    · exact (hs (L.cancel s s L.e (h.trans (L.right _).symm))).elim
    · rw [h] at pair
      exact (sv (L.cancel u s v pair.symm)).elim
    · rw [L.assoc,h] at pair
      exact (su (L.cancelR v s u pair.symm)).elim
  rw [ss,L.left] at pair
  have uu : u ⋆ u = L.e := by
    rcases slots u (.inr rfl) with h|h|h|h
    · exact h
    · exact (ne (L.cancel u u v (h.trans pair.symm))).elim
    · exact (hu (L.cancel u u L.e (h.trans (L.right _).symm))).elim
    · exact (hv (L.cancel v v L.e (same.symm.trans (h.trans (L.right _).symm)))).elim
  exact ⟨ss,uu,same.symm.trans uu,pair⟩
end Four

#print axioms Four.identities
#print axioms Four.distinct
#print axioms Four.minimum
