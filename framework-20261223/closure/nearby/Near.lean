import Mathlib
/-! # Facts make a near. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 101.
B u v = 1: other, 0: silent. S: all that is sure for the world. A cell has ways x, y, x + y, each two other. To agree: the sum is sure. Near: the group that holds the three ways of a cell (run 100). -/
open Finset
set_option linter.unusedSectionVars false
namespace Near
section reading
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **1. Reading cuts.** x is read, so it is sure. y is another way of the same cell, and r anything that is silent to x, so anything of other cells. Then y does not agree with r. So a cell that was just read shares no open way with anything. -/
theorem reading_cuts (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (x y r : V) (hx : x ∈ S) (o : B x y = 1) (far : B x r = 0) : y + r ∉ S := fun h => by
  have := iso _ hx _ h; rw [map_add, o, far, add_zero] at this; exact one_ne_zero this
/-- **2. What was read stands alone.** After x is read, each sure thing is one of the rest, or one of the rest together with x. So the world falls apart into this cell and the rest. -/
theorem read_stands_alone (self : ∀ v, B v v = 0) (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (x y : V) (hx : x ∈ S) (o : B x y = 1) (s : V) (hs : s ∈ S) : ∃ α : ZMod 2, s + α • x ∈ S ∧ B (s + α • x) x = 0 ∧ B (s + α • x) y = 0 := by
  refine ⟨B s y, S.add_mem hs (S.smul_mem _ hx), ?_, ?_⟩
  · rw [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, iso _ hs _ hx, self, smul_zero, add_zero]
  · have t : (2 : ZMod 2) = 0 := rfl
    rw [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, o, smul_eq_mul, mul_one]; linear_combination (B s y) * t
/-- **3. What is apart shares nothing.** The world is parted: all that is sure is put together from sure things of A and sure things of C, and A and C have nothing in common. If a of A agrees with c of C, both were sure already. So nothing open in A is held by C. -/
theorem apart_shares_nothing (A C SA SC : Submodule (ZMod 2) V) (a_in : SA ≤ A) (c_in : SC ≤ C) (apart : A ⊓ C = ⊥) (a c : V) (ha : a ∈ A) (hc : c ∈ C) (h : a + c ∈ SA ⊔ SC) : a ∈ SA ∧ c ∈ SC := by
  obtain ⟨s, hs, t, ht, e⟩ := Submodule.mem_sup.1 h
  have k : a - s = t - c := by rw [sub_eq_sub_iff_add_eq_add, ← e]; abel
  have z : a - s = 0 := by
    have : a - s ∈ A ⊓ C := ⟨A.sub_mem ha (a_in hs), by rw [k]; exact C.sub_mem (c_in ht) hc⟩
    rwa [apart, Submodule.mem_bot] at this
  exact ⟨by rw [sub_eq_zero.1 z]; exact hs, by rw [z] at k; rw [← sub_eq_zero.1 k.symm]; exact ht⟩
/-- **4. And it stays apart.** A and C are silent to each other. An act of u from A moves A within itself and leaves all of C alone. And if p from A is read, what is sure in A afterwards is again in A. So only a meeting, an act that has a part in both, can join them. Then what a cell shares goes only along chains of meetings with no reading on the way. -/
theorem stays_apart (A C SA : Submodule (ZMod 2) V) (a_in : SA ≤ A) (silent : ∀ a ∈ A, ∀ c ∈ C, B a c = 0) (u : V) (hu : u ∈ A) : (∀ v ∈ A, v + B u v • u ∈ A) ∧ (∀ c ∈ C, c + B u c • u = c) ∧ (SA ⊓ LinearMap.ker (B u)) ⊔ Submodule.span (ZMod 2) {u} ≤ A :=
  ⟨fun v hv => A.add_mem hv (A.smul_mem _ hu), fun c hc => by rw [silent u hu c hc, zero_smul, add_zero], sup_le (inf_le_left.trans a_in) (by rw [Submodule.span_le, Set.singleton_subset_iff]; exact hu)⟩
end reading
/-- **5. Acts alone spread.** In each round each thing meets at most one other, m t. A sum of ways touches the cells f t. Then after t rounds it touches at most 2^t times as many as at the start. (And it is not less for long: counted.) -/
theorem spreads {X : Type*} [DecidableEq X] (m : ℕ → X → X) (f : ℕ → Finset X) (step : ∀ t, f (t + 1) ⊆ f t ∪ (f t).image (m t)) (t : ℕ) : (f t).card ≤ 2 ^ t * (f 0).card := by
  induction t with
  | zero => simp
  | succ t ih =>
    calc (f (t + 1)).card ≤ (f t ∪ (f t).image (m t)).card := card_le_card (step t)
      _ ≤ (f t).card + ((f t).image (m t)).card := card_union_le _ _
      _ ≤ (f t).card + (f t).card := Nat.add_le_add_left card_image_le _
      _ ≤ 2 ^ (t + 1) * (f 0).card := by rw [pow_succ]; linarith
/-- **6. If each link of a chain leads to less than one more, chains end.** c k: how many things are k meetings away, on the mean. μ: how many further meetings each one leads to before a reading stops it. If μ is less than 1, all together are at most c 0 / (1 - μ), and the size of the world is not in it. -/
theorem chains_end (c : ℕ → ℝ) (μ : ℝ) (h0 : 0 ≤ μ) (h1 : μ < 1) (pos : ∀ k, 0 ≤ c k) (next : ∀ k, c (k + 1) ≤ μ * c k) (n : ℕ) : ∑ k ∈ range n, c k ≤ c 0 / (1 - μ) := by
  have d : 0 < 1 - μ := by linarith
  have key : ∀ n, (1 - μ) * ∑ k ∈ range n, c k ≤ c 0 - c n + 0 * μ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, mul_add]; have := next n; nlinarith
  rw [le_div_iff₀ d]; have := key n; have := pos n; linarith
end Near
#print axioms Near.reading_cuts
#print axioms Near.read_stands_alone
#print axioms Near.apart_shares_nothing
#print axioms Near.stays_apart
#print axioms Near.spreads
#print axioms Near.chains_end
