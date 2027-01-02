import Std

/-!
Reverse propagation of a selected product of endpoint parity signs.
The leftmost list entry is site 1. A selected read toggles sites 1 and 2.
A read is counted as mixed if its incoming reverse mask occupies just one
of those sites, whether the read's answer is selected or ignored.

This file proves deterministic inequalities on trajectories. Application to
a hidden common flip uses the separate probabilistic fact that a fresh fair
common flip kills a sign product at a mixed read.
-/
set_option autoImplicit false
namespace Trajectory

/-- Weight of a binary mask. -/
def W : List Bool → Nat
  | [] => 0
  | x :: t => x.toNat + W t

/-- Sum of i-1 over occupied sites i, numbered from one. -/
def R : List Bool → Nat
  | [] => 0
  | _ :: t => R t + W t

/-- Sum of max(i-2,0) over occupied sites. -/
def P (t : List Bool) : Nat := R t.tail

/-- Number of occupied sites after the first. -/
def L (t : List Bool) : Nat := W t.tail

theorem decomposition (t : List Bool) : R t = P t + L t := by
  cases t <;> rfl

/-- An adjacent swap at any position. -/
inductive Adj : List Bool → List Bool → Prop
  | front (x y : Bool) (t : List Bool) : Adj (x :: y :: t) (y :: x :: t)
  | later (x : Bool) {t u : List Bool} : Adj t u → Adj (x :: t) (x :: u)

theorem step {t u : List Bool} (a : Adj t u) :
    W u = W t ∧ R u ≤ R t + 1 ∧ P u ≤ P t + 1 := by
  induction a with
  | front x y t =>
    cases x <;> cases y <;> simp [W, R, P, Bool.toNat] <;> omega
  | later x a ih =>
    simp only [W, R, P, List.tail_cons]
    omega

def mixed (x y : Bool) : Nat := (xor x y).toNat

def read (select x y : Bool) (t : List Bool) : List Bool :=
  if select then (!x) :: (!y) :: t else x :: y :: t

theorem read_cost (select x y : Bool) (t : List Bool) :
    let u := read select x y t
    let v := x :: y :: t
    P u = P v ∧ R u ≤ R v + 1 ∧
    2 * R u + W v ≤ 2 * R v + W u + 2 * mixed x y ∧
    W u + 2 * mixed x y ≤ W v + 2 := by
  cases select <;> cases x <;> cases y <;>
    simp [read, mixed, W, R, P, Bool.toNat] <;> omega

/-- Reverse trace ending in a given mask after s swaps, b reads, h mixed reads. -/
inductive Reach : List Bool → Nat → Nat → Nat → Prop
  | zero (m : Nat) : Reach (List.replicate m false) 0 0 0
  | swap {t u : List Bool} {s b h : Nat} :
      Reach t s b h → Adj t u → Reach u (s + 1) b h
  | measure (select : Bool) {x y : Bool} {t : List Bool} {s b h : Nat} :
      Reach (x :: y :: t) s b h →
      Reach (read select x y t) s (b + 1) (h + mixed x y)

theorem initial (m : Nat) : W (List.replicate m false) = 0 ∧
    R (List.replicate m false) = 0 := by
  induction m with
  | zero => exact ⟨rfl, rfl⟩
  | succ m ih => simp [List.replicate_succ, W, R, ih.1, ih.2]

theorem costs {t : List Bool} {s b h : Nat} (r : Reach t s b h) :
    P t ≤ s ∧ R t ≤ s + b ∧ 2 * R t ≤ 2 * s + 2 * h + W t ∧
    W t + 2 * h ≤ 2 * b := by
  induction r with
  | zero m =>
    have z := initial m
    have d := decomposition (List.replicate m false)
    omega
  | swap r a ih =>
    have j := step a
    omega
  | @measure select x y t s b h r ih =>
    have j := read_cost select x y t
    dsimp only at j
    omega

/-- Sharp potential bounds in the notation of the derivation. -/
theorem bounds {t : List Bool} {s b h : Nat} (r : Reach t s b h) :
    P t ≤ s ∧ P t + L t ≤ s + b ∧
    2 * (P t + L t) - W t ≤ 2 * s + 2 * h ∧ W t + 2 * h ≤ 2 * b := by
  have c := costs r
  rw [decomposition] at c
  omega

/-- A trajectory surviving the no-mixed-read rule cannot use the shortcut. -/
theorem unmixed {t : List Bool} {s b k : Nat}
    (r : Reach t s b 0) (w : W t = 2 * k) :
    k ≤ b ∧ P t + L t ≤ s + k := by
  have c := bounds r
  omega


/-- All sites except the leftmost, on a path of 2k+1 sites. -/
def far (k : Nat) := false :: List.replicate (2*k) true

theorem occupied (k : Nat) :
    W (List.replicate (2*k) true) = 2*k ∧
    R (List.replicate (2*k) true) + k = 2*(k*k) := by
  induction k with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    rw [show 2 * k.succ = (2*k).succ.succ by omega]
    rw [Nat.mul_succ k.succ k, Nat.succ_mul k k]
    simp only [List.replicate_succ, W, R, show true.toNat = 1 by rfl]
    omega

/-- The necessary budget on the far mask. This is the clean lower
bound and, at h = 0, the stronger lower bound with no mixed reads. -/
theorem worst_mask {k s b h : Nat} (r : Reach (far k) s b h) :
    k ≤ b ∧ 2*(k*k) ≤ s + min (b-k) k ∧ 2*(k*k) ≤ s + h := by
  have c := bounds r
  have o := occupied k
  simp only [far, P, L, List.tail_cons, W, show false.toNat = 0 by rfl] at c
  omega

end Trajectory

#print axioms Trajectory.bounds
#print axioms Trajectory.unmixed

#print axioms Trajectory.worst_mask
