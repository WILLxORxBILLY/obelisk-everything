/-
AuditTable.lean -- audit of Table.lean and of the page. Lean 4.15.0, core only. No `sorry`. Imports Table.
1. `words_table`            for the signed words of ANY finite start on any net (`Closure.words`): no two things there have opposite words just when one table agrees with every act, where the table gives one sign to each SET OF START ITEMS (those that went in an odd number of times), not to each meaning.
   `one_meaning_two_letters`, `a_start_that_is_a_sum`  where start items share a meaning, or one means the sum of two others, `Table.NoMinus` and "opposite words" come apart.
2. `start_signs_are_free`   plus for the start items is no loss where the start items are independent: `any_signs_two_ways`.
3. `first_sets_it`          the first thing made with a meaning can have either sign; no minus comes by it.
4. `done_and_no_minus`      "only those two", "meanings only" and "no names", said of what IS done, but of whether two get compared and not in which order: each two do, all is kept, and no minus is ever there.
-/
import Table
namespace AuditTable
open Audit44 Th Happen Audit48 Own Once Table
open Closure hiding along
variable {S K : Type}
/-! ## 1. Opposite words -/
/-- the start items that went in an odd number of times -/
def letters [DecidableEq S] : Th S → S → Bool | st s => fun i => decide (i = s) | two u v => fun i => xor (letters u i) (letters v i)
/-- the sign of the word, letters brought in order -/
def sign [DecidableEq S] (N : Net S K) (all : List S) : Th S → Bool | st _ => false | two u v => xor (xor (sign N all u) (sign N all v)) (past N all (letters u) (letters v))
theorem word_is [DecidableEq S] (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) : ∀ a : Th S, lit (words N all every o) a = (sign N all a, letters a) := fun a => by
  induction a with
  | st s => rfl
  | two u v iu iv => show (words N all every o).mul (lit _ u) (lit _ v) = _; rw [iu, iv]; rfl
