/-
AuditOnce.lean -- audit of Once.lean and of "Which of the two is it?" (round 48). Lean 4.15.0, core only. No `sorry`. Imports Once.
1. `side_by_side_does_not_lean`  if the world need not go one way, "once" on every record does not lean: `once_leans` needs `One`.
2. `never_even_twice`, `the_first_leans`  one act at a time, any rule: of two moments in a row one leans, and the first always. `own_step_does_not_say_either`: a rule for both orders does not say who is first either.
3. `once_lets_a_minus_in`        under "once", in a world that goes on: y, b, c and c, b, y act on x, each two met once, no act turned round, same meaning, opposite words. So "once" alone does not keep the minus of step 282 out.
4. `once_is_one_form_of_each`    under "once" each thing that can be made is made in just one of its forms. So if [x, y] and [y, x] are one thing, "once" and "all of it" are the same. Any net, any finite start.
5. `once_that_names_nobody`      from three start items other to each other there is a world of "once" that treats all three alike. What is chosen is one way round, not who.
6. `own_reads_what_is_there`, `so_does_every_rule`, `not_by_comparing`  own step too reads what is there; so does every rule that does not ask for the order of acts; and it reads more than comparing tells.
-/
import Once
namespace AuditOnce
open Audit44 Th Happen Closure Own Audit48 Once
variable {S K L : Type}
/-! ## 1. What the sentences drop -/
/-- **If the world does not go one way, "once" need not lean.** Both sides of it, each once: lawful, the rule kept on every record, going on, and the same when x and y change names. -/
theorem side_by_side_does_not_lean : ∃ W : World (List (Act Bool)), W.shows [] ∧ Always (Lawful Audit48.bn) W ∧ Always (OnceInStep Audit48.bn) W ∧ GoesOn W ∧ (∃ h, W.shows h ∧ h ≠ []) ∧ ∀ a, Made W a ↔ Made W (swap a) := by
  obtain ⟨W, i, one, l, o, g⟩ := once_world
  obtain ⟨i', _, l', o', g', _⟩ := it_does_not_say i one l o g
  have to : ∀ {V : World (List (Act Bool))} {a}, Made V a → Made (mirror V) (swap a) := fun {V a} ⟨h, s, t⟩ => ⟨h.map swapAct, by show V.shows _; rw [map_map]; exact s, there_swap.2 (by rw [swap_swap]; exact t)⟩
  have fro : ∀ {V : World (List (Act Bool))} {a}, Made (mirror V) a → Made V (swap a) := fun ⟨h, s, t⟩ => ⟨_, s, there_swap.2 (by rw [swap_swap]; exact t)⟩
  have half : ∀ a, (Made W a ∨ Made (mirror W) a) → Made W (swap a) ∨ Made (mirror W) (swap a) := fun a k => k.elim (fun k => .inr (to k)) fun k => .inl (fro k)
  let V : World (List (Act Bool)) := ⟨fun h => W.shows h ∨ (mirror W).shows h, fun a b => b.imp (W.down a) ((mirror W).down a)⟩
  have is : ∀ a, Made V a ↔ Made W a ∨ Made (mirror W) a := fun a => ⟨fun ⟨h, s, t⟩ => s.imp (fun s => ⟨h, s, t⟩) (fun s => ⟨h, s, t⟩), fun k => k.elim (fun ⟨h, s, t⟩ => ⟨h, .inl s, t⟩) fun ⟨h, s, t⟩ => ⟨h, .inr s, t⟩⟩
  refine ⟨V, .inl i, fun h s => s.elim (l h) (l' h), fun h s => s.elim (o h) (o' h), fun h s => ?_, ?_, fun a => ?_⟩
  · rcases s with s | s
    · obtain ⟨e, k⟩ := g h s; exact ⟨e, .inl k⟩
    · obtain ⟨e, k⟩ := g' h s; exact ⟨e, .inr k⟩
  · obtain ⟨e, k⟩ := g [] i; exact ⟨[e], .inl k, fun e => nomatch e⟩
  · rw [is, is]; exact ⟨half a, fun k => by have := half _ k; rwa [swap_swap] at this⟩
