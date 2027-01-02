import Repeat
namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 400000

structure Start where
  u : G
  v : G
  h : active u v
  k : Bool
  r : Bool
  e : Bool
def born (x : Start) := seat x.r x.u x.v x.e
def liveSignal (x : Start) := fun i : Nat =>
  let s := runSteps x.k x.r (born x) i
  (s.u == 0,s.a == 0)
theorem liveRead : Reads liveSignal Start.e := by
  have a (x : Start) : x.e = true ↔ ∃ i, (liveSignal x i).2 = true := by
    have z := autonomous _ _ x.h x.k x.r x.e
    constructor
    · intro h
      obtain ⟨i,_,t⟩ := z.2.2
      unfold report at t
      rw [ite_eq_left h] at t
      exact ⟨i,t⟩
    · rintro ⟨i,t⟩
      have b := (Bool.and_eq_true _ _).mp (z.2.1 i)
      have f := b.2
      unfold report at f
      by_cases h : x.e = true
      · exact h
      · have q : (!x.e) = true := by simp [h]
        rw [q] at f
        change (!((liveSignal x i).2)) = true at f
        rw [t] at f;contradiction
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  have t := a x
  rw [eq,← a y] at t
  exact (by decide : ∀ i j : Bool, (i = true ↔ j = true) → i = j) _ _ t

