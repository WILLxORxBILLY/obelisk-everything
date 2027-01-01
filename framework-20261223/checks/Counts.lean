import Mathlib.Algebra.Module.Basic
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Counts that can be read off a thing. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 322)
1. `per_count`       let two things of count n make one of count m, and let there be at least as many of count m as pairs of count n (in logs: L' at least 2 L). If m is at most (1 + a) n + b, then the log of the number, for each unit of count, grows by the factor 2 / (1 + a + b / n) at least.
   `bushy_wins`      so for a < 1 it grows without bound along such steps: joining two alike ones pays more and more. For size (a = 1, b = 0) the factor is 1.
2. `one_pair`        one pair x, y and a set Z of meanings that is closed under sums and silent to x, to y and within itself. The things x + z, y + z, x + y + z are closed: whatever two of them that are other make is one of them again.
   `no_shadow`       and what is only in Z is never made.
3. `no_twins`        a thread never holds both [p, q] and [q, p].
   `no_ring`         and no three or more of its things are joined round in a ring. -/
namespace Counts
theorem per_count (L L' n m a b : ℝ) (hL : 0 < L) (hn : 0 < n) (hm : 0 < m) (two : 2 * L ≤ L') (le : m ≤ (1 + a) * n + b) : 2 / (1 + a + b / n) * (L / n) ≤ L' / m := by
  have d : 0 < (1 + a) * n + b := lt_of_lt_of_le hm le
  have e : 2 / (1 + a + b / n) * (L / n) = 2 * L / ((1 + a) * n + b) := by
    rw [show 1 + a + b / n = ((1 + a) * n + b) / n by field_simp]; field_simp; ring
  rw [e]
  exact (div_le_div_of_nonneg_left (by linarith) hm le).trans (div_le_div_of_nonneg_right two hm.le)
/-- **Bushy wins.** r k: the log of the number for each unit of count after k steps of joining two alike ones -/
theorem bushy_wins (r : ℕ → ℝ) (c : ℝ) (hc : 1 < c) (pos : 0 < r 0) (step : ∀ k, c * r k ≤ r (k + 1)) (M : ℝ) : ∃ k, M < r k := by
  have g : ∀ k, c ^ k * r 0 ≤ r k := fun k => by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, mul_comm (c ^ k) c, mul_assoc]; exact (mul_le_mul_of_nonneg_left ih (by linarith)).trans (step k)
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (M / r 0) hc
  exact ⟨k, ((div_lt_iff₀ pos).1 hk).trans_le (g k)⟩
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V → V → ZMod 2)
theorem twice (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- one pair with its shadows -/
def Near (x y : V) (Z : Submodule (ZMod 2) V) (v : V) : Prop := ∃ z ∈ Z, v = x + z ∨ v = y + z ∨ v = x + y + z
/-- **One pair is closed, with its shadows** -/
theorem one_pair (addl : ∀ u v w, B (u + v) w = B u w + B v w) (addr : ∀ u v w, B u (v + w) = B u v + B u w) (alt : ∀ v, B v v = 0) (x y : V) (Z : Submodule (ZMod 2) V)
    (zx : ∀ z ∈ Z, B x z = 0 ∧ B z x = 0) (zy : ∀ z ∈ Z, B y z = 0 ∧ B z y = 0) (zz : ∀ z ∈ Z, ∀ z' ∈ Z, B z z' = 0) (u v : V) (hu : Near x y Z u) (hv : Near x y Z v) (other : B u v = 1) : Near x y Z (u + v) := by
  have t := twice (V := V)
  have sym : B x y + B y x = 0 := by have := alt (x + y); rw [addl, addr, addr, alt, alt, zero_add, add_zero] at this; exact this
  obtain ⟨z, hz, hu⟩ := hu; obtain ⟨z', hz', hv⟩ := hv
  have s : z + z' ∈ Z := Z.add_mem hz hz'
  have q := zz z hz z' hz'; have a := (zx z hz).2; have b := (zx z' hz').1; have c := (zy z hz).2; have d := (zy z' hz').1
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exfalso; simp only [addl, addr, alt, q, a, b] at other; simp at other
  · exact ⟨z + z', s, Or.inr (Or.inr (by abel))⟩
  · exact ⟨z + z', s, Or.inr (Or.inl (by have := t x; calc x + z + (x + y + z') = (x + x) + (y + (z + z')) := by abel
                                            _ = _ := by rw [this, zero_add]))⟩
  · exact ⟨z + z', s, Or.inr (Or.inr (by abel))⟩
  · exfalso; simp only [addl, addr, alt, q, c, d] at other; simp at other
  · exact ⟨z + z', s, Or.inl (by have := t y; calc y + z + (x + y + z') = (y + y) + (x + (z + z')) := by abel
                                  _ = _ := by rw [this, zero_add])⟩
  · exact ⟨z + z', s, Or.inr (Or.inl (by have := t x; calc x + y + z + (x + z') = (x + x) + (y + (z + z')) := by abel
                                            _ = _ := by rw [this, zero_add]))⟩
  · exact ⟨z + z', s, Or.inl (by have := t y; calc x + y + z + (y + z') = (y + y) + (x + (z + z')) := by abel
                                  _ = _ := by rw [this, zero_add])⟩
  · exfalso; simp only [addl, addr, alt, q, a, b, c, d, zero_add, add_zero] at other; rw [sym] at other; exact absurd other (by decide)
/-- **The shadow itself is never made** -/
theorem no_shadow (addl : ∀ u v w, B (u + v) w = B u w + B v w) (x y : V) (Z : Submodule (ZMod 2) V) (zx : ∀ z ∈ Z, B z x = 0) (zy : ∀ z ∈ Z, B z y = 0) (alt : ∀ v, B v v = 0) (xy : B x y = 1) (yx : B y x = 1) (v : V) (hv : Near x y Z v) : v ∉ Z := by
  intro h; obtain ⟨z, hz, e⟩ := hv
  have a := zx v h; have b := zy v h
  rcases e with rfl | rfl | rfl
  · rw [addl, xy, zy z hz] at b; exact absurd b (by decide)
  · rw [addl, yx, zx z hz] at a; exact absurd a (by decide)
  · rw [addl, addl, alt, yx, zx z hz] at a; exact absurd a (by decide)
/-- A thread, its things numbered as they come. Act n joins thing n, the last there is, with an older one, e n. `Joined e a b`: one act has joined a and b, in either order. -/
def Joined (e : ℕ → ℕ) (a b : ℕ) : Prop := (b = e a ∧ b < a) ∨ (a = e b ∧ a < b)
/-- **Never both twins.** Two acts of a thread with the same two makers are one act. -/
theorem no_twins (e : ℕ → ℕ) (old : ∀ n, e n < n ∨ n = 0) (n m : ℕ) (hn : 0 < n) (hm : 0 < m) (same : (n = m ∧ e n = e m) ∨ (n = e m ∧ e n = m)) : n = m := by
  rcases same with ⟨h, _⟩ | ⟨h, h'⟩
  · exact h
  · have a := (old n).resolve_right hn.ne'; have b := (old m).resolve_right hm.ne'; omega
/-- **Never a ring.** No three or more things of a thread are joined round in a ring. -/
theorem no_ring (e : ℕ → ℕ) (k : ℕ) (p : ZMod (k + 3) → ℕ) (inj : Function.Injective p) (ring : ∀ i, Joined e (p i) (p (i + 1))) : False := by
  obtain ⟨i, -, top⟩ := Finset.exists_max_image (Finset.univ : Finset (ZMod (k + 3))) p ⟨0, Finset.mem_univ 0⟩
  have up : p (i + 1) = e (p i) := by
    rcases ring i with ⟨h, _⟩ | ⟨_, h⟩
    · exact h
    · exact absurd (top (i + 1) (Finset.mem_univ _)) (not_le.2 h)
  have down : p (i - 1) = e (p i) := by
    have r := ring (i - 1); rw [sub_add_cancel] at r
    rcases r with ⟨_, h⟩ | ⟨h, _⟩
    · exact absurd (top (i - 1) (Finset.mem_univ _)) (not_le.2 h)
    · exact h
  have q : i + 1 = i - 1 := inj (up.trans down.symm)
  have two : ((2 : ℕ) : ZMod (k + 3)) = 0 := by
    have : (1 : ZMod (k + 3)) + 1 = 0 := by linear_combination q
    push_cast; rw [← this]; norm_num
  have d := (ZMod.natCast_zmod_eq_zero_iff_dvd 2 (k + 3)).1 two
  have := Nat.le_of_dvd (by norm_num) d; omega
end Counts
#print axioms Counts.per_count
#print axioms Counts.bushy_wins
#print axioms Counts.one_pair
#print axioms Counts.no_shadow
#print axioms Counts.no_twins
#print axioms Counts.no_ring
