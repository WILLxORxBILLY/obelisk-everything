import Price
import Obelisk.Recovery
set_option autoImplicit false
namespace Otherness.Price

def sweeps : List (Fin 6) := (List.replicate 5 [0,1,2,3,4,5]).flatten

open Otherness.Seven
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

theorem splits : ∀ q x : Fin 64, q ≠ 0 → x ≠ 0 →
    readings action (probe q) sweeps x ≠ readings action (probe q) sweeps 0 := by
  decide +kernel

theorem linearAct : ∀ i x y, action i (x ^^^ y) = (action i x ^^^ action i y) := by
  decide +kernel

theorem bitRule : ∀ u v : Fin 128,
    (parity u.val == 1) = (parity v.val == 1) → (parity (u.val ^^^ v.val) == 1) = false := by
  decide +kernel

theorem subtract (q x y : Fin 64) (e : probe q x = probe q y) :
    probe q (x ^^^ y) = probe q 0 := by
  have b : ∀ z : Fin 64, bits z < 128 := by decide +kernel
  have a : ∀ u v, bits (u ^^^ v) = (bits u ^^^ bits v) := by decide +kernel
  have z : ∀ u, probe u 0 = false := by decide +kernel
  rw [z]
  unfold probe
  rw [a,Nat.and_xor_distrib_left]
  exact bitRule ⟨_,lt_of_le_of_lt Nat.and_le_right (b x)⟩
    ⟨_,lt_of_le_of_lt Nat.and_le_right (b y)⟩ e

theorem difference (q x y : Fin 64) (w : List (Fin 6))
    (e : readings action (probe q) w x = readings action (probe q) w y) :
    readings action (probe q) w (x ^^^ y) = readings action (probe q) w 0 := by
  induction w generalizing x y with
  | nil => exact congrArg (fun b => [b]) (subtract q x y (List.cons.inj e).1)
  | cons i w ih =>
    have z : ∀ i, action i 0 = 0 := by decide +kernel
    obtain ⟨a,b⟩ := List.cons.inj e
    rw [readings,readings,tail,tail,linearAct,z,subtract q x y a]
    exact congrArg (List.cons _) (ih _ _ b)

theorem injects : ∀ q : Fin 64, q ≠ 0 → ∀ x y,
    readings action (probe q) sweeps x = readings action (probe q) sweeps y → x = y := by
  intro q nq x y e
  have nz : ∀ u v : Fin 64, u ≠ v → (u ^^^ v) ≠ 0 := by decide +kernel
  by_contra ne
  exact splits q _ nq (nz x y ne) (difference q x y sweeps e)

def succeeds (w : List (Fin 6)) :=
  ∀ q : Fin 64, q ≠ 0 → Otherness.Invariant.recovers (readings action (probe q) w) id

theorem minimum : sweeps.length = 30 ∧ succeeds sweeps ∧
    ∀ w, succeeds w → 30 ≤ w.length := by
  refine ⟨by decide +kernel,fun q h => (Otherness.Invariant.fibres _ _).mpr (injects q h),?_⟩
  intro w h
  apply thirty
  intro q nq x y e
  exact (Otherness.Invariant.fibres _ _).mp (h q nq) x y e
end Otherness.Price
