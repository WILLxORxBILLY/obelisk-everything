/-
Made.lean -- what can be asked when things that were MADE may also act.
Lean 4.15.0 core only. No `sorry`, no `native_decide`. Any table, any size, no independence needed.
-/
namespace Made
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
def turn (a x : V) : V := if B a x then add x a else x
/-- a way of making a thing: a start item, the thing y that is asked about, or one made thing turning another -/
inductive Way (S : V → Prop) where
  | start (c : V) (h : S c) : Way S
  | self : Way S
  | turned (u v : Way S) : Way S
variable {S : V → Prop}
def Way.at (y : V) : Way (V := V) S → V
  | .start c _ => c
  | .self => y
  | .turned u v => turn add B (u.at y) (v.at y)
/-- `other` of finitely many questions "is y other to this made thing?" -/
def ask (l : List (Way (V := V) S)) (y : V) : Bool := l.foldr (fun u r => xor (B y (u.at add B y)) r) false
/-- a question is Asked if some finite `other` of such questions gives its answer for every y -/
def Asked (S : V → Prop) (f : V → Bool) : Prop := ∃ l : List (Way (V := V) S), ∀ y, ask add B l y = f y
variable {add B}
theorem ask_append (l m : List (Way (V := V) S)) (y : V) : ask add B (l ++ m) y = xor (ask add B l y) (ask add B m y) := by
  induction l with
  | nil => simp [ask]
  | cons u l ih => show xor _ (ask add B (l ++ m) y) = xor (xor _ (ask add B l y)) _; rw [ih, Bool.xor_assoc]
theorem asked_xor {f g : V → Bool} : Asked add B S f → Asked add B S g → Asked add B S (fun y => xor (f y) (g y))
  | ⟨l, h⟩, ⟨m, k⟩ => ⟨l ++ m, fun y => by rw [ask_append, h, k]⟩
theorem asked_one (u : Way (V := V) S) : Asked add B S (fun y => B y (u.at add B y)) := ⟨[u], fun y => by simp [ask]⟩
theorem asked_none : Asked add B S (fun _ => false) := ⟨[], fun _ => rfl⟩
theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]
/-- **the step.** For c in the start and any made u:  c(y) * [y other to u]  =
[y other to (c turns u)]  xor  [y other to ((y turns c) turns u)]. -/
theorem step (L : Laws add B) (c : V) (h : S c) (u : Way (V := V) S) (y : V) :
    (B c y && B y (u.at add B y)) =
      xor (B y ((Way.turned (.start c h) u).at add B y)) (B y ((Way.turned (.turned .self (.start c h)) u).at add B y)) := by
  simp only [Way.at]
  generalize u.at add B y = w
  have e1 : B (turn add B y c) w = xor (B c w) (B y c && B y w) := by
    rw [L.sym, reads_turn L, L.sym w c, L.sym w y]
  have e2 : B y (turn add B y c) = xor (B y c) (B y c && B y y) := reads_turn L y y c
  rw [reads_turn L y c w, reads_turn L y (turn add B y c) w, e1, e2, L.silent, L.sym c y]
  cases B y c <;> cases B y w <;> cases B c w <;> rfl
/-- multiplying an asked question by a start reading keeps it asked -/
theorem asked_times (L : Laws add B) (c : V) (h : S c) {f : V → Bool} : Asked add B S f → Asked add B S (fun y => B c y && f y)
  | ⟨l, k⟩ => by
    have key : ∀ l : List (Way (V := V) S), Asked add B S (fun y => B c y && ask add B l y) := by
      intro l; induction l with
      | nil => exact ⟨[], fun y => by simp [ask]⟩
      | cons u l ih =>
        obtain ⟨m, km⟩ := ih
        refine ⟨.turned (.start c h) u :: .turned (.turned .self (.start c h)) u :: m, fun y => ?_⟩
        show xor _ (xor _ (ask add B m y)) = (B c y && xor (B y (u.at add B y)) (ask add B l y))
        rw [show ask add B m y = (B c y && ask add B l y) from km y, ← Bool.xor_assoc, ← step L c h u y]
        cases B c y <;> cases B y (u.at add B y) <;> cases ask add B l y <;> rfl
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
theorem query_times (L : Laws add B) : ∀ (q : Query (V := V) S) {f : V → Bool}, Asked add B S f → Asked add B S (fun y => q.val B y && f y)
  | .input c h, _, k => asked_times L c h k
  | .other p q, f, k => by
      obtain ⟨l, e⟩ := asked_xor (query_times L p k) (query_times L q k)
      exact ⟨l, fun y => by rw [e]; simp only [Query.val]; cases p.val B y <;> cases q.val B y <;> cases f y <;> rfl⟩
  | .change p q, f, k => by
      obtain ⟨l, e⟩ := query_times L p (query_times L q k)
      exact ⟨l, fun y => by rw [e]; simp only [Query.val, Bool.and_assoc]⟩
/-- **Every query of F4 and F9 -- `other` and `change`, nested as deep as you like -- is asked by things made with turns alone.**
Any table, any start. Made things, and y itself, may act. -/
theorem every_query_is_asked (L : Laws add B) : ∀ q : Query (V := V) S, Asked add B S (fun y => q.val B y)
  | .input c h => by
      obtain ⟨l, e⟩ := asked_one (add := add) (B := B) (S := S) (.start c h)
      exact ⟨l, fun y => by rw [e]; exact L.sym y c⟩
  | .other p q => asked_xor (every_query_is_asked L p) (every_query_is_asked L q)
  | .change p q => query_times L p (every_query_is_asked L q)

/-- if every turn between present things is performed and its result kept, every made thing is present -/
theorem all_present (X : V → Prop) (start : ∀ c, S c → X c) (y : V) (hy : X y) (closed : ∀ u v, X u → X v → B u v = true → X (add v u)) :
    ∀ u : Way (V := V) S, X (u.at add B y)
  | .start c h => start c h
  | .self => hy
  | .turned u v => by
      have hu := all_present X start y hy closed u; have hv := all_present X start y hy closed v
      show X (turn add B _ _); unfold turn
      cases k : B (u.at add B y) (v.at add B y)
      · simpa using hv
      · simpa using closed _ _ hu hv k
#print axioms step
#print axioms every_query_is_asked
#print axioms all_present
end Made
