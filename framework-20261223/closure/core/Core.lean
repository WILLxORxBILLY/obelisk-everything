import Speed
/-! # Which of the three demands does the core force? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 80.
`Speed` is checks/EllisSpeed.lean (run 15). V = the meanings, B = the comparison. -/
open Finset Speed
namespace Core
section adds
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- F18: x turned by a -/
def turn (a x : V) : V := x + B a x • a
/-- turned by all actors of a list, one after the other -/
def turns (l : List V) (x : V) : V := l.foldl (fun x a => turn B a x) x
/-- **1. News adds to news, in the core.** Whatever acts on it, in any number of turns: two pieces of news together come out as the sum of what comes out of each. -/
theorem news_adds (l : List V) : ∀ x y, turns B l (x + y) = turns B l x + turns B l y := by
  induction l with
  | nil => intro x y; rfl
  | cons a l ih =>
    intro x y
    have h : turn B a (x + y) = turn B a x + turn B a y := by simp only [turn, map_add, add_smul]; abel
    show turns B l (turn B a (x + y)) = turns B l (turn B a x) + turns B l (turn B a y)
    rw [h, ih]
/-- **2. Nothing comes from nothing,** and what is silent to all actors is left as it is. -/
theorem nothing_from_nothing (l : List V) : turns B l 0 = 0 := by
  have h := news_adds B l 0 0; rw [add_zero] at h
  have k := congrArg (· - turns B l 0) h; simpa using k.symm
theorem silent_is_left (l : List V) (x : V) (h : ∀ a ∈ l, B a x = 0) : turns B l x = x := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    show turns B l (turn B a x) = x
    rw [show turn B a x = x by simp [turn, h a (List.mem_cons_self _ _)]]
    exact ih fun b hb => h b (List.mem_cons_of_mem _ hb)
end adds
section count
variable {ι : Type*} [DecidableEq ι]
/-- **3. But counted, news adds just when the two pieces do not meet.** s, t = the start things in each piece; together they are those that are in one and not in both. -/
theorem counted (s t : Finset ι) : (symmDiff s t).card + 2 * (s ∩ t).card = s.card + t.card := by
  have a : (symmDiff s t).card = (s \ t).card + (t \ s).card := card_union_of_disjoint disjoint_sdiff_sdiff
  have b := card_sdiff_add_card_inter s t; have c := card_sdiff_add_card_inter t s; rw [inter_comm t s] at c; omega
theorem counts_add_iff (s t : Finset ι) : (symmDiff s t).card = s.card + t.card ↔ Disjoint s t := by
  have h := counted s t; rw [disjoint_iff_inter_eq_empty, ← card_eq_zero]; omega
end count
section stretch
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
omit [Module (ZMod 2) V] in
theorem triples (y : ℤ → V) (a : ℤ) (N : ℕ) : ∑ j ∈ range N, (y (3*(a+j) - 1) + y (3*(a+j)) + y (3*(a+j) + 1)) = ∑ j ∈ range (3*N), y (3*a - 1 + j) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, ih, show 3*(N+1) = 3*N + 1 + 1 + 1 by ring, sum_range_succ, sum_range_succ, sum_range_succ, add_assoc, add_assoc, add_assoc]
    congr 1
    push_cast
    rw [show 3*(a+(N:ℤ)) - 1 = 3*a - 1 + 3*N by ring, show 3*(a+(N:ℤ)) = 3*a - 1 + (3*N + 1) by ring, show 3*a - 1 + (3*(N:ℤ) + 1) + 1 = 3*a - 1 + (3*N + 2) by ring]
/-- the first of the new places that an old place p stands for after n cuts -/
def first (p : ℤ) : ℕ → ℤ | 0 => p | n+1 => 3 * first p n - 1
omit [Module (ZMod 2) V] in
/-- **4. What is kept is a whole stretch of what is new.** x n i = what stands at place i after n cuts. A cut is a turn by the two own new things (run 78), so x n i = the three new ones at 3i - 1, 3i, 3i + 1 together. Then what stood at p first is, after n cuts, the sum of 3^n new things in a row. -/
theorem kept_is_a_stretch (x : ℕ → ℤ → V) (cut : ∀ n i, x n i = x (n+1) (3*i - 1) + x (n+1) (3*i) + x (n+1) (3*i + 1)) (p : ℤ) (n : ℕ) : x 0 p = ∑ j ∈ range (3^n), x n (first p n + j) := by
  induction n with
  | zero => simp [first]
  | succ n ih =>
    rw [ih, sum_congr rfl fun (j : ℕ) _ => cut n (first p n + j), triples (x (n+1)) (first p n) (3^n)]
    rw [show 3 * 3^n = 3^(n+1) by ring]; rfl
