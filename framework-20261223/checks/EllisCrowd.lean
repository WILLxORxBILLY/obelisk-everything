import Mathlib
/-! # What does a crowd do to a clock? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
T = the things that are there. r u v = "the act (u, v) is ready": the two are other, and this act has not been done. One act goes at a time, and every ready act is as likely as any other (steps 132 and 146). -/
open Finset
namespace Crowd
variable {T : Type*} [Fintype T] [DecidableEq T] (r : T → T → Prop) [DecidableRel r]
/-- all ready acts -/
def ready : Finset (T × T) := univ.filter fun p => r p.1 p.2
/-- the chance that the next act is one of E -/
def chance (E : Finset (T × T)) : ℚ := (E.card : ℚ) / ((ready r).card : ℚ)
/-- the acts in which h takes part -/
def withH (h : T) : Finset (T × T) := (ready r).filter fun p => p.1 = h ∨ p.2 = h
/-- the crowd round h: the ready acts from h, and those to h -/
def crowd (h : T) : ℕ := (univ.filter fun v => r h v).card + (univ.filter fun v => r v h).card
/-- **1. A line that goes on with whoever comes** ticks when h takes part in any act. The number of such acts is the crowd round h. -/
theorem open_line (irr : ∀ u, ¬ r u u) (h : T) : (withH r h).card = crowd r h := by
  have e : withH r h = ((univ.filter fun v => r h v).map ⟨fun v => (h, v), fun a b e => (Prod.mk.inj e).2⟩) ∪ ((univ.filter fun v => r v h).map ⟨fun v => (v, h), fun a b e => (Prod.mk.inj e).1⟩) := by
    ext ⟨a, b⟩
    simp only [withH, ready, mem_filter, mem_univ, true_and, mem_union, mem_map, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨q, rfl | rfl⟩
      · exact Or.inl ⟨b, q, rfl, rfl⟩
      · exact Or.inr ⟨a, q, rfl, rfl⟩
    · rintro (⟨v, q, rfl, rfl⟩ | ⟨v, q, rfl, rfl⟩)
      · exact ⟨q, Or.inl rfl⟩
      · exact ⟨q, Or.inr rfl⟩
  rw [e, card_union_of_disjoint, card_map, card_map]; · rfl
  rw [disjoint_left]; rintro ⟨a, b⟩ p q
  simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.coeFn_mk, Prod.mk.injEq] at p q
  obtain ⟨v, s, rfl, rfl⟩ := p; obtain ⟨w, _, rfl, rfl⟩ := q; exact irr _ s
/-- so two open lines tick in proportion to their crowds -/
theorem faster_in_a_crowd (irr : ∀ u, ¬ r u u) (h h' : T) : chance r (withH r h) * crowd r h' = chance r (withH r h') * crowd r h := by
  unfold chance; rw [open_line r irr, open_line r irr]; ring
/-- the two acts of a clock that keeps to itself: h with its own partner y, either way round -/
def own (h y : T) : Finset (T × T) := (ready r).filter fun p => p = (h, y) ∨ p = (y, h)
/-- **2. A clock that keeps to itself does not feel the crowd.** Whatever else is there, at its place or anywhere: any two such clocks have the same chance to tick next. (Decision 3: "Yes, only those two".) -/
theorem own_is_two (irr : ∀ u, ¬ r u u) (h y : T) (a : r h y) (b : r y h) : (own r h y).card = 2 := by
  have ne : (h, y) ≠ (y, h) := by intro e; have := (Prod.mk.inj e).1; subst this; exact irr _ a
  have e : own r h y = {(h, y), (y, h)} := by
    ext p; simp only [own, ready, mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
    constructor
    · exact fun x => x.2
    · rintro (rfl | rfl)
      · exact ⟨a, Or.inl rfl⟩
      · exact ⟨b, Or.inr rfl⟩
  rw [e, card_pair ne]
theorem no_crowd_felt (irr : ∀ u, ¬ r u u) (h y h' y' : T) (a : r h y) (b : r y h) (a' : r h' y') (b' : r y' h') : chance r (own r h y) = chance r (own r h' y') := by
  unfold chance; rw [own_is_two r irr h y a b, own_is_two r irr h' y' a' b']
/-- **3. And one act at a time, such a clock runs out.** Let the number of ready acts grow at least like c n^2, where n counts the acts. Then its chances to tick add up to 4 / c at most, however long the run goes on. -/
theorem runs_out (R : ℕ → ℝ) (c : ℝ) (hc : 0 < c) (grows : ∀ n : ℕ, c * ((n : ℝ) + 1) ^ 2 ≤ R n) (M : ℕ) : ∑ n ∈ range M, 2 / R n ≤ 4 / c := by
  have s : ∀ M : ℕ, ∑ n ∈ range (M + 1), 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 - 1 / ((M : ℝ) + 1) := by
    intro M; induction M with
    | zero => norm_num
    | succ M ih =>
      rw [sum_range_succ]; push_cast
      have p : (0 : ℝ) < (M : ℝ) + 1 := by positivity
      have q : (1 : ℝ) / ((M : ℝ) + 1 + 1) ^ 2 ≤ 1 / ((M : ℝ) + 1) - 1 / ((M : ℝ) + 1 + 1) := by
        rw [div_sub_div _ _ p.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
      linarith
  have t : ∑ n ∈ range M, 1 / ((n : ℝ) + 1) ^ 2 ≤ 2 := by
    rcases M with _ | M
    · simp
    · have := s M; have : (0 : ℝ) ≤ 1 / ((M : ℝ) + 1) := by positivity
      linarith
  calc ∑ n ∈ range M, 2 / R n ≤ ∑ n ∈ range M, (2 / c) * (1 / ((n : ℝ) + 1) ^ 2) := by
        apply sum_le_sum; intro n _
        have p : 0 < c * ((n : ℝ) + 1) ^ 2 := by positivity
        calc 2 / R n ≤ 2 / (c * ((n : ℝ) + 1) ^ 2) := div_le_div_of_nonneg_left (by norm_num) p (grows n)
          _ = (2 / c) * (1 / ((n : ℝ) + 1) ^ 2) := by field_simp
    _ = (2 / c) * ∑ n ∈ range M, 1 / ((n : ℝ) + 1) ^ 2 := by rw [mul_sum]
    _ ≤ (2 / c) * 2 := by apply mul_le_mul_of_nonneg_left t; positivity
    _ = 4 / c := by ring
/-- **4. An open line goes on.** If its chance is at least c / n at the n-th act, the chances add up beyond every bound. -/
theorem goes_on (c : ℝ) (hc : 0 < c) (K : ℝ) : ∃ M : ℕ, K ≤ ∑ n ∈ range M, c / ((n : ℝ) + 1) := by
  have h := Real.tendsto_sum_range_one_div_nat_succ_atTop
  obtain ⟨M, hM⟩ := (Filter.tendsto_atTop.mp h (K / c)).exists
  refine ⟨M, ?_⟩
  have : ∑ n ∈ range M, c / ((n : ℝ) + 1) = c * ∑ n ∈ range M, 1 / ((n : ℝ) + 1) := by rw [mul_sum]; apply sum_congr rfl; intros; ring
  rw [this]; rw [div_le_iff₀ hc] at hM; linarith
end Crowd
#print axioms Crowd.open_line
#print axioms Crowd.faster_in_a_crowd
#print axioms Crowd.own_is_two
#print axioms Crowd.no_crowd_felt
#print axioms Crowd.runs_out
#print axioms Crowd.goes_on