/-! ## 2. Every world that goes one act at a time leans, both orders too -/
/-- what has been done is the same when x and y change names -/
def Even (h : List (Act Bool)) : Prop := ∀ e, e ∈ h → swapAct e ∈ h
theorem swap_ne (a : Th Bool) : swap a ≠ a := by
  induction a with
  | st b => intro e; have e : st (!b) = st b := e; injection e with e; cases b <;> cases e
  | two u v iu _ => intro e; have e : two (swap u) (swap v) = two u v := e; injection e with e _; exact iu e
/-- **Of any two moments in a row, one leans,** whatever the rule: both orders, in step, own step, once. -/
theorem never_even_twice {h : List (Act Bool)} {e : Act Bool} (l : Lawful Audit48.bn (e :: h)) : ¬ (Even h ∧ Even (e :: h)) := fun ⟨a, b⟩ => by
  rcases List.mem_cons.1 (b e (List.mem_cons_self _ _)) with c | c
  · exact swap_ne e.1 (congrArg Prod.fst c)
  · have := a _ c; rw [swapAct_swapAct] at this; exact l.2.2.2.2 this
/-- the first act leans always -/
theorem the_first_leans {e : Act Bool} (l : Lawful Audit48.bn [e]) : ¬ Even [e] := fun b => never_even_twice l ⟨fun _ m => (nomatch m), b⟩
/-- **Nor does a rule for both orders say who is first:** own step is kept when the names change, too. So `it_does_not_say` does not set "once" apart. -/
theorem own_step_does_not_say_either : ∀ {h : List (Act Bool)}, Audit46.OwnStep Audit48.bn h → Audit46.OwnStep Audit48.bn (h.map swapAct)
  | [], _ => trivial
  | (u, v) :: h, s => ⟨own_step_does_not_say_either s.1, fun w r => by
      have k := s.2 (swap w) (right_swap r)
      refine ⟨fun (a : Audit48.bn.other (kind Audit48.bn (swap u)) (kind Audit48.bn w) = true) (d : depth w < depth (swap v)) => ?_, fun (a : Audit48.bn.other (kind Audit48.bn (swap v)) (kind Audit48.bn w) = true) (d : depth w < depth (swap u)) => ?_⟩
      · have m := k.1 (by have := other_swap u (swap w); rw [swap_swap] at this; rw [← this]; exact a) (by rw [depth_swap]; rw [depth_swap] at d; exact d)
        exact mem_swap.2 (by show (swap (swap _), swap w) ∈ h; rw [swap_swap]; exact m)
      · have m := k.2 (by have := other_swap v (swap w); rw [swap_swap] at this; rw [← this]; exact a) (by rw [depth_swap]; rw [depth_swap] at d; exact d)
        exact mem_swap.2 (by show (swap (swap _), swap w) ∈ h; rw [swap_swap]; exact m)⟩
/-! ## 5. "It reads what is there now" -/
theorem own_reads_what_is_there (N : Net S K) {h h' : List (Act S)} (same : ∀ a, There h a ↔ There h' a) (u v : Th S) : Audit46.Waits N h u v ↔ Audit46.Waits N h' u v :=
  Audit46.own N fun w => ⟨same (two u w), same (two v w)⟩
