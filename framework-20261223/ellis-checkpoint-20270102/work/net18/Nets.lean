import Mathlib
/-! # Any net can be the start. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
S = the start items, R = which of them are linked. K = the values of a comparison: any ring in which z + z = 0, such as 0 and 1. No lists of cases. -/
namespace Nets
section start
variable {S K : Type*} [CommRing K] (R : S → S → Prop) [DecidableRel R]
/-- the comparison of two sums of start items: count the links between them -/
noncomputable def B : (S →₀ K) →ₗ[K] (S →₀ K) →ₗ[K] K :=
  Finsupp.linearCombination K fun s => Finsupp.linearCombination K fun t => if R s t then (1 : K) else 0
theorem on_items (s t : S) (a b : K) : B R (Finsupp.single s a) (Finsupp.single t b) = a * (b * if R s t then 1 else 0) := by
  simp only [B, Finsupp.linearCombination_single, LinearMap.smul_apply, smul_eq_mul]
/-- **1. Any net is a start.** Say of any items, how many you like, which ones are linked. Then there are profiles and a comparison, by the rules of the register (the same both ways, and each item silent to itself), in which just these are other. -/
theorem every_net_is_a_start (two : ∀ z : K, z + z = 0) (sym : ∀ s t, R s t → R t s) (irr : ∀ s, ¬ R s s) :
    (∀ s t, B (K := K) R (Finsupp.single s 1) (Finsupp.single t 1) = if R s t then 1 else 0) ∧ (∀ u v : S →₀ K, B R u v = B R v u) ∧ ∀ u : S →₀ K, B R u u = 0 := by
  have hs : ∀ u v : S →₀ K, B R u v = B R v u := by
    intro u v
    refine Finsupp.induction_linear (p := fun u => B R u v = B R v u) u ?_ ?_ ?_
    · dsimp only; rw [map_zero, LinearMap.zero_apply, map_zero]
    · intro f g hf hg; dsimp only at hf hg ⊢; rw [map_add, LinearMap.add_apply, hf, hg, map_add]
    · intro s a
      refine Finsupp.induction_linear (p := fun v => B R (Finsupp.single s a) v = B R v (Finsupp.single s a)) v ?_ ?_ ?_
      · dsimp only; rw [map_zero, map_zero, LinearMap.zero_apply]
      · intro f g hf hg; dsimp only at hf hg ⊢; rw [map_add, hf, hg, map_add, LinearMap.add_apply]
      · intro t b; dsimp only
        rw [on_items, on_items]
        by_cases h : R s t
        · rw [if_pos h, if_pos (sym _ _ h)]; ring
        · rw [if_neg h, if_neg fun k => h (sym _ _ k)]; ring
  refine ⟨fun s t => by rw [on_items, one_mul, one_mul], hs, fun u => ?_⟩
  refine Finsupp.induction_linear (p := fun u => B R u u = 0) u ?_ ?_ ?_
  · dsimp only; rw [map_zero]
  · intro f g hf hg; dsimp only at hf hg ⊢
    simp only [map_add, LinearMap.add_apply]; rw [hf, hg, hs g f, zero_add, add_zero, two]
  · intro s a; dsimp only; rw [on_items, if_neg (irr s), mul_zero, mul_zero]
end start
/-- the endless net of k dimensions: two places are linked when they differ by one step in one direction -/
def Grid (k : ℕ) (a b : Fin k → ℤ) : Prop := ∃ i, (b i = a i + 1 ∨ a i = b i + 1) ∧ ∀ j, j ≠ i → a j = b j
/-- **2. There is one for each number of dimensions, and in each all places are alike:** a shift takes any place to any other and keeps every link. So "no place is singled out" does not pick a dimension. -/
theorem all_places_alike (k : ℕ) (p r : Fin k → ℤ) : ∃ shift : (Fin k → ℤ) → (Fin k → ℤ), Function.Bijective shift ∧ shift p = r ∧ ∀ a b, Grid k (shift a) (shift b) ↔ Grid k a b := by
  refine ⟨fun a j => a j + (r j - p j), ⟨fun a b h => ?_, fun b => ⟨fun j => b j - (r j - p j), ?_⟩⟩, ?_, fun a b => ⟨?_, ?_⟩⟩
  · funext j; have := congrFun h j; exact add_right_cancel this
  · funext j; exact sub_add_cancel _ _
  · funext j; exact add_sub_cancel _ _
  · rintro ⟨i, h, g⟩; exact ⟨i, by dsimp only at h; rcases h with h | h <;> [left; right] <;> linarith, fun j hj => add_right_cancel (g j hj)⟩
  · rintro ⟨i, h, g⟩; exact ⟨i, by dsimp only; rcases h with h | h <;> [left; right] <;> linarith, fun j hj => by show a j + _ = b j + _; rw [g j hj]⟩
theorem grid_is_a_net (k : ℕ) : (∀ a b, Grid k a b → Grid k b a) ∧ ∀ a, ¬ Grid k a a := by
  constructor
  · rintro a b ⟨i, h, g⟩; exact ⟨i, h.symm, fun j hj => (g j hj).symm⟩
  · rintro a ⟨i, h | h, _⟩ <;> linarith
/-- **3. A shortest way is a plain row.** f counts links from the first item. If the items r 0, r 1, .. are each linked to the next one, and f (r i) = i, then no two others of them are linked. So a plain row lies in every net, as long as the net is wide. -/
theorem shortest_is_a_row {S : Type*} (R : S → S → Prop) (irr : ∀ s, ¬ R s s) (f : S → ℕ) (hf : ∀ s t, R s t → f s ≤ f t + 1 ∧ f t ≤ f s + 1) (r : ℕ → S) (N : ℕ)
    (next : ∀ i, i + 1 < N → R (r i) (r (i + 1)) ∧ R (r (i + 1)) (r i)) (far : ∀ i, i < N → f (r i) = i) (i j : ℕ) (hi : i < N) (hj : j < N) : R (r i) (r j) ↔ i = j + 1 ∨ j = i + 1 := by
  constructor
  · intro h; have ⟨h1, h2⟩ := hf _ _ h; rw [far i hi, far j hj] at h1 h2
    have : i ≠ j := fun e => irr (r j) (by rw [e] at h; exact h)
    omega
  · rintro (h | h)
    · subst h; exact (next j hi).2
    · subst h; exact (next i hj).1
end Nets
#print axioms Nets.every_net_is_a_start
#print axioms Nets.all_places_alike
#print axioms Nets.grid_is_a_net
#print axioms Nets.shortest_is_a_row
