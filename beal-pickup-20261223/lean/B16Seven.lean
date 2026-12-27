import Init
set_option maxRecDepth 4000
/-!
B16 at p = 7, rigorous core of section 16 (checked by the Lean kernel, no search involved):
for every length m >= 136 that 7 does not divide, there is an integer list B of length m whose six
power means equal those of A = (-21, -7, -7, 0, 7, 7, 21).  So the six means do not force the length
at any such m.
Means are compared without division: 7 * (sum of b^j over B) = m * (sum of a^j over A), j = 1..6.
The proof joins three checked partner lists (lengths 59, 61, 71) and copies of A itself.
-/
namespace B16Seven

def A : List Int := [-21, -7, -7, 0, 7, 7, 21]
def B59 : List Int := [-24,-23,-22,-20,-18,-18,-18,-18,-18,-18,-12,-8,-8,-8,-8,-7,-6,-5,-5,-5,-5,-5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5,5,5,5,5,6,7,8,8,8,8,12,18,18,18,18,18,18,20,22,23,24]
def B61 : List Int := [-23,-23,-22,-20,-20,-20,-20,-20,-13,-13,-12,-11,-11,-11,-11,-7,-7,-5,-4,-4,-4,-2,-2,-2,-1,-1,-1,-1,-1,-1,0,1,1,1,1,1,1,2,2,2,4,4,4,5,7,7,11,11,11,11,12,13,13,20,20,20,20,20,22,23,23]
def B71 : List Int := [-22,-22,-22,-22,-22,-22,-20,-20,-16,-16,-16,-14,-12,-11,-8,-8,-8,-8,-7,-7,-6,-6,-4,-4,-4,-4,-4,-4,-2,-2,-2,0,0,0,0,0,0,0,0,0,2,2,2,4,4,4,4,4,4,6,6,7,7,8,8,8,8,11,12,14,16,16,16,20,20,22,22,22,22,22,22]

def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum

/-- B is a partner of A: the same six power means. -/
def P (B : List Int) : Prop := ∀ j ∈ [1, 2, 3, 4, 5, 6], 7 * S B j = (B.length : Int) * S A j

instance (B : List Int) : Decidable (P B) := by unfold P; infer_instance

theorem S_append (B C : List Int) (j : Nat) : S (B ++ C) j = S B j + S C j := by
  simp [S, List.map_append, List.sum_append]

/-- Joining two partners gives a partner of the joined length. -/
theorem join {B C : List Int} (hB : P B) (hC : P C) : P (B ++ C) := by
  intro j hj
  rw [S_append, List.length_append, Int.mul_add, hB j hj, hC j hj, Int.natCast_add, Int.add_mul]

theorem P_nil : P [] := by intro j _; simp [S]

theorem P_A : P A := by decide +kernel
theorem P59 : P B59 := by decide +kernel
theorem P61 : P B61 := by decide +kernel
theorem P71 : P B71 := by decide +kernel

theorem len59 : B59.length = 59 := rfl
theorem len61 : B61.length = 61 := rfl
theorem len71 : B71.length = 71 := rfl

/-- k copies of A. -/
def reps : Nat → List Int
  | 0 => []
  | k + 1 => A ++ reps k

theorem P_reps : ∀ k, P (reps k)
  | 0 => P_nil
  | k + 1 => join P_A (P_reps k)

theorem len_reps : ∀ k, (reps k).length = 7 * k
  | 0 => rfl
  | k + 1 => by simp [reps, len_reps k, A]; omega

theorem base (r q : Nat) (hr : r = 136 ∨ r = 137 ∨ r = 138 ∨ r = 139 ∨ r = 141 ∨ r = 142) :
    ∃ B : List Int, B.length = r + 7 * q ∧ P B := by
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨B59 ++ reps (11 + q), by simp [List.length_append, len59, len_reps]; omega, join P59 (P_reps _)⟩
  · exact ⟨B59 ++ B71 ++ reps (1 + q), by simp [List.length_append, len59, len71, len_reps]; omega,
      join (join P59 P71) (P_reps _)⟩
  · exact ⟨B61 ++ reps (11 + q), by simp [List.length_append, len61, len_reps]; omega, join P61 (P_reps _)⟩
  · exact ⟨B59 ++ B59 ++ reps (3 + q), by simp [List.length_append, len59, len_reps]; omega,
      join (join P59 P59) (P_reps _)⟩
  · exact ⟨B71 ++ reps (10 + q), by simp [List.length_append, len71, len_reps]; omega, join P71 (P_reps _)⟩
  · exact ⟨B71 ++ B71 ++ reps q, by simp [List.length_append, len71, len_reps]; omega,
      join (join P71 P71) (P_reps _)⟩

/-- Main theorem: every length m >= 136 not divisible by 7 has a partner of A. -/
theorem collision_at_every_length (m : Nat) (h1 : 136 ≤ m) (h2 : m % 7 ≠ 0) :
    ∃ B : List Int, B.length = m ∧ P B := by
  obtain ⟨B, hl, hp⟩ := base (136 + (m - 136) % 7) ((m - 136) / 7) (by omega)
  exact ⟨B, by omega, hp⟩

end B16Seven
#print axioms B16Seven.collision_at_every_length
