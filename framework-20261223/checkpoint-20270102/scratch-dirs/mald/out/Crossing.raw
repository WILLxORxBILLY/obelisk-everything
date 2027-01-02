import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic
/-! # Areas of crossing cuts: the triangle law

Agent-written, Dec 26, 2026. Lean 4.15.0 with Mathlib.

`K₂, K₃, K₄` are the three area readings of the three crossing cuts {1,2}, {1,3}, {1,4}. Their squares are
fixed numbers and they add to zero. Everything else follows. -/
namespace Crossing
section law
variable {F R : Type*} [Field F] [Ring R] [Algebra F R]

/-- **The law of cosines for areas.** -/
theorem cosine_law (K₂ K₃ K₄ : R) (a b c : F) (hs : K₂ + K₃ + K₄ = 0)
    (h2 : K₂ * K₂ = a • 1) (h3 : K₃ * K₃ = b • 1) (h4 : K₄ * K₄ = c • 1) :
    K₂ * K₄ + K₄ * K₂ = (b - a - c) • (1 : R) := by
  have e : K₃ = -(K₂ + K₄) := by
    have : K₃ = (K₂ + K₃ + K₄) - (K₂ + K₄) := by abel
    rw [this, hs, zero_sub]
  have h : K₂ * K₂ + (K₂ * K₄ + K₄ * K₂) + K₄ * K₄ = b • (1 : R) := by
    rw [← h3, e]; noncomm_ring
  rw [h2, h4] at h
  have : K₂ * K₄ + K₄ * K₂ = b • (1 : R) - a • 1 - c • 1 := by rw [← h]; abel
  rw [this, sub_smul, sub_smul]

/-- **Two areas are exactly "other" when the triangle has a right angle.** -/
theorem right_angle [Nontrivial R] (K₂ K₃ K₄ : R) (a b c : F) (hs : K₂ + K₃ + K₄ = 0)
    (h2 : K₂ * K₂ = a • 1) (h3 : K₃ * K₃ = b • 1) (h4 : K₄ * K₄ = c • 1) :
    K₂ * K₄ = -(K₄ * K₂) ↔ b = a + c := by
  have h := cosine_law K₂ K₃ K₄ a b c hs h2 h3 h4
  constructor
  · intro e
    rw [e, neg_add_cancel] at h
    have : b - a - c = 0 := by
      by_contra hne
      have := congrArg (fun x => (b - a - c)⁻¹ • x) h
      simp [smul_smul, inv_mul_cancel₀ hne] at this
    linear_combination this
  · intro e
    have : b - a - c = 0 := by rw [e]; ring
    rw [this, zero_smul] at h
    exact eq_neg_of_add_eq_zero_left h

/-- **How far from silent: the area of the triangle.** With `a, b, c` the squares of the sides, the right
side is minus 16 times the square of that triangle's area. With sides `n/2`, as here, it is minus the square
of the area of the triangle with sides `n` (`heron`). -/
theorem commutator_square (K₂ K₃ K₄ : R) (a b c : F) (hs : K₂ + K₃ + K₄ = 0)
    (h2 : K₂ * K₂ = a • 1) (h3 : K₃ * K₃ = b • 1) (h4 : K₄ * K₄ = c • 1) :
    (K₂ * K₄ - K₄ * K₂) * (K₂ * K₄ - K₄ * K₂) = ((b - a - c) ^ 2 - 4 * a * c) • (1 : R) := by
  have h := cosine_law K₂ K₃ K₄ a b c hs h2 h3 h4
  have e : K₂ * K₄ - K₄ * K₂ = (b - a - c) • (1 : R) - (2 : F) • (K₄ * K₂) := by
    rw [← h, two_smul]; abel
  have e' : K₂ * K₄ - K₄ * K₂ = (2 : F) • (K₂ * K₄) - (b - a - c) • (1 : R) := by
    rw [← h, two_smul]; abel
  have p : (K₄ * K₂) * (K₂ * K₄) = (a * c) • (1 : R) := by
    calc (K₄ * K₂) * (K₂ * K₄) = K₄ * (K₂ * K₂) * K₄ := by noncomm_ring
      _ = (a * c) • (1 : R) := by rw [h2, mul_smul_comm, mul_one, smul_mul_assoc, h4, smul_smul]
  calc (K₂ * K₄ - K₄ * K₂) * (K₂ * K₄ - K₄ * K₂)
      = ((b - a - c) • (1 : R) - (2 : F) • (K₄ * K₂)) * ((2 : F) • (K₂ * K₄) - (b - a - c) • (1 : R)) := by
        rw [← e, ← e']
    _ = (2 * (b - a - c)) • (K₂ * K₄ + K₄ * K₂) - ((b - a - c) ^ 2) • (1 : R)
          - (4 : F) • ((K₄ * K₂) * (K₂ * K₄)) := by
        simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_add]
        module
    _ = _ := by rw [h, p, smul_smul, smul_smul, ← sub_smul, ← sub_smul]; congr 1; ring
