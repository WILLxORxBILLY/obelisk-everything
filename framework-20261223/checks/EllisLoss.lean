import Mathlib
/-! # Is what falls past the edge lost? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
open Real
namespace Loss
/-! ## The bare register -/
section bare
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- F18: x turned by y -/
def turn (y x : V) : V := x + B x y • y
/-- **1. A turn done twice leads back.** -/
theorem turn_back (alt : ∀ x, B x x = 0) (y x : V) : turn B y (turn B y x) = x := by
  have two : ∀ z : V, z + z = 0 := fun z => by rw [← two_smul (ZMod 2) z, show (2 : ZMod 2) = 0 by decide, zero_smul]
  unfold turn; simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, alt, smul_zero, add_zero]
  rw [add_assoc, two, add_zero]
/-- **2. So does every run of turns, taken backwards.** No two pasts end in one state, as long as all that turned is at hand. -/
theorem run_back (alt : ∀ x, B x x = 0) (ys : List V) (x : V) : ys.reverse.foldl (fun s y => turn B y s) (ys.foldl (fun s y => turn B y s) x) = x := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih => simp only [List.foldl_cons, List.reverse_cons, List.foldl_append, List.foldl_nil]; rw [ih]; exact turn_back B alt y x
/-- **3. What is out here cannot tell.** Two things that differ by z, with z silent to c, turn c into things that no r silent to z tells apart. -/
theorem cannot_tell (k z c r : V) (h1 : B c z = 0) (h2 : B z r = 0) : B (turn B (k + z) c) r = B (turn B k c) r := by
  unfold turn; simp [map_add, h1, h2]
end bare
/-! ## What was made out here -/
section past
variable {A : Type*} [Preorder A] (Far : Set A)
/-- an act is out here if some far act rests on it -/
def out (a : A) : Prop := ∃ r ∈ Far, a ≤ r
/-- **4. All that an act out here rests on is out here.** -/
theorem past_is_out {a b : A} (h : out Far b) (ab : a ≤ b) : out Far a := let ⟨r, hr, br⟩ := h; ⟨r, hr, ab.trans br⟩
/-- **5. No far act ever has the inside in its past.** So for no far act has the end happened. -/
theorem not_yet {e : A} (h : ¬ out Far e) : ∀ r ∈ Far, ¬ e ≤ r := fun r hr her => h ⟨r, hr, her⟩
/-- a thing is its derivation -/
inductive Thing (A : Type*) | given (a : A) | made (a : A) (x y : Thing A)
def Thing.act : Thing A → A | .given a => a | .made a _ _ => a
/-- each act rests on the acts that made its two -/
def Thing.sound : Thing A → Prop | .given _ => True | .made a x y => x.act ≤ a ∧ y.act ≤ a ∧ x.sound ∧ y.sound
def Thing.all (P : A → Prop) : Thing A → Prop | .given a => P a | .made a x y => P a ∧ x.all P ∧ y.all P
/-- **6. What fell in was made out here, down to its first part.** -/
theorem all_of_it_out_here (t : Thing A) (s : t.sound) (h : out Far t.act) : t.all (out Far) := by
  induction t with
  | given a => exact h
  | made a x y ix iy => obtain ⟨hx, hy, sx, sy⟩ := s; exact ⟨h, ix sx (past_is_out Far h hx), iy sy (past_is_out Far h hy)⟩
end past
/-! ## With lengths -/
/-- as in `Shells.lean` -/
noncomputable def gap (v p : ℝ) : ℝ := 2 * π - v * arccos (cos p ^ 2 / 2 - sin p ^ 2)
/-- **7. Outside, one number is all.** Two bodies with the same length × gap have the same leaning at each shell, so the same ticks and lengths, whatever they are made of. -/
theorem one_number (v l p q : ℝ) (hv : 0 < v) (hl : l ≠ 0) (p0 : 0 ≤ p) (p1 : p ≤ π / 2) (q0 : 0 ≤ q) (q1 : q ≤ π / 2) (same : l * gap v p = l * gap v q) : p = q := by
  have g := mul_left_cancel₀ hl same
  unfold gap at g
  have w : arccos (cos p ^ 2 / 2 - sin p ^ 2) = arccos (cos q ^ 2 / 2 - sin q ^ 2) := mul_left_cancel₀ hv.ne' (by linarith)
  have b : ∀ t : ℝ, -1 ≤ cos t ^ 2 / 2 - sin t ^ 2 ∧ cos t ^ 2 / 2 - sin t ^ 2 ≤ 1 := fun t => by constructor <;> nlinarith [sin_sq_add_cos_sq t, sq_nonneg (sin t), sq_nonneg (cos t)]
  have e := arccos_injOn (b p) (b q) w
  have s : sin p ^ 2 = sin q ^ 2 := by nlinarith [sin_sq_add_cos_sq p, sin_sq_add_cos_sq q]
  have sp := sin_nonneg_of_nonneg_of_le_pi p0 (by linarith [pi_pos])
  have sq := sin_nonneg_of_nonneg_of_le_pi q0 (by linarith [pi_pos])
  have s' : sin p = sin q := by rcases sq_eq_sq_iff_eq_or_eq_neg.1 s with h | h <;> linarith
  exact injOn_sin ⟨by linarith [pi_pos], p1⟩ ⟨by linarith [pi_pos], q1⟩ s'
