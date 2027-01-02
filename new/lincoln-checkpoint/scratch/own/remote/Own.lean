/-
Own.lean -- is a thing's own past a part of the thing? And does any rule that makes acts come forbid the minus of three acts? Lean 4.15.0, core only. No `sorry`. Imports ThreeHits (Pusey session, step 282).
(Header corrected after `Audit48`.) A thing is taken as how it was made (`Th`), a hypothesis. Then by definition that is in it, and what it has done since is not:
1. `before_and_after`     for any act (u, v) there is a lawful record where u and v both are there and it is not done, and it may be done next. u is the same thing before and after.
   `not_in_the_thing`     so no reading of how u was made says if u has met v. (It is in what u made: `Happen.it_tells`. And comparing u with all that is there can tell that it has met, not in which order: `Audit48.its_row_tells`.)
2. `two_as_made`          take a rule that says of each act by itself if it may be done, by the two as they were made. If with "it goes on" it gives all of it, then no world that keeps it goes on. So a rule of this kind either is not enough or stops everything. (`Two.only_those_two` turned round. It says nothing of a promise for each two, or of a beat: those look at the two only and are enough.)
3. How much past must be read beside the two? `Less`: before two meet, the less deep one (if both are as deep, the first) has met all others that are less deep than the other one, also those not made yet. This reads what ONE of the two has done; where makers stay, that is which things are there (`Audit48.it_reads_what_is_there`).
   `one_past_is_enough`   with "it goes on" it gives all of it, where everything is other to one at least of any two others (the bare frame). `own_is_less`: it asks less than the own-step rule. `less_step_world`: it never gets stuck.
   `the_deeper_is_not_enough`, `the_first_is_not_enough`  the same demand on the deeper one alone, or on the one named first alone, is not. Another demand on either of them is (`Audit48.the_deeper_can_be_enough`, `the_first_can_be_enough`).
4. If one counts what a thing has done as a part of it (`who`):
   `two_with_their_pasts`  then the rule looks at the two only. `an_act_changes_its_first`, `and_no_other`: and then each act changes the one named first, and nothing else. So that maker does not stay as it was.
   `no_order_is_kept`     the record does not hang on the order of the same acts. But it tells which of two came first to x (`Audit48.who_tells_the_order`).
5. `a_ring_after_one_act`  u, v and [u, v] are other to each other. So among made things an odd ring is there from the first act on.
   `two_ways`             from any act (u, v): two lawful things made on u by the same three actors, in two orders, with opposite words, that read alike. It is the old minus between [w, u] and [u, w], w = [u, v] (`Audit48.the_old_minus`).
   `the_minus_comes`      where all of it is made (each two in both orders), both of them are there, on one record. `to_forbid_it`: to keep them from both being there is to give up "all of it" so read. If each two meet only once, a rule can forbid it (`Audit48.once_is_enough`); what that costs is in `Once.lean`.
   `each_rule_brings_it`  in the bare frame each of these brings it: in step; own step; the past of one (`Less`); each two sooner or later. `by_beat_four`: with a beat for all it is there by the fourth.
   `it_can_wait`          "it goes on" alone does not bring it.
-/
import ThreeHits
namespace Own
open Audit44 Th Happen Closure
variable {S K L : Type}
/-! ## 1. Is what a thing has done in the thing? -/
theorem less_deep (a : Th S) : ∀ e, e ∈ into a → deep e < depth a := by
  induction a with
  | st s => intro e m; cases m
  | two u v iu iv =>
    intro e m; show deep e < max (depth u) (depth v) + 1
    rcases List.mem_cons.1 m with c | c
    · rw [c]; exact Nat.lt_succ_self _
    · rcases List.mem_append.1 c with c | c
      · exact Nat.lt_succ_of_lt (Nat.lt_of_lt_of_le (iu e c) (Nat.le_max_left _ _))
      · exact Nat.lt_succ_of_lt (Nat.lt_of_lt_of_le (iv e c) (Nat.le_max_right _ _))
