import Obelisk
import StandardComplexity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms ObeliskStandardComplexity.ClassP_subset_ClassNP
open Finset ObeliskDictionary
noncomputable section
namespace Joint
set_option maxHeartbeats 1800000

def bitN (x : Bool) : ℕ := if x then 1 else 0
def carry (x y z : Bool) := otherBit x (changeBit (otherBit x y) (otherBit x z))
def outBit (x y z : Bool) := otherBit (otherBit x y) z

theorem fullAdder (x y z : Bool) :
    bitN x + bitN y + bitN z = bitN (outBit x y z) + 2 * bitN (carry x y z) := by
  cases x <;> cases y <;> cases z <;> decide

theorem ripple (a b c : ℕ) (x y z : Bool)
    (h : a + b + bitN (carry x y z) = c) :
    (bitN x + 2*a) + (bitN y + 2*b) + bitN z = bitN (outBit x y z) + 2*c := by
  have := fullAdder x y z
  omega

theorem missing :
    ¬ ∃ d : {y // ∃ _x : Bool, () = y} → Bool,
       ∀ x : Bool, d ⟨(),x,rfl⟩ = otherBit false x := by
  intro h
  have eq := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ())
    (otherBit false)).mp h false true rfl
  exact Bool.noConfusion eq

-- Unrestricted ordered projector products. The one-step matrix need not commute
-- with the incoming continuation.
variable {ι A : Type} [Fintype ι] [Ring A]
def ordered (U : ι → A) : ℕ → A
  | 0 => 1
  | n+1 => ∑ e, U e * ordered U n

