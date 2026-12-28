/- Agent-written, 2026-12-28. Step 25: the least link side 3 can leave between sides 1 and 2, over all its questions, is the
square root of the true pair share. Over any ordered commutative ring (so for the real numbers too), with the square roots
given as numbers whose squares are named. Core Lean only. -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace LeastLink
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
theorem sq_nn (x : R) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
theorem le_of_sq (s t : R) (hs : 0 ≤ s) (h : t * t ≤ s * s) : t ≤ s := by
  apply Classical.byContradiction; intro hn
  have h1 : s < t := by grind
  have h2 : s * s ≤ s * t := OrderedRing.mul_le_mul_of_nonneg_left (by grind) hs
  have h3 : s * t < t * t := OrderedRing.mul_lt_mul_of_pos_right h1 (by grind)
  grind
theorem cancel_pos (c x y : R) (hc : 0 < c) (h : c * x ≤ c * y) : x ≤ y := by
  apply Classical.byContradiction; intro hn
  have h1 : y < x := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h1 hc
  grind
/-- The triangle inequality for numbers with two parts, with the sizes given by their squares -/
theorem tri_ineq (α γ A G X1 X2 Y1 Y2 ρX ρY r : R) (hA : 0 ≤ A) (hA2 : A * A = α * α) (hG : 0 ≤ G)
    (hG2 : G * G = γ * γ) (hX : 0 ≤ ρX) (hX2 : ρX * ρX = X1 * X1 + X2 * X2) (hY : 0 ≤ ρY)
    (hY2 : ρY * ρY = Y1 * Y1 + Y2 * Y2) (hr : 0 ≤ r)
    (hr2 : r * r = (α * X1 + γ * Y1) * (α * X1 + γ * Y1) + (α * X2 + γ * Y2) * (α * X2 + γ * Y2)) :
    A * ρX - G * ρY ≤ r ∧ G * ρY - A * ρX ≤ r := by
  have hP : 0 ≤ ρX * ρY := OrderedRing.mul_nonneg hX hY
  have hAG : 0 ≤ A * G := OrderedRing.mul_nonneg hA hG
  have cs : (X1 * Y1 + X2 * Y2) * (X1 * Y1 + X2 * Y2) ≤ (ρX * ρY) * (ρX * ρY) := by
    have := sq_nn (X1 * Y2 - X2 * Y1)
    have e : (ρX * ρY) * (ρX * ρY) = (X1 * X1 + X2 * X2) * (Y1 * Y1 + Y2 * Y2) := by rw [← hX2, ← hY2]; grind
    grind
  have c1 := le_of_sq _ _ hP cs
  have c2 := le_of_sq _ (-(X1 * Y1 + X2 * Y2)) hP (by grind)
  have eAG : (A * G) * (A * G) = (α * γ) * (α * γ) := by
    rw [show (A * G) * (A * G) = (A * A) * (G * G) by grind, hA2, hG2]; grind
  have g1 := le_of_sq (A * G) (α * γ) hAG (by grind)
  have g2 := le_of_sq (A * G) (-(α * γ)) hAG (by grind)
  have m1 := OrderedRing.mul_nonneg (by grind : 0 ≤ A * G - α * γ) (by grind : 0 ≤ ρX * ρY - (X1 * Y1 + X2 * Y2))
  have m2 := OrderedRing.mul_nonneg (by grind : 0 ≤ A * G + α * γ) (by grind : 0 ≤ ρX * ρY + (X1 * Y1 + X2 * Y2))
  have low : (A * ρX - G * ρY) * (A * ρX - G * ρY) ≤ r * r := by
    rw [hr2]
    have e1 : (A * ρX) * (A * ρX) = α * α * (X1 * X1 + X2 * X2) := by rw [← hX2, ← hA2]; grind
    have e2 : (G * ρY) * (G * ρY) = γ * γ * (Y1 * Y1 + Y2 * Y2) := by rw [← hY2, ← hG2]; grind
    grind
  exact ⟨le_of_sq _ _ hr low, le_of_sq _ _ hr (by grind)⟩