/-- **But so does every rule that does not ask in which order the acts came.** R: any such rule at all. -/
theorem so_does_every_rule (R : List (Act S) → Prop) (blind : ∀ h h', (∀ e, e ∈ h ↔ e ∈ h') → (R h ↔ R h')) {h h' : List (Act S)} (same : ∀ a, There h a ↔ There h' a) : R h ↔ R h' := blind h h' fun e => same (two e.1 e.2)
/-- **And it is more than comparing can read:** own step tells [x, y] from [y, x]. Two records that answer alike to everybody; on one y may meet [x, y] next, on the other it may not. -/
theorem not_by_comparing : (∀ w, row Audit48.bn [false, true] [((st false, st true) : Act Bool)] w = row Audit48.bn [false, true] [((st true, st false) : Act Bool)] w) ∧ ¬ (Audit46.Waits Audit48.bn [((st false, st true) : Act Bool)] (st true) (two (st false) (st true)) ↔ Audit46.Waits Audit48.bn [((st true, st false) : Act Bool)] (st true) (two (st false) (st true))) := by
  refine ⟨fun w => no_row_tells_the_order _ _ _ _ w [], fun k => ?_⟩
  have yes : Audit46.Waits Audit48.bn [((st true, st false) : Act Bool)] (st true) (two (st false) (st true)) := fun w _ => by
    refine ⟨fun o d => ?_, fun _ d => absurd d (Nat.not_lt_zero _)⟩
    cases w with
    | two p q => exact absurd d (by show ¬ max (depth p) (depth q) + 1 < 0 + 1; omega)
    | st b => cases b with
      | false => exact List.mem_cons_self _ _
      | true => cases o
  have := (k.2 yes (st false) trivial).1 rfl (by decide)
  rcases List.mem_cons.1 this with c | c
  · injection c with c; injection c with c; cases c
  · cases c
/-! ## 3. "Once" alone does not keep the minus out -/
/-- the rule "once" never gets stuck after the first act -/
theorem once_next (N : Net S K) (add : Adds N) {h : List (Act S)} (l : Lawful N h) (o : OnceInStep N h) (n : h ≠ []) : ∃ e, Lawful N (e :: h) ∧ OnceInStep N (e :: h) := by
  let Left : Act S → Prop := fun e => (There h e.1 ∧ There h e.2 ∧ N.other (kind N e.1) (kind N e.2) = true) ∧ e ∉ h ∧ (e.2, e.1) ∉ h
  have some_left : ∃ e, Left e := by
    refine Classical.byContradiction fun no => ?_
    have all : ∀ p q, There h p → There h q → N.other (kind N p) (kind N q) = true → (p, q) ∈ h ∨ (q, p) ∈ h := fun p q a b c => Classical.byContradiction fun k => no ⟨(p, q), ⟨a, b, c⟩, fun m => k (.inl m), fun m => k (.inr m)⟩
    have deeper : ∀ k : Nat, ∃ e : Act S, e ∈ h ∧ k ≤ deep e := fun k => by
      induction k with
      | zero => cases h with
        | nil => exact absurd rfl n
        | cons e h => exact ⟨e, List.mem_cons_self _ _, Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨⟨p, q⟩, m, d⟩ := ih
        have r := lawful_right N l (two p q) m
        have t : There h p := (Audit46.both_there N l m).1
        have ot : N.other (kind N (two p q)) (kind N p) = true := by rw [ThreeHits.after add r.2.2, N.self, N.back, r.2.2]; rfl
        have big : k + 1 ≤ depth (two p q) := Nat.succ_le_succ d
        rcases all (two p q) p m t ot with c | c
        · exact ⟨_, c, Nat.le_trans big (Nat.le_max_left _ _)⟩
        · exact ⟨_, c, Nat.le_trans big (Nat.le_max_right _ _)⟩
    have b : ∀ h : List (Act S), ∃ B, ∀ e, e ∈ h → deep e ≤ B := fun h => by
      induction h with
      | nil => exact ⟨0, fun _ m => nomatch m⟩
      | cons e h ih =>
        obtain ⟨B, k⟩ := ih
        refine ⟨max B (deep e), fun f m => ?_⟩
        rcases List.mem_cons.1 m with c | c
        · rw [c]; exact Nat.le_max_right _ _
        · exact Nat.le_trans (k f c) (Nat.le_max_left _ _)
    obtain ⟨B, k⟩ := b h; obtain ⟨e, m, d⟩ := deeper (B + 1); have := k e m; omega
  obtain ⟨e0, k0⟩ := some_left
  obtain ⟨m, ⟨e, ⟨⟨t1, t2, oo⟩, n1, n2⟩, d1⟩, min⟩ := Audit46.least (P := fun n => ∃ e, Left e ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
  exact ⟨e, ⟨l, t1, t2, oo, n1⟩, o, n2, fun p q a b c d => Classical.byContradiction fun k => min _ (by rw [← d1]; exact d) ⟨(p, q), ⟨⟨a, b, c⟩, fun m => k (.inl m), fun m => k (.inr m)⟩, rfl⟩⟩
theorem lawful_sub (N : Net S K) {g h : List (Act S)} (s : g <:+ h) (l : Lawful N h) : Lawful N g := by obtain ⟨k, e⟩ := s; exact lawful_part N (k := k) (by rw [e]; exact l)
theorem once_sub (N : Net S K) {g h : List (Act S)} (s : g <:+ h) (o : OnceInStep N h) : OnceInStep N g := by obtain ⟨k, e⟩ := s; exact once_suffix N (k := k) (by rw [e]; exact o)
/-- whatever has happened under "once", it can go on for ever under "once" -/
theorem once_through (N : Net S K) (add : Adds N) {h : List (Act S)} (l : Lawful N h) (o : OnceInStep N h) (n : h ≠ []) : ∃ W : World (List (Act S)), W.shows [] ∧ W.shows h ∧ One W ∧ Always (Lawful N) W ∧ Always (OnceInStep N) W ∧ GoesOn W := by
  obtain ⟨W, i, one, p, g⟩ := run_on (fun g => g <:+ h ∨ (h <:+ g ∧ Lawful N g ∧ OnceInStep N g)) (.inl List.nil_suffix) (fun e g k => by
      rcases k with k | ⟨s, lg, og⟩
      · exact .inl ((List.suffix_cons _ _).trans k)
      · rcases List.suffix_cons_iff.1 s with c | c
        · exact .inl (by rw [c]; exact List.suffix_cons _ _)
        · exact .inr ⟨c, lg.1, og.1⟩) fun g k => by
      have go : ∀ g, h <:+ g → Lawful N g → OnceInStep N g → ∃ e, (e :: g <:+ h) ∨ (h <:+ e :: g ∧ Lawful N (e :: g) ∧ OnceInStep N (e :: g)) := fun g s lg og => by
        obtain ⟨e, a, b⟩ := once_next N add lg og (fun z => by rw [z] at s; exact n (List.eq_nil_of_suffix_nil s))
        exact ⟨e, .inr ⟨s.trans (List.suffix_cons _ _), a, b⟩⟩
      rcases k with k | ⟨s, lg, og⟩
      · rcases Nat.lt_or_ge g.length h.length with c | c
        · obtain ⟨e, s⟩ := one_longer k c; exact ⟨e, .inl s⟩
        · have := k.eq_of_length_le c; subst this; exact go g (List.suffix_refl _) l o
      · exact go g s lg og
  obtain ⟨g, w, e⟩ := Audit46.long i g h.length
  have : g = h := (p g w).elim (fun s => s.eq_of_length e) fun s => (s.1.eq_of_length e.symm).symm
  refine ⟨W, i, this ▸ w, one, fun g w => (p g w).elim (fun s => lawful_sub N s l) fun s => s.2.1, fun g w => (p g w).elim (fun s => once_sub N s o) fun s => s.2.2, by assumption⟩
abbrev tx : Th Bool := st false
abbrev ty : Th Bool := st true
/-- three actors, y, b and c; none of them is x: c = [x, y], b = [c, y], which means what x means -/
abbrev tc : Th Bool := two tx ty
abbrev tb : Th Bool := two tc ty
abbrev tp : Th Bool := two tx tc
/-- eight acts for all that is less than three deep, each two once; then the last act of each way -/
def ten : List (Act Bool) := [(two tp tb, ty), (two tc tb, tc), (tc, tb), (ty, tb), (tp, tb), (tc, tp), (tx, tp), (tc, ty), (tx, tc), (tx, ty)]
def onceB : List (Act Bool) → Bool | [] => true | e :: h => onceB h && !decide ((e.2, e.1) ∈ h) && (tx :: ty :: h.map fun f => two f.1 f.2).all fun p => (tx :: ty :: h.map fun f => two f.1 f.2).all fun q => !(Audit48.bn.other (kind Audit48.bn p) (kind Audit48.bn q) && decide (deep (p, q) < deep e)) || decide ((p, q) ∈ h) || decide ((q, p) ∈ h)
theorem listed {h : List (Act Bool)} {a : Th Bool} (t : There h a) : a ∈ tx :: ty :: h.map fun f => two f.1 f.2 := by
  cases a with
  | st b => cases b with
    | false => exact List.mem_cons_self _ _
    | true => exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)
  | two u v => exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_map.2 ⟨_, t, rfl⟩))
