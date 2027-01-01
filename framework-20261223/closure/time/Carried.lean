import Mathlib
/-! # The register grows. Does news stay small? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 88, second part.
Things are made without end, and each new thing is read by what it means. Any acts, in any order, other ones at each layer. -/
namespace Carried
/-- a thing: a start, or what u becomes when v acts on it -/
inductive Thing (S : Type*) | start (s : S) | made (u v : Thing S)
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
def depth : Thing S → ℕ | .start _ => 0 | .made u v => max (depth u) (depth v) + 1
/-- what a thing means -/
def mean : Thing S → V | .start s => m s | .made u v => mean u + B (mean v) (mean u) • mean v
/-- **1. Things grow without end, meanings do not.** From finitely many starts only finitely many meanings can ever be made. -/
theorem few_meanings [Finite S] : (Set.range (mean B m)).Finite := by
  have i : Set.range (mean B m) ⊆ (Submodule.span (ZMod 2) (Set.range m) : Set V) := by
    rintro _ ⟨t, rfl⟩
    induction t with
    | start s => exact Submodule.subset_span ⟨s, rfl⟩
    | made u v hu hv => exact Submodule.add_mem _ hu (Submodule.smul_mem _ _ hv)
  have f : Module.Finite (ZMod 2) (Submodule.span (ZMod 2) (Set.range m)) := Module.Finite.span_of_finite _ (Set.finite_range m)
  have g : Finite (Submodule.span (ZMod 2) (Set.range m)) := Module.finite_of_finite (ZMod 2)
  exact (Set.toFinite (Submodule.span (ZMod 2) (Set.range m) : Set V)).subset i
/-- **2. So there is a depth from which on nothing new is ever meant.** -/
theorem full [Finite S] : ∃ N, ∀ t : Thing S, ∃ u : Thing S, depth u ≤ N ∧ mean B m u = mean B m t := by
  have f := few_meanings B m
  choose g hg using fun x : Set.range (mean B m) => x.2
  have : Finite (Set.range (mean B m)) := f
  obtain ⟨N, hN⟩ := (Set.finite_range fun x => depth (g x)).bddAbove
  exact ⟨N, fun t => ⟨g ⟨_, t, rfl⟩, hN ⟨_, rfl⟩, hg ⟨_, t, rfl⟩⟩⟩
/-- **3. From there on small news stays small,** and not one bit is added. News is a number for each meaning. If it is at most e for all that is made up to that depth, it is at most e for all that is ever made, by any acts. -/
theorem small_stays_small [Finite S] : ∃ N, ∀ (news : V → ℝ) (e : ℝ), (∀ u : Thing S, depth u ≤ N → |news (mean B m u)| ≤ e) → ∀ t : Thing S, |news (mean B m t)| ≤ e := by
  obtain ⟨N, h⟩ := full B m
  exact ⟨N, fun news e small t => by obtain ⟨u, d, q⟩ := h t; rw [← q]; exact small u d⟩
/-- **4. The beat.** Take any thing of each layer, one after the other. If its news goes as c z^t, then z has just the size 1. No fixed row of acts, no fixed register. -/
theorem beat [Finite S] (news : V → ℂ) (x : ℕ → Thing S) (c z : ℂ) (hc : c ≠ 0) (hz : z ≠ 0) (h : ∀ t, news (mean B m (x t)) = c * z ^ t) : ‖z‖ = 1 := by
  have f : (Set.range fun t => c * z ^ t).Finite := ((few_meanings B m).image news).subset (by rintro _ ⟨t, rfl⟩; exact ⟨_, ⟨x t, rfl⟩, h t⟩)
  have : ¬ Function.Injective fun t : ℕ => c * z ^ t := fun i => Set.infinite_range_of_injective i f
  simp only [Function.Injective, not_forall] at this
  obtain ⟨a, b, e, ne⟩ := this
  have e' : z ^ a = z ^ b := mul_left_cancel₀ hc e
  have key : ∀ a b : ℕ, a < b → z ^ a = z ^ b → ‖z‖ = 1 := fun a b l e => by
    have o : z ^ (b - a) = 1 := by
      have : z ^ a * z ^ (b - a) = z ^ a * 1 := by rw [← pow_add, Nat.add_sub_cancel' l.le, mul_one, e]
      exact mul_left_cancel₀ (pow_ne_zero a hz) this
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg z) (Nat.sub_ne_zero_of_lt l)).1 (by rw [← norm_pow, o, norm_one])
  rcases lt_or_gt_of_ne ne with l | l
  · exact key a b l e'
  · exact key b a l e'.symm
/-- **5. The same if the law holds only nearly:** if the news is c z^t up to half its size at each layer, it does not grow. -/
theorem nearly [Finite S] (news : V → ℂ) (x : ℕ → Thing S) (c z : ℂ) (hc : c ≠ 0) (h : ∀ t, ‖news (mean B m (x t)) - c * z ^ t‖ ≤ ‖c * z ^ t‖ / 2) : ‖z‖ ≤ 1 := by
  by_contra g; push_neg at g
  obtain ⟨K, hK⟩ := (((few_meanings B m).image news).image norm).bddAbove
  obtain ⟨t, ht⟩ := pow_unbounded_of_one_lt (2 * K / ‖c‖) g
  have cp : 0 < ‖c‖ := norm_pos_iff.2 hc
  have b : ‖news (mean B m (x t))‖ ≤ K := hK ⟨_, ⟨_, ⟨x t, rfl⟩, rfl⟩, rfl⟩
  have l := norm_sub_norm_le (c * z ^ t) (news (mean B m (x t)))
  rw [norm_sub_rev] at l
  have s : ‖c * z ^ t‖ = ‖c‖ * ‖z‖ ^ t := by rw [norm_mul, norm_pow]
  have q := h t
  rw [s] at l q
  rw [div_lt_iff₀ cp] at ht
  nlinarith
/-- **6. The limit, sharp: to be carried unchanged is not enough.** Let a thing mean what nothing in the old part means. Then there is news that is 0 on all of the old part, is carried unchanged, and is as large as you like on the new thing. So while the register still fills, or if the start is endless, the meanings alone do not hold news down. -/
theorem new_is_free (old : Set (Thing S)) (t : Thing S) (new : ∀ u ∈ old, mean B m u ≠ mean B m t) (K : ℝ) : ∃ news : V → ℝ, (∀ u ∈ old, news (mean B m u) = 0) ∧ news (mean B m t) = K := by
  classical
  exact ⟨fun v => if v = mean B m t then K else 0, fun u hu => if_neg (new u hu), if_pos rfl⟩
end Carried
#print axioms Carried.few_meanings
#print axioms Carried.full
#print axioms Carried.small_stays_small
#print axioms Carried.beat
#print axioms Carried.nearly
#print axioms Carried.new_is_free