/-- **5. So two acts cross it, after any number of cuts.** In a row where each is other just to the next ones: the kept thing is other to the new thing before its stretch and to the one after it. Two acts make one thing from these two, and they lie 3^n + 1 new links apart. -/
theorem two_acts_cross (x : ℕ → ℤ → V) (cut : ∀ n i, x n i = x (n+1) (3*i - 1) + x (n+1) (3*i) + x (n+1) (3*i + 1)) (row : ∀ n i j, B (x n i) (x n j) = if j = i + 1 ∨ i = j + 1 then 1 else 0) (p : ℤ) (n : ℕ) :
    ∃ w : D (Fin 3), Made B ![x n (first p n - 1), x 0 p, x n (first p n + 3^n)] w ∧ (acts w).card = 2 ∧ From 0 w ∧ From 2 w := by
  have pos : 0 < 3^n := by positivity
  have L : B (x n (first p n - 1)) (x 0 p) = 1 := by
    rw [kept_is_a_stretch x cut p n, map_sum, sum_congr rfl fun (j : ℕ) _ => row n (first p n - 1) (first p n + j), sum_eq_single 0]
    · rw [if_pos (Or.inl (by push_cast; ring))]
    · intro j _ hj; rw [if_neg]; omega
    · intro h; exact absurd (mem_range.2 pos) h
  have R : B (x 0 p) (x n (first p n + 3^n)) = 1 := by
    rw [kept_is_a_stretch x cut p n, map_sum, LinearMap.sum_apply, sum_congr rfl fun (j : ℕ) _ => row n (first p n + j) (first p n + 3^n), sum_eq_single (3^n - 1)]
    · rw [if_pos (Or.inl (by push_cast [Nat.cast_sub pos]; ring))]
    · intro j hj hne; have := mem_range.1 hj; rw [if_neg]; intro h
      have c : ((3^n : ℕ) : ℤ) = (3:ℤ)^n := by push_cast; rfl
      rw [← c] at h; omega
    · intro h; exact absurd (mem_range.2 (by omega)) h
  have Z : B (x n (first p n - 1)) (x n (first p n + 3^n)) = 0 := by
    rw [row, if_neg]; have c : ((3^n : ℕ) : ℤ) = (3:ℤ)^n := by push_cast; rfl
    rw [← c]; omega
  refine ⟨.fire (.fire (.item 0) (.item 1)) (.item 2), ⟨⟨trivial, trivial, L⟩, trivial, ?_⟩, ?_, Or.inl (Or.inl rfl), Or.inr rfl⟩
  · show B (x n (first p n - 1) + x 0 p) (x n (first p n + 3^n)) = 1
    rw [map_add, LinearMap.add_apply, Z, R, zero_add]
  · decide
end stretch
section price
variable {ι : Type*} [DecidableEq ι] (o : ι → ι → Prop) [DecidableRel o]
/-- "only those two", for a price: what two readings cost together goes only by whether they are the same one, other, or silent -/
def weight (α β γ : ℝ) (i j : ι) : ℝ := if i = j then α else if o i j then β else γ
/-- **6. Such a price can not know a distance.** If the weight of two different readings that are silent to each other went by how far apart they are, it would be the same for all distances that occur. So the least energy (1 / distance) and the fewest acts are not such prices. -/
theorem no_distance (α β γ : ℝ) (w : ι → ι → ℝ) (two : ∀ i j, w i j = weight o α β γ i j) (d : ι → ι → ℕ) (f : ℕ → ℝ) (by_d : ∀ i j, i ≠ j → ¬ o i j → w i j = f (d i j))
    (i j k l : ι) (ij : i ≠ j) (kl : k ≠ l) (oij : ¬ o i j) (okl : ¬ o k l) : f (d i j) = f (d k l) := by
  rw [← by_d i j ij oij, ← by_d k l kl okl, two, two]; simp [weight, ij, kl, oij, okl]