theorem onceB_is : ∀ {h : List (Act Bool)}, onceB h = true → OnceInStep Audit48.bn h
  | [], _ => trivial
  | e :: h, k => by
    unfold onceB at k; rw [Bool.and_eq_true, Bool.and_eq_true] at k; obtain ⟨⟨k1, k2⟩, k3⟩ := k
    refine ⟨onceB_is k1, fun m => ?_, fun p q a b c d => ?_⟩
    · rw [decide_eq_true m] at k2; cases k2
    have := List.all_eq_true.1 (List.all_eq_true.1 k3 p (listed a)) q (listed b)
    rw [c, decide_eq_true d] at this
    rcases Bool.or_eq_true_iff.1 this with m | m
    · exact .inl (of_decide_eq_true (by simpa using m))
    · exact .inr (of_decide_eq_true m)
theorem ten_lawful : Lawful Audit48.bn ten := by
  unfold ten
  refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨trivial, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;> refine ⟨?_, ?_, by decide, by decide⟩ <;> first | trivial | (show _ ∈ _; decide)
/-- **Three acts on x in two orders, each two met once, no act turned round, and the words are opposite.** First y, then b, then c; or first c, then b, then y. So "once" does not keep the minus of step 282 out; and this one is not the minus between [w, u] and [u, w]. -/
theorem once_lets_a_minus_in : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful Audit48.bn) W ∧ Always (OnceInStep Audit48.bn) W ∧ GoesOn W ∧
    ∃ h, W.shows h ∧ There h (two (two (two tx ty) tb) tc) ∧ There h (two (two (two tx tc) tb) ty) ∧ kind Audit48.bn (two (two (two tx ty) tb) tc) = kind Audit48.bn (two (two (two tx tc) tb) ty) ∧
      lit one_pair (two (two (two tx ty) tb) tc) = one_pair.neg (lit one_pair (two (two (two tx tc) tb) ty)) ∧ InOneOrder h := by
  have o : OnceInStep Audit48.bn ten := onceB_is (by decide)
  obtain ⟨W, i, s, one, l, oo, g⟩ := once_through Audit48.bn Audit46.bare.1 ten_lawful o (by unfold ten; exact fun e => nomatch e)
  refine ⟨W, i, one, l, oo, g, ten, s, ?_, ?_, by decide, by decide, once_one_order Audit48.bn ten_lawful o⟩
  · show _ ∈ ten; decide
  · show _ ∈ ten; decide
