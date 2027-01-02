import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.NatInt
import Mathlib.Algebra.BigOperators.Module
import Mathlib.Data.Fintype.BigOperators

/-!
# From diagonal writes to a shared response

Each row contains exactly one writable address. A tick first adds D of the
local value there, then replaces a row by a common value conserving its sum.
These are model inputs. The common rate is computed from the update. No
random sampling is involved. Without mixing, a final row average can agree
even when the local values disagree.
-/

set_option autoImplicit false
noncomputable section
namespace GravityConsensus

abbrev Table (n : ℕ) (V : Type*) := Fin n → Fin n → V

variable {n : ℕ} {V : Type*} [AddCommGroup V] [Module ℝ V]

def uniform (n : ℕ) (H : V) : Table n V := fun _ _ => H

def write (D : V →ₗ[ℝ] V) (z : Table n V) : Table n V :=
  fun i j => z i j + if i = j then D (z i j) else 0

def mix (z : Table n V) : Table n V :=
  fun i _ => (n : ℝ)⁻¹ • ∑ j, z i j

def tick (D : V →ₗ[ℝ] V) (z : Table n V) : Table n V := mix (write D z)

theorem mix_conserves (hn : 0 < n) (z : Table n V) (i : Fin n) :
    ∑ j, mix z i j = ∑ j, z i j := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  simp only [mix, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, mul_inv_cancel₀ hn', one_smul]

/-- Conservation and equalization determine the mixer on every input. -/
theorem mix_unique (hn : 0 < n) (z w : Table n V)
    (common : ∀ i j l, w i j = w i l)
    (conserve : ∀ i, ∑ j, w i j = ∑ j, z i j) : w = mix z := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  funext i j
  have h : (∑ l, z i l) = ∑ _l : Fin n, w i j := by
    rw [← conserve i]
    exact Finset.sum_congr rfl fun l _ => common i l j
  simp only [mix, h, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ hn', one_smul]

theorem row_increment (D : V →ₗ[ℝ] V) (z : Table n V) (i : Fin n) :
    ∑ j, write D z i j = (∑ j, z i j) + D (z i i) := by
  simp [write, Finset.sum_add_distrib]

theorem tick_balance (hn : 0 < n) (D : V →ₗ[ℝ] V) (z : Table n V) (i : Fin n) :
    ∑ j, tick D z i j = (∑ j, z i j) + D (z i i) := by
  rw [tick, mix_conserves hn, row_increment]

theorem one_tick (hn : 0 < n) (D : V →ₗ[ℝ] V) (H : V) :
    tick D (uniform n H) = uniform n (H + (n : ℝ)⁻¹ • D H) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  funext i j
  unfold tick mix
  rw [row_increment]
  simp only [uniform, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_add, smul_smul, inv_mul_cancel₀ hn', one_smul]

/-- This parametrized response describes the result and is not used in tick. -/
def response (D : V →ₗ[ℝ] V) (s : ℝ) (H : V) : V := H + s • D H

theorem additive_time (D : V →ₗ[ℝ] V) (hD : ∀ H, D (D H) = 0)
    (s t : ℝ) (H : V) :
    response D t (response D s H) = response D (s+t) H := by
  simp only [response, map_add, map_smul, hD, smul_zero, add_zero, add_smul, add_assoc]

/-- The full table agrees pointwise after k deterministic ticks. -/
theorem shared_update (hn : 0 < n) (D : V →ₗ[ℝ] V) (hD : ∀ H, D (D H) = 0)
    (H : V) (k : ℕ) :
    (tick D)^[k] (uniform n H) = uniform n (H + ((k : ℝ) / n) • D H) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, one_tick hn]
    simp only [map_add, map_smul, hD, smul_zero, add_zero, Nat.cast_succ, add_div,
      one_div, add_smul, add_assoc]

theorem each_address (hn : 0 < n) (D : V →ₗ[ℝ] V) (hD : ∀ H, D (D H) = 0)
    (H : V) (k : ℕ) (i j : Fin n) :
    (tick D)^[k] (uniform n H) i j = H + ((k : ℝ) / n) • D H := by
  rw [shared_update hn D hD]
  rfl

/-- Control experiment with no intermediate mixing. -/
theorem isolated (D : V →ₗ[ℝ] V) (hD : ∀ H, D (D H) = 0)
    (H : V) (k : ℕ) (i j : Fin n) :
    (write D)^[k] (uniform n H) i j = H + if i = j then (k : ℝ) • D H else 0 := by
  induction k with
  | zero => simp [uniform]
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    unfold write at *
    rw [ih]
    by_cases h : i = j <;>
      simp [h, map_add, map_smul, hD, Nat.cast_succ, add_smul, add_assoc]

theorem unmixed_disagrees (D : V →ₗ[ℝ] V) (H : V) (h : D H ≠ 0)
    (i j : Fin n) (hne : i ≠ j) :
    write D (uniform n H) i i ≠ write D (uniform n H) i j := by
  simp [write, uniform, hne, h]

theorem final_average (hn : 0 < n) (D : V →ₗ[ℝ] V) (hD : ∀ H, D (D H) = 0)
    (H : V) (k : ℕ) :
    mix ((write D)^[k] (uniform n H)) = (tick D)^[k] (uniform n H) := by
  have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  rw [shared_update hn D hD]
  funext i j
  simp only [mix, isolated D hD, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, Finset.sum_ite_eq, Finset.mem_univ, ite_true,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_add, smul_smul, inv_mul_cancel₀ hn', one_smul,
    uniform, div_eq_inv_mul]

#print axioms mix_conserves
#print axioms mix_unique
#print axioms row_increment
#print axioms tick_balance
#print axioms one_tick
#print axioms additive_time
#print axioms shared_update
#print axioms each_address
#print axioms isolated
#print axioms unmixed_disagrees
#print axioms final_average

end GravityConsensus
