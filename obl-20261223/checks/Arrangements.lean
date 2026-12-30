/- Agent-written, 2026-12-28. Step 16's count of arrangements (DERIVATION step 16). Until now checked by number up to 199
cases (geometry_checks.py). Here for every count. A m n is the number of ways to arrange m yes and n no, built from the last
case (A_fact: A m n · m! · n! = (m + n)!). It is 1 exactly when the answer is forced (A_one_iff), and most when balanced
(A_max): moving one case toward balance never lowers it, because (m + 1) A(m + 1, n) = (n + 1) A(m, n + 1) (A_ratio). The gap
4 m n is zero exactly when A is 1, and balance is a largest point of both (gap_ends, A_max). -/
set_option autoImplicit false
namespace Arrangements
/-- The ways to arrange m yes and n no: the last case is a yes or a no -/
def A : Nat → Nat → Nat
  | 0, _ => 1
  | _ + 1, 0 => 1
  | m + 1, n + 1 => A m (n + 1) + A (m + 1) n
theorem A_zero_left (n : Nat) : A 0 n = 1 := by simp only [A]
theorem A_zero_right (m : Nat) : A m 0 = 1 := by cases m <;> simp only [A]
theorem A_succ (m n : Nat) : A (m + 1) (n + 1) = A m (n + 1) + A (m + 1) n := by simp only [A]
theorem A_pos : ∀ m n, 0 < A m n
  | 0, n => by rw [A_zero_left]; omega
  | m + 1, 0 => by rw [A_zero_right]; omega
  | m + 1, n + 1 => by rw [A_succ]; have := A_pos m (n + 1); omega
theorem A_symm : ∀ m n, A m n = A n m
  | 0, n => by rw [A_zero_left, A_zero_right]
  | m + 1, 0 => by rw [A_zero_left, A_zero_right]
  | m + 1, n + 1 => by rw [A_succ, A_succ n m, A_symm m (n + 1), A_symm (m + 1) n]; omega
theorem A_one (n : Nat) : A 1 n = n + 1 := by
  induction n with
  | zero => rw [A_zero_right]
  | succ n ih => rw [A_succ, A_zero_left, ih]; omega
/-- **One yes more, one no fewer** (A_ratio): (m + 1) A(m + 1, n) = (n + 1) A(m, n + 1) -/
theorem A_ratio : ∀ s m n, m + n = s → (m + 1) * A (m + 1) n = (n + 1) * A m (n + 1) := by
  intro s
  induction s using Nat.strongRecOn with
  | _ s ih =>
    intro m n hs
    match m, n with
    | 0, n => rw [A_one, A_zero_left]; omega
    | m + 1, 0 => rw [A_zero_right, A_symm (m + 1) 1, A_one]; omega
    | m + 1, n + 1 =>
      have i1 := ih (m + n + 1) (by omega) (m + 1) n (by omega)
      have i2 := ih (m + n + 1) (by omega) m (n + 1) (by omega)
      rw [A_succ (m + 1) n, A_succ m (n + 1)]
      rw [Nat.mul_add, Nat.mul_add]
      have e : (n + 1 + 1) * A m (n + 1 + 1) = (m + 1) * A (m + 1) (n + 1) := i2.symm
      rw [e, i1]
      rw [← Nat.add_mul, ← Nat.add_mul]; congr 1; omega
/-- **One arrangement exactly when the answer is forced** (A_one_iff) -/
theorem A_one_iff (m n : Nat) : A m n = 1 ↔ m = 0 ∨ n = 0 := by
  constructor
  · intro h
    match m, n with
    | 0, _ => exact Or.inl rfl
    | _ + 1, 0 => exact Or.inr rfl
    | m + 1, n + 1 => rw [A_succ] at h; have := A_pos m (n + 1); have := A_pos (m + 1) n; omega
  · rintro (rfl | rfl)
    · exact A_zero_left n
    · exact A_zero_right m
