import Probe
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
open Finset
noncomputable section
namespace Flux
variable {ι : Type} [DecidableEq ι]
-- A mass at the all-ones mode plus a nonnegative residual.
def readout (m w : ι → ℝ) (s : Finset ι) := ∑ i ∈ s, m i * w i

theorem massTest (s : Finset ι) (i : ι) (m w : ι → ℝ) (hi : i ∈ s)
    (peak : w i = 1) (hm : ∀ j ∈ s, 0 ≤ m j)
    (lo : ∀ j ∈ s.erase i, 0 ≤ w j) (eps : ℝ)
    (up : ∀ j ∈ s.erase i, w j ≤ eps) :
    m i ≤ readout m w s ∧ readout m w s ≤ m i + eps * ∑ j ∈ s.erase i, m j := by
  unfold readout
  rw [← add_sum_erase s (fun j => m j * w j) hi, peak, mul_one, mul_sum]
  constructor
  · apply le_add_of_nonneg_right
    apply sum_nonneg
    exact fun j hj => mul_nonneg (hm j (mem_of_mem_erase hj)) (lo j hj)
  · apply add_le_add_right
    apply sum_le_sum
    intro j hj
    rw [mul_comm (m j)]
    exact mul_le_mul_of_nonneg_right (up j hj) (hm j (mem_of_mem_erase hj))

omit [DecidableEq ι] in
theorem radiusBound (s : Finset ι) (m w k : ι → ℝ)
    (hm : ∀ j ∈ s, 0 ≤ m j)
    (up : ∀ j ∈ s, w j ≤ k j) :
    readout m w s ≤ readout m k s := by
  unfold readout
  exact sum_le_sum fun j hj => mul_le_mul_of_nonneg_left (up j hj) (hm j hj)

theorem signedWindow (v j x tail err : ℝ)
    (h : j ≤ x) (k : x ≤ j+tail)
    (a : -err ≤ v-x) (b : v-x ≤ err) :
    j-err ≤ v ∧ v ≤ j+tail+err := by constructor <;> linarith

-- One update of two radial walks. The first entry is the current radius.
def outward (r i x y : ℝ) := (i*x + (r-i)*y)/r
theorem coefficient (r i x y a b : ℝ) (hr : 0 < r) :
    outward r i (a*x+b) (a*y+b) = a*outward r i x y+b := by
  unfold outward
  field_simp
  ring

theorem evenCheb (x y a : ℝ) (ha : 0 < a) (hx : -1 ≤ x) (hy : x ≤ 1)
    (he : y = x^2/a^2) : 0 ≤ y ∧ y ≤ 1/a^2 := by
  rw [he]
  constructor
  · positivity
  · exact div_le_div_of_nonneg_right (by nlinarith) (by positivity)

theorem chebOrbit (c s t q : ℝ) (hc : c^2+s^2=1)
    (ht : t^2+q^2=1) :
    (c*t-s*q)^2+(c*q+s*t)^2=1 := by
  rw [show (c*t-s*q)^2+(c*q+s*t)^2 = (c^2+s^2)*(t^2+q^2) by ring,hc,ht,mul_one]

theorem tailCorrection (r eps p q u : ℝ) (hr : 2 ≤ r)
    (he : 0 ≤ eps) (hp : -eps ≤ p ∧ p ≤ eps) (hq : -eps ≤ q ∧ q ≤ eps)
    (hu : u=p+r*(r-1)/2*q) :
    -(r^2*eps) ≤ u ∧ u ≤ r^2*eps := by
  have d : 0 ≤ r*(r-1)/2 := by nlinarith
  have e : 1+r*(r-1)/2 ≤ r^2 := by nlinarith
  constructor <;> linarith [mul_le_mul_of_nonneg_right e he,
    mul_le_mul_of_nonneg_left hq.left d, mul_le_mul_of_nonneg_left hq.right d]
end Flux
#print axioms Flux.massTest
#print axioms Flux.radiusBound
#print axioms Flux.signedWindow
#print axioms Flux.coefficient
#print axioms Flux.evenCheb
#print axioms Flux.chebOrbit
#print axioms Flux.tailCorrection
