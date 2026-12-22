import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Basic
open Finset
namespace EntropyScale
-- Index from the bottom of a topological ordering. The exponent e i counts
-- all other points except those strictly above i. Thus e i >= i.
def mass (m : ℕ) (e : ℕ → ℕ) : ℕ := ∑ i ∈ range m, 2 ^ (e i)
theorem threshold (m : ℕ) (e : ℕ → ℕ) (h : ∀ i < m, i ≤ e i) :
    2 ^ m ≤ mass m e + 1 ∧
    (mass m e + 1 = 2 ^ m ↔ ∀ i < m, e i = i) := by
  induction m with
  | zero => simp [mass]
  | succ m ih =>
    obtain ⟨lo,eq⟩ := ih (fun i hi => h i (by omega))
    have he := h m (by omega)
    have pw : 2^m ≤ (2:ℕ)^e m := Nat.pow_le_pow_right (by decide) he
    have sm : mass (m+1) e = mass m e + 2^e m := by
      simp only [mass, sum_range_succ]
    rw [sm, Nat.pow_succ]
    refine ⟨by omega, ?_⟩
    constructor
    · intro hh i hi
      by_cases p : i < m
      · exact eq.mp (by omega) i p
      · have hm : i = m := by omega
        subst i
        by_contra hne
        have p' := Nat.pow_le_pow_right (n:=2) (by decide) (show m+1 ≤ e m by omega)
        rw [Nat.pow_succ] at p'
        have pos : 0 < (2:ℕ)^m := Nat.pow_pos (by decide)
        omega
    · intro all
      have ha := eq.mpr (fun i hi => all i (by omega))
      rw [all m (by omega)]
      omega
theorem below_two (m : ℕ) (e : ℕ → ℕ) (h : ∀ i < m, i ≤ e i) :
    mass m e < 2^m ↔ ∀ i < m, e i = i := by
  obtain ⟨lo,eq⟩ := threshold m e h
  rw [← eq]
  omega
#print axioms below_two
end EntropyScale
