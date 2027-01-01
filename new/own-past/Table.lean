/-
Table.lean -- when is no minus there? Lean 4.15.0, core only. No `sorry`. Imports AuditBoth.
b j k: the sign that comes in when a word that means j and one that means k are put together and brought in order. All that is asked: for two others the two orders give different signs (`Turns`).
A table gives each meaning one sign; start items have plus. An act (u, v) agrees with a table if the word of [u, v] has the sign the table gives to what it means.
1. `no_minus_is_a_table`   any net: a record has no minus just when some table agrees with all its acts. "Minus" is said here by meanings. That is the same as "opposite words" if the start items do not add up to one another; for every start see `AuditTable.words_table`.
2. `just_one_order`        for each table and each two others, just one of the two orders agrees. So `both_orders_break_every_table`.
3. `a_world_for_each_table` a finite start with two others: for each table there is a world that goes one way and for ever, where each two that are there meet, in one order, and no minus is ever there.
   So to keep the minus out is to have a sign for each meaning, given before or as it comes. Without it the minus comes by itself.
4. `no_fair_table`         where two meanings that are other can change places, no table treats them alike. (One x and one y.)
   `three_can_be_fair`     with three start items other to each other there is a table that treats the three alike, under the turn x to y to z to x. So no start item need be named.
5. One x and one y: `two_ways_only`, by the squares a round or a line. `a_law_that_treats_both_alike`: a law on what is DONE, by meanings, the same when x and y change names, brings a minus as soon as anything is done.
-/
import AuditBoth
namespace Table
open Audit44 Th Happen Audit48 Closure Own
variable {S K : Type}
/-- for two others the two orders give different signs -/
def Turns (N : Net S K) (b : K → K → Bool) : Prop := ∀ j k, N.other j k = true → b j k = !b k j
/-- the sign of the word of a thing, when its letters are brought in order -/
def sgn (N : Net S K) (b : K → K → Bool) : Th S → Bool | st _ => false | two u v => xor (xor (sgn N b u) (sgn N b v)) (b (kind N u) (kind N v))
/-- no two things that are there mean the same and have opposite words -/
def NoMinus (N : Net S K) (b : K → K → Bool) (h : List (Act S)) : Prop := ∀ u v, There h u → There h v → kind N u = kind N v → sgn N b u = sgn N b v
/-- t: one sign for each meaning. In the order j, k the word has the sign that t gives to what the two make -/
def agrees (N : Net S K) (b : K → K → Bool) (t : K → Bool) (j k : K) : Bool := t (N.plus j k) == xor (xor (t j) (t k)) (b j k)
def IsTable (N : Net S K) (t : K → Bool) : Prop := ∀ s, t (N.k s) = false
/-- if all acts agree with a table, each thing there has the sign of the table -/
theorem goes_by {N : Net S K} {b : K → K → Bool} {t : K → Bool} (i : IsTable N t) {h : List (Act S)} (l : Lawful N h) (k : ∀ e, e ∈ h → agrees N b t (kind N e.1) (kind N e.2) = true) : ∀ a, There h a → sgn N b a = t (kind N a) := fun a => by
  induction a with
  | st s => exact fun _ => (i s).symm
  | two u v iu iv =>
    intro m; have tt := Audit46.both_there N l m
    show xor (xor (sgn N b u) (sgn N b v)) _ = t (N.plus _ _)
    rw [iu tt.1, iv tt.2]; exact (eq_of_beq (k (u, v) m)).symm
/-- **No minus is there just when a table agrees with all acts.** -/
theorem no_minus_is_a_table {N : Net S K} {b : K → K → Bool} {h : List (Act S)} (l : Lawful N h) : NoMinus N b h ↔ ∃ t, IsTable N t ∧ ∀ e, e ∈ h → agrees N b t (kind N e.1) (kind N e.2) = true := by
  constructor
  · intro n
    have pick : ∀ k, ∃ c : Bool, ∀ a, There h a → kind N a = k → sgn N b a = c := fun k => by
      rcases Classical.em (∃ a, There h a ∧ kind N a = k) with ⟨a, ta, ka⟩ | no
      · exact ⟨sgn N b a, fun a' ta' ka' => n a' a ta' ta (ka'.trans ka.symm)⟩
      · exact ⟨false, fun a ta ka => absurd ⟨a, ta, ka⟩ no⟩
    obtain ⟨t, is⟩ : ∃ t : K → Bool, ∀ a, There h a → sgn N b a = t (kind N a) := ⟨fun k => Classical.choose (pick k), fun a ta => Classical.choose_spec (pick (kind N a)) a ta rfl⟩
    refine ⟨t, fun s => (is (st s) trivial).symm, fun e m => ?_⟩
    have tt := Audit46.both_there N l (u := e.1) (v := e.2) m
    have q : xor (xor (sgn N b e.1) (sgn N b e.2)) (b (kind N e.1) (kind N e.2)) = t (N.plus (kind N e.1) (kind N e.2)) := is (two e.1 e.2) m
    rw [is _ tt.1, is _ tt.2] at q; exact beq_iff_eq.2 q.symm
  · rintro ⟨t, i, k⟩ u v tu tv e
    rw [goes_by i l k u tu, goes_by i l k v tv, e]
