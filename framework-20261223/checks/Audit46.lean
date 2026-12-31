/-
Audit46.lean -- audit of HAPPEN.md, Happen.lean and Two.lean (round 46). Lean 4.15.0, core only. No `sorry`. Imports Two.
1. `both_ways_says_nothing`   a rule that is found wrong if it is wrong, and found right if it is right, says nothing at all.
   `one_more_is_found_right`  "there is more than h" is found right as soon as it is so.
   `two_worlds`               rules that compare two worlds: both may stop too.
2. `half_done`                "a half-done pair is finished next" is testable. It says which act is next, if there is one. It does not say that there is one.
3. `Due f`: by f(p, q) acts (p, q) is done. `due_is_enough`  testable, and with "it goes on" it gives all of it.
   `all_comes_apart`          all of it is: it goes on, and there is some such f.
   `no_weakest`               any testable rule that turns "it goes on" into "all of it" shuts out some world in which all of it is made. So none is the weakest, and "in step" is not either.
4. `OwnStep`: each thing meets the less deep before the deeper. It looks at the two, at how deep things are, and at the own past acts of the two (`own`), and at no other act.
   `own_step_is_enough`       if every thing is other to one at least of any two others (the bare frame: `bare`), then with "it goes on" it gives all of it. No beat is shared.
   `own_step_world`           and it never gets stuck: there is a world that keeps it and goes on.
5. `comparing_tests_nothing`  one who sees what all things there mean, but not what was made: no rule on acts that lets nothing happen can be tested by him, if he does not know the start.
   `a_repeat_unseen`          and also if he does: [x, y] twice looks like [x, y] and [y, x].
6. `it_needs_the_law`         that a thing proves the acts under it needs the rule that makers must be there.
-/
import Two
namespace Audit46
open Audit44 Th Happen Two
/-! ## 1. Found right, found wrong -/
section any
variable {R : Type} [Rec R]
open Rec
/-- wherever the rule holds, some record there shows it -/
def FoundRight (H : World R → Prop) : Prop := ∀ W, H W → ∃ h, W.shows h ∧ ∀ V : World R, V.shows h → H V
/-- **Tested both ways, it says nothing.** b: the empty record. -/
theorem both_ways_says_nothing {H : World R → Prop} (t : Testable H) (c : FoundRight H) {b : R} (empty : ∀ g, le b g) {W : World R} {h : R} (s : W.shows h) (k : H W) : ∀ (V : World R) (g : R), V.shows g → H V := fun V g sg => by
  obtain ⟨r, a, f⟩ := c _ (not_even_a_first t k s empty).1
  exact f V (V.down (trans a (empty g)) sg)
