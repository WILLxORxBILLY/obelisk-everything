/-
  Theorem 2, Theorem 3, and Propositions 8, 10 and 11 of RESULTS.md. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  The signed acts live in any real algebra that has the named relations. That the centre consists of the real numbers is a hypothesis where it is used:
  it holds in the Clifford algebra of four marks and in the algebra of Proposition 8 when its form is nondegenerate.
-/
import Obelisk.Ratio

set_option linter.unusedSectionVars false

namespace Obelisk

/-! ### Theorem 2: two slots, two bearers -/
section bearers
variable {V : Type*} [AddCommGroup V] [DecidableEq V] (C : Comparison V) {B : Type*}

/-- the turn of x by a -/
def turn (a x : V) : V := if C.other a x then a + x else x

/-- a state: for each of the two slots a value and a bearer -/
abbrev Slots (V B : Type*) := (V × B) × (V × B)

def moveL (s : Slots V B) : Slots V B := ((turn C s.2.1 s.1.1, s.1.2), s.2)
def moveR (s : Slots V B) : Slots V B := (s.1, (turn C s.1.1 s.2.1, s.2.2))
def exchange (s : Slots V B) : Slots V B := (s.2, s.1)
/-- two turns -/
def callW (s : Slots V B) : Slots V B := moveR C (moveL C s)
/-- one turn and an exchange: the crossing -/
def callR (s : Slots V B) : Slots V B := exchange (moveR C s)
def values (s : Slots V B) : V × V := (s.1.1, s.2.1)

variable {C}

theorem callW_eq {p q : V} (h : C.other p q) (a b : B) : callW C ((p, a), (q, b)) = ((p + q, a), (p, b)) := by
  have h1 : C.other q p := other_symm h
  have h2 : C.other (p + q) q := by show C.form _ _ = 1; rw [C.add_left, C.self, h]; decide
  have t1 : turn C q p = p + q := by rw [turn, if_pos h1, add_comm]
  have t2 : turn C (p + q) q = p := by rw [turn, if_pos h2]; exact C.add_add_self p q
  simp only [callW, moveL, moveR, t1, t2]

theorem callR_eq {p q : V} (h : C.other p q) (a b : B) : callR C ((p, a), (q, b)) = ((p + q, b), (p, a)) := by
  simp only [callR, exchange, moveR, turn, if_pos h]

/-- **Theorem 2.** After each of three calls the two ways show the same values, and after three calls every value is back. In one way each bearer is
    where it began. In the other the two bearers have changed places. -/
theorem same_values_other_bearers {p q : V} (h : C.other p q) (a b : B) :
    values (callW C ((p, a), (q, b))) = values (callR C ((p, a), (q, b))) ∧
    values (callW C (callW C ((p, a), (q, b)))) = values (callR C (callR C ((p, a), (q, b)))) ∧
    callW C (callW C (callW C ((p, a), (q, b)))) = ((p, a), (q, b)) ∧
    callR C (callR C (callR C ((p, a), (q, b)))) = ((p, b), (q, a)) := by
  have h1 : C.other (p + q) p := by show C.form _ _ = 1; rw [C.add_left, C.self, other_symm h]; decide
  have h2 : C.other (p + q + p) (p + q) := by show C.form _ _ = 1; rw [C.add_left, C.self, other_symm h1]; decide
  have e1 : p + q + p = q := by rw [add_comm p q]; exact C.add_add_self q p
  have e2 : q + (p + q) = p := by rw [add_comm]; exact C.add_add_self p q
  rw [e1] at h2
  rw [callW_eq h, callR_eq h, callW_eq h1, callR_eq h1, e1, callW_eq h2, callR_eq h2, e2]
  exact ⟨rfl, rfl, rfl, rfl⟩
end bearers

/-! ### Theorem 3: contacts that share no mark -/
section contacts
variable {A : Type*} [Ring A] [Algebra ℝ A]

/-- **Theorem 3, first part.** Contacts on 12 and on 34 anticommute, when each of the marks 1 and 2 anticommutes with each of 3 and 4. The factor r is 1/√2. -/
theorem disjoint_contacts (e₁ e₂ e₃ e₄ : A) (r : ℝ) (h13 : e₁ * e₃ = -(e₃ * e₁)) (h14 : e₁ * e₄ = -(e₄ * e₁)) (h23 : e₂ * e₃ = -(e₃ * e₂)) (h24 : e₂ * e₄ = -(e₄ * e₂)) :
    (r • (e₁ + e₂)) * (r • (e₃ + e₄)) = -((r • (e₃ + e₄)) * (r • (e₁ + e₂))) := by
  simp only [smul_mul_smul_comm, mul_add, add_mul, h13, h14, h23, h24, ← smul_neg]
  congr 1
  abel