/-- Side 3 asks along (u, v) = (u1 + i u2, v1 + i v2). The link left between sides 1 and 2 for the reply along (u, v) is
L1; for the other reply, along (-conj v, conj u), it is the conjugate of L2 (reply_links) -/
def L1re (l0 l1 m u1 u2 v1 v2 : R) : R := l0 * (u1 * u1 - u2 * u2) + m * (u1 * v1 - u2 * v2) + l1 * (v1 * v1 - v2 * v2)
def L1im (l0 l1 m u1 u2 v1 v2 : R) : R := l0 * (2 * u1 * u2) + m * (u1 * v2 + u2 * v1) + l1 * (2 * v1 * v2)
def L2re (l0 l1 m u1 u2 v1 v2 : R) : R := l0 * (v1 * v1 - v2 * v2) - m * (u1 * v1 - u2 * v2) + l1 * (u1 * u1 - u2 * u2)
def L2im (l0 l1 m u1 u2 v1 v2 : R) : R := l0 * (2 * v1 * v2) - m * (u1 * v2 + u2 * v1) + l1 * (2 * u1 * u2)
def Nz (u1 u2 v1 v2 : R) : R := u1 * u1 + u2 * u2 + v1 * v1 + v2 * v2
/-- **Grounded in the counts** (reply_links): with the eight amounts f_abc of three sides (Three.lean), l0, l1, m as there,
the reply table of side 3 along (u, v) is u f_ab0 + v f_ab1, and its link (ad - bc) is L1; along (-conj v, conj u) it is
the conjugate of L2 -/
theorem reply_links (f000 f001 f010 f011 f100 f101 f110 f111 u1 u2 v1 v2 : R) :
    let l0 := f000 * f110 - f010 * f100
    let l1 := f001 * f111 - f011 * f101
    let m := f000 * f111 + f001 * f110 - f010 * f101 - f011 * f100
    -- the reply table along (u, v), real and imaginary parts
    let g := fun (x y : R) => (u1 * x + v1 * y, u2 * x + v2 * y)
    let h := fun (x y : R) => (-v1 * x + u1 * y, v2 * x - u2 * y)
    ((g f000 f001).1 * (g f110 f111).1 - (g f000 f001).2 * (g f110 f111).2
        - ((g f010 f011).1 * (g f100 f101).1 - (g f010 f011).2 * (g f100 f101).2) = L1re l0 l1 m u1 u2 v1 v2 ∧
     (g f000 f001).1 * (g f110 f111).2 + (g f000 f001).2 * (g f110 f111).1
        - ((g f010 f011).1 * (g f100 f101).2 + (g f010 f011).2 * (g f100 f101).1) = L1im l0 l1 m u1 u2 v1 v2) ∧
    ((h f000 f001).1 * (h f110 f111).1 - (h f000 f001).2 * (h f110 f111).2
        - ((h f010 f011).1 * (h f100 f101).1 - (h f010 f011).2 * (h f100 f101).2) = L2re l0 l1 m u1 u2 v1 v2 ∧
     (h f000 f001).1 * (h f110 f111).2 + (h f000 f001).2 * (h f110 f111).1
        - ((h f010 f011).1 * (h f100 f101).2 + (h f010 f011).2 * (h f100 f101).1) = - L2im l0 l1 m u1 u2 v1 v2) := by
  simp only [L1re, L1im, L2re, L2im]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> grind
