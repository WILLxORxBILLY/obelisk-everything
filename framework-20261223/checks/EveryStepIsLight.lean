import Mathlib.Tactic
import Mathlib.Data.Real.Sqrt
/-! # Every step of making goes at the greatest speed. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 202)
A row, straight things, as in step 186: a thing goes from end to end; two makers lie end to end, and either may come first. `Line u v n`: v is made from u in n steps. For each step write (i, j): i links more to the
left, j more to the right.
1. `one_side`: at each step one of the two is 0. 2. `any_zigzag`: and every list of such steps is that of some line.
A clock that a line carries shows something at each step, r (i, j), and adds it up.
3. `square`, `no_adding_clock`: whatever r is, the most that such a clock shows on any line between a part and a whole is never the time of step 186, 2 root (i j), for all pairs. (The framework session gave the
square rule for lines of two steps; here it is for the best line.) 4. `two_counts`: if r is the same on a step k times as wide, the clock counts steps, left ones and right ones with a weight each.
5. `by_the_ends`: if the clock is the same on every line between the same two, it goes by the width. 6. `nothing`: the time of step 186 is nothing at each step.
A clock that reads each step with the next: 7. `one_way`: the one that shows 2 root (a x b) where b to the right follows a to the left, and nothing else, has just the time of step 186 for the most it shows.
8. `both_ways_never`: none that is alike for left and right has it, whatever it shows for each step, each step with the next, the first and the last. (Framework session's proof.)
9. `forced_form`: what makes the clock of 7 the only one of its kind. 10. `mirror_run`, `mirror_read`: nothing that is read off turns tells a run from its mirror image. -/
namespace EveryStepIsLight
inductive T | item (a b : ℤ) | made (u v : T)
open T
inductive Line (u : T) : T → ℕ → Prop
  | here : Line u u 0
  | left {w n} (v : T) : Line u w n → Line u (made w v) (n + 1)
  | right {w n} (v : T) : Line u w n → Line u (made v w) (n + 1)
/-- straight things -/
inductive Row : T → ℤ → ℤ → Prop
  | item (x : ℤ) : Row (item x (x + 1)) x (x + 1)
  | made {u v p r q} : Row u p r → Row v r q → Row (made u v) p q
  | made' {u v p r q} : Row u p r → Row v r q → Row (made v u) p q
theorem lt {u p q} (h : Row u p q) : p < q := by induction h <;> omega
/-- steps with one side only -/
def OneSide (l : List (ℕ × ℕ)) : Prop := ∀ s ∈ l, (s.1 = 0 ∧ 1 ≤ s.2) ∨ (s.2 = 0 ∧ 1 ≤ s.1)
def lefts (l : List (ℕ × ℕ)) : ℕ := (l.map Prod.fst).sum
def rights (l : List (ℕ × ℕ)) : ℕ := (l.map Prod.snd).sum
/-- **1.** -/
theorem one_side {u v : T} {n : ℕ} (l : Line u v n) : ∀ {c d}, Row v c d → ∃ a b, ∃ s : List (ℕ × ℕ), Row u a b ∧ s.length = n ∧ OneSide s ∧ a - c = lefts s ∧ d - b = rights s := by
  -- one more step on a list
  have more : ∀ {n : ℕ} {a b c d : ℤ} (i j : ℕ), ((i = 0 ∧ 1 ≤ j) ∨ (j = 0 ∧ 1 ≤ i)) → (∃ s : List (ℕ × ℕ), s.length = n ∧ OneSide s ∧ a - c = lefts s ∧ d - b = rights s) →
      ∃ s : List (ℕ × ℕ), s.length = n + 1 ∧ OneSide s ∧ a - (c - i) = lefts s ∧ (d + j) - b = rights s := by
    rintro n a b c d i j h ⟨s, e, o, f, g⟩
    refine ⟨(i, j) :: s, by simp [e], ?_, ?_, ?_⟩
    · intro t ht; rcases List.mem_cons.1 ht with rfl | ht
      · exact h
      · exact o t ht
    · have : (lefts ((i, j) :: s) : ℤ) = i + lefts s := by simp [lefts]
      rw [this]; linarith
    · have : (rights ((i, j) :: s) : ℤ) = j + rights s := by simp [rights]
      rw [this]; linarith
  induction l with
  | here => exact fun {c d} h => ⟨c, d, [], h, rfl, fun _ h => by simp at h, by simp [lefts], by simp [rights]⟩
  | left x _ ih =>
    intro c d h
    cases h with
    | @made _ _ _ r _ h k =>
      obtain ⟨a, b, s, w, t⟩ := ih h; have := lt k
      obtain ⟨s', t'⟩ := more 0 (d - r).toNat (Or.inl ⟨rfl, by omega⟩) ⟨s, t⟩
      rw [show r + ((d - r).toNat : ℤ) = d by omega, show c - ((0 : ℕ) : ℤ) = c by simp] at t'; exact ⟨a, b, s', w, t'⟩
    | @made' _ _ _ r _ h k =>
      obtain ⟨a, b, s, w, t⟩ := ih k; have := lt h
      obtain ⟨s', t'⟩ := more (r - c).toNat 0 (Or.inr ⟨rfl, by omega⟩) ⟨s, t⟩
      rw [show r - ((r - c).toNat : ℤ) = c by omega, show d + ((0 : ℕ) : ℤ) = d by simp] at t'; exact ⟨a, b, s', w, t'⟩
  | right x _ ih =>
    intro c d h
    cases h with
    | @made _ _ _ r _ h k =>
      obtain ⟨a, b, s, w, t⟩ := ih k; have := lt h
      obtain ⟨s', t'⟩ := more (r - c).toNat 0 (Or.inr ⟨rfl, by omega⟩) ⟨s, t⟩
      rw [show r - ((r - c).toNat : ℤ) = c by omega, show d + ((0 : ℕ) : ℤ) = d by simp] at t'; exact ⟨a, b, s', w, t'⟩
    | @made' _ _ _ r _ h k =>
      obtain ⟨a, b, s, w, t⟩ := ih h; have := lt k
      obtain ⟨s', t'⟩ := more 0 (d - r).toNat (Or.inl ⟨rfl, by omega⟩) ⟨s, t⟩
      rw [show r + ((d - r).toNat : ℤ) = d by omega, show c - ((0 : ℕ) : ℤ) = c by simp] at t'; exact ⟨a, b, s', w, t'⟩
/-- a straight thing of any width, anywhere -/
theorem wide (x : ℤ) : ∀ k : ℕ, ∃ u, Row u x (x + (k + 1 : ℕ))
  | 0 => ⟨item x (x + 1), by simpa using Row.item x⟩
  | k + 1 => by
    obtain ⟨u, h⟩ := wide x k
    exact ⟨_, by have := h.made (Row.item (x + (k + 1 : ℕ))); rwa [show x + ((k + 1 : ℕ) : ℤ) + 1 = x + ((k + 1 + 1 : ℕ) : ℤ) by push_cast; ring] at this⟩
/-- **2.** -/
theorem any_zigzag {u : T} {a b : ℤ} (hu : Row u a b) : ∀ s : List (ℕ × ℕ), OneSide s → ∃ v, Row v (a - lefts s) (b + rights s) ∧ Line u v s.length
  | [], _ => ⟨u, by simpa [lefts, rights] using hu, Line.here⟩
  | (i, j) :: s, h => by
    obtain ⟨v, r, l⟩ := any_zigzag hu s fun t ht => h t (List.mem_cons_of_mem _ ht)
    have e1 : (lefts ((i, j) :: s) : ℤ) = i + lefts s := by simp [lefts]
    have e2 : (rights ((i, j) :: s) : ℤ) = j + rights s := by simp [rights]
    rw [e1, e2]
    rcases h (i, j) (List.mem_cons_self _ _) with ⟨h0, h1⟩ | ⟨h0, h1⟩
    · obtain ⟨x, hx⟩ := wide (b + rights s) (j - 1)
      have h0 : i = 0 := h0
      have h1 : 1 ≤ j := h1
      refine ⟨made v x, ?_, l.left x⟩
      have := r.made hx
      rwa [show b + (rights s : ℤ) + ((j - 1 + 1 : ℕ) : ℤ) = b + (j + rights s) by rw [show j - 1 + 1 = j by omega]; ring, show a - (lefts s : ℤ) = a - (i + lefts s) by rw [h0]; push_cast; ring] at this
    · obtain ⟨x, hx⟩ := wide (a - lefts s - i) (i - 1)
      have h0 : j = 0 := h0
      have h1 : 1 ≤ i := h1
      rw [show a - (lefts s : ℤ) - i + ((i - 1 + 1 : ℕ) : ℤ) = a - lefts s by rw [show i - 1 + 1 = i by omega]; ring] at hx
      refine ⟨made x v, ?_, l.right x⟩
      have := hx.made r
      rwa [show b + (rights s : ℤ) = b + (j + rights s) by rw [h0]; push_cast; ring, show a - (lefts s : ℤ) - i = a - (i + lefts s) by ring] at this
/-! ## What a clock can show -/
/-- the clock of a line: what it shows at each step, added up -/
def clock (r : ℕ × ℕ → ℝ) (s : List (ℕ × ℕ)) : ℝ := (s.map r).sum
theorem alike (r : ℕ × ℕ → ℝ) (c : ℝ) : ∀ s : List (ℕ × ℕ), (∀ t ∈ s, r t = c) → clock r s = s.length * c
  | [], _ => by simp [clock]
  | t :: s, h => by
    have := alike r c s fun x hx => h x (List.mem_cons_of_mem _ hx)
    unfold clock at this ⊢; rw [List.map_cons, List.sum_cons, h t (List.mem_cons_self _ _), this, List.length_cons]; push_cast; ring
theorem clock_add (r : ℕ × ℕ → ℝ) (s t : List (ℕ × ℕ)) : clock r (s ++ t) = clock r s + clock r t := by unfold clock; rw [List.map_append, List.sum_append]
/-- the steps to the left, and the steps to the right -/
def L (s : List (ℕ × ℕ)) := s.filter fun t => t.2 = 0
def R (s : List (ℕ × ℕ)) := s.filter fun t => t.1 = 0
/-- the clock does not care in which order the steps come: left and right add up apart -/
theorem apart (r : ℕ × ℕ → ℝ) : ∀ {s : List (ℕ × ℕ)}, OneSide s → clock r s = clock r (L s) + clock r (R s) ∧ lefts (L s) = lefts s ∧ rights (L s) = 0 ∧ lefts (R s) = 0 ∧ rights (R s) = rights s ∧ OneSide (L s) ∧ OneSide (R s)
  | [], _ => by simp [clock, L, R, lefts, rights, OneSide]
  | (i, j) :: s, o => by
    obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := apart r (s := s) fun t ht => o t (List.mem_cons_of_mem _ ht)
    have e := o (i, j) (List.mem_cons_self _ _)
    have c : ∀ (t : ℕ × ℕ) (q : List (ℕ × ℕ)), clock r (t :: q) = r t + clock r q := fun t q => by unfold clock; rw [List.map_cons, List.sum_cons]
    have cl : ∀ (t : ℕ × ℕ) (q : List (ℕ × ℕ)), lefts (t :: q) = t.1 + lefts q := fun t q => by unfold lefts; rw [List.map_cons, List.sum_cons]
    have cr : ∀ (t : ℕ × ℕ) (q : List (ℕ × ℕ)), rights (t :: q) = t.2 + rights q := fun t q => by unfold rights; rw [List.map_cons, List.sum_cons]
    rcases e with ⟨e, f⟩ | ⟨e, f⟩
    · have e : i = 0 := e
      have f : 1 ≤ j := f
      have a : L ((i, j) :: s) = L s := by unfold L; rw [List.filter_cons_of_neg]; simp; omega
      have b : R ((i, j) :: s) = (i, j) :: R s := by unfold R; rw [List.filter_cons_of_pos]; simp [e]
      rw [a, b, c, c, cl, cr, cl, cr, h1, h2, h3, h4, h5]
      refine ⟨by ring, by simp [e], rfl, by simp [e], rfl, h6, fun t ht => ?_⟩
      rcases List.mem_cons.1 ht with rfl | ht
      · exact Or.inl ⟨e, f⟩
      · exact h7 t ht
    · have e : j = 0 := e
      have f : 1 ≤ i := f
      have a : L ((i, j) :: s) = (i, j) :: L s := by unfold L; rw [List.filter_cons_of_pos]; simp [e]
      have b : R ((i, j) :: s) = R s := by unfold R; rw [List.filter_cons_of_neg]; simp; omega
      rw [a, b, c, c, cl, cr, cl, cr, h1, h2, h3, h4, h5]
      refine ⟨by ring, rfl, by simp [e], rfl, by simp [e], fun t ht => ?_, h7⟩
      rcases List.mem_cons.1 ht with rfl | ht
      · exact Or.inr ⟨e, f⟩
      · exact h6 t ht
/-- what the clock can show between a part and a whole with the gaps I and J: one number for each line -/
def Shows (r : ℕ × ℕ → ℝ) (I J : ℕ) : Set ℝ := {x | ∃ s, OneSide s ∧ lefts s = I ∧ rights s = J ∧ clock r s = x}
/-- the left steps of one line and the right steps of another make a line -/
theorem cross {r : ℕ × ℕ → ℝ} {I J I' J' : ℕ} {x y : ℝ} (hx : x ∈ Shows r I J) (hy : y ∈ Shows r I' J') : ∃ x' ∈ Shows r I J', ∃ y' ∈ Shows r I' J, x + y = x' + y' := by
  obtain ⟨s, o, a, b, rfl⟩ := hx; obtain ⟨t, o', a', b', rfl⟩ := hy
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := apart r o; obtain ⟨k1, k2, k3, k4, k5, k6, k7⟩ := apart r o'
  have la : ∀ p q : List (ℕ × ℕ), lefts (p ++ q) = lefts p + lefts q := fun p q => by unfold lefts; rw [List.map_append, List.sum_append]
  have ra : ∀ p q : List (ℕ × ℕ), rights (p ++ q) = rights p + rights q := fun p q => by unfold rights; rw [List.map_append, List.sum_append]
  have oa : ∀ p q : List (ℕ × ℕ), OneSide p → OneSide q → OneSide (p ++ q) := fun p q hp hq u hu => (List.mem_append.1 hu).elim (hp u) (hq u)
  exact ⟨_, ⟨L s ++ R t, oa _ _ h6 k7, by rw [la, h2, k4, a]; rfl, by rw [ra, h3, k5, b', zero_add], rfl⟩, _, ⟨L t ++ R s, oa _ _ k6 h7, by rw [la, k2, h4, a']; rfl, by rw [ra, k3, h5, b, zero_add], rfl⟩,
    by rw [clock_add, clock_add, h1, k1]; ring⟩
/-- **3. The square rule,** for the most that a clock shows on any line. -/
theorem square {r : ℕ × ℕ → ℝ} {M : ℕ → ℕ → ℝ} (h : ∀ I J, IsGreatest (Shows r I J) (M I J)) (I J I' J' : ℕ) : M I J + M I' J' = M I J' + M I' J := by
  have le : ∀ I J I' J', M I J + M I' J' ≤ M I J' + M I' J := fun I J I' J' => by
    obtain ⟨x, hx, y, hy, e⟩ := cross (h I J).1 (h I' J').1
    rw [e]; exact add_le_add ((h I J').2 hx) ((h I' J).2 hy)
  exact le_antisymm (le _ _ _ _) (le _ _ _ _)
/-- **So no clock whatever that adds up along a line gives the time of step 186, not even on the line where it shows the most.** -/
theorem no_adding_clock : ¬ ∃ r : ℕ × ℕ → ℝ, ∀ I J : ℕ, IsGreatest (Shows r I J) (2 * √((I : ℝ) * J)) := by
  rintro ⟨r, h⟩
  have q := square h 1 1 4 4
  have a : √(((1 : ℕ) : ℝ) * ((1 : ℕ) : ℝ)) = 1 := by norm_num
  have b : √(((4 : ℕ) : ℝ) * ((4 : ℕ) : ℝ)) = 4 := by rw [Real.sqrt_mul_self (by norm_num)]; norm_num
  have c : √(((1 : ℕ) : ℝ) * ((4 : ℕ) : ℝ)) = 2 := by rw [show ((1 : ℕ) : ℝ) * ((4 : ℕ) : ℝ) = 2 * 2 by norm_num, Real.sqrt_mul_self (by norm_num)]
  have d : √(((4 : ℕ) : ℝ) * ((1 : ℕ) : ℝ)) = 2 := by rw [show ((4 : ℕ) : ℝ) * ((1 : ℕ) : ℝ) = 2 * 2 by norm_num, Real.sqrt_mul_self (by norm_num)]
  rw [a, b, c, d] at q; norm_num at q
/-- **4.** A clock that shows the same on a step k times as wide counts: so much for each step to the left, so much for each to the right. -/
theorem two_counts (r : ℕ × ℕ → ℝ) (h1 : ∀ k i, 1 ≤ k → r (k * i, 0) = r (i, 0)) (h2 : ∀ k j, 1 ≤ k → r (0, k * j) = r (0, j)) {s : List (ℕ × ℕ)} (o : OneSide s) :
    clock r s = (L s).length * r (1, 0) + (R s).length * r (0, 1) := by
  obtain ⟨h, _, _, _, _, h6, h7⟩ := apart r o
  rw [h, alike r (r (1, 0)) (L s) fun ⟨i, j⟩ ht => ?_, alike r (r (0, 1)) (R s) fun ⟨i, j⟩ ht => ?_]
  · have z : i = 0 := by simpa using (List.mem_filter.1 ht).2
    rcases h7 _ ht with ⟨_, f⟩ | ⟨_, f⟩
    · have := h2 j 1 f; rw [mul_one] at this; rw [z, this]
    · exact absurd f (by simp [z])
  · have z : j = 0 := by simpa using (List.mem_filter.1 ht).2
    rcases h6 _ ht with ⟨_, f⟩ | ⟨_, f⟩
    · exact absurd f (by simp [z])
    · have := h1 i 1 f; rw [mul_one] at this; rw [z, this]
/-- **5.** A clock that shows the same on every line between the same two goes by the width: a x I + b x J. -/
theorem by_the_ends (r : ℕ × ℕ → ℝ) (h : ∀ s t, OneSide s → OneSide t → lefts s = lefts t → rights s = rights t → clock r s = clock r t) : ∀ {s}, OneSide s → clock r s = lefts s * r (1, 0) + rights s * r (0, 1) := by
  intro s o
  have one : ∀ (n : ℕ) (t : ℕ × ℕ) (c : ℝ), r t = c → clock r (List.replicate n t) = n * c := fun n t c e => by
    have := alike r c (List.replicate n t) fun x hx => by rw [List.eq_of_mem_replicate hx, e]
    simpa using this
  have l : ∀ n a b, lefts (List.replicate n (a, b)) = n * a := fun n a b => by simp [lefts]
  have g : ∀ n a b, rights (List.replicate n (a, b)) = n * b := fun n a b => by simp [rights]
  have la : ∀ p q : List (ℕ × ℕ), lefts (p ++ q) = lefts p + lefts q := fun p q => by unfold lefts; rw [List.map_append, List.sum_append]
  have ra : ∀ p q : List (ℕ × ℕ), rights (p ++ q) = rights p + rights q := fun p q => by unfold rights; rw [List.map_append, List.sum_append]
  rw [h s (List.replicate (lefts s) (1, 0) ++ List.replicate (rights s) (0, 1)) o ?_ (by rw [la, l, l]; simp) (by rw [ra, g, g]; simp), clock_add, one _ _ _ rfl, one _ _ _ rfl]
  intro t ht
  rcases List.mem_append.1 ht with ht | ht <;> rw [List.eq_of_mem_replicate ht]
  · exact Or.inr ⟨rfl, le_rfl⟩
  · exact Or.inl ⟨rfl, le_rfl⟩
/-- **6.** -/
theorem nothing {s : List (ℕ × ℕ)} (o : OneSide s) : clock (fun t => 2 * √((t.1 : ℝ) * t.2)) s = 0 := by
  rw [alike _ 0 s fun ⟨i, j⟩ ht => by rcases o _ ht with ⟨e, _⟩ | ⟨e, _⟩ <;> simp at e <;> simp [e]]; ring
/-! ## A clock that reads two steps together -/
/-- for each step and the next: 2 root (what the one adds to the left x what the next adds to the right). It is 0 but where a step to the right follows one to the left. -/
noncomputable def turns : List (ℕ × ℕ) → ℝ
  | t :: t' :: s => 2 * √((t.1 : ℝ) * t'.2) + turns (t' :: s)
  | _ => 0
theorem two_roots (i j i' j' : ℝ) (hi : 0 ≤ i) (hj : 0 ≤ j) (hi' : 0 ≤ i') (hj' : 0 ≤ j') : √(i * j) + √(i' * j') ≤ √((i + i') * (j + j')) := by
  apply Real.le_sqrt_of_sq_le
  have e1 := Real.sq_sqrt (mul_nonneg hi hj); have e2 := Real.sq_sqrt (mul_nonneg hi' hj')
  have e3 : √(i * j) * √(i' * j') = √(i * j') * √(i' * j) := by
    rw [← Real.sqrt_mul (mul_nonneg hi hj), ← Real.sqrt_mul (mul_nonneg hi hj')]; congr 1; ring
  have e4 := Real.sq_sqrt (mul_nonneg hi hj'); have e5 := Real.sq_sqrt (mul_nonneg hi' hj)
  nlinarith [sq_nonneg (√(i * j') - √(i' * j))]
theorem turns_le : ∀ (t : ℕ × ℕ) (s : List (ℕ × ℕ)), turns (t :: s) ≤ 2 * √((lefts (t :: s) : ℝ) * rights s)
  | t, [] => by simp only [turns]; positivity
  | t, t' :: s => by
    have h := turns_le t' s
    have k := two_roots (t.1 : ℝ) (t'.2 : ℝ) (lefts (t' :: s) : ℝ) (rights s : ℝ) (by positivity) (by positivity) (by positivity) (by positivity)
    have e1 : (lefts (t :: t' :: s) : ℝ) = t.1 + lefts (t' :: s) := by unfold lefts; rw [List.map_cons, List.sum_cons]; push_cast; rfl
    have e2 : (rights (t' :: s) : ℝ) = t'.2 + rights s := by unfold rights; rw [List.map_cons, List.sum_cons]; push_cast; rfl
    show 2 * √((t.1 : ℝ) * t'.2) + turns (t' :: s) ≤ _
    rw [e1, e2]; linarith
/-- **7. One way only, it can be done.** The most that this clock shows on any line is just the time of step 186. -/
theorem one_way (I J : ℕ) : IsGreatest {x | ∃ s, OneSide s ∧ lefts s = I ∧ rights s = J ∧ turns s = x} (2 * √((I : ℝ) * J)) := by
  constructor
  · rcases Nat.eq_zero_or_pos I with hI | hI <;> rcases Nat.eq_zero_or_pos J with hJ | hJ
    · exact ⟨[], fun _ h => by simp at h, by simp [lefts, hI], by simp [rights, hJ], by simp [turns, hI]⟩
    · exact ⟨[(0, J)], fun t h => by rw [List.mem_singleton.1 h]; exact Or.inl ⟨rfl, hJ⟩, by simp [lefts, hI], by simp [rights], by simp [turns, hI]⟩
    · exact ⟨[(I, 0)], fun t h => by rw [List.mem_singleton.1 h]; exact Or.inr ⟨rfl, hI⟩, by simp [lefts], by simp [rights, hJ], by simp [turns, hJ]⟩
    · refine ⟨[(I, 0), (0, J)], fun t h => ?_, by simp [lefts], by simp [rights], by simp [turns]⟩
      rcases List.mem_cons.1 h with rfl | h
      · exact Or.inr ⟨rfl, hI⟩
      · rw [List.mem_singleton.1 h]; exact Or.inl ⟨rfl, hJ⟩
  · rintro x ⟨s, _, a, b, rfl⟩
    cases s with
    | nil => simp only [turns]; positivity
    | cons t s =>
      refine (turns_le t s).trans ?_
      have : (rights s : ℝ) ≤ J := by rw [← b]; unfold rights; rw [List.map_cons, List.sum_cons]; push_cast; linarith [show (0 : ℝ) ≤ t.2 by positivity]
      rw [a]; have := Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left this (show (0 : ℝ) ≤ I by positivity)); linarith
/-- any clock that reads single steps, each step with the next, the first and the last -/
def pairs (c : ℕ × ℕ → ℕ × ℕ → ℝ) : List (ℕ × ℕ) → ℝ
  | t :: t' :: s => c t t' + pairs c (t' :: s)
  | _ => 0
def two (r : ℕ × ℕ → ℝ) (c : ℕ × ℕ → ℕ × ℕ → ℝ) (e f : ℕ × ℕ → ℝ) (s : List (ℕ × ℕ)) : ℝ := clock r s + pairs c s + (s.head?.elim 0 e) + (s.getLast?.elim 0 f)
theorem empty_line {s : List (ℕ × ℕ)} (o : OneSide s) (a : lefts s = 0) (b : rights s = 0) : s = [] := by
  cases s with
  | nil => rfl
  | cons t s =>
    have h := o t (List.mem_cons_self _ _)
    unfold lefts at a; unfold rights at b; rw [List.map_cons, List.sum_cons] at a b; omega
theorem one_left {s : List (ℕ × ℕ)} (o : OneSide s) (a : lefts s = 1) (b : rights s = 0) : s = [(1, 0)] := by
  cases s with
  | nil => simp [lefts] at a
  | cons t s =>
    obtain ⟨i, j⟩ := t
    have h := o (i, j) (List.mem_cons_self _ _)
    have a' : i + lefts s = 1 := by unfold lefts at a ⊢; rwa [List.map_cons, List.sum_cons] at a
    have b' : j + rights s = 0 := by unfold rights at b ⊢; rwa [List.map_cons, List.sum_cons] at b
    have h : (i = 0 ∧ 1 ≤ j) ∨ (j = 0 ∧ 1 ≤ i) := h
    rw [empty_line (fun x hx => o x (List.mem_cons_of_mem _ hx)) (by omega) (by omega), show i = 1 by omega, show j = 0 by omega]
theorem one_right {s : List (ℕ × ℕ)} (o : OneSide s) (a : lefts s = 0) (b : rights s = 1) : s = [(0, 1)] := by
  cases s with
  | nil => simp [rights] at b
  | cons t s =>
    obtain ⟨i, j⟩ := t
    have h := o (i, j) (List.mem_cons_self _ _)
    have a' : i + lefts s = 0 := by unfold lefts at a ⊢; rwa [List.map_cons, List.sum_cons] at a
    have b' : j + rights s = 1 := by unfold rights at b ⊢; rwa [List.map_cons, List.sum_cons] at b
    have h : (i = 0 ∧ 1 ≤ j) ∨ (j = 0 ∧ 1 ≤ i) := h
    rw [empty_line (fun x hx => o x (List.mem_cons_of_mem _ hx)) (by omega) (by omega), show i = 0 by omega, show j = 1 by omega]
theorem one_each {s : List (ℕ × ℕ)} (o : OneSide s) (a : lefts s = 1) (b : rights s = 1) : s = [(1, 0), (0, 1)] ∨ s = [(0, 1), (1, 0)] := by
  cases s with
  | nil => simp [lefts] at a
  | cons t s =>
    obtain ⟨i, j⟩ := t
    have h := o (i, j) (List.mem_cons_self _ _)
    have a' : i + lefts s = 1 := by unfold lefts at a ⊢; rwa [List.map_cons, List.sum_cons] at a
    have b' : j + rights s = 1 := by unfold rights at b ⊢; rwa [List.map_cons, List.sum_cons] at b
    have h : (i = 0 ∧ 1 ≤ j) ∨ (j = 0 ∧ 1 ≤ i) := h
    have o' : OneSide s := fun x hx => o x (List.mem_cons_of_mem _ hx)
    rcases h with ⟨h0, h1⟩ | ⟨h0, h1⟩
    · right; rw [one_left o' (by omega) (by omega), h0, show j = 1 by omega]
    · left; rw [one_right o' (by omega) (by omega), h0, show i = 1 by omega]
/-- **8. Both ways alike, it can not** (the framework session's proof). Let what is shown be alike for left and right. Then no such clock has the time of step 186 for the most it shows, for all pairs. -/
theorem both_ways_never : ¬ ∃ (r : ℕ × ℕ → ℝ) (c : ℕ × ℕ → ℕ × ℕ → ℝ) (e f : ℕ × ℕ → ℝ),
    (∀ i j, r (i, j) = r (j, i)) ∧ (∀ i j i' j', c (i, j) (i', j') = c (j, i) (j', i')) ∧ (∀ i j, e (i, j) = e (j, i)) ∧ (∀ i j, f (i, j) = f (j, i)) ∧
    ∀ I J : ℕ, IsGreatest {x | ∃ s, OneSide s ∧ lefts s = I ∧ rights s = J ∧ two r c e f s = x} (2 * √((I : ℝ) * J)) := by
  rintro ⟨r, c, e, f, hr, hc, he, hf, h⟩
  have m1 := hr 0 1; have m2 := hc 0 1 1 0; have m3 := he 0 1; have m4 := hf 0 1
  -- one link
  obtain ⟨s, o, a, b, v⟩ := (h 1 0).1
  rw [one_left o a b] at v
  have v0 : r (1, 0) + e (1, 0) + f (1, 0) = 0 := by simp [two, clock, pairs] at v; linarith
  -- one on each side
  obtain ⟨s, o, a, b, w⟩ := (h 1 1).1
  have w0 : 2 * r (1, 0) + c (1, 0) (0, 1) + e (1, 0) + f (1, 0) = 2 := by
    rcases one_each o a b with q | q <;> rw [q] at w <;> simp [two, clock, pairs] at w <;> linarith
  -- left, right, left, right
  have u := (h 2 2).2 ⟨[(1, 0), (0, 1), (1, 0), (0, 1)], fun t ht => by simp at ht; rcases ht with rfl | rfl | rfl | rfl <;> simp, by simp [lefts], by simp [rights], rfl⟩
  have q : √(((2 : ℕ) : ℝ) * ((2 : ℕ) : ℝ)) = 2 := by rw [Real.sqrt_mul_self (by norm_num)]; norm_num
  rw [q] at u; simp [two, clock, pairs] at u; linarith
/-- **9. In the clock of 7 the answer is put into the rule: here is what forces it.** Let G a b be what a change from a links on the left to b on the right shows. Let it not tell who is at rest (k times as wide on
the left is the same as k times as wide on the right), let twice as wide on both sides show twice as much, and so on for each k, and let more on the right never show less. Then G is 2 root (a b), but for its unit. -/
theorem forced_form (G : ℕ → ℕ → ℝ) (rest : ∀ k i j, 1 ≤ k → G (k * i) j = G i (k * j)) (scale : ∀ k i j : ℕ, 1 ≤ k → G (k * i) (k * j) = k * G i j)
    (more : ∀ i j j', j ≤ j' → G i j ≤ G i j') (i j : ℕ) (hi : 1 ≤ i) : G i j = √((i : ℝ) * j) * G 1 1 := by
  have a : ∀ n, G i n = G 1 (i * n) := fun n => by have := rest i 1 n hi; rwa [mul_one] at this
  have sq : ∀ k n : ℕ, 1 ≤ k → G 1 (k * (k * n)) = k * G 1 n := fun k n hk => by
    have x := rest k 1 (k * n) hk; have y := scale k 1 n hk; rw [mul_one] at x y; rw [← x, y]
  have z : G 1 0 = 0 := by have := sq 2 0 (by norm_num); simp at this; linarith
  have pos : 0 ≤ G 1 1 := by rw [← z]; exact more 1 0 1 (by norm_num)
  have sqr : ∀ m : ℕ, G 1 (m * m) = m * G 1 1 := fun m => by
    rcases Nat.eq_zero_or_pos m with h | h
    · simp [h, z]
    · have := sq m 1 h; rwa [mul_one] at this
  have near : ∀ n k : ℕ, 1 ≤ k → |G 1 n - √(n : ℝ) * G 1 1| ≤ G 1 1 / k := fun n k hk => by
    have k0 : (0 : ℝ) < k := by exact_mod_cast hk
    have l1 : ((Nat.sqrt (k * (k * n)) : ℕ) : ℝ) ≤ k * √(n : ℝ) := by
      rw [← Real.sqrt_sq k0.le, ← Real.sqrt_mul (by positivity)]; apply Real.le_sqrt_of_sq_le
      have := Nat.sqrt_le (k * (k * n)); calc ((Nat.sqrt (k * (k * n)) : ℕ) : ℝ) ^ 2 = ((Nat.sqrt (k * (k * n)) * Nat.sqrt (k * (k * n)) : ℕ) : ℝ) := by push_cast; ring
        _ ≤ ((k * (k * n) : ℕ) : ℝ) := by exact_mod_cast this
        _ = (k : ℝ) ^ 2 * n := by push_cast; ring
    have l2 : (k : ℝ) * √(n : ℝ) ≤ ((Nat.sqrt (k * (k * n)) : ℕ) : ℝ) + 1 := by
      rw [← Real.sqrt_sq k0.le, ← Real.sqrt_mul (by positivity)]; apply Real.sqrt_le_iff.2 ⟨by positivity, ?_⟩
      have := (Nat.lt_succ_sqrt (k * (k * n))).le; calc (k : ℝ) ^ 2 * n = ((k * (k * n) : ℕ) : ℝ) := by push_cast; ring
        _ ≤ (((Nat.sqrt (k * (k * n))).succ * (Nat.sqrt (k * (k * n))).succ : ℕ) : ℝ) := by exact_mod_cast this
        _ = (((Nat.sqrt (k * (k * n)) : ℕ) : ℝ) + 1) ^ 2 := by push_cast; ring
    have m1 := more 1 _ _ (Nat.sqrt_le (k * (k * n))); have m2 := more 1 _ _ (Nat.lt_succ_sqrt (k * (k * n))).le
    rw [sqr, sq k n hk] at m1; rw [show (Nat.sqrt (k * (k * n))).succ = Nat.sqrt (k * (k * n)) + 1 from rfl, sqr, sq k n hk] at m2; push_cast at m2
    have e : |G 1 n - √(n : ℝ) * G 1 1| * k = |(G 1 n - √(n : ℝ) * G 1 1) * k| := by rw [abs_mul, abs_of_pos k0]
    rw [le_div_iff₀ k0, e, abs_le]
    constructor <;> nlinarith [mul_le_mul_of_nonneg_right l1 pos, mul_le_mul_of_nonneg_right l2 pos]
  have done : ∀ n : ℕ, G 1 n = √(n : ℝ) * G 1 1 := fun n => by
    by_contra q
    have p : 0 < |G 1 n - √(n : ℝ) * G 1 1| := abs_pos.2 (sub_ne_zero.2 q)
    obtain ⟨k, hk⟩ := exists_nat_gt (G 1 1 / |G 1 n - √(n : ℝ) * G 1 1|)
    have k0 : (0 : ℝ) < k := lt_of_le_of_lt (div_nonneg pos p.le) hk
    have := near n k (by exact_mod_cast k0)
    rw [div_lt_iff₀ p] at hk; rw [le_div_iff₀ k0] at this; linarith
  rw [a, done]; push_cast; rfl
/-! ## Left and right are names (the framework session's ground) -/
section Mirror
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V → V → ZMod 2)
/-- the register's turn of s by y (F18) -/
def turn (y s : V) : V := s + B s y • y
/-- **10.** A relabelling that keeps who is other to whom goes with every run of turns, and what is read off the run is what is read off its mirror image. The mirror image of a row is such a relabelling. -/
theorem mirror_run (σ : V →ₗ[ZMod 2] V) (keeps : ∀ x y, B (σ x) (σ y) = B x y) (ys : List V) : ∀ x, σ (ys.foldl (fun s y => turn B y s) x) = (ys.map σ).foldl (fun s y => turn B y s) (σ x) := by
  induction ys with
  | nil => exact fun _ => rfl
  | cons y ys ih => intro x; rw [List.foldl_cons, List.map_cons, List.foldl_cons, ih]; congr 1; unfold turn; rw [map_add, map_smul, keeps]
theorem mirror_read (σ : V →ₗ[ZMod 2] V) (keeps : ∀ x y, B (σ x) (σ y) = B x y) (ys : List V) (x r : V) : B ((ys.map σ).foldl (fun s y => turn B y s) (σ x)) (σ r) = B (ys.foldl (fun s y => turn B y s) x) r := by
  rw [← mirror_run B σ keeps, keeps]
end Mirror
end EveryStepIsLight
#print axioms EveryStepIsLight.one_side
#print axioms EveryStepIsLight.any_zigzag
#print axioms EveryStepIsLight.square
#print axioms EveryStepIsLight.no_adding_clock
#print axioms EveryStepIsLight.two_counts
#print axioms EveryStepIsLight.by_the_ends
#print axioms EveryStepIsLight.nothing
#print axioms EveryStepIsLight.one_way
#print axioms EveryStepIsLight.both_ways_never
#print axioms EveryStepIsLight.forced_form
#print axioms EveryStepIsLight.mirror_run
#print axioms EveryStepIsLight.mirror_read
