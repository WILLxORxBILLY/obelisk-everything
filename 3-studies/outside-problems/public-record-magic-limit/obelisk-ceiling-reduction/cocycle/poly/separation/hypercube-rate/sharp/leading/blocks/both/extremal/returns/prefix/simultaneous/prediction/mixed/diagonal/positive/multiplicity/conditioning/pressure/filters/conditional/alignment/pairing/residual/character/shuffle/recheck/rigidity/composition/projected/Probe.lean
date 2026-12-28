import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Basic

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
open Finset
noncomputable section
namespace Projected
set_option maxHeartbeats 2000000

-- Three axes at a matched cube edge. Distinct arms clash, matched arms commute.
def cross (i j : Bool) := decide (i ≠ j)
theorem crossTable : cross false false = false ∧ cross false true = true := by decide

theorem lost :
    ¬ ∃ d : {y // ∃ _x : Bool, () = y} → Bool,
       ∀ x : Bool, d ⟨(),x,rfl⟩ = cross false x := by
  intro h
  have eq := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ())
    (cross false)).mp h false true rfl
  exact Bool.noConfusion eq

theorem repair :
    ∃ d : {y // ∃ x : Bool, x = y} → Bool,
       ∀ x : Bool, d ⟨x,x,rfl⟩ = cross false x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x : Bool => x) (cross false)).mpr
  intro x y e
  exact congrArg (cross false) e

theorem sumAnti {ι κ A : Type} [Ring A] [Fintype ι] [Fintype κ]
    (u : ι → A) (v : κ → A) (h : ∀ i j, u i*v j = -(v j*u i)) :
    (∑ i, u i)*(∑ j, v j) = -((∑ j, v j)*(∑ i, u i)) := by
  simp only [Finset.sum_mul, Finset.mul_sum, h, Finset.sum_neg_distrib]
  rw [Finset.sum_comm]

theorem squareBlock {A : Type} [Ring A] (u v : A) (h : u*v = -(v*u)) :
    (u+v)^2 = u^2+v^2 := by
  rw [sq, add_mul, mul_add, mul_add, h, sq, sq]
  abel

theorem evenBlock {A : Type} [Ring A] (u v : A) (h : u*v = -(v*u)) (n : ℕ) :
    (u+v)^(2*n) = (u^2+v^2)^n := by rw [pow_mul, squareBlock u v h]

-- Frame average of 4 R*R on a fixed signing/eigenvector.
theorem layerMean (n a x : ℝ) (hn : 2 ≤ n) :
    4*(n/2*a^2 + n/(4*(n-1))*(x^2-n*a^2)) =
    x^2 + (x^2+n*(n-2)*a^2)/(n-1) := by
  have h : 0 < n-1 := by linarith
  field_simp
  ring

theorem dominates (n a x : ℝ) (hn : 2 ≤ n) :
    x^2 ≤ 4*(n/2*a^2 + n/(4*(n-1))*(x^2-n*a^2)) := by
  rw [layerMean n a x hn]
  have h : 0 ≤ n-2 := by linarith
  have h' : 0 < n-1 := by linarith
  have h'' : 0 ≤ n := by linarith
  exact le_add_of_nonneg_right (by positivity)

-- A telescoping bound for every vector in a high right-singular subspace.
theorem descent (x : ℕ → ℝ) (s d : ℝ) (h0 : s ≤ x 0)
    (h : ∀ i, x i - d ≤ x (i+1)) (j : ℕ) : s-j*d ≤ x j := by
  induction j with
  | zero => simpa using h0
  | succ j ih =>
    push_cast
    linarith [h j]

