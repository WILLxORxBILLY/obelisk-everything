import ShapeA
import ShapeB
import ShapeC
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {w P R : M → ℝ}

/-! ## Three meanings on a line, and their angles -/
/-- the form on three places -/
theorem gram3 {p q r : ℝ} (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (h : ∀ x y z : ℝ, 0 ≤ x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) :
    p < 1 ∧ q < 1 ∧ r < 1 ∧ 0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r := by
  have h1 := h (r + q) 1 1; have h2 := h 1 (r + p) 1; have h3 := h 1 1 (q + p)
  have p1 : p < 1 := by nlinarith [mul_pos hr hq]
  have q1 : q < 1 := by nlinarith [mul_pos hr hp]
  have r1 : r < 1 := by nlinarith [mul_pos hq hp]
  refine ⟨p1, q1, r1, ?_⟩
  have k := h (1 - p ^ 2) (r + p * q) (q + p * r)
  have e : (1 - p ^ 2) ^ 2 + (r + p * q) ^ 2 + (q + p * r) ^ 2 - 2 * (r * (1 - p ^ 2) * (r + p * q) + q * (1 - p ^ 2) * (q + p * r) + p * (r + p * q) * (q + p * r)) = (1 - p ^ 2) * (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) := by ring
  rw [e] at k; exact nonneg_of_mul_nonneg_right k (by nlinarith)
theorem gram3' {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hr : 0 ≤ r) (r1 : r ≤ 1) (h : 0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) (x y z : ℝ) :
    0 ≤ x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z) := by
  rcases r1.eq_or_lt with rfl | r1
  · have : p = 0 ∧ q = 0 := by constructor <;> nlinarith [mul_nonneg hp hq]
    rw [this.1, this.2]; nlinarith [sq_nonneg (x - y), sq_nonneg z]
  · have a : 0 < 1 - r ^ 2 := by nlinarith
    have e : (1 - r ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) = (1 - r ^ 2) * (x - r * y - q * z) ^ 2 + ((1 - r ^ 2) * y - (p + q * r) * z) ^ 2 + (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 := by ring
    refine nonneg_of_mul_nonneg_right (b := x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z)) (a := 1 - r ^ 2) ?_ a
    rw [e]; positivity