/-- **8. The edge never gets smaller,** as long as nothing carries less than nothing (line 3 of `PRICE.md`): C only grows, and the edge is at C / (its gap). -/
theorem never_smaller (C D g : ℝ) (hg : 0 < g) (h : 0 ≤ D) : C / g ≤ (C + D) / g := by gcongr; linarith
/-- **9. A cut that meets no end.** A line whose shells get smaller all the time, from the edge E to its end, meets each shell m between them once. -/
theorem met_once (l : ℝ → ℝ) (T E e m : ℝ) (hT : 0 < T) (hc : ContinuousOn l (Set.Icc 0 T)) (hd : StrictAntiOn l (Set.Icc 0 T)) (h0 : l 0 = E) (h1 : l T = e) (me : e < m) (mE : m < E) :
    ∃! t, t ∈ Set.Icc 0 T ∧ l t = m := by
  obtain ⟨t, ht, e1⟩ := intermediate_value_Icc' hT.le hc (show m ∈ Set.Icc (l T) (l 0) by rw [h0, h1]; exact ⟨me.le, mE.le⟩)
  exact ⟨t, ⟨ht, e1⟩, fun s ⟨hs, e2⟩ => hd.injOn hs ht (e2.trans e1.symm)⟩
/-- **10. Room.** In fine shells the room that such a cut gains with each far tick goes as l² √(C / l - 1). It is largest at l = 3 C / 4. -/
theorem most_room (C l : ℝ) (hl : 0 ≤ l) (hC : 0 ≤ C) : l ^ 3 * (C - l) ≤ 27 / 256 * C ^ 4 ∧ (3 / 4 * C) ^ 3 * (C - 3 / 4 * C) = 27 / 256 * C ^ 4 := by
  constructor
  · nlinarith [mul_nonneg (sq_nonneg (4 * l - 3 * C)) (show 0 ≤ 16 * l ^ 2 + 8 * l * C + 3 * C ^ 2 by positivity)]
  · ring
/-! ## The whole -/
/-- **11. When closed space never falls back.** Friedmann's law with matter m and the number k of an empty cell: speed² = 2m/a + k a²/3 - 1. With 9 m² k > 1 it is never nothing. -/
theorem never_back (m k a : ℝ) (hm : 0 < m) (ha : 0 < a) (h : 1 < 9 * m ^ 2 * k) : 0 < 2 * m / a + k * a ^ 2 / 3 - 1 := by
  have e : 2 * m / a + k * a ^ 2 / 3 - 1 = (2 * m + k * a ^ 3 / 3 - a) / a := by field_simp; ring
  rw [e]; apply div_pos _ ha
  have t : 0 ≤ (a - 3 * m) ^ 2 * (a + 6 * m) := by positivity
  have u : a ^ 3 < 9 * m ^ 2 * k * a ^ 3 := by have := pow_pos ha 3; nlinarith
  have w : 0 < 27 * m ^ 2 * (2 * m + k * a ^ 3 / 3 - a) := by nlinarith
  exact (pos_iff_pos_of_mul_pos w).1 (by positivity)
/-- **12. When it must.** With 9 m² k < 1 it can never get past a = 3 m: the speed² there would be less than nothing. -/
theorem falls_back (m k : ℝ) (hm : 0 < m) (h : 9 * m ^ 2 * k < 1) : 2 * m / (3 * m) + k * (3 * m) ^ 2 / 3 - 1 < 0 := by
  rw [show 2 * m / (3 * m) = 2 / 3 by field_simp; ring]; nlinarith
/-! ## After a review: the floor on the net itself -/
/-- **13. The floor on a closed net of equal cells.** At rest the rule for the ticks reads: A l - M - L B l³, with A l = length × gap of all edges, M the matter, B l³ the content, L = what an empty cell holds. The net can grow past the size l only if that is less than nothing. With 27 B M² L > 4 A³ it is so at every size. -/
theorem net_goes_on (A B M L l : ℝ) (hA : 0 < A) (hM : 0 < M) (hl : 0 < l) (h : 4 * A ^ 3 < 27 * B * M ^ 2 * L) : A * l - M - L * B * l ^ 3 < 0 := by
  have t : 0 ≤ (2 * A * l - 3 * M) ^ 2 * (A * l + 3 * M) := by positivity
  have u : 4 * A ^ 3 * l ^ 3 < 27 * B * M ^ 2 * L * l ^ 3 := by have := pow_pos hl 3; gcongr
  have w : 0 < 27 * M ^ 2 * -(A * l - M - L * B * l ^ 3) := by nlinarith
  have := (pos_iff_pos_of_mul_pos w).1 (by positivity); linarith
/-- **14. Below the floor it stops.** At l = 3 M / (2 A) the rule is more than nothing, so the net cannot get past that size. -/
theorem net_stops (A B M L : ℝ) (hA : 0 < A) (hM : 0 < M) (h : 27 * B * M ^ 2 * L < 4 * A ^ 3) : 0 < A * (3 * M / (2 * A)) - M - L * B * (3 * M / (2 * A)) ^ 3 := by
  have e : A * (3 * M / (2 * A)) - M - L * B * (3 * M / (2 * A)) ^ 3 = M * (4 * A ^ 3 - 27 * B * M ^ 2 * L) / (8 * A ^ 3) := by field_simp; ring
  rw [e]; apply div_pos (mul_pos hM (by linarith)) (by positivity)
end Loss
#print axioms Loss.run_back
#print axioms Loss.cannot_tell
#print axioms Loss.all_of_it_out_here
#print axioms Loss.not_yet
#print axioms Loss.one_number
#print axioms Loss.met_once
#print axioms Loss.most_room
#print axioms Loss.never_back
#print axioms Loss.falls_back
#print axioms Loss.net_goes_on
#print axioms Loss.net_stops
