import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Basic
import Mathlib.Algebra.Group.Defs

/-! A fixed finite test cannot see long equal-residue dwell changes.
    This includes all cuts inside a repeated symbol. -/
set_option autoImplicit false
namespace Dwell

variable {M : Type} [Monoid M]

theorem period [Finite M] (x : M) :
    ∃ b p : ℕ, 0 < p ∧ ∀ n : ℕ, b ≤ n → x^(n+p) = x^n := by
  obtain ⟨i,j,ne,e⟩ := Finite.exists_ne_map_eq_of_infinite (fun t : ℕ => x^t)
  have aux : ∀ a b : ℕ, a < b → x^a = x^b →
      ∃ p : ℕ, 0 < p ∧ ∀ n : ℕ, a ≤ n → x^(n+p) = x^n := by
    intro a b lt h
    refine ⟨b-a,by omega,?_⟩
    intro n hn
    rw [show n+(b-a) = b+(n-a) by omega,pow_add,← h,← pow_add,
      show a+(n-a)=n by omega]
  rcases Nat.lt_or_gt_of_ne ne with h | h
  · exact ⟨i,aux i j h e⟩
  · exact ⟨j,aux j i h e.symm⟩

theorem many (x : M) (b p : ℕ) (per : ∀ n : ℕ, b ≤ n → x^(n+p) = x^n)
    (n k : ℕ) (hn : b ≤ n) : x^(n+k*p) = x^n := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.succ_mul,← Nat.add_assoc,per _ (by omega),ih]

/-- Transfer a cut of a block of length m+k*p to one of length m,
    preserving the transformation on either side of the cut. -/
theorem cut (x : M) (b p : ℕ)
    (per : ∀ n : ℕ, b ≤ n → x^(n+p) = x^n) (m k i j : ℕ)
    (large : 2*b+p ≤ m) (split : i+j = m+k*p) :
    ∃ a c : ℕ, a+c = m ∧ x^a = x^i ∧ x^c = x^j := by
  induction k generalizing i j with
  | zero => exact ⟨i,j,by simpa using split,rfl,rfl⟩
  | succ k ih =>
    rw [Nat.succ_mul] at split
    by_cases h : b+p ≤ i
    · obtain ⟨a,c,e,f,g⟩ := ih (i-p) j (by omega)
      refine ⟨a,c,e,?_,g⟩
      rw [f,← per (i-p) (by omega),Nat.sub_add_cancel (by omega)]
    · obtain ⟨a,c,e,f,g⟩ := ih i (j-p) (by omega)
      refine ⟨a,c,e,f,?_⟩
      rw [g,← per (j-p) (by omega),Nat.sub_add_cancel (by omega)]

theorem extend_cut (x : M) (b p : ℕ)
    (per : ∀ n : ℕ, b ≤ n → x^(n+p) = x^n)
    (i j k : ℕ) (large : 2*b ≤ i+j) :
    ∃ a c : ℕ, a+c = i+j+k*p ∧ x^a = x^i ∧ x^c = x^j := by
  by_cases h : b ≤ i
  · exact ⟨i+k*p,j,by omega,many x b p per i k h,rfl⟩
  · exact ⟨i,j+k*p,by omega,rfl,many x b p per j k (by omega)⟩

#print axioms period
#print axioms many
#print axioms cut
#print axioms extend_cut
end Dwell
