import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Two-dimensional screen measurements

The first part is algebra on real jets at the initial point. The Jacobi
equation is input through its values J″ = −K and J‴ = −K′ − K B there.
The determinant is signed, with J = I and J′ = B. No existence of a
geometric pencil, choice of affine parameter or curvature law is inferred.

The last theorem differentiates the scalar reference area in the displayed
parameter, assuming f is differentiable near zero with f′ differentiable there
at zero and f(0) nonzero.
-/

set_option autoImplicit false
noncomputable section
namespace Screen

/-- Entries of a real 2 by 2 matrix in row order. -/
structure Mat where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

def sym (x y z : ℝ) : Mat := ⟨x,y,y,z⟩
def shear (p q : ℝ) : Mat := sym p q (-p)
def tr (M : Mat) : ℝ := M.a + M.d
def mm (M N : Mat) : Mat :=
  ⟨M.a*N.a + M.b*N.c, M.a*N.b + M.b*N.d,
   M.c*N.a + M.d*N.c, M.c*N.b + M.d*N.d⟩
def minus (M : Mat) : Mat := ⟨-M.a, -M.b, -M.c, -M.d⟩
def plus (M N : Mat) : Mat := ⟨M.a+N.a, M.b+N.b, M.c+N.c, M.d+N.d⟩

/-- Value and first three derivatives, without factorial denominators. -/
structure Jet where
  val : ℝ
  d1 : ℝ
  d2 : ℝ
  d3 : ℝ

/-- Leibniz rule through order three. -/
def prodJet (f g : Jet) : Jet :=
  ⟨f.val*g.val,
   f.d1*g.val + f.val*g.d1,
   f.d2*g.val + 2*f.d1*g.d1 + f.val*g.d2,
   f.d3*g.val + 3*f.d2*g.d1 + 3*f.d1*g.d2 + f.val*g.d3⟩

def subJet (f g : Jet) : Jet :=
  ⟨f.val-g.val, f.d1-g.d1, f.d2-g.d2, f.d3-g.d3⟩

/-- Apply the determinant ad − bc to the four matrix derivatives. -/
def detJet (J J₁ J₂ J₃ : Mat) : Jet :=
  let entry := fun (r : Mat → ℝ) => Jet.mk (r J) (r J₁) (r J₂) (r J₃)
  subJet (prodJet (entry Mat.a) (entry Mat.d))
         (prodJet (entry Mat.b) (entry Mat.c))

def area (K K' : Mat) (p q : ℝ) : Jet :=
  let B := shear p q
  detJet (sym 1 0 1) B (minus K) (minus (plus K' (mm K B)))

/-- Even the unsymmetrized inputs obey this determinant identity. -/
theorem area_formula (K K' : Mat) (p q : ℝ) :
    area K K' p q =
      ⟨1, 0, -tr K - 2*(p^2 + q^2), -tr K' + 2*tr (mm (shear p q) K)⟩ := by
  simp only [area, detJet, prodJet, subJet, sym, shear, minus, plus, mm, tr]
  congr 1 <;> ring

def oddResponse (K K' : Mat) (p q : ℝ) : ℝ :=
  (area K K' p q).d3 - (area K K' (-p) (-q)).d3

theorem odd_response (K K' : Mat) (p q : ℝ) :
    oddResponse K K' p q = 4*tr (mm (shear p q) K) := by
  rw [oddResponse, area_formula, area_formula]
  simp only [tr, mm, shear, sym]
  ring

/-- Inputs are A″ at zero shear and the two signed A‴ differences. -/
def recover (second diag cross : ℝ) : Mat :=
  sym ((-second + diag/4)/2) (cross/8) ((-second - diag/4)/2)

/-- A symmetric K is determined by three real measurements for any fixed K′. -/
theorem recovery (x y z : ℝ) (K' : Mat) :
    let K := sym x y z
    recover (area K K' 0 0).d2 (oddResponse K K' 1 0)
      (oddResponse K K' 0 1) = K := by
  dsimp only
  rw [area_formula, odd_response, odd_response]
  simp only [recover, sym, shear, tr, mm]
  congr 1 <;> ring

open Filter Topology

/-- Scalar reference area with an affine numerator. -/
def reference (f : ℝ → ℝ) (c s : ℝ) : ℝ := (1+c*s)^2 / (f s)^2

/-- The input and output derivatives use the same parameter s. -/
theorem reference_stationary (f fp : ℝ → ℝ) (fpp : ℝ)
    (hf : ∀ᶠ s in 𝓝 (0 : ℝ), HasDerivAt f (fp s) s)
    (hfp : HasDerivAt fp fpp 0) (h0 : f 0 ≠ 0) :
    let A := reference f (fp 0 / f 0)
    deriv A 0 = 0 ∧ deriv (deriv A) 0 / A 0 = -2*fpp / f 0 := by
  let c := fp 0 / f 0
  let n := fun s : ℝ => 1+c*s
  have hn (s : ℝ) : HasDerivAt n c s := by
    simpa only [n, mul_one] using (((hasDerivAt_id' s).const_mul c).const_add 1)
  have hf0 := hf.self_of_nhds
  let N := fun s : ℝ => 2*n s*c * f s^2 - n s^2*(2*f s*fp s)
  let D := fun s : ℝ => (f s^2)^2
  have rate : deriv (reference f c) =ᶠ[𝓝 0] fun s => N s / D s := by
    filter_upwards [hf, hf0.continuousAt.eventually_ne h0] with s hs hne
    have h := ((hn s).pow 2).fun_div (hs.pow 2) (pow_ne_zero 2 hne)
    unfold reference
    simpa [N, D, n] using h.deriv
  have hN0 : N 0 = 0 := by
    simp [N, n, c]
    field_simp
    ring
  have hD0 : D 0 ≠ 0 := pow_ne_zero 2 (pow_ne_zero 2 h0)
  have hN := (((((hn 0).const_mul 2).mul_const c).fun_mul (hf0.pow 2))).fun_sub
    (((hn 0).pow 2).fun_mul (((hf0.const_mul 2).fun_mul hfp)))
  have hD := (hf0.pow 2).pow 2
  have hRate := (hN.fun_div hD hD0).congr_of_eventuallyEq rate
  change deriv (reference f c) 0 = 0 ∧
    deriv (deriv (reference f c)) 0 / reference f c 0 = -2*fpp / f 0
  constructor
  · rw [rate.eq_of_nhds, hN0, zero_div]
  · rw [hRate.deriv]
    simp [n, c, reference]
    field_simp
    ring

#print axioms area_formula
#print axioms odd_response
#print axioms recovery
#print axioms reference_stationary

end Screen
