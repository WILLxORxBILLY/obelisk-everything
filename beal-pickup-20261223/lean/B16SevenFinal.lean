import Init
set_option maxRecDepth 4000
/-!
B16 at p = 7 (section 23): for each class r mod 7 there is a threshold t(r) such that every length
m >= t(r) in class r has a collision.  Thresholds: class 1: 71, class 2: 37, class 3: 31, class 4: 39, class 5: 54, class 6: 41.
Each base collision is kernel-checked; copies of the short list extend it (join lemma).
-/
namespace B16SevenFinal
def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum
def P (A B : List Int) : Prop := ∀ j ∈ [1, 2, 3, 4, 5, 6], 7 * S B j = (B.length : Int) * S A j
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
theorem len_reps (A : List Int) (h : A.length = 7) : ∀ k, (reps A k).length = 7 * k
  | 0 => rfl
  | k + 1 => by simp [reps, len_reps A h k, h]; omega
theorem extend (A B : List Int) (b : Nat) (hA7 : A.length = 7) (hA : P A A) (hB : B.length = b)
    (hP : P A B) (m : Nat) (hm : b ≤ m) (hmod : m % 7 = b % 7) : ∃ B' : List Int, B'.length = m ∧ P A B' :=
  ⟨B ++ reps A ((m - b) / 7), by simp [hB, len_reps A hA7]; omega, join A hP (P_reps A hA _)⟩
def A1 : List Int := [-21,-7,-7,0,7,7,21]
theorem A1_len : A1.length = 7 := rfl
theorem A1_self : P A1 A1 := by decide +kernel
def B1 : List Int := [-22,-22,-22,-22,-22,-22,-20,-20,-16,-16,-16,-14,-12,-11,-8,-8,-8,-8,-7,-7,-6,-6,-4,-4,-4,-4,-4,-4,-2,-2,-2,0,0,0,0,0,0,0,0,0,2,2,2,4,4,4,4,4,4,6,6,7,7,8,8,8,8,11,12,14,16,16,16,20,20,22,22,22,22,22,22]
theorem B1_len : B1.length = 71 := rfl
theorem B1_P : P A1 B1 := by decide +kernel
def A2 : List Int := [0,0,7,7,14,21,28]
theorem A2_len : A2.length = 7 := rfl
theorem A2_self : P A2 A2 := by decide +kernel
def B2 : List Int := [-2,-2,-1,1,1,1,1,1,3,3,3,3,3,3,4,5,9,9,9,11,11,11,14,14,14,14,17,17,21,21,24,25,26,28,28,28,29]
theorem B2_len : B2.length = 37 := rfl
theorem B2_P : P A2 B2 := by decide +kernel
def A3 : List Int := [0,14,14,28,35,35,42]
theorem A3_len : A3.length = 7 := rfl
theorem A3_self : P A3 A3 := by decide +kernel
def B3 : List Int := [-4,1,4,5,5,5,7,14,14,15,19,19,22,22,25,25,27,30,31,33,36,37,37,37,37,38,38,40,40,41,44]
theorem B3_len : B3.length = 31 := rfl
theorem B3_P : P A3 B3 := by decide +kernel
def A4 : List Int := [-14,-7,-7,0,7,7,14]
theorem A4_len : A4.length = 7 := rfl
theorem A4_self : P A4 A4 := by decide +kernel
def B4 : List Int := [-16,-14,-14,-12,-12,-12,-9,-9,-8,-8,-8,-8,-8,-6,-6,-2,0,0,0,0,0,0,0,2,6,6,8,8,8,8,8,9,9,12,12,12,14,14,16]
theorem B4_len : B4.length = 39 := rfl
theorem B4_P : P A4 B4 := by decide +kernel
def A5 : List Int := [0,7,7,21,21,35,35]
theorem A5_len : A5.length = 7 := rfl
theorem A5_self : P A5 A5 := by decide +kernel
def B5 : List Int := [-1,1,1,1,1,1,1,2,2,2,2,4,5,5,7,7,8,8,10,11,13,14,16,16,16,16,16,16,17,17,19,20,20,20,28,28,28,28,28,28,31,34,35,35,35,35,35,35,35,35,35,35,37,38]
theorem B5_len : B5.length = 54 := rfl
theorem B5_P : P A5 B5 := by decide +kernel
def A6 : List Int := [0,14,14,14,28,35,42]
theorem A6_len : A6.length = 7 := rfl
theorem A6_self : P A6 A6 := by decide +kernel
def B6 : List Int := [-2,-2,1,1,2,4,7,11,11,11,13,14,14,14,14,15,16,16,16,16,16,18,19,19,22,25,28,30,34,34,34,34,34,34,39,40,40,40,43,43,43]
theorem B6_len : B6.length = 41 := rfl
theorem B6_P : P A6 B6 := by decide +kernel
theorem collision_by_class (m : Nat) (h2 : m % 7 ≠ 0)
    (h : (m % 7 = 1 → 71 ≤ m) ∧ (m % 7 = 2 → 37 ≤ m) ∧ (m % 7 = 3 → 31 ≤ m) ∧ (m % 7 = 4 → 39 ≤ m) ∧ (m % 7 = 5 → 54 ≤ m) ∧ (m % 7 = 6 → 41 ≤ m)) :
    ∃ A : List Int, A.length = 7 ∧ ∃ B : List Int, B.length = m ∧ P A B := by
  have hc : m % 7 = 1 ∨ m % 7 = 2 ∨ m % 7 = 3 ∨ m % 7 = 4 ∨ m % 7 = 5 ∨ m % 7 = 6 := by omega
  rcases hc with h | h | h | h | h | h
  · exact ⟨A1, A1_len, extend A1 B1 71 A1_len A1_self B1_len B1_P m (by omega) (by omega)⟩
  · exact ⟨A2, A2_len, extend A2 B2 37 A2_len A2_self B2_len B2_P m (by omega) (by omega)⟩
  · exact ⟨A3, A3_len, extend A3 B3 31 A3_len A3_self B3_len B3_P m (by omega) (by omega)⟩
  · exact ⟨A4, A4_len, extend A4 B4 39 A4_len A4_self B4_len B4_P m (by omega) (by omega)⟩
  · exact ⟨A5, A5_len, extend A5 B5 54 A5_len A5_self B5_len B5_P m (by omega) (by omega)⟩
  · exact ⟨A6, A6_len, extend A6 B6 41 A6_len A6_self B6_len B6_P m (by omega) (by omega)⟩
end B16SevenFinal
#print axioms B16SevenFinal.collision_by_class
