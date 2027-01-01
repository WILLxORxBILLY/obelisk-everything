import Mathlib
/-! # Readers as shares. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 88, third part.
V: the meanings. T v: what v does when it acts (a shuffle). A layer of things is known by its shares: which part of it means v. The next layer is made when makers with shares s act on things with shares p. The number on a link is the share of the readers that tell its ends apart. No bound below names the number of meanings. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Shares
variable {V : Type*} [Fintype V] [DecidableEq V] (T : V → Equiv.Perm V)
def Share (p : V → ℝ) : Prop := (∀ v, 0 ≤ p v) ∧ ∑ v, p v = 1
/-- how far two layers are from each other: the news -/
def news (p q : V → ℝ) : ℝ := ∑ v, |p v - q v|
def layer (s p : V → ℝ) : V → ℝ := fun w => ∑ v, s v * p ((T v).symm w)
theorem layer_share (s p : V → ℝ) (hs : Share s) (hp : Share p) : Share (layer T s p) := by
  refine ⟨fun w => sum_nonneg fun v _ => mul_nonneg (hs.1 v) (hp.1 _), ?_⟩
  simp only [layer]; rw [sum_comm]
  have : ∀ v, ∑ w, s v * p ((T v).symm w) = s v := fun v => by rw [← mul_sum, Equiv.sum_comp (T v).symm p, hp.2, mul_one]
  rw [sum_congr rfl fun v _ => this v, hs.2]