/-- three angles, each a quarter turn or less -/
theorem angles' {a b c : ℝ} (a0 : 0 ≤ a) (b0 : 0 ≤ b) (c0 : 0 ≤ c) (a2 : a ≤ Real.pi / 2) (b2 : b ≤ Real.pi / 2) (c2 : c ≤ Real.pi / 2) :
    (0 ≤ 1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c ↔ Real.pi ≤ a + b + c) ∧
    (1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c = 0 ↔ a + b + c = Real.pi) := by
  have pi := Real.pi_pos
  have sa : 0 ≤ Real.sin a := Real.sin_nonneg_of_nonneg_of_le_pi a0 (by linarith)
  have sb : 0 ≤ Real.sin b := Real.sin_nonneg_of_nonneg_of_le_pi b0 (by linarith)
  have ka : 0 ≤ Real.cos a := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) a2
  have kb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos c := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  have cd : Real.cos (Real.pi - (a + b)) = Real.sin a * Real.sin b - Real.cos a * Real.cos b := by rw [Real.cos_pi_sub, Real.cos_add]; ring
  have H : 1 - Real.cos a ^ 2 - Real.cos b ^ 2 - Real.cos c ^ 2 - 2 * Real.cos a * Real.cos b * Real.cos c = (Real.sin a * Real.sin b) ^ 2 - (Real.cos c + Real.cos a * Real.cos b) ^ 2 := by
    rw [mul_pow, Real.sin_sq, Real.sin_sq]; ring
  have S := mul_nonneg sa sb; have T := add_nonneg kc (mul_nonneg ka kb)
  have le1 : Real.cos c + Real.cos a * Real.cos b ≤ Real.sin a * Real.sin b ↔ Real.pi ≤ a + b + c := by
    constructor
    · intro h; by_contra k; push_neg at k
      have := Real.cos_lt_cos_of_nonneg_of_le_pi c0 (by linarith : Real.pi - (a + b) ≤ Real.pi) (by linarith : c < Real.pi - (a + b))
      rw [cd] at this; linarith
    · intro h; have := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (a + b)) (by linarith : c ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
  have ge1 : Real.sin a * Real.sin b ≤ Real.cos c + Real.cos a * Real.cos b ↔ a + b + c ≤ Real.pi := by
    constructor
    · intro h; by_contra k; push_neg at k
      have := Real.cos_lt_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (a + b)) (by linarith : c ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
    · intro h; have := Real.cos_le_cos_of_nonneg_of_le_pi c0 (by linarith : Real.pi - (a + b) ≤ Real.pi) (by linarith)
      rw [cd] at this; linarith
  rw [H]; refine ⟨?_, ?_⟩
  · rw [sub_nonneg, pow_le_pow_iff_left₀ T S two_ne_zero]; exact le1
  · rw [sub_eq_zero]; constructor
    · intro h; exact le_antisymm (ge1.1 ((pow_le_pow_iff_left₀ S T two_ne_zero).1 h.le)) (le1.1 ((pow_le_pow_iff_left₀ T S two_ne_zero).1 h.ge))
    · intro h; rw [le_antisymm (ge1.2 h.le) (le1.2 h.ge)]
/-- for three cosines between 0 and 1: that number says whether the three angles add up to a half turn or more -/
theorem angles {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (hr : 0 ≤ r) (p1 : p ≤ 1) (q1 : q ≤ 1) (r1 : r ≤ 1) :
    (0 ≤ 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r ↔ Real.pi ≤ Real.arccos p + Real.arccos q + Real.arccos r) ∧
    (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r = 0 ↔ Real.arccos p + Real.arccos q + Real.arccos r = Real.pi) := by
  have := angles' (Real.arccos_nonneg p) (Real.arccos_nonneg q) (Real.arccos_nonneg r) (Real.arccos_le_pi_div_two.2 hp) (Real.arccos_le_pi_div_two.2 hq) (Real.arccos_le_pi_div_two.2 hr)
  rwa [Real.cos_arccos (by linarith) p1, Real.cos_arccos (by linarith) q1, Real.cos_arccos (by linarith) r1] at this
/-- the angle of a meaning: its cosine is twice the count -/
noncomputable def angle (P : M → ℝ) (m : M) : ℝ := Real.arccos (2 * P m)
/-- three values, nothing elsewhere -/
def at3 (a b c : M) (x y z : ℝ) (k : M) : ℝ := if k = a then x else if k = b then y else if k = c then z else 0
theorem sum3 {a b c : M} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (f : M → ℝ) (h : ∀ k, k ≠ a → k ≠ b → k ≠ c → f k = 0) : ∑ k, f k = f a + f b + f c := by
  rw [← sum_subset (subset_univ {a, b, c}) fun k _ hk => by simp only [mem_insert, mem_singleton, not_or] at hk; exact h k hk.1 hk.2.1 hk.2.2]
  rw [sum_insert (by simp [ab, ac]), sum_insert (by simp [bc]), sum_singleton, add_assoc]
/-- the facts of one line -/
theorem line {x y : M} (b : F.B x y = 1) : x ≠ y ∧ x ≠ x + y ∧ y ≠ x + y ∧ F.B y x = 1 ∧ F.B x (x + y) = 1 ∧ F.B (x + y) x = 1 ∧ F.B y (x + y) = 1 ∧ F.B (x + y) y = 1 ∧ y + x = x + y ∧ x + (x + y) = y ∧ (x + y) + x = y ∧ y + (x + y) = x ∧ (x + y) + y = x := by
  have b1 : F.B y x = 1 := by rw [F.symm]; exact b
  have b2 : F.B x (x + y) = 1 := by rw [F.add, F.self, zero_add]; exact b
  have b3 : F.B y (x + y) = 1 := by rw [F.add, F.self, add_zero]; exact b1
  have n : ∀ {u v : M}, F.B u v = 1 → u ≠ v := fun {u v} h e => by rw [e, F.self] at h; exact absurd h (by decide)
  exact ⟨n b, n b2, n b3, b1, b2, by rw [F.symm]; exact b2, b3, by rw [F.symm]; exact b3, add_comm _ _, back F _ _, by rw [add_comm]; exact back F _ _, by rw [add_comm x y]; exact back F _ _, by rw [add_assoc, F.two, add_zero]⟩
theorem E_line {x y : M} (b : F.B x y = 1) (P : M → ℝ) (u v s : ℝ) :
    E F P (at3 x y (x + y) u v s) = u ^ 2 + v ^ 2 + s ^ 2 - 2 * (2 * P (x + y) * u * v + 2 * P y * u * s + 2 * P x * v * s) := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have vx : at3 x y (x + y) u v s x = u := by simp [at3]
  have vy : at3 x y (x + y) u v s y = v := by simp [at3, n1.symm]
  have vz : at3 x y (x + y) u v s (x + y) = s := by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have vo : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → at3 x y (x + y) u v s k = 0 := fun k h1 h2 h3 => by unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  have se : ∀ m, F.B m m ≠ 1 := fun m => by rw [F.self]; decide
  unfold E
  rw [sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [vo k h1 h2 h3]; ring]
  rw [sum3 n1 n2 n3 (fun m => ∑ n, K F P m n * (at3 x y (x + y) u v s m * at3 x y (x + y) u v s n)) fun k h1 h2 h3 => sum_eq_zero fun n _ => by rw [vo k h1 h2 h3]; ring]
  have inner : ∀ m, ∑ n, K F P m n * (at3 x y (x + y) u v s m * at3 x y (x + y) u v s n) = at3 x y (x + y) u v s m * (K F P m x * u + K F P m y * v + K F P m (x + y) * s) := by
    intro m; rw [sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [vo k h1 h2 h3]; ring, vx, vy, vz]; ring
  simp only [inner]; simp only [vx, vy, vz]
  unfold K; rw [if_neg (se x), if_neg (se y), if_neg (se (x + y)), if_pos b, if_pos b1, if_pos b2, if_pos b3, if_pos b4, if_pos b5, e1, e2, e3, e4, e5]; ring
/-- **In every frame, on every line whose meanings are made, the three angles add up to a half turn or more.** -/
theorem line_angles (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (px : 0 < P x) (py : 0 < P y) :
    2 * P x < 1 ∧ 2 * P y < 1 ∧ 2 * P (x + y) < 1 ∧ Real.pi ≤ angle P x + angle P y + angle P (x + y) := by
  have P0 := t.nonneg hw
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have pz : 0 < P (x + y) := by
    rw [t.solves (x + y)]
    have : (if F.B (x + y) x = 1 then P x * P (x + y + x) else 0) ≤ Q F P (x + y) := single_le_sum (f := fun n => if F.B (x + y) n = 1 then P n * P (x + y + n) else 0) (fun n _ => by dsimp only; split_ifs; exacts [mul_nonneg (P0 _) (P0 _), le_rfl]) (mem_univ x)
    rw [if_pos b3, e3] at this; have := mul_pos px py; have := hw (x + y); linarith
  have form : ∀ u v s : ℝ, 0 ≤ u ^ 2 + v ^ 2 + s ^ 2 - 2 * (2 * P (x + y) * u * v + 2 * P y * u * s + 2 * P x * v * s) := fun u v s => by
    rw [← E_line b P]; refine total_shape hw t _ fun m h => ?_
    unfold at3; rw [if_neg (fun e => px.ne' (by rw [← e]; exact h)), if_neg (fun e => py.ne' (by rw [← e]; exact h)), if_neg (fun e => pz.ne' (by rw [← e]; exact h))]
  obtain ⟨h1, h2, h3, h4⟩ := gram3 (by linarith : 0 < 2 * P x) (by linarith : 0 < 2 * P y) (by linarith : 0 < 2 * P (x + y)) form
  exact ⟨h1, h2, h3, (angles (by linarith) (by linarith) (by linarith) h1.le h2.le h3.le).1.1 h4⟩
/-- **Walls.** One unit vector for each meaning. Two silent meanings stand at a right angle; two others stand at the angle of what the two make. -/
theorem walls (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) : ∃ e : M → EuclideanSpace ℝ M, (∀ m, inner (e m) (e m) = (1 : ℝ)) ∧
    ∀ m n, 0 < P m → 0 < P n → m ≠ n → (F.B m n = 0 → inner (e m) (e n) = (0 : ℝ)) ∧ (F.B m n = 1 → inner (e m) (e n) = - Real.cos (angle P (m + n))) := by
  classical
  have P0 := t.nonneg hw
  let k : M → M → ℝ := fun m n => if P m = 0 ∨ P n = 0 then 0 else K F P m n
  let G : Matrix M M ℝ := fun m n => (if m = n then 1 else 0) - k m n
  have ks : ∀ m n, k m n = k n m := fun m n => by show ite _ _ _ = ite _ _ _; rw [K_symm P m n]; simp only [or_comm]
  have psd : G.PosSemidef := by
    refine ⟨?_, fun z => ?_⟩
    · ext m n; show (star (G n m)) = G m n; show (ite _ _ _) - k n m = (ite _ _ _) - k m n; rw [ks n m]; simp only [eq_comm]
    · have e : dotProduct (star z) (G.mulVec z) = (∑ m, if P m = 0 then z m ^ 2 else 0) + E F P (fun m => if P m = 0 then 0 else z m) := by
        have h0 : dotProduct (star z) (G.mulVec z) = ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) := by
          show ∑ m, z m * ∑ n, G m n * z n = _
          rw [← sum_sub_distrib]; refine sum_congr rfl fun m _ => ?_
          have : ∑ n, G m n * z n = z m - ∑ n, k m n * z n := by
            show ∑ n, ((if m = n then 1 else 0) - k m n) * z n = _
            simp only [sub_mul, sum_sub_distrib, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
          rw [this, mul_sub, mul_sum]; congr 1; · ring
          exact sum_congr rfl fun n _ => by ring
        rw [h0]; unfold E
        have h1 : ∑ m, z m ^ 2 = (∑ m, if P m = 0 then z m ^ 2 else 0) + ∑ m, (if P m = 0 then 0 else z m) ^ 2 := by
          rw [← sum_add_distrib]; refine sum_congr rfl fun m _ => ?_; split_ifs <;> simp
        have h2 : ∑ m, ∑ n, k m n * (z m * z n) = ∑ m, ∑ n, K F P m n * ((if P m = 0 then 0 else z m) * (if P n = 0 then 0 else z n)) := by
          refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
          show (ite _ _ _) * _ = _
          by_cases a : P m = 0 <;> by_cases b : P n = 0 <;> simp [a, b]
        rw [h1, h2]; ring
      rw [e]; exact add_nonneg (sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]) (total_shape hw t _ fun m h => if_pos h)
  obtain ⟨A, hA⟩ := Matrix.posSemidef_iff_eq_transpose_mul_self.1 psd
  have g : ∀ m n, (inner (WithLp.equiv 2 (M → ℝ) |>.symm fun i => A i m) (WithLp.equiv 2 (M → ℝ) |>.symm fun i => A i n) : ℝ) = G m n := by
    intro m n; rw [hA, EuclideanSpace.inner_eq_star_dotProduct]; simp [Matrix.mul_apply]; rfl
  refine ⟨fun m => (WithLp.equiv 2 (M → ℝ)).symm fun i => A i m, fun m => ?_, fun m n pm pn ne => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [g]; show (ite _ _ _) - ite _ _ _ = _; rw [if_pos rfl, show K F P m m = 0 from if_neg (by rw [F.self]; decide)]; simp
  · rw [g]; show (ite _ _ _) - ite _ _ _ = _; rw [if_neg ne, show K F P m n = 0 from if_neg (by rw [h]; decide)]; simp
  · obtain ⟨_, _, c, _⟩ := line_angles hw t h pm pn
    rw [g]; show (ite _ _ _) - ite _ _ _ = _; unfold angle K; rw [if_neg ne, if_neg (by rintro (h | h) <;> linarith), if_pos h, Real.cos_arccos (by have := P0 (m + n); linarith) c.le, zero_sub]
end Shape
