import ShapeA
import ShapeB
import ShapeC
import ShapeD
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {w P R : M → ℝ}

/-! ## One pair: a triangle -/
theorem triple {p q r : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (r0 : 0 ≤ r) (r1 : r < 1) (h : 0 < 1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) {x y z : ℝ}
    (e : x ^ 2 + y ^ 2 + z ^ 2 - 2 * (r * x * y + q * x * z + p * y * z) = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have a : 0 < 1 - r ^ 2 := by nlinarith
  have k : (1 - r ^ 2) * (x - r * y - q * z) ^ 2 + ((1 - r ^ 2) * y - (p + q * r) * z) ^ 2 + (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 = 0 := by
    have : ∀ E : ℝ, E = 0 → (1 - r ^ 2) * E = 0 := fun E h => by rw [h, mul_zero]
    have := this _ e; linarith
  have t1 : 0 ≤ (1 - r ^ 2) * (x - r * y - q * z) ^ 2 := by positivity
  have t2 := sq_nonneg ((1 - r ^ 2) * y - (p + q * r) * z)
  have t3 : 0 ≤ (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 := by positivity
  have z0 : z = 0 := by
    have : (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) * z ^ 2 = 0 := by linarith
    rcases mul_eq_zero.1 this with h' | h'; · linarith
    · exact pow_eq_zero_iff two_ne_zero |>.1 h'
  subst z0
  have y0 : y = 0 := by
    have : ((1 - r ^ 2) * y - (p + q * r) * 0) ^ 2 = 0 := by linarith
    have := pow_eq_zero_iff two_ne_zero |>.1 this
    rcases mul_eq_zero.1 (by linarith : (1 - r ^ 2) * y = 0) with h' | h'; · linarith
    · exact h'
  subst y0
  refine ⟨?_, rfl, rfl⟩
  have : (1 - r ^ 2) * (x - r * 0 - q * 0) ^ 2 = 0 := by linarith
  rcases mul_eq_zero.1 this with h' | h'; · linarith
  · have := pow_eq_zero_iff two_ne_zero |>.1 h'; linarith
/-- off the line nothing is made, if nothing off the line is in the start -/
theorem off_line {x y : M} (b : F.B x y = 1) (h : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) : ∀ d k, k ≠ x → k ≠ y → k ≠ x + y → W F w d k = 0 := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  intro d; induction d with
  | zero => intro k h1 h2 h3; rw [W_zero]; exact h k h1 h2 h3
  | succ d ih =>
    intro k h1 h2 h3; rw [W_succ, h k h1 h2 h3, zero_add]
    refine sum_eq_zero fun n _ => ?_
    split_ifs with c
    · by_contra ne
      have a1 := left_ne_zero_of_mul ne; have a2 := right_ne_zero_of_mul ne
      have L1 : n = x ∨ n = y ∨ n = x + y := by by_contra q; push_neg at q; exact a1 (ih n q.1 q.2.1 q.2.2)
      have L2 : k + n = x ∨ k + n = y ∨ k + n = x + y := by by_contra q; push_neg at q; exact a2 (ih _ q.1 q.2.1 q.2.2)
      have kk : k = (k + n) + n := by rw [add_assoc, F.two, add_zero]
      have k0 : k ≠ 0 := by rintro rfl; have := F.add n 0 0; rw [add_zero] at this; rw [F.symm] at c; rw [c] at this; exact absurd this (by decide)
      rcases L1 with rfl | rfl | rfl <;> rcases L2 with e | e | e <;> rw [e] at kk
      · exact k0 (kk.trans (F.two _))
      · exact h3 (kk.trans e1)
      · exact h2 (kk.trans e3)
      · exact h3 kk
      · exact k0 (kk.trans (F.two _))
      · exact h1 (kk.trans e5)
      · exact h2 (kk.trans e2)
      · exact h1 (kk.trans e4)
      · exact k0 (kk.trans (F.two _))
    · rfl
theorem Q_line {x y : M} (b : F.B x y = 1) (h : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0) :
    Q F P x = 2 * P y * P (x + y) ∧ Q F P y = 2 * P x * P (x + y) ∧ Q F P (x + y) = 2 * P x * P y := by
  obtain ⟨n1, n2, n3, b1, b2, b3, b4, b5, e1, e2, e3, e4, e5⟩ := line b
  have se : ∀ m, F.B m m ≠ 1 := fun m => by rw [F.self]; decide
  have g : ∀ m, Q F P m = (if F.B m x = 1 then P x * P (m + x) else 0) + (if F.B m y = 1 then P y * P (m + y) else 0) + (if F.B m (x + y) = 1 then P (x + y) * P (m + (x + y)) else 0) := by
    intro m; unfold Q; exact sum3 n1 n2 n3 _ fun k h1 h2 h3 => by rw [h k h1 h2 h3, zero_mul, ite_self]
  refine ⟨?_, ?_, ?_⟩
  · rw [g, if_neg (se x), if_pos b, if_pos b2, e2]; ring
  · rw [g, if_pos b1, if_neg (se y), if_pos b4, e1, e4]; ring
  · rw [g, if_pos b3, if_pos b5, if_neg (se _), e3, e5]; ring
/-- **From one pair, the count is a triangle.** The start weighs x, y and x + y only, with x and y in it. The three angles of the count obey the law of
cosines, with the start as the part that bends it, and add up to a half turn or more. -/
theorem triangle_of_total (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    Real.cos (angle P x) = 2 * w x + Real.cos (angle P y) * Real.cos (angle P (x + y)) ∧
    Real.cos (angle P y) = 2 * w y + Real.cos (angle P x) * Real.cos (angle P (x + y)) ∧
    Real.cos (angle P (x + y)) = 2 * w (x + y) + Real.cos (angle P x) * Real.cos (angle P y) ∧
    Real.pi ≤ angle P x + angle P y + angle P (x + y) := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  have P00 : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0 := fun k a1 a2 a3 => tendsto_nhds_unique (t k) (by simp only [off_line b off _ k a1 a2 a3]; exact tendsto_const_nhds)
  obtain ⟨q1, q2, q3⟩ := Q_line b P00
  have s1 := t.solves x; have s2 := t.solves y; have s3 := t.solves (x + y); rw [q1] at s1; rw [q2] at s2; rw [q3] at s3
  have c1 : Real.cos (angle P x) = 2 * P x := Real.cos_arccos (by linarith) h1.le
  have c2 : Real.cos (angle P y) = 2 * P y := Real.cos_arccos (by linarith) h2.le
  have c3 : Real.cos (angle P (x + y)) = 2 * P (x + y) := Real.cos_arccos (by have := P0 (x + y); linarith) h3.le
  refine ⟨?_, ?_, ?_, h4⟩ <;> rw [c1, c2, c3] <;> nlinarith
/-- **The start is the corners.** Where three angles a, b, c of a half turn or more obey cos a = s + cos b cos c, there is a triangle on a sphere with a, b, c as its
SIDES: the corner A across from a has cos A = s / (sin b sin c). It is a right corner exactly when s = 0. -/
theorem corner {a b c s : ℝ} (b0 : 0 < b) (c0 : 0 < c) (a2 : a ≤ Real.pi / 2) (b2 : b ≤ Real.pi / 2) (c2 : c ≤ Real.pi / 2) (sum : Real.pi ≤ a + b + c)
    (hs : 0 ≤ s) (law : Real.cos a = s + Real.cos b * Real.cos c) :
    ∃ A, 0 ≤ A ∧ A ≤ Real.pi / 2 ∧ Real.cos a = Real.cos b * Real.cos c + Real.sin b * Real.sin c * Real.cos A ∧ (A = Real.pi / 2 ↔ s = 0) := by
  have pi := Real.pi_pos
  have sb : 0 < Real.sin b := Real.sin_pos_of_pos_of_lt_pi b0 (by linarith)
  have sc : 0 < Real.sin c := Real.sin_pos_of_pos_of_lt_pi c0 (by linarith)
  have kb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos c := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  have h := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith : 0 ≤ Real.pi - (b + c)) (by linarith : a ≤ Real.pi) (by linarith)
  rw [Real.cos_pi_sub, Real.cos_add] at h
  have S := mul_pos sb sc; have T := mul_nonneg kb kc
  have le : s / (Real.sin b * Real.sin c) ≤ 1 := by rw [div_le_one S]; linarith
  have ge : 0 ≤ s / (Real.sin b * Real.sin c) := div_nonneg hs S.le
  refine ⟨Real.arccos (s / (Real.sin b * Real.sin c)), Real.arccos_nonneg _, Real.arccos_le_pi_div_two.2 ge, ?_, ?_⟩
  · rw [Real.cos_arccos (by linarith) le, mul_div_cancel₀ _ S.ne', law]; ring
  · rw [Real.arccos_eq_pi_div_two, div_eq_zero_iff]; constructor
    · rintro (h | h); exacts [h, absurd h S.ne']
    · exact Or.inl
/-- for one pair: a triangle whose sides are the three angles of the count, and whose corners are the start -/
theorem corners (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    ∃ A B C, (0 ≤ A ∧ A < Real.pi / 2) ∧ (0 ≤ B ∧ B < Real.pi / 2) ∧ (0 ≤ C ∧ C ≤ Real.pi / 2) ∧
    Real.cos (angle P x) = Real.cos (angle P y) * Real.cos (angle P (x + y)) + Real.sin (angle P y) * Real.sin (angle P (x + y)) * Real.cos A ∧
    Real.cos (angle P y) = Real.cos (angle P x) * Real.cos (angle P (x + y)) + Real.sin (angle P x) * Real.sin (angle P (x + y)) * Real.cos B ∧
    Real.cos (angle P (x + y)) = Real.cos (angle P x) * Real.cos (angle P y) + Real.sin (angle P x) * Real.sin (angle P y) * Real.cos C ∧ (C = Real.pi / 2 ↔ w (x + y) = 0) := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  obtain ⟨l1, l2, l3, _⟩ := triangle_of_total hw t b off wx wy
  have r : ∀ m, angle P m ≤ Real.pi / 2 := fun m => Real.arccos_le_pi_div_two.2 (by have := P0 m; linarith)
  have p : ∀ {m}, 2 * P m < 1 → 0 < angle P m := fun h => Real.arccos_pos.2 h
  obtain ⟨A, a1, a2, a3, a4⟩ := corner (p h2) (p h3) (r x) (r y) (r _) (by linarith) (by linarith : 0 ≤ 2 * w x) l1
  obtain ⟨B, b1, b2, b3, b4⟩ := corner (p h1) (p h3) (r y) (r x) (r _) (by linarith) (by linarith : 0 ≤ 2 * w y) l2
  obtain ⟨C, c1, c2, c3, c4⟩ := corner (p h1) (p h2) (r (x + y)) (r x) (r y) (by linarith) (by have := hw (x + y); linarith : 0 ≤ 2 * w (x + y)) l3
  refine ⟨A, B, C, ⟨a1, lt_of_le_of_ne a2 fun h => ?_⟩, ⟨b1, lt_of_le_of_ne b2 fun h => ?_⟩, ⟨c1, c2⟩, a3, b3, c3, c4.trans ⟨fun h => by linarith, fun h => by rw [h, mul_zero]⟩⟩
  · have := a4.1 h; linarith
  · have := b4.1 h; linarith
/-- **And every such triangle is a count.** -/
theorem total_of_triangle (hw : ∀ m, 0 ≤ w m) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) {α β γ : ℝ}
    (a0 : 0 ≤ α) (b0 : 0 ≤ β) (c0 : 0 ≤ γ) (a2 : α ≤ Real.pi / 2) (b2 : β ≤ Real.pi / 2) (c2 : γ ≤ Real.pi / 2) (sum : Real.pi ≤ α + β + γ)
    (h1 : Real.cos α = 2 * w x + Real.cos β * Real.cos γ) (h2 : Real.cos β = 2 * w y + Real.cos α * Real.cos γ) (h3 : Real.cos γ = 2 * w (x + y) + Real.cos α * Real.cos β) :
    IsTotal F w (at3 x y (x + y) (Real.cos α / 2) (Real.cos β / 2) (Real.cos γ / 2)) := by
  have pi := Real.pi_pos
  have ka : 0 ≤ Real.cos α := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) a2
  have kb : 0 ≤ Real.cos β := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) b2
  have kc : 0 ≤ Real.cos γ := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) c2
  obtain ⟨n1, n2, n3, _⟩ := line b
  set T := at3 x y (x + y) (Real.cos α / 2) (Real.cos β / 2) (Real.cos γ / 2) with hT
  have vx : T x = Real.cos α / 2 := by simp [hT, at3]
  have vy : T y = Real.cos β / 2 := by simp [hT, at3, n1.symm]
  have vz : T (x + y) = Real.cos γ / 2 := by rw [hT]; unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have vo : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → T k = 0 := fun k h1 h2 h3 => by rw [hT]; unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  have T0 : ∀ m, 0 ≤ T m := fun m => by rw [hT]; unfold at3; split_ifs <;> positivity
  obtain ⟨q1, q2, q3⟩ := Q_line b vo
  refine shape_total hw T0 (fun m => ?_) fun z hz => ?_
  · by_cases e1 : m = x
    · subst e1; rw [q1, vx, vy, vz]; linarith
    by_cases e2 : m = y
    · subst e2; rw [q2, vx, vy, vz]; linarith
    by_cases e3 : m = x + y
    · subst e3; rw [q3, vx, vy, vz]; linarith
    have := off_line b vo 1 m e1 e2 e3
    rw [W_succ, vo m e1 e2 e3, zero_add] at this
    rw [vo m e1 e2 e3, off m e1 e2 e3, zero_add, ← this]; congr 1; funext k; exact W_zero T k
  · have : z = at3 x y (x + y) (z x) (z y) (z (x + y)) := by
      funext k; unfold at3; split_ifs with h1 h2 h3; · rw [h1]
      · rw [h2]
      · rw [h3]
      · exact hz k (vo k h1 h2 h3)
    rw [this, E_line b, vx, vy, vz]
    have := gram3' ka kb kc (Real.cos_le_one γ) ((angles' a0 b0 c0 a2 b2 c2).1.2 sum) (z x) (z y) (z (x + y))
    convert this using 2; ring
/-- **The triangle is flat exactly at the edge.** -/
theorem edge_iff_half_turn (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) (wx : 0 < w x) (wy : 0 < w y) :
    (∀ r, 1 < r → ¬ Finite F fun m => r * w m) ↔ angle P x + angle P y + angle P (x + y) = Real.pi := by
  have P0 := t.nonneg hw
  have px : 0 < P x := by rw [t.solves x]; exact add_pos_of_pos_of_nonneg wx (Q_nonneg P0 x)
  have py : 0 < P y := by rw [t.solves y]; exact add_pos_of_pos_of_nonneg wy (Q_nonneg P0 y)
  obtain ⟨h1, h2, h3, h4⟩ := line_angles hw t b px py
  have P00 : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → P k = 0 := fun k a1 a2 a3 => tendsto_nhds_unique (t k) (by simp only [off_line b off _ k a1 a2 a3]; exact tendsto_const_nhds)
  have pz : 0 < P (x + y) := by rw [t.solves, (Q_line b P00).2.2]; have := mul_pos px py; have := hw (x + y); nlinarith
  have an := angles (by linarith : 0 ≤ 2 * P x) (by linarith : 0 ≤ 2 * P y) (by linarith : 0 ≤ 2 * P (x + y)) h1.le h2.le h3.le
  rw [edge_iff_flat hw t]; unfold angle; rw [← an.2]
  constructor
  · rintro ⟨z, sup, ⟨k, hk⟩, e⟩
    have ez : z = at3 x y (x + y) (z x) (z y) (z (x + y)) := by
      funext k; unfold at3; split_ifs with h1 h2 h3; · rw [h1]
      · rw [h2]
      · rw [h3]
      · exact sup k (P00 k h1 h2 h3)
    rw [ez, E_line b] at e
    by_contra ne
    have pos := lt_of_le_of_ne (an.1.2 (by unfold angle at h4; exact h4)) (Ne.symm ne)
    obtain ⟨z1, z2, z3⟩ := triple (by linarith : 0 ≤ 2 * P x) (by linarith : 0 ≤ 2 * P y) (by linarith : 0 ≤ 2 * P (x + y)) h3 pos e
    rw [ez, z1, z2, z3] at hk; unfold at3 at hk; simp at hk
  · intro h
    refine ⟨at3 x y (x + y) (1 - (2 * P x) ^ 2) (2 * P (x + y) + 2 * P x * (2 * P y)) (2 * P y + 2 * P x * (2 * P (x + y))), fun m hm => ?_, ⟨x, ?_⟩, ?_⟩
    · unfold at3; rw [if_neg (fun e => px.ne' (by rw [← e]; exact hm)), if_neg (fun e => py.ne' (by rw [← e]; exact hm)), if_neg (fun e => pz.ne' (by rw [← e]; exact hm))]
    · unfold at3; rw [if_pos rfl]; nlinarith
    · rw [E_line b]
      have : ∀ p q r : ℝ, (1 - p ^ 2) ^ 2 + (r + p * q) ^ 2 + (q + p * r) ^ 2 - 2 * (r * (1 - p ^ 2) * (r + p * q) + q * (1 - p ^ 2) * (q + p * r) + p * (r + p * q) * (q + p * r)) = (1 - p ^ 2) * (1 - p ^ 2 - q ^ 2 - r ^ 2 - 2 * p * q * r) := by intros; ring
      rw [this, h, mul_zero]
/-- **One x and one y, weighing s each: everything that can be made has a finite total exactly when s ≤ 1 / (3 √3).** At that edge the three cosines
are 1/√3, 1/√3 and 1/3, and the triangle is flat. -/
theorem one_x_one_y {x y : M} (b : F.B x y = 1) {s : ℝ} (hs : 0 < s) : Finite F (at3 x y (x + y) s s 0) ↔ s ≤ 1 / (3 * √3) := by
  obtain ⟨n1, n2, n3, _⟩ := line b
  have r3 : 0 < √3 := Real.sqrt_pos.2 (by norm_num)
  have sq3 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  let c : ℝ := 1 / (3 * √3)
  have c0 : 0 < c := by positivity
  have nn : ∀ {s : ℝ}, 0 ≤ s → ∀ m, 0 ≤ at3 x y (x + y) s s 0 m := fun h m => by unfold at3; split_ifs <;> first | exact h | exact le_rfl
  have v : ∀ s, at3 x y (x + y) s s 0 x = s ∧ at3 x y (x + y) s s 0 y = s ∧ at3 x y (x + y) s s 0 (x + y) = 0 := fun s => by
    refine ⟨by simp [at3], by simp [at3], ?_⟩; unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]
  have off : ∀ s, ∀ k, k ≠ x → k ≠ y → k ≠ x + y → at3 x y (x + y) s s 0 k = 0 := fun s k h1 h2 h3 => by unfold at3; rw [if_neg h1, if_neg h2, if_neg h3]
  -- the flat triangle
  have p0 : (0 : ℝ) ≤ 1 / √3 := by positivity
  have p1 : 1 / √3 ≤ 1 := by rw [div_le_one r3]; nlinarith
  have psq : (1 / √3) ^ 2 = 1 / 3 := by rw [div_pow, one_pow, sq, sq3]
  have an := angles p0 p0 (by norm_num : (0 : ℝ) ≤ 1 / 3) p1 p1 (by norm_num)
  have H : 1 - (1 / √3) ^ 2 - (1 / √3) ^ 2 - (1 / 3 : ℝ) ^ 2 - 2 * (1 / √3) * (1 / √3) * (1 / 3) = 0 := by
    have : 2 * (1 / √3) * (1 / √3) * (1 / 3) = 2 * (1 / √3) ^ 2 * (1 / 3 : ℝ) := by ring
    rw [this, psq]; norm_num
  have ca : Real.cos (Real.arccos (1 / √3)) = 1 / √3 := Real.cos_arccos (by linarith) p1
  have cc : Real.cos (Real.arccos (1 / 3)) = 1 / 3 := Real.cos_arccos (by norm_num) (by norm_num)
  have law : 1 / √3 = 2 * c + 1 / √3 * (1 / 3) := by show 1 / √3 = 2 * (1 / (3 * √3)) + _; field_simp; ring
  have tot : IsTotal F (at3 x y (x + y) c c 0) (at3 x y (x + y) (Real.cos (Real.arccos (1 / √3)) / 2) (Real.cos (Real.arccos (1 / √3)) / 2) (Real.cos (Real.arccos (1 / 3)) / 2)) := by
    refine total_of_triangle (nn c0.le) b (off c) (Real.arccos_nonneg _) (Real.arccos_nonneg _) (Real.arccos_nonneg _) (Real.arccos_le_pi_div_two.2 p0) (Real.arccos_le_pi_div_two.2 p0) (Real.arccos_le_pi_div_two.2 (by norm_num)) (an.1.1 H.ge) ?_ ?_ ?_
    · rw [ca, cc, (v c).1]; exact law
    · rw [ca, cc, (v c).2.1]; exact law
    · rw [ca, cc, (v c).2.2, ← sq, psq]; norm_num
  constructor
  · intro f; by_contra k; push_neg at k
    have e := (edge_iff_half_turn (nn c0.le) tot b (off c) (by rw [(v c).1]; exact c0) (by rw [(v c).2.1]; exact c0)).2 (by
      unfold angle; rw [ca, cc]
      have w := fun a b' c' => (show at3 x y (x + y) a b' c' x = a ∧ at3 x y (x + y) a b' c' y = b' ∧ at3 x y (x + y) a b' c' (x + y) = c' from ⟨by simp [at3], by simp [at3, n1.symm], by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]⟩)
      rw [(w _ _ _).1, (w _ _ _).2.1, (w _ _ _).2.2, mul_div_cancel₀ _ two_ne_zero, mul_div_cancel₀ _ two_ne_zero]; exact an.2.1 H)
    refine e (s / c) ((one_lt_div c0).2 k) ?_
    convert f using 1; funext m; unfold at3; split_ifs <;> first | exact div_mul_cancel₀ _ c0.ne' | exact mul_zero _
  · intro h; exact finite_mono (nn hs.le) (fun m => by unfold at3; split_ifs <;> first | exact h | exact le_rfl) (tot.finite (nn c0.le))
/-- **For one start there is one triangle with angles of a half turn or more.** Any other solution of the same three equations has less: its triangle is hyperbolic. -/
theorem other_is_hyperbolic (hw : ∀ m, 0 ≤ w m) {x y : M} (b : F.B x y = 1) (off : ∀ k, k ≠ x → k ≠ y → k ≠ x + y → w k = 0) {α β γ α' β' γ' : ℝ}
    (a0 : 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ) (a2 : α ≤ Real.pi / 2 ∧ β ≤ Real.pi / 2 ∧ γ ≤ Real.pi / 2) (sum : Real.pi ≤ α + β + γ)
    (h : Real.cos α = 2 * w x + Real.cos β * Real.cos γ ∧ Real.cos β = 2 * w y + Real.cos α * Real.cos γ ∧ Real.cos γ = 2 * w (x + y) + Real.cos α * Real.cos β)
    (a0' : 0 ≤ α' ∧ 0 ≤ β' ∧ 0 ≤ γ') (a2' : α' ≤ Real.pi / 2 ∧ β' ≤ Real.pi / 2 ∧ γ' ≤ Real.pi / 2)
    (h' : Real.cos α' = 2 * w x + Real.cos β' * Real.cos γ' ∧ Real.cos β' = 2 * w y + Real.cos α' * Real.cos γ' ∧ Real.cos γ' = 2 * w (x + y) + Real.cos α' * Real.cos β')
    (ne : ¬ (α = α' ∧ β = β' ∧ γ = γ')) : α' + β' + γ' < Real.pi := by
  by_contra k; push_neg at k
  have t := total_of_triangle hw b off a0.1 a0.2.1 a0.2.2 a2.1 a2.2.1 a2.2.2 sum h.1 h.2.1 h.2.2
  have t' := total_of_triangle hw b off a0'.1 a0'.2.1 a0'.2.2 a2'.1 a2'.2.1 a2'.2.2 k h'.1 h'.2.1 h'.2.2
  obtain ⟨n1, n2, n3, _⟩ := line b
  have v := fun a b' c' => (show at3 x y (x + y) a b' c' x = a ∧ at3 x y (x + y) a b' c' y = b' ∧ at3 x y (x + y) a b' c' (x + y) = c' from ⟨by simp [at3], by simp [at3, n1.symm], by unfold at3; rw [if_neg n2.symm, if_neg n3.symm, if_pos rfl]⟩)
  have e : ∀ m, _ := fun m => tendsto_nhds_unique (t m) (t' m)
  have pi := Real.pi_pos
  have inj : ∀ {u v : ℝ}, 0 ≤ u → 0 ≤ v → u ≤ Real.pi / 2 → v ≤ Real.pi / 2 → Real.cos u / 2 = Real.cos v / 2 → u = v := fun h1 h2 h3 h4 h => Real.injOn_cos ⟨h1, by linarith⟩ ⟨h2, by linarith⟩ (by linarith)
  refine ne ⟨inj a0.1 a0'.1 a2.1 a2'.1 ?_, inj a0.2.1 a0'.2.1 a2.2.1 a2'.2.1 ?_, inj a0.2.2 a0'.2.2 a2.2.2 a2'.2.2 ?_⟩
  · have := e x; rwa [(v _ _ _).1, (v _ _ _).1] at this
  · have := e y; rwa [(v _ _ _).2.1, (v _ _ _).2.1] at this
  · have := e (x + y); rwa [(v _ _ _).2.2, (v _ _ _).2.2] at this
end Shape
