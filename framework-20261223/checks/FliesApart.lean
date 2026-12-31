import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
/-! # In a crowd of whole things nothing holds together, and what lasts goes along one of the ways. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 254)
A thing: a pair (place, m). m says which way it goes, `way m`, and may be more than that, so a thing may remember something. The ways are of any lengths, in any number of directions; to stand still is a way too. A state: finitely many things on a net without end, at most one for each place and m. A beat: an act G at all places at once, then each thing goes one link along its way. Of G only this is asked (`Act`): at each place the number of things and the sum of their ways stay. It may look at all other places, and need not be one that can be undone.
The spread: over all pairs, the squares of how far apart they are.
1. `one_beat`: in a beat the spread grows by 4 x `growth` and by the spread of the ways, and `growth` grows by half the spread of the ways. So the growth never gets smaller, whatever G is. 2. `apart_or_one_way`: let there be finitely many ways; then for every distance there is a beat at which two are farther apart, or at which all go one and the same way (all stand still, for one). 3. If all ways are of length 1: `spread_after`, the spread after t beats is a + b t + c t², c the spread of the ways, as if they had never met; and `flies_apart`: if two go different ways at the start, some two get farther apart than any distance.
4. `lasting_goes_a_way`: an amount that is read off within a distance r, is a wave, and is taken l times at each beat: then l is what one of the ways gives, or the amount is nothing. (Here m is the way and no more, and there are finitely many.) 5. `few_directions`: in a plane N ways give one speed, not nothing, in 2 N directions at most. So no such wave is round. -/
open Finset
open scoped RealInnerProductSpace
set_option linter.unusedSectionVars false
namespace FliesApart
variable {E M : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [DecidableEq E] [DecidableEq M]
/-- G: what the acts at all places make of a state. At every place it keeps how many things there are and the sum of their ways -/
structure Act (way : M → E) (G : Finset (E × M) → Finset (E × M)) : Prop where
  number : ∀ s p, ((G s).filter (·.1 = p)).card = (s.filter (·.1 = p)).card
  whole : ∀ s p, ∑ x ∈ (G s).filter (·.1 = p), way x.2 = ∑ x ∈ s.filter (·.1 = p), way x.2
/-- each thing goes one link along its way -/
def go (way : M → E) (s : Finset (E × M)) : Finset (E × M) := s.image fun x => (x.1 + way x.2, x.2)
def beat (way : M → E) (G : Finset (E × M) → Finset (E × M)) (s : Finset (E × M)) := go way (G s)
omit [InnerProductSpace ℝ E] in
theorem go_sum {α : Type*} [AddCommMonoid α] (way : M → E) (s : Finset (E × M)) (f : E × M → α) : ∑ x ∈ go way s, f x = ∑ x ∈ s, f (x.1 + way x.2, x.2) := by
  refine sum_image fun x _ y _ h => ?_
  obtain ⟨h1, h2⟩ := Prod.mk.inj h
  rw [h2] at h1
  exact Prod.ext (add_right_cancel h1) h2
omit [NormedAddCommGroup E] [InnerProductSpace ℝ E] in
theorem by_place {α : Type*} [AddCommMonoid α] (a b : Finset (E × M)) (f : E × M → α) (h : ∀ p, ∑ x ∈ a.filter (·.1 = p), f x = ∑ x ∈ b.filter (·.1 = p), f x) : ∑ x ∈ a, f x = ∑ x ∈ b, f x := by
  rw [← sum_fiberwise_of_maps_to (s := a) (t := (a ∪ b).image Prod.fst) (g := Prod.fst) (fun x hx => mem_image_of_mem _ (mem_union_left _ hx)) f,
    ← sum_fiberwise_of_maps_to (s := b) (t := (a ∪ b).image Prod.fst) (g := Prod.fst) (fun x hx => mem_image_of_mem _ (mem_union_right _ hx)) f]
  exact sum_congr rfl fun p _ => h p
section
variable {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G)
include A
theorem of_place {α : Type*} [AddCommMonoid α] (h : E → α) (s : Finset (E × M)) : ∑ x ∈ G s, h x.1 = ∑ x ∈ s, h x.1 := by
  refine by_place _ _ _ fun p => ?_
  rw [sum_congr rfl fun x hx => by rw [(mem_filter.1 hx).2], sum_congr (s₁ := s.filter _) rfl fun x hx => by rw [(mem_filter.1 hx).2], sum_const, sum_const, A.number]
theorem of_way (s : Finset (E × M)) : ∑ x ∈ G s, way x.2 = ∑ x ∈ s, way x.2 := by_place _ _ _ (A.whole s)
theorem of_mix (s : Finset (E × M)) : ∑ x ∈ G s, ⟪x.1, way x.2⟫ = ∑ x ∈ s, ⟪x.1, way x.2⟫ := by
  refine by_place _ _ _ fun p => ?_
  rw [sum_congr rfl fun x hx => by rw [(mem_filter.1 hx).2], sum_congr (s₁ := s.filter _) rfl fun x hx => by rw [(mem_filter.1 hx).2], ← inner_sum, ← inner_sum, A.whole]
theorem card_act (s : Finset (E × M)) : (G s).card = s.card := by simpa using of_place A (fun _ => (1 : ℕ)) s
theorem card_beat (s : Finset (E × M)) : (beat way G s).card = s.card := by
  have := go_sum way (G s) (fun _ => (1 : ℕ)); simp at this; rw [beat, this, card_act A]
theorem place_beat (s : Finset (E × M)) : ∑ x ∈ beat way G s, x.1 = ∑ x ∈ s, x.1 + ∑ x ∈ s, way x.2 := by
  rw [beat, go_sum, sum_add_distrib, of_place A (fun p => p), of_way A]
theorem way_beat (s : Finset (E × M)) : ∑ x ∈ beat way G s, way x.2 = ∑ x ∈ s, way x.2 := by rw [beat, go_sum, of_way A]
theorem mix_any (s : Finset (E × M)) : ∑ x ∈ beat way G s, ⟪x.1, way x.2⟫ = ∑ x ∈ s, ⟪x.1, way x.2⟫ + ∑ x ∈ beat way G s, ‖way x.2‖ ^ 2 := by
  rw [beat, go_sum, go_sum]
  simp only [inner_add_left, real_inner_self_eq_norm_sq]
  rw [sum_add_distrib, of_mix A]
theorem square_any (s : Finset (E × M)) : ∑ x ∈ beat way G s, ‖x.1‖ ^ 2 = ∑ x ∈ s, ‖x.1‖ ^ 2 + 2 * ∑ x ∈ s, ⟪x.1, way x.2⟫ + ∑ x ∈ beat way G s, ‖way x.2‖ ^ 2 := by
  rw [beat, go_sum, go_sum]
  simp only [norm_add_sq_real]
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, of_mix A, of_place A (fun p => ‖p‖ ^ 2)]
variable (unit : ∀ m, ‖way m‖ = 1)
include unit
theorem mix_beat (s : Finset (E × M)) : ∑ x ∈ beat way G s, ⟪x.1, way x.2⟫ = ∑ x ∈ s, ⟪x.1, way x.2⟫ + s.card := by
  rw [beat, go_sum]
  simp only [inner_add_left, real_inner_self_eq_norm_sq, unit]
  rw [sum_add_distrib, of_mix A]; simp [card_act A]
