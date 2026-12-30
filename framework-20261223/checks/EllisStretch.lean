import Mathlib
/-! # What must be carried, so that the news stretches one way and squeezes the other? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
h = by how much lengths are changed at a place: h i j for each two directions. A wave has the steps K along the three directions (on the plain net K i = 2 sin (half the step)). -/
open Finset
namespace Stretch
abbrev Len := Fin 3 → Fin 3 → ℝ
def Even (h : Len) : Prop := ∀ i j, h i j = h j i
/-- by how much the squared length along v is changed -/
def along (h : Len) (v : Fin 3 → ℝ) : ℝ := ∑ i, ∑ j, h i j * v i * v j
/-! ## What to carry -/
/-- **1. One number only swells.** All six edges of the cell change alike. The four places of the cell are the corners (1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1) of a cube; the edges here are half of the differences. They come in three opposite pairs. -/
def edge : Fin 6 → Fin 3 → ℝ
  | 0 => ![0, 1, 1] | 1 => ![0, 1, -1] | 2 => ![1, 0, 1] | 3 => ![1, 0, -1] | 4 => ![1, 1, 0] | 5 => ![1, -1, 0]
theorem all_six {p : Fin 6 → Prop} (a : p 0) (b : p 1) (c : p 2) (d : p 3) (e : p 4) (f : p 5) : ∀ i, p i := by intro i; fin_cases i <;> assumption
theorem one_number_swells (s : ℝ) : ∀ e, along (fun i j => if i = j then s else 0) (edge e) = 2 * s := by
  apply all_six <;> simp [along, edge, Fin.sum_univ_three] <;> ring
/-- **2. An arrow does not stretch.** A half turn about the way of the wave takes an arrow u across it to -u, and each line across it to itself. So what u does to a length would have to be its own opposite. -/
theorem arrow_no (r : (Fin 3 → ℝ) → ℝ) (adds : ∀ u, r (-u) = - r u) (half_turn : ∀ u, r (-u) = r u) (u : Fin 3 → ℝ) : r u = 0 := by linarith [adds u, half_turn u]
/-- **3. Six numbers, one for each edge of the cell.** Whatever six numbers stand on the edges, there is one h with them, and only one. So the edges say all, and none is too many. -/
theorem six_edges (n : Fin 6 → ℝ) : ∃! h : Len, Even h ∧ ∀ e, along h (edge e) = n e := by
  refine ⟨![![(n 2 + n 3 + n 4 + n 5 - n 0 - n 1) / 4, (n 4 - n 5) / 4, (n 2 - n 3) / 4], ![(n 4 - n 5) / 4, (n 0 + n 1 + n 4 + n 5 - n 2 - n 3) / 4, (n 0 - n 1) / 4], ![(n 2 - n 3) / 4, (n 0 - n 1) / 4, (n 0 + n 1 + n 2 + n 3 - n 4 - n 5) / 4]], ⟨?_, ?_⟩, ?_⟩
  · intro i j; fin_cases i <;> fin_cases j <;> simp
  · apply all_six <;> simp [along, edge, Fin.sum_univ_three] <;> ring
  · rintro h ⟨s, a⟩
    have a0 := a 0; have a1 := a 1; have a2 := a 2; have a3 := a 3; have a4 := a 4; have a5 := a 5
    simp [along, edge, Fin.sum_univ_three] at a0 a1 a2 a3 a4 a5
    have s1 := s 1 0; have s2 := s 2 0; have s3 := s 2 1
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> linarith
/-! ## What cannot be seen -/
/-- To move the places by ξ changes the lengths by this. It changes nothing real. -/
def shift (K ξ : Fin 3 → ℝ) : Len := fun i j => K i * ξ j + K j * ξ i
/-- the most general store of a wave in h that has no favoured direction and at most two steps K -/
noncomputable def store (a b c d m n : ℝ) (K : Fin 3 → ℝ) (h : Len) : ℝ :=
  (a * (∑ i, K i ^ 2) * ∑ i, ∑ j, h i j ^ 2 + 2 * b * ∑ j, (∑ i, K i * h i j) ^ 2 + 2 * c * (∑ i, ∑ j, K i * h i j * K j) * ∑ i, h i i
    + d * (∑ i, K i ^ 2) * (∑ i, h i i) ^ 2 + m * ∑ i, ∑ j, h i j ^ 2 + n * (∑ i, h i i) ^ 2) / 2
