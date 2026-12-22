import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
Parity dimensions and the finite maximum for the Fibonacci overlap.
The input from representation theory is the list of possible rows.
All counts and inequalities here hold for arbitrary sizes in their stated ranges.
-/

namespace FibonacciOverlapIndex

open Nat

/-- Even and odd numbers of τ columns, with output charge vacuum or τ. -/
structure Counts where
  ev : ℕ
  od : ℕ
  et : ℕ
  ot : ℕ

/-- A vacuum column preserves parity and charge. A τ column switches parity
and applies τ × 1 = τ and τ × τ = 1 + τ. -/
def counts : ℕ → Counts
  | 0 => ⟨1,0,0,0⟩
  | n + 1 =>
    let c := counts n
    ⟨c.ev + c.ot, c.od + c.et, c.et + c.od + c.ot, c.ot + c.ev + c.et⟩

theorem dimensions (n : ℕ) :
    (counts (n+1)).ev + (counts (n+1)).od = fib (2*n+1) ∧
    (counts (n+1)).et + (counts (n+1)).ot = fib (2*n+2) ∧
    (counts (n+1)).ev = (counts (n+1)).od + fib (n+2) ∧
    (counts (n+1)).ot = (counts (n+1)).et + fib (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show 2*(n+1)+1 = (2*n+1)+2 by omega, show 2*(n+1)+2 = (2*n+2)+2 by omega,
      fib_add_two (n := 2*n+2), fib_add_two (n := 2*n+1), fib_add_two (n := n+1)]
    rw [counts]
    dsimp only
    rw [show 2*n+1+1 = 2*n+2 by omega, show n+1+1 = n+2 by omega]
    omega

theorem full_bound (L : ℕ) (h : 4 ≤ L) :
    (counts L).od ≤ (counts L).ev ∧
    fib (2*L-1) < 4 * (counts L).od := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show L ≠ 0 by omega)
  change (counts (n+1)).od ≤ (counts (n+1)).ev ∧ fib (2*(n+1)-1) < 4 * (counts (n+1)).od
  have h₁ := fib_mono (show (n+2)+2 ≤ 2*n+1 by omega)
  rw [fib_add_two] at h₁
  have h₂ := fib_lt_fib_succ (show 2 ≤ n+2 by omega)
  have h₃ := dimensions n
  rw [show 2*(n+1)-1 = 2*n+1 by omega]
  omega

/-- The smaller full component gives the larger ratio. A merged row contributes
one, so bounding the two separate components suffices. -/
def shared (L : ℕ) : ℚ := (L : ℚ) * fib L / fib (L-1)

def rows (L : ℕ) : ℚ :=
  max (shared L) (max 1 (max ((fib L : ℚ) / fib (L-2))
    (max ((fib (2*L-1) : ℚ) / (counts L).ev)
      ((fib (2*L-1) : ℚ) / (counts L).od))))

theorem dominates (L : ℕ) (h : 4 ≤ L) : rows L = shared L := by
  have hm := fib_mono (show L-1 ≤ L by omega)
  have hf := fib_mono (show L-3 ≤ L-2 by omega)
  have hp := fib_pos.mpr (show 0 < L-2 by omega)
  have hp' := fib_pos.mpr (show 0 < L-1 by omega)
  have h₁ : fib L ≤ 3 * fib (L-2) := by
    have h₂ : fib (L-1) = fib (L-3) + fib (L-2) := by
      simpa [show L-3+2=L-1 by omega, show L-3+1=L-2 by omega] using
        (fib_add_two (n := L-3))
    have h₃ : fib L = fib (L-2) + fib (L-1) := by
      simpa [show L-2+2=L by omega, show L-2+1=L-1 by omega] using
        (fib_add_two (n := L-2))
    omega
  have hs : 4 ≤ shared L := by
    unfold shared
    apply (le_div_iff₀ (by exact_mod_cast hp')).mpr
    exact_mod_cast Nat.mul_le_mul h hm
  have ⟨heo, ho⟩ := full_bound L h
  have he : fib (2*L-1) < 4 * (counts L).ev := by omega
  unfold rows
  apply max_eq_left
  refine le_trans ?_ hs
  refine max_le (by norm_num) (max_le ?_ (max_le ?_ ?_))
  · apply (div_le_iff₀ (by exact_mod_cast hp)).mpr
    exact_mod_cast (show fib L ≤ 4 * fib (L-2) by omega)
  · apply (div_le_iff₀ (by exact_mod_cast (show 0 < (counts L).ev by omega))).mpr
    exact_mod_cast he.le
  · apply (div_le_iff₀ (by exact_mod_cast (show 0 < (counts L).od by omega))).mpr
    exact_mod_cast ho.le

theorem two : shared 2 = 2 ∧ (counts 2).ev = 2 ∧ (counts 2).od = 0 := by
  constructor
  · norm_num [shared, show fib 3 = 2 by decide]
  · decide

theorem three :
    shared 3 = 6 ∧ (counts 3).ev = 4 ∧ (counts 3).od = 1 ∧
    (fib 5 + 3 * fib 3) / (counts 3).od = 11 := by
  constructor
  · norm_num [shared, show fib 3 = 2 by decide]
  · decide

end FibonacciOverlapIndex
