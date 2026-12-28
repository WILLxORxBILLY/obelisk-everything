import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags
open Matrix
namespace Border48
abbrev K := ZMod 2
variable {n k : Type} [Fintype n] [Fintype k]
theorem addRank (A B : Matrix n n K) : (A+B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  rw [Matrix.mulVecLin_add]
  apply le_trans (Submodule.finrank_mono (LinearMap.range_add_le _ _))
  exact Submodule.finrank_add_le_finrank_add_finrank _ _
#print axioms addRank

theorem common [DecidableEq n] (G : Matrix n n K) (U : Matrix n k K)
    (V : Matrix k n K) (sym : Gᵀ = G)
    (kill : (1-U*V)*G*(1-U*V)ᵀ = 0) :
    G.rank ≤ 2*(V*G).rank := by
  have e : G = U*(V*G) + (1-U*V)*(V*G)ᵀ*Uᵀ := by
    rw [Matrix.transpose_sub, Matrix.transpose_one, Matrix.transpose_mul,
      Matrix.mul_sub, Matrix.mul_one] at kill
    rw [Matrix.transpose_mul, sym, ← Matrix.mul_assoc (1-U*V) G Vᵀ, Matrix.mul_assoc _ Vᵀ Uᵀ,
      ← sub_eq_zero.mp kill, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc U]
    abel
  calc
    G.rank = (U*(V*G) + (1-U*V)*(V*G)ᵀ*Uᵀ).rank := congrArg Matrix.rank e
    _ ≤ (U*(V*G)).rank + ((1-U*V)*(V*G)ᵀ*Uᵀ).rank := addRank _ _
    _ ≤ (V*G).rank + (V*G)ᵀ.rank :=
      Nat.add_le_add (rank_mul_le_right _ _)
        (le_trans (rank_mul_le_left _ _) (rank_mul_le_right _ _))
    _ = _ := by rw [rank_transpose, two_mul]
#print axioms common

theorem exhibited : ∃ G U V : Matrix (Fin 2) (Fin 2) K,
    G ≠ 0 ∧ Gᵀ = G ∧ (1-U*V)*G*(1-U*V)ᵀ = 0 :=
  ⟨1,1,1,one_ne_zero, by simp⟩
#print axioms exhibited

theorem impossible [DecidableEq n] (G : Matrix n n K) (U : Matrix n k K)
    (V : Matrix k n K) (sym : Gᵀ = G)
    (big : 2*(V*G).rank < G.rank) : (1-U*V)*G*(1-U*V)ᵀ ≠ 0 :=
  fun e => Nat.not_lt_of_ge (common G U V sym e) big
#print axioms impossible
theorem fail_4_14_24 : ¬ (24 - 2*4 : Nat) ≤ 2 * (14 - 2*4) := by decide +kernel
#print axioms fail_4_14_24
theorem fail_5_10_18 : ¬ (18 - 2*5 : Nat) ≤ 2 * (10 - 2*5) := by decide +kernel
#print axioms fail_5_10_18
theorem fail_5_14_20 : ¬ (20 - 2*5 : Nat) ≤ 2 * (14 - 2*5) := by decide +kernel
#print axioms fail_5_14_20
theorem fail_5_14_22 : ¬ (22 - 2*5 : Nat) ≤ 2 * (14 - 2*5) := by decide +kernel
#print axioms fail_5_14_22
theorem fail_5_15_22 : ¬ (22 - 2*5 : Nat) ≤ 2 * (15 - 2*5) := by decide +kernel
#print axioms fail_5_15_22
theorem fail_5_15_24 : ¬ (24 - 2*5 : Nat) ≤ 2 * (15 - 2*5) := by decide +kernel
#print axioms fail_5_15_24
theorem fail_5_15_26 : ¬ (26 - 2*5 : Nat) ≤ 2 * (15 - 2*5) := by decide +kernel
#print axioms fail_5_15_26
theorem fail_5_17_26 : ¬ (26 - 2*5 : Nat) ≤ 2 * (17 - 2*5) := by decide +kernel
#print axioms fail_5_17_26
theorem fail_6_16_22 : ¬ (22 - 2*6 : Nat) ≤ 2 * (16 - 2*6) := by decide +kernel
#print axioms fail_6_16_22
theorem fail_6_16_24 : ¬ (24 - 2*6 : Nat) ≤ 2 * (16 - 2*6) := by decide +kernel
#print axioms fail_6_16_24
theorem fail_6_16_26 : ¬ (26 - 2*6 : Nat) ≤ 2 * (16 - 2*6) := by decide +kernel
#print axioms fail_6_16_26
theorem fail_6_17_24 : ¬ (24 - 2*6 : Nat) ≤ 2 * (17 - 2*6) := by decide +kernel
#print axioms fail_6_17_24
theorem fail_6_17_26 : ¬ (26 - 2*6 : Nat) ≤ 2 * (17 - 2*6) := by decide +kernel
#print axioms fail_6_17_26
end Border48
