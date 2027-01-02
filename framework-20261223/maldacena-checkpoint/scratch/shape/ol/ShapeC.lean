import ShapeA
import ShapeB
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {w P R : M → ℝ}

/-! ## The edge: flat -/
/-- some direction among the meanings that are made has length nothing -/
def Flat (F : Frame M) (P : M → ℝ) : Prop := ∃ z : M → ℝ, (∀ m, P m = 0 → z m = 0) ∧ (∃ m, z m ≠ 0) ∧ E F P z = 0
theorem finite_mono {w' : M → ℝ} (hw : ∀ m, 0 ≤ w m) (h : ∀ m, w m ≤ w' m) (f : Finite F w') : Finite F w := by
  obtain ⟨C, hC⟩ := f
  have : ∀ d m, W F w d m ≤ W F w' d m := by
    intro d; induction d with
    | zero => intro m; rw [W_zero, W_zero]; exact h m
    | succ d ih => intro m; rw [W_succ, W_succ]; exact add_le_add (h m) (Q_mono (W_nonneg hw d) ih m)
  exact ⟨C, fun d m => le_trans (this d m) (hC d m)⟩
/-- **At a flat shape no larger start is finite.** -/
theorem flat_edge (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (fl : Flat F P) {r : ℝ} (hr : 1 < r) : ¬ Finite F fun m => r * w m := by
  intro f
  have hr0 : ∀ m, 0 ≤ r * w m := fun m => mul_nonneg (by linarith) (hw m)
  obtain ⟨R, u⟩ := total_of_finite hr0 f
  have P0 := t.nonneg hw
  have big : ∀ d m, r * W F w d m ≤ W F (fun m => r * w m) d m := by
    intro d; induction d with
    | zero => intro m; rw [W_zero, W_zero]
    | succ d ih =>
      intro m; rw [W_succ, W_succ, mul_add]; refine add_le_add_left ?_ _
      have := Q_mono (F := F) (P := fun m => r * W F w d m) (fun m => mul_nonneg (by linarith) (W_nonneg hw d m)) ih m
      rw [Q_scale] at this; refine le_trans (mul_le_mul_of_nonneg_right ?_ (Q_nonneg (W_nonneg hw d) m)) this; nlinarith
  have RP : ∀ m, r * P m ≤ R m := fun m => le_of_tendsto_of_tendsto' ((t m).const_mul r) (u m) fun d => big d m
  obtain ⟨z, sup, ⟨k, hk⟩, e⟩ := fl
  let a : M → ℝ := fun m => |z m|
  have sa : ∀ m, P m = 0 → a m = 0 := fun m h => by show |z m| = 0; rw [sup m h, abs_zero]
  have ea : E F P a ≤ 0 := by
    rw [← e]; unfold E
    have h1 : ∑ m, a m ^ 2 = ∑ m, z m ^ 2 := sum_congr rfl fun m _ => sq_abs _
    have h2 : ∑ m, ∑ n, K F P m n * (z m * z n) ≤ ∑ m, ∑ n, K F P m n * (a m * a n) := sum_le_sum fun m _ => sum_le_sum fun n _ =>
      mul_le_mul_of_nonneg_left (by show z m * z n ≤ |z m| * |z n|; rw [← abs_mul]; exact le_abs_self _) (K_nonneg P0 m n)
    linarith
  have ra : 0 ≤ E F R a := total_shape hr0 u a fun m h => sa m (by have := RP m; have := P0 m; rw [h] at *; nlinarith)
  have cmp : r * ∑ m, ∑ n, K F P m n * (a m * a n) ≤ ∑ m, ∑ n, K F R m n * (a m * a n) := by
    rw [mul_sum]; refine sum_le_sum fun m _ => ?_; rw [mul_sum]; refine sum_le_sum fun n _ => ?_
    rw [← mul_assoc]; refine mul_le_mul_of_nonneg_right ?_ (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    unfold K; split_ifs; exacts [by have := RP (m + n); linarith, by rw [mul_zero]]
  have pos : 0 < ∑ m, a m ^ 2 := sum_pos' (fun m _ => sq_nonneg _) ⟨k, mem_univ k, by have : 0 < |z k| := abs_pos.2 hk; show 0 < |z k| ^ 2; positivity⟩
  unfold E at ea ra; nlinarith
/-- **At a shape that is not flat, some larger start is still finite.** -/
theorem curved_inside (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (nf : ¬ Flat F P) : ∃ r, 1 < r ∧ Finite F fun m => r * w m := by
  classical
  have P0 := t.nonneg hw
  have sh := total_shape hw t
  let cut : (M → ℝ) → M → ℝ := fun z m => if P m = 0 then 0 else z m
  let k : M → M → ℝ := fun m n => if P m = 0 ∨ P n = 0 then 0 else K F P m n
  have k0 : ∀ m n, 0 ≤ k m n := fun m n => by show 0 ≤ ite _ _ _; split_ifs; exacts [le_rfl, K_nonneg P0 m n]
  have form : ∀ z : M → ℝ, ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) = (∑ m, if P m = 0 then z m ^ 2 else 0) + E F P (cut z) := by
    intro z; unfold E
    have h1 : ∑ m, z m ^ 2 = (∑ m, if P m = 0 then z m ^ 2 else 0) + ∑ m, cut z m ^ 2 := by
      rw [← sum_add_distrib]; refine sum_congr rfl fun m _ => ?_; show _ = _ + (ite _ _ _) ^ 2; split_ifs <;> simp
    have h2 : ∑ m, ∑ n, k m n * (z m * z n) = ∑ m, ∑ n, K F P m n * (cut z m * cut z n) := by
      refine sum_congr rfl fun m _ => sum_congr rfl fun n _ => ?_
      show (ite _ _ _) * _ = _ * ((ite _ _ _) * (ite _ _ _))
      by_cases a : P m = 0 <;> by_cases b : P n = 0 <;> simp [a, b]
    rw [h1, h2]; ring
  have cs : ∀ z : M → ℝ, ∀ m, P m = 0 → cut z m = 0 := fun z m h => if_pos h
  have nn : ∀ z : M → ℝ, 0 ≤ ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) := fun z => by
    rw [form]; exact add_nonneg (sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]) (sh _ (cs z))
  have pd : ∀ z : M → ℝ, ∑ m, z m ^ 2 - ∑ m, ∑ n, k m n * (z m * z n) ≤ 0 → ∀ m, z m = 0 := by
    intro z hz; by_contra h; push_neg at h; obtain ⟨m, hm⟩ := h
    have a0 : 0 ≤ ∑ m, (if P m = 0 then z m ^ 2 else 0) := sum_nonneg fun m _ => by split_ifs; exacts [sq_nonneg _, le_rfl]
    rw [form] at hz; have := sh _ (cs z)
    by_cases p : P m = 0
    · have : (if P m = 0 then z m ^ 2 else 0) ≤ ∑ m, (if P m = 0 then z m ^ 2 else 0) := single_le_sum (f := fun m => if P m = 0 then z m ^ 2 else 0) (fun m _ => by dsimp only; split_ifs; exacts [sq_nonneg _, le_rfl]) (mem_univ m)
      rw [if_pos p] at this; have : 0 < z m ^ 2 := by positivity
      linarith
    · exact nf ⟨cut z, cs z, ⟨m, by show ite _ _ _ ≠ _; rwa [if_neg p]⟩, by linarith⟩
  -- v with v - k v = 1 on what is made
  let L : (M → ℝ) →ₗ[ℝ] (M → ℝ) := { toFun := fun v m => v m - ∑ n, k m n * v n, map_add' := fun u v => by ext m; simp [mul_add, sum_add_distrib]; ring, map_smul' := fun c v => by ext m; simp [mul_sum, mul_sub]; exact sum_congr rfl fun n _ => by ring }
  have pair : ∀ z v : M → ℝ, ∑ m, z m * L v m = ∑ m, z m * v m - ∑ m, ∑ n, k m n * (z m * v n) := by
    intro z v; rw [← sum_sub_distrib]; refine sum_congr rfl fun m _ => ?_
    show z m * (v m - ∑ n, k m n * v n) = _; rw [mul_sub, mul_sum]; congr 1; exact sum_congr rfl fun n _ => by ring
  have inj : Function.Injective L := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']; intro v hv
    ext m; refine pd v (le_of_eq ?_) m
    have := pair v v; rw [hv] at this; simp only [Pi.zero_apply, mul_zero, sum_const_zero] at this; rw [this]; congr 1; exact sum_congr rfl fun m _ => sq _
  obtain ⟨v, hv⟩ := (LinearMap.injective_iff_surjective.1 inj) fun m => if P m = 0 then 0 else 1
  have hv : ∀ m, v m - ∑ n, k m n * v n = if P m = 0 then 0 else 1 := fun m => congrFun hv m
  have v0 : ∀ m, 0 ≤ v m := by
    let n' : M → ℝ := fun m => max (-v m) 0
    have np : ∀ m, 0 ≤ n' m := fun m => le_max_right _ _
    have : ∀ m, n' m = 0 := by
      refine pd n' ?_
      have h1 : 0 ≤ ∑ m, n' m * L v m := sum_nonneg fun m _ => mul_nonneg (np m) (by show 0 ≤ v m - ∑ n, k m n * v n; rw [hv]; split_ifs <;> norm_num)
      rw [pair] at h1
      have h2 : ∑ m, n' m * v m = - ∑ m, n' m ^ 2 := by
        rw [← sum_neg_distrib]; refine sum_congr rfl fun m _ => ?_
        show max (-v m) 0 * v m = -(max (-v m) 0) ^ 2
        rcases le_total (-v m) 0 with h | h
        · rw [max_eq_right h]; ring
        · rw [max_eq_left h]; ring
      have h3 : - ∑ m, ∑ n, k m n * (n' m * v n) ≤ ∑ m, ∑ n, k m n * (n' m * n' n) := by
        rw [← sum_neg_distrib]; refine sum_le_sum fun m _ => ?_; rw [← sum_neg_distrib]; refine sum_le_sum fun n _ => ?_
        have : -v n ≤ n' n := le_max_left _ _
        have := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left this (np m)) (k0 m n)
        linarith
      linarith
    intro m; have h := this m; have : -v m ≤ n' m := le_max_left _ _; linarith
  have vz : ∀ m, P m = 0 → v m = 0 := by
    intro m h; have := hv m; rw [if_pos h] at this
    have z : ∑ n, k m n * v n = 0 := sum_eq_zero fun n _ => by show ite _ _ _ * _ = _; rw [if_pos (Or.inl h), zero_mul]
    linarith
  -- a little more than P still bounds a little larger start
  obtain ⟨C, C0, hC⟩ : ∃ C : ℝ, 0 ≤ C ∧ ∀ m, Q F v m ≤ C ∧ w m ≤ C :=
    ⟨∑ m, (Q F v m + w m), sum_nonneg fun m _ => add_nonneg (Q_nonneg v0 m) (hw m), fun m => by
      have h := single_le_sum (f := fun m => Q F v m + w m) (fun m _ => add_nonneg (Q_nonneg v0 m) (hw m)) (mem_univ m)
      have h : Q F v m + w m ≤ ∑ m, (Q F v m + w m) := h
      have := hw m; have := Q_nonneg (F := F) v0 m; constructor <;> linarith⟩
  let ε : ℝ := 1 / (2 * (C + 1))
  have ε0 : 0 < ε := by positivity
  have εC : ε * C ≤ 1 / 2 := by
    show 1 / (2 * (C + 1)) * C ≤ 1 / 2; rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  let R : M → ℝ := fun m => P m + ε * v m
  have R0 : ∀ m, 0 ≤ R m := fun m => add_nonneg (P0 m) (mul_nonneg ε0.le (v0 m))
  have ex : ∀ m, Q F R m = Q F P m + ε * ∑ n, K F P m n * v n + ε ^ 2 * Q F v m := by
    intro m
    have h : ∑ n, (if F.B m n = 1 then P n * v (m + n) else 0) = ∑ n, if F.B m n = 1 then P (m + n) * v n else 0 := by
      rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_; rw [F.add, F.self, zero_add, back F]
    have e : Q F R m = Q F P m + ε * (∑ n, (if F.B m n = 1 then P n * v (m + n) else 0) + ∑ n, if F.B m n = 1 then P (m + n) * v n else 0) + ε ^ 2 * Q F v m := by
      unfold Q; rw [mul_add, mul_sum, mul_sum, mul_sum, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
      refine sum_congr rfl fun n _ => ?_
      split_ifs
      · show (P n + ε * v n) * (P (m + n) + ε * v (m + n)) = _; ring
      · ring
    rw [e, h, ← two_mul, mul_sum (s := univ) (a := (2 : ℝ))]; congr 3; refine sum_congr rfl fun n _ => ?_; unfold K; split_ifs <;> ring
  refine ⟨1 + ε ^ 2, by nlinarith [sq_pos_of_pos ε0], ⟨∑ m, R m, fun d m => le_trans (W_le (F := F) (fun m => mul_nonneg (by positivity) (hw m)) R0 (fun m => ?_) d m) (single_le_sum (fun n _ => R0 n) (mem_univ m))⟩⟩
  by_cases p : P m = 0
  · -- nothing of that meaning is made
    have s := t.solves m; rw [p] at s
    have w0 : w m = 0 := le_antisymm (by have := Q_nonneg (F := F) P0 m; linarith) (hw m)
    have q0 : Q F P m = 0 := by linarith
    have zero : ∀ n, F.B m n = 1 → P n * P (m + n) = 0 := fun n b => by
      have := (sum_eq_zero_iff_of_nonneg fun n _ => by split_ifs; exacts [mul_nonneg (P0 _) (P0 _), le_rfl]).1 q0 n (mem_univ n); rwa [if_pos b] at this
    have : Q F R m = 0 := sum_eq_zero fun n _ => by
      split_ifs with b
      · show (P n + ε * v n) * (P (m + n) + ε * v (m + n)) = 0
        rcases mul_eq_zero.1 (zero n b) with h | h <;> rw [h, vz _ h] <;> ring
      · rfl
    rw [this, w0]; have := R0 m; linarith
  · have e1 : ∑ n, k m n * v n = ∑ n, K F P m n * v n := sum_congr rfl fun n _ => by
      show ite _ _ _ * _ = _; by_cases h : P n = 0
      · rw [vz n h, mul_zero, mul_zero]
      · rw [if_neg (by tauto)]
    have h := hv m; rw [if_neg p, e1] at h
    have s := t.solves m; have c := hC m
    rw [ex, show ∑ n, K F P m n * v n = v m - 1 by linarith]
    show (1 + ε ^ 2) * w m + (Q F P m + ε * (v m - 1) + ε ^ 2 * Q F v m) ≤ P m + ε * v m
    have b1 : ε ^ 2 * w m ≤ ε * (1 / 2) := by
      have := mul_le_mul_of_nonneg_left c.2 ε0.le; have : ε * (ε * w m) ≤ ε * (1 / 2) := mul_le_mul_of_nonneg_left (by linarith) ε0.le
      calc _ = ε * (ε * w m) := by ring
        _ ≤ _ := this
    have b2 : ε ^ 2 * Q F v m ≤ ε * (1 / 2) := by
      have := mul_le_mul_of_nonneg_left c.1 ε0.le; have : ε * (ε * Q F v m) ≤ ε * (1 / 2) := mul_le_mul_of_nonneg_left (by linarith) ε0.le
      calc _ = ε * (ε * Q F v m) := by ring
        _ ≤ _ := this
    nlinarith
/-- **The count runs away exactly where its shape is flat.** Every frame, every start. -/
theorem edge_iff_flat (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) : (∀ r, 1 < r → ¬ Finite F fun m => r * w m) ↔ Flat F P := by
  constructor
  · intro h; by_contra nf; obtain ⟨r, hr, f⟩ := curved_inside hw t nf; exact h r hr f
  · intro fl r hr; exact flat_edge hw t fl hr
end Shape
