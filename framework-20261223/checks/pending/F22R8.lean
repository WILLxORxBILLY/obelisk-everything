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

/-! ## Audit 8 -/
/-- (a) the premises can be met: three items silent to each other, and for every r a y with exactly these readings -/
abbrev W := (Bool × Bool × Bool) × (Bool × Bool × Bool)
def wadd (x y : W) : W := ((xor x.1.1 y.1.1, xor x.1.2.1 y.1.2.1, xor x.1.2.2 y.1.2.2), (xor x.2.1 y.2.1, xor x.2.2.1 y.2.2.1, xor x.2.2.2 y.2.2.2))
def wB (x y : W) : Bool :=
  xor (xor (x.1.1 && y.2.1) (x.2.1 && y.1.1)) (xor (xor (x.1.2.1 && y.2.2.1) (x.2.2.1 && y.1.2.1)) (xor (x.1.2.2 && y.2.2.2) (x.2.2.2 && y.1.2.2)))
theorem wLaws : Laws wadd wB where
  silent := by rintro ⟨⟨a, b, c⟩, ⟨d, e, f⟩⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  sym := by
    rintro ⟨⟨a, b, c⟩, ⟨d, e, f⟩⟩ ⟨⟨a', b', c'⟩, ⟨d', e', f'⟩⟩
    simp only [wB]
    rw [Bool.and_comm a d', Bool.and_comm d a', Bool.and_comm b e', Bool.and_comm e b', Bool.and_comm c f', Bool.and_comm f c']
    rw [Bool.xor_comm (d' && a), Bool.xor_comm (e' && b), Bool.xor_comm (f' && c)]
  addR := by
    rintro ⟨⟨a, b, c⟩, ⟨d, e, f⟩⟩ ⟨⟨a', b', c'⟩, ⟨d', e', f'⟩⟩ ⟨⟨a2, b2, c2⟩, ⟨d2, e2, f2⟩⟩
    simp only [wB, wadd]
    have D : ∀ x y z : Bool, (x && xor y z) = xor (x && y) (x && z) := by decide
    simp only [D]
    generalize (a && d') = p1; generalize (a && d2) = q1; generalize (d && a') = p2; generalize (d && a2) = q2
    generalize (b && e') = p3; generalize (b && e2) = q3; generalize (e && b') = p4; generalize (e && b2) = q4
    generalize (c && f') = p5; generalize (c && f2) = q5; generalize (f && c') = p6; generalize (f && c2) = q6
    revert p1 q1 p2 q2 p3 q3 p4 q4 p5 q5 p6 q6; decide
def ea : W := ((true, false, false), (false, false, false))
def eb : W := ((false, true, false), (false, false, false))
def ec : W := ((false, false, true), (false, false, false))
def Start (x : W) : Prop := x = ea ∨ x = eb ∨ x = ec
theorem start_quiet : ∀ c, Start c → ∀ d, Start d → wB c d = false := by
  rintro c (rfl | rfl | rfl) d (rfl | rfl | rfl) <;> rfl
theorem every_reading (p q r : Bool) : ∃ y : W, wB ea y = p ∧ wB eb y = q ∧ wB ec y = r :=
  ⟨((false, false, false), (p, q, r)), by cases p <;> cases q <;> cases r <;> decide⟩
theorem not_vacuous (q : Query Start) : ∃ h : List W, (∀ c, c ∈ h → Start c) ∧ ∀ y, Q wadd wB h y = q.val wB y :=
  every_query_is_a_record wLaws start_quiet q

/-! ## (b) R4: a word with places marked y, and a plain record, ask the same questions. Any table, any start, any size.
`some c` = c acts, `none` = y acts, in time order (this is ONE.md's setting). -/
def goes (add : V → V → V) (B : V → V → Bool) (y : V) : List (Option V) → V → V
  | [], x => x
  | some c :: w, x => goes add B y w (turn add B c x)
  | none :: w, x => goes add B y w (turn add B y x)
/-- two things that every item reads alike -/
def Alike (B : V → V → Bool) (u v : V) : Prop := ∀ z, B z u = B z v
theorem alike_turn (L : Laws add B) (a : V) {u v : V} (e : Alike B u v) : Alike B (turn add B a u) (turn add B a v) := by
  intro z; rw [reads_turn L, reads_turn L, e z, e a]
theorem alike_carry (L : Laws add B) (y : V) : ∀ (h : List V) {u v : V}, Alike B u v → Alike B (carry add B y h u) (carry add B y h v)
  | [], _, _, e => e
  | c :: h, _, _, e => alike_carry L y h (alike_turn L y (alike_turn L c e))
theorem carry_append (add : V → V → V) (B : V → V → Bool) (y : V) : ∀ (h k : List V) (x : V), carry add B y (h ++ k) x = carry add B y k (carry add B y h x)
  | [], _, _ => rfl
  | _ :: h, k, _ => carry_append add B y h k _
/-- c, five times over (y after each), undoes "c, then y": it is "y, then c". For every c and y, on any table. -/
theorem five (L : Laws add B) (c y x : V) : Alike B (carry add B y [c, c, c, c, c] x) (turn add B c (turn add B y x)) := by
  intro z
  simp only [carry, reads_turn L, L.silent, L.sym y c]
  cases B c y <;> cases B c x <;> cases B y x <;> cases B z x <;> cases B z c <;> cases B z y <;> rfl
theorem back (L : Laws add B) (a x : V) : Alike B (turn add B a (turn add B a x)) x := by
  intro z; simp only [reads_turn L, L.silent]; cases B a x <;> cases B z a <;> cases B z x <;> rfl
/-- the record made from the word; the bit says whether one act by y is still due -/
def rec' : List (Option V) → Bool → List V
  | [], _ => []
  | none :: w, d => rec' w (!d)
  | some c :: w, false => c :: rec' w true
  | some c :: w, true => [c, c, c, c, c] ++ rec' w false
def due (add : V → V → V) (B : V → V → Bool) (y : V) (d : Bool) (x : V) : V := cond d (turn add B y x) x
theorem same_road (L : Laws add B) (y : V) : ∀ (w : List (Option V)) (d : Bool) (u v : V), Alike B u (due add B y d v) →
    ∃ e, Alike B (goes add B y w u) (due add B y e (carry add B y (rec' w d) v))
  | [], d, _, _, a => ⟨d, a⟩
  | none :: w, false, u, v, a => same_road L y w true _ _ (alike_turn L y a)
  | none :: w, true, u, v, a => same_road L y w false _ _ (fun z => by rw [alike_turn L y a z]; exact back L y v z)
  | some c :: w, false, u, v, a => by
      refine same_road L y w true (turn add B c u) (turn add B y (turn add B c v)) (fun z => ?_)
      rw [alike_turn L c a z]; exact (back L y (turn add B c v) z).symm
  | some c :: w, true, u, v, a => by
      obtain ⟨e, h⟩ := same_road L y w false (turn add B c u) (carry add B y [c, c, c, c, c] v) (fun z => by
        rw [alike_turn L c a z]; exact (five L c y v z).symm)
      exact ⟨e, fun z => by show B z (goes add B y w (turn add B c u)) = _; rw [h z]; simp only [rec', carry_append]⟩
theorem rec'_uses {S : V → Prop} : ∀ (w : List (Option V)) (d : Bool), (∀ c, some c ∈ w → S c) → ∀ c, c ∈ rec' w d → S c
  | [], _, _, _, h => by cases h
  | none :: w, d, k, c, h => rec'_uses w (!d) (fun c m => k c (List.mem_cons_of_mem _ m)) c h
  | some b :: w, false, k, c, h => by
      simp only [rec', List.mem_cons] at h
      rcases h with rfl | h
      · exact k _ (List.mem_cons_self _ _)
      · exact rec'_uses w true (fun c m => k c (List.mem_cons_of_mem _ m)) c h
  | some b :: w, true, k, c, h => by
      simp only [rec', List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with (rfl | rfl | rfl | rfl | rfl) | h <;> first | exact k _ (List.mem_cons_self _ _) | exact rec'_uses w false (fun c m => k c (List.mem_cons_of_mem _ m)) c h
/-- **every question of a word with blanks is the question of a plain record**, one record for all y -/
theorem word_is_record (L : Laws add B) (w : List (Option V)) (y : V) : B y (goes add B y w y) = Q add B (rec' w false) y := by
  obtain ⟨e, h⟩ := same_road L y w false y y (fun _ => rfl)
  rw [h y]; cases e
  · rfl
  · show B y (turn add B y _) = _; rw [reads_turn L, L.silent]; simp [Q]
/-- and back: a record is the word with y after every item -/
def blanks : List V → List (Option V)
  | [] => []
  | c :: h => some c :: none :: blanks h
theorem record_is_word (add : V → V → V) (B : V → V → Bool) (y : V) : ∀ (h : List V) (x : V), carry add B y h x = goes add B y (blanks h) x
  | [], _ => rfl
  | _ :: h, _ => record_is_word add B y h _

/-! ## (c) the smallest failure of "every query": the start is one pair a, b that are other, and a, b, a+b are asked about.
All three may be recorded. This is F2's smallest table with three items (each other to the other two). -/
def tB (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def ta (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
theorem tLaws : Laws ta tB := ⟨by decide, by decide, by decide⟩
def Shape (p q r : Fin 4) : Bool := p != 0 && q != 0 && r != 0 && ((p == q && q == r) || (p != q && q != r && p != r))
theorem shape_kept : ∀ p q r c : Fin 4, Shape p q r = true →
    Shape (turn ta tB 1 (turn ta tB c p)) (turn ta tB 2 (turn ta tB c q)) (turn ta tB 3 (turn ta tB c r)) = true := by decide
theorem shape_all : ∀ (h : List (Fin 4)) (p q r : Fin 4), Shape p q r = true → Shape (carry ta tB 1 h p) (carry ta tB 2 h q) (carry ta tB 3 h r) = true
  | [], _, _, _, s => s
  | c :: h, p, q, r, s => shape_all h _ _ _ (shape_kept p q r c s)
theorem no_record (h : List (Fin 4)) : ¬ ∀ y, y ≠ 0 → Q ta tB h y = (tB 1 y && tB 2 y) := by
  intro e
  have s := shape_all h 1 2 3 (by decide)
  have e1 := e 1 (by decide); have e2 := e 2 (by decide); have e3 := e 3 (by decide)
  simp only [Q] at e1 e2 e3
  revert s e1 e2 e3
  generalize carry ta tB 1 h 1 = p; generalize carry ta tB 2 h 2 = q; generalize carry ta tB 3 h 3 = r
  revert p q r; decide
/-! ## (d) if the thing asked about is itself added to the record, the next answer can change.
Items a, y, z, each other to the other two; the question is a itself; the record is [a]. -/
theorem first_asks : Q ta tB [1] 2 = tB 1 2 ∧ Q ta tB [1] 3 = tB 1 3 ∧ Q ta tB [1] 1 = tB 1 1 := by decide
theorem second_spoiled : Q ta tB [1, 3] 2 = false ∧ tB 1 2 = true := by decide
end Record
#print axioms Record.wLaws
#print axioms Record.not_vacuous
#print axioms Record.word_is_record
#print axioms Record.record_is_word
#print axioms Record.no_record
#print axioms Record.second_spoiled