/-- two opposite elements act alike by conjugation -/
theorem opposite_act_alike (u : Aˣ) (x : A) : (-u : Aˣ) * x * ((-u)⁻¹ : Aˣ) = u * x * (u⁻¹ : Aˣ) := by simp

/-- **Theorem 3, second part.** Let only real numbers commute with all marks. Let U and W be products of contacts, so that U U* = 1 and W W* = 1 for the
    reversal *. If they act alike on every mark, then W is U or -U: the action leaves exactly one bit open. -/
theorem one_bit_open [StarRing A] [StarModule ℝ A] {ι : Type*} (e : ι → A) (centre : ∀ c : A, (∀ i, c * e i = e i * c) → ∃ r : ℝ, c = algebraMap ℝ A r)
    [Nontrivial A] {U W : A} (hU : U * star U = 1) (hU' : star U * U = 1) (hW : W * star W = 1) (hW' : star W * W = 1)
    (same : ∀ i, U * e i * star U = W * e i * star W) : W = U ∨ W = -U := by
  have com : ∀ i, (star U * W) * e i = e i * (star U * W) := by
    intro i
    have h := congrArg (fun t => star U * t * W) (same i)
    simp only at h
    have l : star U * (U * e i * star U) * W = e i * (star U * W) := by
      calc _ = (star U * U) * e i * (star U * W) := by simp only [mul_assoc]
        _ = _ := by rw [hU', one_mul]
    have r : star U * (W * e i * star W) * W = (star U * W) * e i := by
      calc _ = (star U * W) * e i * (star W * W) := by simp only [mul_assoc]
        _ = _ := by rw [hW', mul_one]
    rw [l, r] at h
    exact h.symm
  obtain ⟨r, hr⟩ := centre _ com
  have hWU : W = r • U := by
    have : U * (star U * W) = W := by rw [← mul_assoc, hU, one_mul]
    rw [← this, hr, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  have sq : r * r = 1 := by
    have : (r * r) • (1 : A) = 1 := by
      calc (r * r) • (1 : A) = (r * r) • (U * star U) := by rw [hU]
        _ = (r • U) * star (r • U) := by rw [star_smul, star_trivial r, smul_mul_smul_comm]
        _ = 1 := by rw [← hWU, hW]
    have inj := (algebraMap ℝ A).injective
    apply inj
    rw [Algebra.algebraMap_eq_smul_one, this, map_one]
  rcases mul_self_eq_one_iff.1 sq with h | h
  · left; rw [hWU, h, one_smul]
  · right; rw [hWU, h, neg_one_smul]

/-- **Proposition 8, (i) and (iii).** Four elements s t = ε t s with signs ε, and the four products independent. The two contacts commute up to a real factor
    exactly when the four signs are equal, and then the factor is that sign. -/
theorem scalar_exchange (x y z w : A) (a b c d : ℝ) (r : ℝ) (hr : r ≠ 0) (hxz : z * x = a • (x * z)) (hxw : w * x = b • (x * w)) (hyz : z * y = c • (y * z)) (hyw : w * y = d • (y * w))
    (ind : LinearIndependent ℝ ![x * z, x * w, y * z, y * w]) (l : ℝ) :
    (r • (x + y)) * (r • (z + w)) = l • ((r • (z + w)) * (r • (x + y))) ↔ (l * a = 1 ∧ l * b = 1 ∧ l * c = 1 ∧ l * d = 1) := by
  have key : (r • (x + y)) * (r • (z + w)) - l • ((r • (z + w)) * (r • (x + y))) =
      (r * r * (1 - l * a)) • (x * z) + (r * r * (1 - l * b)) • (x * w) + (r * r * (1 - l * c)) • (y * z) + (r * r * (1 - l * d)) • (y * w) := by
    simp only [smul_mul_smul_comm, mul_add, add_mul, hxz, hxw, hyz, hyw, smul_add, smul_smul, mul_sub, sub_smul, mul_one]
    rw [show l * (r * r * a) = r * r * (l * a) by ring, show l * (r * r * b) = r * r * (l * b) by ring, show l * (r * r * c) = r * r * (l * c) by ring,
      show l * (r * r * d) = r * r * (l * d) by ring]
    abel
  rw [← sub_eq_zero, key]
  constructor
  · intro h
    have := Fintype.linearIndependent_iff.1 ind ![r * r * (1 - l * a), r * r * (1 - l * b), r * r * (1 - l * c), r * r * (1 - l * d)] (by
      simpa [Fin.sum_univ_four, add_assoc] using h)
    have rr : r * r ≠ 0 := mul_ne_zero hr hr
    have f : ∀ t : ℝ, r * r * (1 - t) = 0 → t = 1 := fun t ht => by
      rcases mul_eq_zero.1 ht with h1 | h1
      · exact absurd h1 rr
      · linarith
    exact ⟨f _ (this 0), f _ (this 1), f _ (this 2), f _ (this 3)⟩
  · rintro ⟨h1, h2, h3, h4⟩
    rw [h1, h2, h3, h4]; simp

/-- **Proposition 8, (ii).** U and V square to one. If only real numbers commute with all marks, then U V and V U act alike exactly when U V = l V U for a real l. -/
theorem alike_iff_scalar {ι : Type*} (e : ι → A) (centre : ∀ c : A, (∀ i, c * e i = e i * c) → ∃ r : ℝ, c = algebraMap ℝ A r) {U W : A} (hU : U * U = 1) (hW : W * W = 1) :
    (∀ i, (U * W) * e i * (W * U) = (W * U) * e i * (U * W)) ↔ ∃ l : ℝ, U * W = l • (W * U) := by
  have i1 : (U * W) * (W * U) = 1 := by rw [mul_assoc, ← mul_assoc W W U, hW, one_mul, hU]
  have i2 : (W * U) * (U * W) = 1 := by rw [mul_assoc, ← mul_assoc U U W, hU, one_mul, hW]
  constructor
  · intro h
    have com : ∀ i, ((U * W) * (U * W)) * e i = e i * ((U * W) * (U * W)) := by
      intro i
      have h1 := congrArg (fun t => (U * W) * t * (U * W)) (h i)
      simp only at h1
      have l1 : U * W * (U * W * e i * (W * U)) * (U * W) = (U * W * (U * W)) * e i := by
        calc _ = (U * W * (U * W)) * e i * ((W * U) * (U * W)) := by simp only [mul_assoc]
          _ = _ := by rw [i2, mul_one]
      have r1 : U * W * (W * U * e i * (U * W)) * (U * W) = e i * (U * W * (U * W)) := by
        calc _ = ((U * W) * (W * U)) * e i * ((U * W) * (U * W)) := by simp only [mul_assoc]
          _ = _ := by rw [i1, one_mul]
      rw [l1, r1] at h1
      exact h1
    obtain ⟨r, hr⟩ := centre _ com
    refine ⟨r, ?_⟩
    have : (U * W) * (U * W) * (W * U) = U * W := by rw [mul_assoc, i1, mul_one]
    rw [← this, hr, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  · rintro ⟨l, hl⟩ i
    have f : (W * U) * ((l • (W * U))) = 1 := by rw [← hl]; exact i2
    have k : l • ((W * U) * (W * U)) = 1 := by rw [← mul_smul_comm]; exact f
    have g : l • (e i) * ((W * U) * (W * U)) = e i := by rw [smul_mul_assoc, ← mul_smul_comm, k, mul_one]
    rw [hl, smul_mul_assoc, smul_mul_assoc, mul_smul_comm]

/-- **Proposition 10.** If x y = - y x, x² = p and y² = q for real p and q, then (x y)² = - p q. -/
theorem third_square (x y : A) (p q : ℝ) (hx : x * x = p • 1) (hy : y * y = q • 1) (hxy : x * y = -(y * x)) : (x * y) * (x * y) = (-(p * q)) • (1 : A) := by
  calc (x * y) * (x * y) = x * (y * x) * y := by simp only [mul_assoc]
    _ = -((x * x) * (y * y)) := by rw [show y * x = -(x * y) by rw [hxy, neg_neg]]; simp only [mul_neg, neg_mul, mul_assoc]
    _ = _ := by rw [hx, hy, smul_mul_smul_comm, one_mul, neg_smul]

/-- so one of the three squares is -1, or all three are -/
theorem one_or_three (p q : ℝ) (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) :
    (p = -1 ∧ q = 1 ∧ -(p * q) = 1) ∨ (p = 1 ∧ q = -1 ∧ -(p * q) = 1) ∨ (p = 1 ∧ q = 1 ∧ -(p * q) = -1) ∨ (p = -1 ∧ q = -1 ∧ -(p * q) = -1) := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> norm_num

/-- **Proposition 11.** Two contacts that share one mark, with signs: u v + v u = s and (u v)³ = - s, where s is the product of the two signs of the shared mark. -/
theorem half_twist (e₁ e₂ e₃ : A) (r a b c d : ℝ) (hr : r * r = 1 / 2) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1) (hd : d * d = 1)
    (h1 : e₁ * e₁ = 1) (h2 : e₂ * e₂ = 1) (h3 : e₃ * e₃ = 1) (h12 : e₂ * e₁ = -(e₁ * e₂)) (h13 : e₃ * e₁ = -(e₁ * e₃)) (h23 : e₃ * e₂ = -(e₂ * e₃)) :
    let u := r • (a • e₁ + b • e₂)
    let v := r • (c • e₂ + d • e₃)
    u * u = 1 ∧ v * v = 1 ∧ u * v + v * u = (b * c) • (1 : A) ∧ (u * v) * (u * v) * (u * v) = (-(b * c)) • (1 : A) := by
  intro u v
  have hu : u * u = 1 := by
    show (r • (a • e₁ + b • e₂)) * (r • (a • e₁ + b • e₂)) = 1
    simp only [smul_mul_smul_comm, mul_add, add_mul, h1, h2, h12, hr, ha, hb, smul_neg, mul_comm b a]
    rw [show (1 : ℝ) • (1 : A) + -((a * b) • (e₁ * e₂)) + ((a * b) • (e₁ * e₂) + (1 : ℝ) • 1) = (2 : ℝ) • (1 : A) by rw [two_smul, one_smul]; abel, smul_smul]
    norm_num
  have hv : v * v = 1 := by
    show (r • (c • e₂ + d • e₃)) * (r • (c • e₂ + d • e₃)) = 1
    simp only [smul_mul_smul_comm, mul_add, add_mul, h2, h3, h23, hr, hc, hd, smul_neg, mul_comm d c]
    rw [show (1 : ℝ) • (1 : A) + -((c * d) • (e₂ * e₃)) + ((c * d) • (e₂ * e₃) + (1 : ℝ) • 1) = (2 : ℝ) • (1 : A) by rw [two_smul, one_smul]; abel, smul_smul]
    norm_num
  have hs : u * v + v * u = (b * c) • (1 : A) := by
    show (r • (a • e₁ + b • e₂)) * (r • (c • e₂ + d • e₃)) + (r • (c • e₂ + d • e₃)) * (r • (a • e₁ + b • e₂)) = _
    simp only [smul_mul_smul_comm, mul_add, add_mul, h2, h12, h13, h23, hr, smul_neg, mul_comm c a, mul_comm c b, mul_comm d a, mul_comm d b]
    rw [← smul_add, show (a * c) • (e₁ * e₂) + (b * c) • (1 : A) + ((a * d) • (e₁ * e₃) + (b * d) • (e₂ * e₃)) + (-((a * c) • (e₁ * e₂)) + -((a * d) • (e₁ * e₃)) + ((b * c) • 1 + -((b * d) • (e₂ * e₃)))) = (2 : ℝ) • ((b * c) • (1 : A)) by
      rw [two_smul]; abel, smul_smul]
    norm_num
  refine ⟨hu, hv, hs, ?_⟩
  have hvu : v * u = (b * c) • (1 : A) - u * v := eq_sub_of_add_eq' hs
  have i : (v * u) * (u * v) = 1 := by rw [mul_assoc, ← mul_assoc u u v, hu, one_mul, hv]
  have sq : (u * v) * (u * v) = (b * c) • (u * v) - 1 := by
    have : ((b * c) • (1 : A) - u * v) * (u * v) = 1 := by rw [← hvu]; exact i
    rw [sub_mul, smul_mul_assoc, one_mul] at this
    rw [eq_sub_iff_add_eq, ← this]; abel
  have bc : (b * c) * (b * c) = 1 := by calc _ = (b * b) * (c * c) := by ring
    _ = 1 := by rw [hb, hc, one_mul]
  rw [sq, sub_mul, smul_mul_assoc, sq, smul_sub, smul_smul, bc, one_smul, one_mul, neg_smul]; abel
end contacts

end Obelisk

#print axioms Obelisk.same_values_other_bearers
#print axioms Obelisk.disjoint_contacts
#print axioms Obelisk.opposite_act_alike
#print axioms Obelisk.one_bit_open
#print axioms Obelisk.scalar_exchange
#print axioms Obelisk.alike_iff_scalar
#print axioms Obelisk.third_square
#print axioms Obelisk.one_or_three
#print axioms Obelisk.half_twist
