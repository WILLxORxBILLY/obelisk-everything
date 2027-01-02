import Std
namespace Walk
variable {X Q R I A : Type}

/-- Original force test for a panel. -/
def Forces (read : I → X → R) (target : X → Q) (keep : I → Prop) : Prop :=
  ∀ u v, (∀ i, keep i → read i u = read i v) → target u = target v

theorem cut (read : I → X → R) (target : X → Q) (keep : I → Prop) :
    Forces read target keep ↔
    ∀ u v, target u ≠ target v → ∃ i, keep i ∧ read i u ≠ read i v := by
  constructor
  · intro f u v h
    apply Classical.byContradiction
    intro miss
    apply h
    apply f u v
    intro i hi
    apply Classical.byContradiction
    intro d
    exact miss ⟨i, hi, d⟩
  · intro hits u v eq
    apply Classical.byContradiction
    intro h
    obtain ⟨i, hi, d⟩ := hits u v h
    exact d (eq i hi)

/-- Two half-walks suffice iff no unresolved distinction is shared. -/
theorem join (read : I → X → R) (target : X → Q) (l r : I → Prop) :
    Forces read target (fun i => l i ∨ r i) ↔
    ∀ u v, target u ≠ target v →
      (∀ i, l i → read i u = read i v) →
      (∀ i, r i → read i u = read i v) → False := by
  constructor
  · intro h u v diff a b
    exact diff (h u v (fun i hi => hi.elim (a i) (b i)))
  · intro h u v eq
    apply Classical.byContradiction
    intro d
    exact h u v d (fun i p => eq i (.inl p)) (fun i p => eq i (.inr p))

/-- Moving the questions and state covariantly gives no new information. -/
theorem covariant (state : A → X → X) (reader : A → I → I) (obs : I → X → R)
    (equiv : ∀ a i x, obs (reader a i) (state a x) = obs i x)
    (w : List A) (i : I) (x : X) :
    obs (w.foldl (fun v a => reader a v) i) (w.foldl (fun v a => state a v) x) = obs i x := by
  induction w generalizing i x with
  | nil => rfl
  | cons a w ih =>
    exact (ih (reader a i) (state a x)).trans (equiv a i x)

/-- Meeting at an ordered signed frame. -/
theorem meet (step undo : A → X → X)
    (cancel : ∀ a x y, step a x = y ↔ x = undo a y)
    (w : List A) (x y : X) :
    w.foldl (fun v a => step a v) x = y ↔ x = w.foldr undo y := by
  induction w generalizing x with
  | nil => exact Iff.rfl
  | cons a w ih => exact (ih (step a x)).trans (cancel a x _)

theorem parity (step : A → X → X) (color : X → Nat)
    (flip : ∀ a x, color (step a x) + color x = 1)
    (w : List A) (x : X) :
    color (w.foldl (fun v a => step a v) x) % 2 = (color x + w.length) % 2 := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [List.foldl_cons, List.length_cons, ih]
    have := flip a x
    omega

theorem noOdd (step : A → X → X) (color : X → Nat)
    (flip : ∀ a x, color (step a x) + color x = 1)
    (w : List A) (x : X) (closed : w.foldl (fun v a => step a v) x = x) :
    w.length % 2 = 0 := by
  have p := parity step color flip w x
  rw [closed] at p
  omega

theorem unsupported (t r : Nat) (pt : 0 < t)
    (first : 14*t+39*r ≤ 12*t+40*r)
    (last : 14*t+39*r ≤ 15*t+38*r) : False := by omega

end Walk
#print axioms Walk.cut
#print axioms Walk.join
#print axioms Walk.covariant
#print axioms Walk.meet
#print axioms Walk.noOdd
#print axioms Walk.unsupported
