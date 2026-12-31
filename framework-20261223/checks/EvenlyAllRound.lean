import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # All things of one size, with those that turn back. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 210)
The net of step 156, alike in every place; S is its start, as many steps d as −d. A s is how many things of just s start items join a place to the one that is d further on:
    A 1 = S,   A s d = 2 · (sum over r of the sum of A r e · A (s − r) (d − e)) for d ≠ 0, and nothing for d = 0: things whose ends meet are silent to what would come next, and are left out.
1. `same_shape`: at every size the reach, the sum of A s d · f d · g d, is one number times the start's, the same number for all directions f and g. So on the net of straight steps it is round, exactly, at every size.
2. `walk`: if things whose ends meet are let through, all ways of s links are s steps one after the other, and the reach is s times that of one step, for each way: the size stands where time does in the law of heat.
3. `heat`: one item more: the new number at a place is the sum of the old ones at its neighbours. -/
open AddMonoidAlgebra Finsupp
namespace EvenlyAllRound
set_option linter.unusedSectionVars false
variable {D : Type*} [AddCommGroup D]
/-- a things that go by d -/
noncomputable def pt (d : D) (a : ℝ) : AddMonoidAlgebra ℝ D := Finsupp.single d a
theorem pt_mul (d e : D) (a b : ℝ) : pt d a * pt e b = pt (d + e) (a * b) := AddMonoidAlgebra.single_mul_single
@[elab_as_elim] theorem induct {p : AddMonoidAlgebra ℝ D → Prop} (A : AddMonoidAlgebra ℝ D) (h0 : p 0) (hadd : ∀ A B, p A → p B → p (A + B)) (hpt : ∀ d a, p (pt d a)) : p A :=
  Finsupp.induction_linear (p := p) A h0 (fun f g hf hg => hadd f g hf hg) hpt
