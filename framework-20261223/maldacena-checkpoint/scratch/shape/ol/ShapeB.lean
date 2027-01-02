import ShapeA
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shape
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M] {F : Frame M} {w P R : M → ℝ}

/-! ## The shape -/
/-- how much of m comes from n: twice what stands across, if m and n are other -/
def K (F : Frame M) (P : M → ℝ) (m n : M) : ℝ := if F.B m n = 1 then 2 * P (m + n) else 0
/-- the shape of P, as a square form: 1 for a meaning with itself, 0 for two that are silent, and - 2 P(m + n) for two that are other -/
def E (F : Frame M) (P z : M → ℝ) : ℝ := ∑ m, z m ^ 2 - ∑ m, ∑ n, K F P m n * (z m * z n)
theorem K_symm (P : M → ℝ) (m n : M) : K F P m n = K F P n m := by unfold K; rw [F.symm m n, add_comm m n]
theorem K_nonneg (h : ∀ m, 0 ≤ P m) (m n : M) : 0 ≤ K F P m n := by unfold K; split_ifs; exacts [mul_nonneg zero_le_two (h _), le_rfl]
theorem K_mono (h : ∀ m, P m ≤ R m) (m n : M) : K F P m n ≤ K F R m n := by unfold K; split_ifs; exacts [mul_le_mul_of_nonneg_left (h _) zero_le_two, le_rfl]
theorem flip (F : Frame M) (f : M → ℝ) (m : M) : ∑ n, f n = ∑ n, f (m + n) :=
  (Function.Involutive.bijective (f := fun n => m + n) (fun n => back F m n)).sum_comp f |>.symm
/-- the difference of two values of the equation is linear in the difference, through the middle of the two -/
theorem Q_sub (P R : M → ℝ) (m : M) : Q F P m - Q F R m = ∑ n, if F.B m n = 1 then (P (m + n) + R (m + n)) * (P n - R n) else 0 := by
  have h : ∑ n, (if F.B m n = 1 then P n * R (m + n) else 0) = ∑ n, if F.B m n = 1 then R n * P (m + n) else 0 := by
    rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_
    rw [F.add, F.self, zero_add, back F]; split_ifs <;> ring
  have e : ∑ n, (if F.B m n = 1 then (P (m + n) + R (m + n)) * (P n - R n) else 0) = (Q F P m - Q F R m) + (∑ n, (if F.B m n = 1 then P n * R (m + n) else 0) - ∑ n, if F.B m n = 1 then R n * P (m + n) else 0) := by
    unfold Q; rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
  rw [e, h, sub_self, add_zero]
