namespace Release
variable {X D σ ρ κ : Type} (S : X → σ) (R : D → X → ρ) (Q : D → X → κ)
/-- Forced equal: equal encoder reading, or some reader with the same view and the same answer, closed under
    symmetry and chains. -/
inductive Forced : X → X → Prop
  | enc {x y} : S x = S y → Forced x y
  | reader {x y} (d : D) : R d x = R d y → Q d x = Q d y → Forced x y
  | refl (x) : Forced x x
  | symm {x y} : Forced x y → Forced y x
  | trans {x y z} : Forced x y → Forced y z → Forced x z
/-- A conflict: some reader with the same view and a different answer. -/
def Conflict (x y : X) : Prop := ∃ d, R d x = R d y ∧ Q d x ≠ Q d y
/-- The three conditions on one message L (`obl-reconciliation-20261220/Release.md`, lines 9 to 11). -/
def Legal {A : Type} (L : X → A) : Prop :=
  (∀ x y, S x = S y → L x = L y) ∧
  (∀ d x y, R d x = R d y → Q d x = Q d y → L x = L y) ∧
  (∀ d x y, R d x = R d y → L x = L y → Q d x = Q d y)
theorem legal_const {A : Type} (L : X → A) (h : Legal S R Q L) {x y : X} (f : Forced S R Q x y) : L x = L y := by
  induction f with
  | enc e => exact h.1 _ _ e
  | reader d e1 e2 => exact h.2.1 d _ _ e1 e2
  | refl => rfl
  | symm _ ih => exact ih.symm
  | trans _ _ ih1 ih2 => exact ih1.trans ih2
def forcedSetoid : Setoid X := ⟨Forced S R Q, ⟨Forced.refl, Forced.symm, Forced.trans⟩⟩
/-- One message for several readers: a legal message exists (unrestricted alphabet) exactly when no conflict has
    both ends in one forced class. -/
theorem message_exists_iff :
    (∃ (A : Type) (L : X → A), Legal S R Q L) ↔ ¬ ∃ x y, Forced S R Q x y ∧ Conflict R Q x y := by
  constructor
  · intro ⟨A, L, h⟩ ⟨x, y, f, d, e1, e2⟩
    exact e2 (h.2.2 d x y e1 (legal_const S R Q L h f))
  · intro hno
    refine ⟨Quotient (forcedSetoid S R Q), fun x => Quotient.mk _ x, ?_, ?_, ?_⟩
    · intro x y e; exact Quotient.sound (Forced.enc e)
    · intro d x y e1 e2; exact Quotient.sound (Forced.reader d e1 e2)
    · intro d x y e1 e2
      apply Classical.byContradiction; intro hq
      exact hno ⟨x, y, Quotient.exact e2, d, e1, hq⟩
/-- And a given alphabet A suffices exactly when the forced classes can be coloured from A so that every conflict
    gets two colours. -/
theorem alphabet_iff (A : Type) :
    (∃ L : X → A, Legal S R Q L) ↔
    ∃ c : Quotient (forcedSetoid S R Q) → A, ∀ x y, Conflict R Q x y →
      c (Quotient.mk _ x) ≠ c (Quotient.mk _ y) := by
  constructor
  · intro ⟨L, h⟩
    refine ⟨Quotient.lift L (fun x y f => legal_const S R Q L h f), fun x y ⟨d, e1, e2⟩ e => ?_⟩
    exact e2 (h.2.2 d x y e1 e)
  · intro ⟨c, hc⟩
    refine ⟨fun x => c (Quotient.mk _ x), ?_, ?_, ?_⟩
    · intro x y e; show c _ = c _; rw [Quotient.sound (Forced.enc e : Forced S R Q x y)]
    · intro d x y e1 e2; show c _ = c _; rw [Quotient.sound (Forced.reader d e1 e2 : Forced S R Q x y)]
    · intro d x y e1 e2
      apply Classical.byContradiction; intro hq
      exact hc x y ⟨d, e1, hq⟩ e2
end Release
