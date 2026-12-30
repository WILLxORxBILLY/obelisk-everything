import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
/-! # How far do things reach on a net with no end? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 156)
The start is a net with no end that is alike in every place. A start item joins two places, and two items are other when they share just one place. Then every kind that is made joins two places too:
from i to k and from k to j makes from i to j. All ready ones go together at each beat. Let A d be how many things, at most n deep, join a place to the place that is d further on. Then
    next A d = S d + 2 · (sum of A e · A (d − e) over all e), for d ≠ 0,   and nothing for d = 0,
where S is the start. D is the group of the steps d: whole numbers for a row, pairs of them for a sheet, and so on; any commutative group will do.
1. `reach`: the exact law for the reach in two directions f and g, that is, the sum of A d · f d · g d.
2. `same_shape`: at every depth that reach is one number times the start's, the same number for all directions.
3. `round`: on the net of k dimensions made of straight steps the reach is alike in every direction, slanting ones too: it depends on the length of the direction only, by the rule of Pythagoras.
4. `doubles`: the mean square of the reach at least doubles from one beat to the next.
5 to 7. `gap`, `same_wave`, `square_law`: what waves over the net see of the counts (step 158).
8 to 10. `dies`, `local_law`, `one_more_direction`: along a line of made things (step 160).
11, 12. `deeper`, `quarter`: at the edge (step 164). -/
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
/-! ## Waves (CHAIN step 158)
A wave w over the net turns each count into one number and turns "one walk after another" into times: it is a ring map. The longest wave just adds up all counts. -/
section Waves
variable {R : Type*} [CommRing R] [Algebra ℝ R]
/-- one depth more, seen by a wave: the start, and twice the square, less twice what came back to its own place -/
theorem wave_next (w : AddMonoidAlgebra ℝ D →ₐ[ℝ] R) (S A : AddMonoidAlgebra ℝ D) : w (next S A) = w S + 2 * w A ^ 2 - 2 * algebraMap ℝ R ((A * A) 0) := by
  have h : pt (0 : D) ((A * A) 0) = algebraMap ℝ (AddMonoidAlgebra ℝ D) ((A * A) 0) := by
    rw [AddMonoidAlgebra.coe_algebraMap]; rfl
  unfold next; rw [map_add, map_smul, map_sub, map_mul, h, AlgHom.commutes, two_smul]; ring
/-- **5. Between two waves what came back drops out:** the gap grows by a law of its own -/
theorem gap (v w : AddMonoidAlgebra ℝ D →ₐ[ℝ] R) (S A : AddMonoidAlgebra ℝ D) : v (next S A) - w (next S A) = (v S - w S) + 2 * (v A - w A) * (v A + w A) := by
  rw [wave_next, wave_next]; ring
/-- **6. A wave is told only by what it makes of the start.** Two waves that agree on the start agree on all that is made, at every depth. -/
theorem same_wave (v w : AddMonoidAlgebra ℝ D →ₐ[ℝ] R) {S : AddMonoidAlgebra ℝ D} (h : v S = w S) : ∀ n, v (upTo S n) = w (upTo S n)
  | 0 => h
  | n + 1 => by show v (next S _) = w (next S _); rw [wave_next, wave_next, h, same_wave v w h n]
end Waves
/-- **7. The square law.** Count everything that can be made, a start item with weight t and a thing with the product of the weights of its start items (step 130). The counts P obey
P = t S + 2 P · P, but for what comes back to its own place, C. Let B be any algebra in which such counts can be added up and put one after another, and v, w two waves on it. With e = 1 − 4 P:
the square of e for v is that for w, and 8 t times the difference of the start. -/
theorem square_law {B R : Type*} [CommRing B] [Algebra ℝ B] [CommRing R] [Algebra ℝ R] (P S : B) (t C : ℝ) (h : P = t • S + (2 : ℝ) • (P * P - algebraMap ℝ B C)) (v w : B →ₐ[ℝ] R) :
    (1 - 4 * v P) ^ 2 = (1 - 4 * w P) ^ 2 + 8 * algebraMap ℝ R t * (w S - v S) := by
  have k : ∀ u : B →ₐ[ℝ] R, u P = algebraMap ℝ R t * u S + 2 * (u P * u P - algebraMap ℝ R C) := fun u => by
    conv_lhs => rw [h]
    rw [map_add, map_smul, map_smul, map_sub, map_mul, AlgHom.commutes, Algebra.smul_def, two_smul]; ring
  linear_combination (-8) * k v + 8 * k w
/-! ## Lines (CHAIN step 160)
A line is a row of things, each made from the one before and some other made thing, first or second. One step more: L (n + 1) = 4 P · L n, for the new partner may be fired at either end of the thing
and in either order. (Lines whose two ends meet are let through here.) -/
section Lines
variable {B : Type*} [CommRing B] [Algebra ℝ B]
/-- the lines of n steps that begin with what is in A -/
def line (P A : B) : ℕ → B
  | 0 => A
  | n + 1 => 4 * P * line P A n
theorem line_eq (P A : B) (n : ℕ) : line P A n = (4 * P) ^ n * A := by
  induction n with
  | zero => simp [line]
  | succ n ih => show 4 * P * line P A n = _; rw [ih, pow_succ]; ring
/-- **8. A wave dies along a line by the part e at each step.** -/
theorem dies {R : Type*} [CommRing R] [Algebra ℝ R] (w : B →ₐ[ℝ] R) (P A : B) (n : ℕ) : w (line P A n) = (1 - (1 - 4 * w P)) ^ n * w A := by
  have h4 : w (4 : B) = 4 := map_ofNat w 4
  rw [line_eq, map_mul, map_pow, map_mul, h4]; ring
