import Mathlib

/-! Independent preparations, possibly different. Inputs are the 15 gap
    equations of Different.md. No within-triple symmetry is postulated. -/
namespace Different
set_option autoImplicit false
set_option maxHeartbeats 3000000

abbrev Triple := Fin 3 → ℝ
def Cross (a c b d : Triple) (k : ℝ) : Prop :=
  ∀ i j, a i * d j + c i * b j = k
def Pure (a c : Triple) (z w k : ℝ) : Prop :=
  ∀ i j l, i ≠ j → i ≠ l → j ≠ l →
    z * c i + w * a i + a j * c l + a l * c j = k

/-- Varying a pair on one side forces constancy on the opposite side. -/
theorem other_constant {a c b d : Triple} {k : ℝ} {i j : Fin 3}
    (hk : 0 < k) (cross : Cross a c b d k) (ne : ¬(a i = a j ∧ c i = c j)) :
    ∀ s t, b s = b t ∧ d s = d t := by
  have det : a i * c j - a j * c i ≠ 0 := by
    intro h
    apply ne
    constructor
    · apply mul_left_cancel₀ hk.ne'
      linear_combination (b 0)*h - (a i)*(cross j 0) + (a j)*(cross i 0)
    · apply mul_left_cancel₀ hk.ne'
      linear_combination -(d 0)*h - (c i)*(cross j 0) + (c j)*(cross i 0)
  intro s t
  constructor
  · apply mul_left_cancel₀ det
    linear_combination (a i)*(cross j s) - (a j)*(cross i s) -
      (a i)*(cross j t) + (a j)*(cross i t)
  · apply mul_left_cancel₀ det
    linear_combination (c j)*(cross i s) - (c i)*(cross j s) -
      (c j)*(cross i t) + (c i)*(cross j t)

/-- Two distinct column pairs with both opposite weights positive.
    The third pair is fixed and a sum of centre terms must vanish. -/
theorem varying {a c b d : Triple} {z w k : ℝ} {i j l : Fin 3}
    (hk : 0 < k) (cross : Cross a c b d k)
    (left : Pure a c z w k) (right : Pure b d z w k)
    (ne : ¬(a i = a j ∧ c i = c j))
    (il : i ≠ l) (jl : j ≠ l) (hb : 0 < b 0) (hd : 0 < d 0) :
    a l = z + b 0 ∧ c l = w + d 0 ∧ z * (c i + c j) + w * (a i + a j) = 0 := by
  have ij : i ≠ j := by intro h; exact ne ⟨congrArg a h,congrArg c h⟩
  have an : a i - a j ≠ 0 := by
    intro h
    apply ne
    refine ⟨sub_eq_zero.mp h, ?_⟩
    apply mul_left_cancel₀ hb.ne'
    linear_combination cross i 0 - cross j 0 - (d 0)*h
  have e := other_constant hk cross ne
  have rp := right 0 1 2 (by decide) (by decide) (by decide)
  rw [(e 1 0).1,(e 1 0).2,(e 2 0).1,(e 2 0).2] at rp
  have pi := left i j l ij il jl
  have pj := left j i l ij.symm jl il
  have eq : d 0 * (z - a l) = b 0 * (w - c l) := by
    apply mul_left_cancel₀ an
    linear_combination (z - a l)*(cross i 0) - (z - a l)*(cross j 0) -
      (b 0)*pi + (b 0)*pj
  have al : a l = z + b 0 := by
    apply mul_left_cancel₀ hd.ne'
    linear_combination (cross l 0 - rp - eq)/2
  have cl : c l = w + d 0 := by
    apply mul_left_cancel₀ hb.ne'
    linear_combination (cross l 0 - rp + eq)/2
  rw [al,cl] at pi
  refine ⟨al,cl,?_⟩
  linear_combination pi - cross j 0

/-- For full support and a positive nonzero gap mass, constancy is necessary. -/
theorem constant_axis {a c b d : Triple} {z w k : ℝ}
    (hk : 0 < k) (hz : 0 < z) (hw : 0 < w)
    (ha : ∀ i, 0 < a i) (hc : ∀ i, 0 < c i) (hb : 0 < b 0) (hd : 0 < d 0)
    (cross : Cross a c b d k) (left : Pure a c z w k) (right : Pure b d z w k) :
    ∀ i j, a i = a j ∧ c i = c j := by
  intro i j
  by_contra ne
  have third : ∀ i j : Fin 3, ∃ l, i ≠ l ∧ j ≠ l := by decide
  obtain ⟨l,il,jl⟩ := third i j
  have h := (varying hk cross left right ne il jl hb hd).2.2
  exact (add_pos (mul_pos hz (add_pos (hc i) (hc j)))
    (mul_pos hw (add_pos (ha i) (ha j)))).ne' h

theorem full_support {a c b d : Triple} {z w k : ℝ}
    (hk : 0 < k) (hz : 0 < z) (hw : 0 < w)
    (ha : ∀ i, 0 < a i) (hc : ∀ i, 0 < c i) (hb : ∀ i, 0 < b i) (hd : ∀ i, 0 < d i)
    (cross : Cross a c b d k) (left : Pure a c z w k) (right : Pure b d z w k) :
    (∀ i j, a i = a j ∧ c i = c j) ∧ (∀ i j, b i = b j ∧ d i = d j) := by
  have rev : Cross b d a c k := by
    intro i j
    linear_combination cross j i
  exact ⟨constant_axis hk hz hw ha hc (hb 0) (hd 0) cross left right,
    constant_axis hk hz hw hb hd (ha 0) (hc 0) rev right left⟩

#print axioms other_constant
#print axioms varying
#print axioms constant_axis
#print axioms full_support
end Different
