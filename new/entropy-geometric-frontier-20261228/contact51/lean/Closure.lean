import Mathlib.Tactic

namespace Closure51

variable {I O A : Type*}

/-- A monotone receipt stream starts empty. Only positive evidence can
    appear. All receipts in the finite final set eventually arrive. -/
structure Arrives (X : Finset O) (p : ℕ → Finset O) : Prop where
  empty : p 0 = ∅
  grows : Monotone p
  honest : ∀ n, p n ⊆ X
  all : ∀ x ∈ X, ∃ n, x ∈ p n

/-- Output at a cut may depend on the entire seen prefix.
    An unpriced timing oracle about the future is excluded. -/
def Causal (f : (ℕ → Finset O) → ℕ → Option A) : Prop :=
  ∀ p q n, (∀ j ≤ n, p j = q j) → f p n = f q n

/-- Only the first emitted action is to be used. Every emission must be
    permitted. The experiment must emit on each complete stream. -/
def Solves (X : I → Finset O) (ok : I → A → Prop)
    (f : (ℕ → Finset O) → ℕ → Option A) : Prop :=
  Causal f ∧ ∀ i p, Arrives (X i) p →
    (∀ n a, f p n = some a → ok i a) ∧ (∃ n a, f p n = some a)

theorem finiteCut (X : Finset O) (p : ℕ → Finset O) (hp : Arrives X p) :
    ∃ n, p n = X := by
  classical
  have aux (T : Finset O) : T ⊆ X → ∃ n, T ⊆ p n := by
    induction T using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨0, Finset.empty_subset _⟩
    | @insert x T _ ih =>
      intro h
      obtain ⟨hx, ht⟩ := Finset.insert_subset_iff.mp h
      obtain ⟨s, hs⟩ := hp.all x hx
      obtain ⟨t, h'⟩ := ih ht
      exact ⟨max s t, Finset.insert_subset_iff.mpr
        ⟨hp.grows (le_max_left s t) hs, h'.trans (hp.grows (le_max_right s t))⟩⟩
  obtain ⟨n, hn⟩ := aux X (by rfl)
  exact ⟨n, Finset.Subset.antisymm (hp.honest n) hn⟩

/-- All remaining positive evidence may arrive after the decision cut. -/
theorem delayedExtra (X Y : Finset O) (p : ℕ → Finset O)
    (hp : Arrives X p) (sub : X ⊆ Y) (n : ℕ) :
    ∃ q, Arrives Y q ∧ ∀ j ≤ n, p j = q j := by
  let q (j : ℕ) := if j ≤ n then p j else Y
  refine ⟨q, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · simp [q, hp.empty]
  · intro i j h
    by_cases hi : i ≤ n
    · by_cases hj : j ≤ n
      · simpa only [q, ite_eq_left hi, ite_eq_left hj] using hp.grows h
      · simpa only [q, ite_eq_left hi, ite_eq_right hj] using (hp.honest i).trans sub
    · have hj : ¬ j ≤ n := by omega
      simp [q, hi, hj]
  · intro i
    by_cases h : i ≤ n
    · simpa only [q, ite_eq_left h] using (hp.honest i).trans sub
    · simp [q, h]
  · intro x hx
    exact ⟨n+1, by simp [q, hx]⟩
  · intro j hj
    simp [q, hj]

theorem canonical (X : Finset O) :
    Arrives X (fun j => if j = 0 then ∅ else X) := by
  constructor
  · simp
  · intro i j hij
    by_cases h : i = 0
    · simp [h]
    · have ne : j ≠ 0 := by omega
      simp [h, ne]
  · intro i
    split <;> simp
  · intro x hx
    exact ⟨1, by simp [hx]⟩

theorem menuIff (X : I → Finset O) (ok : I → A → Prop) :
    (∃ f, Solves X ok f) ↔ (∀ i, ∃ a, ∀ j, X i ⊆ X j → ok j a) := by
  classical
  constructor
  · rintro ⟨f, causal, run⟩ i
    let p := fun k : ℕ => if k = 0 then ∅ else X i
    have hp : Arrives (X i) p := canonical _
    obtain ⟨n, a, ha⟩ := (run i p hp).2
    refine ⟨a, fun j h => ?_⟩
    obtain ⟨q, hq, eq⟩ := delayedExtra _ _ p hp h n
    exact (run j q hq).1 n a ((causal p q n eq).symm.trans ha)
  · intro patch
    let good (T : Finset O) (a : A) := ∀ j, T ⊆ X j → ok j a
    let g (T : Finset O) :=
      if h : ∃ a, good T a then some h.choose else none
    refine ⟨fun p n => g (p n), ?_, ?_⟩
    · intro p q n hp
      exact congrArg g (hp n le_rfl)
    · intro i p hp
      constructor
      · intro n a ha
        change g (p n) = some a at ha
        unfold g at ha
        split at ha
        · rename_i h
          have e := Option.some.inj ha
          exact e ▸ h.choose_spec i (hp.honest n)
        · contradiction
      · obtain ⟨n, hn⟩ := finiteCut _ _ hp
        have h : ∃ a, good (p n) a := by rw [hn]; exact patch i
        exact ⟨n, h.choose, dite_eq_left h⟩

theorem exactIff (X : I → Finset O) (target : I → A) :
    (∃ f, Solves X (fun i a => target i = a) f) ↔
      (∀ i j, X i ⊆ X j → target i = target j) := by
  rw [menuIff]
  constructor
  · intro h i j sub
    obtain ⟨a, ha⟩ := h i
    exact (ha i (by rfl)).trans (ha j sub).symm
  · intro h i
    exact ⟨target i, fun j sub => (h i j sub).symm⟩

end Closure51
#print axioms Closure51.finiteCut
#print axioms Closure51.delayedExtra
#print axioms Closure51.canonical
#print axioms Closure51.menuIff
#print axioms Closure51.exactIff