theorem one_more_is_found_right (h : R) : FoundRight fun W : World R => More W h := fun _ ⟨g, a, b, n⟩ => ⟨g, a, fun _ v => ⟨g, v, b, n⟩⟩
/-- **Two worlds side by side.** A rule about both that is found broken on some record of each. -/
theorem two_worlds {R' : Type} [Rec R'] {H : World R → World R' → Prop} (t : ∀ W W', ¬ H W W' → ∃ g g', W.shows g ∧ W'.shows g' ∧ ∀ V V', V.shows g → V'.shows g' → ¬ H V V') {W : World R} {W' : World R'} (k : H W W') {h : R} {h' : R'} (s : W.shows h) (s' : W'.shows h') : H (stop h) (stop h') :=
  Classical.byContradiction fun n => let ⟨_, _, a, a', b⟩ := t _ _ n; b W W' (W.down a s) (W'.down a' s') k
end any
variable {S K : Type}
/-! ## 2. Half done -/
/-- if the last act has not been done the other way round, that is what comes next -/
def Finish : List (Act S) → Prop | [] => True | e :: h => Finish h ∧ ∀ u v k, h = (u, v) :: k → (v, u) ∉ k → e = (v, u)
theorem half_done (x y : S) : Testable (Always (S := S) Finish) ∧ Always Finish (stop [((st x, st y) : Act S)]) ∧ (stop [((st x, st y) : Act S)]).shows [(st x, st y)] ∧ ∀ W, Always Finish W → ∀ e, W.shows (e :: [((st x, st y) : Act S)]) → e = (st y, st x) := by
  refine ⟨always_testable _, fun g s => ?_, List.suffix_refl _, fun W f e s => (f _ s).2 _ _ _ rfl (fun m => nomatch m)⟩
  have two : Finish [((st x, st y) : Act S)] := ⟨trivial, fun _ _ _ e => nomatch e⟩
  rcases List.suffix_cons_iff.1 (show g <:+ _ from s) with e | e
  · rw [e]; exact two
  · rw [List.eq_nil_of_suffix_nil e]; trivial
/-! ## 3. What goes with "it goes on" -/
/-- by the time there are f (p, q) acts, (p, q) is one of them -/
def Due (N : Net S K) (f : Act S → Nat) (h : List (Act S)) : Prop := ∀ p q, Right N (two p q) → f (p, q) ≤ h.length → (p, q) ∈ h
theorem long {W : World (List (Act S))} (i : W.shows []) (g : GoesOn W) (n : Nat) : ∃ h, W.shows h ∧ h.length = n := by
  induction n with
  | zero => exact ⟨[], i, rfl⟩
  | succ n ih => obtain ⟨h, w, e⟩ := ih; obtain ⟨f, w'⟩ := g h w; exact ⟨f :: h, w', by rw [List.length_cons, e]⟩
theorem due_is_enough (N : Net S K) (f : Act S → Nat) {W : World (List (Act S))} (i : W.shows []) (d : Always (Due N f) W) (g : GoesOn W) : All N W := fun a r => by
  cases a with
  | st s => exact ⟨[], i, trivial⟩
  | two p q => obtain ⟨h, w, e⟩ := long i g (f (p, q)); exact ⟨h, w, d h w p q r (Nat.le_of_eq e.symm)⟩
/-- **All of it = it goes on, and there is some list of latest times.** Which list, is not said. -/
theorem all_comes_apart (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {W : World (List (Act S))} (i : W.shows []) (one : One W) : All N W ↔ GoesOn W ∧ ∃ f, Always (Due N f) W := by
  refine ⟨fun a => ⟨all_is_going_on N new xy one a, ?_⟩, fun ⟨g, f, d⟩ => due_is_enough N f i d g⟩
  have pick : ∀ e : Act S, ∃ n, Right N (two e.1 e.2) → ∃ h, W.shows h ∧ e ∈ h ∧ h.length = n := fun e => by
    rcases Classical.em (Right N (two e.1 e.2)) with r | r
    · obtain ⟨h, w, t⟩ := a _ r; exact ⟨h.length, fun _ => ⟨h, w, t, rfl⟩⟩
    · exact ⟨0, fun k => absurd k r⟩
  refine ⟨fun e => Classical.choose (pick e), fun g wg p q r l => ?_⟩
  obtain ⟨h, w, m, e⟩ := Classical.choose_spec (pick (p, q)) r
  have l : h.length ≤ g.length := by rw [e]; exact l
  rcases one g h wg w with s | s
  · rw [s.eq_of_length_le l]; exact m
  · exact s.subset m
/-- **No testable partner is the weakest.** -/
theorem no_weakest (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {T : World (List (Act S)) → Prop} (t : Testable T)
    (enough : ∀ W, W.shows [] → One W → Always (Lawful N) W → T W → GoesOn W → All N W) : ∃ W, W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ All N W ∧ ¬ T W := by
  refine Classical.byContradiction fun no => ?_
  obtain ⟨W, ⟨i, one, l, g⟩, n⟩ := any_one_can_wait N new xy (st x, st y)
  rcases Classical.em (T W) with k | k
  · obtain ⟨h, w, m⟩ := enough W i one l k g (two (st x) (st y)) ⟨trivial, trivial, xy⟩; exact n h w m
  · obtain ⟨h, w, b⟩ := t W k
    obtain ⟨V, v, i', one', l', _, a⟩ := can_go_on_to_all N all every (l h w)
    exact no ⟨V, i', one', l', a, b V v⟩
/-! ## 4. Each thing in its own step -/
/-- u has met, as the first of the two, all others that are less deep than v; and v all others that are less deep than u -/
def Waits (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → (N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h) ∧ (N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h)
def OwnStep (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => OwnStep N h ∧ Waits N h e.1 e.2
/-- **It looks at the own past acts of the two, and at no other act.** -/
theorem own (N : Net S K) {h h' : List (Act S)} {u v : Th S} (same : ∀ w, ((u, w) ∈ h ↔ (u, w) ∈ h') ∧ ((v, w) ∈ h ↔ (v, w) ∈ h')) : Waits N h u v ↔ Waits N h' u v :=
  ⟨fun k w r => ⟨fun o d => (same w).1.1 ((k w r).1 o d), fun o d => (same w).2.1 ((k w r).2 o d)⟩, fun k w r => ⟨fun o d => (same w).1.2 ((k w r).1 o d), fun o d => (same w).2.2 ((k w r).2 o d)⟩⟩
theorem waited (N : Net S K) {h : List (Act S)} (s : OwnStep N h) {u v : Th S} (m : (u, v) ∈ h) : Waits N h u v := by
  induction h with
  | nil => cases m
  | cons e h ih =>
    have k : Waits N h u v := by
      rcases List.mem_cons.1 m with c | c
      · have := s.2; rw [← c] at this; exact this
      · exact ih s.1 c
    exact fun w r => ⟨fun o d => List.mem_cons_of_mem _ ((k w r).1 o d), fun o d => List.mem_cons_of_mem _ ((k w r).2 o d)⟩
theorem both_there (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (m : (u, v) ∈ h) : There h u ∧ There h v := by
  induction h with
  | nil => cases m
  | cons e h ih =>
    obtain ⟨p, q⟩ := e
    have k : There h u ∧ There h v := by
      rcases List.mem_cons.1 m with c | c
      · injection c with c1 c2; rw [c1, c2]; exact ⟨l.2.1, l.2.2.1⟩
      · exact ih l.1 c
    exact ⟨there_more (List.suffix_cons _ _) k.1, there_more (List.suffix_cons _ _) k.2⟩
/-- comparing adds up -/
def Adds (N : Net S K) : Prop := ∀ a b c, N.other a b = true → N.other c (N.plus a b) = xor (N.other c a) (N.other c b)
/-- of two others, everything there can be is other to one at least -/
def Tells (N : Net S K) : Prop := ∀ p q v, Right N (two p q) → Right N v → N.other (kind N v) (kind N p) = true ∨ N.other (kind N v) (kind N q) = true
/-- something made of (p, q), not much deeper, is other to v -/
theorem child (N : Net S K) (add : Adds N) (tell : Tells N) {p q v : Th S} (r : Right N (two p q)) (rv : Right N v) : ∃ d, Right N d ∧ (p, q) ∈ into d ∧ depth d ≤ deep (p, q) + 2 ∧ N.other (kind N v) (kind N d) = true := by
  have pq := r.2.2
  have a := add _ _ (kind N v) pq
  cases h1 : N.other (kind N v) (kind N p) <;> cases h2 : N.other (kind N v) (kind N q)
  · rcases tell p q v r rv with t | t
    · rw [h1] at t; cases t
    · rw [h2] at t; cases t
  · exact ⟨two p q, r, List.mem_cons_self _ _, Nat.le_succ _, by show N.other _ (N.plus _ _) = true; rw [a, h1, h2]; rfl⟩
  · exact ⟨two p q, r, List.mem_cons_self _ _, Nat.le_succ _, by show N.other _ (N.plus _ _) = true; rw [a, h1, h2]; rfl⟩
  · have o : N.other (N.plus (kind N p) (kind N q)) (kind N q) = true := by rw [N.back, add _ _ _ pq, N.self, N.back, pq]; rfl
    refine ⟨two (two p q) q, ⟨r, r.2.1, o⟩, List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _)), ?_, ?_⟩
    · show max (max (depth p) (depth q) + 1) (depth q) + 1 ≤ max (depth p) (depth q) + 2
      exact Nat.succ_le_succ (Nat.max_le.2 ⟨Nat.le_refl _, Nat.le_succ_of_le (Nat.le_max_right _ _)⟩)
    · show N.other _ (N.plus (N.plus _ _) _) = true; rw [add _ _ _ o, a, h1, h2]; rfl
/-- **Each thing in its own step, and it goes on: then all of it is made.** No beat, and no look at what others have done. -/
theorem own_step_is_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Tells N) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (s : Always (OwnStep N) W) (g : GoesOn W) : All N W := by
  intro a ra; cases a with
  | st c => exact ⟨[], i, trivial⟩
  | two p q =>
    refine Classical.byContradiction fun no => ?_
    have not : ∀ h, W.shows h → (p, q) ∉ h := fun h w m => no ⟨h, w, m⟩
    -- whoever acts, acts with nothing much deeper than the act that is left out
    have low : ∀ h, W.shows h → ∀ e, e ∈ h → depth e.1 ≤ deep (p, q) + 2 ∧ depth e.2 ≤ deep (p, q) + 2 := fun h w e m => by
      have rr := lawful_right N (l h w) (two e.1 e.2) m
      have wt := waited N (s h w) (u := e.1) (v := e.2) m
      constructor
      · refine Nat.le_of_not_lt fun big => ?_
        obtain ⟨d, rd, pd, dd, od⟩ := child N add tell ra rr.2.1
        exact not h w (it_tells N (l h w) d (both_there N (l h w) ((wt d rd).2 od (Nat.lt_of_le_of_lt dd big))).2 _ pd)
      · refine Nat.le_of_not_lt fun big => ?_
        obtain ⟨d, rd, pd, dd, od⟩ := child N add tell ra rr.1
        exact not h w (it_tells N (l h w) d (both_there N (l h w) ((wt d rd).1 od (Nat.lt_of_le_of_lt dd big))).2 _ pd)
    have short : ∀ h, W.shows h → h.length ≤ (level N all (deep (p, q) + 3)).length := fun h w => by
      have := not_more (l := h.map fun e => two e.1 e.2) (l' := level N all (deep (p, q) + 3)) (List.pairwise_map.2 ((lawful_once N (l h w)).imp fun ne e => ne (by injection e with e1 e2; exact Prod.ext e1 e2))) fun b m => by
        obtain ⟨e, me, r⟩ := List.mem_map.1 m; subst r
        exact (level_is N all every _ _).2 ⟨lawful_right N (l h w) (two e.1 e.2) me, Nat.succ_le_succ (Nat.max_le.2 (low h w e me))⟩
      rwa [List.length_map] at this
    obtain ⟨h, w, e⟩ := long i g ((level N all (deep (p, q) + 3)).length + 1)
    have := short h w; omega
theorem least {P : Nat → Prop} : ∀ n, P n → ∃ m, P m ∧ ∀ k, k < m → ¬ P k := fun n => by
  induction n using Nat.strongRecOn with
  | _ n ih =>
    intro p; rcases Classical.em (∃ k, k < n ∧ P k) with h | h
    · obtain ⟨k, l, q⟩ := h; exact ih k l q
    · exact ⟨n, p, fun k l q => h ⟨k, l, q⟩⟩
def low (e : Act S) : Nat := min (depth e.1) (depth e.2)
/-- there is always an act that may be done -/
theorem never_stuck (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) (s : OwnStep N h) : ∃ e, Lawful N (e :: h) ∧ OwnStep N (e :: h) := by
  let Left : Act S → Prop := fun e => Right N (two e.1 e.2) ∧ e ∉ h
  have some_left : ∃ e, Left e := by
    obtain ⟨a, r, n⟩ := always_left N new xy h
    cases a with
    | st s => exact absurd trivial n
    | two p q => exact ⟨(p, q), r, n⟩
  obtain ⟨e0, k0⟩ := some_left
  obtain ⟨n, ⟨e1, k1, d1⟩, min1⟩ := least (P := fun n => ∃ e, Left e ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
  obtain ⟨j, ⟨⟨u, v⟩, ⟨r, nu⟩, d2, d3⟩, min2⟩ := least (P := fun j => ∃ e, Left e ∧ deep e = n ∧ low e = j) (low e1) ⟨e1, k1, d1, rfl⟩
  have less : ∀ e : Act S, Right N (two e.1 e.2) → deep e < n → e ∈ h := fun e re d => Classical.byContradiction fun c => min1 _ d ⟨e, ⟨re, c⟩, rfl⟩
  have less' : ∀ e : Act S, Right N (two e.1 e.2) → deep e = n → low e < j → e ∈ h := fun e re d d' => Classical.byContradiction fun c => min2 _ d' ⟨e, ⟨re, c⟩, d, rfl⟩
  have there : ∀ a : Th S, Right N a → depth a ≤ n → There h a := fun a ra da => by
    cases a with
    | st s => trivial
    | two p q => exact less (p, q) ra (Nat.lt_of_succ_le da)
  have d2 : max (depth u) (depth v) = n := d2
  have d3 : min (depth u) (depth v) = j := d3
  have go : ∀ a b w : Th S, Right N a → Right N w → N.other (kind N a) (kind N w) = true → max (depth a) (depth b) = n → min (depth a) (depth b) = j → depth w < depth b → (a, w) ∈ h := fun a b w ra rw' o m1 m2 dw => by
    have rr : Right N (two a w) := ⟨ra, rw', o⟩
    rcases Nat.lt_or_ge (max (depth a) (depth w)) n with c | c
    · exact less (a, w) rr c
    · have e : max (depth a) (depth w) = n := by omega
      exact less' (a, w) rr e (by show min (depth a) (depth w) < j; omega)
  exact ⟨(u, v), ⟨l, there u r.1 (by omega), there v r.2.1 (by omega), r.2.2, nu⟩, s, fun w rw' => ⟨fun o d => go u v w r.1 rw' o d2 d3 d, fun o d => go v u w r.2.1 rw' o (by rw [Nat.max_comm]; exact d2) (by rw [Nat.min_comm]; exact d3) d⟩⟩
/-- **There is a world that keeps it and goes on.** -/
theorem own_step_world (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (OwnStep N) W ∧ GoesOn W := by
  let run : Nat → { h : List (Act S) // Lawful N h ∧ OwnStep N h } := fun n => Nat.rec ⟨[], trivial, trivial⟩ (fun _ g => ⟨Classical.choose (never_stuck N new xy g.2.1 g.2.2) :: g.1, Classical.choose_spec (never_stuck N new xy g.2.1 g.2.2)⟩) n
  have grow : ∀ n, ∃ e, (run (n + 1)).1 = e :: (run n).1 := fun n => ⟨_, rfl⟩
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => obtain ⟨e, q⟩ := grow (n + j); exact ih.trans (by show _ <:+ (run (n + j + 1)).1; rw [q]; exact List.suffix_cons _ _)
  have own_part : ∀ {g : List (Act S)} {k}, OwnStep N (k ++ g) → OwnStep N g := fun {g k} => by
    induction k with
    | nil => exact id
    | cons e k ih => exact fun h => ih h.1
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix (a.trans (grows n j)) b'
  · rintro g ⟨n, k, e⟩; exact lawful_part N (k := k) (by rw [e]; exact (run n).2.1)
  · rintro g ⟨n, k, e⟩; exact own_part (k := k) (by rw [e]; exact (run n).2.2)
  · rintro g ⟨n, k, e⟩
    rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
    · subst z; obtain ⟨f, q⟩ := grow n; exact ⟨f, n + 1, by rw [q, ← e]; exact List.suffix_refl _⟩
    · exact ⟨b, n, k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩
/-- one x (false) and one y (true) -/
def bareNet : Net Bool (Fin 4) := pair fun b => if b then 2 else 1
theorem bare_kind : ∀ a : Th Bool, Right bareNet a → kind bareNet a ≠ 0 := fun a => by
  induction a with
  | st s => intro _; cases s <;> decide
  | two u v iu iv =>
    intro r; have := r.2.2; revert this
    show Count.other (kind bareNet u) (kind bareNet v) = true → Count.plus (kind bareNet u) (kind bareNet v) ≠ 0
    generalize kind bareNet u = p; generalize kind bareNet v = q; revert p q; decide
theorem bare : Adds bareNet ∧ Tells bareNet ∧ (∀ a b, bareNet.other a b = true → bareNet.other (bareNet.plus a b) b = true) ∧ bareNet.other (bareNet.k false) (bareNet.k true) = true := by
  refine ⟨by show ∀ a b c, Count.other a b = true → Count.other c (Count.plus a b) = xor (Count.other c a) (Count.other c b); decide, fun p q v r rv => ?_, by show ∀ a b, Count.other a b = true → Count.other (Count.plus a b) b = true; decide, by decide⟩
  have o := r.2.2; have nv := bare_kind v rv; revert o nv
  show Count.other (kind bareNet p) (kind bareNet q) = true → _ → Count.other (kind bareNet v) (kind bareNet p) = true ∨ Count.other (kind bareNet v) (kind bareNet q) = true
  generalize kind bareNet p = a; generalize kind bareNet q = b; generalize kind bareNet v = c; revert a b c; decide
/-- **In the bare frame:** each thing in its own step, testable, one line "it goes on", and all of it, together, with no beat. -/
theorem in_the_bare_frame : Testable (Always (OwnStep bareNet)) ∧ (∀ W : World (List (Act Bool)), W.shows [] → Always (Lawful bareNet) W → Always (OwnStep bareNet) W → GoesOn W → All bareNet W) ∧ ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bareNet) W ∧ Always (OwnStep bareNet) W ∧ GoesOn W :=
  ⟨always_testable _, fun _ i l s g => own_step_is_enough bareNet [false, true] (by decide) bare.1 bare.2.1 i l s g, own_step_world bareNet bare.2.2.1 bare.2.2.2⟩
/-! ## 5. One who only compares -/
/-- what all things that are there mean, given and made, one by one -/
def view (N : Net S K) (all : List S) (h : List (Act S)) : List K := all.map N.k ++ h.map fun e => kind N (two e.1 e.2)
/-- **By comparing alone no rule on acts can be tested.** H: a rule, for any start. none: it lets nothing happen. -/
theorem comparing_tests_nothing (H : (S : Type) → Net S K → List S → World (List (Act S)) → Prop) (none : ∀ S N all, H S N all (stop []))
    (t : ∀ S N all W, ¬ H S N all W → ∃ h, W.shows h ∧ ∀ S' (N' : Net S' K) all' V h', V.shows h' → N'.plus = N.plus → N'.other = N.other → view N' all' h' = view N all h → ¬ H S' N' all' V) : ∀ S N all W, H S N all W := fun S N all W =>
  Classical.byContradiction fun n => by
    obtain ⟨h, _, b⟩ := t S N all W n
    refine b (Nat × K) ⟨Prod.snd, N.plus, N.other, N.swap, N.back, N.self⟩ (view N all h).enum (stop []) [] (List.suffix_refl _) rfl rfl ?_ (none _ _ _)
    show (view N all h).enum.map Prod.snd ++ [] = _; rw [List.append_nil, List.enum_map_snd]
/-- **Also with a known start:** the same act twice looks like the act and its turned round. -/
theorem a_repeat_unseen (N : Net S K) (all : List S) (u v : Th S) (h : List (Act S)) : view N all ((u, v) :: (u, v) :: h) = view N all ((v, u) :: (u, v) :: h) := by
  show _ ++ (N.plus _ _ :: _) = _ ++ (N.plus _ _ :: _); rw [N.swap (kind N u)]
/-! ## 6. What the proof of the past needs -/
/-- Without the rule that makers must be there, [[x, y], y] can be there and [x, y] was never made. -/
theorem it_needs_the_law (x y : S) : There [((two (st x) (st y), st y) : Act S)] (two (two (st x) (st y)) (st y)) ∧ (st x, st y) ∈ into (two (two (st x) (st y)) (st y)) ∧ (st x, st y) ∉ [((two (st x) (st y), st y) : Act S)] :=
  ⟨List.mem_cons_self _ _, List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _)), fun m => (List.mem_cons.1 m).elim (fun e => by injection e with e; cases e) fun e => nomatch e⟩
end Audit46
#print axioms Audit46.both_ways_says_nothing
#print axioms Audit46.two_worlds
#print axioms Audit46.half_done
#print axioms Audit46.due_is_enough
#print axioms Audit46.all_comes_apart
#print axioms Audit46.no_weakest
#print axioms Audit46.own_step_is_enough
#print axioms Audit46.own_step_world
#print axioms Audit46.in_the_bare_frame
#print axioms Audit46.comparing_tests_nothing
#print axioms Audit46.a_repeat_unseen
#print axioms Audit46.it_needs_the_law