theorem square_beat (s : Finset (E × M)) : ∑ x ∈ beat way G s, ‖x.1‖ ^ 2 = ∑ x ∈ s, ‖x.1‖ ^ 2 + 2 * ∑ x ∈ s, ⟪x.1, way x.2⟫ + s.card := by
  rw [beat, go_sum]
  simp only [norm_add_sq_real, unit]
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, of_mix A, of_place A (fun p => ‖p‖ ^ 2)]; simp [card_act A]
theorem after (s : Finset (E × M)) (t : ℕ) : ((beat way G)^[t] s).card = s.card ∧ ∑ x ∈ (beat way G)^[t] s, way x.2 = ∑ x ∈ s, way x.2 ∧ ∑ x ∈ (beat way G)^[t] s, x.1 = ∑ x ∈ s, x.1 + (t : ℝ) • ∑ x ∈ s, way x.2 ∧
    ∑ x ∈ (beat way G)^[t] s, ⟪x.1, way x.2⟫ = ∑ x ∈ s, ⟪x.1, way x.2⟫ + t * s.card ∧ ∑ x ∈ (beat way G)^[t] s, ‖x.1‖ ^ 2 = ∑ x ∈ s, ‖x.1‖ ^ 2 + 2 * t * ∑ x ∈ s, ⟪x.1, way x.2⟫ + t ^ 2 * s.card := by
  induction t with
  | zero => simp
  | succ t h =>
    obtain ⟨h1, h2, h3, h4, h5⟩ := h
    rw [Function.iterate_succ_apply', card_beat A, way_beat A, place_beat A, mix_beat A unit, square_beat A unit, h1, h2, h3, h4, h5]
    refine ⟨rfl, rfl, ?_, ?_, ?_⟩
    · push_cast; rw [add_smul, one_smul, add_assoc]
    · push_cast; ring
    · push_cast; ring
end
omit [DecidableEq E] in
/-- the spread: over all pairs, the squares of how far apart they are -/
theorem spread_eq {ι : Type*} (s : Finset ι) (f : ι → E) : ∑ x ∈ s, ∑ y ∈ s, ‖f x - f y‖ ^ 2 = 2 * (s.card * ∑ x ∈ s, ‖f x‖ ^ 2 - ‖∑ x ∈ s, f x‖ ^ 2) := by
  simp only [norm_sub_sq_real, sum_add_distrib, sum_sub_distrib, sum_const, ← mul_sum, ← inner_sum, ← sum_inner, real_inner_self_eq_norm_sq, nsmul_eq_mul]
  ring
/-- **The law of the spread.** After t beats it is a + b t + c t², whatever the acts are; c is the spread of the ways -/
theorem spread_after {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (unit : ∀ m, ‖way m‖ = 1) (s : Finset (E × M)) (t : ℕ) :
    ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, ‖x.1 - y.1‖ ^ 2 =
      ∑ x ∈ s, ∑ y ∈ s, ‖x.1 - y.1‖ ^ 2 + 4 * t * (s.card * ∑ x ∈ s, ⟪x.1, way x.2⟫ - ⟪∑ x ∈ s, x.1, ∑ x ∈ s, way x.2⟫) + t ^ 2 * ∑ x ∈ s, ∑ y ∈ s, ‖way x.2 - way y.2‖ ^ 2 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := after A unit s t
  rw [spread_eq _ (fun x : E × M => x.1), spread_eq _ (fun x : E × M => x.1), spread_eq _ (fun x : E × M => way x.2), h1, h3, h5, norm_add_sq_real, inner_smul_right, norm_smul]
  simp only [unit, Real.norm_eq_abs, mul_pow, sq_abs]
  simp; ring
/-- **Nothing holds together.** If two of the things go different ways, then for every distance R there is a beat at which two of them are farther apart -/
theorem flies_apart {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (unit : ∀ m, ‖way m‖ = 1) (s : Finset (E × M)) {x y : E × M} (hx : x ∈ s) (hy : y ∈ s) (other : way x.2 ≠ way y.2) (R : ℝ) :
    ∃ t : ℕ, ∃ u ∈ (beat way G)^[t] s, ∃ w ∈ (beat way G)^[t] s, R < ‖u.1 - w.1‖ := by
  have c0 : 0 < ∑ x ∈ s, ∑ y ∈ s, ‖way x.2 - way y.2‖ ^ 2 := by
    refine sum_pos' (fun _ _ => sum_nonneg fun _ _ => sq_nonneg _) ⟨x, hx, sum_pos' (fun _ _ => sq_nonneg _) ⟨y, hy, ?_⟩⟩
    have := norm_pos_iff.2 (sub_ne_zero.2 other); positivity
  by_contra no
  push_neg at no
  have law := spread_after A unit s
  set a := ∑ x ∈ s, ∑ y ∈ s, ‖x.1 - y.1‖ ^ 2
  set b := 4 * ((s.card : ℝ) * ∑ x ∈ s, ⟪x.1, way x.2⟫ - ⟪∑ x ∈ s, x.1, ∑ x ∈ s, way x.2⟫)
  set c := ∑ x ∈ s, ∑ y ∈ s, ‖way x.2 - way y.2‖ ^ 2
  have most (t : ℕ) : a + t * b + t ^ 2 * c ≤ s.card * (s.card * R ^ 2) := by
    have e : a + t * b + t ^ 2 * c = ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, ‖x.1 - y.1‖ ^ 2 := by rw [law t]; ring
    rw [e, ← (after A unit s t).1]
    calc _ ≤ ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, R ^ 2 := sum_le_sum fun u hu => sum_le_sum fun w hw => pow_le_pow_left₀ (norm_nonneg _) (no t u hu w hw) 2
      _ = _ := by simp [sum_const]
  obtain ⟨n, hn⟩ := exists_nat_gt ((|a| + |b| + s.card * (s.card * R ^ 2)) / c)
  have B0 : (0 : ℝ) ≤ s.card * (s.card * R ^ 2) := by positivity
  have n1 : (1 : ℝ) ≤ n := by
    have : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
    exact_mod_cast Nat.pos_of_ne_zero (by rintro rfl; simp at this)
  rw [div_lt_iff₀ c0] at hn
  have := most n
  have ha := neg_abs_le a; have hb := neg_abs_le b; have ha0 := abs_nonneg a; have hb0 := abs_nonneg b
  nlinarith [mul_le_mul_of_nonneg_left hn.le (by linarith : (0 : ℝ) ≤ n), mul_nonneg (by linarith : (0 : ℝ) ≤ n - 1) ha0, mul_nonneg (by linarith : (0 : ℝ) ≤ n - 1) B0, mul_nonneg (by linarith : (0:ℝ) ≤ n) (by linarith : (0:ℝ) ≤ |b| + b)]
/-- how fast the spread grows, by 4 for each beat -/
def growth (way : M → E) (s : Finset (E × M)) : ℝ := s.card * ∑ x ∈ s, ⟪x.1, way x.2⟫ - ⟪∑ x ∈ s, x.1, ∑ x ∈ s, way x.2⟫
/-- **For ways of any lengths.** In one beat the spread grows by 4 x growth and by the spread of the ways, and the growth itself grows by half the spread of the ways. So the growth never gets smaller -/
theorem one_beat {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (s : Finset (E × M)) :
    ∑ x ∈ beat way G s, ∑ y ∈ beat way G s, ‖x.1 - y.1‖ ^ 2 = ∑ x ∈ s, ∑ y ∈ s, ‖x.1 - y.1‖ ^ 2 + 4 * growth way s + ∑ x ∈ beat way G s, ∑ y ∈ beat way G s, ‖way x.2 - way y.2‖ ^ 2 ∧
    growth way (beat way G s) = growth way s + (∑ x ∈ beat way G s, ∑ y ∈ beat way G s, ‖way x.2 - way y.2‖ ^ 2) / 2 := by
  rw [spread_eq _ (fun x : E × M => x.1), spread_eq _ (fun x : E × M => x.1), spread_eq _ (fun x : E × M => way x.2)]
  unfold growth
  rw [mix_any A, square_any A, card_beat A, place_beat A, way_beat A, norm_add_sq_real, inner_add_left, real_inner_self_eq_norm_sq]
  constructor <;> ring
/-- **Standing still is no way out.** Ways of any lengths, finitely many: for every distance R there is a beat at which two of the things are farther apart, or at which all go one and the same way -/
theorem apart_or_one_way {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (few : (Set.range way).Finite) (s : Finset (E × M)) (R : ℝ) :
    ∃ t : ℕ, (∃ u ∈ (beat way G)^[t] s, ∃ w ∈ (beat way G)^[t] s, R < ‖u.1 - w.1‖) ∨ ∀ u ∈ (beat way G)^[t] s, ∀ w ∈ (beat way G)^[t] s, way u.2 = way w.2 := by
  by_contra no
  push_neg at no
  obtain ⟨d, d0, dl⟩ : ∃ d : ℝ, 0 < d ∧ ∀ a b : M, way a ≠ way b → d ≤ ‖way a - way b‖ ^ 2 := by
    have fin : {p : E × E | (p.1 ∈ Set.range way ∧ p.2 ∈ Set.range way) ∧ p.1 ≠ p.2}.Finite := (few.prod few).subset fun p hp => hp.1
    rcases Set.eq_empty_or_nonempty {p : E × E | (p.1 ∈ Set.range way ∧ p.2 ∈ Set.range way) ∧ p.1 ≠ p.2} with e | ne
    · refine ⟨1, one_pos, fun a b h => ?_⟩
      have : (way a, way b) ∈ {p : E × E | (p.1 ∈ Set.range way ∧ p.2 ∈ Set.range way) ∧ p.1 ≠ p.2} := ⟨⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩, h⟩
      rw [e] at this
      exact absurd this (Set.not_mem_empty _)
    · obtain ⟨p, hp, least⟩ := Set.exists_min_image _ (fun p : E × E => ‖p.1 - p.2‖ ^ 2) fin ne
      have pos := norm_pos_iff.2 (sub_ne_zero.2 hp.2)
      exact ⟨‖p.1 - p.2‖ ^ 2, by positivity, fun a b h => least (way a, way b) ⟨⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩, h⟩⟩
  have wide (t : ℕ) : d ≤ ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, ‖way x.2 - way y.2‖ ^ 2 := by
    obtain ⟨_, u, hu, w, hw, h⟩ := no t
    have h1 : ‖way u.2 - way w.2‖ ^ 2 ≤ ∑ y ∈ (beat way G)^[t] s, ‖way u.2 - way y.2‖ ^ 2 := single_le_sum (f := fun y : E × M => ‖way u.2 - way y.2‖ ^ 2) (fun _ _ => sq_nonneg _) hw
    have h2 : ∑ y ∈ (beat way G)^[t] s, ‖way u.2 - way y.2‖ ^ 2 ≤ ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, ‖way x.2 - way y.2‖ ^ 2 :=
      single_le_sum (f := fun x : E × M => ∑ y ∈ (beat way G)^[t] s, ‖way x.2 - way y.2‖ ^ 2) (fun _ _ => sum_nonneg fun _ _ => sq_nonneg _) hu
    exact (dl _ _ h).trans (h1.trans h2)
  have g (t : ℕ) : growth way s + t * (d / 2) ≤ growth way ((beat way G)^[t] s) := by
    induction t with
    | zero => simp
    | succ t h =>
      have w := wide (t + 1)
      rw [Function.iterate_succ_apply'] at w ⊢
      rw [(one_beat A _).2]; push_cast; linarith
  have q (t : ℕ) : 4 * t * growth way s + d * (t * (t - 1)) ≤ ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, ‖x.1 - y.1‖ ^ 2 := by
    induction t with
    | zero => simp; exact sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _
    | succ t h =>
      have w := wide (t + 1)
      have g := g t
      rw [Function.iterate_succ_apply'] at w ⊢
      rw [(one_beat A _).1]; push_cast; nlinarith
  have c (t : ℕ) : ((beat way G)^[t] s).card = s.card := by
    induction t with
    | zero => rfl
    | succ t h => rw [Function.iterate_succ_apply', card_beat A, h]
  have most (t : ℕ) : 4 * t * growth way s + d * (t * (t - 1)) ≤ s.card * (s.card * R ^ 2) := by
    refine (q t).trans ?_
    rw [← c t]
    calc _ ≤ ∑ x ∈ (beat way G)^[t] s, ∑ y ∈ (beat way G)^[t] s, R ^ 2 := sum_le_sum fun u hu => sum_le_sum fun w hw => pow_le_pow_left₀ (norm_nonneg _) ((no t).1 u hu w hw) 2
      _ = _ := by simp [sum_const]
  obtain ⟨n, hn⟩ := exists_nat_gt ((4 * |growth way s| + s.card * (s.card * R ^ 2)) / d + 1)
  have B0 : (0 : ℝ) ≤ s.card * (s.card * R ^ 2) := by positivity
  have g0 := abs_nonneg (growth way s)
  have p0 : 0 ≤ (4 * |growth way s| + s.card * (s.card * R ^ 2)) / d := by positivity
  have n1 : (1 : ℝ) ≤ n := by linarith
  have hn' : 4 * |growth way s| + s.card * (s.card * R ^ 2) < (n - 1) * d := by rw [← div_lt_iff₀ d0]; linarith
  have m := most n
  have neg := neg_abs_le (growth way s)
  nlinarith [mul_lt_mul_of_pos_left hn' (by linarith : (0 : ℝ) < n), mul_nonneg (by linarith : (0 : ℝ) ≤ n) (by linarith : (0 : ℝ) ≤ growth way s + |growth way s|), mul_nonneg (by linarith : (0 : ℝ) ≤ (n : ℝ) - 1) B0]
/-- things that all go one way are not changed by an act -/
theorem parallel_stays {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (one : Function.Injective way) (s : Finset (E × M)) (m : M) (all : ∀ x ∈ s, x.2 = m) : G s = s := by
  refine eq_of_subset_of_card_le (fun x hx => ?_) (card_act A s).ge
  have few : s.filter (·.1 = x.1) ⊆ {(x.1, m)} := fun y hy => by
    obtain ⟨h1, h2⟩ := mem_filter.1 hy
    exact mem_singleton.2 (Prod.ext h2 (all y h1))
  have is : x ∈ (G s).filter (·.1 = x.1) := mem_filter.2 ⟨hx, rfl⟩
  have c := A.number s x.1
  have c1 : (s.filter (·.1 = x.1)).card = 1 := le_antisymm ((card_le_card few).trans_eq (card_singleton _)) (c ▸ card_pos.2 ⟨x, is⟩)
  have e1 : s.filter (·.1 = x.1) = {(x.1, m)} := eq_of_subset_of_card_le few (by rw [c1, card_singleton])
  obtain ⟨z, hz⟩ := card_eq_one.1 (c.trans c1)
  have zx : x = z := mem_singleton.1 (hz ▸ is)
  have w := A.whole s x.1
  rw [hz, e1, sum_singleton, sum_singleton, ← zx] at w
  have : x = (x.1, m) := Prod.ext rfl (one w)
  have h : (x.1, m) ∈ s.filter (·.1 = x.1) := e1 ▸ mem_singleton_self _
  rw [this]; exact (mem_filter.1 h).1
/-- if two of finitely many things are farther apart than (how many) x r, they fall into two parts that are farther apart than r -/
theorem two_parts (s : Finset (E × M)) (r : ℝ) (r0 : 0 ≤ r) {x y : E × M} (hx : x ∈ s) (hy : y ∈ s) (far : s.card * r < ‖y.1 - x.1‖) :
    ∃ a b, a ∪ b = s ∧ a.card < s.card ∧ b.card < s.card ∧ ∀ u ∈ a, ∀ w ∈ b, r < ‖u.1 - w.1‖ := by
  classical
  let B : ℕ → Finset (E × M) := fun j => s.filter fun z => ‖z.1 - x.1‖ ≤ j * r
  have up (j : ℕ) : B j ⊆ B (j + 1) := fun z hz => by
    obtain ⟨h1, h2⟩ := mem_filter.1 hz
    refine mem_filter.2 ⟨h1, h2.trans ?_⟩
    push_cast; nlinarith
  have still : ∃ j < s.card, B j = B (j + 1) := by
    by_contra no
    push_neg at no
    have grow (j : ℕ) (hj : j ≤ s.card) : j + 1 ≤ (B j).card := by
      induction j with
      | zero => exact card_pos.2 ⟨x, mem_filter.2 ⟨hx, by simp⟩⟩
      | succ j h => exact (Nat.succ_le_succ (h (by omega))).trans (card_lt_card ((up j).ssubset_of_ne (no j (by omega))))
    have := (grow s.card le_rfl).trans (card_le_card (filter_subset _ _))
    omega
  obtain ⟨j, hj, e⟩ := still
  have xB : x ∈ B j := mem_filter.2 ⟨hx, by simp; positivity⟩
  have yB : y ∉ B j := fun h => by
    have h2 := (mem_filter.1 h).2
    have : (j : ℝ) * r ≤ s.card * r := mul_le_mul_of_nonneg_right (by exact_mod_cast hj.le) r0
    linarith
  refine ⟨B j, s \ B j, union_sdiff_of_subset (filter_subset _ _), card_lt_card ⟨filter_subset _ _, fun h => yB (h hy)⟩, card_lt_card ⟨sdiff_subset, fun h => (mem_sdiff.1 (h hx)).2 xB⟩, fun u hu w hw => ?_⟩
  by_contra near
  push_neg at near
  obtain ⟨w1, w2⟩ := mem_sdiff.1 hw
  refine w2 (e ▸ mem_filter.2 ⟨w1, ?_⟩)
  have h2 := (mem_filter.1 hu).2
  have : ‖w.1 - x.1‖ ≤ ‖u.1 - w.1‖ + ‖u.1 - x.1‖ := by
    rw [norm_sub_rev u.1 w.1]; exact norm_sub_le_norm_sub_add_norm_sub _ _ _
  push_cast; linarith
/-- **What lasts goes along one of the ways.** V: any amount that is read off within a distance r: for two parts farther apart than r it is the sum. It is a wave: a state moved on by a way m has χ m times the amount. It lasts: each beat takes it l times. Then l is χ m for one of the ways m, or the amount is nothing for every state -/
theorem lasting_goes_a_way {way : M → E} {G : Finset (E × M) → Finset (E × M)} (A : Act way G) (few : (Set.range way).Finite) (one : Function.Injective way) (V : Finset (E × M) → ℂ) (r : ℝ) (r0 : 0 ≤ r)
    (parts : ∀ a b : Finset (E × M), (∀ u ∈ a, ∀ w ∈ b, r < ‖u.1 - w.1‖) → V (a ∪ b) = V a + V b) (χ : M → ℂ) (wave : ∀ m s, V (s.image fun x => (x.1 + way m, x.2)) = χ m * V s) (l : ℂ) (l0 : l ≠ 0) (lasts : ∀ s, V (beat way G s) = l * V s) :
    (∃ m, l = χ m) ∨ ∀ s, V s = 0 := by
  by_cases h : ∃ m, l = χ m
  · exact Or.inl h
  push_neg at h
  refine Or.inr fun s => ?_
  induction' n : s.card using Nat.strong_induction_on with n ih generalizing s
  have flat (b : Finset (E × M)) (p : ∀ u ∈ b, ∀ w ∈ b, u.2 = w.2) : V b = 0 := by
    rcases b.eq_empty_or_nonempty with e | ⟨x, hx⟩
    · have := parts ∅ ∅ (by simp)
      rw [e]; simpa using this
    · have all : ∀ y ∈ b, y.2 = x.2 := fun y hy => p y hy x hx
      have e : beat way G b = b.image fun y => (y.1 + way x.2, y.2) := by
        rw [beat, parallel_stays A one b x.2 all, go]
        exact image_congr fun y hy => by simp only [all y hy]
      have k := lasts b
      rw [e, wave] at k
      have : (l - χ x.2) * V b = 0 := by rw [sub_mul, k, sub_self]
      exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (h x.2))
  have run (t : ℕ) : V ((beat way G)^[t] s) = l ^ t * V s := by
    induction t with
    | zero => simp
    | succ t k => rw [Function.iterate_succ_apply', lasts, k]; ring
  have c (t : ℕ) : ((beat way G)^[t] s).card = s.card := by
    induction t with
    | zero => rfl
    | succ t h => rw [Function.iterate_succ_apply', card_beat A, h]
  obtain ⟨t, ⟨u, hu, w, hw, far⟩ | same⟩ := apart_or_one_way A few s (s.card * r)
  · obtain ⟨a, b, ab, ha, hb, d⟩ := two_parts _ r r0 hw hu (by rw [c]; exact far)
    have run := run t
    rw [c] at ha hb
    rw [← ab, parts a b d, ih a.card (by omega) a rfl, ih b.card (by omega) b rfl, add_zero] at run
    exact (mul_eq_zero.1 run.symm).resolve_left (pow_ne_zero _ l0)
  · have run := run t
    rw [flat _ fun u hu w hw => one (same u hu w hw)] at run
    exact (mul_eq_zero.1 run.symm).resolve_left (pow_ne_zero _ l0)
/-- in a plane, a way gives one and the same speed c, not nothing, in two directions at most; so N ways give it in 2 N directions at most -/
theorem few_directions (U W : Finset (ℝ × ℝ)) (c : ℝ) (c0 : c ≠ 0) (unit : ∀ u ∈ U, u.1 ^ 2 + u.2 ^ 2 = 1) (speed : ∀ u ∈ U, ∃ w ∈ W, u.1 * w.1 + u.2 * w.2 = c) : U.card ≤ 2 * W.card := by
  classical
  choose! f fW fc using speed
  refine card_le_mul_card_image_of_maps_to fW 2 fun w _ => ?_
  by_contra more
  push_neg at more
  obtain ⟨a, b, d, ha, hb, hd, ab, ad, bd⟩ := two_lt_card_iff.1 more
  have key (x y : ℝ × ℝ) (hx : x ∈ U.filter (f · = w)) (hy : y ∈ U.filter (f · = w)) (ne : x ≠ y) : x.1 * w.2 - x.2 * w.1 = -(y.1 * w.2 - y.2 * w.1) := by
    obtain ⟨x1, x2⟩ := mem_filter.1 hx; obtain ⟨y1, y2⟩ := mem_filter.1 hy
    have cx := fc x x1; have cy := fc y y1; have ux := unit x x1; have uy := unit y y1
    rw [x2] at cx; rw [y2] at cy
    have sx : (x.1 * w.2 - x.2 * w.1) ^ 2 = w.1 ^ 2 + w.2 ^ 2 - c ^ 2 := by rw [← cx]; linear_combination (w.1 ^ 2 + w.2 ^ 2) * ux
    have sy : (y.1 * w.2 - y.2 * w.1) ^ 2 = w.1 ^ 2 + w.2 ^ 2 - c ^ 2 := by rw [← cy]; linear_combination (w.1 ^ 2 + w.2 ^ 2) * uy
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 (sx.trans sy.symm) with e | e
    · exfalso
      have w0 : w.1 ^ 2 + w.2 ^ 2 ≠ 0 := fun z => c0 (by have h1 : w.1 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
                                                         have h2 : w.2 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
                                                         rw [← cx, h1, h2]; ring)
      refine ne (Prod.ext (mul_left_cancel₀ w0 ?_) (mul_left_cancel₀ w0 ?_))
      · linear_combination w.1 * cx - w.1 * cy + w.2 * e
      · linear_combination w.2 * cx - w.2 * cy - w.1 * e
    · exact e
  have h1 := key a b ha hb ab; have h2 := key a d ha hd ad; have h3 := key b d hb hd bd
  have z : a.1 * w.2 - a.2 * w.1 = 0 := by linarith
  have z' : b.1 * w.2 - b.2 * w.1 = 0 := by linarith
  obtain ⟨a1, a2⟩ := mem_filter.1 ha; obtain ⟨b1, b2⟩ := mem_filter.1 hb
  have ca := fc a a1; have cb := fc b b1; rw [a2] at ca; rw [b2] at cb
  have w0 : w.1 ^ 2 + w.2 ^ 2 ≠ 0 := fun q => c0 (by have h1 : w.1 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
                                                     have h2 : w.2 = 0 := by nlinarith [sq_nonneg w.1, sq_nonneg w.2]
                                                     rw [← ca, h1, h2]; ring)
  refine ab (Prod.ext (mul_left_cancel₀ w0 ?_) (mul_left_cancel₀ w0 ?_))
  · linear_combination w.1 * ca - w.1 * cb + w.2 * z - w.2 * z'
  · linear_combination w.2 * ca - w.2 * cb - w.1 * z + w.1 * z'
end FliesApart
#print axioms FliesApart.spread_after
#print axioms FliesApart.flies_apart
#print axioms FliesApart.one_beat
#print axioms FliesApart.apart_or_one_way
#print axioms FliesApart.parallel_stays
#print axioms FliesApart.two_parts
#print axioms FliesApart.lasting_goes_a_way
#print axioms FliesApart.few_directions