/-- Moving one case toward balance never lowers the count -/
theorem toward (m n : Nat) (h : m ≤ n) : A m (n + 1) ≤ A (m + 1) n := by
  have r := A_ratio (m + n) m n rfl
  apply Classical.byContradiction; intro hn
  have : A (m + 1) n < A m (n + 1) := by omega
  have a : (m + 1) * A (m + 1) n < (m + 1) * A m (n + 1) := Nat.mul_lt_mul_of_pos_left this (by omega)
  have b : (m + 1) * A m (n + 1) ≤ (n + 1) * A m (n + 1) := Nat.mul_le_mul_right _ (by omega)
  omega
/-- If moving one case toward balance never lowers a measure, balanced is its most (max_of_toward) -/
theorem max_of_toward (f : Nat → Nat → Nat) (hsym : ∀ m n, f m n = f n m) (ht : ∀ m n, m ≤ n → f m (n + 1) ≤ f (m + 1) n) :
    ∀ m n, f m n ≤ f ((m + n) / 2) (m + n - (m + n) / 2) := by
  have main : ∀ d m n, n - m = d → m ≤ n → f m n ≤ f ((m + n) / 2) (m + n - (m + n) / 2) := by
    intro d
    induction d using Nat.strongRecOn with
    | _ d ih =>
      intro m n hd hmn
      by_cases hb : n ≤ m + 1
      · have e1 : (m + n) / 2 = m := by omega
        have e2 : m + n - (m + n) / 2 = n := by omega
        rw [e2, e1]; exact Nat.le_refl _
      · obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
        have t := ht m k (by omega)
        have i := ih (k - (m + 1)) (by omega) (m + 1) k rfl (by omega)
        rw [show m + 1 + k = m + (k + 1) by omega] at i
        omega
  intro m n
  by_cases h : m ≤ n
  · exact main (n - m) m n rfl h
  · rw [hsym m n, Nat.add_comm m n]; exact main (m - n) n m rfl (by omega)
/-- **The most arrangements when balanced** (A_max): of all splits of N cases, N/2 yes and the rest no has the most -/
theorem A_max (m n : Nat) : A m n ≤ A ((m + n) / 2) (m + n - (m + n) / 2) := max_of_toward A A_symm toward m n
/-- **The gap and A agree at the forced end, and balance is largest for both** (gap_ends): 4 m n is zero exactly when forced,
and largest when balanced -/
theorem gap_ends (m n : Nat) : (4 * (m * n) = 0 ↔ m = 0 ∨ n = 0) ∧
    4 * (m * n) ≤ 4 * (((m + n) / 2) * (m + n - (m + n) / 2)) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ?_⟩
  · have : m * n = 0 := by omega
    rcases Nat.mul_eq_zero.1 this with h | h
    · exact Or.inl h
    · exact Or.inr h
  · rcases h with rfl | rfl <;> simp
  · exact max_of_toward (fun m n => 4 * (m * n)) (fun m n => by simp only [Nat.mul_comm m n])
      (fun m n h => by show 4 * (m * (n + 1)) ≤ 4 * ((m + 1) * n); rw [Nat.mul_add, Nat.add_mul]; omega) m n
def fact : Nat → Nat
  | 0 => 1
  | k + 1 => (k + 1) * fact k
/-- **A is the count of arrangements** (A_fact): A(m, n) · m! · n! = (m + n)! -/
theorem A_fact : ∀ m n, A m n * (fact m * fact n) = fact (m + n)
  | 0, n => by rw [A_zero_left, Nat.zero_add]; simp [fact]
  | m + 1, n => by
    have r := A_ratio (m + n) m n rfl
    have ih := A_fact m (n + 1)
    have f1 : fact (m + 1) = (m + 1) * fact m := rfl
    have f2 : fact (n + 1) = (n + 1) * fact n := rfl
    rw [f1, show m + 1 + n = m + (n + 1) by omega, ← ih, f2]
    have := congrArg (· * (fact m * fact n)) r
    grind
end Arrangements
#print axioms Arrangements.A_ratio
#print axioms Arrangements.A_fact
#print axioms Arrangements.A_one_iff
#print axioms Arrangements.max_of_toward
#print axioms Arrangements.A_max
#print axioms Arrangements.gap_ends
