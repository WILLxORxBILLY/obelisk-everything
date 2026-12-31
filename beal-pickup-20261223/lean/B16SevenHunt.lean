import Init
set_option maxRecDepth 4000
/-!
B16 at p = 7, section 42: explicit partners found by the hunt (b16_hunt_pipeline.py).
- length 40: a new collision length (class 5); with copies of the short list, every length
  m = 5 mod 7 with m >= 40 has a collision (class 5 threshold 40, was 54);
- length 47: an explicit partner (section 40 proved existence by Wooley's theorem).
Definitions as in B16SevenFinal.lean; each check is by the kernel.
-/
namespace B16SevenHunt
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
def A40 : List Int := [0,0,14,21,42,42,56]
theorem A40_len : A40.length = 7 := rfl
theorem A40_self : P A40 A40 := by decide +kernel
def B40 : List Int := [-7,-1,0,0,2,2,3,3,3,3,3,6,6,6,11,12,14,15,29,29,29,29,29,29,32,33,33,41,42,44,44,48,50,53,53,53,53,53,53,60]
theorem B40_len : B40.length = 40 := rfl
theorem B40_P : P A40 B40 := by decide +kernel
def A47 : List Int := [0,0,14,14,14,35,56]
theorem A47_len : A47.length = 7 := rfl
def B47 : List Int := [-3,-1,-1,-1,-1,-1,0,0,0,2,3,6,6,6,6,6,9,11,11,11,14,14,14,14,14,14,15,15,15,18,18,23,23,26,26,27,29,35,42,42,50,51,57,57,57,57,57]
theorem B47_len : B47.length = 47 := rfl
theorem B47_P : P A47 B47 := by decide +kernel
theorem class5_from_40 (m : Nat) (h5 : m % 7 = 5) (h : 40 ≤ m) :
    ∃ A : List Int, A.length = 7 ∧ ∃ B : List Int, B.length = m ∧ P A B :=
  ⟨A40, A40_len, extend A40 B40 40 A40_len A40_self B40_len B40_P m h (by omega)⟩
end B16SevenHunt
#print axioms B16SevenHunt.class5_from_40
#print axioms B16SevenHunt.B47_P
