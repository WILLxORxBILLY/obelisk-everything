import Conflict
namespace Exclusion
open Finset
set_option autoImplicit false
variable {I : Type}

/-- Either blanks can destroy every collision cheaply, or one collision
    avoids an arbitrary future forbidden set of bounded size. -/
theorem alternative (family : Finset I → Prop) (L : ℕ) :
    (∃ B : Finset I, B.card ≤ L ∧ ∀ p, family p → ¬ Disjoint p B) ∨
    (∀ F : Finset I, F.card ≤ L → ∃ p, family p ∧ Disjoint p F) := by
  by_cases h : ∀ F : Finset I, F.card ≤ L → ∃ p, family p ∧ Disjoint p F
  · exact Or.inr h
  push Not at h
  exact Or.inl h

/-- Greedy realization, with the entire list of earlier patches and
    the future blank coordinates protected. -/
theorem reserve [DecidableEq I] (F : Finset I) (a d L : ℕ) (budget : F.card + a*d ≤ L)
    (patch : ℕ → Finset I → Prop)
    (rich : ∀ i < a, ∀ B : Finset I, B.card ≤ L →
      ∃ p, patch i p ∧ p.card ≤ d ∧ Disjoint p B) :
    ∃ f : ℕ → Finset I, (∀ i < a, patch i (f i) ∧ Disjoint (f i) F) ∧
      ∀ i j, i < j → j < a → Disjoint (f i) (f j) := by
  induction a generalizing F with
  | zero => exact ⟨fun _ => ∅, by simp, by simp⟩
  | succ a ih =>
    rw [Nat.succ_mul] at budget
    obtain ⟨p,u,l,m⟩ := rich a (by omega) F (by omega)
    have b := card_union_le F p
    obtain ⟨f,v,r⟩ := ih (F ∪ p) (by omega) (fun i hi => rich i (by omega))
    refine ⟨fun i => if i = a then p else f i,?_,?_⟩
    · intro i hi
      dsimp only
      split
      · subst i
        exact ⟨u,m⟩
      · have z := v i (by omega)
        exact ⟨z.1,z.2.mono_right subset_union_left⟩
    · intro i j lt hj
      simp only [ite_eq_right (show i ≠ a by omega)]
      split
      · exact (v i (by omega)).2.mono_right subset_union_right
      · exact r i j lt (by omega)

def allowance (A C : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => (A+1)*allowance A C n + A*C

theorem closed (A C n : ℕ) : allowance A C n + C = (A+1)^n*C := by
  induction n with
  | zero => simp [allowance]
  | succ n ih =>
    rw [allowance, pow_succ', Nat.mul_assoc, ← ih, Nat.mul_add, Nat.add_mul A 1 C, Nat.one_mul,
      Nat.add_assoc]

#print axioms alternative
#print axioms reserve
#print axioms closed
end Exclusion
