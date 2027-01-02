import Rules
import Perp
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Signed differences of bags of the four rule names, and the two-point kernel.
   No metric or equation of motion is supplied. Smooth steps are in README.md. -/
namespace Counts
noncomputable section

abbrev Bag := Bool × Bool → ℝ
def q (v : Bag) :=
  ∑ i, ∑ j, if i ≠ j then v i * v j else 0
def had (a b c d : ℝ) :=
  (a+b+c+d, a+b-c-d, a-b+c-d, a-b-c+d)

theorem mismatch (v : Bag) :
    let (t,x,y,z) := had (v (false,false)) (v (false,true)) (v (true,false)) (v (true,true))
    4 * q v = 3*t^2 - x^2 - y^2 - z^2 := by
  simp [q, Fintype.sum_prod_type, had]
  ring

theorem change_back (a b c d : ℝ) :
    let (t,x,y,z) := had a b c d
    had t x y z = (4*a,4*b,4*c,4*d) := by
  simp only [had, Prod.mk.injEq]
  exact ⟨by ring,by ring,by ring,by ring⟩

/-- The kernel is computed by comparing the signed count differences
and dividing by the number of cross-bag opportunities. -/
def score (t x y z s a b c : ℝ) :=
  1 + (3*(t-s)^2 - (x-a)^2 - (y-b)^2 - (z-c)^2)/(6*t*s)
def last (t x y z : ℝ) := ((x^2+y^2+z^2)/3-t^2)/t

theorem factor (t x y z s a b c : ℝ) (ht : t ≠ 0) (hs : s ≠ 0) :
    score t x y z s a b c =
    ((x/t)*(a/s)+(y/t)*(b/s)+(z/t)*(c/s))/3 -
      (last s a b c / t + last t x y z / s)/2 := by
  unfold score last
  field_simp
  ring

theorem unit (t x y z : ℝ) : score t x y z t x y z = 1 := by
  simp [score]

/-- Negate the residual in an answer profile while retaining its central reading. -/
def flip (a r z : ℝ) := a*r - (z-a*r)
/-- Differentiating the recurrence in a family of seeds and pairing with
a fixed transverse functional gives a closed scalar recurrence. -/
theorem transverse (a da r dr dz : ℝ) (trans : r = 0) :
    (2*da*r + 2*a*dr - dz) - 2*dr + dz = 2*(a-1)*dr := by
  rw [trans]; ring

theorem conserved (a b c : ℝ) : flip b a (flip a b c) = c := by unfold flip; ring
theorem unit_step (a : ℝ) : flip a 1 a = a := by unfold flip; ring
theorem involution (a r z : ℝ) : flip a r (flip a r z) = z := by unfold flip; ring
theorem step (a r z : ℝ) : flip a r z - 2*r + z = 2*(a-1)*r := by
  unfold flip; ring

/-- A reversible local rule that commutes with the derived central flip has
zero tangent acceleration. Applied one component at a time at the centre. -/
theorem rest {V : Type} [Neg V] (accel : V → ℝ)
    (reverseTime : ∀ v, accel (-v) = accel v)
    (flipCentre : ∀ v, accel (-v) = -accel v) (v : V) : accel v = 0 := by
  linarith [reverseTime v, flipCentre v]

/-- Algebra of tangent projection in the variational equation.
j, p and v are components of the variation, base point and velocity.
djv is the pairing of the ambient derivative of the variation with velocity. -/
theorem variation (j p v jpp speed jv djv : ℝ)
    (linearized : jpp = -speed*j - 2*djv*p) :
    (jpp + 2*djv*p + jv*v) + (speed*j - jv*v) = 0 := by
  rw [linearized]; ring

/-- If all questions forget the implementation, a bit telling the two
implementations apart is outside the closed theory. -/
theorem obstruction {X : Type} (S : Set (Perp.Question X)) (x y : X)
    (agree : ∀ b ∈ S, b x = b y) (t : Perp.Question X) (diff : t x ≠ t y) :
    t ∉ Perp.close S :=
  fun h => diff (h (x,y) (fun b hb => agree b hb))

end
end Counts
#print axioms Counts.mismatch
#print axioms Counts.change_back
#print axioms Counts.factor
#print axioms Counts.unit
#print axioms Counts.involution
#print axioms Counts.step
#print axioms Counts.transverse
#print axioms Counts.rest
#print axioms Counts.conserved
#print axioms Counts.variation
#print axioms Counts.obstruction
