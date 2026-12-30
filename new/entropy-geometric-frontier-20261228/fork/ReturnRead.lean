import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! The two statistics of the same Return output. True encodes a minus sign. -/
set_option autoImplicit false
namespace ReturnRead
noncomputable section
def out (a b c d u v : Bool) :=
  let l := xor a b
  let r := xor c d
  xor ((!(l && r)) && (u && v)) (((!l) && (!r)) && xor a c)
def Z (b : Bool) : ℝ := if b then -1 else 1
def mean (a b c d : Bool) :=
  (Z (out a b c d false false) + Z (out a b c d true false) +
   Z (out a b c d false true) + Z (out a b c d true true))/4
def test (a b c d : Bool) :=
  (Z (out a b c d false true) + Z (out a b c d true true))/2
theorem wired (a b c d : Bool) :
    test a b c d = (1-Z a*Z b)*(1-Z c*Z d)/4 ∧
    mean a b c d =
      1/2 - (Z a*Z b+Z c*Z d - (Z a+Z b)*(Z c+Z d)/2)/4 ∧
    xor (out a b c d false true) (out a b c d true true) = (!(xor a b && xor c d)) ∧
    out a b a b true true = !(xor a b) := by
  cases a <;> cases b <;> cases c <;> cases d <;> norm_num [out,Z,mean,test]

open Finset
def prob (m : ℝ) (a : Bool) := (1+Z a*m)/2
def pair (f : Bool → Bool → Bool → Bool → ℝ) (m n : ℝ) :=
  ∑ a : Bool, ∑ b : Bool, ∑ c : Bool, ∑ d : Bool,
    prob m a * prob m b * prob n c * prob n d * f a b c d

theorem laws (m n : ℝ) :
    pair test m n = (1-m^2)*(1-n^2)/4 ∧
    pair mean m n = 1/2 - (m-n)^2/4 := by
  simp only [pair, Fintype.sum_bool, prob, test, mean, out, Z]
  norm_num
  constructor <;> ring

variable {ι : Type*} [Fintype ι] (p b : ι → ℝ)
def integration (f : ℝ → ℝ) := ∑ i, p i * f (b i)
variable (d q : ℝ)
theorem row (hp : ∑ i, p i = 1) (hd : ∑ i, p i * b i = d)
    (hq : ∑ i, p i * b i ^ 2 = q) (m : ℝ) :
    integration p b (pair test m) = (1-m^2)*(1-q)/4 ∧
    integration p b (pair mean m) = 1/2 - (m^2-2*m*d+q)/4 := by
  constructor
  · calc
      _ = ∑ i, (p i - p i * b i ^ 2) * ((1-m^2)/4) := by
        apply sum_congr rfl
        intro i _
        rw [(laws ..).1]
        ring
      _ = _ := by rw [← sum_mul, sum_sub_distrib, hp, hq]; ring
  · calc
      _ = ∑ i, (p i * (1/2-m^2/4) + p i * b i * (m/2) - p i * b i^2 * (1/4)) := by
        apply sum_congr rfl
        intro i _
        rw [(laws ..).2]
        ring
      _ = _ := by
        rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, ← sum_mul, ← sum_mul, hp, hd, hq]
        ring

theorem population (hp : ∑ i, p i = 1) (hd : ∑ i, p i * b i = d)
    (hq : ∑ i, p i * b i ^ 2 = q) :
    integration p b (fun m => integration p b (pair test m)) = (1-q)^2/4 ∧
    integration p b (fun m => integration p b (pair mean m)) = (1-q+d^2)/2 := by
  constructor
  · calc
      _ = ∑ i, (p i - p i * b i ^ 2) * ((1-q)/4) := by
        apply sum_congr rfl
        intro i _
        dsimp only
        rw [(row p b d q hp hd hq _).1]
        ring
      _ = _ := by rw [← sum_mul, sum_sub_distrib, hp, hq]; ring
  · calc
      _ = ∑ i, (p i * (1/2-q/4) + p i * b i * (d/2) - p i * b i^2 * (1/4)) := by
        apply sum_congr rfl
        intro i _
        dsimp only
        rw [(row p b d q hp hd hq _).2]
        ring
      _ = _ := by
        rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, ← sum_mul, ← sum_mul, hp, hd, hq]
        ring

theorem recover (x U : ℝ) (h : 0 < U) :
    2*((1-x^2)*U/4)/(U/2) = 1-x^2 := by
  field_simp
  ring

theorem observed_shell (U t : ℝ) (h : 0 ≤ U) :
    64*U = 3*t^2 ↔ 1024*(U^2/4) = 9*(t/2)^4 := by
  constructor
  · intro a
    nlinarith [congrArg (fun x : ℝ => x^2) a]
  · intro a
    have b : (64*U)^2 = (3*t^2)^2 := by linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp b with b|b
    · exact b
    · nlinarith [sq_nonneg t]

#print axioms wired
#print axioms laws
#print axioms row
#print axioms population
#print axioms recover
#print axioms observed_shell
end
end ReturnRead
