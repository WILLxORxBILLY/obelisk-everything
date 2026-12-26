/- Agent-written, 2026-12-26. Step 21 and the rest of step 25 of DERIVATION.md, rebuilt from counting. Three sides: one
joint batch, net counts f(a,b,c) at the eight joint inputs. Side i's gap is A D - B B of its own table, pooled over the four
cases of the other two (Meeting.gap_is_links). We write f as eight numbers in the order 000 001 010 011 100 101 110 111. -/
import Init
set_option autoImplicit false
namespace Three
structure Eight where
  (f000 f001 f010 f011 f100 f101 f110 f111 : Int)
open Eight
/-- Side 1's table: its two inputs, pooled over the four cases of sides 2 and 3 -/
def gap1 (f : Eight) : Int :=
  (f.f000*f.f000 + f.f001*f.f001 + f.f010*f.f010 + f.f011*f.f011) * (f.f100*f.f100 + f.f101*f.f101 + f.f110*f.f110 + f.f111*f.f111)
  - (f.f000*f.f100 + f.f001*f.f101 + f.f010*f.f110 + f.f011*f.f111) * (f.f000*f.f100 + f.f001*f.f101 + f.f010*f.f110 + f.f011*f.f111)
def gap2 (f : Eight) : Int :=
  (f.f000*f.f000 + f.f001*f.f001 + f.f100*f.f100 + f.f101*f.f101) * (f.f010*f.f010 + f.f011*f.f011 + f.f110*f.f110 + f.f111*f.f111)
  - (f.f000*f.f010 + f.f001*f.f011 + f.f100*f.f110 + f.f101*f.f111) * (f.f000*f.f010 + f.f001*f.f011 + f.f100*f.f110 + f.f101*f.f111)
def gap3 (f : Eight) : Int :=
  (f.f000*f.f000 + f.f010*f.f010 + f.f100*f.f100 + f.f110*f.f110) * (f.f001*f.f001 + f.f011*f.f011 + f.f101*f.f101 + f.f111*f.f111)
  - (f.f000*f.f001 + f.f010*f.f011 + f.f100*f.f101 + f.f110*f.f111) * (f.f000*f.f001 + f.f010*f.f011 + f.f100*f.f101 + f.f110*f.f111)
/-- The link of sides 1 and 2 when side 3 is at 0, and at 1; and their mixed term -/
def l0 (f : Eight) : Int := f.f000*f.f110 - f.f010*f.f100
def l1 (f : Eight) : Int := f.f001*f.f111 - f.f011*f.f101
def m (f : Eight) : Int := f.f000*f.f111 + f.f001*f.f110 - f.f010*f.f101 - f.f011*f.f100
/-- p12: the lean of sides 1 and 2 together on both together, added over side 3's two answers. Likewise p13, p23 -/
def p12 (f : Eight) : Int := l0 f + l1 f
def p13 (f : Eight) : Int := (f.f000*f.f101 - f.f001*f.f100) + (f.f010*f.f111 - f.f011*f.f110)
def p23 (f : Eight) : Int := (f.f000*f.f011 - f.f001*f.f010) + (f.f100*f.f111 - f.f101*f.f110)
/-- **The three-way number**: what is left of the gap when the pair parts are taken out -/
def T (f : Eight) : Int := gap1 f - p12 f * p12 f - p13 f * p13 f

/-- **The same from every side** (three_way) -/
theorem three_way (f : Eight) :
    gap2 f - p12 f * p12 f - p23 f * p23 f = T f ∧ gap3 f - p13 f * p13 f - p23 f * p23 f = T f := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [gap1, gap2, gap3, p12, p13, p23, l0, l1, T]; constructor <;> grind
/-- **It is the discriminant of the link side 3 leaves** (link_after_asking): side 3 asks along (u, v), and what is left
between 1 and 2 has link l0 u u + m u v + l1 v v. T = m m - 4 l0 l1 -/
def leftLink (f : Eight) (u v : Int) : Int :=
  (u*f.f000 + v*f.f001) * (u*f.f110 + v*f.f111) - (u*f.f010 + v*f.f011) * (u*f.f100 + v*f.f101)
theorem link_after_asking (f : Eight) (u v : Int) : leftLink f u v = l0 f*u*u + m f*u*v + l1 f*v*v := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [leftLink, l0, l1, m]; grind
theorem T_is_discriminant (f : Eight) : T f = m f * m f - 4 * l0 f * l1 f := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [T, gap1, p12, p13, l0, l1, m]; grind
/-- **Side 3 asks along its third axis** (after_third_question): with the shared i, the link left is l0 - l1 + i m. Its
squared size is p12 p12 + T -/
theorem after_third_question (f : Eight) : (l0 f - l1 f) * (l0 f - l1 f) + m f * m f = p12 f * p12 f + T f := by
  rw [T_is_discriminant]; simp only [p12]; grind
