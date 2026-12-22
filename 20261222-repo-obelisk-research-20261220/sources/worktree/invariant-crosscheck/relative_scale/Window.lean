import Obelisk
import Ratio
namespace Ratio
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous PortGap
noncomputable section
variable {P : Type} {H : Op P} {a : P} (r : Rail H a) (h : Axiom H) (m : Room P)
include h m

set_option maxHeartbeats 1400000 in
theorem window (i j k n : ℕ) (pj : 0 < j) (lt : j < i) (pk : 0 < k) (pn : 0 < n) :
    ∃ w, ¬ profile OrderFree (r.ray 0) (r.ray (2*i*j*k^2)) w ∧
      profile OrderFree (r.ray 0) (r.ray ((i^2+j^2)*(k^2+2*n^2))) w := by
  have pi : 0 < i := pj.trans lt
  let L := k^2+2*n^2
  have pL : 0 < L := by unfold L; positivity
  have pt : 0 < 2*i*j*L := by positivity
  refine ⟨r.w h _ pt,?_,?_⟩
  · apply r.exclusion h m (2*i*j*k^2) (2*i*j*L) (4*i*j) (4*i*j)
      (k^2+n^2) (n^2) (4*i*j*k^2) (4*i*j*k*n)
      pt (by positivity) (by positivity) (by positivity) (by positivity)
      (by positivity) (by positivity)
    · rw [show 2*i*j*k^2 = 2*(i*j*k^2) by ring]; omega
    · unfold L; ring
    · unfold L; ring
    · ring
    · ring
    · rw [show 4*i*j*n^2 = 4*(i*j*n^2) by ring]; omega
  apply r.either_yes h m _ _ (2*j^2*L) (2*i^2*L) pt (by positivity) (by positivity)
  · have g : j^2 < i^2 := by simpa only [pow_two] using Nat.mul_lt_mul_of_lt_of_lt lt lt
    exact (Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_left g (by decide : 0 < 2)) pL).ne
  · unfold L; ring
  · ring

theorem separated (i j k n : ℕ) (pj : 0 < j) (lt : j < i) (pk : 0 < k) (pn : 0 < n) :
    profile OrderFree (r.ray 0) (r.ray (2*i*j*k^2)) ≠
      profile OrderFree (r.ray 0) (r.ray ((i^2+j^2)*(k^2+2*n^2))) := by
  obtain ⟨w,g,f⟩ := window r h m i j k n pj lt pk pn
  intro eq
  rw [eq] at g
  exact g f
end
end Ratio
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Ratio.window
#print axioms Ratio.separated