/-- no two things that are there have opposite words -/
def NoOpposite [DecidableEq S] (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) (h : List (Act S)) : Prop := ∀ u v, There h u → There h v → lit (words N all every o) u ≠ (words N all every o).neg (lit (words N all every o) v)
/-- **No opposite words just when a table agrees with every act: one sign for each set of start items.** Any net, any finite start, start items of one meaning too. -/
theorem words_table [DecidableEq S] (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) {h : List (Act S)} (l : Lawful N h) :
    NoOpposite N all every o h ↔ ∃ t : (S → Bool) → Bool, (∀ s, t (letters (st s)) = false) ∧ ∀ e, e ∈ h → t (letters (two e.1 e.2)) = xor (xor (t (letters e.1)) (t (letters e.2))) (past N all (letters e.1) (letters e.2)) := by
  have opp : ∀ u v : Th S, lit (words N all every o) u = (words N all every o).neg (lit (words N all every o) v) ↔ sign N all u = !sign N all v ∧ letters u = letters v := fun u v => by
    rw [word_is, word_is]; exact ⟨fun e => ⟨congrArg Prod.fst e, congrArg Prod.snd e⟩, fun ⟨a, b⟩ => Prod.ext a b⟩
  constructor
  · intro n
    have pick : ∀ k : S → Bool, ∃ c : Bool, ∀ a, There h a → letters a = k → sign N all a = c := fun k => by
      rcases Classical.em (∃ a, There h a ∧ letters a = k) with ⟨a, ta, ka⟩ | no
      · refine ⟨sign N all a, fun a' ta' ka' => ?_⟩
        have := fun e => n a' a ta' ta ((opp a' a).2 ⟨e, ka'.trans ka.symm⟩)
        revert this; cases sign N all a' <;> cases sign N all a <;> simp
      · exact ⟨false, fun a ta ka => absurd ⟨a, ta, ka⟩ no⟩
    obtain ⟨t, is⟩ : ∃ t : (S → Bool) → Bool, ∀ a, There h a → sign N all a = t (letters a) := ⟨fun k => Classical.choose (pick k), fun a ta => Classical.choose_spec (pick (letters a)) a ta rfl⟩
    refine ⟨t, fun s => (is (st s) trivial).symm, fun e m => ?_⟩
    have tt := Audit46.both_there N l (u := e.1) (v := e.2) m
    rw [← is e.1 tt.1, ← is e.2 tt.2, ← is (two e.1 e.2) m]; rfl
  · rintro ⟨t, i, k⟩ u v tu tv e
    have by_t : ∀ a, There h a → sign N all a = t (letters a) := fun a => by
      induction a with
      | st s => exact fun _ => (i s).symm
      | two u v iu iv => intro m; have tt := Audit46.both_there N l m; show xor (xor (sign N all u) (sign N all v)) _ = _; rw [iu tt.1, iv tt.2]; exact (k (u, v) m).symm
    obtain ⟨a, b⟩ := (opp u v).1 e
    rw [by_t u tu, by_t v tv, b] at a; revert a; cases t (letters v) <;> decide
/-- x and a second thing x' that means the same, and y -/
def twin : Net (Fin 3) (Fin 4) := pair fun i => if i = 2 then 2 else 1
/-- x with y, then y with x' -/
def two_acts : List (Act (Fin 3)) := [(st 2, st 1), (st 0, st 2)]
/-- **Start items that mean the same:** the two acts leave no opposite words (x y and y x'), and for every b that turns `Table.NoMinus` fails. So answer 3, said of meanings, is not true of the words of this start. -/
theorem one_meaning_two_letters : Lawful twin two_acts ∧ NoOpposite twin [0, 1, 2] (by decide) (by decide) two_acts ∧ ∀ b : Fin 4 → Fin 4 → Bool, Turns twin b → ¬ NoMinus twin b two_acts := by
  have l : Lawful twin two_acts := ⟨⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩, trivial, trivial, by decide, fun m => by
    have := congrArg Prod.fst (List.mem_singleton.1 m); injection this with this; exact absurd this (by decide)⟩
  refine ⟨l, (words_table _ _ _ _ l).2 ⟨fun f => f 1 && f 2, by decide, fun e m => ?_⟩, fun b turns n => ?_⟩
  · rcases List.mem_cons.1 m with c | c
    · subst c; decide
    · rw [List.mem_singleton.1 c]; decide
  · have := n (two (st 0) (st 2)) (two (st 2) (st 1)) (List.mem_cons_of_mem _ (List.mem_cons_self _ _)) (List.mem_cons_self _ _) (by decide)
    have q : xor (xor false false) (b 1 2) = xor (xor false false) (b 2 1) := this
    rw [turns 1 2 (by decide)] at q; revert q; cases b 2 1 <;> decide
/-- x, y, and a third start item that means what [x, y] means -/
def sum3 : Net (Fin 3) (Fin 4) := pair fun i => i.succ
/-- **A start item that means the sum of two others:** one act, [x, y] or [y, x]. Neither leaves opposite words. But for every b that turns one of the two breaks `Table.NoMinus`. -/
theorem a_start_that_is_a_sum : NoOpposite sum3 [0, 1, 2] (by decide) (by decide) [(st 0, st 1)] ∧ NoOpposite sum3 [0, 1, 2] (by decide) (by decide) [(st 1, st 0)] ∧ ∀ b : Fin 4 → Fin 4 → Bool, Turns sum3 b → ¬ (NoMinus sum3 b [(st 0, st 1)] ∧ NoMinus sum3 b [(st 1, st 0)]) := by
  have l : Lawful sum3 [(st 0, st 1)] := ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
  have l' : Lawful sum3 [(st 1, st 0)] := ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
  refine ⟨(words_table _ _ _ _ l).2 ?_, (words_table _ _ _ _ l').2 ?_, fun b turns ⟨n, n'⟩ => ?_⟩
  · refine ⟨fun f => f 0 && f 1 && past sum3 [0, 1, 2] (letters (st 0)) (letters (st 1)), by decide, fun e m => by rw [List.mem_singleton.1 m]; decide⟩
  · refine ⟨fun f => f 0 && f 1 && past sum3 [0, 1, 2] (letters (st 1)) (letters (st 0)), by decide, fun e m => by rw [List.mem_singleton.1 m]; decide⟩
  · have a : xor (xor false false) (b 1 2) = false := n (two (st 0) (st 1)) (st 2) (List.mem_cons_self _ _) trivial (by decide)
    have a' : xor (xor false false) (b 2 1) = false := n' (two (st 1) (st 0)) (st 2) (List.mem_cons_self _ _) trivial (by decide)
    rw [turns 1 2 (by decide)] at a; revert a a'; cases b 2 1 <;> decide
/-! ## 2. Plus for the start items -/
/-- c: signs that add up (each start item that gets a minus carries it into all it goes into). Adding them to a table changes no answer. -/
theorem start_signs_are_free (N : Net S K) (b : K → K → Bool) (t c : K → Bool) (up : ∀ j k, c (N.plus j k) = xor (c j) (c k)) (j k : K) : agrees N b (fun m => xor (t m) (c m)) j k = agrees N b t j k := by
  unfold agrees; dsimp only; rw [up]; cases t (N.plus j k) <;> cases t j <;> cases t k <;> cases c j <;> cases c k <;> cases b j k <;> rfl
/-- so with one x and one y every table, whatever it gives x and y, is one of the two ways -/
theorem any_signs_two_ways (p q : Bool) (t : Fin 4 → Bool) : (∀ j k, first Audit48.bn (AuditBoth.sg p q) t j k = AuditBoth.first p q j k) ∨ ∀ j k, first Audit48.bn (AuditBoth.sg p q) t j k = AuditBoth.first p q k j := by
  have table : t = fun k => if k = 1 then t 1 else if k = 2 then t 2 else if k = 3 then t 3 else t 0 := funext fun k => by
    rcases (by revert k; decide : ∀ k : Fin 4, k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3) k with e | e | e | e <;> subst e <;> rfl
  rw [table]; generalize t 0 = a; generalize t 1 = b; generalize t 2 = c; generalize t 3 = d
  cases p <;> cases q <;> cases a <;> cases b <;> cases c <;> cases d <;> first | (left; decide) | (right; decide)
/-! ## 3. The first thing sets it -/
/-- **If nothing there means what u and v make, they may meet in either order and no minus comes. If something does, just one order is left.** -/
theorem first_sets_it {N : Net S K} {b : K → K → Bool} {h : List (Act S)} {u v : Th S} (n : NoMinus N b h) :
    ((∀ a, There h a → kind N a ≠ kind N (two u v)) → NoMinus N b ((u, v) :: h)) ∧ ∀ a, There h a → kind N a = kind N (two u v) → (NoMinus N b ((u, v) :: h) ↔ sgn N b (two u v) = sgn N b a) := by
  have cases' : ∀ a, There ((u, v) :: h) a → a = two u v ∨ There h a := fun a t => by
    cases a with
    | st s => exact .inr trivial
    | two p q => rcases List.mem_cons.1 t with c | c
                 · injection c with c1 c2; rw [c1, c2]; exact .inl rfl
                 · exact .inr c
  refine ⟨fun new a c ta tc e => ?_, fun a ta ka => ⟨fun m => m _ _ (List.mem_cons_self _ _) (there_more (List.suffix_cons _ _) ta) ka.symm, fun s p q tp tq e => ?_⟩⟩
  · rcases cases' a ta with x | x <;> rcases cases' c tc with y | y
    · rw [x, y]
    · rw [x] at e; exact absurd e.symm (new c y)
    · rw [y] at e; exact absurd e (new a x)
    · exact n a c x y e
  · rcases cases' p tp with x | x <;> rcases cases' q tq with y | y
    · rw [x, y]
    · rw [x] at e ⊢; rw [s]; exact n a q ta y (ka.trans e)
    · rw [y] at e ⊢; rw [s]; exact n p a x ta (e.trans ka.symm)
    · exact n p q x y e
/-! ## 4. "By the words of P1 and P2 it is both orders" -/
/-- **A law on what IS done, on the two only, by meanings, without names: and no minus.** does j k: two that mean j and k get compared. It is said of whether, and not of in which order. Each two others that are made do get compared, no others do, and no minus is ever there. -/
theorem done_and_no_minus : ∃ (does : Fin 4 → Fin 4 → Bool) (W : World (List (Act Bool))), (∀ a j k, does (AuditBoth.tu a j) (AuditBoth.tu a k) = does j k) ∧ (∀ j k, does j k = does k j) ∧
    W.shows [] ∧ One W ∧ Always (Lawful Audit48.bn) W ∧ GoesOn W ∧
    (∀ u v, Made W u → Made W v → ((Made W (two u v) ∨ Made W (two v u)) ↔ does (kind Audit48.bn u) (kind Audit48.bn v) = true)) ∧ Always Lead.NoMinus W := by
  obtain ⟨W, i, one, l, g, k, m⟩ := Lead.no_minus_can_go_on
  refine ⟨Count.other, W, by decide, by decide, i, one, l, g, fun u v ⟨h, s, t⟩ ⟨h', s', t'⟩ => ⟨fun d => ?_, fun o => ?_⟩, k⟩
  · rcases d with ⟨r, sr, tr⟩ | ⟨r, sr, tr⟩
    · exact (lawful_right Audit48.bn (l r sr) _ tr).2.2
    · exact (Audit48.bn.back _ _).trans (lawful_right Audit48.bn (l r sr) _ tr).2.2
  · have both : ∃ r, W.shows r ∧ There r u ∧ There r v := (one h h' s s').elim (fun q => ⟨h', s', there_more q t, t'⟩) fun q => ⟨h, s, t, there_more q t'⟩
    obtain ⟨r, sr, tu, tv⟩ := both
    obtain ⟨w, sw, c⟩ := m r u v sr tu tv o
    exact c.imp (fun c => ⟨w, sw, c⟩) fun c => ⟨w, sw, c⟩
end AuditTable
#print axioms AuditTable.words_table
#print axioms AuditTable.one_meaning_two_letters
#print axioms AuditTable.a_start_that_is_a_sum
#print axioms AuditTable.start_signs_are_free
#print axioms AuditTable.any_signs_two_ways
#print axioms AuditTable.first_sets_it
#print axioms AuditTable.done_and_no_minus