/-- **4. One rule is left, with one strength.** If to move the places never changes the store, all six numbers of the store but one are fixed. The last two are 0: there is no reach. -/
theorem one_rule (a b c d m n : ℝ) : (∀ K ξ h, Even h → store a b c d m n K (h + shift K ξ) = store a b c d m n K h) ↔ (b = -a ∧ c = a ∧ d = -a ∧ m = 0 ∧ n = 0) := by
  constructor
  · intro H
    have z : Even (0 : Len) := fun _ _ => rfl
    have h1 := H ![1, 0, 0] ![0, 1, 0] 0 z
    have h2 := H ![2, 0, 0] ![0, 1, 0] 0 z
    have h3 := H ![1, 0, 0] ![1, 0, 0] 0 z
    have h4 := H ![2, 0, 0] ![1, 0, 0] 0 z
    have h5 := H ![1, 0, 0] ![1, 0, 0] ![![0, 0, 0], ![0, 1, 0], ![0, 0, 0]] (by intro i j; fin_cases i <;> fin_cases j <;> simp)
    simp [store, shift, Fin.sum_univ_three] at h1 h2 h3 h4 h5
    norm_num at h1 h2 h3 h4 h5
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ K ξ h s
    have s1 := s 1 0; have s2 := s 2 0; have s3 := s 2 1
    simp only [store, shift, Fin.sum_univ_three, Pi.add_apply, s1, s2, s3]; ring
/-- **5. A number at each place can read one thing only.** Of all that one number can read from h, with at most two steps, only one reading is not changed when the places move. -/
theorem one_reading (a b c : ℝ) : (∀ K ξ, a * (∑ i, ∑ j, K i * shift K ξ i j * K j) + b * (∑ i, K i ^ 2) * ∑ i, shift K ξ i i + c * ∑ i, shift K ξ i i = 0) ↔ (b = -a ∧ c = 0) := by
  constructor
  · intro H
    have h1 := H ![1, 0, 0] ![1, 0, 0]; have h2 := H ![2, 0, 0] ![1, 0, 0]
    simp [shift, Fin.sum_univ_three] at h1 h2; norm_num at h1 h2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ K ξ; simp only [shift, Fin.sum_univ_three]; ring
/-- And that one thing is the sum of the three loops at the place: one for each two directions. -/
theorem three_loops (K : Fin 3 → ℝ) (h : Len) (s : Even h) :
    (∑ i, K i ^ 2) * ∑ i, h i i - ∑ i, ∑ j, K i * h i j * K j = (K 0 ^ 2 * h 1 1 + K 1 ^ 2 * h 0 0 - 2 * K 0 * K 1 * h 0 1) + (K 1 ^ 2 * h 2 2 + K 2 ^ 2 * h 1 1 - 2 * K 1 * K 2 * h 1 2) + (K 2 ^ 2 * h 0 0 + K 0 ^ 2 * h 2 2 - 2 * K 2 * K 0 * h 0 2) := by
  have s1 := s 1 0; have s2 := s 2 0; have s3 := s 2 1
  simp only [Fin.sum_univ_three, s1, s2, s3]; ring