/-- a weight v that K does not enlarge makes the form nonnegative wherever v is positive -/
theorem form_nonneg {v z : M → ℝ} (hP : ∀ m, 0 ≤ P m) (hv : ∀ m, 0 ≤ v m) (sup : ∀ m, v m = 0 → z m = 0) (le : ∀ m, ∑ n, K F P m n * v n ≤ v m) : 0 ≤ E F P z := by
  have one : ∀ m n, K F P m n * (z m * z n) ≤ (K F P m n * v n) * (z m ^ 2 / v m) / 2 + (K F P n m * v m) * (z n ^ 2 / v n) / 2 := by
    intro m n; rw [K_symm P n m]
    have k := K_nonneg (F := F) hP m n
    rcases (hv m).eq_or_lt with h | h
    · rw [sup m h.symm]; simp only [zero_mul, mul_zero]
      have : 0 ≤ K F P m n * v m * (z n ^ 2 / v n) := mul_nonneg (mul_nonneg k (hv m)) (div_nonneg (sq_nonneg _) (hv n))
      have : 0 ≤ K F P m n * v n * (0 ^ 2 / v m) := mul_nonneg (mul_nonneg k (hv n)) (div_nonneg (sq_nonneg _) (hv m))
      linarith
    rcases (hv n).eq_or_lt with h' | h'
    · rw [sup n h'.symm]; simp only [zero_mul, mul_zero]
      have : 0 ≤ K F P m n * v m * (0 ^ 2 / v n) := mul_nonneg (mul_nonneg k (hv m)) (div_nonneg (sq_nonneg _) (hv n))
      have : 0 ≤ K F P m n * v n * (z m ^ 2 / v m) := mul_nonneg (mul_nonneg k (hv n)) (div_nonneg (sq_nonneg _) (hv m))
      linarith
    have key : z m * z n ≤ (v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2 := by
      have e : (v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2 - z m * z n = (v n * z m - v m * z n) ^ 2 / (2 * v m * v n) := by field_simp; ring
      have : 0 ≤ (v n * z m - v m * z n) ^ 2 / (2 * v m * v n) := by positivity
      linarith
    calc _ ≤ K F P m n * ((v n * (z m ^ 2 / v m) + v m * (z n ^ 2 / v n)) / 2) := mul_le_mul_of_nonneg_left key k
      _ = _ := by ring
  have half : ∑ m, ∑ n, (K F P m n * v n) * (z m ^ 2 / v m) / 2 ≤ (∑ m, z m ^ 2) / 2 := by
    rw [sum_div]; refine sum_le_sum fun m _ => ?_
    rw [← sum_div, ← sum_mul]
    rcases (hv m).eq_or_lt with h | h
    · rw [sup m h.symm]; simp
    · have : (∑ n, K F P m n * v n) * (z m ^ 2 / v m) ≤ v m * (z m ^ 2 / v m) := mul_le_mul_of_nonneg_right (le m) (by positivity)
      rw [mul_div_cancel₀ _ h.ne'] at this; linarith
  have half' : ∑ m, ∑ n, (K F P n m * v m) * (z n ^ 2 / v n) / 2 ≤ (∑ m, z m ^ 2) / 2 := by rw [sum_comm]; exact half
  have : ∑ m, ∑ n, K F P m n * (z m * z n) ≤ ∑ m, ∑ n, ((K F P m n * v n) * (z m ^ 2 / v m) / 2 + (K F P n m * v m) * (z n ^ 2 / v n) / 2) := sum_le_sum fun m _ => sum_le_sum fun n _ => one m n
  simp only [sum_add_distrib] at this
  unfold E; linarith
theorem W_cont (w : M → ℝ) : ∀ d m, Continuous fun r : ℝ => W F (fun m => r * w m) d m
  | 0, m => by simp only [W_zero]; exact continuous_id.mul continuous_const
  | d + 1, m => by
    simp only [W_succ]; refine (continuous_id.mul continuous_const).add (continuous_finset_sum _ fun n _ => ?_)
    split_ifs; exacts [(W_cont w d n).mul (W_cont w d (m + n)), continuous_const]
theorem E_cont {X : Type*} [TopologicalSpace X] {f : X → M → ℝ} (h : ∀ m, Continuous fun x => f x m) (z : M → ℝ) : Continuous fun x => E F (f x) z := by
  unfold E; refine continuous_const.sub (continuous_finset_sum _ fun m _ => continuous_finset_sum _ fun n _ => ?_)
  unfold K; split_ifs; exacts [(continuous_const.mul (h _)).mul continuous_const, continuous_const.mul continuous_const]
theorem Q_scale (r : ℝ) (P : M → ℝ) (m : M) : Q F (fun m => r * P m) m = r ^ 2 * Q F P m := by
  unfold Q; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
theorem W_scale (hw : ∀ m, 0 ≤ w m) {r : ℝ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : ∀ d m, W F (fun m => r * w m) d m ≤ r * W F w d m
  | 0, m => by simp only [W_zero]; exact le_rfl
  | d + 1, m => by
    rw [W_succ, W_succ, mul_add]; refine add_le_add_left ?_ _
    have := Q_mono (F := F) (W_nonneg (F := F) (fun m => mul_nonneg h0 (hw m)) d) (W_scale hw h0 h1 d) m
    rw [Q_scale] at this
    refine le_trans this (mul_le_mul_of_nonneg_right ?_ (Q_nonneg (W_nonneg hw d) m)); nlinarith
/-- **The count makes a shape.** Among the meanings that are made, the form is never negative. -/
theorem total_shape (hw : ∀ m, 0 ≤ w m) (t : IsTotal F w P) (z : M → ℝ) (sup : ∀ m, P m = 0 → z m = 0) : 0 ≤ E F P z := by
  -- first for a slightly smaller start and a bounded depth
  have small : ∀ d, ∀ r ∈ Set.Ico (0 : ℝ) 1, 0 ≤ E F (fun m => W F (fun m => r * w m) d m) z := by
    rintro d r ⟨h0, h1⟩
    have hr : ∀ m, 0 ≤ r * w m := fun m => mul_nonneg h0 (hw m)
    have lt : ∀ d m, W F (fun m => r * w m) d m ≤ r * P m := fun d m => le_trans (W_scale hw h0 h1.le d m) (mul_le_mul_of_nonneg_left (t.ge hw d m) h0)
    have pn := t.nonneg hw
    refine form_nonneg (v := fun m => P m - W F (fun m => r * w m) (d + 1) m) (W_nonneg hr d) (fun m => ?_) (fun m hm => sup m ?_) fun m => ?_
    · have := lt (d + 1) m; have := pn m; show 0 ≤ _ - _; nlinarith
    · have := lt (d + 1) m; have := pn m; have hm : P m - W F (fun m => r * w m) (d + 1) m = 0 := hm; nlinarith
    · have e : P m - W F (fun m => r * w m) (d + 1) m = (1 - r) * w m + ∑ n, if F.B m n = 1 then (P (m + n) + W F (fun m => r * w m) d (m + n)) * (P n - W F (fun m => r * w m) d n) else 0 := by
        rw [← Q_sub, W_succ]; have := t.solves m; linarith
      show _ ≤ P m - W F (fun m => r * w m) (d + 1) m
      rw [e]; refine le_trans (sum_le_sum fun n _ => ?_) (le_add_of_nonneg_left (mul_nonneg (by linarith) (hw m)))
      unfold K; split_ifs
      · have a1 := lt d (m + n); have a2 := pn (m + n); have a3 := W_step (F := F) hr d n; have a4 := W_nonneg (F := F) hr d (m + n); have a5 := lt (d + 1) n; have a6 := pn n
        have : W F (fun m => r * w m) d (m + n) ≤ P (m + n) := by nlinarith
        have : 0 ≤ P n - W F (fun m => r * w m) (d + 1) n := by nlinarith
        refine mul_le_mul (by linarith) (by show P n - W F (fun m => r * w m) (d + 1) n ≤ _; linarith) this (by linarith)
      · rw [zero_mul]
  have one : ∀ d, 0 ≤ E F (W F w d) z := by
    intro d
    have cl : IsClosed {r : ℝ | 0 ≤ E F (fun m => W F (fun m => r * w m) d m) z} := isClosed_le continuous_const (E_cont (fun m => W_cont w d m) z)
    have : (1 : ℝ) ∈ closure (Set.Ico (0 : ℝ) 1) := by rw [closure_Ico zero_ne_one]; exact ⟨zero_le_one, le_rfl⟩
    have := cl.closure_subset_iff.2 (small d) this
    simpa only [Set.mem_setOf_eq, one_mul] using this
  have lim : Tendsto (fun d => E F (W F w d) z) atTop (𝓝 (E F P z)) := by
    unfold E; refine tendsto_const_nhds.sub (tendsto_finset_sum _ fun m _ => tendsto_finset_sum _ fun n _ => ?_)
    unfold K; split_ifs; exacts [((t _).const_mul 2).mul_const _, tendsto_const_nhds]
  exact ge_of_tendsto' lim one
/-- **The shape says which solution is the count.** A nonnegative solution of the equation whose form is never negative on what it holds is the total. -/
theorem shape_total (hw : ∀ m, 0 ≤ w m) (h0 : ∀ m, 0 ≤ P m) (eq : ∀ m, P m = w m + Q F P m) (sh : ∀ z : M → ℝ, (∀ m, P m = 0 → z m = 0) → 0 ≤ E F P z) : IsTotal F w P := by
  have le := W_le (F := F) hw h0 fun m => (eq m).ge
  obtain ⟨X, t⟩ := total_of_finite (F := F) hw ⟨∑ m, P m, fun d m => le_trans (le d m) (single_le_sum (fun n _ => h0 n) (mem_univ m))⟩
  have XP : ∀ m, X m ≤ P m := fun m => le_of_tendsto' (t m) fun d => le d m
  have X0 := t.nonneg hw
  let δ : M → ℝ := fun m => P m - X m
  have δ0 : ∀ m, 0 ≤ δ m := fun m => sub_nonneg.2 (XP m)
  have δe : ∀ m, δ m = ∑ n, if F.B m n = 1 then (P (m + n) + X (m + n)) * δ n else 0 := by
    intro m; rw [← Q_sub]; have := eq m; have := t.solves m; show P m - X m = _; linarith
  have e : E F P δ = - ∑ m, ∑ n, if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0 := by
    have : ∑ m, δ m ^ 2 = ∑ m, ∑ n, if F.B m n = 1 then (P (m + n) + X (m + n)) * (δ m * δ n) else 0 := by
      refine sum_congr rfl fun m _ => ?_
      rw [sq]; nth_rewrite 2 [δe m]; rw [mul_sum]; refine sum_congr rfl fun n _ => ?_; split_ifs <;> ring
    unfold E; rw [this, ← sum_sub_distrib, ← sum_neg_distrib]; refine sum_congr rfl fun m _ => ?_
    rw [← sum_sub_distrib, ← sum_neg_distrib]; refine sum_congr rfl fun n _ => ?_
    unfold K; split_ifs
    · show _ = -((P (m + n) - X (m + n)) * _); ring
    · ring
  have pos : ∀ m n, 0 ≤ if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0 := fun m n => by split_ifs; exacts [mul_nonneg (δ0 _) (mul_nonneg (δ0 _) (δ0 _)), le_rfl]
  have s0 : ∑ m, ∑ n, (if F.B m n = 1 then δ (m + n) * (δ m * δ n) else 0) = 0 :=
    le_antisymm (by have := sh δ fun m hm => by have := X0 m; have := XP m; show P m - X m = 0; linarith
                    rw [e] at this; linarith) (sum_nonneg fun m _ => sum_nonneg fun n _ => pos m n)
  have z0 : ∀ m n, F.B m n = 1 → δ (m + n) * (δ m * δ n) = 0 := by
    intro m n b
    have h1 := (sum_eq_zero_iff_of_nonneg fun m _ => sum_nonneg fun n _ => pos m n).1 s0 m (mem_univ m)
    have h2 := (sum_eq_zero_iff_of_nonneg fun n _ => pos m n).1 h1 n (mem_univ n)
    rwa [if_pos b] at h2
  have all : ∀ m, δ m = 0 := by
    intro m; by_contra ne
    have hm : 0 < δ m := lt_of_le_of_ne (δ0 m) (Ne.symm ne)
    obtain ⟨n, _, hn⟩ : ∃ n ∈ univ, (if F.B m n = 1 then (P (m + n) + X (m + n)) * δ n else 0) ≠ 0 := by
      by_contra h; push_neg at h; exact ne ((δe m).trans (sum_eq_zero h))
    have b : F.B m n = 1 := by by_contra h; rw [if_neg h] at hn; exact hn rfl
    rw [if_pos b] at hn
    have hn' : 0 < δ n := lt_of_le_of_ne (δ0 n) (Ne.symm (right_ne_zero_of_mul hn))
    have hs : 0 < δ (m + n) := by
      rw [δe (m + n)]
      have term : (if F.B (m + n) m = 1 then (P (m + n + m) + X (m + n + m)) * δ m else 0) ≤ ∑ k, if F.B (m + n) k = 1 then (P (m + n + k) + X (m + n + k)) * δ k else 0 :=
        single_le_sum (f := fun k => if F.B (m + n) k = 1 then (P (m + n + k) + X (m + n + k)) * δ k else 0) (fun k _ => by dsimp only; split_ifs; exacts [mul_nonneg (add_nonneg (h0 _) (X0 _)) (δ0 _), le_rfl]) (mem_univ m)
      refine lt_of_lt_of_le ?_ term
      rw [if_pos (by rw [B_add' F, F.self, zero_add, F.symm]; exact b), add_comm (m + n) m, back F]
      have : δ n ≤ P n := by have := X0 n; show P n - X n ≤ _; linarith
      exact mul_pos (by have := X0 n; linarith) hm
    have := z0 m n b; have : 0 < δ (m + n) * (δ m * δ n) := mul_pos hs (mul_pos hm hn'); linarith
  intro m; have := all m; have : P m = X m := by have h : P m - X m = 0 := all m; linarith
  rw [this]; exact t m
/-- **Finite exactly when there is a shape,** and then the shape is the count. Every frame, every start. -/
theorem finite_iff_shape (hw : ∀ m, 0 ≤ w m) : Finite F w ↔ ∃ P : M → ℝ, (∀ m, 0 ≤ P m) ∧ (∀ m, P m = w m + Q F P m) ∧ ∀ z : M → ℝ, (∀ m, P m = 0 → z m = 0) → 0 ≤ E F P z := by
  constructor
  · intro h; obtain ⟨P, t⟩ := total_of_finite hw h; exact ⟨P, t.nonneg hw, t.solves, total_shape hw t⟩
  · rintro ⟨P, h0, eq, sh⟩; exact (shape_total hw h0 eq sh).finite hw
end Shape
