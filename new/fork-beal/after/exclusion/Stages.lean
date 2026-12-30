import Reserve

namespace Exclusion
set_option autoImplicit false
open Finset

/-- One charge per stage, to the source world owing a collision. -/
theorem overloaded (J k : ℕ) (charge : Fin (J*k+1) → Fin J) :
    ∃ j, k < (univ.filter fun i => charge i = j).card := by
  classical
  by_contra! h
  have up : (∑ j : Fin J, (univ.filter fun i => charge i = j).card) ≤ J*k := by
    calc
      _ ≤ ∑ _j : Fin J, k := sum_le_sum fun j _ => h j
      _ = J*k := by simp
  have eq : (∑ j : Fin J, (univ.filter fun i => charge i = j).card) = J*k+1 := by
    simp_rw [card_filter]
    rw [sum_comm]
    simp
  omega

/-- Each target-world can shrink a residual family at most 2s times
    and stabilize once. Earlier stages remain affordable. -/
theorem stage (U s d t h : ℕ) :
    let A := U*(2*s+1)
    let C := d + 2*s*t + s*s
    let W := allowance A C h
    let L := W + d + 2*s*t
    U*(2*s*L + s*s) + W ≤ allowance A C (h+1) := by
  intro A C W L
  have l : 2*s*L + s*s ≤ (2*s+1)*(L+s*s) := by
    rw [Nat.succ_mul (2*s) (L+s*s), Nat.mul_add (2*s) L (s*s)]
    omega
  have u := Nat.mul_le_mul_left U l
  rw [← Nat.mul_assoc, show U*(2*s+1) = A from rfl,
      show L+s*s = W+C by unfold L C; omega, Nat.mul_add A W C] at u
  rw [allowance, Nat.succ_mul A (allowance A C h)]
  change _ ≤ A*W + W + A*C
  omega

#print axioms overloaded
#print axioms stage
end Exclusion
