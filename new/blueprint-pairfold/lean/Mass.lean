import Walk

/-! Unnormalised integer mass dynamics. An n-th tick has denominator Q * 4^n.
Bins 0..5, interior cuts 1..5, cAB has the row and column in its name. -/

namespace PF
set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 2000000

@[ext] structure Table where
  c00 : Int
  c01 : Int
  c02 : Int
  c03 : Int
  c04 : Int
  c05 : Int
  c11 : Int
  c12 : Int
  c13 : Int
  c14 : Int
  c15 : Int
  c22 : Int
  c23 : Int
  c24 : Int
  c25 : Int
  c33 : Int
  c34 : Int
  c35 : Int
  c44 : Int
  c45 : Int
  c55 : Int
  deriving DecidableEq

@[ext] structure Hidden where
  c12 : Int
  c13 : Int
  c14 : Int
  c15 : Int
  c23 : Int
  c24 : Int
  c25 : Int
  c34 : Int
  c35 : Int
  c45 : Int
  deriving DecidableEq

@[ext] structure History where
  c11 : Int
  c12 : Int
  c13 : Int
  c21 : Int
  c22 : Int
  c31 : Int
  c32 : Int
  c33 : Int
  c41 : Int
  c42 : Int
  deriving DecidableEq

def step (x : Table) : Table :=
  ⟨
    2 * x.c00 + x.c01,
    2 * x.c00 + x.c01 + x.c02 + 2 * x.c11,
    x.c01 + x.c02 + x.c03 + x.c12,
    x.c02 + x.c03 + x.c04 + x.c13,
    x.c03 + x.c04 + x.c05 + x.c14,
    x.c04 + 2 * x.c05 + x.c15,
    x.c01 + x.c12,
    x.c02 + 2 * x.c11 + x.c13 + 2 * x.c22,
    x.c03 + x.c12 + x.c14 + x.c23,
    x.c04 + x.c13 + x.c15 + x.c24,
    x.c05 + x.c14 + x.c15 + x.c25,
    x.c12 + x.c23,
    x.c13 + 2 * x.c22 + x.c24 + 2 * x.c33,
    x.c14 + x.c23 + x.c25 + x.c34,
    x.c15 + x.c24 + x.c25 + x.c35,
    x.c23 + x.c34,
    x.c24 + 2 * x.c33 + x.c35 + 2 * x.c44,
    x.c25 + x.c34 + x.c35 + x.c45,
    x.c34 + x.c45,
    x.c35 + 2 * x.c44 + x.c45 + 2 * x.c55,
    x.c45 + 2 * x.c55⟩

def sub (x y : Table) : Table :=
  ⟨
    x.c00 - y.c00,
    x.c01 - y.c01,
    x.c02 - y.c02,
    x.c03 - y.c03,
    x.c04 - y.c04,
    x.c05 - y.c05,
    x.c11 - y.c11,
    x.c12 - y.c12,
    x.c13 - y.c13,
    x.c14 - y.c14,
    x.c15 - y.c15,
    x.c22 - y.c22,
    x.c23 - y.c23,
    x.c24 - y.c24,
    x.c25 - y.c25,
    x.c33 - y.c33,
    x.c34 - y.c34,
    x.c35 - y.c35,
    x.c44 - y.c44,
    x.c45 - y.c45,
    x.c55 - y.c55⟩

def plus (x y : Table) : Table :=
  ⟨
    x.c00 + y.c00,
    x.c01 + y.c01,
    x.c02 + y.c02,
    x.c03 + y.c03,
    x.c04 + y.c04,
    x.c05 + y.c05,
    x.c11 + y.c11,
    x.c12 + y.c12,
    x.c13 + y.c13,
    x.c14 + y.c14,
    x.c15 + y.c15,
    x.c22 + y.c22,
    x.c23 + y.c23,
    x.c24 + y.c24,
    x.c25 + y.c25,
    x.c33 + y.c33,
    x.c34 + y.c34,
    x.c35 + y.c35,
    x.c44 + y.c44,
    x.c45 + y.c45,
    x.c55 + y.c55⟩

def zero : Table :=
  ⟨
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0⟩

def nonnegative (x : Table) : Prop :=
    0 ≤ x.c00 ∧
    0 ≤ x.c01 ∧
    0 ≤ x.c02 ∧
    0 ≤ x.c03 ∧
    0 ≤ x.c04 ∧
    0 ≤ x.c05 ∧
    0 ≤ x.c11 ∧
    0 ≤ x.c12 ∧
    0 ≤ x.c13 ∧
    0 ≤ x.c14 ∧
    0 ≤ x.c15 ∧
    0 ≤ x.c22 ∧
    0 ≤ x.c23 ∧
    0 ≤ x.c24 ∧
    0 ≤ x.c25 ∧
    0 ≤ x.c33 ∧
    0 ≤ x.c34 ∧
    0 ≤ x.c35 ∧
    0 ≤ x.c44 ∧
    0 ≤ x.c45 ∧
    0 ≤ x.c55

def mass (x : Table) : Int :=
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c05 + x.c11 + x.c12 + x.c13 + x.c14 + x.c15 + x.c22 + x.c23 + x.c24 + x.c25 + x.c33 + x.c34 + x.c35 + x.c44 + x.c45 + x.c55