theorem liftGain (x : ℕ → ℝ) (s d mass energy : ℝ) (l : ℕ)
    (hl : 2 ≤ l) (hs : s ≤ 2) (hd : 0 ≤ d)
    (h0 : s ≤ x 0) (h : ∀ i, x i - d ≤ x (i+1))
    (hm : mass ≤ (l:ℝ)) (hq : 0 < 2*s-(4/l+2*l*d))
    (he : energy = 2*∑ i ∈ range (l-1), x i) :
    (2*s-(4/l+2*l*d))*mass ≤ energy := by
  have ll : (2:ℝ) ≤ l := by exact_mod_cast hl
  have pl : (0:ℝ) < l := by linarith
  have each (i : ℕ) (hi : i ∈ range (l-1)) : s-l*d ≤ x i := by
    have h' : (i:ℝ) ≤ l := by exact_mod_cast (show i ≤ l by have := mem_range.mp hi; omega)
    linarith [descent x s d h0 h i, mul_le_mul_of_nonneg_right h' hd]
  have total := sum_le_sum each
  rw [sum_const, card_range, nsmul_eq_mul, Nat.cast_sub (by omega : 1 ≤ l), Nat.cast_one] at total
  have frac : 4/(l:ℝ)*l = 4 := div_mul_cancel₀ _ pl.ne'
  nlinarith [mul_le_mul_of_nonneg_left hm hq.le, mul_nonneg pl.le hd]

-- The collision of Euclidean cost and Shannon entropy controls signing tails.
theorem transport (n d g q gain : ℝ) (hn : 0 < n) (hq : 0 ≤ q) (h1 : n*g ≤ Real.exp 1)
    (h2 : q ≤ d) (h3 : gain^2 ≤ 4*g*q) :
    n*gain^2 ≤ 4*Real.exp 1*d := by
  nlinarith [mul_le_mul_of_nonneg_left h3 hn.le, mul_le_mul_of_nonneg_right
    h1 hq, mul_le_mul_of_nonneg_left h2 (Real.exp_pos 1).le]

theorem ratioStep (j : ℝ) (hj : 10 ≤ j) :
    (7/5:ℝ)^2/(2*(2*j+1)) ≤ 1/20 := by
  rw [div_le_iff₀ (by linarith : 0 < 2*(2*j+1))]
  linarith

def term (j : ℕ) : ℚ := (7/5:ℚ)^(2*j) * j.factorial / (2*j).factorial
def expTerm (j : ℕ) : ℚ := (7/5*(111228/100000):ℚ)^j / j.factorial
theorem rayleighCertificate :
    2*((∑ j ∈ range 10, term j) + (20/19)*term 10) <
      ∑ j ∈ range 14, expTerm j := by
  norm_num [sum_range_succ, term, expTerm, Nat.factorial]

theorem penalty (e : ℝ) (he : e ≤ 2.718281829) :
    4*e*0.02239 < (1.60576-1.11228:ℝ)^2 := by linarith

theorem increasing (x y c p e : ℝ) (hx : c ≤ x) (hy : x ≤ y)
    (hc : 0 ≤ c) (hb : y ≤ 1.60576) (hp : 1 ≤ p) (he : 2 ≤ e) :
    y*(x+y-2*c) ≤ 8*p*e := by
  nlinarith [mul_nonneg (show 0 ≤ y by linarith) hc,
    mul_le_mul_of_nonneg_left hy (show 0 ≤ y by linarith),
    mul_le_mul_of_nonneg_left hb (show 0 ≤ y by linarith)]

theorem fixedExcess (p x : ℝ) (hp : 0 < p) (hx : 0 < x)
    (b : ℝ) (hh : 10*p*x ≤ b) (hl : -4*x ≤ Real.log (1-2*x)) :
    0 < b + 2*p*Real.log (1-2*x) := by
  nlinarith [mul_le_mul_of_nonneg_left hl hp.le, mul_pos hp hx]

theorem traceLift {ι : Type} [Fintype ι] (x y : ι → ℝ) (err : ℝ)
    (hx : ∀ i, 0 ≤ x i) (bound : ∀ i, x i ≤ y i+err) (h : ℕ) :
    ∑ i, x i^(2*h) ≤ ∑ i, (y i+err)^(2*h) := by
  exact Finset.sum_le_sum fun i _ => pow_le_pow_left₀ (hx i) (bound i) _

theorem logLower (x : ℝ) (hx : 0 < x) (h : x ≤ 1/4) :
    -4*x ≤ Real.log (1-2*x) := by
  have hp : 0 < 1-2*x := by linarith
  have a := Real.log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [Real.log_inv] at a
  have b : (1-2*x)⁻¹ ≤ 1+4*x := by
    rw [inv_le_iff_one_le_mul₀ hp]
    nlinarith
  linarith

theorem positiveBonus (p x b : ℝ) (hp : 0 < p) (hx : 0 < x) (h : x ≤ 1/4)
    (hh : 10*p*x ≤ b) : 0 < b+2*p*Real.log (1-2*x) :=
  fixedExcess p x hp hx b hh (logLower x hx h)

theorem rateStep (x y c p e δ : ℝ) (hx : c ≤ x) (hy : x ≤ y)
    (hc : 0 ≤ c) (hb : y ≤ 1.60576) (hp : 1 ≤ p) (he : 2 ≤ e)
    (hd : δ ≤ 1) :
    (y+δ)*((y-c)^2-(x-c)^2) ≤ 8*p*e*(y-x) := by
  have z : (y+δ)*(x+y-2*c) ≤ 8*p*e := by
    have a : y+δ ≤ 3 := by linarith
    have b : x+y-2*c ≤ 4 := by linarith
    nlinarith [mul_le_mul_of_nonneg_right a (show 0 ≤ x+y-2*c by linarith),
      mul_le_mul_of_nonneg_left he (show 0 ≤ p by linarith)]
  nlinarith [mul_le_mul_of_nonneg_right z (sub_nonneg.mpr hy)]

theorem unitMultiplier :
    (1017:ℕ)^64 * 63^63 * 32^128 < 1000^64 * 64^64 * 31^128 := by decide

end Projected
#print axioms Projected.crossTable
#print axioms Projected.lost
#print axioms Projected.repair
#print axioms Projected.sumAnti
#print axioms Projected.squareBlock
#print axioms Projected.evenBlock
#print axioms Projected.layerMean
#print axioms Projected.dominates
#print axioms Projected.descent
#print axioms Projected.liftGain
#print axioms Projected.transport
#print axioms Projected.ratioStep
#print axioms Projected.rayleighCertificate
#print axioms Projected.penalty
#print axioms Projected.increasing
#print axioms Projected.fixedExcess
#print axioms Projected.traceLift
#print axioms Projected.logLower
#print axioms Projected.positiveBonus
#print axioms Projected.rateStep
#print axioms Projected.unitMultiplier
