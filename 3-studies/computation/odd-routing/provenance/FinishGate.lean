import Parts
namespace Provenance
open Compatibility Continuing Act
open Moving (active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000

theorem finishResult (u v : G) (h : active u v) (k r e : Bool) :
    let t := turning k r u v e
    validPath k r t (finish k r t) = true ∧ act k r t (finish k r t) = initial u v := by
  by_cases d : e = (k == r)
  · subst e
    have a := finishShort u v h k r
    dsimp only [finish]
    rw [a.1]
    exact a.2
  · have m : e = !(k == r) := by revert d;cases k <;> cases r <;> cases e <;> decide
    rw [m]
    have a := finishLong u v h k r
    dsimp only [finish]
    rw [a.1]
    exact a.2
theorem appendValid (k r : Bool) (s : Sites) (p q : List Act)
    (a : validPath k r s p = true) (b : validPath k r (act k r s p) q = true) :
    validPath k r s (p ++ q) = true := by
  induction p generalizing s with
  | nil => exact b
  | cons t p ih =>
    rw [validPath,Bool.and_eq_true] at a
    rw [List.cons_append,validPath,a.1,Bool.true_and]
    change validPath k r (act k r (attempt k r s t) p) q = true at b
    unfold attempt at b
    rw [ite_eq_left a.1] at b
    exact ih _ a.2 b