/-- **9. The local law.** A step may be of any length, for P joins places at any distance. Yet the change of the change from step to step is given by the start alone, that is, by next neighbours:
it is (1 + 16 C) L n − 8 t S · L n. Here S · L adds up L over the next neighbours. -/
theorem local_law (P S : B) (t C : ℝ) (h : P = t • S + (2 : ℝ) • (P * P - algebraMap ℝ B C)) (A : B) (n : ℕ) :
    line P A (n + 2) - 2 * line P A (n + 1) + line P A n = algebraMap ℝ B (1 + 16 * C) * line P A n - 8 * algebraMap ℝ B t * (S * line P A n) := by
  have k : P = algebraMap ℝ B t * S + 2 * (P * P - algebraMap ℝ B C) := by
    conv_lhs => rw [h]
    rw [Algebra.smul_def, two_smul]; ring
  have e : line P A (n + 2) = 4 * P * (4 * P * line P A n) := rfl
  have e' : line P A (n + 1) = 4 * P * line P A n := rfl
  rw [e, e', map_add, map_one, map_mul, map_ofNat]
  linear_combination (-8 * line P A n) * k
/-- **10.** With s₀ what the longest wave makes of S and e₀² = 1 + 16 C − 8 t s₀: (the change of the change with depth) + 8 t (neighbours less itself) = e₀² (itself). At the edge e₀ is 0. -/
theorem one_more_direction (P S : B) (t C s₀ : ℝ) (h : P = t • S + (2 : ℝ) • (P * P - algebraMap ℝ B C)) (A : B) (n : ℕ) :
    (line P A (n + 2) - 2 * line P A (n + 1) + line P A n) + 8 * algebraMap ℝ B t * (S * line P A n - algebraMap ℝ B s₀ * line P A n) = algebraMap ℝ B (1 + 16 * C - 8 * t * s₀) * line P A n := by
  rw [local_law P S t C h]; simp only [map_sub, map_add, map_mul, map_one, map_ofNat]; ring
end Lines
/-! ## Why the sign is plus (the Ellis session's theorems, Dec 30, from its attack on step 160) -/
/-- the change of the change, taken at the end of the three steps, is e²; taken in the middle it is e² / (1 − e). So a line turned round obeys another law, and depth is a direction like the others only
where e is small: for long lines. -/
theorem in_the_middle (e L : ℝ) (h : 1 - e ≠ 0) : (1 - e) * L - 2 * L + L / (1 - e) = e ^ 2 / (1 - e) * L := by field_simp; ring
/-- **No count gives the sign of a time.** Add up any counts P d, none below nothing, each times the cosine that a wave has there. The wave keeps strictly less than the even one, as soon as one counted step
has a cosine that is not 1 or −1. A wave in time keeps all of itself. -/
theorem keeps_less {X : Type*} (s : Finset X) (P x : X → ℝ) (pos : ∀ d ∈ s, 0 ≤ P d) (d : X) (hd : d ∈ s) (c : 0 < P d) (n : |Real.cos (x d)| < 1) :
    |∑ d ∈ s, P d * Real.cos (x d)| < ∑ d ∈ s, P d := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans_lt (Finset.sum_lt_sum (fun d hd => ?_) ⟨d, hd, ?_⟩)
  · rw [abs_mul, abs_of_nonneg (pos d hd)]; exact mul_le_of_le_one_right (pos d hd) (Real.abs_cos_le_one _)
  · rw [abs_mul, abs_of_pos c]; exact mul_lt_of_lt_one_right c n
/-! ## At the edge (CHAIN step 164) -/
section Edge
variable {B : Type*} [CommRing B] [Algebra ℝ B]
/-- **11. What is deeper.** P counts everything, A what is at most n deep, and U = P − A what is deeper. One depth more: U goes to 4 P · U − 2 U · U, less what differs in what comes back. -/
theorem deeper (P A S : B) (t C C' : ℝ) (h : P = t • S + (2 : ℝ) • (P * P - algebraMap ℝ B C)) :
    P - (t • S + (2 : ℝ) • (A * A - algebraMap ℝ B C')) = 4 * P * (P - A) - 2 * (P - A) ^ 2 - 2 * (algebraMap ℝ B C - algebraMap ℝ B C') := by
  have k : P = t • S + 2 * (P * P - algebraMap ℝ B C) := by
    conv_lhs => rw [h]
    rw [two_smul ℝ (P * P - algebraMap ℝ B C)]; ring
  rw [two_smul ℝ (A * A - algebraMap ℝ B C')]; linear_combination k
/-- **12. A quarter.** At the edge the longest wave has e = 0. Then the total at a place is 1/4, whatever the net. -/
theorem quarter (p : ℝ) (edge : 1 - 4 * p = 0) : p = 1 / 4 := by linarith
end Edge
end RoundByCounting
#print axioms RoundByCounting.reach
#print axioms RoundByCounting.same_shape
#print axioms RoundByCounting.round
#print axioms RoundByCounting.doubles
#print axioms RoundByCounting.gap
#print axioms RoundByCounting.same_wave
#print axioms RoundByCounting.square_law
#print axioms RoundByCounting.dies
#print axioms RoundByCounting.local_law
#print axioms RoundByCounting.one_more_direction
#print axioms RoundByCounting.deeper
#print axioms RoundByCounting.in_the_middle
#print axioms RoundByCounting.keeps_less
