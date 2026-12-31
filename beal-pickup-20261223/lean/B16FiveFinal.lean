import Init
set_option maxRecDepth 4000
/-!
B16 at p = 5 (section 30): the collision side of the classification of section 2b, kernel-checked.
For every length m that 5 does not divide and that is not in {1, 2, 3, 4, 6, 7, 8, 9, 11, 16}, there are
a list A of length 5 and an integer list B of length m with the same four power means:
5 * (sum of b^j) = m * (sum of a^j), j = 1..4.  Base collisions at 12, 13, 14, 21 (one per class mod 5,
section 2b), each checked by the kernel; copies of A extend them (join lemma).
-/
namespace B16FiveFinal
def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum
def P (A B : List Int) : Prop := ∀ j ∈ [1, 2, 3, 4], 5 * S B j = (B.length : Int) * S A j
instance (A B : List Int) : Decidable (P A B) := by unfold P; infer_instance
theorem S_append (B C : List Int) (j : Nat) : S (B ++ C) j = S B j + S C j := by
  simp [S, List.map_append, List.sum_append]
theorem join (A : List Int) {B C : List Int} (hB : P A B) (hC : P A C) : P A (B ++ C) := by
  intro j hj
  rw [S_append, List.length_append, Int.mul_add, hB j hj, hC j hj, Int.natCast_add, Int.add_mul]
theorem P_nil (A : List Int) : P A [] := by intro j _; simp [S]
def reps (A : List Int) : Nat → List Int
  | 0 => []
  | k + 1 => A ++ reps A k
theorem P_reps (A : List Int) (hA : P A A) : ∀ k, P A (reps A k)
  | 0 => P_nil A
  | k + 1 => join A hA (P_reps A hA k)
theorem len_reps (A : List Int) (h : A.length = 5) : ∀ k, (reps A k).length = 5 * k
  | 0 => rfl
  | k + 1 => by simp [reps, len_reps A h k, h]; omega
theorem extend (A B : List Int) (b : Nat) (hA5 : A.length = 5) (hA : P A A) (hB : B.length = b)
    (hP : P A B) (m : Nat) (hm : b ≤ m) (hmod : m % 5 = b % 5) : ∃ B' : List Int, B'.length = m ∧ P A B' :=
  ⟨B ++ reps A ((m - b) / 5), by simp [hB, len_reps A hA5]; omega, join A hP (P_reps A hA _)⟩

def A12 : List Int := [0, 0, 5, 5, 10]
def B12 : List Int := [-1, -1, 1, 1, 3, 3, 3, 4, 7, 8, 10, 10]
def A13 : List Int := [0, 10, 10, 25, 40]
def B13 : List Int := [0, 1, 3, 6, 7, 9, 15, 18, 21, 25, 36, 37, 43]
def A14 : List Int := [0, 5, 10, 10, 20]
def B14 : List Int := [0, 0, 3, 3, 4, 6, 6, 11, 12, 12, 15, 15, 16, 23]
def A21 : List Int := [0, 0, 5, 10, 15]
def B21 : List Int := [-2, -2, 0, 1, 2, 2, 2, 2, 2, 2, 3, 4, 6, 12, 12, 12, 12, 12, 12, 16, 16]

theorem P12 : P A12 B12 := by decide +kernel
theorem P13 : P A13 B13 := by decide +kernel
theorem P14 : P A14 B14 := by decide +kernel
theorem P21 : P A21 B21 := by decide +kernel
theorem S12 : P A12 A12 := by decide +kernel
theorem S13 : P A13 A13 := by decide +kernel
theorem S14 : P A14 A14 := by decide +kernel
theorem S21 : P A21 A21 := by decide +kernel

/-- Every length outside the forced set {1,2,3,4,6,7,8,9,11,16} (and not a multiple of 5) has a collision. -/
theorem collision (m : Nat) (h5 : m % 5 ≠ 0)
    (hf : m ≠ 1 ∧ m ≠ 2 ∧ m ≠ 3 ∧ m ≠ 4 ∧ m ≠ 6 ∧ m ≠ 7 ∧ m ≠ 8 ∧ m ≠ 9 ∧ m ≠ 11 ∧ m ≠ 16) (h0 : m ≠ 0) :
    ∃ A : List Int, A.length = 5 ∧ ∃ B : List Int, B.length = m ∧ P A B := by
  have hc : m % 5 = 1 ∨ m % 5 = 2 ∨ m % 5 = 3 ∨ m % 5 = 4 := by omega
  rcases hc with h | h | h | h
  · exact ⟨A21, rfl, extend A21 B21 21 rfl S21 rfl P21 m (by omega) (by omega)⟩
  · exact ⟨A12, rfl, extend A12 B12 12 rfl S12 rfl P12 m (by omega) (by omega)⟩
  · exact ⟨A13, rfl, extend A13 B13 13 rfl S13 rfl P13 m (by omega) (by omega)⟩
  · exact ⟨A14, rfl, extend A14 B14 14 rfl S14 rfl P14 m (by omega) (by omega)⟩
end B16FiveFinal
#print axioms B16FiveFinal.collision
