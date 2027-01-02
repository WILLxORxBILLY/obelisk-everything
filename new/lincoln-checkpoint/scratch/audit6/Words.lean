/-
Words.lean -- audit6.  WRITTEN BUT NOT RUN: the shell was blocked partway through this audit,
so this file has not been checked by Lean. Run:  lean Words.lean   (Lean 4.15.0 core, no Mathlib).
It copies the style of Made.lean, which does compile.

What it states.
* Made things never need to act. Only start items and y act, on y, one word at a time.
  The step:  c(y) * q_w(y) = q_(w then y then c)(y)  xor  q_(w then c)(y).
  (O4's step is this one: T_(T_y c) = T_y T_c T_y by F19, and a last act by y does not change
  "is y other to it".)
* So every query of F4/F9 (input, other, change; no constant) is an `other` of such word questions.
* Where every start reading is 0, every word question is 0. So no `other` of them is the
  constant 1, NOT, NAND, or equality.
-/
namespace Words
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
/-- a letter of a word: a start item, or y itself -/
inductive Letter (S : V → Prop) where
  | start (c : V) (h : S c) : Letter S
  | self : Letter S
variable {S : V → Prop}
def Letter.at (y : V) : Letter (V := V) S → V
  | .start c _ => c
  | .self => y
/-- run a word in time order (the head acts first) on x -/
def run (y : V) : List (Letter (V := V) S) → V → V
  | [], x => x
  | l :: w, x => run y w (turn add B (l.at y) x)
/-- the question of a word: is y other to what the word made of y? -/
def q (w : List (Letter (V := V) S)) (y : V) : Bool := B y (run add B y w y)
def ask (l : List (List (Letter (V := V) S))) (y : V) : Bool :=
  l.foldr (fun w r => xor (q add B w y) r) false
def Asked (S : V → Prop) (f : V → Bool) : Prop :=
  ∃ l : List (List (Letter (V := V) S)), ∀ y, ask add B l y = f y
variable {add B}

theorem run_append (y : V) : ∀ (w v : List (Letter (V := V) S)) (x : V),
    run add B y (w ++ v) x = run add B y v (run add B y w x)
  | [], _, _ => rfl
  | l :: w, v, x => by
      show run add B y (w ++ v) (turn add B (l.at y) x) = run add B y v (run add B y w (turn add B (l.at y) x))
      exact run_append y w v _

theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]

/-- **the step**, for any x: c(y) * [y other to x] = [y other to T_c(T_y x)] xor [y other to T_c x] -/
theorem step (L : Laws add B) (c y x : V) :
    (B c y && B y x) = xor (B y (turn add B c (turn add B y x))) (B y (turn add B c x)) := by
  rw [reads_turn L y c (turn add B y x), reads_turn L y c x, reads_turn L y y x, reads_turn L c y x,
    L.silent y, L.sym c y]
  cases B y x <;> cases B c x <;> cases B y c <;> rfl

theorem ask_append (l m : List (List (Letter (V := V) S))) (y : V) :
    ask add B (l ++ m) y = xor (ask add B l y) (ask add B m y) := by
  induction l with
  | nil => simp [ask]
  | cons u l ih => show xor _ (ask add B (l ++ m) y) = xor (xor _ (ask add B l y)) _; rw [ih, Bool.xor_assoc]

theorem asked_xor {f g : V → Bool} : Asked add B S f → Asked add B S g → Asked add B S (fun y => xor (f y) (g y))
  | ⟨l, h⟩, ⟨m, k⟩ => ⟨l ++ m, fun y => by rw [ask_append, h, k]⟩

theorem asked_one (L : Laws add B) (c : V) (h : S c) : Asked add B S (fun y => B c y) :=
  ⟨[[Letter.start c h]], fun y => by
    show xor (B y (turn add B c y)) false = B c y
    rw [reads_turn L y c y, L.silent y, L.sym y c]
    cases B c y <;> rfl⟩