/-! ## 4. What "once" leaves out is which way round each making is, and nothing else -/
/-- **In a world of "once" each thing that can be made is made in just one of its forms** (the forms of a: its makings turned round in any way). So if [x, y] and [y, x] are one thing, "once" and "all of it" are the same. -/
theorem once_is_one_form_of_each (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (o : Always (OnceInStep N) W) (g : GoesOn W) : ∀ a, Right N a → ∃ b, (b ∈ forms a ∧ ∃ h, W.shows h ∧ There h b) ∧ ∀ c, (c ∈ forms a ∧ ∃ h, W.shows h ∧ There h c) → c = b := fun a => by
  have meet := (once_is_enough N all every i one l o g).1
  induction a with
  | st s => exact fun _ => ⟨st s, ⟨List.mem_cons_self _ _, [], i, trivial⟩, fun c ⟨m, _⟩ => (List.mem_cons.1 m).elim id fun m => nomatch m⟩
  | two u v iu iv =>
    intro r
    obtain ⟨u', ⟨fu, hu, su, tu⟩, uu⟩ := iu r.1; obtain ⟨v', ⟨fv, hv, sv, tv⟩, uv⟩ := iv r.2.1
    have ku := (keeps N fu).1; have kv := (keeps N fv).1
    have join : ∃ h, W.shows h ∧ There h u' ∧ There h v' := (one hu hv su sv).elim (fun s => ⟨hv, sv, there_more s tu, tv⟩) fun s => ⟨hu, su, tu, there_more s tv⟩
    obtain ⟨h, s, t1, t2⟩ := join
    obtain ⟨k, sk, m⟩ := meet h u' v' s t1 t2 (by rw [ku, kv]; exact r.2.2)
    have form : ∀ c, (c ∈ forms (two u v) ∧ ∃ h, W.shows h ∧ There h c) → (c = two u' v' ∨ c = two v' u') ∧ ∃ h, W.shows h ∧ There h c := fun c ⟨m, h, s, t⟩ => by
      obtain ⟨p, q, e, k⟩ := mem_two.1 m; subst e
      have b := Audit46.both_there N (l h s) t
      refine ⟨k.imp (fun ⟨a, b'⟩ => by rw [uu p ⟨a, h, s, b.1⟩, uv q ⟨b', h, s, b.2⟩]) fun ⟨a, b'⟩ => by rw [uv p ⟨a, h, s, b.1⟩, uu q ⟨b', h, s, b.2⟩], h, s, t⟩
    have not_both : ∀ h h', W.shows h → W.shows h' → (u', v') ∈ h → (v', u') ∈ h' → False := fun h h' s s' m m' =>
      (one h h' s s').elim (fun q => once_one_order N (l h' s') (o h' s') _ _ (q.subset m) m') fun q => once_one_order N (l h s) (o h s) _ _ m (q.subset m')
    rcases m with m | m
    · refine ⟨two u' v', ⟨mem_two.2 ⟨_, _, rfl, .inl ⟨fu, fv⟩⟩, k, sk, m⟩, fun c hc => ?_⟩
      obtain ⟨e, h, s, t⟩ := form c hc
      rcases e with e | e
      · exact e
      · rw [e] at t; exact (not_both k h sk s m t).elim
    · refine ⟨two v' u', ⟨mem_two.2 ⟨_, _, rfl, .inr ⟨fv, fu⟩⟩, k, sk, m⟩, fun c hc => ?_⟩
      obtain ⟨e, h, s, t⟩ := form c hc
      rcases e with e | e
      · rw [e] at t; exact (not_both h k s sk t m).elim
      · exact e