def noMargins (x : Table) : Prop :=
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c05 = 0 ∧
    x.c11 + x.c12 + x.c13 + x.c14 + x.c15 = 0 ∧
    x.c22 + x.c23 + x.c24 + x.c25 = 0 ∧
    x.c33 + x.c34 + x.c35 = 0 ∧
    x.c44 + x.c45 = 0 ∧
    x.c55 = 0 ∧
    x.c00 = 0 ∧
    x.c01 + x.c11 = 0 ∧
    x.c02 + x.c12 + x.c22 = 0 ∧
    x.c03 + x.c13 + x.c23 + x.c33 = 0 ∧
    x.c04 + x.c14 + x.c24 + x.c34 + x.c44 = 0 ∧
    x.c05 + x.c15 + x.c25 + x.c35 + x.c45 + x.c55 = 0

/-- Actual cumulative vertical tap values. -/
def tap1 (x : Table) : Int := x.c00
def tap2 (x : Table) : Int := x.c00 + x.c01 + x.c11
def tap3 (x : Table) : Int := x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22

def acquire (x : Table) : History :=
  ⟨
    tap1 (step (x)),
    tap2 (step (x)),
    tap3 (step (x)),
    tap1 (step (step (x))),
    tap2 (step (step (x))),
    tap1 (step (step (step (x)))),
    tap2 (step (step (step (x)))),
    tap3 (step (step (step (x)))),
    tap1 (step (step (step (step (x))))),
    tap2 (step (step (step (step (x)))))⟩

def subtract (x y : History) : History :=
  ⟨
    x.c11 - y.c11,
    x.c12 - y.c12,
    x.c13 - y.c13,
    x.c21 - y.c21,
    x.c22 - y.c22,
    x.c31 - y.c31,
    x.c32 - y.c32,
    x.c33 - y.c33,
    x.c41 - y.c41,
    x.c42 - y.c42⟩

def coord (x : Table) : Hidden :=
  ⟨
    x.c00 + x.c01,
    x.c00 + x.c01 + x.c02,
    x.c00 + x.c01 + x.c02 + x.c03,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04,
    x.c00 + x.c01 + x.c02 + x.c11 + x.c12,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c33 + x.c34⟩

def liftCoord (x : Table) : Hidden :=
  ⟨
    x.c00 + x.c01 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c00,
    x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c00 + x.c01 + x.c11,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c00 + x.c01 + x.c02 + x.c11 + x.c12 + x.c22,
    x.c00 + x.c01 + x.c02 + x.c03 + x.c04 + x.c11 + x.c12 + x.c13 + x.c14 + x.c22 + x.c23 + x.c24 + x.c33 + x.c34 + x.c00 + x.c01 + x.c02 + x.c03 + x.c11 + x.c12 + x.c13 + x.c22 + x.c23 + x.c33⟩


theorem safe (x : Table) (h : nonnegative x) : nonnegative (step x) := by
  simp only [nonnegative,step] at *
  repeat' apply And.intro
  all_goals omega

theorem conservation (x : Table) : mass (step x) = 4 * mass x := by
  simp only [mass,step]
  omega

theorem linear (x y : Table) : step (sub x y) = sub (step x) (step y) := by
  apply Table.ext <;> simp only [step,sub] <;> omega

theorem sub_zero (x y : Table) : sub x y = zero ↔ x = y := by
  constructor
  · intro h
    simp only [sub,zero,Table.mk.injEq] at h
    apply Table.ext <;> omega
  · rintro rfl
    apply Table.ext <;> simp [sub,zero]

theorem acquire_sub (x y : Table) :
    acquire (sub x y) = subtract (acquire x) (acquire y) := by
  simp only [acquire,linear]
  apply History.ext <;> simp only [subtract,tap1,tap2,tap3,sub] <;> omega

open Obelisk.PairFold

/-- Read one triangular table as a rational grid. -/
def readCell (x : Table) (i j : Nat) : Rat :=
  match i,j with
  | 0, 0 => x.c00
  | 0, 1 => x.c01
  | 0, 2 => x.c02
  | 0, 3 => x.c03
  | 0, 4 => x.c04
  | 0, 5 => x.c05
  | 1, 1 => x.c11
  | 1, 2 => x.c12
  | 1, 3 => x.c13
  | 1, 4 => x.c14
  | 1, 5 => x.c15
  | 2, 2 => x.c22
  | 2, 3 => x.c23
  | 2, 4 => x.c24
  | 2, 5 => x.c25
  | 3, 3 => x.c33
  | 3, 4 => x.c34
  | 3, 5 => x.c35
  | 4, 4 => x.c44
  | 4, 5 => x.c45
  | 5, 5 => x.c55
  | _, _ => 0

/-- Each cell uses exactly 4I + sealedL from the pinned source. -/
theorem rooted (x : Table) (i j : Nat) (h : i ≤ j) (q : j < 6) :
    readCell (step x) i j = 4 * readCell x i j + sealedL 6 (readCell x) i j := by
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases hj with rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by omega
    rcases hi with rfl | rfl | rfl | rfl | rfl | rfl
  all_goals first | omega | (simp [sealedL,temp,readCell,step] <;> grind)

#print axioms safe
#print axioms conservation
#print axioms linear
#print axioms sub_zero
#print axioms acquire_sub
#print axioms rooted
end PF
