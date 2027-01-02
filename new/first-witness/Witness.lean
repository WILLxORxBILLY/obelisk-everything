import Std
namespace Witness

-- Word experiments ignore any hidden progress register.
def run {X A : Type} (f : X → A → X) : X → List A → X
  | x, [] => x
  | x, a::w => run f (f x a) w

theorem projection {X Y A : Type} (f : X → A → X) (g : Y → A → Y) (p : Y → X)
    (step : ∀ y a, p (g y a) = f (p y) a) (w : List A) (y : Y) :
    p (run g y w) = run f (p y) w := by
  induction w generalizing y with
  | nil => rfl
  | cons a w ih => rw [run, ih, step, run]

-- With a predecessor for each state, infinite descent is a legal local model.
theorem backwards {X : Type} (R : X → X → Prop) (prev : X → X)
    (enabled : ∀ x, R (prev x) x) (now : X) :
    ∃ c : Nat → X, c 0 = now ∧ ∀ i, R (c (i+1)) (c i) := by
  let c := Nat.rec (motive := fun _ => X) now (fun _ x => prev x)
  exact ⟨c,rfl,fun i => enabled (c i)⟩

-- D is any observed incompatibility, impossible on identical underlying views.
theorem change {X : Type} (D : X → X → Prop) (diag : ∀ x, ¬D x x)
    (s : Nat → X) (a b : Nat) (h : D (s a) (s b)) : a ≠ b := by
  intro e
  subst b
  exact diag _ h

-- Prefix cardinality of a subset of cuts. Markers are counted on cuts, not edges.
def count (m : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => count m n + if m n then 1 else 0

theorem twoCuts (m : Nat → Bool) (n : Nat)
    (cover : ∀ i, i+1 < n → m i = true ∨ m (i+1) = true) :
    n ≤ 2 * count m n + 1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => omega
    | 1 => omega
    | k+2 =>
      have prev := ih k (by omega) (fun i lt => cover i (by omega))
      have h := cover k (by omega)
      rw [count, count]
      rcases h with h|h <;> simp [h] <;> omega

-- If the past exists as a contiguous initial interval of backwards cut indices,
-- absence of arbitrarily old cuts + a positive witness gives a first transition.
theorem first (past : Nat → Prop) (down : ∀ i j, i ≤ j → past j → past i)
    (m : Nat → Bool) (K : Nat) (cover : ∀ i, past (i+1) → m i = true ∨ m (i+1) = true)
    (cap : ∀ j, past j → count m (j+1) ≤ K)
    (positive : past 1) :
    ∃ j, 0 < j ∧ j ≤ 2*K ∧ past j ∧ ¬past (j+1) := by
  have bound : ∀ j, past j → j ≤ 2*K := by
    intro j hj
    have z := twoCuts m (j+1) (fun i h => cover i (down _ _ (by omega) hj))
    have c := cap j hj
    omega
  have aux : ∀ n i, past i → 2*K ≤ n+i → ∃ j, i ≤ j ∧ past j ∧ ¬past (j+1) := by
    intro n
    induction n with
    | zero =>
      intro i hi le
      refine ⟨i, Nat.le_refl i, hi, ?_⟩
      intro e
      have := bound _ e
      omega
    | succ n ih =>
      intro i hi le
      by_cases h : past (i+1)
      · obtain ⟨j, hj, a, b⟩ := ih (i+1) h (by omega)
        exact ⟨j, by omega, a, b⟩
      exact ⟨i, Nat.le_refl i, hi, h⟩
  obtain ⟨j, hj, a, b⟩ := aux (2*K) 1 positive (by omega)
  exact ⟨j, by omega, bound _ a, a, b⟩

#print axioms projection
#print axioms backwards
#print axioms change
#print axioms twoCuts
#print axioms first
end Witness