/-! ## 5. Other starts: "once" need not say who -/
/-- made with the right one first, all the way down. ld: who goes first, by what the two mean -/
def Good (N : Net S K) (ld : K → K → Bool) : Th S → Prop | st _ => True | two u v => Good N ld u ∧ Good N ld v ∧ ld (kind N u) (kind N v) = true
def LedBy (N : Net S K) (ld : K → K → Bool) : List (Act S) → Prop | [] => True | e :: h => LedBy N ld h ∧ ld (kind N e.1) (kind N e.2) = true ∧ ∀ p q, Good N ld (two p q) → deep (p, q) < deep e → (p, q) ∈ h
theorem ledby_good (N : Net S K) (ld : K → K → Bool) : ∀ {h : List (Act S)}, Lawful N h → LedBy N ld h → ∀ a, There h a → Good N ld a
  | [], _, _, a, t => by cases a with
    | st s => trivial
    | two u v => cases t
  | (u, v) :: h, l, d, a, t => by
    cases a with
    | st s => trivial
    | two p q =>
      rcases List.mem_cons.1 t with c | c
      · injection c with c1 c2; rw [c1, c2]; exact ⟨ledby_good N ld l.1 d.1 _ l.2.1, ledby_good N ld l.1 d.1 _ l.2.2.1, d.2.1⟩
      · exact ledby_good N ld l.1 d.1 (two p q) c
theorem ledby_low (N : Net S K) (ld : K → K → Bool) : ∀ {h : List (Act S)}, LedBy N ld h → ∀ e, e ∈ h → ∀ p q, Good N ld (two p q) → deep (p, q) < deep e → (p, q) ∈ h
  | _ :: h, d, e, m, p, q, f, lt => by
    rcases List.mem_cons.1 m with c | c
    · exact List.mem_cons_of_mem _ (d.2.2 p q f (by rw [← c]; exact lt))
    · exact List.mem_cons_of_mem _ (ledby_low N ld d.1 e c p q f lt)