/-- **7. And what is far counts only by its total.** Let no reading in H be other to one in T, and no one be in both. Then what the two parts cost together is c times (the sum of all in H) times (the sum of all in T). If the far part adds up to nothing, it does not count here at all. -/
theorem far_by_total (α β γ : ℝ) (g : ι → ℝ) (H T : Finset ι) (apart : Disjoint H T) (silent : ∀ i ∈ H, ∀ j ∈ T, ¬ o i j) :
    ∑ i ∈ H, ∑ j ∈ T, weight o α β γ i j * g i * g j = γ * (∑ i ∈ H, g i) * ∑ j ∈ T, g j := by
  rw [mul_assoc, sum_mul_sum, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have ne : i ≠ j := fun e => disjoint_left.1 apart hi (e ▸ hj)
  simp only [weight, if_neg ne, if_neg (silent i hi j hj)]; ring
/-- **8. The number that stays open does no harm.** If each reading is other to at most z others, then the price without the silent pairs lies between (a - z |b|) and (a + z |b|) times the sum of squares. -/
theorem like_squares (α β : ℝ) (g : ι → ℝ) (U : Finset ι) (z : ℕ) (few : ∀ i ∈ U, (U.filter fun j => i ≠ j ∧ o i j).card ≤ z) (sym : ∀ i j, o i j → o j i) :
    |∑ i ∈ U, ∑ j ∈ U, weight o α β 0 i j * g i * g j - α * ∑ i ∈ U, g i ^ 2| ≤ z * |β| * ∑ i ∈ U, g i ^ 2 := by
  have split : ∀ i ∈ U, ∑ j ∈ U, weight o α β 0 i j * g i * g j = α * g i ^ 2 + ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), β * g i * g j := by
    intro i hi
    rw [← sum_erase_add _ _ hi, add_comm]
    congr 1
    · simp [weight]; ring
    · rw [sum_filter, ← sum_erase_add _ _ hi]
      simp only [ne_eq, not_true_eq_false, false_and, if_false, add_zero]
      refine sum_congr rfl fun j hj => ?_
      have ne : i ≠ j := fun e => (mem_erase.1 hj).1 e.symm
      by_cases h : o i j <;> simp [weight, ne, h]
  rw [sum_congr rfl split, sum_add_distrib, ← mul_sum, add_sub_cancel_left]
  have each : ∀ i j, |β * g i * g j| ≤ |β| * (g i ^ 2 + g j ^ 2) / 2 := by
    intro i j; rw [mul_assoc, abs_mul, mul_div_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
    rw [abs_mul]; nlinarith [sq_nonneg (|g i| - |g j|), sq_abs (g i), sq_abs (g j)]
  calc |∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), β * g i * g j|
      ≤ ∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), |β| * (g i ^ 2 + g j ^ 2) / 2 :=
        (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun j _ => each i j))
    _ = ∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), |β| * g i ^ 2 / 2 + ∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), |β| * g j ^ 2 / 2 := by
        rw [← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_; rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => by ring
    _ = ∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), |β| * g i ^ 2 / 2 + ∑ i ∈ U, ∑ j ∈ U.filter (fun j => i ≠ j ∧ o i j), |β| * g i ^ 2 / 2 := by
        congr 1
        simp only [sum_filter]
        rw [sum_comm]
        refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
        by_cases h : j ≠ i ∧ o j i
        · rw [if_pos h, if_pos ⟨h.1.symm, sym _ _ h.2⟩]
        · rw [if_neg h, if_neg fun k => h ⟨k.1.symm, sym _ _ k.2⟩]
    _ = ∑ i ∈ U, ((U.filter fun j => i ≠ j ∧ o i j).card : ℝ) * (|β| * g i ^ 2) := by
        rw [← sum_add_distrib]; refine sum_congr rfl fun i _ => ?_; rw [sum_const, nsmul_eq_mul]; ring
    _ ≤ ∑ i ∈ U, (z : ℝ) * (|β| * g i ^ 2) := sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (by exact_mod_cast few i hi) (by positivity)
    _ = z * |β| * ∑ i ∈ U, g i ^ 2 := by rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
