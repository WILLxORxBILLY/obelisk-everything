import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # How far do things reach on a net with no end? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 156)
The start is a net with no end that is alike in every place. A start item joins two places, and two items are other when they share just one place. Then every kind that is made joins two places too:
from i to k and from k to j makes from i to j. All ready ones go together at each beat. Let A d be how many things, at most n deep, join a place to the place that is d further on. Then
    next A d = S d + 2 · (sum of A e · A (d − e) over all e), for d ≠ 0,   and nothing for d = 0,
where S is the start. D is the group of the steps d: whole numbers for a row, pairs of them for a sheet, and so on; any commutative group will do.
1. `reach`: the exact law for the reach in two directions f and g, that is, the sum of A d · f d · g d.
2. `same_shape`: at every depth that reach is one number times the start's, the same number for all directions.
3. `round`: on the net of k dimensions made of straight steps the reach is alike in every direction, slanting ones too: it depends on the length of the direction only, by the rule of Pythagoras.
4. `doubles`: the mean square of the reach at least doubles from one beat to the next. -/
open AddMonoidAlgebra Finsupp
namespace RoundByCounting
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
/-- one beat -/
noncomputable def next (S A : AddMonoidAlgebra ℝ D) : AddMonoidAlgebra ℝ D := S + (2 : ℝ) • (A * A - pt 0 ((A * A) 0))
theorem at_add (A B : AddMonoidAlgebra ℝ D) (d : D) : (A + B) d = A d + B d := Finsupp.add_apply A B d
theorem at_sub (A B : AddMonoidAlgebra ℝ D) (d : D) : (A - B) d = A d - B d := Finsupp.sub_apply (g₁ := A) (g₂ := B) (a := d)
theorem at_smul (c : ℝ) (A : AddMonoidAlgebra ℝ D) (d : D) : (c • A) d = c * A d := Finsupp.smul_apply c A d
/-- for d ≠ 0: what there was at the start, and all ways to go by d in two -/
theorem next_at (S A : AddMonoidAlgebra ℝ D) {d : D} (h : d ≠ 0) : next S A d = S d + 2 * (A * A) d := by
  unfold next; rw [at_add, at_smul, at_sub, show pt (0 : D) ((A * A) 0) d = 0 from Finsupp.single_eq_of_ne (Ne.symm h), sub_zero]
/-- nothing comes back to its own place -/
theorem next_zero (S A : AddMonoidAlgebra ℝ D) : next S A 0 = S 0 := by
  unfold next; rw [at_add, at_smul, at_sub, show pt (0 : D) ((A * A) 0) 0 = (A * A) 0 from Finsupp.single_eq_same, sub_self, mul_zero, add_zero]
theorem next_turn {S A : AddMonoidAlgebra ℝ D} (hS : turn S = S) (hA : turn A = A) : turn (next S A) = next S A := by
  have e : turn ((2 : ℝ) • (A * A - pt 0 ((A * A) 0))) = (2 : ℝ) • (A * A - pt 0 ((A * A) 0)) := by
    rw [two_smul, map_add, map_sub, map_mul, hA, turn_pt, neg_zero]
  unfold next; rw [map_add, hS, e]
/-- **1. The exact law for the reach.** -/
theorem reach {S A : AddMonoidAlgebra ℝ D} (hA : turn A = A) (f g : D →+ ℝ) :
    mom (fun d => f d * g d) (next S A) = mom (fun d => f d * g d) S + 4 * T A * mom (fun d => f d * g d) A := by
  unfold next; rw [map_add, map_smul, map_sub, mom_pt, mom_mul, no_drift hA f, no_drift hA g]; simp only [map_zero, smul_eq_mul]; ring
theorem how_many {S A : AddMonoidAlgebra ℝ D} : T (next S A) = T S + 2 * T A ^ 2 - 2 * (A * A) 0 := by
  unfold next; rw [map_add, map_smul, map_sub, T_mul]; simp only [T, mom_pt, smul_eq_mul]; ring
/-- what there is, at most n deep -/
noncomputable def upTo (S : AddMonoidAlgebra ℝ D) : ℕ → AddMonoidAlgebra ℝ D
  | 0 => S
  | n + 1 => next S (upTo S n)