/-! The hidden pair. With d = l0 - l1 and B = [[d, m], [m, -d]], a = zᵀz and b = zᵀBz; h = z*Bz, h2 = z*(BR)z, w from z*Rz. -/
def ar (u1 u2 v1 v2 : R) : R := u1 * u1 - u2 * u2 + v1 * v1 - v2 * v2
def ai (u1 u2 v1 v2 : R) : R := 2 * (u1 * u2 + v1 * v2)
def br (d m u1 u2 v1 v2 : R) : R := d * (u1 * u1 - u2 * u2 - v1 * v1 + v2 * v2) + 2 * m * (u1 * v1 - u2 * v2)
def bi (d m u1 u2 v1 v2 : R) : R := 2 * d * (u1 * u2 - v1 * v2) + 2 * m * (u1 * v2 + u2 * v1)
def hh (d m u1 u2 v1 v2 : R) : R := d * (u1 * u1 + u2 * u2 - v1 * v1 - v2 * v2) + 2 * m * (u1 * v1 + u2 * v2)
def h2 (d m u1 u2 v1 v2 : R) : R := m * (u1 * u1 + u2 * u2 - v1 * v1 - v2 * v2) - 2 * d * (u1 * v1 + u2 * v2)
def ww (u1 u2 v1 v2 : R) : R := 2 * (u1 * v2 - u2 * v1)
theorem Nz_nonneg (u1 u2 v1 v2 : R) : 0 ≤ Nz u1 u2 v1 v2 := by
  have := sq_nn u1; have := sq_nn u2; have := sq_nn v1; have := sq_nn v2; simp only [Nz]; grind
/-- **The sphere, again** (sphere_id): D N N = h h + h2 h2 + D w w, D = d d + m m. Step 25's sphere, for side 3's question -/
theorem sphere_id (d m u1 u2 v1 v2 : R) : (d * d + m * m) * (Nz u1 u2 v1 v2 * Nz u1 u2 v1 v2) =
    hh d m u1 u2 v1 v2 * hh d m u1 u2 v1 v2 + h2 d m u1 u2 v1 v2 * h2 d m u1 u2 v1 v2 + (d * d + m * m) * (ww u1 u2 v1 v2 * ww u1 u2 v1 v2) := by
  simp only [Nz, hh, h2, ww]; grind
theorem X_id (β d m u1 u2 v1 v2 : R) :
    (β * ar u1 u2 v1 v2 + br d m u1 u2 v1 v2) * (β * ar u1 u2 v1 v2 + br d m u1 u2 v1 v2) + (β * ai u1 u2 v1 v2 + bi d m u1 u2 v1 v2) * (β * ai u1 u2 v1 v2 + bi d m u1 u2 v1 v2)
      - (β * Nz u1 u2 v1 v2 + hh d m u1 u2 v1 v2) * (β * Nz u1 u2 v1 v2 + hh d m u1 u2 v1 v2)
    = (β * β - (d * d + m * m)) * (ar u1 u2 v1 v2 * ar u1 u2 v1 v2 + ai u1 u2 v1 v2 * ai u1 u2 v1 v2 - Nz u1 u2 v1 v2 * Nz u1 u2 v1 v2) := by
  simp only [ar, ai, br, bi, Nz, hh]; grind
theorem Y_id (β d m u1 u2 v1 v2 : R) :
    (β * ar u1 u2 v1 v2 - br d m u1 u2 v1 v2) * (β * ar u1 u2 v1 v2 - br d m u1 u2 v1 v2) + (β * ai u1 u2 v1 v2 - bi d m u1 u2 v1 v2) * (β * ai u1 u2 v1 v2 - bi d m u1 u2 v1 v2)
      - (β * Nz u1 u2 v1 v2 - hh d m u1 u2 v1 v2) * (β * Nz u1 u2 v1 v2 - hh d m u1 u2 v1 v2)
    = (β * β - (d * d + m * m)) * (ar u1 u2 v1 v2 * ar u1 u2 v1 v2 + ai u1 u2 v1 v2 * ai u1 u2 v1 v2 - Nz u1 u2 v1 v2 * Nz u1 u2 v1 v2) := by
  simp only [ar, ai, br, bi, Nz, hh]; grind
