import Probe
import Mathlib.Algebra.BigOperators.Ring.Finset
open Finset
noncomputable section
namespace Linked
variable {A : Type} [Ring A] {ι : Type}
set_option maxHeartbeats 800000
theorem powerStationary (H W : A) (m : ℕ) (tr : A →+ ℝ)
    (cyc : ∀ x y, tr (x*y)=tr (y*x)) :
    tr (H^m*br H W)=0 := by
  unfold br
  rw [mul_sub,map_sub,← mul_assoc,← pow_succ, ← mul_assoc (H^m) W H,
    cyc (H^m*W) H,← mul_assoc,← pow_succ',sub_self]

def leftPower (H : A) (m : ℕ) (tr : A →+ ℝ) : A →+ ℝ where
  toFun x := tr (H^m*x)
  map_zero' := by simp
  map_add' x y := by simp [mul_add]

theorem totalTransport (a b c : A) (P : ι → A) (s : Finset ι)
    (hit : ι → Bool) (m : ℕ) (tr : A →+ ℝ) (cyc : ∀ x y, tr (x*y)=tr (y*x))
    (aa : a*a=1) (cc : c*c=1) (ab : a*b=b*a) (cb : c*b=b*c) (ac : a*c= -(c*a))
    (sign : ∀ i ∈ s, P i*(c*a*b) =
      if hit i then -((c*a*b)*P i) else (c*a*b)*P i) :
    let H := a+b+c+∑ i ∈ s, P i
    tr (H^m*(a*b))-tr (H^m*(c*b)) =
      -(∑ i ∈ s, if hit i then tr (H^m*(P i*(c*a*b))) else 0) := by
  intro H
  let f := leftPower H m tr
  have eq := transport a b c (∑ i ∈ s, P i) aa cc ab cb ac f
    (powerStationary H (c*a*b) m tr cyc)
  have aux : f (br (∑ i ∈ s, P i) (c*a*b)) =
      2 * ∑ i ∈ s, if hit i then f (P i*(c*a*b)) else 0 := by
    rw [show br (∑ i ∈ s, P i) (c*a*b) = ∑ i ∈ s, br (P i) (c*a*b) by
         simp only [br, sum_mul, mul_sum, sum_sub_distrib],map_sum,Finset.mul_sum]
    refine sum_congr rfl fun i hi => ?_
    have e := sign i hi
    cases h : hit i with
    | false =>
      simp only [h, Bool.false_eq_true, ite_false] at e
      simp [closeLetter _ _ e]
    | true =>
      simp only [h, ite_true] at e
      simp [chargeLetter _ _ e,two_mul]
  rw [aux] at eq
  change f (a*b) - f (c*b) = -(∑ i ∈ s, if hit i then f (P i*(c*a*b)) else 0)
  linarith

-- An exactly linked conditional matrix gives a positive test on the union
-- whenever all its fine outcomes are positive.
theorem fineToCoarse (s : Finset ι) (test : ι → ℝ) (h : ∀ i ∈ s, 0 ≤ test i) :
    0 ≤ ∑ i ∈ s, test i := sum_nonneg h

theorem missingTerm (a b c : ℝ) (he : a-b= -c) (hne : a ≠ b) : c ≠ 0 := by
  intro hc
  apply hne
  linarith
end Linked
#print axioms Linked.powerStationary
#print axioms Linked.totalTransport
#print axioms Linked.fineToCoarse
#print axioms Linked.missingTerm
