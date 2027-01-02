import Asymptotic
import Mathlib.Basic.Real.Basic

/-!
New proof for the missing panel interface. The names below are local to this
replay. We use the 0/1 score specified by the binary range in PanelCost.minimum
and the decoder criterion recorded for Asymptotic.zero_iff in the v7 WALL.
We do not reconstruct an entropy functional on distributions.
-/
namespace Asymptotic
open Perp LogicOfSigns

variable {X : Type} {S : Set (Question X)}

def row (L : List S) (x : X) : List Bool := L.map fun q => q.val x

theorem row_eq (L : List S) (x y : X) :
    row L x = row L y ↔ ∀ q ∈ L, q.val x = q.val y := by
  induction L with
  | nil => simp [row]
  | cons q L ih => simp [row] at ih ⊢

/-- A collision has two actual witnesses in one fibre with opposite answers. -/
def Collision (L : List S) (b : Question X) : Prop :=
  ∃ x y, row L x = row L y ∧ b x ≠ b y

open Classical in
noncomputable def E (L : List S) (b : Question X) : ℝ :=
  if Collision L b then 1 else 0

theorem one_iff_collision (L : List S) (b : Question X) :
    E L b = 1 ↔ Collision L b := by
  by_cases h : Collision L b <;> simp [E, h]

theorem zero_iff_determines (L : List S) (b : Question X) :
    E L b = 0 ↔ Determines L b := by
  have z : E L b = 0 ↔ ¬ Collision L b := by
    by_cases h : Collision L b <;> simp [E, h]
  rw [z]
  simp [Collision, row_eq, Determines]

theorem zero_iff (L : List S) (b : Question X) :
    E L b = 0 ↔ ∃ decode : {y : List Bool // ∃ x, row L x = y} → Bool,
      ∀ x, decode ⟨row L x, x, rfl⟩ = b x := by
  rw [zero_iff_determines, Obelisk.recovery_iff_constant_on_fibres]
  simp only [row_eq, Determines]

/-- Any binary score satisfying the archived decoder criterion agrees pointwise. -/
theorem unique_binary_score (L : List S) (b : Question X) (r : ℝ)
    (binary : r = 0 ∨ r = 1)
    (decoder : r = 0 ↔ ∃ decode : {y : List Bool // ∃ x, row L x = y} → Bool,
      ∀ x, decode ⟨row L x, x, rfl⟩ = b x) : r = E L b := by
  rw [← zero_iff] at decoder
  rcases binary with h | h
  · exact h.trans (decoder.mp h).symm
  · have nonzero : E L b ≠ 0 := fun e => one_ne_zero (h.symm.trans (decoder.mpr e))
    unfold E at nonzero ⊢
    split <;> simp_all

theorem finite_iff_zero {panel : ℕ → List S} (he : Exhausts panel) (b : Question X) :
    (∃ n, E (panel n) b = 0) ↔ b ∈ double S := by
  rw [closure he b, finite_support b]
  simp only [zero_iff_determines]
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨_,hn⟩
  · rintro ⟨L,det⟩
    have allAt (l : List S) : ∃ N : ℕ, ∀ n ≥ N, ∀ q ∈ l, q ∈ panel n := by
      induction l with
      | nil => exact ⟨0, by simp⟩
      | cons q l ih =>
        obtain ⟨a,ha⟩ := he q
        obtain ⟨d,hd⟩ := ih
        refine ⟨max a d, fun n hn r hr => ?_⟩
        rcases List.mem_cons.mp hr with rfl | k
        · exact ha n (by omega)
        · exact hd n (by omega) _ k
    obtain ⟨N,hN⟩ := allAt L
    exact ⟨N, fun x y e => det x y (fun q hq => e q (hN N le_rfl q hq))⟩

theorem escapes_iff {panel : ℕ → List S} (he : Exhausts panel) (b : Question X) :
    (∀ n, E (panel n) b = 1) ↔ ∃ d ∈ annihilator S, ∀ n, b (d n).1 ≠ b (d n).2 := by
  rw [← escape he b, ← closure he b, ← finite_iff_zero he b, not_exists]
  apply forall_congr'
  intro n
  unfold E
  split <;> simp

#print axioms row_eq
#print axioms one_iff_collision
#print axioms zero_iff_determines
#print axioms zero_iff
#print axioms unique_binary_score
#print axioms finite_iff_zero
#print axioms escapes_iff
end Asymptotic