/-- **Before the act and after it:** the two are there, and nothing but the record has changed. -/
theorem before_and_after (N : Net S K) {u v : Th S} (r : Right N (two u v)) : ∃ g, Lawful N g ∧ There g u ∧ There g v ∧ (u, v) ∉ g ∧ Lawful N ((u, v) :: g) := by
  obtain ⟨g1, _, l1, t1, o1⟩ := just_that N u r.1 [] trivial
  obtain ⟨g, s, l, t, o⟩ := just_that N v r.2.1 g1 l1
  have n : (u, v) ∉ g := fun m => by
    rcases o _ m with c | c
    · rcases o1 _ c with c | c
      · cases c
      · exact absurd (less_deep u _ c) (Nat.not_lt.2 (Nat.le_max_left _ _))
    · exact absurd (less_deep v _ c) (Nat.not_lt.2 (Nat.le_max_right _ _))
  exact ⟨g, l, there_more s t1, t, n, l, there_more s t1, t, r.2.2, n⟩
/-- **No reading of u says if u has met v.** f: anything that can be read of a thing, how it was made too. -/
theorem not_in_the_thing (N : Net S K) {u v : Th S} (r : Right N (two u v)) (f : Th S → Prop) : ¬ ∀ h, Lawful N h → There h u → There h v → (f u ↔ (u, v) ∈ h) := fun k => by
  obtain ⟨g, l, tu, tv, n, l'⟩ := before_and_after N r
  exact n ((k g l tu tv).1 ((k _ l' (there_more (List.suffix_cons _ _) tu) (there_more (List.suffix_cons _ _) tv)).2 (List.mem_cons_self _ _)))
/-! ## 2. Rules that look at the two as they were made -/
/-- **Not enough, or it stops everything.** -/
theorem two_as_made (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (may : Act S → Prop)
    (enough : ∀ W : World (List (Act S)), W.shows [] → One W → Always (Lawful N) W → Always (fun h => ∀ e, e ∈ h → may e) W → GoesOn W → All N W) :
    ¬ ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (fun h => ∀ e, e ∈ h → may e) W ∧ GoesOn W := fun ⟨W, i, one, l, m, g⟩ => by
  have all := enough W i one l m g
  obtain ⟨V, ⟨i', one', l', g'⟩, n⟩ := Two.any_one_can_wait N new xy (st x, st y)
  obtain ⟨h, s, t⟩ := enough V i' one' l' (fun h s e k => by
    obtain ⟨j, sj, t⟩ := all (two e.1 e.2) (lawful_right N (l' h s) (two e.1 e.2) k); exact m j sj e t) g' (two (st x) (st y)) ⟨trivial, trivial, xy⟩
  exact n h s t
/-! ## 3. How much past is enough -/
/-- the less deep of the two has met all others that are less deep than the other one (both as deep: the first has) -/
def Less (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → (depth u ≤ depth v → N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h) ∧ (depth v < depth u → N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h)
/-- the deeper of the two has met all others that are less deep than the other one -/
def Deeper (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → (depth v ≤ depth u → N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h) ∧ (depth u < depth v → N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h)
/-- the one named first has met all others that are less deep than the second -/
def First (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h
/-- a rule asked at each act -/
def Step (R : List (Act S) → Th S → Th S → Prop) : List (Act S) → Prop | [] => True | e :: h => Step R h ∧ R h e.1 e.2
theorem own_is_less (N : Net S K) : ∀ {h : List (Act S)}, Audit46.OwnStep N h → Step (Less N) h
  | [], _ => trivial
  | _ :: _, s => ⟨own_is_less N s.1, fun w r => ⟨fun _ => (s.2 w r).1, fun _ => (s.2 w r).2⟩⟩
theorem waited (N : Net S K) {h : List (Act S)} (s : Step (Less N) h) {u v : Th S} (m : (u, v) ∈ h) : Less N h u v := by
  induction h with
  | nil => cases m
  | cons e h ih =>
    have k : Less N h u v := by
      rcases List.mem_cons.1 m with c | c
      · have := s.2; rw [← c] at this; exact this
      · exact ih s.1 c
    exact fun w r => ⟨fun q o d => List.mem_cons_of_mem _ ((k w r).1 q o d), fun q o d => List.mem_cons_of_mem _ ((k w r).2 q o d)⟩
/-- **The past of one of the two is enough.** -/
theorem one_past_is_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Audit46.Tells N) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (s : Always (Step (Less N)) W) (g : GoesOn W) : All N W := by
  intro a ra; cases a with
  | st c => exact ⟨[], i, trivial⟩
  | two p q =>
    refine Classical.byContradiction fun no => ?_
    have not : ∀ h, W.shows h → (p, q) ∉ h := fun h w m => no ⟨h, w, m⟩
    have low : ∀ h, W.shows h → ∀ e, e ∈ h → deep e ≤ deep (p, q) + 2 := fun h w e m => by
      have rr := lawful_right N (l h w) (two e.1 e.2) m
      have wt := waited N (s h w) (u := e.1) (v := e.2) m
      refine Nat.le_of_not_lt fun big => ?_
      have big : deep (p, q) + 2 < max (depth e.1) (depth e.2) := big
      rcases Nat.lt_or_ge (depth e.2) (depth e.1) with c | c
      · rw [Nat.max_eq_left (Nat.le_of_lt c)] at big
        obtain ⟨d, rd, pd, dd, od⟩ := Audit46.child N add tell ra rr.2.1
        exact not h w (it_tells N (l h w) d (Audit46.both_there N (l h w) ((wt d rd).2 c od (Nat.lt_of_le_of_lt dd big))).2 _ pd)
      · rw [Nat.max_eq_right c] at big
        obtain ⟨d, rd, pd, dd, od⟩ := Audit46.child N add tell ra rr.1
        exact not h w (it_tells N (l h w) d (Audit46.both_there N (l h w) ((wt d rd).1 c od (Nat.lt_of_le_of_lt dd big))).2 _ pd)
    have short : ∀ h, W.shows h → h.length ≤ (level N all (deep (p, q) + 3)).length := fun h w => by
      have := not_more (l := h.map fun e => two e.1 e.2) (l' := level N all (deep (p, q) + 3)) (List.pairwise_map.2 ((lawful_once N (l h w)).imp fun ne e => ne (by injection e with e1 e2; exact Prod.ext e1 e2))) fun b m => by
        obtain ⟨e, me, r⟩ := List.mem_map.1 m; subst r
        exact (level_is N all every _ _).2 ⟨lawful_right N (l h w) (two e.1 e.2) me, Nat.succ_le_succ (low h w e me)⟩
      rwa [List.length_map] at this
    obtain ⟨h, w, e⟩ := Audit46.long i g ((level N all (deep (p, q) + 3)).length + 1)
    have := short h w; omega
theorem less_step_world (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step (Less N)) W ∧ GoesOn W :=
  let ⟨W, i, one, l, s, g⟩ := Audit46.own_step_world N new xy; ⟨W, i, one, l, fun h w => own_is_less N (s h w), g⟩
theorem path_keeps (x y : S) (R : List (Act S) → Th S → Th S → Prop) (k : ∀ h n, R h (tower x y n) (st y)) : ∀ n, Step R (Two.path x y n) | 0 => trivial | n + 1 => ⟨path_keeps x y R k n, k _ _⟩
/-- a rule that lets any thing meet y at any time leaves [y, x] out for ever in some world that goes on -/
theorem not_enough (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (R : List (Act S) → Th S → Th S → Prop) (k : ∀ h n, R h (tower x y n) (st y)) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step R) W ∧ GoesOn W ∧ ∀ h, W.shows h → (st y, st x) ∉ h := by
  obtain ⟨i, one, l, g⟩ := Two.climb_goes_on N new xy
  refine ⟨Two.climb x y, i, one, l, fun h ⟨n, s⟩ => ?_, g, fun h ⟨n, s⟩ m => ?_⟩
  · obtain ⟨j, e⟩ := Two.parts_of_path s; rw [e]; exact path_keeps x y R k j
  · obtain ⟨j, _, q⟩ := Two.in_path (s.subset m); injection q with _ q; injection q with q; rw [q, N.self] at xy; cases xy
/-- **The past of the deeper one alone is not enough.** -/
theorem the_deeper_is_not_enough (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step (Deeper N)) W ∧ GoesOn W ∧ ∀ h, W.shows h → (st y, st x) ∉ h :=
  not_enough N new xy _ fun _ _ _ _ => ⟨fun _ _ d => absurd d (Nat.not_lt_zero _), fun d => absurd d (Nat.not_lt_zero _)⟩
/-- **Nor the past of the one named first alone.** -/
theorem the_first_is_not_enough (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step (First N)) W ∧ GoesOn W ∧ ∀ h, W.shows h → (st y, st x) ∉ h :=
  not_enough N new xy _ fun _ _ _ _ _ d => absurd d (Nat.not_lt_zero _)
/-! ## 4. If what it has done is counted as a part of it -/
/-- a thing, with all it has met as the first of the two -/
def who (h : List (Act S)) (u : Th S) : Th S × (Th S → Prop) := (u, fun w => (u, w) ∈ h)
theorem two_with_their_pasts (N : Net S K) : ∃ may : Th S × (Th S → Prop) → Th S × (Th S → Prop) → Prop, ∀ h u v, Less N h u v ↔ may (who h u) (who h v) :=
  ⟨fun a b => ∀ w, Right N w → (depth a.1 ≤ depth b.1 → N.other (kind N a.1) (kind N w) = true → depth w < depth b.1 → a.2 w) ∧ (depth b.1 < depth a.1 → N.other (kind N b.1) (kind N w) = true → depth w < depth a.1 → b.2 w), fun _ _ _ => Iff.rfl⟩
/-- **Then each act changes one of its makers** -/
theorem an_act_changes_its_first (N : Net S K) {h : List (Act S)} {u v : Th S} (l : Lawful N ((u, v) :: h)) : who ((u, v) :: h) u ≠ who h u := fun e => by
  have := congrFun (congrArg Prod.snd e) v
  exact l.2.2.2.2 (this.mp (List.mem_cons_self _ _))
/-- **and nothing else.** -/
theorem and_no_other (h : List (Act S)) {u v w : Th S} (n : w ≠ u) : who ((u, v) :: h) w = who h w := by
  unfold who; congr 1; funext z; apply propext
  exact ⟨fun m => (List.mem_cons.1 m).elim (fun e => absurd (by injection e) n) id, List.mem_cons_of_mem _⟩
/-- **Whom it has met, not in which order.** -/
theorem no_order_is_kept {h h' : List (Act S)} (same : ∀ e, e ∈ h ↔ e ∈ h') (u : Th S) : who h u = who h' u := by
  unfold who; congr 1; funext z; exact propext (same _)
/-! ## 5. The minus of three acts -/
theorem a_ring_after_one_act {N : Net S K} (add : Adds N) {u v : Th S} (uv : N.other (kind N u) (kind N v) = true) : N.other (kind N v) (kind N u) = true ∧ N.other (kind N u) (kind N (two u v)) = true ∧ N.other (kind N v) (kind N (two u v)) = true := by
  have vu := (N.back (kind N v) (kind N u)).trans uv
  refine ⟨vu, ?_, ?_⟩
  · rw [N.back, ThreeHits.after add uv, N.self, vu]; rfl
  · rw [N.back, ThreeHits.after add uv, N.self, uv]; rfl
/-- on u: first v, then u, then [u, v] -/
def one_way (u v : Th S) : Th S := two (two (two u v) u) (two u v)
/-- on u: first [u, v], then u, then v -/
def other_way (u v : Th S) : Th S := two (two (two u (two u v)) u) v
theorem both_right {N : Net S K} (add : Adds N) {u v : Th S} (r : Right N (two u v)) : Right N (one_way u v) ∧ Right N (other_way u v) := by
  obtain ⟨vu, uw, vw⟩ := a_ring_after_one_act add r.2.2
  have h1 : N.other (kind N (two u v)) (kind N u) = true := by rw [ThreeHits.after add r.2.2, N.self, vu]; rfl
  have h2 : N.other (kind N (two (two u v) u)) (kind N (two u v)) = true := by rw [ThreeHits.after add h1, N.self, uw]; rfl
  have g1 : N.other (kind N (two u (two u v))) (kind N u) = true := by rw [ThreeHits.after add uw, N.self, h1]; rfl
  have g2 : N.other (kind N (two (two u (two u v)) u)) (kind N v) = true := by rw [ThreeHits.after add g1, ThreeHits.after add uw, r.2.2, ThreeHits.after add r.2.2, r.2.2, N.self]; rfl
  exact ⟨⟨⟨r, r.1, h1⟩, r, h2⟩, ⟨⟨⟨r.1, r, uw⟩, r.1, g1⟩, r.2.1, g2⟩⟩
/-- **From any act: the same three acts on u in two orders, opposite words, and they read alike.** -/
theorem two_ways {N : Net S K} (C : Words N L) (add : Adds N) {u v : Th S} (r : Right N (two u v)) : Right N (one_way u v) ∧ Right N (other_way u v) ∧ lit C (one_way u v) = C.neg (lit C (other_way u v)) ∧ ∀ w : Th S, N.other (kind N (one_way u v)) (kind N w) = N.other (kind N (other_way u v)) (kind N w) := by
  obtain ⟨vu, uw, vw⟩ := a_ring_after_one_act add r.2.2
  exact ThreeHits.one_way_or_the_other C add r.1 r.2.1 r.1 r r.2.2 (N.self _) uw vu uw vw
/-- **Where all of it is made, both are there, on one record.** -/
theorem the_minus_comes {N : Net S K} (C : Words N L) (add : Adds N) {W : World (List (Act S))} (one : One W) (all : All N W) {u v : Th S} (r : Right N (two u v)) :
    ∃ h, W.shows h ∧ There h (one_way u v) ∧ There h (other_way u v) ∧ lit C (one_way u v) = C.neg (lit C (other_way u v)) := by
  obtain ⟨ra, rb, m, _⟩ := two_ways C add r
  obtain ⟨g, sg, tg⟩ := all _ ra; obtain ⟨h, sh, th⟩ := all _ rb
  rcases one g h sg sh with s | s
  · exact ⟨h, sh, there_more s tg, th, m⟩
  · exact ⟨g, sg, tg, there_more s th, m⟩
/-- **To keep the two from both being there is to give up "all of it".** -/
theorem to_forbid_it {N : Net S K} (add : Adds N) {W : World (List (Act S))} (one : One W) {u v : Th S} (r : Right N (two u v)) (no : ∀ h, W.shows h → ¬ (There h (one_way u v) ∧ There h (other_way u v))) : ¬ All N W := fun all => by
  obtain ⟨ra, rb⟩ := both_right add r
  obtain ⟨g, sg, tg⟩ := all _ ra; obtain ⟨h, sh, th⟩ := all _ rb
  rcases one g h sg sh with s | s
  · exact no h sh ⟨there_more s tg, th⟩
  · exact no g sg ⟨tg, there_more s th⟩
/-- each two others that are there do make, sooner or later -/
def EachTwo (N : Net S K) (W : World (List (Act S))) : Prop := ∀ h p q, W.shows h → There h p → There h q → N.other (kind N p) (kind N q) = true → ∃ g, W.shows g ∧ (p, q) ∈ g
theorem each_two_is_all (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (e : EachTwo N W) : All N W := fun a => by
  induction a with
  | st s => exact fun _ => ⟨[], i, trivial⟩
  | two p q ip iq =>
    intro r; obtain ⟨g, sg, tg⟩ := ip r.1; obtain ⟨h, sh, th⟩ := iq r.2.1
    rcases one g h sg sh with s | s
    · exact e h p q sh (there_more s tg) th r.2.2
    · exact e g p q sg tg (there_more s th) r.2.2
/-- **In the bare frame each of the four brings it.** -/
theorem each_rule_brings_it (C : Words Audit46.bareNet L) {W : World (List (Act Bool))} (i : W.shows []) (one : One W) (l : Always (Lawful Audit46.bareNet) W)
    (rule : (GoesOn W ∧ Always (InStep Audit46.bareNet) W) ∨ (GoesOn W ∧ Always (Audit46.OwnStep Audit46.bareNet) W) ∨ (GoesOn W ∧ Always (Step (Less Audit46.bareNet)) W) ∨ EachTwo Audit46.bareNet W) {u v : Th Bool} (r : Right Audit46.bareNet (two u v)) :
    ∃ h, W.shows h ∧ There h (one_way u v) ∧ There h (other_way u v) ∧ lit C (one_way u v) = C.neg (lit C (other_way u v)) := by
  refine the_minus_comes C Audit46.bare.1 one ?_ r
  rcases rule with ⟨g, s⟩ | ⟨g, s⟩ | ⟨g, s⟩ | e
  · exact going_on_is_all _ [false, true] (by decide) i l s g
  · exact Audit46.in_the_bare_frame.2.1 W i l s g
  · exact one_past_is_enough _ [false, true] (by decide) Audit46.bare.1 Audit46.bare.2.1 i l s g
  · exact each_two_is_all _ i one e
/-- **With a beat for all, by the fourth.** x, y: start items -/
theorem by_beat_four {N : Net S K} (add : Adds N) (f : Nat → List (Act S)) (now : ∀ t p q, There (f t) p → There (f t) q → N.other (kind N p) (kind N q) = true → (p, q) ∈ f (t + 1)) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    There (f 4) (one_way (st x) (st y)) ∧ There (f 4) (other_way (st x) (st y)) :=
  have r := both_right (N := N) add (u := st x) (v := st y) ⟨trivial, trivial, xy⟩
  ⟨Two.with_a_beat N f now 4 _ r.1 (by show 3 ≤ 4; decide), Two.with_a_beat N f now 4 _ r.2 (by show 4 ≤ 4; decide)⟩
/-- **"It goes on" alone does not bring it.** -/
theorem it_can_wait (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (u v : Th S) : ∃ W : World (List (Act S)), (W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ GoesOn W) ∧ ∀ h, W.shows h → ¬ There h (one_way u v) :=
  Two.any_one_can_wait N new xy (two (two u v) u, two u v)
end Own
#print axioms Own.before_and_after
#print axioms Own.not_in_the_thing
#print axioms Own.two_as_made
#print axioms Own.one_past_is_enough
#print axioms Own.own_is_less
#print axioms Own.less_step_world
#print axioms Own.the_deeper_is_not_enough
#print axioms Own.the_first_is_not_enough
#print axioms Own.two_with_their_pasts
#print axioms Own.an_act_changes_its_first
#print axioms Own.and_no_other
#print axioms Own.no_order_is_kept
#print axioms Own.a_ring_after_one_act
#print axioms Own.two_ways
#print axioms Own.the_minus_comes
#print axioms Own.to_forbid_it
#print axioms Own.each_two_is_all
#print axioms Own.each_rule_brings_it
#print axioms Own.by_beat_four
#print axioms Own.it_can_wait
