/- Agent-written, 2026-12-31. The main claims of steps 13 to 18 for many questions at once, and the ball is full, with
conditions (DERIVATION steps 13 to 18; "Not done here").
Steps 13 to 18 are proved for one pair (the questions X and Z): a state of one pair has a whole t and leans x, z, and no direction gets a negative
weight exactly when x² + z² ≤ t² (the cone); a state forced on Z is balanced on X (right angles); dropping the lean on X
raises the gap t² - x² - z² by x² (forgetting). Here the same for any number of questions every two other, on any cases,
over any commutative, linearly ordered ring. A state is any list of tables (a mix); a question is a step that is symmetric, done twice is the
plain table, and two questions are other when they anticommute.
- cone_many: the leans along questions every two other lie in a ball: their squares add up to at most the whole squared.
- forced_balanced: a state forced on one question of the set (lean = ± the whole) is balanced on every other one.
- forget_many: forgetting along one question c of the set (mixing the state with c of it) keeps the lean on c, drops the
  lean on every other question of the set, and so raises the gap by the squares of the dropped leans (times four, the mix
  having twice the whole).
- five_axes_ball: the five axes of three wires (step 25, every two other, ManySides.lean) give a five-way ball for any
  state on three wires.
- ball_full: the ball is full. With at least two questions every two other and at least one case, every point (t, l) with
  t > 0 whose squares fall short of t² by a sum of squares (one square over the real numbers; four over the fractions and the
  whole numbers, by Lagrange; over other ordered rings a real condition) is a state, up to a factor above zero: the columns of t + Σ l i Q i, and plain tables of those weights. On the way: each question is traceless (tr_zero),
  and a combination done twice is the sum of the squared amounts times the plain table (pair_sum). five_axes_full: so on
  three wires. one_plain_not_full: with one question that is the plain table the ball is not full; one question can fail,
  two suffice (the construction here uses that each question is traceless). whole_nonneg: the whole is never below zero.
- step 15, the geometry: a push along c (evidence, the step a + b c) mixes the whole with the lean on c and multiplies the
  other leans by a² - b² (push_parts); a turn in the plane of c and d (the step p + q c d) turns the leans on c and d and
  multiplies the whole and the other leans by p² + q² (turn_parts). So both keep the form of any two states, whole times
  whole less leans times leans, up to the factor (a² - b²)² or (p² + q²)² (push_form, turn_form), and so the gap. The push is
  Obl.lean's push along Z by weights (a + b)² and (a - b)², up to 2 (evidence whose counts are squares); with a = ± b, or
  p = q = 0, the factor is zero.
