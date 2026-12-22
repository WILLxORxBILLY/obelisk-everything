import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The finite return test on an ordered projective line

Normalize the common port to infinity, one other anchor to zero, and the
remaining anchor to t. The two anchor exchanges then act by negation and
reflection about t. Each optional probe contributes zero or a square divided
by the image d of zero under the latter reflection.

Only the finite arithmetic uses the ordering. In the projective statement
the internal exchange is arbitrary subject to conjugacy and involutivity.
-/

namespace Universal.Models

variable {K : Type*} [Field K]

/-- A disabled probe or the harmonic response to d across opposite anchors. -/
def Probe (d p : K) : Prop := p = 0 ∨ (d ≠ 0 ∧ ∃ x : K, p = x ^ 2 / d)

theorem probe_zero (d : K) : Probe d 0 := Or.inl rfl

theorem probe_square (d x : K) : Probe d (x ^ 2 / d) := by
  by_cases hd : d = 0
  · exact Or.inl (by simp [hd])
  · exact Or.inr ⟨hd, x, rfl⟩

theorem Probe.zero_of_zero {d p : K} (h : Probe d p) (hd : d = 0) : p = 0 :=
  h.resolve_right fun h' => h'.1 hd

theorem both_zero {t p q : K} (hp : Probe (2 * t) p) (hq : Probe (2 * t) q)
    (ht : t = 0) : p = 0 ∧ q = 0 :=
  ⟨hp.zero_of_zero (by rw [ht,mul_zero]), hq.zero_of_zero (by rw [ht,mul_zero])⟩

abbrev Port (K : Type*) := Option K

def F : Port K → Port K := Option.map fun z => -z
def G (t : K) : Port K → Port K := Option.map fun z => 2 * t - z
def subtract (p : K) : Port K → Port K := Option.map fun z => z - p
def add (q : K) : Port K → Port K := Option.map fun z => z + q

theorem image_zero (t : K) : G t (some 0) = some (2*t) := by simp [G]

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem Probe.mul_nonneg {d p : K} (h : Probe d p) : 0 ≤ p * d := by
  rcases h with rfl | ⟨hd,x,rfl⟩
  · simp
  · rw [div_mul_cancel₀ _ hd]
    exact sq_nonneg x

/-- Multiplication by d gives d² + pd + qd = 0. All three terms are nonnegative. -/
theorem finite_iff {t p q : K} (hp : Probe (2 * t) p) (hq : Probe (2 * t) q) (z : K) :
    z - p - 2 * t = z + q ↔ t = 0 := by
  constructor
  · intro he
    have zero : (p + 2 * t + q) * (2 * t) = 0 := by
      rw [show p + 2 * t + q = 0 by linarith, zero_mul]
    by_contra ht
    have pos : 0 < (2 * t) ^ 2 := sq_pos_of_ne_zero (mul_ne_zero two_ne_zero ht)
    nlinarith only [zero, pos, hp.mul_nonneg, hq.mul_nonneg]
  · intro ht
    obtain ⟨rfl,rfl⟩ := both_zero hp hq ht
    simp [ht]

/-- Both translations come from the same two reflections in opposite orders. -/
theorem via_center (p : K) (z : Port K) :
    subtract p z = F (G (p / 2) z) ∧ add p z = G (p / 2) (F z) := by
  cases z with
  | none => exact ⟨rfl,rfl⟩
  | some z =>
    simp only [subtract, add, F, G, Option.map_some, Option.some.injEq]
    constructor <;> ring

theorem return_iff {t p q : K} (hp : Probe (2 * t) p) (hq : Probe (2 * t) q)
    (z : Port K) :
    F (G t (subtract p z)) = add q z ↔ t = 0 ∨ z = none := by
  cases z with
  | none => simp [subtract, add, F, G]
  | some z =>
    simp only [F, G, subtract, add, Option.map_some, Option.some.injEq,
      reduceCtorEq, or_false, neg_sub]
    exact finite_iff hp hq z

/-- No formula for the inner pair x,y is needed. -/
theorem test (S : Port K → Port K → Port K → Port K)
    (x y z : Port K) {t p q : K}
    (hp : Probe (2 * t) p) (hq : Probe (2 * t) q)
    (carry : ∀ u, F (S x y u) = S (F x) (F y) (F u))
    (twice : Function.Involutive (S (F x) (F y))) :
    F (S x y (G t (subtract p z))) = S (F x) (F y) (add q z) ↔ t = 0 ∨ z = none := by
  rw [carry, twice.injective.eq_iff, return_iff hp hq]

/-- The same test using only centers of reflections and the chosen inner exchange. -/
theorem test_centers (S : Port K → Port K → Port K → Port K)
    (x y z : Port K) {t p q : K}
    (hp : Probe (2 * t) p) (hq : Probe (2 * t) q)
    (carry : ∀ u, F (S x y u) = S (F x) (F y) (F u))
    (twice : Function.Involutive (S (F x) (F y))) :
    F (S x y (G t (F (G (p / 2) z)))) = S (F x) (F y) (G (q / 2) (F z)) ↔
      t = 0 ∨ z = none := by
  rw [← (via_center p z).1, ← (via_center q z).2, test S x y z hp hq carry twice]

end Universal.Models

#print axioms Universal.Models.both_zero
#print axioms Universal.Models.finite_iff
#print axioms Universal.Models.via_center
#print axioms Universal.Models.test
#print axioms Universal.Models.test_centers
#print axioms Universal.Models.probe_zero
#print axioms Universal.Models.probe_square
#print axioms Universal.Models.Probe.zero_of_zero
#print axioms Universal.Models.image_zero
#print axioms Universal.Models.Probe.mul_nonneg
#print axioms Universal.Models.return_iff