/-- **1. One layer more adds no more news than its makers bring.** -/
theorem layer_news (s s' p p' : V → ℝ) (hs : Share s') (hp : Share p) : news (layer T s p) (layer T s' p') ≤ news s s' + news p p' := by
  have a : ∀ w, |layer T s p w - layer T s' p' w| ≤ ∑ v, (|s v - s' v| * p ((T v).symm w) + s' v * |p ((T v).symm w) - p' ((T v).symm w)|) := fun w => by
    simp only [layer]; rw [← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun v _ => ?_)
    have e : s v * p ((T v).symm w) - s' v * p' ((T v).symm w) = (s v - s' v) * p ((T v).symm w) + s' v * (p ((T v).symm w) - p' ((T v).symm w)) := by ring
    rw [e]; refine (abs_add _ _).trans (le_of_eq ?_)
    rw [abs_mul, abs_mul, abs_of_nonneg (hp.1 _), abs_of_nonneg (hs.1 _)]
  refine (sum_le_sum fun w _ => a w).trans (le_of_eq ?_)
  rw [sum_comm]; simp only [sum_add_distrib, news]; congr 1
  · refine sum_congr rfl fun v _ => ?_; rw [← mul_sum, Equiv.sum_comp (T v).symm p, hp.2, mul_one]
  · have : ∀ v, ∑ w, s' v * |p ((T v).symm w) - p' ((T v).symm w)| = s' v * news p p' := fun v => by rw [← mul_sum, Equiv.sum_comp (T v).symm fun x => |p x - p' x|]; rfl
    rw [sum_congr rfl fun v _ => this v, ← sum_mul, hs.2, one_mul]; rfl
/-- **2. So news grows at most like a line, never by a factor.** Two worlds, with and without the news: at most e apart in the first layer and in the makers of each layer. After t layers they are at most (t + 1) e apart. Any makers, other ones at each layer; any start, full or not. -/
theorem at_most_a_line (s s' p p' : ℕ → V → ℝ) (hs : ∀ t, Share (s t)) (hs' : ∀ t, Share (s' t)) (h0 : Share (p 0)) (m : ∀ t, p (t+1) = layer T (s t) (p t)) (m' : ∀ t, p' (t+1) = layer T (s' t) (p' t)) (e : ℝ) (e0 : news (p 0) (p' 0) ≤ e) (es : ∀ t, news (s t) (s' t) ≤ e) (t : ℕ) : news (p t) (p' t) ≤ (t + 1) * e := by
  have sh : ∀ t, Share (p t) := fun t => by induction t with
    | zero => exact h0
    | succ t ih => rw [m]; exact layer_share T _ _ (hs t) ih
  induction t with
  | zero => simpa using e0
  | succ t ih => rw [m, m']; have := layer_news T (s t) (s' t) (p t) (p' t) (hs' t) (sh t); have := es t; push_cast; linarith
/-- **3. If a layer is made by itself, each depth can double the news, and not more.** But it also doubles the number of starts in each thing. So counted in starts it is a line again. -/
theorem at_most_doubled (p p' : ℕ → V → ℝ) (h0 : Share (p 0)) (h0' : Share (p' 0)) (m : ∀ t, p (t+1) = layer T (p t) (p t)) (m' : ∀ t, p' (t+1) = layer T (p' t) (p' t)) (t : ℕ) : news (p t) (p' t) ≤ 2 ^ t * news (p 0) (p' 0) := by
  have sh : ∀ t, Share (p t) ∧ Share (p' t) := fun t => by induction t with
    | zero => exact ⟨h0, h0'⟩
    | succ t ih => rw [m, m']; exact ⟨layer_share T _ _ ih.1 ih.1, layer_share T _ _ ih.2 ih.2⟩
  induction t with
  | zero => simp
  | succ t ih => rw [m, m']; have := layer_news T (p t) (p' t) (p t) (p' t) (sh t).2 (sh t).1; rw [pow_succ]; linarith
/-- the number on a link: the share of the readers that tell its two ends apart -/
def gap (p : V → ℝ) (tell : V → Prop) [DecidablePred tell] : ℝ := ∑ r, if tell r then p r else 0
/-- **4. A new meaning is not free any more.** For any two ends at all, old or never meant before, the number on the link changes by no more than the readers do. -/
theorem link_news (p p' : V → ℝ) (tell : V → Prop) [DecidablePred tell] : |gap p tell - gap p' tell| ≤ news p p' := by
  simp only [gap]; rw [← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun r _ => ?_)
  by_cases h : tell r <;> simp [h]
/-- **5. So no news on links grows by a factor.** Take a link at each layer, any one. If its news is at least c b^t, with c more than 0, then b is at most 1. -/
theorem no_factor (s s' p p' : ℕ → V → ℝ) (hs : ∀ t, Share (s t)) (hs' : ∀ t, Share (s' t)) (h0 : Share (p 0)) (m : ∀ t, p (t+1) = layer T (s t) (p t)) (m' : ∀ t, p' (t+1) = layer T (s' t) (p' t)) (e : ℝ) (e0 : news (p 0) (p' 0) ≤ e) (es : ∀ t, news (s t) (s' t) ≤ e) (tell : ℕ → V → Prop) [∀ t, DecidablePred (tell t)] (c b : ℝ) (hc : 0 < c) (grow : ∀ t, c * b ^ t ≤ |gap (p t) (tell t) - gap (p' t) (tell t)|) : b ≤ 1 := by
  by_contra g; push_neg at g
  have up : ∀ t : ℕ, c * b ^ t ≤ (t + 1) * e := fun t => (grow t).trans ((link_news _ _ _).trans (at_most_a_line T s s' p p' hs hs' h0 m m' e e0 es t))
  have l1 := tendsto_pow_const_div_const_pow_of_one_lt 1 g
  have l0 := tendsto_pow_const_div_const_pow_of_one_lt 0 g
  have l : Tendsto (fun t : ℕ => ((t:ℝ) ^ 1 / b ^ t + (t:ℝ) ^ 0 / b ^ t) * e) atTop (𝓝 ((0 + 0) * e)) := (l1.add l0).mul_const e
  have low : ∀ t : ℕ, c ≤ ((t:ℝ) ^ 1 / b ^ t + (t:ℝ) ^ 0 / b ^ t) * e := fun t => by
    have bp : 0 < b ^ t := pow_pos (by linarith) t
    have : ((t:ℝ) ^ 1 / b ^ t + (t:ℝ) ^ 0 / b ^ t) * e = (t + 1) * e / b ^ t := by rw [pow_one, pow_zero]; ring
    rw [this, le_div_iff₀ bp]; exact up t
  have := ge_of_tendsto' l low
  linarith
section settle
/-! Now a layer made by itself, from the depth on at which each meaning is there. T v is its own undoing, and v does nothing to v. -/
variable (undo : ∀ v w, T v (T v w) = w) (own : ∀ v, T v v = v) (p : ℕ → V → ℝ) (m : ∀ t, p (t+1) = layer T (p t) (p t)) (sh : Share (p 0))
/-- b comes from a by k acts -/
def steps : ℕ → V → V → Prop | 0, a, b => a = b | k+1, a, b => ∃ v, steps k a (T v b)
include undo in
theorem made (t : ℕ) (m : ∀ t, p (t+1) = layer T (p t) (p t)) (w : V) : p (t+1) w = ∑ v, p t v * p t (T v w) := by
  rw [m]; refine sum_congr rfl fun v _ => ?_
  congr 2; rw [Equiv.symm_apply_eq, undo]
include m sh in
theorem all_share (t : ℕ) : Share (p t) := by induction t with
  | zero => exact sh
  | succ t ih => rw [m]; exact layer_share T _ _ ih ih
include undo m sh in
/-- bounds on a class stay -/
theorem bounds (O : V → Prop) (cl : ∀ v w, O w → O (T v w)) (lo hi : ℝ) (t : ℕ) (b : ∀ w, O w → lo ≤ p t w ∧ p t w ≤ hi) (k : ℕ) : ∀ w, O w → lo ≤ p (t+k) w ∧ p (t+k) w ≤ hi := by
  induction k with
  | zero => exact b
  | succ k ih =>
    intro w ow
    have s := all_share T p m sh (t+k)
    rw [← add_assoc, made T undo p (t+k) m w]
    constructor
    · calc lo = ∑ v, p (t+k) v * lo := by rw [← sum_mul, s.2, one_mul]
        _ ≤ _ := sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (ih _ (cl v w ow)).1 (s.1 v)
    · calc _ ≤ ∑ v, p (t+k) v * hi := sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (ih _ (cl v w ow)).2 (s.1 v)
        _ = hi := by rw [← sum_mul, s.2, one_mul]
include undo m sh in
/-- a low place pulls down all that is k acts away -/
theorem pull (O : V → Prop) (cl : ∀ v w, O w → O (T v w)) (c : ℝ) (c0 : 0 ≤ c) (low : ∀ t v, c ≤ p t v) (hi : ℝ) (t : ℕ) (b : ∀ w, O w → p t w ≤ hi) (lo : ℝ) (bl : ∀ w, O w → lo ≤ p t w) (a : V) (oa : O a) (k : ℕ) : ∀ w, O w → steps T k a w → p (t+k) w ≤ hi - c ^ k * (hi - p t a) := by
  induction k with
  | zero => intro w _ h; simp only [steps] at h; subst h; simp
  | succ k ih =>
    rintro w ow ⟨v, hv⟩
    have s := all_share T p m sh (t+k)
    have i := ih _ (cl v w ow) hv
    have up : ∀ u, O u → p (t+k) u ≤ hi := fun u ou => (bounds T undo p m sh O cl lo hi t (fun w ow => ⟨bl w ow, b w ow⟩) k u ou).2
    have d0 : 0 ≤ c ^ k * (hi - p t a) := mul_nonneg (pow_nonneg c0 k) (sub_nonneg.2 (b a oa))
    rw [← add_assoc, made T undo p (t+k) m w, ← add_sum_erase _ _ (mem_univ v)]
    have r : ∑ x ∈ univ.erase v, p (t+k) x * p (t+k) (T x w) ≤ (1 - p (t+k) v) * hi := by
      have : ∑ x ∈ univ.erase v, p (t+k) x = 1 - p (t+k) v := by have := add_sum_erase univ (p (t+k)) (mem_univ v); linarith [s.2]
      rw [← this, sum_mul]; exact sum_le_sum fun x _ => mul_le_mul_of_nonneg_left (up _ (cl x w ow)) (s.1 x)
    have q : p (t+k) v * p (t+k) (T v w) ≤ p (t+k) v * (hi - c ^ k * (hi - p t a)) := mul_le_mul_of_nonneg_left i (s.1 v)
    have z : c * (c ^ k * (hi - p t a)) ≤ p (t+k) v * (c ^ k * (hi - p t a)) := mul_le_mul_of_nonneg_right (low _ v) d0
    rw [pow_succ']; nlinarith
include undo own m sh in
/-- **6. The shares settle, and they become even.** If b comes from a by acts, their shares come together as the depth grows. -/
theorem settles (full : ∀ v, 0 < p 0 v) (a : V) : ∀ b, (∃ k, steps T k a b) → Tendsto (fun t => p t a - p t b) atTop (𝓝 0) := by
  classical
  obtain ⟨z, -, hz⟩ := exists_min_image univ (p 0) ⟨a, mem_univ a⟩
  have c0 : 0 < p 0 z := full z
  have low : ∀ t v, p 0 z ≤ p t v := fun t v => by
    have hM : ∀ w, p 0 w ≤ 1 := fun w => by rw [← sh.2]; exact single_le_sum (fun x _ => sh.1 x) (mem_univ w)
    simpa using (bounds T undo p m sh (fun _ => True) (fun _ _ _ => trivial) (p 0 z) 1 0 (fun w _ => ⟨hz w (mem_univ w), hM w⟩) t v trivial).1
  -- the class: all that is joined to a by acts, either way round
  let J : V → V → Prop := fun x y => ∃ k, steps T k x y
  have more : ∀ k x y, steps T k x y → steps T (k+1) x y := fun k x y h => ⟨y, by rw [own]; exact h⟩
  have lift : ∀ k l x y, k ≤ l → steps T k x y → steps T l x y := fun k l x y h s => by
    induction h with
    | refl => exact s
    | step _ ih => exact more _ _ _ ih
  have tail : ∀ k x v y, steps T k (T v x) y → steps T (k+1) x y := fun k => by
    induction k with
    | zero => intro x v y h; simp only [steps] at h; subst h; exact ⟨v, by simp only [steps]; rw [undo]⟩
    | succ k ih => rintro x v y ⟨u, hu⟩; exact ⟨u, ih _ _ _ hu⟩
  have sym : ∀ k x y, steps T k x y → J y x := fun k => by
    induction k with
    | zero => intro x y h; simp only [steps] at h; subst h; exact ⟨0, rfl⟩
    | succ k ih => rintro x y ⟨v, hv⟩; obtain ⟨l, hl⟩ := ih _ _ hv; exact ⟨l+1, tail l y v x hl⟩
  have trans : ∀ l x y w, J x y → steps T l y w → J x w := fun l => by
    induction l with
    | zero => intro x y w h e; simp only [steps] at e; subst e; exact h
    | succ l ih => rintro x y w h ⟨v, hv⟩; obtain ⟨k, hk⟩ := ih _ _ _ h hv; exact ⟨k+1, v, hk⟩
  let O : V → Prop := J a
  have cl : ∀ v w, O w → O (T v w) := fun v w ⟨k, h⟩ => ⟨k+1, v, by rw [undo]; exact h⟩
  have pair : ∀ x y, O x → O y → J x y := fun x y ⟨k, h⟩ ⟨l, g⟩ => trans l x a y (sym k a x h) g
  -- one number of acts that is enough for all
  have : ∀ q : V × V, ∃ k, O q.1 → O q.2 → steps T k q.1 q.2 := fun q => by
    by_cases h : O q.1 ∧ O q.2
    · obtain ⟨k, hk⟩ := pair _ _ h.1 h.2; exact ⟨k, fun _ _ => hk⟩
    · exact ⟨0, fun x y => absurd ⟨x, y⟩ h⟩
  choose K hK using this
  let L := univ.sup K
  have all : ∀ x y, O x → O y → steps T L x y := fun x y ox oy => lift _ _ _ _ (le_sup (f := K) (mem_univ (x, y))) (hK (x, y) ox oy)
  have oa : O a := ⟨0, rfl⟩
  -- the spread of the shares in the class
  let F := univ.filter O
  have Fn : F.Nonempty := ⟨a, by simp [F, oa]⟩
  let hi := fun t => F.sup' Fn (p t); let lo := fun t => F.inf' Fn (p t)
  have mem : ∀ w, O w → w ∈ F := fun w h => by simp [F, h]
  have bd : ∀ t w, O w → lo t ≤ p t w ∧ p t w ≤ hi t := fun t w h => ⟨inf'_le _ (mem w h), le_sup' _ (mem w h)⟩
  have shr : ∀ t k, hi (t+k) ≤ hi t ∧ lo t ≤ lo (t+k) := fun t k => by
    have := bounds T undo p m sh O cl (lo t) (hi t) t (bd t) k
    exact ⟨sup'_le _ _ fun w h => (this w (by simpa [F] using h)).2, le_inf' _ _ fun w h => (this w (by simpa [F] using h)).1⟩
  let g := 1 - p 0 z ^ L
  have g0 : 0 ≤ g := by
    have : p 0 z ≤ 1 := by rw [← sh.2]; exact single_le_sum (fun x _ => sh.1 x) (mem_univ z)
    have := pow_le_one₀ (n := L) c0.le this; simp only [g]; linarith
  have g1 : g < 1 := by have := pow_pos c0 L; simp only [g]; linarith
  have con : ∀ t, hi (t+L) - lo (t+L) ≤ g * (hi t - lo t) := fun t => by
    obtain ⟨x, hx, ex⟩ := exists_mem_eq_inf' Fn (p t)
    have ox : O x := by simpa [F] using hx
    have : hi (t+L) ≤ hi t - p 0 z ^ L * (hi t - p t x) := sup'_le _ _ fun w h => pull T undo p m sh O cl _ c0.le low (hi t) t (fun w h => (bd t w h).2) (lo t) (fun w h => (bd t w h).1) x ox L w (by simpa [F] using h) (all x w ox (by simpa [F] using h))
    have e : lo t = p t x := ex
    have := (shr t L).2
    simp only [g]; rw [e] at *; nlinarith
  have d0 : ∀ t, 0 ≤ hi t - lo t := fun t => by have := bd t a oa; linarith
  have geo : ∀ k, hi (k*L) - lo (k*L) ≤ g ^ k * (hi 0 - lo 0) := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [add_mul, one_mul, pow_succ']; refine (con (k*L)).trans ?_; rw [mul_assoc]; exact mul_le_mul_of_nonneg_left ih g0
  intro b hb
  have ob : O b := hb
  rw [Metric.tendsto_atTop]; intro ε hε
  have lim : Tendsto (fun k => g ^ k * (hi 0 - lo 0)) atTop (𝓝 (0 * (hi 0 - lo 0))) := (tendsto_pow_atTop_nhds_zero_of_lt_one g0 g1).mul_const _
  rw [zero_mul] at lim
  obtain ⟨k, hk⟩ := (lim.eventually (gt_mem_nhds hε)).exists
  refine ⟨k*L, fun t ht => ?_⟩
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le ht
  have s := shr (k*L) r; have x := bd (k*L+r) a oa; have y := bd (k*L+r) b ob; have := geo k
  rw [Real.dist_eq, sub_zero, abs_lt]; constructor <;> linarith
include undo m in
/-- **7. Each class keeps the part it has from the starts.** So the shares settle at that part, divided evenly. -/
theorem part_kept (O : V → Prop) [DecidablePred O] (cl : ∀ v w, O w → O (T v w)) (sh : Share (p 0)) (t : ℕ) : ∑ w ∈ univ.filter O, p t w = ∑ w ∈ univ.filter O, p 0 w := by
  induction t with
  | zero => rfl
  | succ t ih =>
    have s := all_share T p m sh t
    rw [← ih, sum_congr rfl fun w _ => made T undo p t m w, sum_comm]
    have : ∀ v, ∑ w ∈ univ.filter O, p t v * p t (T v w) = p t v * ∑ w ∈ univ.filter O, p t w := fun v => by
      rw [← mul_sum]; congr 1
      refine sum_bij' (fun w _ => T v w) (fun w _ => T v w) ?_ ?_ ?_ ?_ ?_ <;> intro w hw
      · simpa using cl v w (by simpa using hw)
      · simpa using cl v w (by simpa using hw)
      · exact undo v w
      · exact undo v w
      · rfl
    rw [sum_congr rfl fun v _ => this v, ← sum_mul, s.2, one_mul]
end settle
/-- **8. And even readers forget how far.** If the shares do not change under the acts, the number on a link is the same after any act on both of its ends. So two links that acts carry into each other have one length: a start in a row, or a grid, leaves no trace in it. -/
theorem even_forgets (B : V → V → Prop) [∀ r x, Decidable (B r x)] (p : V → ℝ) (a : V) (even : ∀ r, p (T a r) = p r) (keep : ∀ r x, B (T a r) (T a x) ↔ B r x) (x y : V) : gap p (fun r => ¬(B r (T a x) ↔ B r (T a y))) = gap p (fun r => ¬(B r x ↔ B r y)) := by
  simp only [gap]; rw [← Equiv.sum_comp (T a)]
  refine sum_congr rfl fun r _ => ?_
  simp only [keep, even]
end Shares
#print axioms Shares.layer_news
#print axioms Shares.at_most_a_line
#print axioms Shares.at_most_doubled
#print axioms Shares.link_news
#print axioms Shares.no_factor
#print axioms Shares.settles
#print axioms Shares.part_kept
#print axioms Shares.even_forgets