- step 15, the distance: the form of two states is never below zero, and its square is at least the product of their gaps
  (form_states, from lor_nonneg and reverse Cauchy–Schwarz, lor_rev_cs), so cosh d = form / √(gap gap') ≥ 1 is defined;
  pushes and turns keep it (push_form, turn_form, all forms scaled alike); and it is a distance: the triangle inequality
  (triangle_many, over an ordered field, from Cauchy–Schwarz at right angles to a state, lor_perp_cs). The lines on evidence
  along one question (half the log of the odds, evidence adds, the surface endlessly far) are Distance.lean's.
- step 16, the gap: it is zero when the state is forced on a question of the span (a combination with amounts whose squares
  add to one; forced_closes); over a field, if it is zero and the whole is above zero, the state is forced on the
  combination with amounts lean / whole (gap_zero_forced; over the whole numbers this can fail); it is greatest, the whole
  squared, exactly when every lean along the set is zero (gap_max_balanced).
- step 16, the copy: put a state and an independent copy side by side (tens). A question asked of each, doubled (dbl), is a
  question on the pair: symmetric, done twice the plain table (dbl_symm, dbl_sq); and the doubles of questions every two
  other commute in pairs (dbl_commute). Leans multiply (wear, for two states, as Obl.lean's leaning_multiplies): the pair's
  lean on i of the first and j of the second is the product of the leans; its whole is the product of the wholes
  (whole_copy). So the gap is the whole of the two copies less their leans on the doubled questions (copy_gap). For one
  question c this is step 16's count, twice the pairs that differ on c (algebra, not written here); with two or more it is
  not a count of pairs that differ (one wire, table (1, 0): gap zero, yet it differs from its copy on X in half the pairs).
- step 18, the record: a record splits a state into branches, one mix per value. With weights w v = t v / t, leans d = l / t
  before looking and ℓ v = l v / t v in each branch, the lean squared |d|², what the record tells (the spread Σ w v |ℓ v - d|²)
  and what stays hidden (Σ w v (1 - |ℓ v|²), each branch's gap over its whole squared) add up to one, the last two at least
  zero (record_law, over an ordered field). So every record lies in |d|² ≤ |d|² + hidden ≤ 1: step 18's cone and cylinder.
  Nothing hidden exactly when every branch's gap is zero, each forced on one question of the span; nothing told exactly when
  every branch leans as before looking (record_edges). The record is read jointly with every question of the set (a label on
  which table, or a record on other wires); the adding up to one is algebra, and only hidden ≥ 0 uses the questions.
Not shown: that a single table lies on the ball's surface (false for some sets: X and Z of one wire of three); step 16's
count of arrangements and wear over many steps, for many questions.
many_checks.py checks that the five axes are questions every two other, the ball and the forgetting on random mixes of
whole-number tables on three wires, the edge of the ball, the filling state for random points, pushes and turns, the gap's
two ends with the examples above, the copy, the record with its edges, and the distance. -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace ManyQ
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
theorem sq_nn (x : R) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
def S {ι : Type} : List ι → (ι → R) → R
  | [], _ => 0
  | i :: l, g => g i + S l g
theorem S_add {ι : Type} (l : List ι) (g h : ι → R) : S l (fun i => g i + h i) = S l g + S l h := by
  induction l with
  | nil => show (0 : R) = 0 + 0; grind
  | cons i l ih => simp only [S, ih]; grind
theorem S_mul {ι : Type} (l : List ι) (c : R) (g : ι → R) : S l (fun i => c * g i) = c * S l g := by
  induction l with
  | nil => show (0 : R) = c * 0; grind
  | cons i l ih => simp only [S, ih]; grind
theorem S_congr {ι : Type} (l : List ι) (g h : ι → R) (e : ∀ i, i ∈ l → g i = h i) : S l g = S l h := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [S]; rw [e i List.mem_cons_self, ih (fun j hj => e j (List.mem_cons_of_mem i hj))]
theorem S_comm {ι κ : Type} (l : List ι) (l' : List κ) (g : ι → κ → R) :
    S l (fun i => S l' (fun j => g i j)) = S l' (fun j => S l (fun i => g i j)) := by
  induction l with
  | nil =>
    simp only [S]
    induction l' with
    | nil => rfl
    | cons j l' ih => simp only [S, ← ih]; grind
  | cons i l ih => simp only [S]; rw [ih, ← S_add]
theorem S_nonneg {ι : Type} (l : List ι) (g : ι → R) (h : ∀ i, i ∈ l → 0 ≤ g i) : 0 ≤ S l g := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp only [S]; have := h i List.mem_cons_self; have := ih (fun j hj => h j (List.mem_cons_of_mem i hj)); grind
theorem S_term {ι : Type} (l : List ι) (g : ι → R) (h : ∀ i, i ∈ l → 0 ≤ g i) (i : ι) (hi : i ∈ l) : g i ≤ S l g := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    simp only [S]
    rcases List.mem_cons.1 hi with e | e
    · subst e; have := S_nonneg l g (fun k hk => h k (List.mem_cons_of_mem _ hk)); grind
    · have := ih (fun k hk => h k (List.mem_cons_of_mem j hk)) e; have := h j List.mem_cons_self; grind
theorem S_only {ι : Type} [DecidableEq ι] (l : List ι) (hl : l.Nodup) (g : ι → R) (x : ι) (hx : x ∈ l)
    (z : ∀ y, y ∈ l → y ≠ x → g y = 0) : S l g = g x := by
  induction l with
  | nil => simp at hx
  | cons j l ih =>
    simp only [S]
    have hl' := List.nodup_cons.1 hl
    by_cases e : j = x
    · subst e
      rw [S_congr l g (fun _ => 0) (fun y hy => z y (List.mem_cons_of_mem _ hy) (fun h => hl'.1 (h ▸ hy)))]
      have : S l (fun _ => (0 : R)) = 0 := by
        clear ih hx z hl hl'
        induction l with
        | nil => rfl
        | cons _ _ ih2 => simp only [S, ih2]; grind
      rw [this]; grind
    · rw [z j List.mem_cons_self e, ih hl'.2 ((List.mem_cons.1 hx).resolve_left (Ne.symm e)) (fun y hy => z y (List.mem_cons_of_mem _ hy))]
      grind
theorem S_prod {ι κ : Type} (l : List ι) (l' : List κ) (g : ι → R) (h : κ → R) :
    S l g * S l' h = S l (fun i => S l' (fun j => g i * h j)) := by
  induction l with
  | nil => show (0 : R) * _ = 0; grind
  | cons i l ih => simp only [S]; rw [S_mul, ← ih]; grind
theorem cancel_pos (a b c : R) (hc : 0 < c) (h : c * a ≤ c * b) : a ≤ b := by
  apply Classical.byContradiction; intro hn
  have h1 : b < a := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left h1 hc
  grind
theorem sq_pos (x : R) (h : x ≠ 0) : 0 < x * x := by
  have t : x < 0 ∨ 0 < x := by
    rcases (Std.le_total (a := x) (b := 0)) with h1 | h1
    · left; grind
    · right; grind
  rcases t with h | h
  · have : 0 < -x := by grind
    have := OrderedRing.mul_pos this this; grind
  · exact OrderedRing.mul_pos h h
theorem cs_sum {ι : Type} (l : List ι) (X α' β' : ι → R) (ha : ∀ i, i ∈ l → 0 ≤ α' i) (hb : ∀ i, i ∈ l → 0 ≤ β' i)
    (h : ∀ i, i ∈ l → X i * X i ≤ α' i * β' i) : S l X * S l X ≤ S l α' * S l β' := by
  have term : ∀ s t, ∀ i, i ∈ l → 0 ≤ α' i * s * s + (X i + X i) * s * t + β' i * t * t := by
    intro s t i hi
    have a0 := ha i hi; have b0 := hb i hi; have hx := h i hi
    by_cases az : α' i = 0
    · have x0 : X i = 0 := by
        apply Classical.byContradiction; intro hn
        have := sq_pos (X i) hn; rw [az] at hx; grind
      rw [az, x0]; have := sq_nn t; have := OrderedRing.mul_nonneg b0 this; grind
    · have ap : 0 < α' i := by grind
      have k : α' i * (α' i * s * s + (X i + X i) * s * t + β' i * t * t) =
          (α' i * s + X i * t) * (α' i * s + X i * t) + (α' i * β' i - X i * X i) * (t * t) := by grind
      have r : 0 ≤ (α' i * s + X i * t) * (α' i * s + X i * t) + (α' i * β' i - X i * X i) * (t * t) := by
        have := sq_nn (α' i * s + X i * t); have := OrderedRing.mul_nonneg (show 0 ≤ α' i * β' i - X i * X i by grind) (sq_nn t)
        grind
      rw [← k] at r
      apply Classical.byContradiction; intro hn
      have : α' i * (α' i * s * s + (X i + X i) * s * t + β' i * t * t) < 0 := OrderedRing.mul_neg_of_pos_of_neg ap (by grind)
      grind
  have tot : ∀ s t, 0 ≤ S l α' * s * s + (S l X + S l X) * s * t + S l β' * t * t := by
    intro s t
    have := S_nonneg l (fun i => α' i * s * s + (X i + X i) * s * t + β' i * t * t) (term s t)
    have e : S l (fun i => α' i * s * s + (X i + X i) * s * t + β' i * t * t) =
        S l α' * s * s + (S l X + S l X) * s * t + S l β' * t * t := by
      rw [S_add, S_add]
      have e1 : S l (fun i => α' i * s * s) = S l α' * s * s := by
        rw [S_congr l _ (fun i => (s * s) * α' i) (fun i _ => by grind), S_mul]; grind
      have e2 : S l (fun i => (X i + X i) * s * t) = (S l X + S l X) * s * t := by
        rw [S_congr l _ (fun i => (s * t + s * t) * X i) (fun i _ => by grind), S_mul]; grind
      have e3 : S l (fun i => β' i * t * t) = S l β' * t * t := by
        rw [S_congr l _ (fun i => (t * t) * β' i) (fun i _ => by grind), S_mul]; grind
      rw [e1, e2, e3]
    rw [e] at this; exact this
  have A0 : 0 ≤ S l α' := S_nonneg l α' ha
  have B0 : 0 ≤ S l β' := S_nonneg l β' hb
  by_cases az : S l α' = 0
  · have y0 : S l X = 0 := by
      apply Classical.byContradiction; intro hn
      have := tot (-(S l β' + 1)) (S l X)
      rw [az] at this
      have p := sq_pos (S l X) hn
      have : 0 ≤ -((S l β' + 1 + 1) * (S l X * S l X)) := by grind
      have := OrderedRing.mul_pos (show (0 : R) < S l β' + 1 + 1 by have := OrderedRing.zero_lt_one (R := R); grind) p
      grind
    rw [y0, az]; grind
  · have ap : 0 < S l α' := by grind
    have := tot (S l X) (-(S l α'))
    have k : S l α' * S l X * S l X + (S l X + S l X) * S l X * -S l α' + S l β' * -S l α' * -S l α' =
        S l α' * (S l α' * S l β' - S l X * S l X) := by grind
    rw [k] at this
    apply Classical.byContradiction; intro hn
    have : S l α' * (S l α' * S l β' - S l X * S l X) < 0 := OrderedRing.mul_neg_of_pos_of_neg ap (by grind)
    grind
theorem S_split {ι : Type} [DecidableEq ι] (l : List ι) (hl : l.Nodup) (g : ι → R) (x : ι) (hx : x ∈ l) :
    S l g = g x + S l (fun i => if i = x then 0 else g i) := by
  rw [S_congr l g (fun i => (if i = x then g i else 0) + (if i = x then 0 else g i)) (fun i _ => by by_cases h : i = x <;> simp [h] <;> grind), S_add]
  rw [S_only l hl _ x hx (fun y _ hne => by simp [hne])]; simp
theorem S_mul_r_aux {ι : Type} {l : List ι} {g : ι → R} {c : R} : S l g * c = S l (fun i => g i * c) := by
  induction l with
  | nil => show (0 : R) * c = 0; grind
  | cons i l ih => simp only [S]; rw [← ih]; grind
theorem S_zero {ι : Type} (l : List ι) : S l (fun _ => (0 : R)) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [S, ih]; grind
theorem sq_zero (x : R) (h : x * x ≤ 0) : x = 0 := by
  by_cases q : x = 0
  · exact q
  · have := sq_pos x q; grind
/-! Tables on a list of cases L; a step is any map of tables. -/
variable {δ ι σ : Type}
def ip (L : List δ) (g h : δ → R) : R := S L (fun d => g d * h d)
/-- Questions every two other: each is symmetric, done twice is the plain table, two of them anticommute -/
structure Questions (L : List δ) (Is : List ι) (Q : ι → (δ → R) → (δ → R)) : Prop where
  symm : ∀ i, i ∈ Is → ∀ g h, ip L (Q i g) h = ip L g (Q i h)
  sq : ∀ i, i ∈ Is → ∀ g d, d ∈ L → Q i (Q i g) d = g d
  other : ∀ i j, i ∈ Is → j ∈ Is → i ≠ j → ∀ g d, d ∈ L → Q i (Q j g) d = - Q j (Q i g) d
/-- The whole of a mix of tables, and its lean on a question -/
def whole (L : List δ) (ss : List σ) (f : σ → δ → R) : R := S ss (fun s => ip L (f s) (f s))
def lean (L : List δ) (Q : ι → (δ → R) → (δ → R)) (ss : List σ) (f : σ → δ → R) (i : ι) : R :=
  S ss (fun s => ip L (f s) (Q i (f s)))
theorem ip_comm (L : List δ) (g h : δ → R) : ip L g h = ip L h g := by unfold ip; apply S_congr; intro d _; grind
theorem cs_one (L : List δ) (g h : δ → R) : ip L g h * ip L g h ≤ ip L g g * ip L h h :=
  cs_sum L (fun d => g d * h d) (fun d => g d * g d) (fun d => h d * h d) (fun d _ => sq_nn _) (fun d _ => sq_nn _)
    (fun d _ => by grind)
/-- A combination of questions every two other, done on a table, has the size of the table times the sum of the squared
amounts -/
theorem comb_size [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R))
    (hQ : Questions L Is Q) (a : ι → R) (g : δ → R) :
    ip L (fun d => S Is (fun i => a i * Q i g d)) (fun d => S Is (fun i => a i * Q i g d)) = S Is (fun i => a i * a i) * ip L g g := by
  let M : ι → ι → R := fun i j => ip L g (Q i (Q j g))
  have e1 : ip L (fun d => S Is (fun i => a i * Q i g d)) (fun d => S Is (fun i => a i * Q i g d)) =
      S Is (fun i => S Is (fun j => a i * a j * M i j)) := by
    unfold ip
    rw [S_congr L _ (fun d => S Is (fun i => S Is (fun j => a i * a j * (Q i g d * Q j g d)))) (fun d _ => by
      rw [S_prod]; apply S_congr; intro i _; apply S_congr; intro j _; grind), S_comm]
    apply S_congr; intro i hi; rw [S_comm]; apply S_congr; intro j hj
    rw [S_mul]; congr 1; show ip L (Q i g) (Q j g) = M i j; simp only [M]; rw [hQ.symm i hi]
  have Mii : ∀ i, i ∈ Is → M i i = ip L g g := by
    intro i hi; simp only [M, ip]; apply S_congr; intro d hd; rw [hQ.sq i hi g d hd]
  have Mij : ∀ i j, i ∈ Is → j ∈ Is → i ≠ j → M i j + M j i = 0 := by
    intro i j hi hj hne; simp only [M, ip]; rw [← S_add]
    rw [S_congr L _ (fun _ => 0) (fun d hd => by rw [hQ.other i j hi hj hne g d hd]; grind)]
    exact S_zero L
  rw [e1]
  have two : (2 : R) * S Is (fun i => S Is (fun j => a i * a j * M i j)) = 2 * (S Is (fun i => a i * a i) * ip L g g) := by
    have sw : S Is (fun i => S Is (fun j => a i * a j * M i j)) = S Is (fun i => S Is (fun j => a i * a j * M j i)) := by
      rw [S_comm]; apply S_congr; intro i _; apply S_congr; intro j _; grind
    rw [show (2 : R) * S Is (fun i => S Is (fun j => a i * a j * M i j)) =
      S Is (fun i => S Is (fun j => a i * a j * M i j)) + S Is (fun i => S Is (fun j => a i * a j * M j i)) by rw [sw]; grind]
    rw [← S_add]
    rw [S_congr Is _ (fun i => 2 * (a i * a i * ip L g g)) (fun i hi => by
      rw [← S_add]
      rw [S_only Is hIs _ i hi (fun j hj hne => by have := Mij i j hi hj (Ne.symm hne); grind)]
      rw [Mii i hi]; grind)]
    rw [S_mul, ← S_mul_r_aux]
  have h2 : (0 : R) < 2 := by have := OrderedRing.zero_lt_one (R := R); grind
  apply Std.le_antisymm
  · exact cancel_pos _ _ 2 h2 (Std.le_of_eq two)
  · exact cancel_pos _ _ 2 h2 (Std.le_of_eq two.symm)
/-- **The cone, for many questions at once** (cone_many): the leans of a mix along questions every two other add up, squared,
to at most the whole squared -/
theorem cone_many [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R))
    (hQ : Questions L Is Q) (ss : List σ) (f : σ → δ → R) :
    S Is (fun i => lean L Q ss f i * lean L Q ss f i) ≤ whole L ss f * whole L ss f := by
  let a : ι → R := fun i => lean L Q ss f i
  let A : R := S Is (fun i => a i * a i)
  have A0 : 0 ≤ A := S_nonneg _ _ (fun i _ => sq_nn _)
  let X : σ → R := fun s => ip L (f s) (fun d => S Is (fun i => a i * Q i (f s) d))
  have Xs : S ss X = A := by
    simp only [X, ip]
    rw [S_congr ss _ (fun s => S Is (fun i => a i * ip L (f s) (Q i (f s)))) (fun s _ => by
      rw [S_congr L _ (fun d => S Is (fun i => a i * (f s d * Q i (f s) d))) (fun d _ => by rw [← S_mul]; apply S_congr; intro i _; grind), S_comm]
      apply S_congr; intro i _; rw [S_mul]; rfl), S_comm]
    apply S_congr; intro i _; rw [S_mul]; rfl
  have per : ∀ s, s ∈ ss → X s * X s ≤ ip L (f s) (f s) * (A * ip L (f s) (f s)) := by
    intro s _
    have c := cs_one L (f s) (fun d => S Is (fun i => a i * Q i (f s) d))
    rw [comb_size L Is hIs Q hQ a (f s)] at c; exact c
  have cs := cs_sum ss X (fun s => ip L (f s) (f s)) (fun s => A * ip L (f s) (f s)) (fun s _ => S_nonneg _ _ (fun d _ => sq_nn _))
    (fun s _ => OrderedRing.mul_nonneg A0 (S_nonneg _ _ (fun d _ => sq_nn _))) per
  rw [Xs, S_mul] at cs
  show A ≤ whole L ss f * whole L ss f
  by_cases hA : A = 0
  · rw [hA]; exact sq_nn _
  · have pA : 0 < A := Std.lt_of_le_of_ne A0 (Ne.symm hA)
    apply cancel_pos _ _ A pA; simp only [whole]; grind
/-- **Right angles, for many questions at once** (forced_balanced): a mix forced on one question of the set (its lean is the
whole, or minus it) is balanced on every other question of the set -/
theorem forced_balanced [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R))
    (hQ : Questions L Is Q) (ss : List σ) (f : σ → δ → R) (c : ι) (hc : c ∈ Is)
    (hf : lean L Q ss f c * lean L Q ss f c = whole L ss f * whole L ss f) :
    ∀ d, d ∈ Is → d ≠ c → lean L Q ss f d = 0 := by
  intro d hd hne
  have cone := cone_many L Is hIs Q hQ ss f
  rw [S_split Is hIs _ c hc, hf] at cone
  have t := S_term Is (fun i => if i = c then 0 else lean L Q ss f i * lean L Q ss f i)
    (fun i _ => by by_cases h : i = c <;> simp [h] <;> first | exact Std.le_refl 0 | exact sq_nn _) d hd
  simp only [hne, ite_false] at t
  apply sq_zero; grind
/-- **c of the state** (forget_parts): done on every table of a mix, a question c of the set keeps the whole and the lean on c,
and turns over the lean on every other question of the set -/
theorem forget_parts (L : List δ) (Is : List ι) (Q : ι → (δ → R) → (δ → R)) (hQ : Questions L Is Q) (ss : List σ)
    (f : σ → δ → R) (c : ι) (hc : c ∈ Is) :
    whole L ss (fun s => Q c (f s)) = whole L ss f ∧ lean L Q ss (fun s => Q c (f s)) c = lean L Q ss f c ∧
    ∀ d, d ∈ Is → d ≠ c → lean L Q ss (fun s => Q c (f s)) d = - lean L Q ss f d := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [whole]; apply S_congr; intro s _
    rw [hQ.symm c hc]; unfold ip; apply S_congr; intro d hd; rw [hQ.sq c hc _ d hd]
  · simp only [lean]; apply S_congr; intro s _
    rw [hQ.symm c hc]; unfold ip; apply S_congr; intro d hd; rw [hQ.sq c hc _ d hd]
  · intro d hd hne
    simp only [lean]
    rw [show (- S ss (fun s => ip L (f s) (Q d (f s)))) = S ss (fun s => (-1) * ip L (f s) (Q d (f s))) by rw [S_mul]; grind]
    apply S_congr; intro s _
    rw [hQ.symm c hc]
    have e1 : ip L (f s) (Q c (Q d (Q c (f s)))) = - ip L (f s) (Q d (Q c (Q c (f s)))) := by
      unfold ip; rw [show (- S L (fun x => f s x * Q d (Q c (Q c (f s))) x)) = S L (fun x => (-1) * (f s x * Q d (Q c (Q c (f s))) x)) by rw [S_mul]; grind]
      apply S_congr; intro x hx; rw [hQ.other c d hc hd (Ne.symm hne) _ x hx]; grind
    rw [e1, ← hQ.symm d hd, ip_comm]
    have : ip L (Q c (Q c (f s))) (Q d (f s)) = ip L (f s) (Q d (f s)) := by
      unfold ip; apply S_congr; intro x hx; rw [hQ.sq c hc _ x hx]
    rw [this]; grind
/-- **Forgetting, for many questions at once** (forget_many): mix the state with c of it (its wholes and leans add). The whole
doubles, the lean on c doubles, and the lean on every other question of the set is dropped, so the gap grows, times four, by
their squares -/
theorem forget_many [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R))
    (hQ : Questions L Is Q) (ss : List σ) (f : σ → δ → R) (c : ι) (hc : c ∈ Is) :
    let t' := whole L ss f + whole L ss (fun s => Q c (f s))
    let l' := fun i => lean L Q ss f i + lean L Q ss (fun s => Q c (f s)) i
    t' * t' - S Is (fun i => l' i * l' i) =
      4 * ((whole L ss f * whole L ss f - S Is (fun i => lean L Q ss f i * lean L Q ss f i)) +
        S Is (fun i => if i = c then 0 else lean L Q ss f i * lean L Q ss f i)) := by
  intro t' l'
  obtain ⟨w, k, dr⟩ := forget_parts L Is Q hQ ss f c hc
  have e : S Is (fun i => l' i * l' i) = 4 * (lean L Q ss f c * lean L Q ss f c) := by
    rw [S_split Is hIs _ c hc]
    rw [S_congr Is _ (fun _ => 0) (fun i hi => by
      by_cases h : i = c
      · simp [h]
      · simp only [h, ite_false, l']; rw [dr i hi h]; grind), S_zero]
    simp only [l']; rw [k]; grind
  rw [e, S_split Is hIs (fun i => lean L Q ss f i * lean L Q ss f i) c hc]; simp only [t']; rw [w]; grind
/-! The five axes of three wires (step 25; ManySides.lean's FiveAxes, with any amounts) -/
abbrev C3 := Bool × Bool × Bool
def cases3 : List C3 := [false, true].flatMap (fun a => [false, true].flatMap (fun b => [false, true].map (fun c => (a, b, c))))
def E1 (f : C3 → R) : C3 → R := fun x => if x.1 then f (!x.1, x.2) else -(f (!x.1, x.2))
def E2 (f : C3 → R) : C3 → R := fun x => if x.2.1 then f (x.1, !x.2.1, x.2.2) else -(f (x.1, !x.2.1, x.2.2))
def E3 (f : C3 → R) : C3 → R := fun x => if x.2.2 then f (x.1, x.2.1, !x.2.2) else -(f (x.1, x.2.1, !x.2.2))
def axis : Fin 5 → (C3 → R) → (C3 → R)
  | 0 => fun f x => f (!x.1, x.2)
  | 1 => fun f x => if x.1 then -(f x) else f x
  | 2 => fun f => E1 (E3 f)
  | 3 => fun f => E1 (E2 (fun x => f (x.1, x.2.1, !x.2.2)))
  | 4 => fun f => E1 (E2 (fun x => if x.2.2 then -(f x) else f x))
theorem axes_questions : Questions (R := R) cases3 [0, 1, 2, 3, 4] axis := by
  refine ⟨?_, ?_, ?_⟩
  · intro i _ g h
    match i with
    | 0 => simp [ip, S, cases3, axis]; grind
    | 1 => simp [ip, S, cases3, axis]; grind
    | 2 => simp [ip, S, cases3, axis, E1, E3]; grind
    | 3 => simp [ip, S, cases3, axis, E1, E2]; grind
    | 4 => simp [ip, S, cases3, axis, E1, E2]; grind
  · intro i _ g d _
    obtain ⟨a, b, c⟩ := d
    match i with
    | 0 => cases a <;> cases b <;> cases c <;> simp [axis]
    | 1 => cases a <;> cases b <;> cases c <;> simp [axis] <;> grind
    | 2 => cases a <;> cases b <;> cases c <;> simp [axis, E1, E3] <;> grind
    | 3 => cases a <;> cases b <;> cases c <;> simp [axis, E1, E2] <;> grind
    | 4 => cases a <;> cases b <;> cases c <;> simp [axis, E1, E2] <;> grind
  · intro i j _ _ hne g d _
    obtain ⟨a, b, c⟩ := d
    match i, j with
    | 0, 0 | 1, 1 | 2, 2 | 3, 3 | 4, 4 => exact absurd rfl hne
    | 0, 1 | 0, 2 | 0, 3 | 0, 4 | 1, 0 | 1, 2 | 1, 3 | 1, 4 | 2, 0 | 2, 1 | 2, 3 | 2, 4 | 3, 0 | 3, 1 | 3, 2 | 3, 4
    | 4, 0 | 4, 1 | 4, 2 | 4, 3 =>
      cases a <;> cases b <;> cases c <;> simp [axis, E1, E2, E3] <;> grind
/-- **A five-way ball on three wires** (five_axes_ball): for any mix of tables on three wires, the leans along step 25's five
axes add up, squared, to at most the whole squared -/
theorem five_axes_ball (ss : List σ) (f : σ → C3 → R) :
    S [0, 1, 2, 3, 4] (fun i => lean cases3 axis ss f i * lean cases3 axis ss f i) ≤ whole cases3 ss f * whole cases3 ss f :=
  cone_many cases3 [0, 1, 2, 3, 4] (by decide) axis axes_questions ss f
/-! Every point of the ball is a state, with conditions (ball_full). Questions as tables of numbers: mat Q i x y is Q i of the plain table at x, read at y. -/
def dl [DecidableEq δ] (y : δ) : δ → R := fun x => if x = y then 1 else 0
def mat [DecidableEq δ] (Q : ι → (δ → R) → (δ → R)) (i : ι) (x y : δ) : R := Q i (dl x) y
theorem ip_dl [DecidableEq δ] (L : List δ) (hL : L.Nodup) (x : δ) (hx : x ∈ L) (h : δ → R) : ip L (dl x) h = h x := by
  unfold ip; rw [S_only L hL _ x hx (fun y _ hne => by simp [dl, hne]; grind)]; simp [dl]; grind
theorem two_cancel (U V : R) (h : 2 * U = 2 * V) : U = V := by
  have h2 : (0 : R) < 2 := by have := OrderedRing.zero_lt_one (R := R); grind
  exact Std.le_antisymm (cancel_pos _ _ 2 h2 (Std.le_of_eq h)) (cancel_pos _ _ 2 h2 (Std.le_of_eq h.symm))
theorem dl_pick [DecidableEq δ] (L : List δ) (hL : L.Nodup) (x : δ) (hx : x ∈ L) (g : δ → R) : S L (fun z => g z * dl x z) = g x := by
  rw [S_only L hL _ x hx (fun z _ hne => by simp [dl, hne]; grind)]; simp [dl]; grind
theorem S3_perm {α1 : Type} (l : List α1) (g : α1 → α1 → α1 → R) :
    S l (fun x => S l (fun y => S l (fun z => g x y z))) = S l (fun z => S l (fun y => S l (fun x => g x y z))) := by
  rw [S_congr l _ (fun x => S l (fun z => S l (fun y => g x y z))) (fun x _ => S_comm _ _ _), S_comm]
  apply S_congr; intro z _; exact S_comm _ _ _
theorem S_map {α1 β1 : Type} (l : List α1) (f : α1 → β1) (g : β1 → R) : S (l.map f) g = S l (fun i => g (f i)) := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [List.map_cons, S, ih]
theorem S_append {α1 : Type} (l1 l2 : List α1) (g : α1 → R) : S (l1 ++ l2) g = S l1 g + S l2 g := by
  induction l1 with
  | nil => show S l2 g = 0 + S l2 g; grind
  | cons i l ih => simp only [List.cons_append, S, ih]; grind
theorem S_flat {α1 β1 : Type} (gs : List α1) (L : List β1) (g : Option α1 × β1 → R) :
    S (gs.flatMap (fun γ => L.map (fun d => (some γ, d)))) g = S gs (fun γ => S L (fun d => g (some γ, d))) := by
  induction gs with
  | nil => rfl
  | cons γ gs ih => simp only [List.flatMap_cons, S_append, S_map, ih, S]
/-- The whole of a mix, from its tables of pairs -/
theorem density_whole (L : List δ) {κ : Type} (K : List κ) (c : κ → δ → R) :
    whole L K c = S L (fun x => S K (fun k => c k x * c k x)) := by unfold whole ip; rw [S_comm]
/-- The state that fills the ball at (t, l): the columns of t times the plain table plus the combination of the questions,
and plain tables of weights whose squares add up to t² less the squared leans -/
def col [DecidableEq δ] (Q : ι → (δ → R) → (δ → R)) (Is : List ι) (t : R) (l : ι → R) (d : δ) : δ → R :=
  fun x => t * dl d x + S Is (fun i => l i * mat Q i x d)
def mixT [DecidableEq δ] (Q : ι → (δ → R) → (δ → R)) (Is : List ι) (t : R) (l : ι → R) : Option R × δ → δ → R
  | (none, d) => col Q Is t l d
  | (some γ, d) => fun x => γ * dl d x
def mixL (L : List δ) (gs : List R) : List (Option R × δ) := L.map (fun d => (none, d)) ++ gs.flatMap (fun γ => L.map (fun d => (some γ, d)))
theorem dl_dl [DecidableEq δ] (L : List δ) (hL : L.Nodup) (x y : δ) (hx : x ∈ L) (_hy : y ∈ L) : S L (fun d => (dl d x : R) * dl d y) = dl y x := by
  rw [S_only L hL _ x hx (fun d _ hne => by simp [dl, Ne.symm hne] <;> grind)]; by_cases h : x = y <;> simp [dl, h] <;> grind
theorem ip_congr2 (L : List δ) (g h h' : δ → R) (e : ∀ y, y ∈ L → h y = h' y) : ip L g h = ip L g h' := by
  unfold ip; apply S_congr; intro y hy; rw [e y hy]
theorem ip_lin (L : List δ) (a b c d : R) (u v w z : δ → R) :
    ip L (fun x => a * u x + b * v x) (fun x => c * w x + d * z x) =
      a * c * ip L u w + a * d * ip L u z + b * c * ip L v w + b * d * ip L v z := by
  unfold ip
  rw [S_congr L _ (fun x => (a * c) * (u x * w x) + (a * d) * (u x * z x) + ((b * c) * (v x * w x) + (b * d) * (v x * z x))) (fun x _ => by grind)]
  rw [S_add, S_add, S_add, S_mul, S_mul, S_mul, S_mul]; grind
/-- A push along c: the step a + b c (evidence on c) -/
def pushQ (Q : ι → (δ → R) → (δ → R)) (c : ι) (a b : R) (g : δ → R) : δ → R := fun x => a * g x + b * Q c g x
/-- A turn in the plane of c and d: the step p + q c d -/
def turnQ (Q : ι → (δ → R) → (δ → R)) (c d : ι) (p q : R) (g : δ → R) : δ → R := fun x => p * g x + q * Q c (Q d g) x
/-- The form of two states (step 15): whole times whole, less the leans times the leans, along the set. Of a state with
itself it is the gap -/
def form (L : List δ) (Q : ι → (δ → R) → (δ → R)) (Is : List ι) {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R)
    (ss2 : List σ2) (f2 : σ2 → δ → R) : R :=
  whole L ss1 f1 * whole L ss2 f2 - S Is (fun i => lean L Q ss1 f1 i * lean L Q ss2 f2 i)
theorem S_split2 [DecidableEq ι] (l : List ι) (hl : l.Nodup) (g : ι → R) (c d : ι) (hc : c ∈ l) (hd : d ∈ l) (hcd : c ≠ d) :
    S l g = g c + g d + S l (fun i => if i = c ∨ i = d then 0 else g i) := by
  rw [S_split l hl g c hc, S_split l hl _ d hd]
  simp only [show (d = c) = False from propext ⟨fun h => hcd h.symm, False.elim⟩, ite_false]
  have : S l (fun i => if i = d then 0 else if i = c then 0 else g i) = S l (fun i => if i = c ∨ i = d then 0 else g i) := by
    apply S_congr; intro i _; by_cases h1 : i = c <;> by_cases h2 : i = d <;> simp [h1, h2]
  rw [this]; grind
def prodL {α1 β1 : Type} (l1 : List α1) (l2 : List β1) : List (α1 × β1) := l1.flatMap (fun a => l2.map (fun b => (a, b)))
theorem S_pairs {α1 β1 : Type} (l1 : List α1) (l2 : List β1) (g : α1 × β1 → R) :
    S (prodL l1 l2) g = S l1 (fun i => S l2 (fun k => g (i, k))) := by
  unfold prodL
  induction l1 with
  | nil => rfl
  | cons i l ih => simp only [List.flatMap_cons, S_append, S_map, ih, S]
/-- Two tables side by side: a state and a copy, or two independent states, as one table on pairs of cases -/
def tens (f g : δ → R) : δ × δ → R := fun p => f p.1 * g p.2
theorem S4_perm {α1 : Type} (l : List α1) (g : α1 → α1 → α1 → α1 → R) :
    S l (fun a => S l (fun b => S l (fun c => S l (fun d => g a b c d)))) =
      S l (fun c => S l (fun d => S l (fun a => S l (fun b => g a b c d)))) := by
  rw [S_congr l _ (fun a => S l (fun c => S l (fun b => S l (fun d => g a b c d)))) (fun a _ => S_comm _ _ _), S_comm]
  apply S_congr; intro c _
  rw [S_congr l _ (fun a => S l (fun d => S l (fun b => g a b c d))) (fun a _ => S_comm _ _ _)]
  exact S_comm _ _ _
theorem whole_tens (L : List δ) (f g : δ → R) : ip (prodL L L) (tens f g) (tens f g) = ip L f f * ip L g g := by
  unfold ip; rw [S_pairs, S_prod]; apply S_congr; intro x _; apply S_congr; intro y _; simp only [tens]; grind
theorem le_of_sq_R (s t : R) (hs : 0 ≤ s) (h : t * t ≤ s * s) : t ≤ s := by
  apply Classical.byContradiction; intro hn
  have h1 : s < t := by grind
  have h2 : s * s ≤ s * t := OrderedRing.mul_le_mul_of_nonneg_left (by grind) hs
  have h3 : s * t < t * t := OrderedRing.mul_lt_mul_of_pos_right h1 (by grind)
  grind
section Mat
variable [DecidableEq δ] (L : List δ) (hL : L.Nodup) (Is : List ι) (Q : ι → (δ → R) → (δ → R)) (hQ : Questions L Is Q)
include hL hQ
theorem m_symm (i : ι) (hi : i ∈ Is) (x y : δ) (hx : x ∈ L) (hy : y ∈ L) : mat Q i x y = mat Q i y x := by
  simp only [mat]
  rw [← ip_dl L hL y hy (Q i (dl x)), ← hQ.symm i hi, ip_comm, ip_dl L hL x hx]
theorem m_apply (i : ι) (hi : i ∈ Is) (g : δ → R) (x : δ) (hx : x ∈ L) : Q i g x = S L (fun y => mat Q i x y * g y) := by
  rw [← ip_dl L hL x hx (Q i g), ← hQ.symm i hi]; rfl
theorem m_sq (i : ι) (hi : i ∈ Is) (x z : δ) (hx : x ∈ L) (hz : z ∈ L) :
    S L (fun y => mat Q i x y * mat Q i y z) = dl z x := by
  have := m_apply L hL Is Q hQ i hi (Q i (dl z)) x hx
  rw [hQ.sq i hi _ x hx] at this
  rw [this]; apply S_congr; intro y hy; rw [show Q i (dl z) y = mat Q i z y from rfl, m_symm L hL Is Q hQ i hi z y hz hy]
theorem m_other (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) (hne : i ≠ j) (x z : δ) (hx : x ∈ L) (hz : z ∈ L) :
    S L (fun y => mat Q i x y * mat Q j y z) = - S L (fun y => mat Q j x y * mat Q i y z) := by
  have a := m_apply L hL Is Q hQ i hi (Q j (dl z)) x hx
  have b := m_apply L hL Is Q hQ j hj (Q i (dl z)) x hx
  have o := hQ.other i j hi hj hne (dl z) x hx
  rw [a, b] at o
  rw [S_congr L (fun y => mat Q i x y * mat Q j y z) (fun y => mat Q i x y * Q j (dl z) y) (fun y hy => by
      rw [show Q j (dl z) y = mat Q j z y from rfl, m_symm L hL Is Q hQ j hj y z hy hz]), o]
  congr 1; apply S_congr; intro y hy; rw [show Q i (dl z) y = mat Q i z y from rfl, m_symm L hL Is Q hQ i hi y z hy hz]
/-- Two different questions read against each other give nothing; a question against itself gives the number of cases -/
theorem tr_pair [DecidableEq ι] (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) :
    S L (fun x => S L (fun y => mat Q i x y * mat Q j x y)) = if i = j then S L (fun _ => (1 : R)) else 0 := by
  rw [S_congr L _ (fun x => S L (fun y => mat Q i x y * mat Q j y x)) (fun x hx => by
    apply S_congr; intro y hy; rw [m_symm L hL Is Q hQ j hj x y hx hy])]
  by_cases e : i = j
  · subst e; simp only [ite_true]; apply S_congr; intro x hx; rw [m_sq L hL Is Q hQ i hi x x hx hx]; simp [dl]
  · simp only [e, ite_false]
    apply two_cancel; rw [show (2 : R) * 0 = 0 by grind]
    have h1 : S L (fun x => S L (fun y => mat Q i x y * mat Q j y x)) = - S L (fun x => S L (fun y => mat Q j x y * mat Q i y x)) := by
      rw [show (- S L (fun x => S L (fun y => mat Q j x y * mat Q i y x))) = S L (fun x => (-1) * S L (fun y => mat Q j x y * mat Q i y x)) by rw [S_mul]; grind]
      apply S_congr; intro x hx; rw [m_other L hL Is Q hQ i j hi hj e x x hx hx]; grind
    have h2 : S L (fun x => S L (fun y => mat Q j x y * mat Q i y x)) = S L (fun x => S L (fun y => mat Q i x y * mat Q j y x)) := by
      rw [S_comm]; apply S_congr; intro x _; apply S_congr; intro y _; grind
    rw [h2] at h1; grind
/-- **Each question is traceless when it has a partner** (tr_zero) -/
theorem tr_zero (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) (hne : i ≠ j) : S L (fun x => mat Q i x x) = 0 := by
  let V := S L (fun x => S L (fun y => S L (fun z => mat Q j x z * mat Q i z y * mat Q j y x)))
  have e1 : S L (fun x => mat Q i x x) = S L (fun x => S L (fun y => S L (fun z => mat Q i x z * mat Q j z y) * mat Q j y x)) := by
    apply S_congr; intro x hx
    rw [← dl_pick L hL x hx (fun z => mat Q i x z)]
    rw [S_congr L _ (fun z => mat Q i x z * S L (fun y => mat Q j z y * mat Q j y x)) (fun z hz => by rw [m_sq L hL Is Q hQ j hj z x hz hx])]
    rw [S_congr L _ (fun z => S L (fun y => mat Q i x z * mat Q j z y * mat Q j y x)) (fun z _ => by rw [← S_mul]; apply S_congr; intro y _; grind), S_comm]
    apply S_congr; intro y _; rw [S_mul_r_aux]
  have e2 : S L (fun x => S L (fun y => S L (fun z => mat Q i x z * mat Q j z y) * mat Q j y x)) + V = 0 := by
    simp only [V]; rw [← S_add]
    rw [S_congr L _ (fun _ => 0) (fun x hx => by
      rw [← S_add, S_congr L _ (fun _ => 0) (fun y hy => by
        rw [← S_mul_r_aux, m_other L hL Is Q hQ i j hi hj hne x y hx hy]; grind), S_zero L])]
    exact S_zero L
  have e3 : V = S L (fun x => mat Q i x x) := by
    simp only [V]; rw [S3_perm]; apply S_congr; intro z hz
    rw [S_congr L _ (fun y => mat Q i z y * dl z y) (fun y hy => by
      rw [show (S L fun x => mat Q j x z * mat Q i z y * mat Q j y x) = mat Q i z y * S L (fun x => mat Q j y x * mat Q j x z) by
        rw [← S_mul]; apply S_congr; intro x _; grind, m_sq L hL Is Q hQ j hj y z hy hz])]
    exact dl_pick L hL z hz (fun y => mat Q i z y)
  rw [← e1, e3] at e2; apply two_cancel; grind
/-- **Pairing** (pair_sum): a combination of questions every two other, done twice, is the sum of the squared amounts times the
plain table, as tables of numbers -/
theorem pair_sum [DecidableEq ι] (hIs : Is.Nodup) (l : ι → R) (x y : δ) (hx : x ∈ L) (hy : y ∈ L) :
    S Is (fun i => S Is (fun j => l i * l j * S L (fun d => mat Q i x d * mat Q j d y))) = S Is (fun i => l i * l i) * dl y x := by
  let M : ι → ι → R := fun i j => S L (fun d => mat Q i x d * mat Q j d y)
  have Mii : ∀ i, i ∈ Is → M i i = dl y x := fun i hi => m_sq L hL Is Q hQ i hi x y hx hy
  have Mij : ∀ i j, i ∈ Is → j ∈ Is → i ≠ j → M i j + M j i = 0 := by
    intro i j hi hj hne; simp only [M]; rw [m_other L hL Is Q hQ i j hi hj hne x y hx hy]; grind
  show S Is (fun i => S Is (fun j => l i * l j * M i j)) = _
  apply two_cancel
  have sw : S Is (fun i => S Is (fun j => l i * l j * M i j)) = S Is (fun i => S Is (fun j => l i * l j * M j i)) := by
    rw [S_comm]; apply S_congr; intro i _; apply S_congr; intro j _; grind
  rw [show (2 : R) * S Is (fun i => S Is (fun j => l i * l j * M i j)) =
    S Is (fun i => S Is (fun j => l i * l j * M i j)) + S Is (fun i => S Is (fun j => l i * l j * M j i)) by rw [sw]; grind, ← S_add]
  rw [S_congr Is _ (fun i => 2 * (l i * l i * dl y x)) (fun i hi => by
    rw [← S_add, S_only Is hIs _ i hi (fun j hj hne => by have := Mij i j hi hj (Ne.symm hne); grind), Mii i hi]; grind)]
  rw [S_mul, ← S_mul_r_aux]
/-- The lean of a mix, from its tables of pairs -/
theorem density_lean (i : ι) (hi : i ∈ Is) {κ : Type} (K : List κ) (c : κ → δ → R) :
    lean L Q K c i = S L (fun x => S L (fun y => mat Q i x y * S K (fun k => c k x * c k y))) := by
  unfold lean ip
  rw [S_congr K _ (fun k => S L (fun x => S L (fun y => mat Q i x y * (c k x * c k y)))) (fun k _ => by
    apply S_congr; intro x hx; rw [m_apply L hL Is Q hQ i hi (c k) x hx, ← S_mul]; apply S_congr; intro y _; grind), S_comm]
  apply S_congr; intro x _; rw [S_comm]; apply S_congr; intro y _; rw [S_mul]
/-- The tables of pairs of the filling state: twice t² times the plain table plus 2 t times the combination -/
theorem dens_eq [DecidableEq ι] (hIs : Is.Nodup) (t : R) (l : ι → R) (gs : List R)
    (hg : S gs (fun γ => γ * γ) = t * t - S Is (fun i => l i * l i)) (x y : δ) (hx : x ∈ L) (hy : y ∈ L) :
    S (mixL L gs) (fun k => mixT Q Is t l k x * mixT Q Is t l k y) = 2 * (t * t) * dl y x + 2 * t * S Is (fun i => l i * mat Q i x y) := by
  simp only [mixL]; rw [S_append, S_map, S_flat]
  have p2 : S gs (fun γ => S L (fun d => mixT Q Is t l (some γ, d) x * mixT Q Is t l (some γ, d) y)) = (t * t - S Is (fun i => l i * l i)) * dl y x := by
    rw [← hg, S_mul_r_aux]; apply S_congr; intro γ _
    simp only [mixT]; rw [← dl_dl L hL x y hx hy, ← S_mul]; apply S_congr; intro d _; grind
  have p1 : S L (fun d => mixT Q Is t l (none, d) x * mixT Q Is t l (none, d) y) =
      t * t * dl y x + 2 * t * S Is (fun i => l i * mat Q i x y) + S Is (fun i => l i * l i) * dl y x := by
    simp only [mixT, col]
    have a1 : S L (fun d => (t * dl d x) * (t * dl d y)) = t * t * dl y x := by
      rw [← dl_dl L hL x y hx hy, ← S_mul]; apply S_congr; intro d _; grind
    have a2 : S L (fun d => (t * dl d x) * S Is (fun j => l j * mat Q j y d)) = t * S Is (fun i => l i * mat Q i x y) := by
      rw [S_congr L _ (fun d => (t * S Is (fun j => l j * mat Q j y d)) * dl x d) (fun d _ => by simp only [dl]; by_cases h : x = d <;> simp [h] <;> grind)]
      rw [dl_pick L hL x hx (fun d => t * S Is (fun j => l j * mat Q j y d))]; congr 1
      apply S_congr; intro j hj; rw [m_symm L hL Is Q hQ j hj y x hy hx]
    have a3 : S L (fun d => S Is (fun i => l i * mat Q i x d) * (t * dl d y)) = t * S Is (fun i => l i * mat Q i x y) := by
      rw [S_congr L _ (fun d => (t * S Is (fun i => l i * mat Q i x d)) * dl y d) (fun d _ => by simp only [dl]; by_cases h : y = d <;> simp [h] <;> grind)]
      rw [dl_pick L hL y hy (fun d => t * S Is (fun i => l i * mat Q i x d))]
    have a4 : S L (fun d => S Is (fun i => l i * mat Q i x d) * S Is (fun j => l j * mat Q j y d)) = S Is (fun i => l i * l i) * dl y x := by
      rw [← pair_sum L hL Is Q hQ hIs l x y hx hy]
      rw [S_congr L _ (fun d => S Is (fun i => S Is (fun j => l i * l j * (mat Q i x d * mat Q j d y)))) (fun d hd => by
        rw [S_prod]; apply S_congr; intro i _; apply S_congr; intro j hj; rw [m_symm L hL Is Q hQ j hj y d hy hd]; grind), S_comm]
      apply S_congr; intro i _; rw [S_comm]; apply S_congr; intro j _; rw [S_mul]
    rw [S_congr L _ (fun d => ((t * dl d x) * (t * dl d y) + (t * dl d x) * S Is (fun j => l j * mat Q j y d)) +
        (S Is (fun i => l i * mat Q i x d) * (t * dl d y) + S Is (fun i => l i * mat Q i x d) * S Is (fun j => l j * mat Q j y d))) (fun d _ => by grind)]
    rw [S_add, S_add, S_add, a1, a2, a3, a4]; grind
  rw [p1, p2]; grind
/-- **Every point of the ball is a state, up to a factor** (ball_full). With at least two questions every two other, for any whole t > 0 and
leans l whose squares fall short of t² by a sum of squares (one square over the real numbers, four over the fractions), the state
made of the columns of t + Σ l i Q i and of plain tables of those weights has whole 2 t N · t and leans 2 t N · l i, where N
is the number of cases; with t > 0 and at least one case that factor is above zero, so the state is at the point (t, l), up to that factor -/
theorem ball_full [DecidableEq ι] (hIs : Is.Nodup) (two : ∃ a b, a ∈ Is ∧ b ∈ Is ∧ a ≠ b) (t : R) (l : ι → R) (gs : List R)
    (hg : S gs (fun γ => γ * γ) = t * t - S Is (fun i => l i * l i)) :
    whole L (mixL L gs) (mixT Q Is t l) = (2 * t * S L (fun _ => (1 : R))) * t ∧
    (∀ k, k ∈ Is → lean L Q (mixL L gs) (mixT Q Is t l) k = (2 * t * S L (fun _ => (1 : R))) * l k) ∧
    (0 < t → L ≠ [] → 0 < 2 * t * S L (fun _ => (1 : R))) := by
  have pos : 0 < t → L ≠ [] → 0 < 2 * t * S L (fun _ => (1 : R)) := by
    intro ht hL0
    cases L with
    | nil => exact absurd rfl hL0
    | cons x L' =>
      simp only [S]
      have := S_nonneg L' (fun _ => (1 : R)) (fun _ _ => Std.le_of_lt OrderedRing.zero_lt_one)
      have h1 := OrderedRing.zero_lt_one (R := R)
      have p : (0 : R) < 1 + S L' (fun _ => (1 : R)) := by grind
      have := OrderedRing.mul_pos (show (0 : R) < 2 * t by grind) p; grind
  suffices main : whole L (mixL L gs) (mixT Q Is t l) = (2 * t * S L (fun _ => (1 : R))) * t ∧
      ∀ k, k ∈ Is → lean L Q (mixL L gs) (mixT Q Is t l) k = (2 * t * S L (fun _ => (1 : R))) * l k from ⟨main.1, main.2, pos⟩
  obtain ⟨a, b, ha, hb, hab⟩ := two
  have trz : ∀ i, i ∈ Is → S L (fun x => mat Q i x x) = 0 := by
    intro i hi
    by_cases e : i = a
    · exact tr_zero L hL Is Q hQ i b hi hb (by rw [e]; exact hab)
    · exact tr_zero L hL Is Q hQ i a hi ha e
  constructor
  · rw [density_whole, S_congr L _ _ (fun x hx => dens_eq L hL Is Q hQ hIs t l gs hg x x hx hx)]
    rw [S_add, S_mul, S_mul]
    rw [S_congr L (fun x => dl x x) (fun _ => (1 : R)) (fun x _ => by simp [dl])]
    rw [S_comm L Is (fun x i => l i * mat Q i x x)]
    rw [S_congr Is _ (fun _ => 0) (fun i hi => by rw [S_mul, trz i hi]; grind), S_zero]; grind
  · intro k hk
    rw [density_lean L hL Is Q hQ k hk]
    rw [S_congr L _ (fun x => S L (fun y => mat Q k x y * (2 * (t * t) * dl y x + 2 * t * S Is (fun i => l i * mat Q i x y)))) (fun x hx => by
      apply S_congr; intro y hy; rw [dens_eq L hL Is Q hQ hIs t l gs hg x y hx hy])]
    rw [S_congr L _ (fun x => 2 * (t * t) * S L (fun y => mat Q k x y * dl y x) + 2 * t * S Is (fun i => l i * S L (fun y => mat Q k x y * mat Q i x y))) (fun x _ => by
      rw [S_congr L _ (fun y => 2 * (t * t) * (mat Q k x y * dl y x) + 2 * t * S Is (fun i => l i * (mat Q k x y * mat Q i x y))) (fun y _ => by
        have hs : S Is (fun i => l i * (mat Q k x y * mat Q i x y)) = mat Q k x y * S Is (fun i => l i * mat Q i x y) := by
          rw [← S_mul]; apply S_congr; intro i _; grind
        rw [hs]; grind)]
      rw [S_add, S_mul, S_mul, S_comm L Is]; congr 2; apply S_congr; intro i _; rw [S_mul])]
    rw [S_add, S_mul, S_mul]
    rw [S_congr L (fun x => S L (fun y => mat Q k x y * dl y x)) (fun x => mat Q k x x) (fun x hx => by
      rw [S_congr L _ (fun y => mat Q k x y * dl x y) (fun y _ => by simp only [dl]; by_cases h : y = x <;> simp [h] <;> grind)]
      exact dl_pick L hL x hx (fun y => mat Q k x y)), trz k hk]
    rw [S_comm L Is (fun x i => l i * S L (fun y => mat Q k x y * mat Q i x y))]
    rw [S_congr Is _ (fun i => l i * (if k = i then S L (fun _ => (1 : R)) else 0)) (fun i hi => by rw [S_mul, tr_pair L hL Is Q hQ k i hk hi] <;> grind)]
    rw [S_only Is hIs _ k hk (fun i _ hne => by simp [Ne.symm hne] <;> grind)]; simp; grind
/-! Step 15 for many questions: pushes and turns keep the form. -/
theorem Q_lin (i : ι) (hi : i ∈ Is) (a b : R) (g h : δ → R) (x : δ) (hx : x ∈ L) :
    Q i (fun y => a * g y + b * h y) x = a * Q i g x + b * Q i h x := by
  rw [m_apply L hL Is Q hQ i hi _ x hx, m_apply L hL Is Q hQ i hi g x hx, m_apply L hL Is Q hQ i hi h x hx, ← S_mul, ← S_mul, ← S_add]
  apply S_congr; intro y _; grind
theorem Q_congr (i : ι) (hi : i ∈ Is) (g h : δ → R) (e : ∀ y, y ∈ L → g y = h y) (x : δ) (hx : x ∈ L) : Q i g x = Q i h x := by
  rw [m_apply L hL Is Q hQ i hi g x hx, m_apply L hL Is Q hQ i hi h x hx]; apply S_congr; intro y hy; rw [e y hy]
theorem push_parts (c : ι) (hc : c ∈ Is) (a b : R) (g : δ → R) :
    ip L (pushQ Q c a b g) (pushQ Q c a b g) = (a * a + b * b) * ip L g g + 2 * a * b * ip L g (Q c g) ∧
    ip L (pushQ Q c a b g) (Q c (pushQ Q c a b g)) = (a * a + b * b) * ip L g (Q c g) + 2 * a * b * ip L g g ∧
    ∀ d, d ∈ Is → d ≠ c → ip L (pushQ Q c a b g) (Q d (pushQ Q c a b g)) = (a * a - b * b) * ip L g (Q d g) := by
  have cc : ip L (Q c g) (Q c g) = ip L g g := by rw [hQ.symm c hc]; exact ip_congr2 L g _ g (fun y hy => hQ.sq c hc g y hy)
  have cg : ip L (Q c g) g = ip L g (Q c g) := ip_comm L _ _
  refine ⟨?_, ?_, ?_⟩
  · unfold pushQ; rw [ip_lin L, cc, cg]; grind
  · rw [ip_congr2 L _ _ (fun x => a * Q c g x + b * g x) (fun x hx => by
      unfold pushQ; rw [Q_lin L hL Is Q hQ c hc a b g (Q c g) x hx, hQ.sq c hc g x hx])]
    unfold pushQ; rw [ip_lin L, cc, cg]; grind
  · intro d hd hne
    rw [ip_congr2 L _ _ (fun x => a * Q d g x + b * Q d (Q c g) x) (fun x hx => by unfold pushQ; rw [Q_lin L hL Is Q hQ d hd a b g (Q c g) x hx])]
    unfold pushQ; rw [ip_lin L]
    have e1 : ip L g (Q d (Q c g)) + ip L (Q c g) (Q d g) = 0 := by
      rw [hQ.symm c hc]; unfold ip; rw [← S_add]
      rw [S_congr L _ (fun _ => 0) (fun x hx => by rw [hQ.other c d hc hd (Ne.symm hne) g x hx]; grind)]; exact S_zero L
    have e2 : ip L (Q c g) (Q d (Q c g)) = - ip L g (Q d g) := by
      rw [hQ.symm c hc]
      have : ip L g (Q c (Q d (Q c g))) = - ip L g (Q d (Q c (Q c g))) := by
        unfold ip; rw [show (- S L (fun x => g x * Q d (Q c (Q c g)) x)) = S L (fun x => (-1) * (g x * Q d (Q c (Q c g)) x)) by rw [S_mul]; grind]
        apply S_congr; intro x hx; rw [hQ.other c d hc hd (Ne.symm hne) (Q c g) x hx]; grind
      rw [this, ← hQ.symm d hd, ip_comm]
      have hh : ip L (Q c (Q c g)) (Q d g) = ip L g (Q d g) := by unfold ip; apply S_congr; intro y hy; rw [hQ.sq c hc g y hy]
      rw [hh]
    rw [e2]; grind
theorem Q_neg (i : ι) (hi : i ∈ Is) (h : δ → R) (x : δ) (hx : x ∈ L) : Q i (fun y => - h y) x = - Q i h x := by
  rw [m_apply L hL Is Q hQ i hi _ x hx, m_apply L hL Is Q hQ i hi h x hx]
  rw [show (- S L (fun y => mat Q i x y * h y)) = S L (fun y => (-1) * (mat Q i x y * h y)) by rw [S_mul]; grind]
  apply S_congr; intro y _; grind
/-- Q i (Q j h) = - Q j (Q i h) as tables on L, also after a further question k -/
theorem other_after (i j k : ι) (hi : i ∈ Is) (hj : j ∈ Is) (hk : k ∈ Is) (hne : i ≠ j) (h : δ → R) (x : δ) (hx : x ∈ L) :
    Q k (Q i (Q j h)) x = - Q k (Q j (Q i h)) x := by
  rw [← Q_neg L hL Is Q hQ k hk _ x hx]
  exact Q_congr L hL Is Q hQ k hk _ _ (fun y hy => hQ.other i j hi hj hne h y hy) x hx
theorem sq_after (i k : ι) (hi : i ∈ Is) (hk : k ∈ Is) (h : δ → R) (x : δ) (hx : x ∈ L) : Q k (Q i (Q i h)) x = Q k h x :=
  Q_congr L hL Is Q hQ k hk _ _ (fun y hy => hQ.sq i hi h y hy) x hx
theorem turn_parts (c d : ι) (hc : c ∈ Is) (hd : d ∈ Is) (hcd : c ≠ d) (p q : R) (g : δ → R) :
    ip L (turnQ Q c d p q g) (turnQ Q c d p q g) = (p * p + q * q) * ip L g g ∧
    ip L (turnQ Q c d p q g) (Q c (turnQ Q c d p q g)) = (p * p - q * q) * ip L g (Q c g) + 2 * p * q * ip L g (Q d g) ∧
    ip L (turnQ Q c d p q g) (Q d (turnQ Q c d p q g)) = (p * p - q * q) * ip L g (Q d g) - 2 * p * q * ip L g (Q c g) ∧
    ∀ e, e ∈ Is → e ≠ c → e ≠ d → ip L (turnQ Q c d p q g) (Q e (turnQ Q c d p q g)) = (p * p + q * q) * ip L g (Q e g) := by
  let u := Q c (Q d g)
  have neg_ip : ∀ (w a b : δ → R), (∀ y, y ∈ L → b y = - a y) → ip L w b = - ip L w a := by
    intro w a b e; unfold ip
    rw [show (- S L (fun y => w y * a y)) = S L (fun y => (-1) * (w y * a y)) by rw [S_mul]; grind]
    apply S_congr; intro y hy; rw [e y hy]; grind
  have F1 : ip L g u = 0 := by
    have a : ip L g u = ip L (Q c g) (Q d g) := (hQ.symm c hc g (Q d g)).symm
    have b : ip L (Q c g) (Q d g) = ip L (Q d (Q c g)) g := (hQ.symm d hd (Q c g) g).symm
    have c' : ip L (Q d (Q c g)) g = ip L g (Q d (Q c g)) := ip_comm L _ _
    have d' : ip L g (Q d (Q c g)) = - ip L g u := neg_ip g u _ (fun y hy => hQ.other d c hd hc (Ne.symm hcd) g y hy)
    apply two_cancel; grind
  have F2 : ip L u u = ip L g g := by
    show ip L (Q c (Q d g)) (Q c (Q d g)) = _
    rw [hQ.symm c hc, ip_congr2 L _ _ (Q d g) (fun y hy => hQ.sq c hc _ y hy), hQ.symm d hd]
    exact ip_congr2 L _ _ g (fun y hy => hQ.sq d hd g y hy)
  have uc : ip L u (Q c g) = ip L g (Q d g) := by
    show ip L (Q c (Q d g)) (Q c g) = _
    rw [hQ.symm c hc, ip_congr2 L _ _ g (fun y hy => hQ.sq c hc g y hy), ip_comm]
  have ud : ip L u (Q d g) = - ip L g (Q c g) := by
    have a : ip L u (Q d g) = ip L (Q d g) (Q c (Q d g)) := hQ.symm c hc (Q d g) (Q d g)
    have b : ip L (Q d g) (Q c (Q d g)) = ip L g (Q d (Q c (Q d g))) := hQ.symm d hd g (Q c (Q d g))
    have c' : ip L g (Q d (Q c (Q d g))) = - ip L g (Q c g) :=
      neg_ip g (Q c g) _ (fun y hy => by rw [hQ.other d c hd hc (Ne.symm hcd) (Q d g) y hy, sq_after L hL Is Q hQ d c hd hc g y hy])
    rw [a, b, c']
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold turnQ; rw [ip_lin L]; show _ * ip L g g + _ * ip L g u + _ * ip L u g + _ * ip L u u = _
    rw [ip_comm L u g, F1, F2]; grind
  · rw [ip_congr2 L _ _ (fun x => p * Q c g x + q * Q d g x) (fun x hx => by
      unfold turnQ; rw [Q_lin L hL Is Q hQ c hc p q g _ x hx, hQ.sq c hc _ x hx])]
    unfold turnQ; rw [ip_lin L]; show _ * ip L g (Q c g) + _ * ip L g (Q d g) + _ * ip L u (Q c g) + _ * ip L u (Q d g) = _
    rw [uc, ud]; grind
  · rw [ip_congr2 L _ _ (fun x => p * Q d g x + (-q) * Q c g x) (fun x hx => by
      unfold turnQ; rw [Q_lin L hL Is Q hQ d hd p q g _ x hx, hQ.other d c hd hc (Ne.symm hcd) (Q d g) x hx,
        sq_after L hL Is Q hQ d c hd hc g x hx]; grind)]
    unfold turnQ; rw [ip_lin L]; show _ * ip L g (Q d g) + _ * ip L g (Q c g) + _ * ip L u (Q d g) + _ * ip L u (Q c g) = _
    rw [uc, ud]; grind
  · intro e he hec hed
    rw [ip_congr2 L _ _ (fun x => p * Q e g x + q * Q e u x) (fun x hx => by unfold turnQ; rw [Q_lin L hL Is Q hQ e he p q g _ x hx])]
    unfold turnQ; rw [ip_lin L]; show _ * ip L g (Q e g) + _ * ip L g (Q e u) + _ * ip L u (Q e g) + _ * ip L u (Q e u) = _
    have X0 : ip L g (Q e u) = 0 := by
      have a : ip L g (Q e u) = - ip L g (Q c (Q e (Q d g))) :=
        neg_ip g _ _ (fun y hy => hQ.other e c he hc hec (Q d g) y hy)
      have b : ip L g (Q c (Q e (Q d g))) = ip L (Q c g) (Q e (Q d g)) := (hQ.symm c hc g (Q e (Q d g))).symm
      have c' : ip L (Q c g) (Q e (Q d g)) = ip L (Q e (Q c g)) (Q d g) := (hQ.symm e he (Q c g) (Q d g)).symm
      have d' : ip L (Q e (Q c g)) (Q d g) = ip L (Q d (Q e (Q c g))) g := (hQ.symm d hd (Q e (Q c g)) g).symm
      have e' : ip L (Q d (Q e (Q c g))) g = ip L g (Q e u) := by
        rw [ip_comm]; apply ip_congr2; intro y hy
        rw [hQ.other d e hd he (Ne.symm hed) (Q c g) y hy, other_after L hL Is Q hQ d c e hd hc he (Ne.symm hcd) g y hy]; grind
      apply two_cancel; grind
    have Y : ip L u (Q e u) = ip L g (Q e g) := by
      have a : ip L u (Q e u) = ip L (Q d g) (Q c (Q e (Q c (Q d g)))) := hQ.symm c hc (Q d g) (Q e (Q c (Q d g)))
      have b : ip L (Q d g) (Q c (Q e (Q c (Q d g)))) = - ip L (Q d g) (Q e (Q d g)) :=
        neg_ip (Q d g) _ _ (fun y hy => by rw [hQ.other c e hc he (Ne.symm hec) (Q c (Q d g)) y hy, sq_after L hL Is Q hQ c e hc he (Q d g) y hy])
      have c' : ip L (Q d g) (Q e (Q d g)) = ip L g (Q d (Q e (Q d g))) := hQ.symm d hd g (Q e (Q d g))
      have d' : ip L g (Q d (Q e (Q d g))) = - ip L g (Q e g) :=
        neg_ip g _ _ (fun y hy => by rw [hQ.other d e hd he (Ne.symm hed) (Q d g) y hy, sq_after L hL Is Q hQ d e hd he g y hy])
      rw [a, b, c', d']; grind
    have ue : ip L u (Q e g) = ip L g (Q e u) := by rw [← hQ.symm e he, ip_comm]
    rw [ue, X0, Y]; grind
/-- **Evidence keeps the form, for many questions** (push_form): pushing two states along c, by the same step a + b c,
multiplies their form by (a² - b²)² -/
theorem push_form [DecidableEq ι] (hIs : Is.Nodup) (c : ι) (hc : c ∈ Is) (a b : R) {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R)
    (ss2 : List σ2) (f2 : σ2 → δ → R) :
    form L Q Is ss1 (fun s => pushQ Q c a b (f1 s)) ss2 (fun s => pushQ Q c a b (f2 s)) = (a * a - b * b) * (a * a - b * b) * form L Q Is ss1 f1 ss2 f2 := by
  have W : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R), whole L ss (fun s => pushQ Q c a b (f s)) =
      (a * a + b * b) * whole L ss f + 2 * a * b * lean L Q ss f c := by
    intro σ ss f; unfold whole lean
    rw [S_congr ss _ _ (fun s _ => (push_parts L hL Is Q hQ c hc a b (f s)).1), S_add, S_mul, S_mul]
  have Lc : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R), lean L Q ss (fun s => pushQ Q c a b (f s)) c =
      (a * a + b * b) * lean L Q ss f c + 2 * a * b * whole L ss f := by
    intro σ ss f; unfold whole lean
    rw [S_congr ss _ _ (fun s _ => (push_parts L hL Is Q hQ c hc a b (f s)).2.1), S_add, S_mul, S_mul]
  have Ld : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R) (d : ι), d ∈ Is → d ≠ c → lean L Q ss (fun s => pushQ Q c a b (f s)) d =
      (a * a - b * b) * lean L Q ss f d := by
    intro σ ss f d hd hne; unfold lean
    rw [S_congr ss _ _ (fun s _ => (push_parts L hL Is Q hQ c hc a b (f s)).2.2 d hd hne), S_mul]
  unfold form
  rw [S_split Is hIs _ c hc, S_split Is hIs (fun i => lean L Q ss1 f1 i * lean L Q ss2 f2 i) c hc]
  rw [S_congr Is (fun i => if i = c then 0 else lean L Q ss1 (fun s => pushQ Q c a b (f1 s)) i * lean L Q ss2 (fun s => pushQ Q c a b (f2 s)) i)
    (fun i => (a * a - b * b) * (a * a - b * b) * (if i = c then 0 else lean L Q ss1 f1 i * lean L Q ss2 f2 i)) (fun i hi => by
      by_cases h : i = c
      · simp [h]; grind
      · simp only [h, ite_false]; rw [Ld ss1 f1 i hi h, Ld ss2 f2 i hi h]; grind), S_mul]
  rw [W ss1 f1, W ss2 f2, Lc ss1 f1, Lc ss2 f2]; grind
/-- **A turn keeps the form, for many questions** (turn_form): turning two states in the plane of c and d, by the same step
p + q c d, multiplies their form by (p² + q²)² -/
theorem turn_form [DecidableEq ι] (hIs : Is.Nodup) (c d : ι) (hc : c ∈ Is) (hd : d ∈ Is) (hcd : c ≠ d) (p q : R)
    {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R) (ss2 : List σ2) (f2 : σ2 → δ → R) :
    form L Q Is ss1 (fun s => turnQ Q c d p q (f1 s)) ss2 (fun s => turnQ Q c d p q (f2 s)) =
      (p * p + q * q) * (p * p + q * q) * form L Q Is ss1 f1 ss2 f2 := by
  have TP := fun g => turn_parts L hL Is Q hQ c d hc hd hcd p q g
  have W : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R), whole L ss (fun s => turnQ Q c d p q (f s)) = (p * p + q * q) * whole L ss f := by
    intro σ ss f; unfold whole; rw [S_congr ss _ _ (fun s _ => (TP (f s)).1), S_mul]
  have Lc : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R), lean L Q ss (fun s => turnQ Q c d p q (f s)) c =
      (p * p - q * q) * lean L Q ss f c + 2 * p * q * lean L Q ss f d := by
    intro σ ss f; unfold lean; rw [S_congr ss _ _ (fun s _ => (TP (f s)).2.1), S_add, S_mul, S_mul]
  have Ld : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R), lean L Q ss (fun s => turnQ Q c d p q (f s)) d =
      (p * p - q * q) * lean L Q ss f d - 2 * p * q * lean L Q ss f c := by
    intro σ ss f; unfold lean
    rw [S_congr ss _ (fun s => (p * p - q * q) * ip L (f s) (Q d (f s)) + (- (2 * p * q)) * ip L (f s) (Q c (f s))) (fun s _ => by rw [(TP (f s)).2.2.1]; grind),
      S_add, S_mul, S_mul]; grind
  have Le : ∀ {σ : Type} (ss : List σ) (f : σ → δ → R) (e : ι), e ∈ Is → e ≠ c → e ≠ d →
      lean L Q ss (fun s => turnQ Q c d p q (f s)) e = (p * p + q * q) * lean L Q ss f e := by
    intro σ ss f e he h1 h2; unfold lean; rw [S_congr ss _ _ (fun s _ => (TP (f s)).2.2.2 e he h1 h2), S_mul]
  unfold form
  rw [S_split2 Is hIs _ c d hc hd hcd, S_split2 Is hIs (fun i => lean L Q ss1 f1 i * lean L Q ss2 f2 i) c d hc hd hcd]
  rw [S_congr Is (fun i => if i = c ∨ i = d then 0 else lean L Q ss1 (fun s => turnQ Q c d p q (f1 s)) i * lean L Q ss2 (fun s => turnQ Q c d p q (f2 s)) i)
    (fun i => (p * p + q * q) * (p * p + q * q) * (if i = c ∨ i = d then 0 else lean L Q ss1 f1 i * lean L Q ss2 f2 i)) (fun i hi => by
      by_cases h : i = c ∨ i = d
      · simp only [h, ite_true]; grind
      · simp only [h, ite_false]
        have h1 : i ≠ c := fun e => h (Or.inl e); have h2 : i ≠ d := fun e => h (Or.inr e)
        rw [Le ss1 f1 i hi h1 h2, Le ss2 f2 i hi h1 h2]; grind), S_mul]
  rw [W ss1 f1, W ss2 f2, Lc ss1 f1, Lc ss2 f2, Ld ss1 f1, Ld ss2 f2]; grind
/-! Step 16 for many questions: a state and its copy. -/
/-- A question done on the first of two copies and another on the second, as a step on tables of pairs -/
def dbl (i j : ι) (F : δ × δ → R) : δ × δ → R :=
  fun p => S L (fun x' => S L (fun y' => mat Q i p.1 x' * mat Q j p.2 y' * F (x', y')))
theorem lean_tens (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) (f g : δ → R) :
    ip (prodL L L) (tens f g) (dbl L Q i j (tens f g)) = ip L f (Q i f) * ip L g (Q j g) := by
  unfold ip; rw [S_pairs, S_prod]; apply S_congr; intro x hx; apply S_congr; intro y hy
  rw [m_apply L hL Is Q hQ i hi f x hx, m_apply L hL Is Q hQ j hj g y hy]
  simp only [tens, dbl]
  rw [show f x * S L (fun x' => mat Q i x x' * f x') * (g y * S L (fun y' => mat Q j y y' * g y')) =
    f x * g y * (S L (fun x' => mat Q i x x' * f x') * S L (fun y' => mat Q j y y' * g y')) by grind, S_prod]
  congr 1; apply S_congr; intro x' _; apply S_congr; intro y' _; grind
/-- Two doubled steps, one after the other, as tables of numbers -/
theorem dbl_dbl (i i' j j' : ι) (F : δ × δ → R) (x y : δ) :
    dbl L Q i i' (dbl L Q j j' F) (x, y) =
      S L (fun x'' => S L (fun y'' => S L (fun x' => mat Q i x x' * mat Q j x' x'') * S L (fun y' => mat Q i' y y' * mat Q j' y' y'') * F (x'', y''))) := by
  unfold dbl
  rw [S_congr L _ (fun x' => S L (fun y' => S L (fun x'' => S L (fun y'' => mat Q i x x' * mat Q i' y y' * (mat Q j x' x'' * mat Q j' y' y'' * F (x'', y'')))))) (fun x' _ => by
    apply S_congr; intro y' _; rw [← S_mul]; apply S_congr; intro x'' _; rw [← S_mul])]
  rw [S4_perm]; apply S_congr; intro x'' _; apply S_congr; intro y'' _
  rw [S_prod, S_mul_r_aux]; apply S_congr; intro x' _; rw [S_mul_r_aux]; apply S_congr; intro y' _; grind
/-- **A doubled question, done twice, is the plain table** (dbl_sq) -/
theorem dbl_sq (i : ι) (hi : i ∈ Is) (F : δ × δ → R) (x y : δ) (hx : x ∈ L) (hy : y ∈ L) :
    dbl L Q i i (dbl L Q i i F) (x, y) = F (x, y) := by
  rw [dbl_dbl L hL Is Q hQ]
  rw [S_congr L _ (fun x'' => S L (fun y'' => F (x'', y'') * dl y y'' * dl x x'')) (fun x'' hx'' => by
    apply S_congr; intro y'' hy''; rw [m_sq L hL Is Q hQ i hi x x'' hx hx'', m_sq L hL Is Q hQ i hi y y'' hy hy'']
    simp only [dl]; by_cases h1 : x = x'' <;> by_cases h2 : y = y'' <;> simp [h1, h2, eq_comm] <;> grind)]
  rw [S_congr L _ (fun x'' => F (x'', y) * dl x x'') (fun x'' _ => by
    rw [← dl_pick L hL y hy (fun y'' => F (x'', y''))]; rw [S_mul_r_aux])]
  exact dl_pick L hL x hx (fun x'' => F (x'', y))
/-- **The doubled questions commute** (dbl_commute): the originals are every two other, so their doubles, the same question
asked of a state and of its copy, commute in pairs -/
theorem dbl_commute (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) (F : δ × δ → R) (x y : δ) (hx : x ∈ L) (hy : y ∈ L) :
    dbl L Q i i (dbl L Q j j F) (x, y) = dbl L Q j j (dbl L Q i i F) (x, y) := by
  by_cases e : i = j
  · rw [e]
  rw [dbl_dbl L hL Is Q hQ, dbl_dbl L hL Is Q hQ]
  apply S_congr; intro x'' hx''; apply S_congr; intro y'' hy''
  rw [m_other L hL Is Q hQ i j hi hj e x x'' hx hx'', m_other L hL Is Q hQ i j hi hj e y y'' hy hy'']; grind
/-- **A doubled question is symmetric** (dbl_symm) -/
theorem dbl_symm (i : ι) (hi : i ∈ Is) (F G : δ × δ → R) :
    ip (prodL L L) (dbl L Q i i F) G = ip (prodL L L) F (dbl L Q i i G) := by
  unfold ip dbl; rw [S_pairs, S_pairs]
  rw [S_congr L _ (fun x => S L (fun y => S L (fun x' => S L (fun y' => mat Q i x x' * mat Q i y y' * F (x', y') * G (x, y))))) (fun x _ => by
    apply S_congr; intro y _; rw [S_mul_r_aux]; apply S_congr; intro x' _; rw [S_mul_r_aux])]
  rw [S4_perm]; apply S_congr; intro x' hx'; apply S_congr; intro y' hy'
  rw [← S_mul]; apply S_congr; intro x hx; rw [← S_mul]; apply S_congr; intro y hy
  rw [m_symm L hL Is Q hQ i hi x x' hx hx', m_symm L hL Is Q hQ i hi y y' hy hy']; grind
/-- **Leans multiply** (wear, step 16): for two independent states side by side, the lean on question i of the first and j of
the second is the product of their leans -/
theorem wear (i j : ι) (hi : i ∈ Is) (hj : j ∈ Is) {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R) (ss2 : List σ2) (f2 : σ2 → δ → R) :
    lean (prodL L L) (fun ij : ι × ι => dbl L Q ij.1 ij.2) (prodL ss1 ss2) (fun p => tens (f1 p.1) (f2 p.2)) (i, j) =
      lean L Q ss1 f1 i * lean L Q ss2 f2 j := by
  unfold lean; rw [S_pairs, S_prod]; apply S_congr; intro s _; apply S_congr; intro s' _
  exact lean_tens L hL Is Q hQ i j hi hj (f1 s) (f2 s')
end Mat
/-- The whole of two states side by side is the product of the wholes -/
theorem whole_copy (L : List δ) {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R) (ss2 : List σ2) (f2 : σ2 → δ → R) :
    whole (prodL L L) (prodL ss1 ss2) (fun p => tens (f1 p.1) (f2 p.2)) = whole L ss1 f1 * whole L ss2 f2 := by
  unfold whole; rw [S_pairs, S_prod]; apply S_congr; intro s _; apply S_congr; intro s' _; exact whole_tens L (f1 s) (f2 s')
section Mat2
variable [DecidableEq δ] (L : List δ) (hL : L.Nodup) (Is : List ι) (Q : ι → (δ → R) → (δ → R)) (hQ : Questions L Is Q)
include hL hQ
/-- **The gap, read on the state and its copy** (copy_gap, step 16): put the state and an independent copy side by side. The
gap is the whole of the two less their leans on the doubled questions (a corollary of wear and whole_copy). For one question
c the whole less the lean on c c is step 16's count of pairs that differ, doubled (not written out here); with two or more
questions it is not a count of pairs that differ -/
theorem copy_gap {σ : Type} (ss : List σ) (f : σ → δ → R) :
    form L Q Is ss f ss f = whole (prodL L L) (prodL ss ss) (fun p => tens (f p.1) (f p.2)) -
      S Is (fun i => lean (prodL L L) (fun ij : ι × ι => dbl L Q ij.1 ij.2) (prodL ss ss) (fun p => tens (f p.1) (f p.2)) (i, i)) := by
  unfold form; rw [whole_copy]; congr 1; apply S_congr; intro i hi; rw [wear L hL Is Q hQ i i hi hi]
end Mat2
/-! Step 16 for many questions: the gap is zero when forced on one question of the span (and, over a field, only then), greatest
when balanced. -/
/-- **Forced on a question of the span closes the gap** (forced_closes): if a state is forced on the combination of the set
with amounts a, a sum of squares one (its table then squares to the plain table, pair_sum), the gap is zero; forced on the
other answer (lean = - whole) is the same with - a -/
theorem forced_closes [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R)) (hQ : Questions L Is Q)
    {σ : Type} (ss : List σ) (f : σ → δ → R) (a : ι → R) (ha : S Is (fun i => a i * a i) = 1)
    (hf : S Is (fun i => a i * lean L Q ss f i) = whole L ss f) :
    form L Q Is ss f ss f = 0 := by
  unfold form
  have up := cone_many L Is hIs Q hQ ss f
  have cs := cs_sum Is (fun i => a i * lean L Q ss f i) (fun i => a i * a i) (fun i => lean L Q ss f i * lean L Q ss f i)
    (fun i _ => sq_nn _) (fun i _ => sq_nn _) (fun i _ => by grind)
  rw [hf, ha] at cs
  grind
/-- **The gap is greatest exactly when balanced** (gap_max_balanced): the gap is the whole squared exactly when every lean
along the set is zero -/
theorem gap_max_balanced {σ : Type} (L : List δ) (Is : List ι) (Q : ι → (δ → R) → (δ → R)) (ss : List σ) (f : σ → δ → R) :
    form L Q Is ss f ss f = whole L ss f * whole L ss f ↔ ∀ i, i ∈ Is → lean L Q ss f i = 0 := by
  unfold form
  constructor
  · intro h i hi
    have z : S Is (fun i => lean L Q ss f i * lean L Q ss f i) = 0 := by grind
    have t := S_term Is (fun i => lean L Q ss f i * lean L Q ss f i) (fun i _ => sq_nn _) i hi
    rw [z] at t; exact sq_zero _ t
  · intro h
    rw [S_congr Is _ (fun _ => 0) (fun i hi => by rw [h i hi]; grind), S_zero]; grind
/-- **On three wires the five-way ball is full** (five_axes_full): every point of it with t > 0 whose squares fall short of t²
by a sum of squares is a state, up to the factor 2 t N (N the eight cases), above zero -/
theorem five_axes_full (t : R) (l : Fin 5 → R) (gs : List R)
    (hg : S gs (fun γ => γ * γ) = t * t - S [0, 1, 2, 3, 4] (fun i => l i * l i)) :
    whole cases3 (mixL cases3 gs) (mixT axis [0, 1, 2, 3, 4] t l) = (2 * t * S cases3 (fun _ => (1 : R))) * t ∧
    (∀ k, k ∈ [0, 1, 2, 3, 4] → lean cases3 axis (mixL cases3 gs) (mixT axis [0, 1, 2, 3, 4] t l) k = (2 * t * S cases3 (fun _ => (1 : R))) * l k) ∧
    (0 < t → 0 < 2 * t * S cases3 (fun _ => (1 : R))) :=
  have h := ball_full cases3 (by decide) [0, 1, 2, 3, 4] axis axes_questions (by decide) ⟨0, 1, by decide, by decide, by decide⟩ t l gs hg
  ⟨h.1, h.2.1, fun ht => h.2.2 ht (by decide)⟩
/-- The plain table, alone, is a question -/
theorem plain_is_question (L : List δ) : Questions L [()] (fun (_ : Unit) (g : δ → R) => g) :=
  ⟨fun _ _ _ _ => rfl, fun _ _ _ _ _ => rfl, fun i j hi hj hne => absurd (by cases i; cases j; rfl) hne⟩
/-- **One question can leave the ball not full** (one_plain_not_full): with the plain table as the only question, every
state's lean is its whole, so no state is at the point (t, -t) with t > 0, up to any factor above zero. Two questions every
two other suffice (ball_full), whose construction uses that each question is traceless -/
theorem one_plain_not_full (L : List δ) (ss : List σ) (f : σ → δ → R) (t κ : R) (ht : 0 < t) (hκ : 0 < κ) :
    ¬ (whole L ss f = κ * t ∧ lean L (fun (_ : Unit) (g : δ → R) => g) ss f () = κ * (-t)) := by
  intro ⟨h1, h2⟩
  have : lean L (fun (_ : Unit) (g : δ → R) => g) ss f () = whole L ss f := rfl
  rw [this, h1] at h2
  have := OrderedRing.mul_pos hκ ht; grind
/-- The whole of a state is never below zero, so the ball of cone_many is the part with t ≥ 0 -/
theorem whole_nonneg (L : List δ) (ss : List σ) (f : σ → δ → R) : 0 ≤ whole L ss f :=
  S_nonneg _ _ (fun _ _ => S_nonneg _ _ (fun _ _ => sq_nn _))
section Fld
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
/-- **Over a field, a closed gap gives a combination on which the state's lean is its whole** (gap_zero_forced): if the gap is zero and the whole
is above zero, the amounts lean i / whole have squares adding to one, and the state's lean on that combination is its whole.
Over the whole numbers this can fail: on one wire the table (2, 1) has whole 5, leans 4 and 3, gap zero, and no whole-number
combination with squares adding to one gives lean 5 -/
theorem gap_zero_forced {σ : Type} (L : List δ) (Is : List ι) (Q : ι → (δ → F) → (δ → F)) (ss : List σ) (f : σ → δ → F)
    (h : form L Q Is ss f ss f = 0) (ht : 0 < whole L ss f) :
    S Is (fun i => (lean L Q ss f i * (whole L ss f)⁻¹) * (lean L Q ss f i * (whole L ss f)⁻¹)) = 1 ∧
    S Is (fun i => (lean L Q ss f i * (whole L ss f)⁻¹) * lean L Q ss f i) = whole L ss f := by
  unfold form at h
  have hw : whole L ss f ≠ 0 := fun e => by rw [e] at ht; exact Std.lt_irrefl ht
  have inv := Field.mul_inv_cancel hw
  have A : S Is (fun i => lean L Q ss f i * lean L Q ss f i) = whole L ss f * whole L ss f := by grind
  constructor
  · rw [S_congr Is _ (fun i => ((whole L ss f)⁻¹ * (whole L ss f)⁻¹) * (lean L Q ss f i * lean L Q ss f i)) (fun i _ => by grind), S_mul, A]; grind
  · rw [S_congr Is _ (fun i => (whole L ss f)⁻¹ * (lean L Q ss f i * lean L Q ss f i)) (fun i _ => by grind), S_mul, A]; grind
/-- **Step 18 for many questions: the told, the hidden and the lean add up to one** (record_law). A record splits a state into
branches, one mix for each value v it reads, each with whole t v above zero and leans l v i. With weights w v = t v / t, the
leans before looking d i = l i / t (l, t the sums over the branches), and in each branch ℓ v i = l v i / t v: the lean squared
|d|², what the record tells, told = Σ w v |ℓ v - d|² (the spread of the branches' leans), and what stays hidden, hidden = Σ w v (1 -
|ℓ v|²) (each branch's gap, over its whole squared) add up to one; told ≥ 0, and hidden ≥ 0 by the ball in each branch. So with
r² = |d|² + hidden, every record lies in |d|² ≤ r² ≤ 1: between the cone and the cylinder (their edges: record_edges). The record
must be read jointly with every question of the set (a label on which table of the mix, or a record on other wires); the
leans before looking are those of the branches added up. The adding up to one is algebra; only hidden ≥ 0 uses the
questions -/
theorem record_law [DecidableEq ι] {V σ : Type} (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → F) → (δ → F))
    (hQ : Questions L Is Q) (vs : List V) (ssv : V → List σ) (f : σ → δ → F)
    (hpos : ∀ v, v ∈ vs → 0 < whole L (ssv v) f) (hne : vs ≠ []) :
    let t := S vs (fun v => whole L (ssv v) f)
    let d := fun i => S vs (fun v => lean L Q (ssv v) f i) * t⁻¹
    let w := fun v => whole L (ssv v) f * t⁻¹
    let ℓ := fun v i => lean L Q (ssv v) f i * (whole L (ssv v) f)⁻¹
    let told := S vs (fun v => w v * S Is (fun i => (ℓ v i - d i) * (ℓ v i - d i)))
    let hidden := S vs (fun v => w v * (1 - S Is (fun i => ℓ v i * ℓ v i)))
    S Is (fun i => d i * d i) + told + hidden = 1 ∧ 0 ≤ told ∧ 0 ≤ hidden := by
  intro t d w ℓ told hidden
  have tv0 : ∀ v, v ∈ vs → whole L (ssv v) f ≠ 0 := fun v hv e => by have := hpos v hv; rw [e] at this; exact Std.lt_irrefl this
  have tpos : 0 < t := by
    cases vs with
    | nil => exact absurd rfl hne
    | cons v vs' =>
      show 0 < whole L (ssv v) f + S vs' (fun v => whole L (ssv v) f)
      have := hpos v List.mem_cons_self
      have := S_nonneg vs' (fun v => whole L (ssv v) f) (fun u _ => whole_nonneg L (ssv u) f); grind
  have t0 : t ≠ 0 := fun e => by rw [e] at tpos; exact Std.lt_irrefl tpos
  have it := Field.mul_inv_cancel t0
  have inv_nn : ∀ x : F, 0 < x → 0 ≤ x⁻¹ := by
    intro x hx
    have m := Field.mul_inv_cancel (show x ≠ 0 from fun e => by rw [e] at hx; exact Std.lt_irrefl hx)
    rcases Std.le_total (a := x⁻¹) (b := 0) with c | c
    · have := OrderedRing.mul_le_mul_of_nonneg_left c (Std.le_of_lt hx); have := OrderedRing.zero_lt_one (R := F); grind
    · exact c
  have w0 : ∀ v, v ∈ vs → 0 ≤ w v := fun v hv => OrderedRing.mul_nonneg (whole_nonneg L (ssv v) f) (inv_nn t tpos)
  have wsum : S vs w = 1 := by show S vs (fun v => whole L (ssv v) f * t⁻¹) = 1; rw [S_mul_r_aux.symm]; exact it
  have wl : ∀ i, S vs (fun v => w v * ℓ v i) = d i := by
    intro i; show S vs (fun v => whole L (ssv v) f * t⁻¹ * (lean L Q (ssv v) f i * (whole L (ssv v) f)⁻¹)) = S vs (fun v => lean L Q (ssv v) f i) * t⁻¹
    rw [S_mul_r_aux]; apply S_congr; intro v hv
    have := Field.mul_inv_cancel (tv0 v hv); grind
  -- the told part, opened up
  have toldE : told = S vs (fun v => w v * S Is (fun i => ℓ v i * ℓ v i)) - S Is (fun i => d i * d i) := by
    show S vs (fun v => w v * S Is (fun i => (ℓ v i - d i) * (ℓ v i - d i))) = _
    rw [S_congr vs _ (fun v => S Is (fun i => w v * (ℓ v i * ℓ v i) + ((-2) * d i) * (w v * ℓ v i) + (d i * d i) * w v)) (fun v _ => by
      rw [← S_mul]; apply S_congr; intro i _; grind), S_comm]
    rw [S_congr Is _ (fun i => S vs (fun v => w v * (ℓ v i * ℓ v i)) + (-2) * d i * d i + d i * d i) (fun i _ => by
      rw [S_add, S_add, S_mul, S_mul, wl i, wsum]; grind)]
    rw [S_add, S_add, S_comm]
    rw [S_congr vs (fun v => S Is (fun i => w v * (ℓ v i * ℓ v i))) (fun v => w v * S Is (fun i => ℓ v i * ℓ v i)) (fun v _ => by rw [S_mul])]
    rw [show S Is (fun i => (-2) * d i * d i) = (-2) * S Is (fun i => d i * d i) by rw [← S_mul]; apply S_congr; intro i _; grind]
    grind
  have hiddenE : hidden = 1 - S vs (fun v => w v * S Is (fun i => ℓ v i * ℓ v i)) := by
    show S vs (fun v => w v * (1 - S Is (fun i => ℓ v i * ℓ v i))) = _
    rw [S_congr vs _ (fun v => w v + (-1) * (w v * S Is (fun i => ℓ v i * ℓ v i))) (fun v _ => by grind), S_add, S_mul, wsum]; grind
  refine ⟨?_, ?_, ?_⟩
  · rw [toldE, hiddenE]; grind
  · exact S_nonneg vs _ (fun v hv => OrderedRing.mul_nonneg (w0 v hv) (S_nonneg Is _ (fun i _ => sq_nn _)))
  · apply S_nonneg; intro v hv
    apply OrderedRing.mul_nonneg (w0 v hv)
    have cone := cone_many L Is hIs Q hQ (ssv v) f
    have iv := Field.mul_inv_cancel (tv0 v hv)
    have e : S Is (fun i => ℓ v i * ℓ v i) = S Is (fun i => lean L Q (ssv v) f i * lean L Q (ssv v) f i) * ((whole L (ssv v) f)⁻¹ * (whole L (ssv v) f)⁻¹) := by
      rw [S_mul_r_aux]; apply S_congr; intro i _; show lean L Q (ssv v) f i * (whole L (ssv v) f)⁻¹ * (lean L Q (ssv v) f i * (whole L (ssv v) f)⁻¹) = _; grind
    rw [e]
    have n2 := OrderedRing.mul_nonneg (inv_nn _ (hpos v hv)) (inv_nn _ (hpos v hv))
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right cone n2
    have one : whole L (ssv v) f * whole L (ssv v) f * ((whole L (ssv v) f)⁻¹ * (whole L (ssv v) f)⁻¹) = 1 := by
      rw [show whole L (ssv v) f * whole L (ssv v) f * ((whole L (ssv v) f)⁻¹ * (whole L (ssv v) f)⁻¹) =
        (whole L (ssv v) f * (whole L (ssv v) f)⁻¹) * (whole L (ssv v) f * (whole L (ssv v) f)⁻¹) by grind, iv]; grind
    rw [one] at h2; grind
theorem S_zero_each {α1 : Type} (l : List α1) (g : α1 → F) (h0 : ∀ i, i ∈ l → 0 ≤ g i) (h : S l g = 0) : ∀ i, i ∈ l → g i = 0 :=
  fun i hi => Std.le_antisymm (by have := S_term l g h0 i hi; rw [h] at this; exact this) (h0 i hi)
/-- **The edges of step 18 for many questions** (record_edges): nothing stays hidden exactly when every branch's leans have
squares adding to one, its gap zero, so that (over a field, gap_zero_forced) each branch is forced on one question of the
span: the cone; the record tells nothing exactly when every branch leans as the state before looking: the cylinder. It
assumes the ball in each branch (Σ ℓ² ≤ 1), which record_law's proof gets from cone_many -/
theorem record_edges {V σ : Type} (L : List δ) (Is : List ι) (Q : ι → (δ → F) → (δ → F))
    (vs : List V) (ssv : V → List σ) (f : σ → δ → F) (hpos : ∀ v, v ∈ vs → 0 < whole L (ssv v) f) :
    let t := S vs (fun v => whole L (ssv v) f)
    let d := fun i => S vs (fun v => lean L Q (ssv v) f i) * t⁻¹
    let w := fun v => whole L (ssv v) f * t⁻¹
    let ℓ := fun v i => lean L Q (ssv v) f i * (whole L (ssv v) f)⁻¹
    (0 < t → (∀ v, v ∈ vs → S Is (fun i => ℓ v i * ℓ v i) ≤ 1) →
      (S vs (fun v => w v * (1 - S Is (fun i => ℓ v i * ℓ v i))) = 0 ↔ ∀ v, v ∈ vs → S Is (fun i => ℓ v i * ℓ v i) = 1)) ∧
    (0 < t → (S vs (fun v => w v * S Is (fun i => (ℓ v i - d i) * (ℓ v i - d i))) = 0 ↔ ∀ v, v ∈ vs → ∀ i, i ∈ Is → ℓ v i = d i)) := by
  intro t d w ℓ
  have wpos : 0 < t → ∀ v, v ∈ vs → 0 < w v := by
    intro tp v hv
    have m := Field.mul_inv_cancel (show t ≠ 0 from fun e => by rw [e] at tp; exact Std.lt_irrefl tp)
    have ip : 0 < t⁻¹ := by
      rcases Std.le_total (a := t⁻¹) (b := 0) with c | c
      · have := OrderedRing.mul_le_mul_of_nonneg_left c (Std.le_of_lt tp); have := OrderedRing.zero_lt_one (R := F); grind
      · by_cases z : t⁻¹ = 0
        · rw [z] at m; have := OrderedRing.zero_lt_one (R := F); grind
        · exact Std.lt_of_le_of_ne c (Ne.symm z)
    exact OrderedRing.mul_pos (hpos v hv) ip
  have cancel_w : ∀ (x : F) v, 0 < w v → w v * x = 0 → x = 0 := by
    intro x v hw h
    rcases Std.le_total (a := x) (b := 0) with c | c
    · by_cases z : x = 0
      · exact z
      · have := OrderedRing.mul_neg_of_pos_of_neg hw (Std.lt_of_le_of_ne c z); grind
    · by_cases z : x = 0
      · exact z
      · have := OrderedRing.mul_pos hw (Std.lt_of_le_of_ne c (Ne.symm z)); grind
  constructor
  · intro tp hb
    constructor
    · intro h v hv
      have e := S_zero_each vs _ (fun u hu => OrderedRing.mul_nonneg (Std.le_of_lt (wpos tp u hu)) (by have := hb u hu; grind)) h v hv
      have := cancel_w _ v (wpos tp v hv) e; grind
    · intro h
      rw [S_congr vs _ (fun _ => 0) (fun v hv => by rw [h v hv]; grind)]; exact S_zero vs
  · intro tp
    constructor
    · intro h v hv i hi
      have e := S_zero_each vs _ (fun u hu => OrderedRing.mul_nonneg (Std.le_of_lt (wpos tp u hu)) (S_nonneg Is _ (fun i _ => sq_nn _))) h v hv
      have e2 := cancel_w _ v (wpos tp v hv) e
      have e3 := S_zero_each Is _ (fun i _ => sq_nn _) e2 i hi
      have := sq_zero _ (Std.le_of_eq e3); grind
    · intro h
      rw [S_congr vs _ (fun _ => 0) (fun v hv => by
        rw [S_congr Is _ (fun _ => 0) (fun i hi => by rw [h v hv i hi]; grind), S_zero]; grind)]; exact S_zero vs
end Fld
/-! Step 15's distance for many questions, on (whole, leans) vectors. -/
/-- The form of two (whole, leans) vectors: whole times whole, less leans times leans -/
def lor (Is : List ι) (t1 : R) (l1 : ι → R) (t2 : R) (l2 : ι → R) : R := t1 * t2 - S Is (fun i => l1 i * l2 i)
/-- **Reverse Cauchy–Schwarz** (lor_rev_cs): for any vector C with form above zero, and any vector w, the form of w and C,
squared, is at least the product of their forms with themselves -/
theorem lor_rev_cs (Is : List ι) (tc : R) (lc : ι → R) (tw : R) (lw : ι → R) (hc : 0 < lor Is tc lc tc lc) :
    lor Is tw lw tw lw * lor Is tc lc tc lc ≤ lor Is tw lw tc lc * lor Is tw lw tc lc := by
  -- z = tc w - tw C has whole zero, so its form is minus a sum of squares
  let zl : ι → R := fun i => tc * lw i - tw * lc i
  have zq : lor Is 0 zl 0 zl ≤ 0 := by
    unfold lor; have := S_nonneg Is (fun i => zl i * zl i) (fun i _ => sq_nn _); grind
  have zexp : lor Is 0 zl 0 zl = tc * tc * lor Is tw lw tw lw - 2 * tc * tw * lor Is tw lw tc lc + tw * tw * lor Is tc lc tc lc := by
    unfold lor
    rw [S_congr Is (fun i => zl i * zl i) (fun i => (tc * tc) * (lw i * lw i) + (-2 * tc * tw) * (lw i * lc i) + (tw * tw) * (lc i * lc i)) (fun i _ => by
      simp only [zl]; grind), S_add, S_add, S_mul, S_mul, S_mul]; grind
  have tc0 : tc ≠ 0 := by
    intro e; unfold lor at hc; rw [e] at hc
    have := S_nonneg Is (fun i => lc i * lc i) (fun i _ => sq_nn _); grind
  have tcp : 0 < tc * tc := sq_pos tc tc0
  -- c · Q(z) = (c β + b α)² + α² (a c - b²), with a = Q(w), b = B(w, C), c = Q(C), α = tc, β = -tw
  have id : lor Is tc lc tc lc * lor Is 0 zl 0 zl =
      (lor Is tc lc tc lc * (-tw) + lor Is tw lw tc lc * tc) * (lor Is tc lc tc lc * (-tw) + lor Is tw lw tc lc * tc) +
      tc * tc * (lor Is tw lw tw lw * lor Is tc lc tc lc - lor Is tw lw tc lc * lor Is tw lw tc lc) := by rw [zexp]; grind
  have neg : lor Is tc lc tc lc * lor Is 0 zl 0 zl ≤ 0 := by
    have := OrderedRing.mul_le_mul_of_nonneg_left zq (Std.le_of_lt hc); grind
  have sqnn := sq_nn (lor Is tc lc tc lc * (-tw) + lor Is tw lw tc lc * tc)
  have : tc * tc * (lor Is tw lw tw lw * lor Is tc lc tc lc - lor Is tw lw tc lc * lor Is tw lw tc lc) ≤ 0 := by grind
  have := cancel_pos (lor Is tw lw tw lw * lor Is tc lc tc lc - lor Is tw lw tc lc * lor Is tw lw tc lc) 0 (tc * tc) tcp (by grind)
  grind
/-- **The form of two states is never below zero** (lor_nonneg): for two states in the ball (whole ≥ 0 and leans squared at
most whole squared), whole times whole is at least leans times leans -/
theorem lor_nonneg (Is : List ι) (t1 : R) (l1 : ι → R) (t2 : R) (l2 : ι → R) (h1 : 0 ≤ t1) (h2 : 0 ≤ t2)
    (b1 : S Is (fun i => l1 i * l1 i) ≤ t1 * t1) (b2 : S Is (fun i => l2 i * l2 i) ≤ t2 * t2) : 0 ≤ lor Is t1 l1 t2 l2 := by
  unfold lor
  have cs := cs_sum Is (fun i => l1 i * l2 i) (fun i => l1 i * l1 i) (fun i => l2 i * l2 i) (fun i _ => sq_nn _) (fun i _ => sq_nn _) (fun i _ => by grind)
  have p : S Is (fun i => l1 i * l1 i) * S Is (fun i => l2 i * l2 i) ≤ (t1 * t1) * (t2 * t2) :=
    Std.le_trans (OrderedRing.mul_le_mul_of_nonneg_right b1 (S_nonneg _ _ (fun i _ => sq_nn _)))
      (OrderedRing.mul_le_mul_of_nonneg_left b2 (sq_nn _))
  have : S Is (fun i => l1 i * l2 i) * S Is (fun i => l1 i * l2 i) ≤ (t1 * t2) * (t1 * t2) := by grind
  have := le_of_sq_R (t1 * t2) (S Is (fun i => l1 i * l2 i)) (OrderedRing.mul_nonneg h1 h2) this
  grind
theorem lor_lin (Is : List ι) (a b c d t1 t2 t3 t4 : R) (l1 l2 l3 l4 : ι → R) :
    lor Is (a * t1 + b * t2) (fun i => a * l1 i + b * l2 i) (c * t3 + d * t4) (fun i => c * l3 i + d * l4 i) =
      a * c * lor Is t1 l1 t3 l3 + a * d * lor Is t1 l1 t4 l4 + b * c * lor Is t2 l2 t3 l3 + b * d * lor Is t2 l2 t4 l4 := by
  unfold lor
  rw [S_congr Is _ (fun i => (a * c) * (l1 i * l3 i) + (a * d) * (l1 i * l4 i) + ((b * c) * (l2 i * l3 i) + (b * d) * (l2 i * l4 i))) (fun i _ => by grind)]
  rw [S_add, S_add, S_add, S_mul, S_mul, S_mul, S_mul]; grind
theorem lor_symm (Is : List ι) (t1 : R) (l1 : ι → R) (t2 : R) (l2 : ι → R) : lor Is t1 l1 t2 l2 = lor Is t2 l2 t1 l1 := by
  unfold lor; rw [S_congr Is (fun i => l1 i * l2 i) (fun i => l2 i * l1 i) (fun i _ => by grind)]; grind
section Fld2
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
/-- **Cauchy–Schwarz at right angles to C** (lor_perp_cs): if C's form is above zero, the form is never positive on vectors
at right angles to C (lor_rev_cs), so for two such vectors the form, squared, is at most the product of their forms -/
theorem lor_perp_cs (Is : List ι) (tc : F) (lc : ι → F) (tu : F) (lu : ι → F) (tv : F) (lv : ι → F)
    (hc : 0 < lor Is tc lc tc lc) (hu : lor Is tu lu tc lc = 0) (hv : lor Is tv lv tc lc = 0) :
    lor Is tu lu tv lv * lor Is tu lu tv lv ≤ lor Is tu lu tu lu * lor Is tv lv tv lv := by
  have perp_neg : ∀ (a b : F), lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) (a * tu + b * tv) (fun i => a * lu i + b * lv i) ≤ 0 := by
    intro a b
    have h := lor_rev_cs Is tc lc (a * tu + b * tv) (fun i => a * lu i + b * lv i) hc
    have e : lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) tc lc = 0 := by
      have := lor_lin Is a b 1 0 tu tv tc tc lu lv lc lc
      simp only [show (fun i => 1 * lc i + 0 * lc i) = lc from funext (fun i => by grind), show 1 * tc + 0 * tc = tc by grind] at this
      rw [this, hu, hv]; grind
    rw [e] at h
    rcases Std.le_total (a := lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) (a * tu + b * tv) (fun i => a * lu i + b * lv i)) (b := 0) with c | c
    · exact c
    · have := OrderedRing.mul_nonneg c (Std.le_of_lt hc)
      have z : lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) (a * tu + b * tv) (fun i => a * lu i + b * lv i) * lor Is tc lc tc lc = 0 := by grind
      by_cases q : lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) (a * tu + b * tv) (fun i => a * lu i + b * lv i) = 0
      · rw [q]; exact Std.le_refl 0
      · have := OrderedRing.mul_pos (Std.lt_of_le_of_ne c (Ne.symm q)) hc; grind
  have expand : ∀ (a b : F), lor Is (a * tu + b * tv) (fun i => a * lu i + b * lv i) (a * tu + b * tv) (fun i => a * lu i + b * lv i) =
      a * a * lor Is tu lu tu lu + 2 * a * b * lor Is tu lu tv lv + b * b * lor Is tv lv tv lv := by
    intro a b; rw [lor_lin, lor_symm Is tv lv tu lu]; grind
  generalize hQu : lor Is tu lu tu lu = Qu at *
  generalize hQv : lor Is tv lv tv lv = Qv at *
  generalize hB : lor Is tu lu tv lv = B at *
  have Qv0 : Qv ≤ 0 := by have := perp_neg 0 1; rw [expand] at this; grind
  by_cases hq : Qv = 0
  · -- then B = 0
    by_cases hb : B = 0
    · rw [hb, hq]; grind
    · have two_ne : (2 : F) * B ≠ 0 := by
        intro e
        have h2 : (0 : F) < 2 := by have := OrderedRing.zero_lt_one (R := F); grind
        rcases Std.le_total (a := B) (b := 0) with c | c
        · have := OrderedRing.mul_neg_of_pos_of_neg h2 (Std.lt_of_le_of_ne c hb); grind
        · have := OrderedRing.mul_pos h2 (Std.lt_of_le_of_ne c (Ne.symm hb)); grind
      have inv := Field.mul_inv_cancel two_ne
      have := perp_neg 1 ((1 - Qu) * (2 * B)⁻¹)
      rw [expand, hq] at this
      have : (1 : F) * 1 * Qu + 2 * 1 * ((1 - Qu) * (2 * B)⁻¹) * B = 1 := by
        rw [show 2 * 1 * ((1 - Qu) * (2 * B)⁻¹) * B = (1 - Qu) * ((2 * B) * (2 * B)⁻¹) by grind, inv]; grind
      have := OrderedRing.zero_lt_one (R := F); grind
  · have hlt : Qv < 0 := Std.lt_of_le_of_ne Qv0 hq
    have := perp_neg Qv (-B)
    rw [expand] at this
    have e : Qv * Qv * Qu + 2 * Qv * -B * B + -B * -B * Qv = Qv * (Qu * Qv - B * B) := by grind
    rw [e] at this
    rcases Std.le_total (a := Qu * Qv - B * B) (b := 0) with c | c
    · by_cases z : Qu * Qv - B * B = 0
      · grind
      · have := OrderedRing.mul_pos (show 0 < -Qv by grind) (show 0 < -(Qu * Qv - B * B) by grind); grind
    · grind
/-- **The triangle inequality, for many questions** (triangle_many): for vectors A, B, C with C's form above zero, and SA, SB
the square roots of B(A,C)² - Q(A) Q(C) and B(C,B)² - Q(B) Q(C), B(A,B) Q(C) ≤ B(A,C) B(C,B) + SA SB: cosh d(A, B) ≤
cosh (d(A, C) + d(C, B)) -/
theorem triangle_many (Is : List ι) (tA : F) (lA : ι → F) (tB : F) (lB : ι → F) (tC : F) (lC : ι → F)
    (hC : 0 < lor Is tC lC tC lC) (SA SB : F) (hSA : 0 ≤ SA) (hSB : 0 ≤ SB)
    (eA : SA * SA = lor Is tA lA tC lC * lor Is tA lA tC lC - lor Is tA lA tA lA * lor Is tC lC tC lC)
    (eB : SB * SB = lor Is tC lC tB lB * lor Is tC lC tB lB - lor Is tB lB tB lB * lor Is tC lC tC lC) :
    lor Is tA lA tB lB * lor Is tC lC tC lC ≤ lor Is tA lA tC lC * lor Is tC lC tB lB + SA * SB := by
  generalize hg : lor Is tC lC tC lC = g at *
  have bc : lor Is tB lB tC lC = lor Is tC lC tB lB := lor_symm Is _ _ _ _
  -- A' = g A - α C, B' = g B - β C
  let α := lor Is tA lA tC lC
  let β := lor Is tC lC tB lB
  have pA : lor Is (g * tA + (-α) * tC) (fun i => g * lA i + (-α) * lC i) tC lC = 0 := by
    have := lor_lin Is g (-α) 1 0 tA tC tC tC lA lC lC lC
    simp only [show (fun i => 1 * lC i + 0 * lC i) = lC from funext (fun i => by grind), show 1 * tC + 0 * tC = tC by grind] at this
    rw [this, hg]; grind
  have pB : lor Is (g * tB + (-β) * tC) (fun i => g * lB i + (-β) * lC i) tC lC = 0 := by
    have := lor_lin Is g (-β) 1 0 tB tC tC tC lB lC lC lC
    simp only [show (fun i => 1 * lC i + 0 * lC i) = lC from funext (fun i => by grind), show 1 * tC + 0 * tC = tC by grind] at this
    rw [this, hg, bc]; grind
  have hc' : 0 < lor Is tC lC tC lC := by rw [hg]; exact hC
  have cs := lor_perp_cs Is tC lC _ _ _ _ hc' pA pB
  rw [lor_lin, lor_lin, lor_lin, hg, bc, lor_symm Is tC lC tA lA] at cs
  have gp : 0 < g * g := OrderedRing.mul_pos hC hC
  have key : (lor Is tA lA tB lB * g - α * β) * (lor Is tA lA tB lB * g - α * β) ≤ (SA * SB) * (SA * SB) := by
    have e : (SA * SB) * (SA * SB) = (SA * SA) * (SB * SB) := by grind
    rw [e, eA, eB]
    apply cancel_pos _ _ (g * g) gp
    simp only [α, β] at *; grind
  have := le_of_sq_R (SA * SB) _ (OrderedRing.mul_nonneg hSA hSB) key
  simp only [α, β] at *; grind
end Fld2
/-- **Two states have a distance** (form_states): for any two states, their form is never below zero, and its square is at
least the product of their gaps; so for gaps above zero, cosh d = form / √(gap gap') ≥ 1 is defined -/
theorem form_states [DecidableEq ι] (L : List δ) (Is : List ι) (hIs : Is.Nodup) (Q : ι → (δ → R) → (δ → R)) (hQ : Questions L Is Q)
    {σ1 σ2 : Type} (ss1 : List σ1) (f1 : σ1 → δ → R) (ss2 : List σ2) (f2 : σ2 → δ → R) :
    0 ≤ form L Q Is ss1 f1 ss2 f2 ∧
    form L Q Is ss1 f1 ss1 f1 * form L Q Is ss2 f2 ss2 f2 ≤ form L Q Is ss1 f1 ss2 f2 * form L Q Is ss1 f1 ss2 f2 := by
  have e : ∀ {σa σb : Type} (sa : List σa) (fa : σa → δ → R) (sb : List σb) (fb : σb → δ → R),
      form L Q Is sa fa sb fb = lor Is (whole L sa fa) (lean L Q sa fa) (whole L sb fb) (lean L Q sb fb) := fun _ _ _ _ => rfl
  have c1 := cone_many L Is hIs Q hQ ss1 f1
  have c2 := cone_many L Is hIs Q hQ ss2 f2
  constructor
  · rw [e]; exact lor_nonneg Is _ _ _ _ (whole_nonneg L ss1 f1) (whole_nonneg L ss2 f2) c1 c2
  · rw [e, e, e]
    have g2 : 0 ≤ lor Is (whole L ss2 f2) (lean L Q ss2 f2) (whole L ss2 f2) (lean L Q ss2 f2) := by unfold lor; grind
    by_cases z : lor Is (whole L ss2 f2) (lean L Q ss2 f2) (whole L ss2 f2) (lean L Q ss2 f2) = 0
    · rw [z]; have := sq_nn (lor Is (whole L ss1 f1) (lean L Q ss1 f1) (whole L ss2 f2) (lean L Q ss2 f2)); grind
    · exact lor_rev_cs Is _ _ _ _ (Std.lt_of_le_of_ne g2 (Ne.symm z))
end ManyQ
#print axioms ManyQ.whole_nonneg
#print axioms ManyQ.cone_many
#print axioms ManyQ.forced_balanced
#print axioms ManyQ.forget_parts
#print axioms ManyQ.forget_many
#print axioms ManyQ.axes_questions
#print axioms ManyQ.five_axes_ball
#print axioms ManyQ.tr_zero
#print axioms ManyQ.pair_sum
#print axioms ManyQ.ball_full
#print axioms ManyQ.five_axes_full
#print axioms ManyQ.plain_is_question
#print axioms ManyQ.one_plain_not_full
#print axioms ManyQ.push_parts
#print axioms ManyQ.push_form
#print axioms ManyQ.turn_parts
#print axioms ManyQ.turn_form
#print axioms ManyQ.forced_closes
#print axioms ManyQ.gap_zero_forced
#print axioms ManyQ.gap_max_balanced
#print axioms ManyQ.lean_tens
#print axioms ManyQ.dbl_sq
#print axioms ManyQ.dbl_commute
#print axioms ManyQ.dbl_symm
#print axioms ManyQ.wear
#print axioms ManyQ.whole_copy
#print axioms ManyQ.copy_gap
#print axioms ManyQ.record_law
#print axioms ManyQ.record_edges
#print axioms ManyQ.lor_rev_cs
#print axioms ManyQ.lor_nonneg
#print axioms ManyQ.lor_perp_cs
#print axioms ManyQ.triangle_many
#print axioms ManyQ.form_states
