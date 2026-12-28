import Frame
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

namespace Forcing.Reconstruction
noncomputable section

def n (v : V) := dot v v
def rx (v : V) := dot v (X v)
def ry (v : V) := dot v (Y v)
def rz (v : V) := dot v (Z v)

theorem sphere (v : V) : rx v ^ 2 + ry v ^ 2 + rz v ^ 2 = n v ^ 2 := by
  simp only [n, rx, ry, rz, X, Y, Z, dot]
  ring

private def stretch (s : ℝ) (v : V) : V := ⟨s*v.a, s*v.b, s*v.c, s*v.d⟩

private theorem stretch_values (s : ℝ) (v : V) :
    n (stretch s v) = s^2 * n v ∧ rx (stretch s v) = s^2 * rx v ∧
    ry (stretch s v) = s^2 * ry v ∧ rz (stretch s v) = s^2 * rz v := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [stretch, n, rx, ry, rz, X, Y, Z, dot] <;> ring

/-- A unit representative of each point on the sphere, including the south pole. -/
theorem sphere_onto (x y z : ℝ) (h : x^2 + y^2 + z^2 = 1) :
    ∃ v : V, n v = 1 ∧ rx v = x ∧ ry v = y ∧ rz v = z := by
  by_cases hz : z = -1
  · subst z
    have hx : x = 0 := by nlinarith [sq_nonneg y]
    have hy : y = 0 := by nlinarith [sq_nonneg x]
    exact ⟨e₂, by norm_num [e₂, n, rx, ry, rz, X, Y, Z, dot, hx, hy]⟩
  let u : V := ⟨1+z, x, 0, y⟩
  have len : n u = 2*(1+z) := by simp only [n, dot, u]; linarith
  have pos : 0 < n u := by
    have zl : -1 ≤ z := by nlinarith [sq_nonneg x, sq_nonneg y]
    linarith [lt_of_le_of_ne zl (Ne.symm hz)]
  have hx : rx u = n u*x := by rw [len]; simp only [rx, dot, X, u]; ring
  have hy : ry u = n u*y := by rw [len]; simp only [ry, dot, Y, u]; ring
  have hz' : rz u = n u*z := by rw [len]; simp only [rz, dot, Z, u]; linarith
  let s := (Real.sqrt (n u))⁻¹
  have es : s^2 * n u = 1 := by
    unfold s
    rw [inv_pow, Real.sq_sqrt pos.le, inv_mul_cancel₀ pos.ne']
  obtain ⟨dn, dx, dy, dz⟩ := stretch_values s u
  refine ⟨stretch s u, dn.trans es, ?_, ?_, ?_⟩
  · rw [dx, hx, ← mul_assoc, es, one_mul]
  · rw [dy, hy, ← mul_assoc, es, one_mul]
  · rw [dz, hz', ← mul_assoc, es, one_mul]

theorem hidden_y :
    ∃ u v : V, n u = 1 ∧ n v = 1 ∧ rx u = rx v ∧ rz u = rz v ∧
      ry u = 1 ∧ ry v = -1 := by
  obtain ⟨u, hu, ux, uy, uz⟩ := sphere_onto 0 1 0 (by norm_num)
  obtain ⟨v, hv, vx, vy, vz⟩ := sphere_onto 0 (-1) 0 (by norm_num)
  exact ⟨u, v, hu, hv, ux.trans vx.symm, uz.trans vz.symm, uy, vy⟩

def antipode (v : V) : V := ⟨-v.b, v.a, v.d, -v.c⟩

theorem antipode_values (v : V) :
    n (antipode v) = n v ∧ dot v (antipode v) = 0 ∧ dot (K v) (antipode v) = 0 ∧
    rx (antipode v) = -rx v ∧ ry (antipode v) = -ry v ∧ rz (antipode v) = -rz v := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [antipode, n, rx, ry, rz, X, Y, Z, K, dot] <;> ring

def blend (p a b : ℝ) := p*a + (1-p)*b

/-- Finite convex mixing is a separate operation on the three readouts. -/
inductive Ensemble : ℝ → ℝ → ℝ → Prop where
  | pure (v : V) (unit : n v = 1) : Ensemble (rx v) (ry v) (rz v)
  | mix {x y z a b c p : ℝ} (hp : 0 ≤ p) (hq : p ≤ 1)
      (u : Ensemble x y z) (v : Ensemble a b c) :
      Ensemble (blend p x a) (blend p y b) (blend p z c)

theorem ball_bound {x y z : ℝ} (h : Ensemble x y z) : x^2 + y^2 + z^2 ≤ 1 := by
  induction h with
  | pure v hv => rw [sphere, hv]; norm_num
  | @mix x y z a b c p hp hq _ _ ih jh =>
    have hq' := sub_nonneg.mpr hq
    have single (u v : ℝ) : blend p u v ^ 2 ≤ p*u^2 + (1-p)*v^2 := by
      unfold blend
      linarith [mul_nonneg (mul_nonneg hp hq') (sq_nonneg (u-v))]
    linarith [single x a, single y b, single z c, mul_le_mul_of_nonneg_left ih hp,
      mul_le_mul_of_nonneg_left jh hq']

def PolarMix (x y z : ℝ) : Prop :=
  ∃ (p : ℝ) (v : V), 0 ≤ p ∧ p ≤ 1 ∧ n v = 1 ∧
    blend p (rx v) (rx (antipode v)) = x ∧
    blend p (ry v) (ry (antipode v)) = y ∧
    blend p (rz v) (rz (antipode v)) = z

theorem polar_ensemble {x y z : ℝ} (h : PolarMix x y z) : Ensemble x y z := by
  obtain ⟨p, v, hp, hq, hv, rfl, rfl, rfl⟩ := h
  exact .mix hp hq (.pure v hv) (.pure (antipode v) ((antipode_values v).1.trans hv))

theorem ball_onto {x y z : ℝ} (h : x^2 + y^2 + z^2 ≤ 1) : PolarMix x y z := by
  let r := Real.sqrt (x^2 + y^2 + z^2)
  have hr : r^2 = x^2 + y^2 + z^2 := Real.sq_sqrt (by positivity)
  have hp : 0 ≤ r := Real.sqrt_nonneg _
  have hq : r ≤ 1 := by nlinarith
  by_cases hr0 : r = 0
  · have hx : x = 0 := by nlinarith [sq_nonneg y, sq_nonneg z]
    have hy : y = 0 := by nlinarith [sq_nonneg x, sq_nonneg z]
    have hz : z = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    exact ⟨1/2, e₁, by norm_num [e₁, n, rx, ry, rz, X, Y, Z, dot, blend, antipode, hx, hy, hz]⟩
  have hs : (x/r)^2 + (y/r)^2 + (z/r)^2 = 1 := by
    rw [div_pow, div_pow, div_pow, ← add_div, ← add_div, ← hr, div_self (pow_ne_zero _ hr0)]
  obtain ⟨v, hv, hx, hy, hz⟩ := sphere_onto _ _ _ hs
  obtain ⟨_, _, _, ax, ay, az⟩ := antipode_values v
  have restore (a : ℝ) : blend ((1+r)/2) (a/r) (-(a/r)) = a := by
    unfold blend
    field_simp
    ring
  refine ⟨(1+r)/2, v, by linarith, by linarith, hv, ?_, ?_, ?_⟩
  · rw [ax, hx, restore]
  · rw [ay, hy, restore]
  · rw [az, hz, restore]

theorem ball_iff (x y z : ℝ) : Ensemble x y z ↔ x^2 + y^2 + z^2 ≤ 1 :=
  ⟨ball_bound, fun h => polar_ensemble (ball_onto h)⟩

theorem antipodal_iff (x y z : ℝ) : Ensemble x y z ↔ PolarMix x y z :=
  ⟨fun h => ball_onto (ball_bound h), polar_ensemble⟩

end
end Forcing.Reconstruction