theorem upTo_turn {S : AddMonoidAlgebra ℝ D} (hS : turn S = S) : ∀ n, turn (upTo S n) = upTo S n
  | 0 => hS
  | n + 1 => next_turn hS (upTo_turn hS n)
/-- **2. The shape of the reach is the start's, at every depth:** one number for all directions. -/
theorem same_shape {S : AddMonoidAlgebra ℝ D} (hS : turn S = S) (n : ℕ) : ∃ c : ℝ, ∀ f g : D →+ ℝ, mom (fun d => f d * g d) (upTo S n) = c * mom (fun d => f d * g d) S := by
  induction n with
  | zero => exact ⟨1, fun f g => (one_mul _).symm⟩
  | succ n ih =>
    obtain ⟨c, hc⟩ := ih
    exact ⟨1 + 4 * T (upTo S n) * c, fun f g => by show mom _ (next S (upTo S n)) = _; rw [reach (upTo_turn hS n), hc]; ring⟩
/-- **4. The mean square at least doubles,** if the start is not more than twice what comes back to its own place (true for whole numbers of things). -/
theorem doubles {S A : AddMonoidAlgebra ℝ D} (hA : turn A = A) (f : D →+ ℝ) (vS : 0 ≤ mom (fun d => f d * f d) S) (vA : 0 ≤ mom (fun d => f d * f d) A) (tA : 0 ≤ T A) (b : T S ≤ 2 * (A * A) 0) :
    2 * mom (fun d => f d * f d) A * T (next S A) ≤ mom (fun d => f d * f d) (next S A) * T A := by
  rw [reach hA, how_many]; nlinarith [mul_nonneg vS tA, mul_nonneg vA (sub_nonneg.2 b)]
/-! ## The net of k dimensions, made of straight steps -/
variable {k : ℕ}
/-- one step along axis i -/
def step (i : Fin k) : Fin k → ℤ := Pi.single i 1
/-- one start item from each place along each axis; it joins its two places, so it is counted from both -/
noncomputable def cube (k : ℕ) : AddMonoidAlgebra ℝ (Fin k → ℤ) := ∑ i, (pt (step i) 1 + pt (-step i) 1)
theorem cube_turn : turn (cube k) = cube k := by
  unfold cube; rw [map_sum]; refine Finset.sum_congr rfl fun i _ => ?_; rw [map_add, turn_pt, turn_pt, neg_neg, add_comm]
/-- how far d goes in the direction u -/
def along (u : Fin k → ℝ) : (Fin k → ℤ) →+ ℝ where
  toFun d := ∑ i, u i * d i
  map_zero' := by simp
  map_add' d e := by simp [mul_add, Finset.sum_add_distrib]
theorem along_step (u : Fin k → ℝ) (i : Fin k) : along u (step i) = u i := by
  show ∑ j, u j * ((step i j : ℤ) : ℝ) = u i
  rw [Finset.sum_eq_single i]
  · simp [step]
  · intro j _ h; simp [step, Pi.single_eq_of_ne h]
  · intro h; exact absurd (Finset.mem_univ _) h
theorem cube_reach (u v : Fin k → ℝ) : mom (fun d => along u d * along v d) (cube k) = 2 * ∑ i, u i * v i := by
  unfold cube; rw [map_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_add, mom_pt, mom_pt, map_neg, map_neg, along_step, along_step]; ring
/-- **3. Round.** At every depth, the sum of the squares of how far things go in the direction u is one number times u₁² + u₂² + … : the same in every direction of one length. -/
theorem round (n : ℕ) : ∃ c : ℝ, ∀ u : Fin k → ℝ, mom (fun d => along u d * along u d) (upTo (cube k) n) = c * ∑ i, u i ^ 2 := by
  obtain ⟨c, hc⟩ := same_shape (S := cube k) cube_turn n
  exact ⟨2 * c, fun u => by rw [hc, cube_reach, show ∑ i, u i * u i = ∑ i, u i ^ 2 from Finset.sum_congr rfl fun i _ => (sq _).symm]; ring⟩
end RoundByCounting
#print axioms RoundByCounting.reach
#print axioms RoundByCounting.same_shape
#print axioms RoundByCounting.round
#print axioms RoundByCounting.doubles
