/-
Record.lean -- F22 with F9, with no blanks.
The record h is a plain list of start items, fixed before y arrives. The law is fixed once and for all:
y arrives; one copy of y stays, another is carried through h in order; each recorded item turns the carried copy, then y turns it.
The view is fixed: is y other to what its copy became?  So Q_h(y) = view(h, then y arrives)  (F21).
Lean 4.15.0 core only. No `sorry`, no `native_decide`. Any table, any size.
-/
namespace Record
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
structure Laws : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
/-- F18 -/
def turn (a x : V) : V := if B a x then add x a else x
/-- the law, read along the record -/
def carry (y : V) : List V → V → V
  | [], x => x
  | c :: h, x => carry y h (turn add B y (turn add B c x))
/-- F21: the record as a question about what arrives next -/
def Q (h : List V) (y : V) : Bool := B y (carry add B y h y)
/-- the author's grammar (F4, F9): start readings, `other`, `change` -/
inductive Query (S : V → Prop) where
  | input (c : V) (h : S c) : Query S
  | other (p q : Query S) : Query S
  | change (p q : Query S) : Query S
def Query.val {S : V → Prop} (B : V → V → Bool) (y : V) : Query S → Bool
  | .input c _ => B c y
  | .other p q => xor (p.val B y) (q.val B y)
  | .change p q => p.val B y && q.val B y

/-! ## Two bits are enough to follow the copy -/
abbrev Two := Bool × Bool
/-- one recorded item whose reading on y is r, and then y -/
def one (r : Bool) (s : Two) : Two := (xor s.1 (xor s.2 (s.1 && r)), xor s.2 (s.1 && r))
def run (B : V → V → Bool) (y : V) : List V → Two → Two
  | [], s => s
  | c :: h, s => run B y h (one (B c y) s)
variable {add B} {S : V → Prop}
/-- s follows x: every start item c reads x as (s.1 and c(y)); y reads x as s.2 -/
def Follows (B : V → V → Bool) (S : V → Prop) (y x : V) (s : Two) : Prop := (∀ c, S c → B c x = (s.1 && B c y)) ∧ B y x = s.2
theorem reads_turn (L : Laws add B) (z a x : V) : B z (turn add B a x) = xor (B z x) (B a x && B z a) := by
  unfold turn; cases h : B a x <;> simp [L.addR]
theorem follow_one (L : Laws add B) (quiet : ∀ c, S c → ∀ d, S d → B c d = false) (y x c : V) (hc : S c) (s : Two) (f : Follows B S y x s) :
    Follows B S y (turn add B y (turn add B c x)) (one (B c y) s) := by
  obtain ⟨f1, f2⟩ := f
  refine ⟨fun d hd => ?_, ?_⟩
  · rw [reads_turn L, reads_turn L, reads_turn L, f1 d hd, f1 c hc, f2, quiet d hd c hc, L.sym y c]
    simp only [one]; cases s.1 <;> cases s.2 <;> cases B c y <;> cases B d y <;> rfl
  · rw [reads_turn L, reads_turn L, f1 c hc, f2, L.silent, L.sym y c]
    simp only [one]; cases s.1 <;> cases s.2 <;> cases B c y <;> rfl
theorem follow (L : Laws add B) (quiet : ∀ c, S c → ∀ d, S d → B c d = false) (y : V) : ∀ (h : List V) (x : V) (s : Two),
    (∀ c, c ∈ h → S c) → Follows B S y x s → Follows B S y (carry add B y h x) (run B y h s)
  | [], _, _, _, f => f
  | c :: h, x, s, m, f => follow L quiet y h _ _ (fun d hd => m d (List.mem_cons_of_mem _ hd)) (follow_one L quiet y x c (m c (List.mem_cons_self _ _)) s f)

/-! ## Three steps bring the two bits back. `Does h f`: h makes one step exactly when f says yes. -/
def step (s : Two) : Two := (s.2, xor s.1 s.2)
def Does (B : V → V → Bool) (h : List V) (f : V → Bool) : Prop := ∀ y s, run B y h s = cond (f y) (step s) s
theorem run_append (y : V) : ∀ (h k : List V) (s : Two), run B y (h ++ k) s = run B y k (run B y h s)
  | [], _, _ => rfl
  | _ :: h, k, _ => run_append y h k _
def Can (B : V → V → Bool) (S : V → Prop) (f : V → Bool) : Prop := ∃ h : List V, (∀ c, c ∈ h → S c) ∧ Does B h f
theorem can_input (c : V) (hc : S c) : Can B S (fun y => B c y) := by
  refine ⟨[c, c, c, c], by simp [hc], fun y s => ?_⟩
  obtain ⟨p, q⟩ := s; simp only [run]
  cases B c y <;> cases p <;> cases q <;> rfl
