import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Worst-case block distance from a stuck detector. The bound only uses
    bijective tick prefixes and the size of one working truth table. -/
set_option autoImplicit false
namespace Detector
open Finset
variable {S K J : Type} [Fintype S] [Fintype K] [Fintype J]
def hits (P : J → Equiv.Perm (S × K)) (b : S → ℕ) (x : S × K) :=
  ∑ t, b (P t x).1

theorem total (P : J → Equiv.Perm (S × K)) (b : S → ℕ) :
    (∑ x, hits P b x) = Fintype.card K * (Fintype.card J * ∑ s, b s) := by
  have reindex (t : J) : (∑ x : S × K, b (P t x).1) =
      ∑ x : S × K, b x.1 := Fintype.sum_equiv (P t) _ _ (fun _ => rfl)
  unfold hits
  rw [sum_comm]
  simp [reindex, Fintype.sum_prod_type_right,
    mul_left_comm]

theorem constantTotal (d : ℕ) :
    (∑ _ : S × K, d) = Fintype.card K * (Fintype.card S * d) := by
  rw [Fintype.sum_prod_type_right]
  simp

variable [Nonempty K]
theorem bound (P : J → Equiv.Perm (S × K)) (b : S → ℕ)
    (d : ℕ) (protect : ∀ x, d ≤ hits P b x) :
    Fintype.card S * d ≤ Fintype.card J * ∑ s, b s := by
  apply Nat.le_of_mul_le_mul_left _ (Fintype.card_pos (α := K))
  rw [← constantTotal, ← total P]
  exact sum_le_sum (fun x _ => protect x)

omit [Nonempty K] in
theorem saturation (P : J → Equiv.Perm (S × K)) (b : S → ℕ)
    (d : ℕ) (protect : ∀ x, d ≤ hits P b x)
    (opt : Fintype.card S * d = Fintype.card J * ∑ s, b s) (z : S × K) :
    hits P b z = d := by
  by_contra ne
  have bad : (∑ _ : S × K, d) < ∑ x, hits P b x :=
    sum_lt_sum (fun x _ => protect x) ⟨z, mem_univ z, lt_of_le_of_ne (protect z) (Ne.symm ne)⟩
  rw [constantTotal, total, opt] at bad
  exact (lt_irrefl _) bad

variable {D A B : Type} [DecidableEq B]

/-- A failed F15 test can be hidden by erasing every mismatch with a decoder. -/
def mismatch (R : D → A) (Y : D → B) (f : A → B) (u : D) : ℕ :=
  if Y u = f (R u) then 0 else 1

theorem decoderBound (P : J → Equiv.Perm (S × K)) (raw : S → D)
    (R : D → A) (Y : D → B) (d : ℕ)
    (hard : ∀ x f, d ≤ hits P (fun s => mismatch R Y f (raw s)) x) (f : A → B) :
    Fintype.card S * d ≤ Fintype.card J * ∑ s, mismatch R Y f (raw s) :=
  bound P _ d (fun x => hard x f)

omit [Nonempty K] [Fintype K] in
theorem decoderAttain (P : J → Equiv.Perm (S × K)) (raw : S → D)
    (R : D → A) (Y : D → B) (m d : ℕ)
    (full : ∀ f, d ≤ ∑ s, mismatch R Y f (raw s))
    (hist : ∀ (b : D → ℕ) (x : S × K),
      hits P (fun s => b (raw s)) x = m * ∑ s, b (raw s)) (x : S × K) (f : A → B) :
    m * d ≤ hits P (fun s => mismatch R Y f (raw s)) x := by
  rw [hist (mismatch R Y f)]
  exact Nat.mul_le_mul_left m (full f)

#print axioms total
#print axioms constantTotal
#print axioms bound
#print axioms saturation
#print axioms decoderBound
#print axioms decoderAttain
end Detector