theorem sq_nonneg' (x : Int) : 0 ≤ x * x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
/-- **The floor** (three_floor): T is never below - p12 p12, nor below - p13 p13 -/
theorem three_floor (f : Eight) : - (p12 f * p12 f) ≤ T f := by
  have := after_third_question f; have := sq_nonneg' (l0 f - l1 f); have := sq_nonneg' (m f); omega
/-- The same with side 2 asking: the links of sides 1 and 3 when side 2 is at 0, and at 1, and their mixed term -/
def k0 (f : Eight) : Int := f.f000*f.f101 - f.f001*f.f100
def k1 (f : Eight) : Int := f.f010*f.f111 - f.f011*f.f110
def mk (f : Eight) : Int := f.f000*f.f111 + f.f010*f.f101 - f.f001*f.f110 - f.f011*f.f100
theorem T_is_discriminant' (f : Eight) : T f = mk f * mk f - 4 * k0 f * k1 f := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [T, gap1, p12, p13, l0, l1, k0, k1, mk]; grind
theorem three_floor' (f : Eight) : - (p13 f * p13 f) ≤ T f := by
  have e : (k0 f - k1 f) * (k0 f - k1 f) + mk f * mk f = p13 f * p13 f + T f := by
    rw [T_is_discriminant']; simp only [p13, k0, k1]; grind
  have := sq_nonneg' (k0 f - k1 f); have := sq_nonneg' (mk f); omega
/-- **The shares are settled** (shares_settled): true pair shares and a three-way share, none below zero, adding up to the gap -/
theorem shares_settled (f : Eight) :
    (0 ≤ T f → 0 ≤ p12 f * p12 f ∧ 0 ≤ p13 f * p13 f ∧ gap1 f = p12 f * p12 f + p13 f * p13 f + T f) ∧
    (T f < 0 → 0 ≤ p12 f * p12 f + T f ∧ 0 ≤ p13 f * p13 f + T f ∧ 0 ≤ - T f ∧
      gap1 f = (p12 f * p12 f + T f) + (p13 f * p13 f + T f) + (- T f)) := by
  have a := three_floor f; have b := three_floor' f; have c := sq_nonneg' (p12 f); have d := sq_nonneg' (p13 f)
  have e : gap1 f = p12 f * p12 f + p13 f * p13 f + T f := by simp only [T]; omega
  constructor
  · intro _; exact ⟨c, d, e⟩
  · intro h; exact ⟨by omega, by omega, by omega, by omega⟩
/-- **The triangle** (two_plus_two): gap3 is at most gap1 + gap2 -/
theorem triangle (f : Eight) : gap3 f ≤ gap1 f + gap2 f := by
  have t := three_way f; have a := three_floor f; have c := sq_nonneg' (p12 f)
  have e : gap1 f = p12 f * p12 f + p13 f * p13 f + T f := by simp only [T]; omega
  omega
/-- **A right angle at side 3 means nothing between 1 and 2, whatever side 3 asks** (right_angle_iff) -/
theorem right_angle_iff (f : Eight) : gap3 f = gap1 f + gap2 f ↔ ∀ u v, leftLink f u v = 0 := by
  have t := three_way f
  have e : gap1 f = p12 f * p12 f + p13 f * p13 f + T f := by simp only [T]; omega
  have q := after_third_question f
  constructor
  · intro h u v
    have : p12 f * p12 f + T f = - (p12 f * p12 f) := by omega
    have s1 := sq_nonneg' (l0 f - l1 f); have s2 := sq_nonneg' (m f); have s3 := sq_nonneg' (p12 f)
    have z1 : p12 f * p12 f = 0 := by omega
    have z2 : (l0 f - l1 f) * (l0 f - l1 f) = 0 := by omega
    have z3 : m f * m f = 0 := by omega
    have k1 : p12 f = 0 := by rcases Int.mul_eq_zero.mp z1 with k | k <;> exact k
    have k2 : l0 f - l1 f = 0 := by rcases Int.mul_eq_zero.mp z2 with k | k <;> exact k
    have k3 : m f = 0 := by rcases Int.mul_eq_zero.mp z3 with k | k <;> exact k
    simp only [p12] at k1
    have : l0 f = 0 := by omega
    have : l1 f = 0 := by omega
    rw [link_after_asking]; simp [*]
  · intro h
    have hl0 : l0 f = 0 := by have := h 1 0; rw [link_after_asking] at this; simpa using this
    have hl1 : l1 f = 0 := by have := h 0 1; rw [link_after_asking] at this; simpa using this
    have hm : m f = 0 := by have := h 1 1; rw [link_after_asking, hl0, hl1] at this; simpa using this
    have hT : T f = 0 := by rw [T_is_discriminant, hl0, hl1, hm]; simp
    have hp : p12 f = 0 := by simp [p12, hl0, hl1]
    have e1 : T f = gap1 f - p12 f * p12 f - p13 f * p13 f := rfl
    obtain ⟨e2, e3⟩ := three_way f
    rw [hp] at e1 e2; rw [hT] at e1 e2 e3
    simp only [Int.mul_zero, Int.sub_zero] at e1 e2
    omega
/-- **T below zero: side 3 can not unlink the other two** (cannot_unlink), along any direction but none -/
theorem cannot_unlink (f : Eight) (h : T f < 0) (u v : Int) (z : leftLink f u v = 0) : u = 0 ∧ v = 0 := by
  rw [link_after_asking] at z; rw [T_is_discriminant] at h
  have l0nz : l0 f ≠ 0 := by intro k; rw [k] at h; have := sq_nonneg' (m f); omega
  have key : 4 * l0 f * (l0 f*u*u + m f*u*v + l1 f*v*v) = (2*l0 f*u + m f*v) * (2*l0 f*u + m f*v) + (4*l0 f*l1 f - m f*m f)*(v*v) := by grind
  rw [z, Int.mul_zero] at key
  have s1 := sq_nonneg' (2*l0 f*u + m f*v); have s2 := sq_nonneg' v
  have hv : v * v = 0 := by
    have : 0 ≤ (4*l0 f*l1 f - m f*m f)*(v*v) := Int.mul_nonneg (by omega) s2
    have : (4*l0 f*l1 f - m f*m f)*(v*v) = 0 := by omega
    rcases Int.mul_eq_zero.mp this with k | k
    · omega
    · exact k
  have v0 : v = 0 := by rcases Int.mul_eq_zero.mp hv with k | k <;> exact k
  subst v0
  have : (2*l0 f*u) * (2*l0 f*u) = 0 := by simp at key; grind
  have : 2*l0 f*u = 0 := by rcases Int.mul_eq_zero.mp this with k | k <;> exact k
  refine ⟨?_, rfl⟩
  rcases Int.mul_eq_zero.mp this with k | k
  · exfalso; omega
  · exact k
/-- **Side 1's own steps keep T** (alone_keeps_three) -/
def X1 (f : Eight) : Eight := ⟨f.f100, f.f101, f.f110, f.f111, f.f000, f.f001, f.f010, f.f011⟩
def Z1 (f : Eight) : Eight := ⟨f.f000, f.f001, f.f010, f.f011, -f.f100, -f.f101, -f.f110, -f.f111⟩
theorem alone_keeps_three (f : Eight) : T (X1 f) = T f ∧ T (Z1 f) = T f := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [T, gap1, p12, p13, l0, l1, X1, Z1]; constructor <;> grind
/-- **When sides 1 and 2 meet, side 3 keeps its gap** (others_meet): other across their port, b becomes other(a, b) -/
def meet12 (f : Eight) : Eight := ⟨f.f000, f.f001, f.f010, f.f011, f.f110, f.f111, f.f100, f.f101⟩
theorem others_meet (f : Eight) : gap3 (meet12 f) = gap3 f := by
  obtain ⟨a, b, c, d, e, g, h, i⟩ := f; simp only [gap3, meet12]; grind
/-- **The two ends** (port3_is_three_way, one3_is_in_pairs), and **the state made of change** (paid_has_no_pair) -/
def ghz : Eight := ⟨1, 0, 0, 0, 0, 0, 0, 1⟩
def w3 : Eight := ⟨0, 1, 1, 0, 1, 0, 0, 0⟩
def paid : Eight := ⟨1, 1, 1, -1, 1, -1, -1, -1⟩
theorem ends : (p12 ghz * p12 ghz = 0 ∧ T ghz = 1 ∧ gap1 ghz = 1) ∧ (p12 w3 * p12 w3 = 1 ∧ T w3 = 0 ∧ gap1 w3 = 2) ∧
    (p12 paid * p12 paid + T paid = 0 ∧ T paid = -16 ∧ gap1 paid = 16) := by decide
/-- **The agreed unit** (agreed_unit): in the state made of change, both together is forced to -1 on every two sides: the
lean of each pair on both quarter turns, 2 p, is minus the whole, 8 -/
theorem agreed_unit : 2 * p12 paid = -8 ∧ 2 * p13 paid = -8 ∧ 2 * p23 paid = -8 := by decide
end Three
#print axioms Three.three_way
#print axioms Three.link_after_asking
#print axioms Three.T_is_discriminant
#print axioms Three.after_third_question
#print axioms Three.three_floor
#print axioms Three.T_is_discriminant'
#print axioms Three.shares_settled
#print axioms Three.triangle
#print axioms Three.right_angle_iff
#print axioms Three.cannot_unlink
#print axioms Three.alone_keeps_three
#print axioms Three.others_meet
#print axioms Three.ends
#print axioms Three.agreed_unit