/-- 4 β L1 = α X + γ Y and 4 β L2 = γ X + α Y, with X = β a + b, Y = β a - b, α = p + β, γ = p - β (mix_id) -/
theorem mix_id (l0 l1 m β u1 u2 v1 v2 : R) :
    4 * β * L1re l0 l1 m u1 u2 v1 v2 = (l0 + l1 + β) * (β * ar u1 u2 v1 v2 + br (l0 - l1) m u1 u2 v1 v2) + (l0 + l1 - β) * (β * ar u1 u2 v1 v2 - br (l0 - l1) m u1 u2 v1 v2) ∧
    4 * β * L1im l0 l1 m u1 u2 v1 v2 = (l0 + l1 + β) * (β * ai u1 u2 v1 v2 + bi (l0 - l1) m u1 u2 v1 v2) + (l0 + l1 - β) * (β * ai u1 u2 v1 v2 - bi (l0 - l1) m u1 u2 v1 v2) ∧
    4 * β * L2re l0 l1 m u1 u2 v1 v2 = (l0 + l1 - β) * (β * ar u1 u2 v1 v2 + br (l0 - l1) m u1 u2 v1 v2) + (l0 + l1 + β) * (β * ar u1 u2 v1 v2 - br (l0 - l1) m u1 u2 v1 v2) ∧
    4 * β * L2im l0 l1 m u1 u2 v1 v2 = (l0 + l1 - β) * (β * ai u1 u2 v1 v2 + bi (l0 - l1) m u1 u2 v1 v2) + (l0 + l1 + β) * (β * ai u1 u2 v1 v2 - bi (l0 - l1) m u1 u2 v1 v2) := by
  simp only [L1re, L1im, L2re, L2im, ar, ai, br, bi]; refine ⟨?_, ?_, ?_, ?_⟩ <;> grind
