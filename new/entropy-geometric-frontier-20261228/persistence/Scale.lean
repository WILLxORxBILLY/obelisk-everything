import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Apply on the whole clock, or on the subtype of times at a known phase.
    Only the characters still unresolved are listed. -/
set_option autoImplicit false
namespace Scale
open Finset
variable {J : Type} [Fintype J] (read : J → ℕ → Bool) (w : ℕ → Bool)

def agrees (t : J) (n : ℕ) : Prop := ∀ i < n, read t i = w i

open scoped Classical in
noncomputable def hit (t : J) (n : ℕ) := if agrees read w t n then 1 else 0

theorem exact (d : ℕ) (E : ℕ → Equiv.Perm J)
    (fix : ∀ n < d, ∀ t, ∀ i < n, read (E n t) i = read t i)
    (flip : ∀ n < d, ∀ t, read (E n t) n = !(read t n)) :
    2^d * (∑ t, hit read w t d) = Fintype.card J := by
  classical
  induction d with
  | zero => simp [hit,agrees]
  | succ n ih =>
    have eq (t : J) : agrees read w t (n+1) ↔ agrees read w t n ∧ read t n = w n := by
      constructor
      · exact fun h => ⟨fun i l => h i (by omega),h n (by omega)⟩
      · rintro ⟨h,e⟩ i lt
        rcases Nat.eq_or_lt_of_le (show i ≤ n by omega) with rfl | l
        · exact e
        · exact h i l
    have part (t : J) : hit read w t (n+1) + hit read w (E n t) (n+1) = hit read w t n := by
      have prev : agrees read w (E n t) n ↔ agrees read w t n := by
        constructor
        · intro h i hi
          rw [← fix n (by omega) t i hi]
          exact h i hi
        · intro h i hi
          rw [fix n (by omega) t i hi]
          exact h i hi
      simp only [hit,eq,prev,flip n (by omega)]
      by_cases h : agrees read w t n <;> cases hr : read t n <;> cases hw : w n <;> simp [h]
    have two : 2 * (∑ t, hit read w t (n+1)) = ∑ t, hit read w t n := by
      rw [two_mul]
      have re : (∑ t, hit read w (E n t) (n+1)) = ∑ t, hit read w t (n+1) :=
        Fintype.sum_equiv (E n) _ _ (fun _ => rfl)
      conv => lhs; rhs; rw [← re]
      rw [← sum_add_distrib]
      exact sum_congr rfl fun t _ => part t
    rw [pow_succ, mul_assoc, two]
    exact ih (fun i hi => fix i (by omega)) (fun i hi => flip i (by omega))

/-- A cyclic word read at a fixed time cannot support two independent
    single-coordinate reversals by translation. Use the 2-adic ordering
    of the two shifts: an odd multiple of one is a multiple of the other. -/
theorem incompatible (b : ℕ → Bool) (m n : ℕ)
    (fl : ∀ t, b (t+m) = !(b t)) (hold : ∀ t, b (t+n) = b t)
    (a c : ℕ) (same : (2*a+1)*m = c*n) : False := by
  have odd (j : ℕ) : b ((2*j+1)*m) = !(b 0) := by
    induction j with
    | zero => simpa using fl 0
    | succ i ih =>
      rw [show 2*(i+1)+1 = 2*i+1+1+1 by omega, Nat.succ_mul, Nat.succ_mul,fl,fl]
      simpa using ih
  have fixed (j : ℕ) : b (j*n) = b 0 := by
    induction j with
    | zero => simp
    | succ i ih => rw [Nat.succ_mul,hold,ih]
  have contra := odd a
  rw [same, fixed] at contra
  cases e : b 0 <;> simp [e] at contra

variable {R : Type} [Fintype R]
omit [Fintype J] in
theorem capacity (slots : ℕ) (mark : R → J → Prop) (phase : R → Fin slots)
    (somewhere : ∀ r, ∃ t, mark r t)
    (unique : ∀ r s t, mark r t → mark s t → r = s)
    (named : ∀ r s, phase r = phase s → ∀ t, mark r t ↔ mark s t) :
    Fintype.card R ≤ slots := by
  suffices Function.Injective phase by
    simpa using Fintype.card_le_of_injective phase this
  intro r s eq
  obtain ⟨t,h⟩ := somewhere r
  exact unique r s t h ((named r s eq t).mp h)

#print axioms exact
#print axioms incompatible
#print axioms capacity
end Scale