end law

/-- Heron, with sides `x, y, z` and half-perimeter `s`: `K₂² = x²/4`, `K₃² = y²/4`, `K₄² = z²/4` give
minus the square of the area. -/
theorem heron (x y z : ℝ) : (y ^ 2 / 4 - x ^ 2 / 4 - z ^ 2 / 4) ^ 2 - 4 * (x ^ 2 / 4) * (z ^ 2 / 4)
    = -(((x + y + z) / 2) * ((x + y + z) / 2 - x) * ((x + y + z) / 2 - y) * ((x + y + z) / 2 - z)) := by
  ring

section spin
variable {R : Type*} [Ring R] [Algebra ℂ R]
open Complex

/-- **Why the squares are fixed numbers.** `s` are the three words of one cell, `J` the three spin
operators of a vertex, silent with `s`, with `J² = c`. Then `(s·J + 1/2)² = c + 1/4`. For a vertex with
`n` levels `c = (n²-1)/4`, so the square is `n²/4`. -/
theorem reading_square (sx sy sz Jx Jy Jz : R) (c : ℂ)
    (xx : sx * sx = 1) (yy : sy * sy = 1) (zz : sz * sz = 1)
    (xy : sx * sy = I • sz) (yx : sy * sx = -(I • sz)) (yz : sy * sz = I • sx) (zy : sz * sy = -(I • sx))
    (zx : sz * sx = I • sy) (xz : sx * sz = -(I • sy))
    (Jxy : Jx * Jy - Jy * Jx = I • Jz) (Jyz : Jy * Jz - Jz * Jy = I • Jx) (Jzx : Jz * Jx - Jx * Jz = I • Jy)
    (cas : Jx * Jx + Jy * Jy + Jz * Jz = c • 1)
    (hc : ∀ s ∈ [sx, sy, sz], ∀ J ∈ [Jx, Jy, Jz], J * s = s * J) :
    (sx * Jx + sy * Jy + sz * Jz + (1 / 2 : ℂ) • 1) * (sx * Jx + sy * Jy + sz * Jz + (1 / 2 : ℂ) • 1)
      = (c + 1 / 4) • (1 : R) := by
  have m : ∀ s ∈ [sx, sy, sz], ∀ J ∈ [Jx, Jy, Jz], ∀ s' J' : R,
      (s' * J) * (s * J') = (s' * s) * (J * J') := by
    intro s hs J hJ s' J'
    calc (s' * J) * (s * J') = s' * (J * s) * J' := by noncomm_ring
      _ = _ := by rw [hc s hs J hJ]; noncomm_ring
  have sq : (sx * Jx + sy * Jy + sz * Jz) * (sx * Jx + sy * Jy + sz * Jz)
      = c • (1 : R) - (sx * Jx + sy * Jy + sz * Jz) := by
    have q : (sx * Jx + sy * Jy + sz * Jz) * (sx * Jx + sy * Jy + sz * Jz)
        = (Jx * Jx + Jy * Jy + Jz * Jz) + I • (sz * (Jx * Jy - Jy * Jx)) + I • (sx * (Jy * Jz - Jz * Jy))
          + I • (sy * (Jz * Jx - Jx * Jz)) := by
      simp only [mul_add, add_mul]
      rw [m sx (by simp) Jx (by simp) sx Jx, m sy (by simp) Jx (by simp) sx Jy,
        m sz (by simp) Jx (by simp) sx Jz, m sx (by simp) Jy (by simp) sy Jx,
        m sy (by simp) Jy (by simp) sy Jy, m sz (by simp) Jy (by simp) sy Jz,
        m sx (by simp) Jz (by simp) sz Jx, m sy (by simp) Jz (by simp) sz Jy,
        m sz (by simp) Jz (by simp) sz Jz, xx, yy, zz, xy, yx, yz, zy, zx, xz]
      simp only [one_mul, smul_mul_assoc, neg_mul, mul_sub, smul_sub]
      abel
    rw [q, cas, Jxy, Jyz, Jzx]
    simp only [mul_smul_comm, smul_smul, I_mul_I, neg_smul, one_smul]
    abel
  generalize sx * Jx + sy * Jy + sz * Jz = D at sq ⊢
  calc (D + (1 / 2 : ℂ) • 1) * (D + (1 / 2 : ℂ) • 1) = D * D + D + (1 / 4 : ℂ) • (1 : R) := by
        simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
        module
    _ = _ := by rw [sq]; module