theorem sq_scale (β r : R) : (4 * β * r) * (4 * β * r) = 16 * (β * β) * (r * r) := by grind
theorem sq_of_eq (x y : R) (h : x = y) : x * x = y * y := by rw [h]
/-- The chain, for given sizes A = |p + β| and G = |p - β| -/
theorem chain (l0 l1 m u1 u2 v1 v2 β r1 r2 A G : R) (hβ : 0 < β) (hβ2 : β * β = (l0 - l1) * (l0 - l1) + m * m)
    (hr1 : 0 ≤ r1) (hr1' : r1 * r1 = L1re l0 l1 m u1 u2 v1 v2 * L1re l0 l1 m u1 u2 v1 v2 + L1im l0 l1 m u1 u2 v1 v2 * L1im l0 l1 m u1 u2 v1 v2)
    (hr2 : 0 ≤ r2) (hr2' : r2 * r2 = L2re l0 l1 m u1 u2 v1 v2 * L2re l0 l1 m u1 u2 v1 v2 + L2im l0 l1 m u1 u2 v1 v2 * L2im l0 l1 m u1 u2 v1 v2)
    (hA : 0 ≤ A) (hA2 : A * A = (l0 + l1 + β) * (l0 + l1 + β)) (hG : 0 ≤ G) (hG2 : G * G = (l0 + l1 - β) * (l0 + l1 - β)) :
    (A - G) * Nz u1 u2 v1 v2 ≤ 2 * (r1 + r2) ∧ (G - A) * Nz u1 u2 v1 v2 ≤ 2 * (r1 + r2) := by
  have nN := Nz_nonneg u1 u2 v1 v2
  have sph : (β * Nz u1 u2 v1 v2) * (β * Nz u1 u2 v1 v2) = hh (l0 - l1) m u1 u2 v1 v2 * hh (l0 - l1) m u1 u2 v1 v2
      + h2 (l0 - l1) m u1 u2 v1 v2 * h2 (l0 - l1) m u1 u2 v1 v2 + (β * β) * (ww u1 u2 v1 v2 * ww u1 u2 v1 v2) := by
    have e := sphere_id (l0 - l1) m u1 u2 v1 v2
    rw [show (β * Nz u1 u2 v1 v2) * (β * Nz u1 u2 v1 v2) = (β * β) * (Nz u1 u2 v1 v2 * Nz u1 u2 v1 v2) by grind, hβ2]
    exact e
  have hβN : 0 ≤ β * Nz u1 u2 v1 v2 := OrderedRing.mul_nonneg (by grind) nN
  have hle : hh (l0 - l1) m u1 u2 v1 v2 * hh (l0 - l1) m u1 u2 v1 v2 ≤ (β * Nz u1 u2 v1 v2) * (β * Nz u1 u2 v1 v2) := by
    have := sq_nn (h2 (l0 - l1) m u1 u2 v1 v2); have := OrderedRing.mul_nonneg (sq_nn β) (sq_nn (ww u1 u2 v1 v2)); grind
  have hp1 : 0 ≤ β * Nz u1 u2 v1 v2 + hh (l0 - l1) m u1 u2 v1 v2 := by
    have := le_of_sq (β * Nz u1 u2 v1 v2) (-(hh (l0 - l1) m u1 u2 v1 v2)) hβN (by grind); grind
  have hp2 : 0 ≤ β * Nz u1 u2 v1 v2 - hh (l0 - l1) m u1 u2 v1 v2 := by
    have := le_of_sq (β * Nz u1 u2 v1 v2) (hh (l0 - l1) m u1 u2 v1 v2) hβN hle; grind
  have hX := X_id β (l0 - l1) m u1 u2 v1 v2
  have hY := Y_id β (l0 - l1) m u1 u2 v1 v2
  rw [← hβ2, show β * β - β * β = (0 : R) by grind, show ∀ x : R, (0 : R) * x = 0 from fun x => by grind] at hX hY
  have ⟨e1, e2, e3, e4⟩ := mix_id l0 l1 m β u1 u2 v1 v2
  have k1 : (4 * β * r1) * (4 * β * r1) = (4 * β * L1re l0 l1 m u1 u2 v1 v2) * (4 * β * L1re l0 l1 m u1 u2 v1 v2)
      + (4 * β * L1im l0 l1 m u1 u2 v1 v2) * (4 * β * L1im l0 l1 m u1 u2 v1 v2) := by
    rw [sq_scale, hr1']; grind
  have k2 : (4 * β * r2) * (4 * β * r2) = (4 * β * L2re l0 l1 m u1 u2 v1 v2) * (4 * β * L2re l0 l1 m u1 u2 v1 v2)
      + (4 * β * L2im l0 l1 m u1 u2 v1 v2) * (4 * β * L2im l0 l1 m u1 u2 v1 v2) := by
    rw [sq_scale, hr2']; grind
  rw [e1, e2] at k1; rw [e3, e4] at k2
  have q1 : 0 ≤ 4 * β * r1 := OrderedRing.mul_nonneg (by grind) hr1
  have q2 : 0 ≤ 4 * β * r2 := OrderedRing.mul_nonneg (by grind) hr2
  have t1 := tri_ineq _ _ A G _ _ _ _ _ _ _ hA hA2 hG hG2 hp1 (by grind) hp2 (by grind) q1 k1
  have t2 := tri_ineq _ _ G A _ _ _ _ _ _ _ hG hG2 hA hA2 hp1 (by grind) hp2 (by grind) q2 k2
  have c1 : (2 * β) * ((A - G) * Nz u1 u2 v1 v2) ≤ (2 * β) * (2 * (r1 + r2)) := by grind
  have c2 : (2 * β) * ((G - A) * Nz u1 u2 v1 v2) ≤ (2 * β) * (2 * (r1 + r2)) := by grind
  exact ⟨cancel_pos _ _ _ (by grind) c1, cancel_pos _ _ _ (by grind) c2⟩
/-- **No question of side 3 leaves less** (least_bound). β is the size of l0 - l1 + i m, so β β = p p + T (Three.lean,
after_third_question). For every s with 0 ≤ s ≤ β and s ≤ |p|, every question (u, v) leaves links of sizes r1, r2 with
s N ≤ r1 + r2. So the total link left is at least min(|p|, β) per unit of question -/
theorem least_bound (l0 l1 m u1 u2 v1 v2 β r1 r2 s : R) (hβ : 0 ≤ β) (hβ2 : β * β = (l0 - l1) * (l0 - l1) + m * m)
    (hr1 : 0 ≤ r1) (hr1' : r1 * r1 = L1re l0 l1 m u1 u2 v1 v2 * L1re l0 l1 m u1 u2 v1 v2 + L1im l0 l1 m u1 u2 v1 v2 * L1im l0 l1 m u1 u2 v1 v2)
    (hr2 : 0 ≤ r2) (hr2' : r2 * r2 = L2re l0 l1 m u1 u2 v1 v2 * L2re l0 l1 m u1 u2 v1 v2 + L2im l0 l1 m u1 u2 v1 v2 * L2im l0 l1 m u1 u2 v1 v2)
    (hs : 0 ≤ s) (hsβ : s ≤ β) (hsp : s ≤ l0 + l1 ∨ s ≤ -(l0 + l1)) :
    s * Nz u1 u2 v1 v2 ≤ r1 + r2 := by
  have nN := Nz_nonneg u1 u2 v1 v2
  by_cases hb0 : β = 0
  · have : s = 0 := by grind
    subst this; grind
  have hβp : 0 < β := by grind
  have finish : ∀ A G : R, 0 ≤ A → A * A = (l0 + l1 + β) * (l0 + l1 + β) → 0 ≤ G →
      G * G = (l0 + l1 - β) * (l0 + l1 - β) → (2 * s ≤ A - G ∨ 2 * s ≤ G - A) → s * Nz u1 u2 v1 v2 ≤ r1 + r2 := by
    intro A G hA hA2 hG hG2 hc
    have ⟨c1, c2⟩ := chain l0 l1 m u1 u2 v1 v2 β r1 r2 A G hβp hβ2 hr1 hr1' hr2 hr2' hA hA2 hG hG2
    rcases hc with h | h
    · have := OrderedRing.mul_nonneg (by grind : 0 ≤ A - G - 2 * s) nN; grind
    · have := OrderedRing.mul_nonneg (by grind : 0 ≤ G - A - 2 * s) nN; grind
  by_cases ha : 0 ≤ l0 + l1 + β <;> by_cases hg : 0 ≤ l0 + l1 - β
  · exact finish _ _ ha rfl hg rfl (Or.inl (by grind))
  · exact finish _ (-(l0 + l1 - β)) ha rfl (by grind) (by grind) (by rcases hsp with h | h <;> grind)
  · exfalso; grind
  · exact finish (-(l0 + l1 + β)) (-(l0 + l1 - β)) (by grind) (by grind) (by grind) (by grind) (Or.inr (by grind))
/-- **Without the third axis** (least_real): a real question (u2 = v2 = 0) leaves at least |p| N; the two links add up
to p N -/
theorem least_real (l0 l1 m u1 v1 r1 r2 s : R)
    (hr1 : 0 ≤ r1) (hr1' : r1 * r1 = L1re l0 l1 m u1 0 v1 0 * L1re l0 l1 m u1 0 v1 0 + L1im l0 l1 m u1 0 v1 0 * L1im l0 l1 m u1 0 v1 0)
    (hr2 : 0 ≤ r2) (hr2' : r2 * r2 = L2re l0 l1 m u1 0 v1 0 * L2re l0 l1 m u1 0 v1 0 + L2im l0 l1 m u1 0 v1 0 * L2im l0 l1 m u1 0 v1 0)
    (hsp : s ≤ l0 + l1 ∨ s ≤ -(l0 + l1)) : s * Nz u1 0 v1 0 ≤ r1 + r2 := by
  have nN := Nz_nonneg u1 0 v1 0
  have im1 : L1im l0 l1 m u1 0 v1 0 = 0 := by simp only [L1im]; grind
  have im2 : L2im l0 l1 m u1 0 v1 0 = 0 := by simp only [L2im]; grind
  have sum : L1re l0 l1 m u1 0 v1 0 + L2re l0 l1 m u1 0 v1 0 = (l0 + l1) * Nz u1 0 v1 0 := by simp only [L1re, L2re, Nz]; grind
  rw [im1] at hr1'; rw [im2] at hr2'
  have a1 := le_of_sq r1 (L1re l0 l1 m u1 0 v1 0) hr1 (by grind)
  have a2 := le_of_sq r1 (-(L1re l0 l1 m u1 0 v1 0)) hr1 (by grind)
  have b1 := le_of_sq r2 (L2re l0 l1 m u1 0 v1 0) hr2 (by grind)
  have b2 := le_of_sq r2 (-(L2re l0 l1 m u1 0 v1 0)) hr2 (by grind)
  rcases hsp with h | h
  · have := OrderedRing.mul_nonneg (by grind : 0 ≤ l0 + l1 - s) nN; grind
  · have := OrderedRing.mul_nonneg (by grind : 0 ≤ -(l0 + l1) - s) nN; grind
/-- An axis of B: a real e with B e = β e and e e > 0 (eigen_exists) -/
theorem eigen_exists (d m β : R) (hβ2 : β * β = d * d + m * m) :
    ∃ e1 e2 : R, d * e1 + m * e2 = β * e1 ∧ m * e1 - d * e2 = β * e2 ∧ 0 < e1 * e1 + e2 * e2 := by
  by_cases h : m = 0 ∧ β = d
  · obtain ⟨hm, hb⟩ := h; subst hm; subst hb
    refine ⟨1, 0, by grind, by grind, ?_⟩; have := OrderedRing.zero_lt_one (R := R); grind
  · refine ⟨m, β - d, by grind, by grind, ?_⟩
    by_cases hm : m = 0
    · have hbd : β - d ≠ 0 := by grind
      have := OrderedRing.sq_pos hbd; have := sq_nn m; grind
    · have := OrderedRing.sq_pos hm; have := sq_nn (β - d); grind
/-- **A real question leaves exactly |p| N** (reach_real): along e + Re, with K = e e, both links are p K and N = 2 K -/
theorem reach_real (l0 l1 m β e1 e2 : R) (h1 : (l0 - l1) * e1 + m * e2 = β * e1) (h2 : m * e1 - (l0 - l1) * e2 = β * e2) :
    L1re l0 l1 m (e1 - e2) 0 (e2 + e1) 0 = (l0 + l1) * (e1 * e1 + e2 * e2) ∧ L1im l0 l1 m (e1 - e2) 0 (e2 + e1) 0 = 0 ∧
    L2re l0 l1 m (e1 - e2) 0 (e2 + e1) 0 = (l0 + l1) * (e1 * e1 + e2 * e2) ∧ L2im l0 l1 m (e1 - e2) 0 (e2 + e1) 0 = 0 ∧
    Nz (e1 - e2) 0 (e2 + e1) 0 = 2 * (e1 * e1 + e2 * e2) := by
  have key : m * (e1 * e1 - e2 * e2) = 2 * (l0 - l1) * e1 * e2 := by
    have := congrArg (· * e2) h1; have := congrArg (· * e1) h2; grind
  simp only [L1re, L1im, L2re, L2im, Nz]; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- **A question on the third axis leaves exactly β N** (reach_third): along e + i Re, the links are β K and - β K -/
theorem reach_third (l0 l1 m β e1 e2 : R) (h1 : (l0 - l1) * e1 + m * e2 = β * e1) (h2 : m * e1 - (l0 - l1) * e2 = β * e2) :
    L1re l0 l1 m e1 (-e2) e2 e1 = β * (e1 * e1 + e2 * e2) ∧ L1im l0 l1 m e1 (-e2) e2 e1 = 0 ∧
    L2re l0 l1 m e1 (-e2) e2 e1 = -(β * (e1 * e1 + e2 * e2)) ∧ L2im l0 l1 m e1 (-e2) e2 e1 = 0 ∧
    Nz e1 (-e2) e2 e1 = 2 * (e1 * e1 + e2 * e2) := by
  have key : m * (e1 * e1 - e2 * e2) = 2 * (l0 - l1) * e1 * e2 := by
    have := congrArg (· * e2) h1; have := congrArg (· * e1) h2; grind
  have kb : (l0 - l1) * (e1 * e1 - e2 * e2) + 2 * m * e1 * e2 = β * (e1 * e1 + e2 * e2) := by
    have := congrArg (· * e1) h1; have := congrArg (· * e2) h2; grind
  simp only [L1re, L1im, L2re, L2im, Nz]; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> grind
end LeastLink
#print axioms LeastLink.tri_ineq
#print axioms LeastLink.reply_links
#print axioms LeastLink.chain
#print axioms LeastLink.least_bound
#print axioms LeastLink.least_real
#print axioms LeastLink.eigen_exists
#print axioms LeastLink.reach_real
#print axioms LeastLink.reach_third
