import Acquisition
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr

namespace Precision
open Obelisk Obelisk.One
variable {P R : Type}

/-- Complete closure by parallel depth. -/
noncomputable def layer (H : Op P) (seeds : Set P) : Nat → Set P
  | 0 => seeds
  | n+1 => layer H seeds n ∪
    (fun t : P × P × P => s H t.1 t.2.1 t.2.2) ''
    (layer H seeds n ×ˢ layer H seeds n ×ˢ layer H seeds n)

theorem finiteLayer (H : Op P) {seeds : Set P} (fin : seeds.Finite) (n : Nat) :
    (layer H seeds n).Finite := by
  induction n with
  | zero => exact fin
  | succ n ih =>
    rw [layer]
    exact ih.union ((ih.prod (ih.prod ih)).image _)

def exponent (n : Nat) := Nat.fib (n+2)
def scale (n : Nat) : ℚ := (1/2 : ℚ) ^ exponent n

theorem grows (n : Nat) : exponent n < exponent (n+1) :=
  Nat.fib_add_two_strictMono (Nat.lt_succ_self n)

theorem recurrence (n : Nat) :
    exponent (n+3) + exponent n = 2 * exponent (n+2) := by
  have a : exponent (n+2) = exponent n + exponent (n+1) := Nat.fib_add_two
  have b : exponent (n+3) = exponent (n+1) + exponent (n+2) := Nat.fib_add_two
  omega

theorem pos (n : Nat) : 0 < scale n := by unfold scale; positivity

theorem shrinks (n : Nat) : scale (n+1) ≤ scale n / 2 := by
  have t := pow_le_pow_of_le_one (by norm_num : (0:ℚ) ≤ 1/2)
    (by norm_num : (1:ℚ)/2 ≤ 1) (show exponent n + 1 ≤ exponent (n+1) from grows n)
  rw [pow_succ] at t
  unfold scale
  linarith

theorem harmonic (n : Nat) : scale (n+2)^2 / scale n = scale (n+3) := by
  apply (div_eq_iff (pos n).ne').mpr
  unfold scale
  rw [← pow_mul,← pow_add,recurrence,Nat.mul_comm]

theorem summableBound (N : Nat) :
    (∑ j ∈ Finset.range N, scale j) + 2 * scale N ≤ 1 := by
  induction N with
  | zero => norm_num [scale,exponent]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    linarith [shrinks n]

def reserve (n : Nat) := scale n + scale (n+1) + scale (n+2)
def charge (n : Nat) := 4*scale n + 3*(scale n - scale (n+3))

theorem telescoping (N : Nat) :
    (∑ j ∈ Finset.range N, charge j) + 3 * reserve N =
    4*(∑ j ∈ Finset.range N, scale j) + 3*reserve 0 := by
  induction N with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,Finset.sum_range_succ]
    unfold reserve at *
    unfold charge at *
    linarith

theorem motionBound (N : Nat) : (∑ j ∈ Finset.range N, charge j) ≤ 53/8 := by
  have first : reserve 0 = 7/8 := by norm_num [reserve,scale,exponent,Nat.fib_add_two]
  have last : 0 < reserve N := by
    unfold reserve
    exact add_pos (add_pos (pos _) (pos _)) (pos _)
  linarith [summableBound N, telescoping N,pos N]

def record (d : ℚ) (i : Bool) : Prop := (if i then -d else d) ≠ d

theorem recovered (d : ℚ) (hd : 0 < d) : Visibility.Rec (record d) id := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  have ne : -d ≠ d := by linarith
  intro i j e
  cases i <;> cases j <;> simp_all [record]

theorem contrast (d : ℚ) :
    (-d-1)^2 - (d-1)^2 = 4*d ∧ (-d-d)^2 - (d-d)^2 = 4*d^2 := by
  constructor <;> ring

#print axioms finiteLayer
#print axioms harmonic
#print axioms motionBound
#print axioms recovered
#print axioms contrast
end Precision

namespace Precision
abbrev Hom := ℤ × ℤ
def size (x : Hom) := max |x.1| |x.2|

def triple (x y z : ℤ) := x+y-2*z

def reflect (a b c : Hom) : Hom :=
  if a.1*b.2 = a.2*b.1 then c else
  (triple (a.1*b.2*c.1) (a.2*b.1*c.1) (a.1*b.1*c.2),
   -triple (a.1*b.2*c.2) (a.2*b.1*c.2) (a.2*b.2*c.1))

theorem tripleBound {x y z M : ℤ} (hx : |x| ≤ M) (hy : |y| ≤ M) (hz : |z| ≤ M) :
    |triple x y z| ≤ 4*M := by
  unfold triple
  rw [abs_le] at *
  constructor <;> linarith

theorem sizeBound (a b c : Hom) (ha : 1 ≤ size a) (hb : 1 ≤ size b) :
    size (reflect a b c) ≤ 4 * (size a * size b * size c) := by
  have mul {x y z : ℤ} (hx : |x| ≤ size a) (hy : |y| ≤ size b) (hz : |z| ≤ size c) :
      |x*y*z| ≤ size a * size b * size c := by
    rw [abs_mul,abs_mul]
    have pa : 0 ≤ size a := by omega
    have pb : 0 ≤ size b := by omega
    gcongr
  unfold reflect
  split
  · have pc : 0 ≤ size c := le_trans (abs_nonneg _) (le_max_left _ _)
    have ab : 1 ≤ size a * size b := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right ab pc]
  · change max _ _ ≤ _
    rw [abs_neg]
    apply max_le <;> apply tripleBound <;> apply mul <;>
      first | exact le_max_left _ _ | exact le_max_right _ _

theorem detGap (a b : Hom) (ne : a.1*b.2 ≠ b.1*a.2) :
    1 ≤ |a.1*b.2 - b.1*a.2| := by
  have h := sub_ne_zero.mpr ne
  have p := abs_pos.mpr h
  omega

#print axioms sizeBound
#print axioms detGap
end Precision
