/- Agent-written, 2026-12-31. Steps 13, 14 and 17 for many questions at once (DERIVATION steps 13 to 18; "Not done here").
Steps 13 to 18 are proved for one question: a state of one pair has a whole t and leans x, z, and no direction gets a negative
weight exactly when x² + z² ≤ t² (the cone); a state forced on Z is balanced on X (right angles); dropping the lean on X
raises the gap t² - x² - z² by x² (forgetting). Here the same for any number of questions every two other, on any cases,
over any ordered ring. A state is any list of tables (a mix); a question is a step that is symmetric, done twice is the
plain table, and two questions are other when they anticommute.
- cone_many: the leans along questions every two other lie in a ball: their squares add up to at most the whole squared.
- forced_balanced: a state forced on one question of the set (lean = ± the whole) is balanced on every other one.
- forget_many: forgetting along one question c of the set (mixing the state with c of it) keeps the lean on c, drops the
  lean on every other question of the set, and so raises the gap by the squares of the dropped leans (times four, the mix
  having twice the whole).
- five_axes_ball: the five axes of three wires (step 25, every two other, ManySides.lean) give a five-way ball for any
  state on three wires.
It is shown that every state lies in the ball, not that every point of the ball is a state. many_checks.py checks that the
five axes are questions every two other, the ball and the forgetting on random mixes of whole-number tables on three wires,
and the edge of the ball. -/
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
theorem S_le {ι : Type} (l : List ι) (g h : ι → R) (e : ∀ i, i ∈ l → g i ≤ h i) : S l g ≤ S l h := by
  induction l with
  | nil => simp [S]
  | cons i l ih => simp only [S]; have := e i List.mem_cons_self; have := ih (fun j hj => e j (List.mem_cons_of_mem i hj)); grind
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
/-- **Forgetting, for many questions at once** (forget_many): mix the state with c of it. The whole doubles, the lean on c
doubles, and the lean on every other question of the set is dropped -/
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
end ManyQ
#print axioms ManyQ.cone_many
#print axioms ManyQ.forced_balanced
#print axioms ManyQ.forget_parts
#print axioms ManyQ.forget_many
#print axioms ManyQ.axes_questions
#print axioms ManyQ.five_axes_ball
