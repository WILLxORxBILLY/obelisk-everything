import Std
set_option autoImplicit false
namespace Selector

-- Divide all first-sector masses by 1-p after subtracting p. h is actual shift,
-- c is available transfer, z is the charged wrong-axis outcome probability.
-- Scale errors by t(1-p), weakening the complementary loss from 1/t to 1.
theorem omission (rho eta c h z signal loss : Rat)
    (forward : h ≤ c) (wrong : signal ≤ h - 2*z)
    (upper : h-rho ≤ loss) (lower : rho-h ≤ loss)
    (dual : rho-signal+loss ≤ 2*eta) :
    z ≤ eta ∧ rho-eta ≤ c-z := by
  constructor <;> grind

-- A label-independent quantum program induces one row of three harmful
-- probabilities. If the same program must serve all axes, each is bounded.
theorem constant (rho eta x y : Rat)
    (a : x ≤ eta) (b : y ≤ eta) (c : rho-eta ≤ x+y) :
    rho ≤ 3*eta := by
  grind

-- Given groups {1}, {2,3}, two response rows differ on the first outcome and
-- on the combined 2,3 outcomes. This holds without exact mass calibration.
theorem groups (rho eta x y u v w : Rat)
    (a : x ≤ eta) (b : rho-eta ≤ y)
    (c : v ≤ eta) (d : w ≤ eta) (e : rho-eta ≤ u+w) :
    rho-3*eta ≤ u-x ∧ rho-3*eta ≤ y-(v+w) := by
  constructor <;> grind

-- A column of the squared root-distance sum, on three programs.
theorem offDiagonal (u v : Rat) :
    u*u + v*v ≤ (0-u)*(0-u) + (0-v)*(0-v) + (u-v)*(u-v) := by
  by_cases h : 0 ≤ u-v
  · have := Rat.mul_nonneg h h
    grind
  · have g : 0 ≤ v-u := by grind
    have := Rat.mul_nonneg g g
    grind

-- Noisy case. Lagrange identity gives Cauchy for each two-entry vector.
theorem radial (a b c d : Rat) :
    (a*c+b*d)*(a*c+b*d) ≤ (a*a+b*b)*(c*c+d*d) := by
  by_cases h : 0 ≤ a*d-b*c
  · have := Rat.mul_nonneg h h
    grind
  · have g : 0 ≤ b*c-a*d := by grind
    have := Rat.mul_nonneg g g
    grind

-- Exact conversion on three axes. The three quantities u,v,w count
-- total probability outside the forbidden index in each program.
-- Dissimilarity of programs lower bounds protected loss.
theorem threeExact (rho D u v w : Rat)
    (a : rho ≤ u) (b : rho ≤ v) (c : rho ≤ w)
    (fidelity : u+v+w ≤ 9*D) : rho ≤ 3*D := by
  grind

-- If the encoder has access only to a Boolean split at zero conversion error,
-- the two groups require disjoint move responses. Stay may be shared.
theorem threeSplit (rho D goodA goodB : Rat)
    (a : rho ≤ goodA) (b : rho ≤ goodB)
    (fidelity : 2*(goodA+goodB) ≤ 9*D) : 4*rho ≤ 9*D := by
  grind

-- For the three axes and exact conversion an omitted axis must be chosen.
-- The three commuting sign involutions on each cross-sector block have
-- product minus identity. One or three signs are negative.
theorem negative : ∀ a b c : Bool, (a ^^ b ^^ c) = true →
    (a = true ∨ b = true ∨ c = true) := by decide

-- Every nonconstant comparison on three axes can select a missing-axis rule.
def opposite (i a b : Fin 3) (s : Fin 3 → Bool) : Fin 3 :=
  if s i == s a then b else a

theorem fromOneComparison (s : Fin 3 → Bool) (a b : Fin 3)
    (different : s a ≠ s b) (i : Fin 3) : opposite i a b s ≠ i := by
  unfold opposite
  split <;> grind

#print axioms offDiagonal
#print axioms radial
#print axioms omission
#print axioms constant
#print axioms groups
#print axioms threeExact
#print axioms threeSplit
#print axioms negative
#print axioms fromOneComparison
end Selector
