import Std
namespace Origin
variable {V P : Type}

theorem freeze (F t : V → V) (B : V → V → Bool)
    (step : ∀ x, F x = x ∨ B x (F x) = true)
    (eqv : ∀ x, t (F x) = F (t x))
    (quiet : ∀ x y, t x = x → t y = y → B x y = false)
    (x : V) (hx : t x = x) : F x = x := by
  rcases step x with e | h
  · exact e
  · have h' := quiet x (F x) hx ((eqv x).trans (congrArg F hx))
    simp [h'] at h

private theorem bits (a b c d e f : Bool) :
    a ≠ b → d ≠ e → (a ≠ c → d ≠ f) → (b ≠ c → e ≠ f) →
    (d = a → f = c) ∧ (d ≠ a → f = (!c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp

theorem cut (u v : P → Bool) (i j : P) (h : u i ≠ u j)
    (k : ∀ p q, u p ≠ u q → v p ≠ v q) :
    v = u ∨ v = fun p => !(u p) := by
  have aux := fun p => bits _ _ _ _ _ _ h (k i j h) (k i p) (k j p)
  by_cases d : v i = u i
  · exact Or.inl (funext fun p => (aux p).1 d)
  · exact Or.inr (funext fun p => (aux p).2 d)

-- Extend by the silent zero mask. 'mate' adds the all-port sum.
structure Bank (V P : Type) where
  B : V → V → Bool
  row : V → P → Bool
  pair : P → P → V
  mate : V → V
  odd : V → Prop
  sep : ∀ x y, row x = row y → x = y
  readPair : ∀ x i j, B x (pair i j) = true ↔ row x i ≠ row x j
  complement : ∀ x i, row (mate x) i = !(row x i)
  gate : ∀ x, B x (mate x) = true → odd x
  breaks : ∀ x y, odd x → odd y → B x y = true → B (mate x) y = false
  sym : ∀ x y, B x y = B y x
  link : ∀ x y, odd x → odd y → x = y ∨ B x y = true ∨
    ∃ z, odd z ∧ B x z = true ∧ B z y = true

structure Response (A : Bank V P) (F : V → V) : Prop where
  step : ∀ x, F x = x ∨ A.B x (F x) = true
  keep : ∀ x y, A.B x y = true → A.B (F x) (F y) = true
  pairs : ∀ i j, F (A.pair i j) = A.pair i j
  flat : ∀ x, (∀ i j, A.row x i = A.row x j) → F x = x

variable {A : Bank V P} {F : V → V}
theorem point (R : Response A F) (x : V) (m : F x ≠ x) :
    A.odd x ∧ F x = A.mate x := by
  have k : ∀ i j, A.row x i ≠ A.row x j → A.row (F x) i ≠ A.row (F x) j := by
    intro i j h
    have z := R.keep _ _ ((A.readPair x i j).mpr h)
    rw [R.pairs] at z
    exact (A.readPair _ _ _).mp z
  by_cases w : ∃ i j, A.row x i ≠ A.row x j
  · obtain ⟨i,j,h⟩ := w
    have v := (cut _ _ i j h k).resolve_left fun e => m (A.sep _ _ e)
    have u := A.sep _ _ (v.trans (funext (A.complement x)).symm)
    have t := (R.step x).resolve_left m
    rw [u] at t
    exact ⟨A.gate x t, u⟩
  · exact False.elim (m (R.flat x fun i j => Classical.byContradiction
      fun d => w ⟨i,j,d⟩))

theorem spread (R : Response A F) (x y : V) (m : F x ≠ x)
    (o : A.odd y) (e : A.B x y = true) : F y ≠ y := by
  intro s
  obtain ⟨a,b⟩ := point R x m
  have h := R.keep _ _ e
  rw [s,b,A.breaks x y a o e] at h
  contradiction

theorem rigidity (R : Response A F) :
    (∀ x, F x = x) ∨ ((∀ x, A.odd x → F x = A.mate x) ∧
      (∀ x, ¬ A.odd x → F x = x)) := by
  by_cases all : ∀ x, F x = x
  · exact Or.inl all
  · obtain ⟨x,m⟩ := Classical.not_forall.mp all
    right
    constructor
    · intro y o
      suffices F y ≠ y from (point R y this).2
      rcases A.link x y (point R x m).1 o with rfl | h | ⟨z,p,q,r⟩
      · exact m
      · exact spread R x y m o h
      · exact spread R z y (spread R x z m p q) o r
    · intro y h
      exact Classical.byContradiction fun d => h (point R y d).1

-- A fully moving two-sided history has no least effective update.
theorem noFirst (f : Int → V) (moves : ∀ i, f (i+1) ≠ f i) :
    ¬ ∃ i : Int, ∀ j : Int, f (j+1) ≠ f j → i ≤ j := by
  rintro ⟨i,h⟩
  have := h (i-1) (moves (i-1))
  omega

-- On any ray of a periodic history every full-line block still occurs.
theorem tailBlocks (h : Int → V) (p : Int) (pos : p > 0)
    (per : ∀ i, h (i+p) = h i) (cut start : Int) :
    ∃ j : Int, cut ≤ j ∧ ∀ k : Int, h (j+k) = h (start+k) := by
  have aux : ∀ n : Nat, ∃ j : Int, start + n ≤ j ∧
      ∀ k : Int, h (j+k) = h (start+k) := by
    intro n
    induction n with
    | zero => exact ⟨start, by omega, fun _ => rfl⟩
    | succ n ih =>
      obtain ⟨j,b,t⟩ := ih
      refine ⟨j+p,by omega,fun k => ?_⟩
      rw [show j+p+k = j+k+p by omega,per,t]
  obtain ⟨j,b,t⟩ := aux (cut-start).toNat
  exact ⟨j,by omega,t⟩

#print axioms freeze
#print axioms cut
#print axioms point
#print axioms rigidity
#print axioms noFirst
#print axioms tailBlocks
end Origin
