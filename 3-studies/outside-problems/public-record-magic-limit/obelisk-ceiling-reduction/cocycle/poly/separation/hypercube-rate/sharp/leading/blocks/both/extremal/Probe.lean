import Obelisk
import Reduction
open Filter Topology Cube.Both
noncomputable section
namespace Cube.Walk

def halfThreshold (n : ℕ) (a : ℝ) := count (Dim n)*a/(2*root n)
theorem halfScaled (n : ℕ) (even : Even n) (a : ℝ) :
    holds n (halfThreshold n a) ↔ root n * uniform n ≤ a := by
  have o : Odd (Fintype.card (Dim n)) := by simpa [Dim] using even.add_one
  have hr : 0 < root n := by unfold root; positivity
  have hm : 0 < count (Dim n) := by unfold count; positivity
  rw [exactHalf o,halfThreshold,← mul_div_assoc,le_div_iff₀ (by positivity)]
  constructor
  · intro h
    apply le_of_mul_le_mul_left _ (show 0 < 2*count (Dim n) by positivity)
    linarith only [h]
  · intro h
    linarith only [mul_le_mul_of_nonneg_left h (show 0 ≤ 2*count (Dim n) by positivity)]

theorem equivalence :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 benchmark) ↔
    ∀ a : ℝ, benchmark < a → ∀ᶠ n in atTop, Even n → holds n (halfThreshold n a) := by
  rw [oddSuffices]
  constructor
  · intro h a ha
    filter_upwards [h a ha] with n hn
    exact fun e => (halfScaled n e a).mpr (hn e).le
  · intro h a ha
    obtain ⟨b,hb,ba⟩ := exists_between ha
    filter_upwards [h b hb] with n hn
    exact fun e => lt_of_le_of_lt ((halfScaled n e b).mp (hn e)) ba

theorem scalarFive :
    (665129784507339338922663044000 / 24583726730311870179071435293 : ℚ)^2 >
      1280 * (75622963 / 100000000 : ℚ)^2 := by norm_num

theorem pairLayer (r p t d q v : ℝ) (hr : 0 < r)
    (angle : t = p / (16*r^2)) (scale : d^2 ≤ t^2*r^3/2)
    (dn : 0 ≤ d) (small : d ≤ 1/16) (smallQ : q*d ≤ 1/16)
    (estimate : p + t*r*p - (8*d^2 + 16*d^3 + 4*q*d^4) ≤ v) :
    p + 11*p^2/(256*r) ≤ v := by
  have a := mul_le_mul_of_nonneg_right small (sq_nonneg d)
  have b := mul_le_mul_of_nonneg_right smallQ (pow_nonneg dn 3)
  have e : 8*d^2 + 16*d^3 + 4*q*d^4 ≤ 10*d^2 := by
    linarith only [a,b,sq_nonneg d]
  have u : p + t*r*p - 5*t^2*r^3 ≤ v := by linarith only [estimate,e,scale]
  refine le_trans (le_of_eq ?_) u
  rw [angle]
  field_simp
  ring

abbrev Menu := Fin 5 → Bool
def response (x : Menu) : Menu → Prop := fun y => x=y
theorem minimalRepair {R : Type} [Fintype R] (read : Menu → R)
    (rec : ∃ d : {y : R // ∃ x, read x = y} → (Menu → Prop),
      ∀ x, d ⟨read x,x,rfl⟩ = response x) : 32 ≤ Fintype.card R := by
  have ok := (Obelisk.recovery_iff_constant_on_fibres read response).mp rec
  have inj : Function.Injective read := by
    intro x y e
    exact (congrFun (ok x y e) y).mpr rfl
  simpa [Menu,Fintype.card_fun] using Fintype.card_le_of_injective read inj

theorem decodeMenu :
    ∃ d : {y : Menu // ∃ x : Menu, x = y} → (Menu → Prop),
    ∀ x : Menu, d ⟨x,x,rfl⟩ = response x := ⟨fun y => response y.val,fun _ => rfl⟩
end Cube.Walk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cube.Both.oddSuffices
#print axioms Cube.Walk.rotationBound
#print axioms Cube.Walk.uniformWalk
#print axioms Cube.Walk.optimizedWalk
#print axioms Cube.Walk.eventualWalk
#print axioms Cube.Front.starSize
#print axioms Cube.Front.reverse
#print axioms Cube.Front.self
#print axioms Cube.Front.rev
#print axioms Cube.Front.degBound
#print axioms Cube.Front.fresh
#print axioms Cube.Front.stable
#print axioms Cube.Front.componentBarrier
#print axioms Cube.Front.positiveOrigin
#print axioms Cube.Front.unit
#print axioms Cube.Front.recover
#print axioms Cube.Front.terminalBound
#print axioms Cube.Front.vanish
#print axioms Cube.Front.outward
#print axioms Cube.Front.certificate
#print axioms Cube.Walk.maskSign
#print axioms Cube.Walk.maskInjective
#print axioms Cube.Walk.starChange
#print axioms Cube.Walk.maskChange
#print axioms Cube.Walk.twistChange
#print axioms Cube.Walk.twistUnit
#print axioms Cube.Walk.unchangedFlip
#print axioms Cube.Walk.weightReal
#print axioms Cube.Walk.recurrence
#print axioms Cube.Walk.extremalEquation
#print axioms Cube.Walk.halfScaled
#print axioms Cube.Walk.equivalence
#print axioms Cube.Walk.scalarFive
#print axioms Cube.Walk.pairLayer
#print axioms Cube.Walk.minimalRepair
#print axioms Cube.Walk.decodeMenu
#print axioms Cube.Walk.splitBound
#print axioms Cube.Walk.oneHalfUpper
#print axioms Cube.Walk.transformDot
#print axioms Cube.Walk.realize
#print axioms Cube.Walk.copied
#print axioms Cube.Walk.acted
#print axioms Cube.Walk.sizeComplex
#print axioms Cube.Walk.lifted
#print axioms Cube.Walk.oneHalfLower
#print axioms Cube.Walk.exactHalf
#print axioms Cube.Walk.parityFlip
#print axioms Cube.Walk.sites
#print axioms Cube.Walk.siteBack
#print axioms Cube.Walk.siteEq
#print axioms Cube.Walk.flipSite
#print axioms Cube.Walk.joinSite
#print axioms Cube.Walk.joinBack
#print axioms Cube.Walk.packFlip
#print axioms Cube.Walk.bitSite
#print axioms Cube.Walk.separateWeight
#print axioms Cube.Walk.splitEquation
#print axioms Cube.Walk.pairRotation
#print axioms Cube.Walk.normBalance
#print axioms Cube.Walk.apart
#print axioms Cube.Walk.notEdge
#print axioms Cube.Walk.sweep