theorem orderedPower (U : ι → A) (n : ℕ) : ordered U n = (∑ e, U e)^n := by
  induction n with
  | zero => simp [ordered]
  | succ n ih => simp only [ordered, ih, pow_succ', Finset.sum_mul]

theorem prefixSum (U : ι → A) (V : A) :
    (∑ e, (1+U e)*V) = (Fintype.card ι + ∑ e, U e)*V := by
  rw [← Finset.sum_mul, Finset.sum_add_distrib]
  simp

-- Character projection onto an XOR fibre, by pairing every differing bit.
theorem kill {S : Type} [Fintype S] (u : S → A) (flip : S ≃ S)
    (h : ∀ x, u (flip x) = -u x) : (∑ x, u x) + (∑ x, u x) = 0 := by
  have eq := Equiv.sum_comp flip u
  simp only [h, Finset.sum_neg_distrib] at eq
  exact neg_eq_iff_add_eq_zero.mp eq

-- Observing the whole conditional classical channel reproduces all diagonal
-- test scores. The simulation uses the SAME response for both hypotheses.
theorem simulator {Y : Type} [Fintype Y] (p : ι → ℝ) (q : Y → ℝ)
    (E : ι → Y → ℝ) :
    ∑ y, q y * (∑ i, p i * E i y) = ∑ i, p i * (∑ y, q y * E i y) := by
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

-- Coupling two biased coins with opposite orientations cancels odd parity.
def folded (x : ℝ) (a b : ℕ) :=
  ((1+x)^a*(1-x)^b + (1-x)^a*(1+x)^b)/2

theorem outward (x : ℝ) (a b : ℕ) (hx : 0 ≤ x) (h : x ≤ 1) (hab : b ≤ a) :
    folded x a (b+1) ≤ folded x (a+1) b := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hab
  have hk : (1-x)^k ≤ (1+x)^k := pow_le_pow_left₀ (by linarith) (by linarith) k
  have hm := mul_nonneg (mul_nonneg (mul_nonneg hx (pow_nonneg (show 0 ≤ 1-x by linarith) b))
    (pow_nonneg (show 0 ≤ 1+x by linarith) b)) (sub_nonneg.mpr hk)
  unfold folded
  simp only [pow_succ, pow_add]
  linarith only [hm]

-- Exact polynomial for agreement of the two disjoint majority-of-three votes.
def maj3 (p : ℝ) := p^3 + 3*p^2*(1-p)
theorem twoTriples (x : ℝ) :
    let p := maj3 ((1+x)/2)
    2*(p^2 + (1-p)^2)-1 = x^2*(3-x^2)^2/4 := by
  dsimp [maj3]
  ring

-- The subspace test after row elimination. Extra parity noise is a contraction.
theorem garble (p q : ι → ℝ) (f : ι → ℝ) (hf : ∀ i, |f i| ≤ 1) :
    |∑ i, (p i-q i)*f i| ≤ ∑ i, |p i-q i| := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  refine sum_le_sum fun i _ => ?_
  rw [abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (hf i)

-- Quantitative pressure squeeze via the joint spectral law.
theorem jointSqueeze (w x : ι → ℝ) (B b δ : ℝ) (hw : ∀ i, 0 ≤ w i)
    (hu : ∑ i, w i = 1) (hx : ∀ i, x i ≤ B) (hb : 0 ≤ b)
    (hl : ∀ i, 0 ≤ x i)
    (ht : ∑ i, (if x i < b then w i else 0) ≤ δ) :
    b*(1-δ) ≤ ∑ i, w i * x i ∧ ∑ i, w i * x i ≤ B := by
  constructor
  · have aux : b * ((∑ i, w i) - ∑ i, (if x i < b then w i else 0)) ≤ ∑ i, w i*x i := by
      rw [← sum_sub_distrib, Finset.mul_sum]
      refine sum_le_sum fun i _ => ?_
      split
      · simpa using mul_nonneg (hw i) (hl i)
      · rename_i e
        rw [sub_zero, mul_comm]
        exact mul_le_mul_of_nonneg_left (le_of_not_gt e) (hw i)
    rw [hu] at aux
    exact (mul_le_mul_of_nonneg_left (sub_le_sub_left ht _) hb).trans aux
  · calc
      _ ≤ ∑ i, w i*B := sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hx i) (hw i)
      _ = B := by rw [← sum_mul, hu, one_mul]

-- Square likelihood of the hidden-orientation channel, with the two cross terms.
def cube : ℕ → Type
  | 0 => Unit
  | n+1 => Bool × cube n

def avg : (n : ℕ) → (cube n → ℝ) → ℝ
  | 0,f => f ()
  | n+1,f => (avg n (fun w => f (true,w)) + avg n (fun w => f (false,w))) / 2

def like (x : ℝ) : (n : ℕ) → cube n → ℝ
  | 0,_ => 1
  | n+1,w => (if w.1 then 1+x else 1-x) * like x n w.2

theorem avgScale (a : ℝ) (n : ℕ) (f : cube n → ℝ) :
    avg n (fun w => a * f w) = a * avg n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [ih (fun w => f (true,w)), ih (fun w => f (false,w))]
    ring

theorem crossMoment (x y : ℝ) (n : ℕ) :
    avg n (fun w => like x n w * like y n w) = (1+x*y)^n := by
  induction n with
  | zero => simp [avg,like]
  | succ n ih =>
    let g := fun w => like x n w * like y n w
    have one (b : Bool) :
        (fun w : cube n => like x (n+1) (b,w) * like y (n+1) (b,w)) =
        (fun w => ((if b then 1+x else 1-x)*(if b then 1+y else 1-y))*g w) := by
      funext w
      simp only [like, g]
      ring
    rw [avg, one true, one false, avgScale, avgScale]
    change avg n g = _ at ih
    rw [ih, pow_succ]
    simp
    ring

def mix (x : ℝ) (n : ℕ) (w : cube n) := (like x n w + like (-x) n w)/2

theorem avgLin (n : ℕ) (a b : ℝ) (f g : cube n → ℝ) :
    avg n (fun w => a*f w + b*g w) = a*avg n f + b*avg n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [ih (fun w => f (true,w)) (fun w => g (true,w)),
      ih (fun w => f (false,w)) (fun w => g (false,w))]
    ring

theorem mixCross (x y : ℝ) (n : ℕ) :
    avg n (fun w => mix x n w * like y n w) =
    ((1+x*y)^n+(1-x*y)^n)/2 := by
  have e : (fun w => mix x n w * like y n w) =
      (fun w => (1/2:ℝ)*(like x n w * like y n w) +
        (1/2:ℝ)*(like (-x) n w * like y n w)) := by
    funext w
    unfold mix
    ring
  rw [e,avgLin,crossMoment,crossMoment,neg_mul,← sub_eq_add_neg]
  ring

theorem mixtureSquare (x : ℝ) (n : ℕ) :
    avg n (fun w => (mix x n w)^2) = ((1+x^2)^n+(1-x^2)^n)/2 := by
  have e : (fun w => (mix x n w)^2) =
      (fun w => (1/2:ℝ)*(mix x n w * like x n w) +
        (1/2:ℝ)*(mix x n w * like (-x) n w)) := by
    funext w
    unfold mix
    ring
  rw [e,avgLin,mixCross,mixCross,mul_neg,sub_neg_eq_add,← sub_eq_add_neg,← sq]
  ring

-- Pair parity leakage. Near pairs cost their fraction, not its square root.
theorem farLoss (p r u v : ℝ) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hu : |u| ≤ 1) (hv : |v| ≤ 1) :
    |r*((1-p)*u+p*v) - r*u| ≤ 2*r*p := by
  rw [show r*((1-p)*u+p*v) - r*u = r*p*(v-u) by ring, abs_mul, abs_of_nonneg (mul_nonneg hr hp)]
  have e := (abs_sub v u).trans (add_le_add hv hu)
  nlinarith [mul_le_mul_of_nonneg_left e (mul_nonneg hr hp)]

-- Exchangeability of the alignment prefix yields the same scalar for each
-- index after summing over all incident choices, if the row sums are equal.
theorem meanRow (q : ι → ι → ℝ) (t : ℝ)
    (hq : ∀ i, (∑ j, q i j) = t) :
    ∑ i, ∑ j, q i j = Fintype.card ι * t := by simp [hq]
end Joint
#print axioms Joint.fullAdder
#print axioms Joint.ripple
#print axioms Joint.missing
#print axioms Joint.orderedPower
#print axioms Joint.prefixSum
#print axioms Joint.kill
#print axioms Joint.simulator
#print axioms Joint.outward
#print axioms Joint.twoTriples
#print axioms Joint.garble
#print axioms Joint.jointSqueeze
#print axioms Joint.avgScale
#print axioms Joint.crossMoment
#print axioms Joint.avgLin
#print axioms Joint.mixCross
#print axioms Joint.mixtureSquare
#print axioms Joint.farLoss
#print axioms Joint.meanRow