/-- the sum of A d · w d -/
noncomputable def mom (w : D → ℝ) : AddMonoidAlgebra ℝ D →ₗ[ℝ] ℝ := Finsupp.linearCombination ℝ w
theorem mom_pt (w : D → ℝ) (d : D) (a : ℝ) : mom w (pt d a) = a * w d := Finsupp.linearCombination_single ℝ a d
/-- how many there are -/
noncomputable abbrev T : AddMonoidAlgebra ℝ D →ₗ[ℝ] ℝ := mom fun _ => 1
theorem T_mul (A B : AddMonoidAlgebra ℝ D) : T (A * B) = T A * T B := by
  induction A using induct with
  | h0 => simp
  | hadd A A' h h' => rw [add_mul, map_add, h, h', map_add, add_mul]
  | hpt d a =>
    induction B using induct with
    | h0 => simp
    | hadd B B' h h' => rw [mul_add, map_add, h, h', map_add, mul_add]
    | hpt e b => rw [pt_mul]; simp only [T, mom_pt]; ring
/-- two walks one after the other: the reach in f and g -/
theorem mom_mul (f g : D →+ ℝ) (A B : AddMonoidAlgebra ℝ D) :
    mom (fun d => f d * g d) (A * B) = mom (fun d => f d * g d) A * T B + mom f A * mom g B + mom g A * mom f B + T A * mom (fun d => f d * g d) B := by
  induction A using induct with
  | h0 => simp
  | hadd A A' h h' => rw [add_mul, map_add, h, h']; simp only [map_add]; ring
  | hpt d a =>
    induction B using induct with
    | h0 => simp
    | hadd B B' h h' => rw [mul_add, map_add, h, h']; simp only [map_add]; ring
    | hpt e b => rw [pt_mul]; simp only [T, mom_pt, map_add]; ring
/-- going the other way: d to −d -/
noncomputable def turn : AddMonoidAlgebra ℝ D →+* AddMonoidAlgebra ℝ D := AddMonoidAlgebra.mapDomainRingHom ℝ (negAddMonoidHom : D →+ D)
theorem turn_pt (d : D) (a : ℝ) : turn (pt d a) = pt (-d) a := Finsupp.mapDomain_single
theorem mom_turn (f : D →+ ℝ) (A : AddMonoidAlgebra ℝ D) : mom f (turn A) = - mom f A := by
  induction A using induct with
  | h0 => simp
  | hadd A A' h h' => rw [map_add, map_add, h, h', map_add]; ring
  | hpt d a => rw [turn_pt, mom_pt, mom_pt, map_neg]; ring
/-- a kind joins two places, in no order: as many go by d as by −d. So the sum of A d · f d is nothing. -/
theorem no_drift {A : AddMonoidAlgebra ℝ D} (h : turn A = A) (f : D →+ ℝ) : mom f A = 0 := by have := mom_turn f A; rw [h] at this; linarith
theorem at_add (A B : AddMonoidAlgebra ℝ D) (d : D) : (A + B) d = A d + B d := Finsupp.add_apply A B d
theorem at_sub (A B : AddMonoidAlgebra ℝ D) (d : D) : (A - B) d = A d - B d := Finsupp.sub_apply (g₁ := A) (g₂ := B) (a := d)
/-- the reach in f and g -/
noncomputable abbrev Re (f g : D →+ ℝ) (A : AddMonoidAlgebra ℝ D) : ℝ := mom (fun d => f d * g d) A
theorem Re_zero (f g : D →+ ℝ) (a : ℝ) : Re f g (pt 0 a) = 0 := by rw [Re, mom_pt, map_zero]; ring
/-- all ways to make a thing of s + 1 items out of two, r + 1 and s − r -/
noncomputable def pairs (A : ℕ → AddMonoidAlgebra ℝ D) (s : ℕ) : AddMonoidAlgebra ℝ D := (2 : ℝ) • ∑ r ∈ Finset.range s, A r * A (s - 1 - r)
/-- A s: the things of s + 1 items; those whose ends meet are left out -/
structure BySize (S : AddMonoidAlgebra ℝ D) (A : ℕ → AddMonoidAlgebra ℝ D) : Prop where
  first : A 0 = S
  more : ∀ s, 1 ≤ s → A s = pairs A s - pt 0 (pairs A s 0)
theorem even {S : AddMonoidAlgebra ℝ D} {A : ℕ → AddMonoidAlgebra ℝ D} (h : BySize S A) (hS : turn S = S) : ∀ s, turn (A s) = A s := by
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
    rcases Nat.eq_zero_or_pos s with rfl | hs
    · rw [h.first, hS]
    · have e : turn (pairs A s) = pairs A s := by
        unfold pairs; rw [two_smul, map_add, map_sum]
        rw [Finset.sum_congr rfl fun r hr => by have := Finset.mem_range.1 hr; rw [map_mul, ih r this, ih (s - 1 - r) (by omega)]]
      rw [h.more s hs, map_sub, e, turn_pt, neg_zero]
/-- **1. Exactly the start's shape at every size,** with the silent ones left out. -/
theorem same_shape {S : AddMonoidAlgebra ℝ D} {A : ℕ → AddMonoidAlgebra ℝ D} (h : BySize S A) (hS : turn S = S) : ∀ s, ∃ c : ℝ, ∀ f g : D →+ ℝ, Re f g (A s) = c * Re f g S := by
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
    rcases Nat.eq_zero_or_pos s with rfl | hs
    · exact ⟨1, fun f g => by rw [h.first, one_mul]⟩
    · choose! c hc using ih
      refine ⟨2 * ∑ r ∈ Finset.range s, (c r * T (A (s - 1 - r)) + T (A r) * c (s - 1 - r)), fun f g => ?_⟩
      rw [h.more s hs]
      have z : mom (fun d => f d * g d) (pt 0 (pairs A s 0)) = 0 := Re_zero f g (pairs A s 0)
      rw [Re, map_sub, z, sub_zero]; unfold pairs
      rw [map_smul, map_sum, smul_eq_mul, mul_assoc, Finset.sum_mul]; congr 1
      refine Finset.sum_congr rfl fun r hr => ?_
      have hr := Finset.mem_range.1 hr
      rw [mom_mul, no_drift (even h hS r) f, no_drift (even h hS r) g, show mom (fun d => f d * g d) (A r) = c r * Re f g S from hc r hr f g, show mom (fun d => f d * g d) (A (s - 1 - r)) = c (s - 1 - r) * Re f g S from hc _ (by omega) f g]
      ring
/-- **2. All ways of s links:** the reach grows as the number of links, to the first power. -/
theorem walk {S : AddMonoidAlgebra ℝ D} (hS : turn S = S) (f g : D →+ ℝ) : ∀ s : ℕ, Re f g (S ^ s) = s * T S ^ (s - 1) * Re f g S ∧ T (S ^ s) = T S ^ s
  | 0 => by
    rw [pow_zero, show (1 : AddMonoidAlgebra ℝ D) = pt 0 1 from rfl]
    exact ⟨by rw [Re_zero]; simp, by simp only [T, mom_pt]; simp⟩
  | s + 1 => by
    obtain ⟨a, b⟩ := walk hS f g s
    have t : ∀ n : ℕ, turn (S ^ n) = S ^ n := fun n => by rw [map_pow, hS]
    refine ⟨?_, by rw [pow_succ, T_mul, b, pow_succ]⟩
    rw [Re, pow_succ, mom_mul, no_drift (t s) f, no_drift (t s) g, show mom (fun d => f d * g d) (S ^ s) = _ from a, b]
    rcases Nat.eq_zero_or_pos s with rfl | hs
    · simp
    · obtain ⟨n, rfl⟩ : ∃ n, s = n + 1 := ⟨s - 1, by omega⟩
      rw [show n + 1 - 1 = n by omega, show n + 1 + 1 - 1 = n + 1 by omega]; push_cast; ring
theorem by_steps (A B : AddMonoidAlgebra ℝ D) (d : D) : (A * B) d = A.sum fun e a => a * B (d - e) := by
  induction A using induct with
  | h0 => rw [zero_mul, Finsupp.sum_zero_index]; rfl
  | hadd A A' h h' =>
    rw [add_mul, at_add, h, h']; exact (Finsupp.sum_add_index' (fun e => zero_mul _) fun e a a' => add_mul _ _ _).symm
  | hpt e a =>
    unfold pt; rw [Finsupp.sum_single_index (zero_mul _)]
    have := AddMonoidAlgebra.single_mul_apply a e B d; rwa [neg_add_eq_sub] at this
/-- **3. The law of heat, link by link.** -/
theorem heat (S : AddMonoidAlgebra ℝ D) (s : ℕ) (d : D) : (S ^ (s + 1)) d = S.sum fun e a => a * (S ^ s) (d - e) := by rw [pow_succ', by_steps]
end EvenlyAllRound
#print axioms EvenlyAllRound.same_shape
#print axioms EvenlyAllRound.walk
#print axioms EvenlyAllRound.heat