/-- Any rule for who goes first that says just one of each two others gives a world of "once" in which just the things made so are made. -/
theorem led_world (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (ld : K → K → Bool) (either : ∀ j k, N.other j k = true → ld j k = !ld k j) (only : ∀ j k, ld j k = true → ld k j = false ∧ N.other j k = true) (deepen : ∀ n, ∃ p q, Good N ld (two p q) ∧ n ≤ deep (p, q)) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (OnceInStep N) W ∧ GoesOn W ∧ ∀ a, (∃ h, W.shows h ∧ There h a) ↔ Good N ld a := by
  have next : ∀ h, Lawful N h ∧ LedBy N ld h → ∃ e, Lawful N (e :: h) ∧ LedBy N ld (e :: h) := fun h ⟨l, d⟩ => by
    have some_left : ∃ e : Act S, Good N ld (two e.1 e.2) ∧ e ∉ h := by
      refine Classical.byContradiction fun no => ?_
      have b : ∀ h : List (Act S), ∃ B, ∀ e, e ∈ h → deep e ≤ B := fun h => by
        induction h with
        | nil => exact ⟨0, fun _ m => nomatch m⟩
        | cons e h ih =>
          obtain ⟨B, k⟩ := ih
          refine ⟨max B (deep e), fun f m => ?_⟩
          rcases List.mem_cons.1 m with c | c
          · rw [c]; exact Nat.le_max_right _ _
          · exact Nat.le_trans (k f c) (Nat.le_max_left _ _)
      obtain ⟨B, k⟩ := b h
      obtain ⟨p, q, f, dd⟩ := deepen (B + 1)
      have := k (p, q) (Classical.byContradiction fun c => no ⟨(p, q), f, c⟩); omega
    obtain ⟨e0, k0⟩ := some_left
    obtain ⟨n, ⟨⟨u, v⟩, ⟨f, nu⟩, d1⟩, min⟩ := Audit46.least (P := fun n => ∃ e : Act S, (Good N ld (two e.1 e.2) ∧ e ∉ h) ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
    have less : ∀ p q, Good N ld (two p q) → deep (p, q) < n → (p, q) ∈ h := fun p q fp lt => Classical.byContradiction fun c => min _ lt ⟨(p, q), ⟨fp, c⟩, rfl⟩
    have there : ∀ a, Good N ld a → depth a ≤ n → There h a := fun a fa da => by
      cases a with
      | st s => trivial
      | two p q => exact less p q fa da
    have d1 : max (depth u) (depth v) = n := d1
    exact ⟨(u, v), ⟨l, there u f.1 (by omega), there v f.2.1 (by omega), (only _ _ f.2.2).2, nu⟩, d, f.2.2, fun p q fp lt => less p q fp (by rw [← d1]; exact lt)⟩
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => Lawful N h ∧ LedBy N ld h) ⟨trivial, trivial⟩ (fun _ _ k => ⟨k.1.1, k.2.1⟩) next
  have main : ∀ {h : List (Act S)}, Lawful N h → LedBy N ld h → OnceInStep N h := fun {h} => by
    induction h with
    | nil => exact fun _ _ => trivial
    | cons e h ih =>
      intro l d
      refine ⟨ih l.1 d.1, fun m => ?_, fun p q tp tq o lt => ?_⟩
      · have a := (ledby_good N ld l.1 d.1 (two e.2 e.1) m).2.2; rw [(only _ _ d.2.1).1] at a; cases a
      · have fp := ledby_good N ld l.1 d.1 p tp; have fq := ledby_good N ld l.1 d.1 q tq
        cases c : ld (kind N p) (kind N q) with
        | true => exact .inl (d.2.2 p q ⟨fp, fq, c⟩ lt)
        | false =>
          have c' : ld (kind N q) (kind N p) = true := by have := either _ _ o; rw [c] at this; revert this; cases ld (kind N q) (kind N p) <;> decide
          exact .inr (d.2.2 q p ⟨fq, fp, c'⟩ (by show max _ _ < _; rw [Nat.max_comm]; exact lt))
  refine ⟨W, i, one, fun h w => (p h w).1, fun h w => main (p h w).1 (p h w).2, go, fun a => ⟨fun ⟨h, w, t⟩ => ledby_good N ld (p h w).1 (p h w).2 a t, fun f => ?_⟩⟩
  cases a with
  | st s => exact ⟨[], i, trivial⟩
  | two u v => obtain ⟨g, wg, e, m, d⟩ := far_enough N all every i (fun h w => (p h w).1) go (deep (u, v) + 1); exact ⟨g, wg, ledby_low N ld (p g wg).2 e m u v f d⟩
/-- round: x before y, y before [x, y], [x, y] before x -/
def along (j k : Fin 4) : Bool := (decide (j = 1) && decide (k = 2)) || (decide (j = 2) && decide (k = 3)) || (decide (j = 3) && decide (k = 1))
/-- three start items, other to each other -/
def tn : Net (Fin 3) (Fin 4) := pair fun i => i.succ
/-- each start item becomes the next -/
def turnOn : Th (Fin 3) → Th (Fin 3) | st i => st (i + 1) | two u v => two (turnOn u) (turnOn v)
def tk (k : Fin 4) : Fin 4 := if k = 1 then 2 else if k = 2 then 3 else if k = 3 then 1 else 0
theorem kind_on (a : Th (Fin 3)) : kind tn (turnOn a) = tk (kind tn a) := by
  induction a with
  | st i => revert i; decide
  | two u v iu iv =>
    show Count.plus (kind tn (turnOn u)) (kind tn (turnOn v)) = _; rw [iu, iv]
    have : ∀ j k : Fin 4, Count.plus (tk j) (tk k) = tk (Count.plus j k) := by decide
    exact this _ _
theorem good_on (a : Th (Fin 3)) : Good tn along (turnOn a) ↔ Good tn along a := by
  induction a with
  | st i => exact Iff.rfl
  | two u v iu iv =>
    show Good tn along (turnOn u) ∧ Good tn along (turnOn v) ∧ along (kind tn (turnOn u)) (kind tn (turnOn v)) = true ↔ _
    have : ∀ j k : Fin 4, along (tk j) (tk k) = along j k := by decide
    rw [iu, iv, kind_on, kind_on, this]; exact Iff.rfl
/-- x, [x, y], then always the next one round -/
def spin : Nat → Th (Fin 3) | 0 => st 0 | n + 1 => two (spin n) (if kind tn (spin n) = 1 then st 1 else if kind tn (spin n) = 2 then st 2 else st 0)
theorem spin_good (n : Nat) : Good tn along (spin n) ∧ kind tn (spin n) ≠ 0 ∧ depth (spin n) = n := by
  induction n with
  | zero => exact ⟨trivial, by decide, rfl⟩
  | succ n ih =>
    obtain ⟨g, z, d⟩ := ih
    have c : ∀ k : Fin 4, k ≠ 0 → k = 1 ∨ k = 2 ∨ k = 3 := by decide
    have deep1 : ∀ i, depth (two (spin n) (st i)) = n + 1 := fun i => by show max (depth (spin n)) 0 + 1 = _; rw [d, Nat.max_zero]
    rcases c _ z with c | c | c
    · have e : spin (n + 1) = two (spin n) (st 1) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, trivial, by rw [c]; decide⟩, by show Count.plus (kind tn (spin n)) 2 ≠ 0; rw [c]; decide, deep1 _⟩
    · have e : spin (n + 1) = two (spin n) (st 2) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, trivial, by rw [c]; decide⟩, by show Count.plus (kind tn (spin n)) 3 ≠ 0; rw [c]; decide, deep1 _⟩
    · have e : spin (n + 1) = two (spin n) (st 0) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, trivial, by rw [c]; decide⟩, by show Count.plus (kind tn (spin n)) 1 ≠ 0; rw [c]; decide, deep1 _⟩
/-- **From three start items other to each other, "once" can treat all three alike:** one way, each two met once, and what is made is the same when each start item becomes the next. Nobody is singled out. What is chosen is one way round. -/
theorem once_that_names_nobody : ∃ W : World (List (Act (Fin 3))), W.shows [] ∧ One W ∧ Always (Lawful tn) W ∧ Always (OnceInStep tn) W ∧ GoesOn W ∧ ∀ a, (∃ h, W.shows h ∧ There h a) ↔ ∃ h, W.shows h ∧ There h (turnOn a) := by
  obtain ⟨W, i, one, l, o, g, m⟩ := led_world tn [0, 1, 2] (by decide) along (by show ∀ j k, Count.other j k = true → along j k = !along k j; decide) (by show ∀ j k, along j k = true → along k j = false ∧ Count.other j k = true; decide) fun n => by
    have s := (spin_good (n + 1)); exact ⟨spin n, _, s.1, by show n ≤ max (depth (spin n)) _; rw [(spin_good n).2.2]; exact Nat.le_max_left _ _⟩
  exact ⟨W, i, one, l, o, g, fun a => by rw [m, m, good_on]⟩
end AuditOnce
#print axioms AuditOnce.side_by_side_does_not_lean
#print axioms AuditOnce.never_even_twice
#print axioms AuditOnce.the_first_leans
#print axioms AuditOnce.own_step_does_not_say_either
#print axioms AuditOnce.own_reads_what_is_there
#print axioms AuditOnce.so_does_every_rule
#print axioms AuditOnce.not_by_comparing
#print axioms AuditOnce.once_lets_a_minus_in
#print axioms AuditOnce.once_is_one_form_of_each
#print axioms AuditOnce.led_world
#print axioms AuditOnce.once_that_names_nobody
