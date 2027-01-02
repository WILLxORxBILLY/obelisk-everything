import Std
namespace Relay37
variable {Q : Type} (q : Q) (step : Nat → Bool → Q → Q)

def run (w : Nat → Bool) : Nat → Q
| 0 => q
| k+1 => step k (w k) (run w k)

def word (a b i : Nat) : Bool := decide (a ≤ i ∧ i < b)

theorem samePrefix (u v : Nat → Bool) (k : Nat) (h : ∀ i, i < k → u i = v i) :
    run q step u k = run q step v k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [run,run, h k (by omega), ih (by intro i hi; exact h i (by omega))]

theorem append (u v : Nat → Bool) (k n : Nat) (le : k ≤ n)
    (h : run q step u k = run q step v k)
    (tail : ∀ i, k ≤ i → i < n → u i = v i) : run q step u n = run q step v n := by
  induction n with
  | zero => have : k = 0 := by omega
            exact this ▸ h
  | succ n ih =>
    by_cases last : k = n+1
    · exact last ▸ h
    rw [run,run,tail n (by omega) (by omega),
        ih (by omega) (by intro i hi hn; exact tail i hi (by omega))]

theorem strip (u v : Nat → Bool) (k n : Nat) (le : k ≤ n)
    (inj : ∀ i, i < n → ∀ a b, step i true a = step i true b → a = b)
    (h : run q step u n = run q step v n)
    (tail : ∀ i, k ≤ i → i < n → u i = true ∧ v i = true) :
    run q step u k = run q step v k := by
  induction n with
  | zero => have : k = 0 := by omega
            rw [this];exact h
  | succ n ih =>
    by_cases last : k = n+1
    · rw [last];exact h
    have z := tail n (by omega) (by omega)
    rw [run,run,z.1,z.2] at h
    exact ih (by omega) (by intro i hi;exact inj i (by omega))
      (inj n (by omega) _ _ h) (by intro i hi hn;exact tail i hi (by omega))

theorem distinction (n i j : Nat) (lt : i < j) (le : j ≤ n)
    (inj : ∀ t, t < n → ∀ a b, step t true a = step t true b → a = b)
    (clear : Q → Bool)
    (ok : ∀ w, clear (run q step w n) = true ↔ ∀ t, t < n → w t = false) :
    run q step (word i n) n ≠ run q step (word j n) n := by
  intro h
  have before := strip q step _ _ j n le inj h (by
    intro t tj tn
    simp [word];omega)
  have a := samePrefix q step (word i j) (word i n) j (by
    intro t tj;simp [word,tj, Nat.lt_of_lt_of_le tj le])
  have b := samePrefix q step (word j n) (word j j) j (by
    intro t tj;simp [word,tj, Nat.lt_of_lt_of_le tj le])
  have z := append q step _ _ j n le (a.trans (before.trans b)) (by
    intro t tj tn;simp [word, Nat.not_lt.mpr tj])
  have g : clear (run q step (word i j) n) = true := by
    rw [z];apply (ok _).mpr
    intro t tn;simp [word]
  have bad := (ok _).mp g i (by omega)
  simp [word,lt] at bad

#print axioms distinction
end Relay37