/-- multiply by a reading -/
def timesWord (c : V) (h : List V) : List V := [c, c, c, c, c] ++ (h ++ ([c] ++ h))
theorem can_times (c : V) (hc : S c) {f : V → Bool} : Can B S f → Can B S (fun y => B c y && f y)
  | ⟨h, m, d⟩ => by
    refine ⟨timesWord c h ++ timesWord c h, ?_, fun y s => ?_⟩
    · intro e he; simp only [timesWord, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at he
      rcases he with ((rfl | rfl | rfl | rfl | rfl) | (h1 | (rfl | h1))) | ((rfl | rfl | rfl | rfl | rfl) | (h1 | (rfl | h1))) <;> first | exact hc | exact m _ h1
    · simp only [timesWord, run_append, d y]
      obtain ⟨p, q⟩ := s; simp only [run]
      cases B c y <;> cases f y <;> cases p <;> cases q <;> rfl
/-- three words in a row: p, q and (p and q) make p xor q, because three steps are none -/
theorem can_xor {f g : V → Bool} : Can B S f → Can B S g → Can B S (fun y => f y && g y) → Can B S (fun y => xor (f y) (g y))
  | ⟨h, m, d⟩, ⟨k, n, e⟩, ⟨l, o, g'⟩ => by
    refine ⟨h ++ (k ++ l), ?_, fun y s => ?_⟩
    · intro c hc; simp only [List.mem_append] at hc
      rcases hc with h1 | h1 | h1
      · exact m c h1
      · exact n c h1
      · exact o c h1
    · rw [run_append, run_append, d y, e y, g' y]
      obtain ⟨p, q⟩ := s; dsimp only
      cases f y <;> cases g y <;> cases p <;> cases q <;> rfl
theorem can_same {f g : V → Bool} (e : ∀ y, f y = g y) : Can B S f → Can B S g := fun ⟨h, m, d⟩ => ⟨h, m, fun y s => by rw [d y s, e y]⟩
theorem query_times : ∀ (q : Query S) {f : V → Bool}, Can B S f → Can B S (fun y => q.val B y && f y)
  | .input c h, _, k => can_times c h k
  | .change p q, f, k => can_same (fun y => by simp only [Query.val, Bool.and_assoc]) (query_times p (query_times q k))
  | .other p q, f, k => by
      have a := query_times p k; have b := query_times q k; have ab := query_times p b
      refine can_same (fun y => ?_) (can_xor a b (can_same (fun y => ?_) ab))
      · simp only [Query.val]; cases p.val B y <;> cases q.val B y <;> cases f y <;> rfl
      · cases p.val B y <;> cases q.val B y <;> cases f y <;> rfl
theorem query_can : ∀ q : Query S, Can B S (fun y => q.val B y)
  | .input c h => can_input c h
  | .change p q => query_times p (query_can q)
  | .other p q => can_xor (query_can p) (query_can q) (query_times p (query_can q))

/-- **F22 for F4 and F9, one fixed law, one fixed view, one record per query.**
Let the start items be silent to each other. For every query built from them with `other` and `change`, nested as deep as you like,
there is a record h -- a plain list of start items, fixed before y arrives -- with Q_h(y) = the query's answer, for every y. -/
theorem every_query_is_a_record (L : Laws add B) (quiet : ∀ c, S c → ∀ d, S d → B c d = false) (q : Query S) :
    ∃ h : List V, (∀ c, c ∈ h → S c) ∧ ∀ y, Q add B h y = q.val B y := by
  obtain ⟨h, m, d⟩ := query_can (B := B) q
  refine ⟨h, m, fun y => ?_⟩
  have f := follow L quiet y h y (true, false) m ⟨fun c _ => by simp, L.silent y⟩
  have e := f.2
  rw [d y] at e
  show B y (carry add B y h y) = _
  rw [e]; dsimp only; cases q.val B y <;> rfl
/-- one more recorded item is one more act on the copy, then y (F22: the state updates by extending the trace) -/
theorem update (h : List V) (c y : V) : Q add B (h ++ [c]) y = B y (turn add B y (turn add B c (carry add B y h y))) := by
  have : ∀ (h : List V) (x : V), carry add B y (h ++ [c]) x = turn add B y (turn add B c (carry add B y h x)) := by
    intro h; induction h with
    | nil => intro x; rfl
    | cons d h ih => intro x; exact ih _
  unfold Q; rw [this]
#print axioms follow
#print axioms every_query_is_a_record
#print axioms update
end Record