/-- **Of the two orders just one agrees.** -/
theorem just_one_order {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (t : K → Bool) {j k : K} (o : N.other j k = true) : agrees N b t j k = !agrees N b t k j := by
  unfold agrees; rw [turns j k o, N.swap j k]
  cases t (N.plus k j) <;> cases t j <;> cases t k <;> cases b k j <;> rfl
theorem both_orders_break_every_table {N : Net S K} {b : K → K → Bool} (turns : Turns N b) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (m : (u, v) ∈ h) (m' : (v, u) ∈ h) : ¬ NoMinus N b h := fun n => by
  obtain ⟨t, _, k⟩ := (no_minus_is_a_table l).1 n
  have := just_one_order turns t (lawful_right N l (two u v) m).2.2
  rw [k _ m, k _ m'] at this; cases this
/-- who goes first, by a table: just one of each two others -/
def first (N : Net S K) (b : K → K → Bool) (t : K → Bool) (j k : K) : Bool := N.other j k && agrees N b t j k
theorem first_one {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (t : K → Bool) : ∀ j k, N.other j k = true → first N b t j k = !first N b t k j := fun j k o => by
  unfold first; rw [o, N.back k j, o, just_one_order turns t o]; cases agrees N b t k j <;> rfl
theorem first_only {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (t : K → Bool) : ∀ j k, first N b t j k = true → first N b t k j = false ∧ N.other j k = true := fun j k f => by
  have o : N.other j k = true := by unfold first at f; cases h : N.other j k with | true => rfl | false => rw [h] at f; cases f
  have z := first_one turns t j k o; rw [f] at z
  refine ⟨?_, o⟩
  cases q : first N b t k j with
  | false => rfl
  | true => rw [q] at z; cases z
/-- made in the right order all the way down, as deep as one likes -/
theorem as_deep {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (add : Closure.Adds N) (t : K → Bool) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∀ n, ∃ a, AuditOnce.Good N (first N b t) a ∧ N.other (kind N a) (N.k y) = true ∧ depth a = n := fun n => by
  induction n with
  | zero => exact ⟨st x, trivial, xy, rfl⟩
  | succ n ih =>
    obtain ⟨a, g, o, d⟩ := ih
    have o' : N.other (kind N (two a (st y))) (N.k y) = true := by
      have z := ThreeHits.after add (u := a) (v := st y) (w := st y) o
      have z : N.other (kind N (two a (st y))) (N.k y) = xor (N.other (kind N a) (N.k y)) (N.other (N.k y) (N.k y)) := z
      rw [z, o, N.self]; rfl
    cases f : first N b t (kind N a) (N.k y) with
    | true => exact ⟨two a (st y), ⟨g, trivial, f⟩, o', by show max (depth a) 0 + 1 = n + 1; rw [d, Nat.max_eq_left (Nat.zero_le _)]⟩
    | false =>
      have f' := first_one turns t _ _ o; rw [f] at f'
      have f'' : first N b t (N.k y) (kind N a) = true := by cases q : first N b t (N.k y) (kind N a) with | true => rfl | false => rw [q] at f'; cases f'
      exact ⟨two (st y) a, ⟨trivial, g, f''⟩, by show N.other (N.plus _ _) _ = true; rw [N.swap]; exact o', by show max 0 (depth a) + 1 = n + 1; rw [d, Nat.max_eq_right (Nat.zero_le _)]⟩
/-- **A world for each table.** -/
theorem a_world_for_each_table {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (add : Closure.Adds N) (all : List S) (every : ∀ s, s ∈ all) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {t : K → Bool} (i : IsTable N t) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ GoesOn W ∧ Always InOneOrder W ∧ Always (NoMinus N b) W ∧
      (∀ h e, W.shows h → e ∈ h → agrees N b t (kind N e.1) (kind N e.2) = true) ∧
      ∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g) := by
  obtain ⟨W, w0, one, l, o, g, made⟩ := AuditOnce.led_world N all every (first N b t) (first_one turns t) (first_only turns t) fun n => by
    obtain ⟨a, ga, _, da⟩ := as_deep turns add t xy (n + 1)
    cases a with
    | st s => exact absurd da (by show (0 : Nat) ≠ n + 1; omega)
    | two p q => exact ⟨p, q, ga, Nat.le_of_eq (Nat.succ.inj da).symm⟩
  have ok : ∀ h e, W.shows h → e ∈ h → agrees N b t (kind N e.1) (kind N e.2) = true := fun h e w m => by
    have f := ((made (two e.1 e.2)).1 ⟨h, w, m⟩).2.2
    unfold first at f; cases q : agrees N b t (kind N e.1) (kind N e.2) with
    | true => rfl
    | false => rw [q, Bool.and_false] at f; cases f
  refine ⟨W, w0, one, l, g, fun h w => once_one_order N (l h w) (o h w), fun h w => (no_minus_is_a_table (l h w)).2 ⟨t, i, fun e m => ok h e w m⟩, ok, fun h u v w tu tv q => ?_⟩
  have gu := (made u).1 ⟨h, w, tu⟩; have gv := (made v).1 ⟨h, w, tv⟩
  cases f : first N b t (kind N u) (kind N v) with
  | true => obtain ⟨g, sg, tg⟩ := (made (two u v)).2 ⟨gu, gv, f⟩; exact ⟨g, sg, .inl tg⟩
  | false =>
    have z := first_one turns t _ _ q; rw [f] at z
    have f' : first N b t (kind N v) (kind N u) = true := by cases q' : first N b t (kind N v) (kind N u) with | true => rfl | false => rw [q'] at z; cases z
    obtain ⟨g, sg, tg⟩ := (made (two v u)).2 ⟨gv, gu, f'⟩; exact ⟨g, sg, .inr tg⟩
/-- **Where two meanings that are other can change places, no table treats them alike.** P: any way of changing meanings that puts j for k and k for j -/
theorem no_fair_table {N : Net S K} {b : K → K → Bool} (turns : Turns N b) (t : K → Bool) (P : K → K) {j k : K} (o : N.other j k = true) (pj : P j = k) (pk : P k = j) : ¬ ∀ p q, agrees N b t (P p) (P q) = agrees N b t p q := fun f => by
  have := f j k; rw [pj, pk, just_one_order turns t o] at this; cases q : agrees N b t k j <;> rw [q] at this <;> cases this
/-! ## Three start items, other to each other -/
abbrev K3 := Bool × Bool × Bool
def plus3 (j k : K3) : K3 := (xor j.1 k.1, xor j.2.1 k.2.1, xor j.2.2 k.2.2)
def other3 (j k : K3) : Bool := xor (xor (xor (j.1 && k.2.1) (j.2.1 && k.1)) (xor (j.1 && k.2.2) (j.2.2 && k.1))) (xor (j.2.1 && k.2.2) (j.2.2 && k.2.1))
def start3 (i : Fin 3) : K3 := (decide (i = 0), decide (i = 1), decide (i = 2))
theorem all3 {P : K3 → Prop} (h : ∀ a b c : Bool, P (a, b, c)) : ∀ k, P k := fun ⟨a, b, c⟩ => h a b c
def net3 : Net (Fin 3) K3 := ⟨start3, plus3, other3, all3 fun a b c => all3 (by revert a b c; decide), all3 fun a b c => all3 (by revert a b c; decide), all3 (by decide)⟩
/-- letters in the order x, y, z -/
def b3 (j k : K3) : Bool := xor (xor (j.2.1 && k.1) (j.2.2 && k.1)) (j.2.2 && k.2.1)
/-- plus for all, but minus for x + z -/
def t3 (j : K3) : Bool := j.1 && !j.2.1 && j.2.2
/-- x to y to z to x -/
def turn3 (j : K3) : K3 := (j.2.2, j.1, j.2.1)
/-- **Three can be treated alike.** -/
theorem three_can_be_fair : Turns net3 b3 ∧ IsTable net3 t3 ∧ (∀ i, turn3 (start3 i) = start3 (i + 1)) ∧ (∀ j k, net3.other (turn3 j) (turn3 k) = net3.other j k) ∧ (∀ j k, net3.other j k = true → agrees net3 b3 t3 (turn3 j) (turn3 k) = agrees net3 b3 t3 j k) ∧
    ∃ W : World (List (Act (Fin 3))), W.shows [] ∧ One W ∧ Always (Lawful net3) W ∧ GoesOn W ∧ Always (NoMinus net3 b3) W := by
  have turns : Turns net3 b3 := all3 fun a b c => all3 (by revert a b c; decide)
  have add : Closure.Adds net3 := by
    show ∀ a b c, other3 a b = true → other3 c (plus3 a b) = xor (other3 c a) (other3 c b)
    rintro ⟨a, b, c⟩ ⟨d, e, f⟩ ⟨g, h, i⟩; revert a b c d e f g h i; decide
  have i : IsTable net3 t3 := by show ∀ s : Fin 3, t3 (start3 s) = false; decide
  obtain ⟨W, a, b, c, d, _, e, _⟩ := a_world_for_each_table turns add [0, 1, 2] (by decide) (x := 0) (y := 1) (by decide) i
  exact ⟨turns, i, by decide, all3 fun a b c => all3 (by revert a b c; decide), all3 fun a b c => all3 (by revert a b c; decide), W, a, b, c, d, e⟩
/-! ## One x and one y: what is done by a law -/
/-- **One x and one y, any signs.** A law on what is done, by what the two mean, the same when x and y change names, in a world that goes one way: as soon as anything is done, a minus comes. -/
theorem a_law_that_treats_both_alike {b : Fin 4 → Fin 4 → Bool} (turns : Turns Audit48.bn b) {W : World (List (Act Bool))} (one : One W) (l : Always (Lawful Audit48.bn) W) (does : Fin 4 → Fin 4 → Bool)
    (law : ∀ u v, Once.Made W u → Once.Made W v → Audit48.bn.other (kind Audit48.bn u) (kind Audit48.bn v) = true → (Once.Made W (two u v) ↔ does (kind Audit48.bn u) (kind Audit48.bn v) = true))
    (alike : ∀ j k, does (Once.sk j) (Once.sk k) = does j k) (some : ∃ h, W.shows h ∧ h ≠ []) : ¬ Always (NoMinus Audit48.bn b) W := fun k => by
  obtain ⟨h, s, n⟩ := some
  have here : ∀ c : Bool, Once.Made W (st c) := fun c => ⟨h, s, trivial⟩
  have both : does 1 2 = true ↔ does 2 1 = true := by rw [← alike 1 2]; exact Iff.rfl
  have xy := law (st false) (st true) (here _) (here _) (by decide)
  have yx := law (st true) (st false) (here _) (here _) (by decide)
  have no : Once.Made W (two (st false) (st true)) → Once.Made W (two (st true) (st false)) → False := fun ⟨g, sg, tg⟩ ⟨h, sh, th⟩ => by
    rcases one g h sg sh with q | q
    · exact both_orders_break_every_table turns (l h sh) (q.subset tg) th (k h sh)
    · exact both_orders_break_every_table turns (l g sg) tg (q.subset th) (k g sg)
  rcases first_act (l h s) n with m | m
  · exact no ⟨h, s, m⟩ (yx.2 (both.1 (xy.1 ⟨h, s, m⟩)))
  · exact no (xy.2 (both.2 (yx.1 ⟨h, s, m⟩))) ⟨h, s, m⟩
/-- the signs of one x and one y, with any squares: p, q: does x x, y y give the minus? They turn, whatever p and q are. -/
theorem any_squares (p q : Bool) : Turns Audit48.bn (AuditBoth.sg p q) := by
  show ∀ j k : Fin 4, Count.other j k = true → AuditBoth.sg p q j k = !AuditBoth.sg p q k j
  revert p q; decide
/-- **The two ways for one x and one y.** Only the sign of x + y is open. Minus squares (the chain's bare pair): the round x before y, y before x + y, x + y before x, or the round the other way. Plus squares: the line x, x + y, y, or the line the other way. -/
theorem two_ways_only : (∀ t : Fin 4 → Bool, t 1 = false → t 2 = false → (∀ j k, first Audit48.bn (AuditBoth.sg true true) t j k = if t 3 then AuditOnce.along k j else AuditOnce.along j k)) ∧
    (∀ t : Fin 4 → Bool, t 1 = false → t 2 = false → (∀ j k, first Audit48.bn (AuditBoth.sg false false) t j k = if t 3 then Audit48.lead k j else Audit48.lead j k)) := by
  have table : ∀ t : Fin 4 → Bool, t 1 = false → t 2 = false → t = fun k => if k = 1 then false else if k = 2 then false else if k = 3 then t 3 else t 0 := fun t a b => funext fun k => by
    rcases (by revert k; decide : ∀ k : Fin 4, k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3) k with e | e | e | e <;> subst e
    · rfl
    · exact a
    · exact b
    · rfl
  constructor <;> intro t a b <;> rw [table t a b] <;> generalize t 3 = c <;> generalize t 0 = d <;> cases c <;> cases d <;> decide
end Table
#print axioms Table.no_minus_is_a_table
#print axioms Table.just_one_order
#print axioms Table.both_orders_break_every_table
#print axioms Table.a_world_for_each_table
#print axioms Table.no_fair_table
#print axioms Table.three_can_be_fair
#print axioms Table.a_law_that_treats_both_alike
#print axioms Table.any_squares
#print axioms Table.two_ways_only
