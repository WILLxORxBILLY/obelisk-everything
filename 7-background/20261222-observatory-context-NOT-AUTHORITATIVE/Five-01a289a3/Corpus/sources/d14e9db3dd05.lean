import Obelisk.Recovery
import Mathlib.Basic.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace FiniteFloor
noncomputable section

-- d = 2δ, tan δ = 1/10. x and y are the Bloch coordinates in a local frame.
def pair (x y : ℝ) := ((99*x+20*y)/101,(99*x-20*y)/101)

theorem identify : Function.Injective (fun v : ℝ × ℝ => pair v.1 v.2) := by
  intro a b h
  have x := congrArg Prod.fst h
  have y := congrArg Prod.snd h
  simp only [pair] at x y
  exact Prod.ext (by linarith) (by linarith)

theorem recover {X Y : Type} (f : X → Y) (s : X → ℝ × ℝ) :
    (∃ g : {y // ∃ x, f x = y} → ℝ × ℝ,
      ∀ x, g ⟨f x,x,rfl⟩ = pair (s x).1 (s x).2) ↔
      ∀ x y, f x = f y → s x = s y := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => identify (h x y e),fun h x y e => congrArg (fun v : ℝ × ℝ => pair v.1 v.2) (h x y e)⟩

theorem firstCollision :
    (pair 20 (-99)).1 = (pair (-20) 99).1 ∧ pair 20 (-99) ≠ pair (-20) 99 := by
  norm_num [pair]

def eta : ℝ := 1023/1025
def loss (x : ℝ) := 1 - eta^2 * (1-x^2)
theorem tagBound (x y : ℝ) (h : x^2 + y^2 = 1) :
    ((pair x y).1^2 + (pair x y).2^2)/2 ≤ (99/101:ℝ)^2 := by
  simp only [pair]
  nlinarith [sq_nonneg y]

theorem errorFloor (x y a b tv : ℝ) (h : x^2 + y^2 = 1)
    (ha : a^2 = loss (pair x y).1) (hb : b^2 = loss (pair x y).2)
    (bound : tv ≤ (a+b)/2) : 1/128 ≤ (1-tv)/2 := by
  have t := tagBound x y h
  unfold loss eta at ha hb
  nlinarith [sq_nonneg (a-b),sq_nonneg (a+b-2*(63/64))]

-- In a post-axis chart the pre-filter component ratio is at most 5/3.
theorem diagonalRatio (r : ℝ) (lo : -(1/4) ≤ r) (hi : r ≤ 1/4) :
    3/5 ≤ (1-r)/(1+r) ∧ (1-r)/(1+r) ≤ 5/3 := by
  have h : 0 < 1+r := by linarith
  rw [le_div_iff₀ h, div_le_iff₀ h]
  constructor <;> linarith

theorem tilt (r : ℝ) (lo : -(5/3) ≤ r) (hi : r ≤ 5/3) :
    -(1/4) ≤ (1/10+r/32)/(1-r/320) ∧ (1/10+r/32)/(1-r/320) ≤ 1/4 := by
  have h : 0 < 1-r/320 := by linarith
  rw [le_div_iff₀ h,div_le_iff₀ h]
  constructor <;> linarith

theorem singular (x y : ℝ) (h : 9*y^2 ≤ 25*x^2) :
    (x^2+y^2)/32 ≤ 17/144 * (x^2+(y/32)^2) := by
  nlinarith [sq_nonneg y]

def harmonic (x y : ℝ) := x^4-6*x^2*y^2+y^4
theorem cone (x y : ℝ) (h : 16*y^2 ≤ x^2) :
    161/289 * (x^2+y^2)^2 ≤ harmonic x y := by
  unfold harmonic
  nlinarith [mul_nonneg (sub_nonneg.mpr h)
    (show 0 ≤ 16*x^2-y^2 by nlinarith [sq_nonneg y])]

theorem orthogonalCone (x y : ℝ) : harmonic (x-y) (x+y) = -4 * harmonic x y := by
  unfold harmonic
  ring

theorem contradictionOfMoments (c m err : ℝ) (small : err < 161/289*m)
    (a : 161/289*m ≤ c + err) (b : c - err ≤ -(161/289)*m) : False := by
  linarith

-- d is the rival dimension. r is the generic conditional support dimension.
theorem polynomialCount (d r l k : ℕ) (rank : d < 2*r) (hr : r ≤ d)
    (large : 2*d*l < k) : 2*(d-r)*(k+l) < d*(k+1) := by
  have h : 2*(d-r)+1 ≤ d := by omega
  have a := Nat.mul_le_mul_right k h
  have b := Nat.mul_le_mul_right l (show 2*(d-r) ≤ 2*d by omega)
  nlinarith

-- A tangent polynomial that vanishes at a direction can be divided by
-- that direction's linear factor. This scalar implication handles each row.
theorem divideRow (c u v dc : ℂ) (hc : c ≠ 0)
    (zero : c*u = 0) (deriv : dc*u + c*v = 0) : v = 0 := by
  have h := (mul_eq_zero.mp zero).resolve_left hc
  rw [h,mul_zero,zero_add] at deriv
  exact (mul_eq_zero.mp deriv).resolve_left hc

-- Inverse total weight of a +/- pair in a common output frame.
theorem inverseWeight (r x : ℝ) (hr : 0 < r) (h : x^2 ≤ 1) (s : r < 1) :
    (1-r^2)/(1-r^2*x^2) ≤ 1 ∧
    ((1-r^2)/(1-r^2*x^2) = 1 ↔ x^2 = 1) := by
  have a := mul_le_mul_of_nonneg_left h (sq_nonneg r)
  have b : 0 < 1-r^2*x^2 := by nlinarith
  rw [div_le_iff₀ b,div_eq_iff b.ne']
  constructor
  · linarith
  constructor
  · intro e
    apply mul_left_cancel₀ (show r^2 ≠ 0 by positivity)
    linarith
  · intro e
    rw [e]
    ring
theorem rankCeiling (d r l : ℕ) (hr : r ≤ d)
    (certificate : ∀ k : ℕ, 2*(d-r)*(k+l) < d*(k+1) →
      ∃ c m err : ℝ, err < 161/289*m ∧ 161/289*m ≤ c + err ∧
        c - err ≤ -(161/289)*m) : 2*r ≤ d := by
  by_contra! h
  obtain ⟨c,m,e,s,a,b⟩ := certificate (2*d*l+1) (polynomialCount d r l _ h hr (by omega))
  exact contradictionOfMoments c m e s a b

theorem pureRate : (2:ℝ)*32/(32^2+1) = 64/1025 ∧
    ((1:ℝ)/5+4/5*(64/1025)) = 1281/5125 := by norm_num

theorem atomTest (u v M : ℝ) (p : 0 < M) (a : u ≤ 1) (b : v ≤ 1)
    (both : u = 1 → v ≠ 1) (eq : M ≤ M/5 + 2*M/5*u + 2*M/5*v) : False := by
  have c : u + v < 2 := by
    by_contra! h
    exact both (by linarith) (by linarith)
  nlinarith [mul_lt_mul_of_pos_left c p]

end
end FiniteFloor
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms FiniteFloor.identify
#print axioms FiniteFloor.recover
#print axioms FiniteFloor.firstCollision
#print axioms FiniteFloor.tagBound
#print axioms FiniteFloor.errorFloor
#print axioms FiniteFloor.diagonalRatio
#print axioms FiniteFloor.tilt
#print axioms FiniteFloor.singular
#print axioms FiniteFloor.cone
#print axioms FiniteFloor.orthogonalCone
#print axioms FiniteFloor.contradictionOfMoments
#print axioms FiniteFloor.polynomialCount
#print axioms FiniteFloor.divideRow
#print axioms FiniteFloor.inverseWeight
#print axioms FiniteFloor.rankCeiling
#print axioms FiniteFloor.pureRate
#print axioms FiniteFloor.atomTest
