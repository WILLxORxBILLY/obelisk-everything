import Mathlib
/-! # Two halves of a loop. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
Nothing here needs the net to be finite. V = the profiles, B = the comparison, J e = the charge of line e, Q u = the place u.
A loop is a closed route of 2m lines. Its halves are its even lines and its odd lines. -/
open Finset
namespace Halves
set_option linter.unusedSectionVars false
variable {E P F V : Type*} [DecidableEq P] [AddCommGroup V] [Module (ZMod 2) V]
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- a net: lines are silent to lines, places to places; inc u e = 1 when line e is at place u -/
structure Net (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (inc : P → E → ZMod 2) (J : E → V) (Q : P → V) : Prop where
  sym : ∀ u v, B u v = B v u
  jj : ∀ e f, B (J e) (J f) = 0
  qq : ∀ u w, B (Q u) (Q w) = 0
  jq : ∀ u e, B (J e) (Q u) = inc u e
def at' (u w : P) : ZMod 2 := if u = w then 1 else 0
/-- a closed route with 2m lines: line k joins place k and place k+1, and place 2m is place 0 -/
structure Loop (inc : P → E → ZMod 2) (m : ℕ) where
  v : ℕ → P
  e : ℕ → E
  join : ∀ k u, inc u (e k) = at' u (v k) + at' u (v (k + 1))
  back : v (2 * m) = v 0
variable {B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2} {inc : P → E → ZMod 2} {J : E → V} {Q : P → V} {m : ℕ}
def even (J : E → V) (l : Loop inc m) : V := ∑ i ∈ range m, J (l.e (2 * i))
def odd (J : E → V) (l : Loop inc m) : V := ∑ i ∈ range m, J (l.e (2 * i + 1))
def loop (J : E → V) (l : Loop inc m) : V := ∑ k ∈ range (2 * m), J (l.e k)
/-- how often the loop has a corner at u, by twos -/
def corner (l : Loop inc m) (u : P) : ZMod 2 := ∑ k ∈ range (2 * m), at' u (l.v k)
theorem pair_up {A : Type*} [AddCommMonoid A] (g : ℕ → A) (m : ℕ) : ∑ k ∈ range (2 * m), g k = ∑ i ∈ range m, (g (2 * i) + g (2 * i + 1)) := by
  induction m with
  | zero => simp
  | succ m ih => rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, sum_range_succ, sum_range_succ, ih, sum_range_succ, add_assoc]
/-- **1. The two halves add to the loop.** -/
theorem halves_add (l : Loop inc m) : even J l + odd J l = loop J l := by rw [even, odd, loop, pair_up, sum_add_distrib]
/-- **2. Each half touches every place exactly as often as the loop has a corner there.** -/
theorem even_touches (n : Net B inc J Q) (l : Loop inc m) (u : P) : B (even J l) (Q u) = corner l u := by
  simp only [even, map_sum, LinearMap.sum_apply, n.jq, l.join, corner]; rw [pair_up]
theorem odd_touches (n : Net B inc J Q) (l : Loop inc m) (u : P) : B (odd J l) (Q u) = corner l u := by
  have s : ∑ k ∈ range (2 * m), at' u (l.v (k + 1)) = ∑ k ∈ range (2 * m), at' u (l.v k) := by
    have a := sum_range_succ (fun k => at' u (l.v k)) (2 * m)
    rw [sum_range_succ', l.back] at a; exact add_right_cancel a
  simp only [odd, map_sum, LinearMap.sum_apply, n.jq, l.join, corner]
  rw [← s, pair_up]
/-- **3. A loop is silent to every place.** -/
theorem loop_silent (n : Net B inc J Q) (l : Loop inc m) (u : P) : B (loop J l) (Q u) = 0 := by
  rw [← halves_add, map_add, LinearMap.add_apply, even_touches n, odd_touches n]; exact CharTwo.add_self_eq_zero _
/-- all halves are silent to each other, so no order is needed -/
theorem halves_silent (n : Net B inc J Q) {m' : ℕ} (l : Loop inc m) (l' : Loop inc m') : B (even J l) (even J l') = 0 ∧ B (even J l) (odd J l') = 0 ∧ B (odd J l) (odd J l') = 0 := by
  simp [even, odd, n.jj]
/-- **4. Turn by both halves of every loop in a list S: each place gains exactly the loops that have a corner there.**
On an endless net, take S to hold all the loops at the place. -/
theorem law_by_halves (n : Net B inc J Q) (m : F → ℕ) (l : ∀ f, Loop inc (m f)) (S : Finset F) (u : P) :
    Q u + ∑ f ∈ S, (B (even J (l f)) (Q u) • even J (l f) + B (odd J (l f)) (Q u) • odd J (l f)) = Q u + ∑ f ∈ S, corner (l f) u • loop J (l f) := by
  congr 1; exact sum_congr rfl fun f _ => by rw [even_touches n, odd_touches n, ← smul_add, halves_add]
/-- **5. The place before and the place after are silent to each other.** -/
theorem before_after (n : Net B inc J Q) (m : F → ℕ) (l : ∀ f, Loop inc (m f)) (S : Finset F) (u w : P) :
    B (Q w) (Q u + ∑ f ∈ S, corner (l f) u • loop J (l f)) = 0 := by
  rw [map_add, n.qq, zero_add, map_sum]
  exact sum_eq_zero fun f _ => by rw [map_smul, n.sym, loop_silent n, smul_zero]
/-! ## Is there another way, inside one loop? N i k = 1 when the round adds side k to side i -/
/-- **6. A loop with an odd number of sides has no such round.** -/
theorem odd_has_none (n : ℕ) (N : ℕ → ZMod 2) (h : ∀ i < n, N i + N (i + 1) = 1) (back : N n = N 0) : (n : ZMod 2) = 0 := by
  have c : ∀ a b : ZMod 2, a + b = 1 → b = a + 1 := by decide
  have k : ∀ i ≤ n, N i = N 0 + i := by
    intro i; induction i with
    | zero => intro _; simp
    | succ i ih => intro hi; rw [c _ _ (h i (by omega)), ih (by omega)]; push_cast; ring
  have := k n le_rfl; rw [back] at this; simpa using this
/-- **7. A loop with an even number of sides has exactly two,** and they differ by the turn of the whole loop, which moves no place -/
theorem only_two (n : ℕ) (N : ℕ → ℕ → ZMod 2) (sym : ∀ i k, N i k = N k i) (h : ∀ k, ∀ i < n, N i k + N (i + 1) k = 1) :
    ∀ i ≤ n, ∀ k ≤ n, N i k = N 0 0 + i + k := by
  have c : ∀ a b : ZMod 2, a + b = 1 → b = a + 1 := by decide
  have r : ∀ k, ∀ i ≤ n, N i k = N 0 k + i := by
    intro k i; induction i with
    | zero => intro _; simp
    | succ i ih => intro hi; rw [c _ _ (h k i (by omega)), ih (by omega)]; push_cast; ring
  intro i hi k hk; rw [r k i hi, sym 0 k, r 0 k hk]; ring
end Halves
#print axioms Halves.even_touches
#print axioms Halves.odd_touches
#print axioms Halves.law_by_halves
#print axioms Halves.before_after
#print axioms Halves.odd_has_none
#print axioms Halves.only_two
