import Direction

/-! Two-response rigidity on arbitrary binary paired spaces. -/
set_option autoImplicit false
namespace Direction

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]
variable (P : Pairing V W)

def select (Y Z : V → W) (b : V → Bool) (s : V) : W :=
  if b s then Z s else Y s

theorem selector_test {Y Z : V → W} (hy : fits P Y) (hz : fits P Z) (b : V → Bool) :
    fits P (select Y Z b) ↔
      ∀ s t, P.B (s+t) (Y s + Z s) = true → b s = b t := by
  have f (s t : V) :
      P.B (s+t) (Y s + select Y Z b s) =
        (b s && P.B (s+t) (Y s + Z s)) := by
    cases hs : b s <;> simp [select,hs,P.twoW,zero_right]
  have g (s t : V) :
      P.B (s+t) (Y t + select Y Z b t) =
        (b t && P.B (s+t) (Y s + Z s)) := by
    rw [same P (difference P hy hz) s t,add_comm s t,f]
  constructor
  · intro h s t e
    have a := same P (difference P hy h) s t
    rw [f,g,e] at a
    simpa using a
  · intro h s t e
    have a := f s t
    have c := g s t
    have eq : P.B (s+t) (Y s + select Y Z b s) = P.B (s+t) (Y t + select Y Z b t) := by
      rw [a,c]
      cases w : P.B (s+t) (Y s + Z s)
      · simp
      · rw [h s t w]
    have k := hy s t e
    rw [P.right,P.right] at eq
    rw [P.right] at k ⊢
    revert eq k
    generalize P.B (s+t) (Y s) = i
    generalize P.B (s+t) (Y t) = j
    generalize P.B (s+t) (select Y Z b s) = m
    generalize P.B (s+t) (select Y Z b t) = n
    cases i <;> cases j <;> cases m <;> cases n <;> decide

theorem detects {w : W} (hw : w ≠ 0) : ∃ r, P.B r w = true := by
  by_contra h
  apply hw
  apply P.sep
  intro r
  rw [zero_right]
  exact (Bool.not_eq_true _).mp (fun e => h ⟨r,e⟩)

theorem both {w u : W} (hw : w ≠ 0) (hu : u ≠ 0) :
    ∃ r, P.B r w = true ∧ P.B r u = true := by
  obtain ⟨x,hx⟩ := detects P hw
  obtain ⟨y,hy⟩ := detects P hu
  cases a : P.B x u
  · cases b : P.B y w
    · exact ⟨x+y, by rw [P.left,hx,b]; rfl, by rw [P.left,a,hy]; rfl⟩
    · exact ⟨y,b,hy⟩
  · exact ⟨x,hx,a⟩

theorem constant_on_support {D : V → W} (h : silent P D) (b : V → Bool)
    (hf : ∀ s t, P.B (s+t) (D s) = true → b s = b t)
    {s t : V} (hs : D s ≠ 0) (ht : D t ≠ 0) : b s = b t := by
  cases e : P.B (s+t) (D s)
  · have d := (same P h s t).symm.trans e
    obtain ⟨x,a,c⟩ := both P hs ht
    have i := hf s (s+x) (by rw [← add_assoc,P.twoV,zero_add,a])
    have j := hf t (s+x) (by rw [← add_assoc,add_comm t s,P.left,d,c]; rfl)
    exact i.trans j.symm
  · exact hf s t e

theorem rigid {Y Z : V → W} (hy : fits P Y) (hz : fits P Z) (b : V → Bool) :
    fits P (select Y Z b) ↔ select Y Z b = Y ∨ select Y Z b = Z := by
  constructor
  · intro h
    have c {s t : V} := constant_on_support (s := s) (t := t) P (difference P hy hz) b ((selector_test P hy hz b).mp h)
    have nz : ∀ s, Y s ≠ Z s → Y s + Z s ≠ 0 := by
      intro s ne e
      apply ne
      exact add_right_cancel (e.trans (P.twoW (Z s)).symm)
    by_cases m : ∃ s, Y s ≠ Z s ∧ b s = true
    · obtain ⟨s,h₁,h₂⟩ := m
      right
      funext t
      by_cases eq : Y t = Z t
      · simp [select,eq]
      have z := (c (nz t eq) (nz s h₁)).trans h₂
      simp [select,z]
    · left
      funext t
      by_cases eq : Y t = Z t
      · simp [select,eq]
      have z : b t = false := (Bool.not_eq_true _).mp (fun e => m ⟨t,eq,e⟩)
      simp [select,z]
  · rintro (e|e)
    · rwa [e]
    · rwa [e]

#print axioms selector_test
#print axioms both
#print axioms constant_on_support
#print axioms rigid
end Direction
