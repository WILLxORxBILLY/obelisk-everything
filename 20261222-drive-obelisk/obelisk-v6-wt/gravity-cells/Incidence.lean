import Obelisk.Pairs
import Obelisk.ThreeOrders
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reversal on a finite table of setpoint pairs

The sample space is the full square of ordered pairs of n nonapex labels.
The comparison to one Obelisk meridian specifies only a strictly increasing
embedding in (0,1]. The embedding is unnecessary for the finite counts.
Uniform sampling and adding one unit per coincidence are inputs to the
mean statements. The upper triangle alone would be a different sample space.
-/

set_option autoImplicit false
noncomputable section
namespace GravityIncidence

abbrev Pair (n : ℕ) := Fin n × Fin n

variable {n k : ℕ}

theorem fixed_iff (p : Pair n) : p.swap = p ↔ p.1 = p.2 := by
  rcases p with ⟨i,j⟩
  simp only [Prod.swap, Prod.mk.injEq]
  exact ⟨And.right, fun h => ⟨h.symm, h⟩⟩

section Meridian
open Obelisk
variable {Θ : Type} (v : Fin n → ℝ) (θ : Θ)

def point (p : Pair n) : Pt ℝ Θ := ofPair (v p.1) (v p.2) θ

theorem point_injective (hv : StrictMono v) : Function.Injective (point v θ) := by
  intro p q h
  have hx := congrArg pairX h
  have hy := congrArg pairY h
  simp only [point, (pair_ofPair _ _ _).1] at hx
  simp only [point, (pair_ofPair _ _ _).2.1] at hy
  exact Prod.ext (hv.injective hx) (hv.injective hy)

/-- Label reversal realizes Obelisk's own swap on the chosen meridian. -/
theorem swap_point (p : Pair n) : swap (point v θ p) = point v θ p.swap := by
  simp [point, swap, ofPair]

theorem fixed_at_point (hv : StrictMono v) (p : Pair n) :
    swap (point v θ p) = point v θ p ↔ p.swap = p := by
  rw [swap_point, (point_injective v θ hv).eq_iff]

theorem coincident_iff_fixed (hv : StrictMono v) (p : Pair n) :
    radialSetpoint (point v θ p) = verticalSetpoint (point v θ p) ↔ p.swap = p := by
  rw [setpoints_coincide_iff, point, (pair_ofPair _ _ _).1,
    (pair_ofPair _ _ _).2.1, hv.injective.eq_iff, fixed_iff]

theorem lateral_iff_fixed (hv : StrictMono v) (hb : ∀ i, 0 < v i ∧ v i ≤ 1)
    (p : Pair n) : OnLateralInterface (point v θ p) ↔ p.swap = p := by
  rw [ThreeOrders.interface_iff, ThreeOrders.x_eq, ThreeOrders.y_eq, fixed_iff]
  simp [point, ofPair, (hb p.1).1, (hb p.1).2, hv.injective.eq_iff]

theorem cell_iff_order (hv : StrictMono v) (hb : ∀ i, 0 < v i ∧ v i ≤ 1)
    (p : Pair n) : IsCell (point v θ p) ↔ p.1 ≤ p.2 := by
  rw [point, isCell_ofPair_iff]
  simp [(hb p.1).1, (hb p.2).2, hv.le_iff_le]

end Meridian

def fixedPairs (n : ℕ) : Finset (Pair n) := Finset.univ.filter fun p => p.swap = p

theorem total_count (n : ℕ) : Fintype.card (Pair n) = n^2 := by
  simp [Pair, pow_two]

theorem fixed_count (n : ℕ) : (fixedPairs n).card = n := by
  rw [fixedPairs, Finset.card_filter, Fintype.sum_prod_type]
  simp only [fixed_iff]
  simp

open Classical in
theorem lateral_count {Θ : Type} (v : Fin n → ℝ) (θ : Θ) (hv : StrictMono v)
    (hb : ∀ i, 0 < v i ∧ v i ≤ 1) :
    (Finset.univ.filter fun p : Pair n => Obelisk.OnLateralInterface (point v θ p)).card = n := by
  refine Eq.trans ?_ (fixed_count n)
  congr 1
  exact Finset.filter_congr fun p _ => lateral_iff_fixed v θ hv hb p

/-- The permutation matrix takes the basis vector of p to that of p.swap. -/
def reversal (n : ℕ) : Matrix (Pair n) (Pair n) ℝ :=
  fun q p => if p.swap = q then 1 else 0

def hit (p : Pair n) : ℝ := if p.swap = p then 1 else 0

theorem hits (n : ℕ) : (∑ p : Pair n, hit p) = n := by
  rw [Fintype.sum_prod_type]
  simp only [hit, fixed_iff]
  simp

theorem reversal_trace (n : ℕ) : (reversal n).trace = n := hits n

theorem normalized_trace (hn : 0 < n) :
    (reversal n).trace / Fintype.card (Pair n) = 1 / (n : ℝ) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  rw [reversal_trace, total_count, Nat.cast_pow]
  field_simp

theorem equality_fraction (hn : 0 < n) :
    ((fixedPairs n).card : ℝ) / Fintype.card (Pair n) = 1 / (n : ℝ) := by
  simpa only [fixed_count, reversal_trace] using normalized_trace hn

/-- Additive writes on the same table. No independence is needed. -/
theorem table_mean (hn : 0 < n) (k : ℕ) :
    (∑ p : Pair n, (k : ℝ) * hit p) / Fintype.card (Pair n) = (k : ℝ) / n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  rw [← Finset.mul_sum, hits, total_count, Nat.cast_pow]
  field_simp

/-- Each position in the full history space has a uniform marginal.
Split off that position, retaining all histories on the remaining positions. -/
theorem marginal (n : ℕ) (i : Fin k) :
    (∑ t : Fin k → Pair n, hit (t i)) * (n : ℝ) =
      (Fintype.card (Fin k → Pair n) : ℝ) := by
  let e := Equiv.funSplitAt i (Pair n)
  rw [Fintype.sum_equiv e (fun t => hit (t i)) (fun z => hit z.1) (fun _ => rfl),
      Fintype.sum_prod_type, Fintype.card_congr e, Fintype.card_prod]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum,
    hits, total_count, Nat.cast_mul, Nat.cast_pow]
  ring

def writes (t : Fin k → Pair n) : ℝ := ∑ i, hit (t i)

/-- Mean number of positive unit writes across k independent uniform pairs,
computed by averaging the full product space including repeated pairs. -/
theorem independent_mean (hn : 0 < n) (k : ℕ) :
    (∑ t : Fin k → Pair n, writes t) / Fintype.card (Fin k → Pair n) =
      (k : ℝ) / n := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  let _ : NeZero n := ⟨hn.ne'⟩
  have ht : (Fintype.card (Fin k → Pair n) : ℝ) ≠ 0 :=
    Nat.cast_ne_zero.mpr Fintype.card_pos.ne'
  rw [div_eq_div_iff ht hn']
  simp only [writes]
  rw [Finset.sum_comm, Finset.sum_mul]
  simp [marginal, nsmul_eq_mul]

#print axioms fixed_iff
#print axioms point_injective
#print axioms swap_point
#print axioms fixed_at_point
#print axioms coincident_iff_fixed
#print axioms lateral_iff_fixed
#print axioms cell_iff_order
#print axioms total_count
#print axioms fixed_count
#print axioms lateral_count
#print axioms hits
#print axioms reversal_trace
#print axioms normalized_trace
#print axioms equality_fraction
#print axioms table_mean
#print axioms marginal
#print axioms independent_mean

end GravityIncidence
