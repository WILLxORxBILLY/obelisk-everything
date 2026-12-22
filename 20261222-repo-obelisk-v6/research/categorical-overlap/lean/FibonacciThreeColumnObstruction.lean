import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.FinCases

/-!
Three-column arithmetic. The paths are NC, 11, 1τ, τ1, ττ after the
diagonal gauge change in FibonacciPrimeReduction. These lemmas concern
the residue representation, the iterated leading coefficients and the
induction that raises the precision. No statement here rules out exact zero.
-/

namespace FibonacciThreeColumnObstruction

section FirstOrder

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

/-- Exact commutator identity behind the lift, before reduction. -/
theorem commutator_exact {g h gi hi : B} (hg : g * gi = 1) (hh : h * hi = 1)
    (t : R) (x y : B) (n : ℕ) (gx : g = 1 + t • x) (hy : h = 1 + t^n • y) :
    g*h*gi*hi - 1 = t^(n+1) • ((x*y-y*x)*gi*hi) := by
  have a : g*h - h*g = t^(n+1) • (x*y-y*x) := by
    rw [gx, hy, add_mul, add_mul, one_mul, one_mul, mul_add, mul_add, mul_one, mul_one,
      smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm, smul_smul, smul_smul,
      pow_succ, mul_comm t, smul_sub]
    abel
  rw [← smul_mul_assoc, ← smul_mul_assoc, ← a, sub_mul, sub_mul, mul_assoc h g, hg, mul_one, hh]

end FirstOrder

abbrev k := ZMod 5
abbrev V := Fin 5 → k

def p2 (x : V) : V :=
  ![0, 4*x 1 + 2*x 3, 4*x 2 + 2*x 4, 4*x 1 + 2*x 3, 4*x 2 + 2*x 4]

def p3 (x : V) : V :=
  ![4*x 0 + 2*x 4, x 1, 0, 0, 4*x 0 + 2*x 4]

def p4 (x : V) : V :=
  ![0, 4*x 1 + 2*x 2, 4*x 1 + 2*x 2, 4*x 3 + 2*x 4, 4*x 3 + 2*x 4]

def e : V := ![1,0,0,0,0]
def swap (P : V → V) (x : V) := x - (2 : k) • P x
def shuffled (x : V) : k :=
  let y := swap p4 (swap p2 (swap p3 x))
  y 0 - y 4

/-- Leading commutator after removing the common scalar (-2)^n. -/
def ad : ℕ → V → V
  | 0 => p3
  | n + 1 => fun x => p2 (ad n x) - ad n (p2 x)

theorem base : shuffled e = 0 ∧ shuffled (p3 e) = 2 ∧ shuffled (p2 (p3 e)) = 2 := by
  decide

theorem zero : ∀ n, ad n 0 = 0 := by
  have h : p2 0 = 0 := by funext i; fin_cases i <;> decide
  intro n
  induction n with
  | zero => rw [ad]; funext i; fin_cases i <;> decide
  | succ _ ih => rw [ad]; dsimp only; rw [h, ih, h, sub_zero]

theorem stabilizes (n : ℕ) : ad (n+1) e = p2 (p3 e) := by
  have h : p2 e = 0 := by funext i; fin_cases i <;> decide
  induction n with
  | zero => rw [ad]; dsimp only; rw [h, zero, sub_zero, ad]
  | succ n ih =>
    rw [ad]; dsimp only; rw [h, zero, sub_zero, ih]
    funext i
    fin_cases i <;> decide

theorem leading (n : ℕ) : shuffled (ad n e) = 2 := by
  cases n with
  | zero => exact base.2.1
  | succ n => rw [stabilizes]; exact base.2.2

/-- One digit of the correction is unique. -/
theorem digit : ∀ x d : k, d ≠ 0 → ∃! t : k, x + t*d = 0 := by
  unfold ExistsUnique
  decide

/-- Lifting a scalar coefficient in a discretely valued ring. The step
hypothesis describes the change of amplitude produced by the correcting
braid at order n+1. It is independent of whether the old amplitude vanishes
to that order. -/
theorem arbitrary_precision {W R : Type*} [CommRing R] (f : W → R)
    (ε : R) (red : R →+* k) (ker : ∀ x, red x = 0 ↔ ε ∣ x)
    (start : ∃ w, ε ∣ f w)
    (step : ∀ n : ℕ, ∀ w : W, ∃ d : k, d ≠ 0 ∧ ∀ t : k,
      ∃ (w' : W) (b : R), f w' = f w + ε^(n+1)*b ∧ red b = t*d) :
    ∀ n : ℕ, ∃ w, ε^(n+1) ∣ f w := by
  intro n
  induction n with
  | zero => simpa using start
  | succ n ih =>
    obtain ⟨w, a, ha⟩ := ih
    obtain ⟨d, hd, correct⟩ := step n w
    obtain ⟨t, ht, _⟩ := digit (red a) d hd
    obtain ⟨w', b, hb, hred⟩ := correct t
    have h : red (a + b) = 0 := by rw [map_add, hred, ht]
    obtain ⟨c, hc⟩ := (ker _).mp h
    refine ⟨w', c, ?_⟩
    rw [hb, ha, ← mul_add, hc, pow_succ ε (n + 1), mul_assoc]

open Finset

/-- Translation by a correcting pure braid cycles the five possible digits
within any fiber of the preceding precision. -/
theorem uniform_digit {X : Type*} [Fintype X] (digitOf : X → k)
    (shift : k → Equiv.Perm X)
    (advance : ∀ u x, digitOf (shift u x) = digitOf x + u)
    (j : k) :
    5 * (univ.filter (fun x => digitOf x = j)).card = Fintype.card X := by
  have eq (i : k) :
      (univ.filter (fun x => digitOf x = i)).card =
        (univ.filter (fun x => digitOf x = j)).card := by
    apply Finset.card_equiv (shift (j-i))
    intro x
    simp only [mem_filter, mem_univ, true_and, advance]
    rw [← add_sub_assoc, sub_eq_iff_eq_add, add_comm j, add_left_inj]
  have h := Finset.card_eq_sum_card_fiberwise (s := (univ : Finset X))
    (t := (univ : Finset k)) (f := digitOf) (by simp)
  rw [Finset.card_univ] at h
  rw [h]
  simp only [eq, sum_const, card_univ, smul_eq_mul]
  rfl

/-- A sequence of one-in-five restrictions has the stated exact cardinality.
Here index 0 means the first precision, where every pure correction survives. -/
theorem survival_count (survive : ℕ → ℕ) (N : ℕ)
    (step : ∀ j < N, 5 * survive (j+1) = survive j) :
    5^N * survive N = survive 0 := by
  induction N with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, step n (Nat.lt_succ_self n)]
    exact ih (fun j hj => step j (Nat.lt_succ_of_lt hj))

end FibonacciThreeColumnObstruction