end price
section open_
/-- **9. "As little as the law allows" is not forced.** Four new numbers, in two pairs of like ones. The law: together they make up what is told. Here are two rules. In both news adds, nothing comes from nothing, like ones are treated alike, and no number that is there can be left out. They differ, and neither is the one with the least squares (a quarter each). -/
theorem two_rules : ∃ R S : ℚ →ₗ[ℚ] (Fin 4 → ℚ), R ≠ S ∧ (∀ T ∈ ({R, S} : Set (ℚ →ₗ[ℚ] (Fin 4 → ℚ))), (∀ t, ∑ i, T t i = t) ∧ (∀ t, T t 0 = T t 1 ∧ T t 2 = T t 3) ∧ ∀ i, T 1 i ≠ 0 → ∑ j, (if j = i then 0 else T 1 j) ≠ 1) ∧ ∀ T ∈ ({R, S} : Set (ℚ →ₗ[ℚ] (Fin 4 → ℚ))), ∑ i, (T 1 i)^2 > ∑ _i : Fin 4, ((1:ℚ)/4)^2 := by
  let R : ℚ →ₗ[ℚ] (Fin 4 → ℚ) := LinearMap.pi ![(1/2 : ℚ) • LinearMap.id, (1/2 : ℚ) • LinearMap.id, 0, 0]
  let S : ℚ →ₗ[ℚ] (Fin 4 → ℚ) := LinearMap.pi ![0, 0, (1/2 : ℚ) • LinearMap.id, (1/2 : ℚ) • LinearMap.id]
  refine ⟨R, S, ?_, ?_, ?_⟩
  · intro h; have := congrFun (LinearMap.congr_fun h 1) 0; simp [R, S] at this
  · intro T hT; rcases hT with rfl | rfl
    · refine ⟨fun t => by simp [R, Fin.sum_univ_four]; ring, fun t => by simp [R], fun i => by fin_cases i <;> simp [R, Fin.sum_univ_four]⟩
    · refine ⟨fun t => by simp [S, Fin.sum_univ_four]; ring, fun t => by simp [S], fun i => by fin_cases i <;> simp [S, Fin.sum_univ_four]⟩
  · intro T hT; rcases hT with rfl | rfl <;> simp [R, S, Fin.sum_univ_four] <;> norm_num
/-- **10. What was flat stays flat under the least squares.** Y = the ways to settle the new lengths, gap y = the gaps of each. If one of the allowed ways has no gap at all, then a way with the least sum of squared gaps has none either. (Asked for by the framework session; run 79 had it by hand.) -/
theorem flat_stays_flat {Y ι : Type*} (gap : Y → ι → ℝ) (U : Finset ι) (allowed : Set Y) (flat : Y) (hf : flat ∈ allowed) (none : ∀ i ∈ U, gap flat i = 0) (y : Y) (least : ∀ z ∈ allowed, ∑ i ∈ U, gap y i ^ 2 ≤ ∑ i ∈ U, gap z i ^ 2) : ∀ i ∈ U, gap y i = 0 := by
  have h := least flat hf
  have f0 : ∑ i ∈ U, gap flat i ^ 2 = 0 := sum_eq_zero fun i hi => by rw [none i hi]; norm_num
  rw [f0] at h
  have s0 : ∑ i ∈ U, gap y i ^ 2 = 0 := le_antisymm h (sum_nonneg fun i _ => sq_nonneg (gap y i))
  intro i hi
  have z := (sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (gap y i)).1 s0 i hi
  exact pow_eq_zero_iff two_ne_zero |>.1 z
end open_
end Core
#print axioms Core.news_adds
#print axioms Core.nothing_from_nothing
#print axioms Core.silent_is_left
#print axioms Core.counts_add_iff
#print axioms Core.kept_is_a_stretch
#print axioms Core.two_acts_cross
#print axioms Core.no_distance
#print axioms Core.far_by_total
#print axioms Core.like_squares
#print axioms Core.two_rules
#print axioms Core.flat_stays_flat
