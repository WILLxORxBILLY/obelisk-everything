import Support
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false
namespace ClockFree

/-- Work in units of one cell, so a full turn is 18. -/
def Inside (i : ℕ) (x : ℝ) : Prop := (i : ℝ) < x ∧ x < ↑i + 1

def Step (k : ℕ) (x y : ℝ) : Prop := ∃ q : ℕ, (9:ℝ)^k * x = 18*q + y

theorem of_step {k i j : ℕ} {x y : ℝ} (hx : Inside i x) (hy : Inside j y)
    (hj : j < 18) (h : Step k x y) : Reach k i j := by
  obtain ⟨q, hq⟩ := h
  have pos : (0 : ℝ) < 9^k := pow_pos (by norm_num) k
  have lo := mul_lt_mul_of_pos_left hx.1 pos
  have hi := mul_lt_mul_of_pos_left hx.2 pos
  have l : 9^k * i < 18*q + j + 1 := by
    have h' : (9:ℝ)^k * i < 18*q + (j:ℝ) + 1 := by linarith [hy.2]
    exact_mod_cast h'
  have r : 18*q + j < 9^k * i + 9^k := by
    have h' : 18*(q:ℝ) + (j:ℝ) < (9:ℝ)^k * i + 9^k := by linarith [hy.1]
    exact_mod_cast h'
  exact ⟨18*q + j - 9^k*i, by omega, by omega⟩

theorem lift_step {k i j : ℕ} {y : ℝ} (rh : Reach k i j) (hy : Inside j y) :
    ∃ x, Inside i x ∧ Step k x y := by
  obtain ⟨u, hu, h⟩ := rh
  let q := (9^k * i + u) / 18
  have lift : 9^k * i + u = 18 * q + j := by
    unfold q
    omega
  have hl : (9:ℝ)^k * i + u = 18*q + (j:ℝ) := by exact_mod_cast lift
  have hu' : (u:ℝ) + 1 ≤ (9:ℝ)^k := by exact_mod_cast hu
  have pos : (0:ℝ) < 9^k := pow_pos (by norm_num) k
  refine ⟨(18*q + y) / 9^k, ⟨?_, ?_⟩, q, ?_⟩
  · apply (lt_div_iff₀ pos).mpr
    linarith [hy.1, Nat.cast_nonneg (α := ℝ) u]
  · apply (div_lt_iff₀ pos).mpr
    linarith [hy.2]
  · exact mul_div_cancel₀ _ pos.ne'

theorem hit {k i j : ℕ} (hj : j < 18) :
    (∃ x y : ℝ, Inside i x ∧ Inside j y ∧ Step k x y) ↔ Reach k i j := by
  constructor
  · rintro ⟨x, y, hx, hy, h⟩
    exact of_step hx hy hj h
  · intro h
    have hy : Inside j (↑j + 1/2) := by unfold Inside; constructor <;> linarith
    obtain ⟨x, hx, hv⟩ := lift_step h hy
    exact ⟨x, _, hx, hy, hv⟩

#print axioms of_step
#print axioms lift_step
#print axioms hit

/-- Open-cell trajectories of the real circle map x ↦ 9x mod 18. -/
def Orbit (w : ℕ → ℕ) (n : ℕ) : Prop :=
  (∀ k, k ≤ n → w k < 18) ∧
  ∃ z : ℕ → ℝ, (∀ k, k ≤ n → Inside (w k) (z k)) ∧
    (∀ k, k < n → Step 1 (z k) (z (k+1)))

theorem realize {n : ℕ} {w : ℕ → ℕ} :
    Orbit w n ↔ Allowed w n := by
  constructor
  · rintro ⟨cells, z, inz, steps⟩
    exact ⟨cells, fun k hk => of_step (inz k (by omega)) (inz (k+1) hk)
      (cells (k+1) hk) (steps k hk)⟩
  induction n generalizing w with
  | zero =>
    rintro ⟨cells, _⟩
    refine ⟨cells, fun k => w k + 1/2, ?_, fun k hk => by omega⟩
    intro k _
    unfold Inside
    constructor <;> linarith
  | succ n ih =>
    rintro ⟨cells, pairs⟩
    have ht : Allowed (fun k => w (k+1)) n :=
      ⟨fun k hk => cells (k+1) (by omega), fun k hk => pairs (k+1) (by omega)⟩
    obtain ⟨_, z, inz, steps⟩ := ih ht
    obtain ⟨x, hx, hv⟩ := lift_step (pairs 0 (by omega)) (inz 0 (by omega))
    let prepend : ℕ → ℝ
      | 0 => x
      | k+1 => z k
    refine ⟨cells, prepend, ?_, ?_⟩
    · rintro (_ | k) hk
      · exact hx
      · exact inz k (by omega)
    · rintro (_ | k) hk
      · exact hv
      · exact steps k (by omega)