theorem asked_times (L : Laws add B) (c : V) (h : S c) {f : V → Bool} :
    Asked add B S f → Asked add B S (fun y => B c y && f y)
  | ⟨l, k⟩ => by
    have key : ∀ l : List (List (Letter (V := V) S)), Asked add B S (fun y => B c y && ask add B l y) := by
      intro l; induction l with
      | nil => exact ⟨[], fun y => by simp [ask]⟩
      | cons w l ih =>
        obtain ⟨m, km⟩ := ih
        refine ⟨(w ++ [Letter.self, Letter.start c h]) :: (w ++ [Letter.start c h]) :: m, fun y => ?_⟩
        have e1 : q add B (w ++ [Letter.self, Letter.start c h]) y
            = B y (turn add B c (turn add B y (run add B y w y))) := by
          show B y (run add B y (w ++ [Letter.self, Letter.start c h]) y) = _
          rw [run_append] <;> rfl
        have e2 : q add B (w ++ [Letter.start c h]) y = B y (turn add B c (run add B y w y)) := by
          show B y (run add B y (w ++ [Letter.start c h]) y) = _
          rw [run_append] <;> rfl
        show xor (q add B (w ++ [Letter.self, Letter.start c h]) y)
            (xor (q add B (w ++ [Letter.start c h]) y) (ask add B m y)) = (B c y && xor (q add B w y) (ask add B l y))
        rw [e1, e2, show ask add B m y = (B c y && ask add B l y) from km y, ← Bool.xor_assoc,
          ← step L c y (run add B y w y)]
        show xor (B c y && B y (run add B y w y)) (B c y && ask add B l y)
            = (B c y && xor (B y (run add B y w y)) (ask add B l y))
        cases B c y <;> cases B y (run add B y w y) <;> cases ask add B l y <;> rfl
    obtain ⟨m, km⟩ := key l
    exact ⟨m, fun y => (km y).trans (by show (B c y && ask add B l y) = (B c y && f y); rw [k])⟩

/-- the author's grammar (F4, F9): start readings, `other`, `change` -/
inductive Query (S : V → Prop) where
  | input (c : V) (h : S c) : Query S
  | other (p q : Query S) : Query S
  | change (p q : Query S) : Query S
def Query.val (B : V → V → Bool) (y : V) : Query (V := V) S → Bool
  | .input c _ => B c y
  | .other p q => xor (p.val B y) (q.val B y)
  | .change p q => p.val B y && q.val B y

theorem query_times (L : Laws add B) : ∀ (p : Query (V := V) S) {f : V → Bool},
    Asked add B S f → Asked add B S (fun y => p.val B y && f y)
  | .input c h, _, k => asked_times L c h k
  | .other p q, f, k => by
      obtain ⟨l, e⟩ := asked_xor (query_times L p k) (query_times L q k)
      exact ⟨l, fun y => by rw [e]; simp only [Query.val]; cases p.val B y <;> cases q.val B y <;> cases f y <;> rfl⟩
  | .change p q, f, k => by
      obtain ⟨l, e⟩ := query_times L p (query_times L q k)
      exact ⟨l, fun y => by rw [e]; simp only [Query.val, Bool.and_assoc]⟩

/-- **every query of F4/F9 is an `other` of word questions; only start items and y act** -/
theorem every_query_by_words (L : Laws add B) : ∀ p : Query (V := V) S, Asked add B S (fun y => p.val B y)
  | .input c h => by
      obtain ⟨l, e⟩ := asked_one L c h
      exact ⟨l, fun y => e y⟩
  | .other p q => asked_xor (every_query_by_words L p) (every_query_by_words L q)
  | .change p q => query_times L p (every_query_by_words L q)

/-- where every start reading is 0, every word question stays 0 -/
theorem silent_run (L : Laws add B) (y : V) (hy : ∀ c, S c → B c y = false) :
    ∀ (w : List (Letter (V := V) S)) (x : V), B y x = false → B y (run add B y w x) = false
  | [], _, hx => hx
  | l :: w, x, hx => by
    apply silent_run L y hy w
    show B y (turn add B (l.at y) x) = false
    rw [reads_turn L, hx]
    cases l with
    | start c hc =>
        show xor false (B c x && B y c) = false
        rw [L.sym y c, hy c hc]; cases B c x <;> rfl
    | self =>
        show xor false (B y x && B y y) = false
        rw [L.silent y]; cases B y x <;> rfl

/-- so no `other` of word questions is 1 there: the constant 1 and NOT are never asked -/
theorem never_one (L : Laws add B) (y : V) (hy : ∀ c, S c → B c y = false)
    (l : List (List (Letter (V := V) S))) : ask add B l y = false := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    show xor (B y (run add B y w y)) (ask add B l y) = false
    rw [silent_run L y hy w y (L.silent y), ih] <;> rfl

#print axioms step
#print axioms every_query_by_words
#print axioms never_one
end Words
