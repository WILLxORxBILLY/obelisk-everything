import Four
namespace Horizon
open Device Four
set_option autoImplicit false
theorem returned : run [A,A] A = run [linked,linked] A ∧
    outsideBit (turn A A) = outsideBit A ∧
    outsideBit (turn linked A) ≠ outsideBit A ∧
    past (turn linked A) = past A := by decide +kernel

variable {Z M : Type}

/-- For a single fixed initial state, even an arbitrary detector of the
complete state cannot mark every positive repetition of a reversible
change as having changed, while accepting the initial state. -/
theorem no_permanent_flag [Finite Z] (g : Z → Z) (inj : Function.Injective g)
    (z : Z) (quiet : Z → Bool) (start : quiet z = true) :
    ¬ ∀ i : ℕ, 0 < i → quiet (g^[i] z) = false := by
  intro all
  have f : Function.Injective (fun i : ℕ => g^[i] z) := by
    have diff (i k : ℕ) (lt : i < k) : g^[i] z ≠ g^[k] z := by
      intro eq
      have gap : 0 < k-i := by omega
      have e : g^[i] z = g^[i] (g^[k-i] z) := by
        rw [← Function.iterate_add_apply, show i + (k-i) = k by omega]
        exact eq
      have bad := all (k-i) gap
      rw [← inj.iterate i e, start] at bad
      contradiction
    intro i k eq
    rcases lt_trichotomy i k with h|h|h
    · exact (diff i k h eq).elim
    · exact h
    · exact (diff k i h eq.symm).elim
  let : Finite ℕ := Finite.of_injective _ f
  exact not_finite (α := ℕ)

/-- Choose the source for each length so the present charge is fixed.
The auxiliary label alone must then separate all T+1 lengths. -/
theorem lower (T : ℕ) (g : Z → Z) (inj : Function.Injective g)
    (start : ℕ → Z) (quiet : Z → Bool) (m : Z → M)
    (initial : ∀ i, quiet (start i) = true)
    (broken : ∀ i k, i < k → k ≤ T → quiet (g^[k-i] (start k)) = false)
    (same_present : ∀ i k, i ≤ T → k ≤ T →
      m (g^[i] (start i)) = m (g^[k] (start k)) → g^[i] (start i) = g^[k] (start k)) :
    Function.Injective (fun i : Fin (T+1) => m (g^[i.val] (start i.val))) := by
  have diff (i k : ℕ) (lt : i < k) (h : k ≤ T) :
      m (g^[i] (start i)) ≠ m (g^[k] (start k)) := by
    intro eq
    have e : g^[i] (start i) = g^[i] (g^[k-i] (start k)) := by
      rw [← Function.iterate_add_apply,show i + (k-i) = k by omega]
      exact same_present i k (by omega) h eq
    have bad := broken i k lt h
    rw [← inj.iterate i e,initial] at bad
    contradiction
  intro i k eq
  rcases lt_trichotomy i.val k.val with h|h|h
  · exact (diff _ _ h (by omega) eq).elim
  · exact Fin.ext h
  · exact (diff _ _ h (by omega) eq.symm).elim

theorem counter (T n : ℕ) (h : n ≤ T) : n % (T+1) = 0 ↔ n = 0 := by
  rw [Nat.mod_eq_of_lt (by omega : n < T+1)]

#print axioms returned
#print axioms no_permanent_flag
#print axioms lower
#print axioms counter
end Horizon
