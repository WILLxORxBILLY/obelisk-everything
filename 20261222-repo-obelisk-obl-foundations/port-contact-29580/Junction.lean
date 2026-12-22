import Init
set_option autoImplicit false
namespace Contact
variable {P : Type}
def Edge (a b : P) (x : P) : Prop := x = a ∨ x = b
def Meet (A B : P → Prop) : Prop := ∃ x, A x ∧ B x
def SymDiff (A B : P → Prop) (x : P) : Prop := (A x ∧ ¬ B x) ∨ (B x ∧ ¬ A x)
def Coincide (A B : P → Prop) : Prop := ∀ x, A x ↔ B x

-- The parity-one branch of the turn on actual port sets.
theorem pivot (a b c : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Coincide (SymDiff (Edge a b) (Edge b c)) (Edge a c) := by
  unfold Coincide SymDiff Edge
  grind

theorem hits (x y : P) (C : P → Prop) : Meet (Edge x y) C ↔ C x ∨ C y := by
  constructor
  · rintro ⟨w, h, hw⟩
    rcases h with rfl | rfl <;> simp [hw]
  · intro h
    rcases h with hx | hy
    · exact ⟨x,Or.inl rfl,hx⟩
    · exact ⟨y,Or.inr rfl,hy⟩

-- For a known one-port junction, recover membership of any two-port third owner.
theorem junction (a b c u v : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    Edge u v b ↔ (Meet (Edge a b) (Edge u v) ∧ Meet (Edge b c) (Edge u v) ∧
    ¬ Coincide (SymDiff (Edge a b) (Edge b c)) (Edge u v)) := by
  have eq : Coincide (SymDiff (Edge a b) (Edge b c)) (Edge u v) ↔
            Coincide (Edge a c) (Edge u v) :=
    ⟨fun h x => (pivot a b c ab ac bc x).symm.trans (h x),
     fun h x => (pivot a b c ab ac bc x).trans (h x)⟩
  rw [eq,hits,hits]
  unfold Coincide Edge
  constructor
  · intro h
    refine ⟨Or.inr h, Or.inl h, fun bad => ?_⟩
    have e := (bad b).mpr h
    grind
  · rintro ⟨ha,hc,hn⟩
    apply Classical.byContradiction
    intro h
    apply hn
    intro x
    grind

-- When the third attachment is distinct from both, one post-turn meeting test suffices.
theorem one_test (a b c u v : P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (h₁ : Meet (Edge a b) (Edge u v))
    (n₁ : ¬ Coincide (Edge a b) (Edge u v)) (n₂ : ¬ Coincide (Edge b c) (Edge u v)) :
    Edge u v b ↔ ¬ Meet (SymDiff (Edge a b) (Edge b c)) (Edge u v) := by
  have hq : SymDiff (Edge a b) (Edge b c) = Edge a c :=
    funext fun x => propext (pivot a b c ab ac bc x)
  rw [hq,hits]
  rw [hits] at h₁
  unfold Coincide Edge at *
  constructor
  · intro h t
    rcases t with e | e
    · apply n₁
      intro x
      grind
    · apply n₂
      intro x
      grind
  · grind

#print axioms pivot
#print axioms junction
#print axioms one_test
end Contact