/-- **Why the readings add to zero.** `T` is the spin of the other three vertices together. In the code the
total spin is zero, so `T` acts as minus the spin of the one cell. Then the three readings, each with its
1/2, add to zero on every state `ψ` of the code. -/
theorem readings_add {M : Type*} [AddCommGroup M] [Module R M] (ψ : M) (sx sy sz Tx Ty Tz : R)
    (xx : sx * sx = 1) (yy : sy * sy = 1) (zz : sz * sz = 1)
    (hx : ((1 / 2 : ℂ) • sx + Tx) • ψ = 0) (hy : ((1 / 2 : ℂ) • sy + Ty) • ψ = 0)
    (hz : ((1 / 2 : ℂ) • sz + Tz) • ψ = 0) :
    (sx * Tx + sy * Ty + sz * Tz + (3 / 2 : ℂ) • 1) • ψ = 0 := by
  have e : sx * Tx + sy * Ty + sz * Tz + (3 / 2 : ℂ) • (1 : R)
      = sx * ((1 / 2 : ℂ) • sx + Tx) + sy * ((1 / 2 : ℂ) • sy + Ty) + sz * ((1 / 2 : ℂ) • sz + Tz) := by
    simp only [mul_add, mul_smul_comm, xx, yy, zz]
    module
  rw [e, add_smul, add_smul, mul_smul, mul_smul, mul_smul, hx, hy, hz]
  simp

/-- **Two areas that are "other" act as a pair of "other" words.** A turn by one takes the second to `i`
times their product. -/
theorem area_turns_area (P Q : R) (hP : P * P = 1) (h : P * Q = -(Q * P)) :
    (1 - I • P) * Q * (1 + I • P) = (2 : ℂ) • (I • (Q * P)) := by
  have e : P * Q * P = -Q := by rw [h, neg_mul, mul_assoc, hP, mul_one]
  have x : (1 - I • P) * Q * (1 + I • P) = Q + I • (Q * P) - I • (P * Q) + P * Q * P := by
    simp only [sub_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul,
      I_mul_I, neg_smul, one_smul]
    abel
  rw [x, e, h]
  module
end spin

/-- **Cuts that do not cross have silent areas.** `V` writes the code into the cells. If one reading is
done by `a`, the other by `b`, and `a, b` live on separate cells (so they commute), then the readings
themselves are silent. Two nested cuts are of this kind: read the inner one inside, the outer one outside. -/
theorem apart_silent {F C H : Type*} [Field F] [AddCommGroup C] [Module F C] [AddCommGroup H] [Module F H]
    (V : C →ₗ[F] H) (hV : Function.Injective V) (l m : C →ₗ[F] C) (a b : H →ₗ[F] H)
    (hl : a ∘ₗ V = V ∘ₗ l) (hm : b ∘ₗ V = V ∘ₗ m) (hab : a ∘ₗ b = b ∘ₗ a) : l ∘ₗ m = m ∘ₗ l := by
  ext x
  apply hV
  have h1 : ∀ y, a (V y) = V (l y) := fun y => LinearMap.congr_fun hl y
  have h2 : ∀ y, b (V y) = V (m y) := fun y => LinearMap.congr_fun hm y
  have h3 : ∀ y, a (b y) = b (a y) := fun y => LinearMap.congr_fun hab y
  simp only [LinearMap.comp_apply]
  rw [← h1, ← h2, h3, h1, h2]
end Crossing
#print axioms Crossing.cosine_law
#print axioms Crossing.right_angle
#print axioms Crossing.commutator_square
#print axioms Crossing.heron
#print axioms Crossing.reading_square
#print axioms Crossing.readings_add
#print axioms Crossing.area_turns_area
#print axioms Crossing.apart_silent
