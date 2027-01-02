import Three
import Four
import Mathlib.Algebra.BigOperators.Fin
set_option autoImplicit false
namespace Four
open Parity
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

def tally (i j : Idx) (n : Nat) : ℤ :=
  match n with
  | 0 => 0
  | k+1 => tally i j k + sign (D i (Fin.ofNat 64 k)) * sign (D j (Fin.ofNat 64 k))

theorem tally_spec (i j : Idx) (n : Nat) : tally i j n =
    ∑ t : Fin n, sign (D i (Fin.ofNat 64 t.val)) * sign (D j (Fin.ofNat 64 t.val)) := by
  induction n with
  | zero => simp [tally]
  | succ k ih => rw [tally,ih,Fin.sum_univ_castSucc]; rfl

theorem balance64 : ∀ i j : Idx, i ≠ j → tally i j 64 = 0 := by decide +kernel

def actualTable : Table Idx where
  D := D
  sym := by decide +kernel
  diag := by decide +kernel
  orth := by
    intro i j ne
    have h := balance64 i j ne
    rw [tally_spec] at h
    have same (t : Idx) : Fin.ofNat 64 t.val = t := Fin.ext (Nat.mod_eq_of_lt t.isLt)
    simpa only [same] using h

theorem sharp : (∀ S : Finset Idx, S.card ≤ 3 → ∃ w, ∀ t ∈ S, D w t = F t) ∧
    ¬∃ z, D z 5 = F 5 ∧ D z 8 = F 8 ∧ D z 16 = F 16 ∧ D z 21 = F 21 := by
  refine ⟨fun S h => ?_,incompatibility⟩
  have silent : ∀ t : Idx, D 0 t = false := by decide +kernel
  exact actualTable.atMostThree (o := 0) silent (by simp [Idx]) 4 39 S h

end Four
#print axioms Four.sharp
