import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Matrix.Mul

/-! The arithmetic obstruction to a half-quarter turn in finite words. -/
namespace Obelisk.Bisection.Parity

/-- The ring of numbers (a + b √2)/3^n, with denominators cleared. -/
def D (x : ℝ) : Prop :=
  ∃ (a b : ℤ) (n : ℕ), x * (3 : ℝ)^n = (a : ℝ) + (b : ℝ) * Real.sqrt 2

theorem D.zero : D 0 := ⟨0,0,0,by simp⟩
theorem D.one : D 1 := ⟨1,0,0,by simp⟩

theorem D.neg {x : ℝ} (hx : D x) : D (-x) := by
  obtain ⟨a,b,n,h⟩ := hx
  refine ⟨-a,-b,n,?_⟩
  rw [neg_mul, h]
  push_cast
  ring

theorem D.add {x y : ℝ} (hx : D x) (hy : D y) : D (x+y) := by
  obtain ⟨a,b,n,h⟩ := hx
  obtain ⟨c,d,m,k⟩ := hy
  refine ⟨a*3^m + c*3^n, b*3^m + d*3^n, n+m, ?_⟩
  push_cast
  rw [pow_add]
  linear_combination 3^m * h + 3^n * k

theorem D.mul {x y : ℝ} (hx : D x) (hy : D y) : D (x*y) := by
  obtain ⟨a,b,n,h⟩ := hx
  obtain ⟨c,d,m,k⟩ := hy
  refine ⟨a*c+2*b*d, a*d+b*c, n+m, ?_⟩
  push_cast
  rw [pow_add, mul_mul_mul_comm, h, k]
  linear_combination (b : ℝ) * d * Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)

/-- An odd power of three cannot equal twice an integer. -/
theorem half_absent : ¬ D (1/2) := by
  rintro ⟨a,b,n,h⟩
  have hb : b = 0 := by
    by_contra e
    apply (irrational_sqrt_two.intCast_mul (m := 2*b) (by omega)).ne_int (3^n - 2*a)
    push_cast
    linear_combination -2 * h
  rw [hb, Int.cast_zero, zero_mul, add_zero] at h
  have eq : (3 : ℝ)^n = 2 * (a : ℝ) := by linear_combination 2 * h
  have hz : (3 : ℤ)^n = 2*a := by exact_mod_cast eq
  have odd_pow (k : ℕ) : (3 : ℤ)^k % 2 = 1 := by
    induction k with
    | zero => decide
    | succ k ih => rw [pow_succ]; omega
  have := odd_pow n
  omega

theorem D.no_half_square {c : ℝ} (h : D c) : c^2 ≠ 1/2 := by
  intro e
  apply half_absent
  rw [← e, sq]
  exact h.mul h

theorem D.sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) (h : ∀ i, D (f i)) :
    D (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact D.zero
  | @insert a s ha ih => rw [Finset.sum_insert ha]; exact (h a).add ih

variable {ι : Type*} [Fintype ι]

def Entries (M : Matrix ι ι ℝ) : Prop := ∀ i j, D (M i j)

theorem Entries.mul {A B : Matrix ι ι ℝ} (ha : Entries A) (hb : Entries B) :
    Entries (A * B) := by
  intro i j
  rw [Matrix.mul_apply]
  exact D.sum _ _ (fun k => (ha i k).mul (hb k j))

theorem Entries.word [DecidableEq ι] (L : List (Matrix ι ι ℝ))
    (h : ∀ M ∈ L, Entries M) : Entries L.prod := by
  induction L with
  | nil =>
    intro i j
    rw [List.prod_nil, Matrix.one_apply]
    split
    · exact D.one
    · exact D.zero
  | cons M L ih =>
    rw [List.prod_cons]
    exact (h M (by simp)).mul (ih (fun N hN => h N (by simp [hN])))

end Obelisk.Bisection.Parity
#print axioms Obelisk.Bisection.Parity.D.add
#print axioms Obelisk.Bisection.Parity.D.mul
#print axioms Obelisk.Bisection.Parity.half_absent
#print axioms Obelisk.Bisection.Parity.D.no_half_square
#print axioms Obelisk.Bisection.Parity.Entries.word