/-- the same on the net itself: K i = the difference along direction i, or any other steps that can change their order; ξ = any shifts of the places. In any number of directions. -/
theorem unseen_on_the_net {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (k : ℕ) (K : Fin k → R) (ξ : Fin k → M) :
    ∑ i, ∑ j, (K i * K j) • (K i • ξ j + K j • ξ i) - ∑ i, (K i * K i) • ∑ j, (K j • ξ j + K j • ξ j) = 0 := by
  simp only [smul_add, smul_sum, sum_add_distrib, smul_smul]
  rw [sub_eq_zero]; congr 1
  · apply sum_congr rfl; intro i _; apply sum_congr rfl; intro j _; congr 1; ring
  · rw [sum_comm]; apply sum_congr rfl; intro i _; apply sum_congr rfl; intro j _; congr 1; ring
/-! ## What is left: two shapes and a size. The wave now goes along the third direction. -/
/-- **6. Only what lies across the wave is seen.** h is a mere shift just when its three numbers across the wave are 0. -/
theorem across (w : ℝ) (hw : w ≠ 0) (h : Len) (s : Even h) : (∃ ξ, h = shift ![0, 0, w] ξ) ↔ (h 0 0 = 0 ∧ h 0 1 = 0 ∧ h 1 1 = 0) := by
  constructor
  · rintro ⟨ξ, rfl⟩; simp [shift]
  · rintro ⟨a, b, c⟩
    refine ⟨![h 0 2 / w, h 1 2 / w, h 2 2 / (2 * w)], ?_⟩
    have s1 := s 1 0; have s2 := s 2 0; have s3 := s 2 1
    ext i j; fin_cases i <;> fin_cases j <;> simp [shift, a, b, c, s1, s2, s3] <;> field_simp <;> ring
/-- **7. The two shapes have a store above nothing, and the size has one below nothing** (for a > 0). -/
theorem parts (a w : ℝ) (h : Len) (s : Even h) :
    store a (-a) a (-a) 0 0 ![0, 0, w] h = a * w ^ 2 * (((h 0 0 - h 1 1) / 2) ^ 2 + h 0 1 ^ 2 - ((h 0 0 + h 1 1) / 2) ^ 2) := by
  have s1 := s 1 0; have s2 := s 2 0; have s3 := s 2 1
  simp [store, Fin.sum_univ_three, s1, s2, s3]; ring
/-- **8. What a ring across the wave sees** in the direction t: the size, and the two shapes with twice the angle. -/
theorem ring_sees (h : Len) (s : Even h) (t : ℝ) :
    along h ![Real.cos t, Real.sin t, 0] = (h 0 0 + h 1 1) / 2 + (h 0 0 - h 1 1) / 2 * Real.cos (2 * t) + h 0 1 * Real.sin (2 * t) := by
  have s1 := s 1 0
  simp [along, Fin.sum_univ_three, s1, Real.cos_two_mul, Real.sin_two_mul]
  have := Real.sin_sq_add_cos_sq t; linear_combination h 1 1 * this
/-- So with no size it stretches one way just as much as it squeezes the way at right angles. -/
theorem stretch_squeeze (h : Len) (s : Even h) (size : h 0 0 + h 1 1 = 0) (t : ℝ) :
    along h ![Real.cos (t + Real.pi / 2), Real.sin (t + Real.pi / 2), 0] = - along h ![Real.cos t, Real.sin t, 0] := by
  rw [ring_sees h s, ring_sees h s, size, show 2 * (t + Real.pi / 2) = 2 * t + Real.pi by ring, Real.cos_add_pi, Real.sin_add_pi]; ring
/-- **9. In the cell.** The first shape: one opposite pair of edges longer, one shorter, the third as before. -/
theorem first_shape (p : ℝ) (h : Len) (e : h = ![![p, 0, 0], ![0, -p, 0], ![0, 0, 0]]) :
    along h (edge 0) = -p ∧ along h (edge 1) = -p ∧ along h (edge 2) = p ∧ along h (edge 3) = p ∧ along h (edge 4) = 0 ∧ along h (edge 5) = 0 := by
  subst e; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [along, edge, Fin.sum_univ_three]
/-- The second: in the third pair one edge longer and the other shorter, the rest as before. -/
theorem second_shape (q : ℝ) (h : Len) (e : h = ![![0, q, 0], ![q, 0, 0], ![0, 0, 0]]) :
    along h (edge 0) = 0 ∧ along h (edge 1) = 0 ∧ along h (edge 2) = 0 ∧ along h (edge 3) = 0 ∧ along h (edge 4) = 2 * q ∧ along h (edge 5) = -(2 * q) := by
  subst e; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [along, edge, Fin.sum_univ_three] <;> ring
/-! ## At rest: the number F comes back -/
/-- All together: the store of the lengths; F, tied to the one thing it can read, with a number c; and matter M, whose own store goes with its clock, M (1 - F). -/
noncomputable def total (a c M w F : ℝ) (h : Len) : ℝ :=
  store a (-a) a (-a) 0 0 ![0, 0, w] h + c * F * (∑ i, ∑ j, (![0, 0, w] : Fin 3 → ℝ) i * h i j * (![0, 0, w] : Fin 3 → ℝ) j - w ^ 2 * ∑ i, h i i) + M * (1 - F)
theorem total_is (a c M w F : ℝ) (h : Len) (s : Even h) : total a c M w F h = a * w ^ 2 * (h 0 1 ^ 2 - h 0 0 * h 1 1) - c * F * w ^ 2 * (h 0 0 + h 1 1) + M * (1 - F) := by
  unfold total; rw [parts a w h s]; simp [Fin.sum_univ_three]; ring
/-- **10. At rest:** a small change one way costs the same as the opposite change. Then F obeys the rule of `FALL.md` (w² F = a number times the matter), the lengths across are stretched all alike, in step with F, and there is no shape. -/
theorem at_rest (a c M w F : ℝ) (h : Len) (s : Even h) (ha : a ≠ 0) (hw : w ≠ 0)
    (rest : ∀ F' h', Even h' → total a c M w (F + F') (h + h') = total a c M w (F - F') (h - h')) :
    2 * c ^ 2 * (w ^ 2 * F) = a * M ∧ a * h 0 0 = - c * F ∧ a * h 1 1 = - c * F ∧ h 0 1 = 0 := by
  have r : ∀ F' h', Even h' → a * w ^ 2 * (2 * (2 * h 0 1 * h' 0 1 - h 0 0 * h' 1 1 - h' 0 0 * h 1 1)) - 2 * c * w ^ 2 * (F * (h' 0 0 + h' 1 1) + F' * (h 0 0 + h 1 1)) - 2 * M * F' = 0 := by
    intro F' h' s'
    have := rest F' h' s'
    rw [total_is _ _ _ _ _ _ (fun i j => by simp [s i j, s' i j]), total_is _ _ _ _ _ _ (fun i j => by simp [s i j, s' i j])] at this
    simp only [Pi.add_apply, Pi.sub_apply] at this; linarith
  have r1 := r 1 0 (fun _ _ => rfl)
  have r2 := r 0 ![![1, 0, 0], ![0, 0, 0], ![0, 0, 0]] (by intro i j; fin_cases i <;> fin_cases j <;> simp)
  have r3 := r 0 ![![0, 0, 0], ![0, 1, 0], ![0, 0, 0]] (by intro i j; fin_cases i <;> fin_cases j <;> simp)
  have r4 := r 0 ![![0, 1, 0], ![1, 0, 0], ![0, 0, 0]] (by intro i j; fin_cases i <;> fin_cases j <;> simp)
  simp at r1 r2 r3 r4
  have w2 : w ^ 2 ≠ 0 := pow_ne_zero 2 hw
  have e2 : a * h 1 1 = - c * F := by apply mul_left_cancel₀ w2; linarith
  have e1 : a * h 0 0 = - c * F := by apply mul_left_cancel₀ w2; linarith
  have e3 : h 0 1 = 0 := by simpa [ha, hw] using r4
  have e4 : M = -(c * w ^ 2 * (h 0 0 + h 1 1)) := by linarith
  refine ⟨?_, e1, e2, e3⟩
  rw [e4]; linear_combination (c * w ^ 2) * e1 + (c * w ^ 2) * e2
/-- **11. The sign.** News that carries something (a > 0) and clocks that go slow near matter (F > 0) are one and the same condition. -/
theorem one_sign (a c M w F : ℝ) (hc : c ≠ 0) (hw : w ≠ 0) (hM : 0 < M) (r : 2 * c ^ 2 * (w ^ 2 * F) = a * M) : 0 < F ↔ 0 < a := by
  have p : 0 < 2 * c ^ 2 * w ^ 2 := by positivity
  have r' : (2 * c ^ 2 * w ^ 2) * F = a * M := by rw [← r]; ring
  constructor <;> intro x <;> by_contra n <;> push_neg at n
  · have := mul_pos p x; have := mul_nonpos_of_nonpos_of_nonneg n hM.le; linarith
  · have := mul_pos x hM; have := mul_nonpos_of_nonneg_of_nonpos p.le n; linarith
/-! ## Two points on `News.lean`, from its review -/
/-- **12. Something kept forces the act.** x = by how much F stands off from the goal; an act takes x to b x. If a store that sees x (A, B not both 0) is kept, then b = 1 (nothing is done) or b = -1. -/
theorem kept_forces (A B C b : ℝ) (sees : A ≠ 0 ∨ B ≠ 0) (kept : ∀ x : ℝ, A * (b * x) ^ 2 + B * (b * x) + C = A * x ^ 2 + B * x + C) : b = 1 ∨ b = -1 := by
  have h1 := kept 1; have h2 := kept (-1)
  have a : A * (b ^ 2 - 1) = 0 := by linarith
  have c : B * (b - 1) = 0 := by linarith
  rcases sees with s | s
  · have := (mul_eq_zero.1 a).resolve_left s
    have : (b - 1) * (b + 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · left; linarith
    · right; linarith
  · left; have := (mul_eq_zero.1 c).resolve_left s; linarith
/-- To wait for the neighbours is to wait for the parts: p may act just when the values of all neighbours at the time T p + 1 are made. -/
theorem waiting_is_parts {P : Type*} (N : P → Finset P) (T : P → ℕ) (p : P) : (∀ q ∈ N p, T p < T q) ↔ ∀ q ∈ N p, T p + 1 ≤ T q := Iff.rfl
end Stretch
#print axioms Stretch.one_number_swells
#print axioms Stretch.six_edges
#print axioms Stretch.one_rule
#print axioms Stretch.one_reading
#print axioms Stretch.three_loops
#print axioms Stretch.unseen_on_the_net
#print axioms Stretch.across
#print axioms Stretch.parts
#print axioms Stretch.stretch_squeeze
#print axioms Stretch.first_shape
#print axioms Stretch.second_shape
#print axioms Stretch.at_rest
#print axioms Stretch.one_sign
#print axioms Stretch.kept_forces
#print axioms Stretch.waiting_is_parts
