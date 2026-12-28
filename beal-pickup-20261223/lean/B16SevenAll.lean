import Init
set_option maxRecDepth 4000
/-!
B16 at p = 7 (section 19): for every length m >= 65 that 7 does not divide there are a short list A
(one of four explicit, nonconstant lists of length 7) and an integer list B of length m with the same
six power means: 7 * (sum of b^j) = m * (sum of a^j), j = 1..6.  Kernel-checked partner lists of
lengths 37, 39, 48, 59, 61 and 71, a join lemma proved for all lists, and copies of A.
-/
namespace B16SevenAll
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
def B71 : List Int := [-22,-22,-22,-22,-22,-22,-20,-20,-16,-16,-16,-14,-12,-11,-8,-8,-8,-8,-7,-7,-6,-6,-4,-4,-4,-4,-4,-4,-2,-2,-2,0,0,0,0,0,0,0,0,0,2,2,2,4,4,4,4,4,4,6,6,7,7,8,8,8,8,11,12,14,16,16,16,20,20,22,22,22,22,22,22]
theorem B71_len : B71.length = 71 := rfl
theorem B71_P : P A1 B71 := by decide +kernel
def A2 : List Int := [0,0,7,7,14,21,28]
theorem A2_len : A2.length = 7 := rfl
theorem A2_self : P A2 A2 := by decide +kernel
def B37 : List Int := [-2,-2,-1,1,1,1,1,1,3,3,3,3,3,3,4,5,9,9,9,11,11,11,14,14,14,14,17,17,21,21,24,25,26,28,28,28,29]
theorem B37_len : B37.length = 37 := rfl
theorem B37_P : P A2 B37 := by decide +kernel
def B59 : List Int := [-24,-23,-22,-20,-18,-18,-18,-18,-18,-18,-12,-8,-8,-8,-8,-7,-6,-5,-5,-5,-5,-5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5,5,5,5,5,6,7,8,8,8,8,12,18,18,18,18,18,18,20,22,23,24]
theorem B59_len : B59.length = 59 := rfl
theorem B59_P : P A1 B59 := by decide +kernel
def A0 : List Int := [-14,-7,-7,0,7,7,14]
theorem A0_len : A0.length = 7 := rfl
theorem A0_self : P A0 A0 := by decide +kernel
def B39 : List Int := [-16,-14,-14,-12,-12,-12,-9,-9,-8,-8,-8,-8,-8,-6,-6,-2,0,0,0,0,0,0,0,2,6,6,8,8,8,8,8,9,9,12,12,12,14,14,16]
theorem B39_len : B39.length = 39 := rfl
theorem B39_P : P A0 B39 := by decide +kernel
def B61 : List Int := [-23,-23,-22,-20,-20,-20,-20,-20,-13,-13,-12,-11,-11,-11,-11,-7,-7,-5,-4,-4,-4,-2,-2,-2,-1,-1,-1,-1,-1,-1,0,1,1,1,1,1,1,2,2,2,4,4,4,5,7,7,11,11,11,11,12,13,13,20,20,20,20,20,22,23,23]
theorem B61_len : B61.length = 61 := rfl
theorem B61_P : P A1 B61 := by decide +kernel
def A3 : List Int := [-35,-14,-14,0,14,14,35]
theorem A3_len : A3.length = 7 := rfl
theorem A3_self : P A3 A3 := by decide +kernel
def B48 : List Int := [-39,-36,-36,-34,-33,-33,-26,-24,-21,-18,-17,-17,-17,-15,-12,-9,-9,-9,-7,-7,-6,-3,-1,-1,1,1,3,6,7,7,9,9,9,12,15,17,17,17,18,21,24,26,33,33,34,36,36,39]
theorem B48_len : B48.length = 48 := rfl
theorem B48_P : P A3 B48 := by decide +kernel
def shortLists : List (List Int) := [A0, A1, A2, A3]
theorem collision_at_every_length (m : Nat) (h1 : 65 ≤ m) (h2 : m % 7 ≠ 0) :
    ∃ A ∈ shortLists, ∃ B : List Int, B.length = m ∧ P A B := by
  have hc : m % 7 = 1 ∨ m % 7 = 2 ∨ m % 7 = 3 ∨ m % 7 = 4 ∨ m % 7 = 5 ∨ m % 7 = 6 := by omega
  rcases hc with h | h | h | h | h | h
  · exact ⟨A1, by simp [shortLists], extend A1 B71 71 A1_len A1_self B71_len B71_P m (by omega) (by omega)⟩
  · exact ⟨A2, by simp [shortLists], extend A2 B37 37 A2_len A2_self B37_len B37_P m (by omega) (by omega)⟩
  · exact ⟨A1, by simp [shortLists], extend A1 B59 59 A1_len A1_self B59_len B59_P m (by omega) (by omega)⟩
  · exact ⟨A0, by simp [shortLists], extend A0 B39 39 A0_len A0_self B39_len B39_P m (by omega) (by omega)⟩
  · exact ⟨A1, by simp [shortLists], extend A1 B61 61 A1_len A1_self B61_len B61_P m (by omega) (by omega)⟩
  · exact ⟨A3, by simp [shortLists], extend A3 B48 48 A3_len A3_self B48_len B48_P m (by omega) (by omega)⟩
end B16SevenAll
#print axioms B16SevenAll.collision_at_every_length