theorem mirror {n : ℕ} {w : ℕ → ℕ} (h : Orbit w n) :
    Orbit (reverse w n) n ∧ (∀ k, k ≤ n → reverse (reverse w n) n k = w k) := by
  obtain ⟨ha, hb⟩ := backwards (realize.mp h)
  exact ⟨realize.mpr ha, hb⟩

#print axioms realize
#print axioms mirror

/-- One location with a requested incoming and outgoing bit. -/
private def stitch (s t : Bool) : ℕ :=
  if s then (if t then 0 else 1) else (if t then 10 else 9)

private theorem sew (s t : Bool) :
    stitch s t < 18 ∧ (stitch s t < 9 ↔ s) ∧ (stitch s t % 2 = 0 ↔ t) := by
  cases s <;> cases t <;> decide

/-- Even when the sampled pair is internal to a longer observation window,
    every permitted pair has an entire open-cell orbit through both cells. -/
theorem extend_pair {n a b i j : ℕ} (hab : a < b) (hbn : b ≤ n)
    (hi : i < 18) (hj : j < 18) :
    (∃ w, Orbit w n ∧ w a = i ∧ w b = j) ↔ Reach (b-a) i j := by
  rw [support (by omega) i j hj]
  constructor
  · rintro ⟨w, hw, hwa, hwb⟩
    by_cases gap : 2 ≤ b-a
    · exact Or.inl gap
    have h := (realize.mp hw).2 a (by omega)
    rw [show a+1=b by omega, hwa, hwb, single _ _ hj] at h
    exact Or.inr h
  intro ok
  let bit : ℕ → Bool := fun k =>
    if k = a then decide (i < 9)
    else if k = a+1 then decide (i % 2 = 0)
    else if k = b then decide (j < 9)
    else decide (j % 2 = 0)
  let w : ℕ → ℕ := fun k =>
    if k = a then i else if k = b then j else stitch (bit k) (bit (k+1))
  have bits (k : ℕ) : w k < 18 ∧ (w k < 9 ↔ bit k) ∧ (w k % 2 = 0 ↔ bit (k+1)) := by
    by_cases hka : k = a
    · subst k
      simp [w, bit, hi]
    by_cases hkb : k = b
    · subst k
      by_cases short : b = a+1
      · have h : j < 9 ↔ i % 2 = 0 := by omega
        simp [w, bit, hj, short, h, show a+1+1 ≠ a by omega]
      · simp [w, bit, hka, short, hj, show b+1 ≠ a by omega]
    simpa [w, hka, hkb] using sew (bit k) (bit (k+1))
  refine ⟨w, realize.mpr ⟨fun k _ => (bits k).1, ?_⟩, by simp [w], by simp [w, hab.ne']⟩
  intro k _
  rw [single _ _ (bits (k+1)).1]
  exact (bits (k+1)).2.1.trans (bits k).2.2.symm

def Complete (n a b : ℕ) : Prop :=
  ∀ i j : ℕ, i < 18 → j < 18 → ∃ w, Orbit w n ∧ w a = i ∧ w b = j

theorem complete_symm (n a b : ℕ) : Complete n a b ↔ Complete n b a := by
  constructor <;> intro h i j hi hj <;>
    obtain ⟨w, hw, x, y⟩ := h j i hj hi <;> exact ⟨w, hw, y, x⟩

private theorem collapse {n a b : ℕ} (hab : a < b) (hbn : b ≤ n) :
    Complete n a b ↔ Full (b-a) := by
  constructor
  · exact fun h i j hi hj => (extend_pair hab hbn hi hj).mp (h i j hi hj)
  · exact fun h i j hi hj => (extend_pair hab hbn hi hj).mpr (h i j hi hj)

theorem full_iff {n a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) (hne : a ≠ b) :
    Complete n a b ↔ Full (a-b + (b-a)) := by
  rcases Nat.lt_or_gt_of_ne hne with h|h
  · rw [collapse h hb, show a-b = 0 by omega, Nat.zero_add]
  · rw [complete_symm, collapse h ha, show b-a = 0 by omega, Nat.add_zero]

theorem shared_bit {n a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) (hne : a ≠ b) :
    ¬ Complete n a b ↔ a+1=b ∨ b+1=a := by
  rw [full_iff ha hb hne, adjacent hne]

theorem reconstruction {f : ℕ → ℕ} {n : ℕ}
    (bounded : ∀ k, k ≤ n → f k ≤ n)
    (inj : ∀ k l, k ≤ n → l ≤ n → k ≠ l → f k ≠ f l)
    (missing : ∀ k, k < n → ¬ Complete n (f k) (f (k+1))) :
    (∀ k, k ≤ n → f k = k) ∨ (∀ k, k ≤ n → f k = n-k) := by
  refine order ⟨bounded, inj, ?_⟩
  intro k hk
  have h := missing k hk
  rwa [full_iff (bounded k (by omega)) (bounded (k+1) hk)
    (inj k (k+1) (by omega) hk (by omega))] at h

#print axioms extend_pair
#print axioms complete_symm
#print axioms full_iff
#print axioms shared_bit
#print axioms reconstruction

/-- Every cell occurs at every position of the full ensemble. -/
theorem all_cells {n a i : ℕ} (ha : a ≤ n) (hi : i < 18) :
    ∃ w, Orbit w n ∧ w a = i := by
  by_cases h : a = 0
  · subst a
    by_cases hn : n = 0
    · subst n
      exact ⟨fun _ => i, realize.mpr ⟨fun _ _ => hi, fun k hk => by omega⟩, rfl⟩
    let j := if i % 2 = 0 then 0 else 9
    have hj : j < 18 := by unfold j; split <;> omega
    have hr : Reach (1-0) i j := by
      rw [single i j hj]
      unfold j
      split <;> omega
    obtain ⟨w, hw, hwi, _⟩ := (extend_pair (by decide) (show 1 ≤ n by omega) hi hj).mpr hr
    exact ⟨w, hw, hwi⟩
  let j := if i < 9 then 0 else 1
  have hj : j < 18 := by unfold j; split <;> omega
  have hr : Reach (a-0) j i := by
    rw [support (by omega) j i hi]
    unfold j
    split <;> omega
  obtain ⟨w, hw, _, hwi⟩ := (extend_pair (show 0 < a by omega) ha hj hi).mpr hr
  exact ⟨w, hw, hwi⟩

/-- Every block of one equality partition meets every block of the other.
    The predicate compares reports only within each individual column. -/
def Cross (n a b : ℕ) : Prop :=
  ∀ u v, Orbit u n → Orbit v n →
    ∃ w, Orbit w n ∧ w a = u a ∧ w b = v b

theorem anonymous_iff {n a b : ℕ} (ha : a ≤ n) (hb : b ≤ n) :
    Cross n a b ↔ Complete n a b := by
  constructor
  · intro h i j hi hj
    obtain ⟨u, hu, hui⟩ := all_cells ha hi
    obtain ⟨v, hv, hvj⟩ := all_cells hb hj
    obtain ⟨w, hw, hw₁, hw₂⟩ := h u v hu hv
    exact ⟨w, hw, hw₁.trans hui, hw₂.trans hvj⟩
  · exact fun h u v hu hv => h (u a) (v b) (hu.1 a ha) (hv.1 b hb)

theorem anonymous_path {f : ℕ → ℕ} {n : ℕ}
    (bounded : ∀ k, k ≤ n → f k ≤ n)
    (inj : ∀ k l, k ≤ n → l ≤ n → k ≠ l → f k ≠ f l) :
    (∀ k, k < n → ¬ Cross n (f k) (f (k+1))) ↔
    (∀ k, k ≤ n → f k = k) ∨ (∀ k, k ≤ n → f k = n-k) := by
  constructor
  · intro h
    refine reconstruction bounded inj (fun k hk => ?_)
    rw [← anonymous_iff (bounded k (by omega)) (bounded (k+1) hk)]
    exact h k hk
  · intro h k hk
    rw [anonymous_iff (bounded k (by omega)) (bounded (k+1) hk), shared_bit
      (bounded k (by omega)) (bounded (k+1) hk) (inj _ _ (by omega) hk (by omega))]
    rcases h with id|rev
    · rw [id k (by omega), id (k+1) hk]
      omega
    · rw [rev k (by omega), rev (k+1) hk]
      omega

theorem mirror_equal {n k : ℕ} {u v : ℕ → ℕ}
    (hu : Orbit u n) (hv : Orbit v n) :
    reverse u n k = reverse v n k ↔ u (n-k) = v (n-k) := by
  unfold reverse
  constructor
  · intro h
    have hh := congrArg swap h
    rwa [(swap_props (hu.1 _ (show n-k ≤ n by omega))).2.1,
      (swap_props (hv.1 _ (show n-k ≤ n by omega))).2.1] at hh
  · exact congrArg swap

#print axioms all_cells
#print axioms anonymous_iff
#print axioms anonymous_path
#print axioms mirror_equal
end ClockFree
