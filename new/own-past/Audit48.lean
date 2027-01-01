/-
Audit48.lean -- audit of CLAIMS.md (round 48), Own.lean and replay.py. Lean 4.15.0, core only. No `sorry`. Imports Own.
Claim C
1. `the_first_can_be_enough`, `the_deeper_can_be_enough`  a rule that reads only the past of the one named first, or only the past of the DEEPER one, can be enough: testable, never stuck, all of it. So "it has to be the right one" is false. What decides is what is asked, not whose past. The rule asks: has it met, or is it meeting, one that holds all makings less deep than g (a slow count)?
2. `as_worded_is_not_enough`     the sentence of claim C (a wait only before one that is DEEPER) is not enough: two as deep must wait too, as `Less` has it.
   `what_is_there_is_not_enough` nor is the past of both, if asked only for things that are there now. The wait is for things that others have yet to make.
3. `enough_where_it_hangs_together`, `not_enough_on_two_pairs`  `Less` on other nets: enough where every making can be carried on into something other to any given thing; not enough on two pairs silent to each other.
Claim D
4. `who_tells_the_order`   the record of whom it has met is NOT the same after both orders of round 47. `both_or_none`: counted for both makers, an act changes both or none.
9. `it_reads_what_is_there` where makers stay, `Less` reads only which things are there.
Claims E, F
5. `the_old_minus`         the minus between the two ways is the minus between [w, u] and [u, w], w = [u, v]. `v_acts_first_both_times`. `no_need_of_one_way`: the world need not go one way. `none_at_all`: one world with none of them.
6. `each_two_meet_and_no_minus`  a world in which each two meet, in one order, and no two things that mean the same have opposite words.
8. `once_is_enough`, `once_world`  a testable rule that names nothing, makes each two meet and never lets both ways be there.
Claims A, B, if a thing is what it means
7. `its_row_tells`, `no_row_tells_the_order`, `all_that_can_be_meant`
-/
import Own
deriving instance DecidableEq for Audit44.Th
namespace Audit48
open Audit44 Th Happen Closure Own
variable {S K L : Type}
/-! ## Tools -/
/-- never stuck, so there is a world that goes on -/
theorem run_on (P : List (Act S) → Prop) (p0 : P []) (part : ∀ e h, P (e :: h) → P h) (next : ∀ h, P h → ∃ e, P (e :: h)) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always P W ∧ GoesOn W := by
  let run : Nat → { h : List (Act S) // P h } := fun n => Nat.rec ⟨[], p0⟩ (fun _ g => ⟨Classical.choose (next g.1 g.2) :: g.1, Classical.choose_spec (next g.1 g.2)⟩) n
  have grow : ∀ n, ∃ e, (run (n + 1)).1 = e :: (run n).1 := fun n => ⟨_, rfl⟩
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => obtain ⟨e, q⟩ := grow (n + j); exact ih.trans (by show _ <:+ (run (n + j + 1)).1; rw [q]; exact List.suffix_cons _ _)
  have all_parts : ∀ k g, P (k ++ g) → P g := fun k g => by
    induction k with
    | nil => exact id
    | cons e k ih => exact fun h => ih (part _ _ h)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix (a.trans (grows n j)) b'
  · rintro g ⟨n, k, e⟩; exact all_parts k g (by rw [e]; exact (run n).2)
  · rintro g ⟨n, k, e⟩
    rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
    · subst z; obtain ⟨f, q⟩ := grow n; exact ⟨f, n + 1, by rw [q, ← e]; exact List.suffix_refl _⟩
    · exact ⟨b, n, k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩
/-- a world that goes on gets to acts of any depth -/
theorem far_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (g : GoesOn W) (B : Nat) : ∃ h, W.shows h ∧ ∃ e, e ∈ h ∧ B ≤ deep e :=
  Classical.byContradiction fun no => by
    have low : ∀ h, W.shows h → ∀ e, e ∈ h → deep e < B := fun h w e m => Nat.lt_of_not_le fun b => no ⟨h, w, e, m, b⟩
    have short : ∀ h, W.shows h → h.length ≤ (level N all B).length := fun h w => by
      have := not_more (l := h.map fun e => two e.1 e.2) (l' := level N all B) (List.pairwise_map.2 ((lawful_once N (l h w)).imp fun ne e => ne (by injection e with e1 e2; exact Prod.ext e1 e2))) fun b m => by
        obtain ⟨e, me, r⟩ := List.mem_map.1 m; subst r
        exact (level_is N all every _ _).2 ⟨lawful_right N (l h w) (two e.1 e.2) me, low h w e me⟩
      rwa [List.length_map] at this
    obtain ⟨h, w, e⟩ := Audit46.long i g ((level N all B).length + 1)
    have := short h w; omega
/-- the least act that is left, by depth and then by a mark, may be done -/
theorem next_act (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (mark : Act S → Nat) {h : List (Act S)} (l : Lawful N h) :
    ∃ e : Act S, Lawful N (e :: h) ∧ Right N (two e.1 e.2) ∧ (∀ f : Act S, Right N (two f.1 f.2) → deep f < deep e → f ∈ h) ∧ ∀ f : Act S, Right N (two f.1 f.2) → deep f = deep e → mark f < mark e → f ∈ h := by
  let Left : Act S → Prop := fun e => Right N (two e.1 e.2) ∧ e ∉ h
  have some_left : ∃ e, Left e := by
    obtain ⟨a, r, n⟩ := always_left N new xy h
    cases a with
    | st s => exact absurd trivial n
    | two p q => exact ⟨(p, q), r, n⟩
  obtain ⟨e0, k0⟩ := some_left
  obtain ⟨n, ⟨e1, k1, d1⟩, min1⟩ := Audit46.least (P := fun n => ∃ e, Left e ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
  obtain ⟨j, ⟨⟨u, v⟩, ⟨r, nu⟩, d2, d3⟩, min2⟩ := Audit46.least (P := fun j => ∃ e, Left e ∧ deep e = n ∧ mark e = j) (mark e1) ⟨e1, k1, d1, rfl⟩
  have less : ∀ e : Act S, Right N (two e.1 e.2) → deep e < n → e ∈ h := fun e re d => Classical.byContradiction fun c => min1 _ d ⟨e, ⟨re, c⟩, rfl⟩
  have less' : ∀ e : Act S, Right N (two e.1 e.2) → deep e = n → mark e < j → e ∈ h := fun e re d d' => Classical.byContradiction fun c => min2 _ d' ⟨e, ⟨re, c⟩, d, rfl⟩
  have there : ∀ a : Th S, Right N a → depth a ≤ n → There h a := fun a ra da => by
    cases a with
    | st s => trivial
    | two p q => exact less (p, q) ra (Nat.lt_of_succ_le da)
  have d2' : max (depth u) (depth v) = n := d2
  exact ⟨(u, v), ⟨l, there u r.1 (by omega), there v r.2.1 (by omega), r.2.2, nu⟩, r, fun f rf d => less f rf (by rw [← d2]; exact d), fun f rf d m => less' f rf (d.trans d2) (by rw [← d3]; exact m)⟩
theorem step_mem {R : List (Act S) → Th S → Th S → Prop} {e : Act S} : ∀ {h : List (Act S)}, Step R h → e ∈ h → ∃ g, g <:+ h ∧ R g e.1 e.2
  | [], _, m => nomatch m
  | f :: h, s, m => by
    rcases List.mem_cons.1 m with c | c
    · exact ⟨h, List.suffix_cons _ _, by rw [c]; exact s.2⟩
    · obtain ⟨g, a, b⟩ := step_mem s.1 c; exact ⟨g, a.trans (List.suffix_cons _ _), b⟩
/-! ## 1. Claim C: it does not have to be "the right one" -/
theorem into_in {e f : Act S} (k : f ∈ into (two e.1 e.2)) : ∀ {a : Th S}, e ∈ into a → f ∈ into a := fun {a} => by
  induction a with
  | st s => exact fun m => nomatch m
  | two u v iu iv =>
    intro m; rcases List.mem_cons.1 m with c | c
    · rw [c] at k; exact k
    · exact List.mem_cons_of_mem _ ((List.mem_append.1 c).elim (fun c => List.mem_append_left _ (iu c)) fun c => List.mem_append_right _ (iv c))
/-- one thing with all these acts in its making -/
theorem pack (N : Net S K) (add : Adds N) (tell : Audit46.Tells N) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∀ l : List (Act S), (∀ e, e ∈ l → Right N (two e.1 e.2)) → ∃ p q, Right N (two p q) ∧ ∀ e, e ∈ l → e ∈ into (two p q)
  | [], _ => ⟨st x, st y, ⟨trivial, trivial, xy⟩, fun _ m => nomatch m⟩
  | e :: l, k => by
    obtain ⟨p, q, r, m⟩ := pack N add tell xy l fun f m => k f (List.mem_cons_of_mem _ m)
    have re := k e (List.mem_cons_self _ _)
    obtain ⟨d, rd, pd, _, o⟩ := Audit46.child N add tell r re
    refine ⟨two e.1 e.2, d, ⟨re, rd, o⟩, fun f mf => ?_⟩
    rcases List.mem_cons.1 mf with c | c
    · rw [c]; exact List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _))
    · exact List.mem_cons_of_mem _ (List.mem_append_right _ (into_in (e := (p, q)) (m f c) pd))
/-- z holds all makings less deep than n -/
def Holds (N : Net S K) (n : Nat) (z : Th S) : Prop := ∀ p q, Right N (two p q) → deep (p, q) < n → (p, q) ∈ into z
theorem full (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Audit46.Tells N) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (n : Nat) : ∃ F, ∀ u, Right N u → ∃ z, Right N z ∧ N.other (kind N u) (kind N z) = true ∧ depth z ≤ F ∧ Holds N n z := by
  obtain ⟨p, q, r, m⟩ := pack N add tell xy (acts (level N all n)) fun e m => ((level_is N all every _ _).1 (mem_acts.1 m)).1
  refine ⟨deep (p, q) + 2, fun u ru => ?_⟩
  obtain ⟨d, rd, pd, dd, o⟩ := Audit46.child N add tell r ru
  exact ⟨d, rd, o, dd, fun a b rab dab => into_in (e := (p, q)) (m _ (mem_acts.2 ((level_is N all every _ _).2 ⟨rab, dab⟩))) pd⟩
def top (F : Nat → Nat) (n : Nat) : Nat → Nat | 0 => 0 | k + 1 => if F (k + 1) < n then k + 1 else top F n k
theorem top_ok (F : Nat → Nat) (n : Nat) : ∀ k, top F n k = 0 ∨ F (top F n k) < n
  | 0 => .inl rfl
  | k + 1 => by unfold top; split <;> rename_i c; exact .inr c; exact top_ok F n k
theorem top_up (F : Nat → Nat) (n m : Nat) (f : F m < n) : ∀ k, m ≤ k → m ≤ top F n k
  | 0, l => l
  | k + 1, l => by
    unfold top; split <;> rename_i c
    · exact l
    · rcases Nat.lt_or_ge k m with d | d
      · have : m = k + 1 := by omega
        rw [this] at f; exact absurd f c
      · exact top_up F n m f k d
/-- a slow count g, without end, such that each thing can meet, before depth n, one that holds all makings less deep than g n -/
def Slow (N : Net S K) (g : Nat → Nat) : Prop := (∀ m, ∃ B, ∀ n, B ≤ n → m ≤ g n) ∧ ∀ n, g n ≠ 0 → ∀ u, Right N u → ∃ z, Right N z ∧ N.other (kind N u) (kind N z) = true ∧ depth z < n ∧ Holds N (g n) z
theorem slow (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Audit46.Tells N) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∃ g, Slow N g := by
  refine ⟨fun n => top (fun m => Classical.choose (full N all every add tell xy m)) n n, fun m => ⟨max m (Classical.choose (full N all every add tell xy m) + 1), fun n b => ?_⟩, fun n z u ru => ?_⟩
  · exact top_up (fun m => Classical.choose (full N all every add tell xy m)) n m (by have := Nat.le_trans (Nat.le_max_right _ _) b; exact this) n (Nat.le_trans (Nat.le_max_left _ _) b)
  · rcases top_ok (fun m => Classical.choose (full N all every add tell xy m)) n n with c | c
    · exact absurd c z
    · obtain ⟨a, ra, o, d, hh⟩ := Classical.choose_spec (full N all every add tell xy (top (fun m => Classical.choose (full N all every add tell xy m)) n n)) u ru
      exact ⟨a, ra, o, Nat.lt_of_le_of_lt d c, hh⟩
/-- before the one named FIRST meets another, it has met, or is now meeting, one that holds all makings less deep than g (how deep the two are) -/
def FirstHas (N : Net S K) (g : Nat → Nat) (h : List (Act S)) (u v : Th S) : Prop := ∃ z, (z = v ∨ (u, z) ∈ h) ∧ Holds N (g (deep (u, v))) z
/-- the same asked of the DEEPER of the two, and of no other -/
def DeeperHas (N : Net S K) (g : Nat → Nat) (h : List (Act S)) (u v : Th S) : Prop := (depth v ≤ depth u → ∃ z, (z = v ∨ (u, z) ∈ h) ∧ Holds N (g (deep (u, v))) z) ∧ (depth u < depth v → g (deep (u, v)) = 0 ∨ ∃ z, (v, z) ∈ h ∧ Holds N (g (deep (u, v))) z)
theorem first_reads_first (N : Net S K) (g : Nat → Nat) {h h' : List (Act S)} {u v : Th S} (same : ∀ w, (u, w) ∈ h ↔ (u, w) ∈ h') : FirstHas N g h u v ↔ FirstHas N g h' u v :=
  ⟨fun ⟨z, a, b⟩ => ⟨z, a.imp id (same z).1, b⟩, fun ⟨z, a, b⟩ => ⟨z, a.imp id (same z).2, b⟩⟩
theorem deeper_reads_deeper (N : Net S K) (g : Nat → Nat) {h h' : List (Act S)} {u v : Th S} (same : ∀ w, (depth v ≤ depth u → ((u, w) ∈ h ↔ (u, w) ∈ h')) ∧ (depth u < depth v → ((v, w) ∈ h ↔ (v, w) ∈ h'))) : DeeperHas N g h u v ↔ DeeperHas N g h' u v :=
  ⟨fun ⟨a, b⟩ => ⟨fun d => let ⟨z, c, e⟩ := a d; ⟨z, c.imp id ((same z).1 d).1, e⟩, fun d => (b d).imp id fun ⟨z, c, e⟩ => ⟨z, ((same z).2 d).1 c, e⟩⟩,
   fun ⟨a, b⟩ => ⟨fun d => let ⟨z, c, e⟩ := a d; ⟨z, c.imp id ((same z).1 d).2, e⟩, fun d => (b d).imp id fun ⟨z, c, e⟩ => ⟨z, ((same z).2 d).2 c, e⟩⟩⟩
/-- any such rule is enough -/
theorem has_is_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {g : Nat → Nat} (up : ∀ m, ∃ B, ∀ n, B ≤ n → m ≤ g n) {R : List (Act S) → Th S → Th S → Prop}
    (k : ∀ h u v, R h u v → g (deep (u, v)) = 0 ∨ ∃ z, (z = v ∨ (u, z) ∈ h ∨ (v, z) ∈ h) ∧ Holds N (g (deep (u, v))) z) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (s : Always (Step R) W) (go : GoesOn W) : All N W := by
  intro a ra; cases a with
  | st c => exact ⟨[], i, trivial⟩
  | two p q =>
    obtain ⟨B, b⟩ := up (deep (p, q) + 1)
    obtain ⟨h, w, ⟨u, v⟩, m, d⟩ := far_enough N all every i l go B
    have big := b _ d
    obtain ⟨h0, sub, r⟩ := step_mem (s h w) m
    refine ⟨h, w, ?_⟩
    rcases k h0 u v r with z | ⟨z, c, hh⟩
    · rw [z] at big; exact absurd big (Nat.not_succ_le_zero _)
    · have tz : There h z := by
        rcases c with c | c | c
        · rw [c]; exact (Audit46.both_there N (l h w) m).2
        · exact (Audit46.both_there N (l h w) (sub.subset c)).2
        · exact (Audit46.both_there N (l h w) (sub.subset c)).2
      exact it_tells N (l h w) z tz _ (hh p q ra big)
theorem step_lawful_part (N : Net S K) (R : List (Act S) → Th S → Th S → Prop) (e : Act S) (h : List (Act S)) (k : Lawful N (e :: h) ∧ Step R (e :: h)) : Lawful N h ∧ Step R h := ⟨k.1.1, k.2.1⟩
open Classical in
/-- **The past of the one named first, alone, can be enough.** R looks at how the two were made and at what the FIRST has met; it never gets stuck; with "it goes on" it gives all of it. -/
theorem the_first_can_be_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Audit46.Tells N) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ R : List (Act S) → Th S → Th S → Prop, (∀ h h' u v, (∀ w, (u, w) ∈ h ↔ (u, w) ∈ h') → (R h u v ↔ R h' u v)) ∧
      (∀ W : World (List (Act S)), W.shows [] → Always (Lawful N) W → Always (Step R) W → GoesOn W → All N W) ∧
      ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step R) W ∧ GoesOn W := by
  obtain ⟨g, up, can⟩ := slow N all every add tell xy
  refine ⟨FirstHas N g, fun h h' u v => first_reads_first N g, fun W i l s go => has_is_enough N all every up (fun h u v ⟨z, c, hh⟩ => .inr ⟨z, c.imp id .inl, hh⟩) i l s go, ?_⟩
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => Lawful N h ∧ Step (FirstHas N g) h) ⟨trivial, trivial⟩ (step_lawful_part N _) fun h ⟨l, s⟩ => by
    obtain ⟨⟨u, v⟩, l', r, m1, m2⟩ := next_act N new xy (fun e => if Holds N (g (deep e)) e.2 then 0 else 1) l
    refine ⟨(u, v), l', s, ?_⟩
    by_cases c : Holds N (g (deep (u, v))) v
    · exact ⟨v, .inl rfl, c⟩
    · have ne : g (deep (u, v)) ≠ 0 := fun z => c fun _ _ _ d => absurd (z ▸ d) (Nat.not_lt_zero _)
      obtain ⟨z, rz, o, dz, hh⟩ := can _ ne u r.1
      refine ⟨z, .inr ?_, hh⟩
      have du : depth u ≤ deep (u, v) := Nat.le_max_left _ _
      have r' : Right N (two u z) := ⟨r.1, rz, o⟩
      have le : deep (u, z) ≤ deep (u, v) := Nat.max_le.2 ⟨du, Nat.le_of_lt dz⟩
      rcases Nat.lt_or_eq_of_le le with d | d
      · exact m1 (u, z) r' d
      · refine m2 (u, z) r' d ?_
        show (if Holds N (g (deep (u, z))) z then 0 else 1) < (if Holds N (g (deep (u, v))) v then 0 else 1)
        rw [d, if_pos hh, if_neg c]; exact Nat.zero_lt_one
  exact ⟨W, i, one, fun h w => (p h w).1, fun h w => (p h w).2, go⟩
open Classical in
/-- **Nor is the past of the deeper one useless: alone it can be enough too.** -/
theorem the_deeper_can_be_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Adds N) (tell : Audit46.Tells N) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ R : List (Act S) → Th S → Th S → Prop, (∀ h h' u v, (∀ w, (depth v ≤ depth u → ((u, w) ∈ h ↔ (u, w) ∈ h')) ∧ (depth u < depth v → ((v, w) ∈ h ↔ (v, w) ∈ h'))) → (R h u v ↔ R h' u v)) ∧
      (∀ W : World (List (Act S)), W.shows [] → Always (Lawful N) W → Always (Step R) W → GoesOn W → All N W) ∧
      ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step R) W ∧ GoesOn W := by
  obtain ⟨g, up, can⟩ := slow N all every add tell xy
  refine ⟨DeeperHas N g, fun h h' u v => deeper_reads_deeper N g, fun W i l s go => has_is_enough N all every up (fun h u v k => ?_) i l s go, ?_⟩
  · rcases Nat.lt_or_ge (depth u) (depth v) with d | d
    · exact (k.2 d).imp id fun ⟨z, c, hh⟩ => ⟨z, .inr (.inr c), hh⟩
    · obtain ⟨z, c, hh⟩ := k.1 d; exact .inr ⟨z, c.imp id .inl, hh⟩
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => Lawful N h ∧ Step (DeeperHas N g) h) ⟨trivial, trivial⟩ (step_lawful_part N _) fun h ⟨l, s⟩ => by
    obtain ⟨⟨u, v⟩, l', r, m1, m2⟩ := next_act N new xy (fun e => if depth e.2 ≤ depth e.1 ∧ Holds N (g (deep e)) e.2 then 0 else 1) l
    have met : ∀ d, Right N d → depth d = deep (u, v) → g (deep (u, v)) ≠ 0 → ¬ (depth v ≤ depth u ∧ Holds N (g (deep (u, v))) v) → ∃ z, (d, z) ∈ h ∧ Holds N (g (deep (u, v))) z := fun d rd dd ne c => by
      obtain ⟨z, rz, o, dz, hh⟩ := can _ ne d rd
      have e : deep (d, z) = deep (u, v) := by show max (depth d) (depth z) = _; rw [dd]; exact Nat.max_eq_left (Nat.le_of_lt dz)
      refine ⟨z, m2 (d, z) ⟨rd, rz, o⟩ e ?_, hh⟩
      show (if depth z ≤ depth d ∧ Holds N (g (deep (d, z))) z then 0 else 1) < (if depth v ≤ depth u ∧ Holds N (g (deep (u, v))) v then 0 else 1)
      rw [e, if_pos ⟨by rw [dd]; exact Nat.le_of_lt dz, hh⟩, if_neg c]; exact Nat.zero_lt_one
    refine ⟨(u, v), l', s, fun d => ?_, fun d => ?_⟩
    · by_cases c : Holds N (g (deep (u, v))) v
      · exact ⟨v, .inl rfl, c⟩
      · have ne : g (deep (u, v)) ≠ 0 := fun z => c fun _ _ _ d => absurd (z ▸ d) (Nat.not_lt_zero _)
        obtain ⟨z, a, b⟩ := met u r.1 (Nat.max_eq_left d).symm ne fun k => c k.2
        exact ⟨z, .inr a, b⟩
    · by_cases z : g (deep (u, v)) = 0
      · exact .inl z
      · exact .inr (met v r.2.1 (Nat.max_eq_right (Nat.le_of_lt d)).symm z fun k => absurd k.1 (Nat.not_le.2 d))
  exact ⟨W, i, one, fun h w => (p h w).1, fun h w => (p h w).2, go⟩
/-! ## 2. Claim C: the sentence leaves out a clause, and the wait is for things that are not there yet -/
theorem one_longer {A : Type} {g h : List A} (s : g <:+ h) (l : g.length < h.length) : ∃ e, e :: g <:+ h := by
  obtain ⟨k, e⟩ := s
  rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
  · subst z; rw [List.nil_append] at e; rw [e] at l; exact absurd l (Nat.lt_irrefl _)
  · exact ⟨b, k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩
theorem step_suffix {R : List (Act S) → Th S → Th S → Prop} {g : List (Act S)} : ∀ {k}, Step R (k ++ g) → Step R g | [], h => h | _ :: _, h => step_suffix h.1
/-- longer and longer records, each a part of the next, make a world that goes on -/
theorem growing (N : Net S K) (R : List (Act S) → Th S → Th S → Prop) (r : Nat → List (Act S)) (grow : ∀ n, r n <:+ r (n + 1) ∧ (r n).length < (r (n + 1)).length) (l : ∀ n, Lawful N (r n)) (s : ∀ n, Step R (r n)) (e : Act S) (no : ∀ n, e ∉ r n) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Step R) W ∧ GoesOn W ∧ ∀ h, W.shows h → e ∉ h := by
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => ∃ n, h <:+ r n) ⟨0, List.nil_suffix⟩ (fun _ _ ⟨n, s⟩ => ⟨n, (List.suffix_cons _ _).trans s⟩) fun h ⟨n, s⟩ => by
    obtain ⟨f, k⟩ := one_longer (s.trans (grow n).1) (Nat.lt_of_le_of_lt s.length_le (grow n).2); exact ⟨f, n + 1, k⟩
  exact ⟨W, i, one, fun h w => let ⟨n, k, q⟩ := p h w; lawful_part N (k := k) (by rw [q]; exact l n), fun h w => let ⟨n, k, q⟩ := p h w; step_suffix (k := k) (by rw [q]; exact s n), go, fun h w m => let ⟨n, q⟩ := p h w; no n (q.subset m)⟩
/-- claim C word for word: "before a thing meets one deeper than itself it has met all others less deep than that one" (nothing is asked when both are as deep) -/
def AsWorded (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → (depth u < depth v → N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h) ∧ (depth v < depth u → N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h)
abbrev bn := Audit46.bareNet
abbrev X0 : Th Bool := st false
abbrev Y0 : Th Bool := st true
abbrev Z1 : Th Bool := two X0 Y0
abbrev X2 : Th Bool := two Y0 Z1
abbrev Y2 : Th Bool := two X0 Z1
def tri : Nat → Th Bool × Th Bool × Th Bool | 0 => (two Z1 Y2, two Z1 X2, two X2 Y2) | n + 1 => let (a, b, c) := tri n; (two b c, two c a, two a b)
def ties : Nat → List (Act Bool) | 0 => [(X2, Y2), (Z1, X2), (Z1, Y2), (Z1, Y0), (Z1, X0), (X0, Z1), (Y0, Z1), (Y0, X0), (X0, Y0)] | n + 1 => let (a, b, c) := tri n; (a, b) :: (c, a) :: (b, c) :: ties n
theorem tri_ok (n : Nat) : (Right bn (tri n).1 ∧ Right bn (tri n).2.1 ∧ Right bn (tri n).2.2) ∧ (kind bn (tri n).1 = 1 ∧ kind bn (tri n).2.1 = 2 ∧ kind bn (tri n).2.2 = 3) ∧ depth (tri n).1 = n + 3 ∧ depth (tri n).2.1 = n + 3 ∧ depth (tri n).2.2 = n + 3 := by
  induction n with
  | zero => refine ⟨⟨?_, ?_, ?_⟩, by decide, by decide⟩ <;> (unfold tri; repeat' constructor)
  | succ n ih =>
    obtain ⟨⟨ra, rb, rc⟩, ⟨ka, kb, kc⟩, da, db, dc⟩ := ih
    refine ⟨⟨⟨rb, rc, by rw [kb, kc]; rfl⟩, ⟨rc, ra, by rw [kc, ka]; rfl⟩, ⟨ra, rb, by rw [ka, kb]; rfl⟩⟩, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
    · show bn.plus (kind bn (tri n).2.1) (kind bn (tri n).2.2) = 1; rw [kb, kc]; rfl
    · show bn.plus (kind bn (tri n).2.2) (kind bn (tri n).1) = 2; rw [kc, ka]; rfl
    · show bn.plus (kind bn (tri n).1) (kind bn (tri n).2.1) = 3; rw [ka, kb]; rfl
    · show max (depth (tri n).2.1) (depth (tri n).2.2) + 1 = _; rw [db, dc, Nat.max_self]
    · show max (depth (tri n).2.2) (depth (tri n).1) + 1 = _; rw [dc, da, Nat.max_self]
    · show max (depth (tri n).1) (depth (tri n).2.1) + 1 = _; rw [da, db, Nat.max_self]
theorem tie_free {h : List (Act Bool)} {u v : Th Bool} (e : depth u = depth v) : AsWorded bn h u v := fun _ _ => ⟨fun d => absurd d (by omega), fun d => absurd d (by omega)⟩
/-- enough to look at the four things at most one deep -/
def look1 (h : List (Act Bool)) (u v : Th Bool) : Bool := (level bn [false, true] 1).all fun w => !(decide (depth u < depth v) && bn.other (kind bn u) (kind bn w) && decide (depth w < depth v)) || decide ((u, w) ∈ h)
theorem look (h : List (Act Bool)) (u v : Th Bool) (d : depth u ≤ 2 ∧ depth v ≤ 2) (k : look1 h u v = true ∧ look1 h v u = true) : AsWorded bn h u v := by
  have one : ∀ {a b : Th Bool}, depth b ≤ 2 → look1 h a b = true → ∀ w, Right bn w → depth a < depth b → bn.other (kind bn a) (kind bn w) = true → depth w < depth b → (a, w) ∈ h := fun {a b} d k w r p o q => by
    have := List.all_eq_true.1 k w ((level_is bn [false, true] (by decide) 1 w).2 ⟨r, by omega⟩)
    rw [decide_eq_true p, decide_eq_true q, o] at this; exact of_decide_eq_true this
  exact fun w r => ⟨one d.2 k.1 w r, one d.1 k.2 w r⟩
theorem ties_ok (n : Nat) : Lawful bn (ties n) ∧ Step (AsWorded bn) (ties n) ∧ (two Y0 X0, X0) ∉ ties n ∧ (There (ties n) (tri n).1 ∧ There (ties n) (tri n).2.1 ∧ There (ties n) (tri n).2.2) ∧ ∀ e, e ∈ ties n → deep e < n + 3 := by
  induction n with
  | zero =>
    refine ⟨?_, ?_, by decide, ⟨?_, ?_, ?_⟩, by decide⟩
    · refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨trivial, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;> refine ⟨?_, ?_, by decide, by decide⟩ <;> first | trivial | (show _ ∈ _; decide)
    · refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨trivial, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩ <;> exact look _ _ _ (by decide) (by decide)
    all_goals (show _ ∈ _; decide)
  | succ n ih =>
    obtain ⟨l, s, no, ⟨ta, tb, tc⟩, low⟩ := ih
    obtain ⟨_, ⟨ka, kb, kc⟩, da, db, dc⟩ := tri_ok n
    have new : ∀ e : Act Bool, deep e = n + 3 → e ∉ ties n := fun e d m => by have := low e m; omega
    have dbc : deep ((tri n).2.1, (tri n).2.2) = n + 3 := by show max _ _ = _; rw [db, dc, Nat.max_self]
    have dca : deep ((tri n).2.2, (tri n).1) = n + 3 := by show max _ _ = _; rw [dc, da, Nat.max_self]
    have dab : deep ((tri n).1, (tri n).2.1) = n + 3 := by show max _ _ = _; rw [da, db, Nat.max_self]
    have cb : (tri n).2.2 ≠ (tri n).2.1 := fun e => by rw [e, kb] at kc; exact absurd kc (by decide)
    have ac : (tri n).1 ≠ (tri n).2.2 := fun e => by rw [e, kc] at ka; exact absurd ka (by decide)
    have ab : (tri n).1 ≠ (tri n).2.1 := fun e => by rw [e, kb] at ka; exact absurd ka (by decide)
    have up : ∀ {a}, There (ties n) a → ∀ k : List (Act Bool), There (k ++ ties n) a := fun t k => there_more ⟨k, rfl⟩ t
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨⟨⟨l, tb, tc, by rw [kb, kc]; rfl, new _ dbc⟩, up tc [_], up ta [_], by rw [kc, ka]; rfl, fun m => ?_⟩, up ta [_, _], up tb [_, _], by rw [ka, kb]; rfl, fun m => ?_⟩
      · rcases List.mem_cons.1 m with c | c
        · injection c with c; exact cb c
        · exact new _ dca c
      · rcases List.mem_cons.1 m with c | c
        · injection c with c; exact ac c
        · rcases List.mem_cons.1 c with c | c
          · injection c with c; exact ab c
          · exact new _ dab c
    · exact ⟨⟨⟨s, tie_free (by rw [db, dc])⟩, tie_free (by rw [dc, da])⟩, tie_free (by rw [da, db])⟩
    · have big : ∀ e : Act Bool, deep e = n + 3 → (two Y0 X0, X0) ≠ e := fun e d q => by rw [← q] at d; have : (1 : Nat) = n + 3 := d; omega
      intro m
      rcases List.mem_cons.1 m with c | c
      · exact big _ dab c
      · rcases List.mem_cons.1 c with c | c
        · exact big _ dca c
        · rcases List.mem_cons.1 c with c | c
          · exact big _ dbc c
          · exact no c
    · refine ⟨?_, ?_, ?_⟩
      · exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_self _ _))
      · exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)
      · exact List.mem_cons_self _ _
    · intro e m
      rcases List.mem_cons.1 m with c | c
      · rw [c, dab]; omega
      · rcases List.mem_cons.1 c with c | c
        · rw [c, dca]; omega
        · rcases List.mem_cons.1 c with c | c
          · rw [c, dbc]; omega
          · have := low e c; omega
/-- **Claim C as it is worded is not enough:** with no wait when both are as deep, a world goes on for ever, in the bare frame, and [[y, x], x] is never made. -/
theorem as_worded_is_not_enough : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ Always (Step (AsWorded bn)) W ∧ GoesOn W ∧ ∀ h, W.shows h → (two Y0 X0, X0) ∉ h :=
  growing bn _ ties (fun n => ⟨⟨[_, _, _], rfl⟩, by show _ < List.length (_ :: _ :: _ :: ties n); simp only [List.length_cons]; omega⟩) (fun n => (ties_ok n).1) (fun n => (ties_ok n).2.1) _ fun n => (ties_ok n).2.2.1
/-- the own-step rule (the past of BOTH), asked only for things that are there now -/
def OnlyThere (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, There h w → (N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h) ∧ (N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h)
def tow : Nat → Th Bool | 0 => X0 | n + 1 => two Y0 (tow n)
def climb' : Nat → List (Act Bool) | 0 => [] | n + 1 => (Y0, tow n) :: climb' n
theorem tow_ok (n : Nat) : bn.other (kind bn Y0) (kind bn (tow n)) = true ∧ depth (tow n) = n := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    refine ⟨?_, by show max 0 (depth (tow n)) + 1 = _; rw [ih.2, Nat.zero_max]⟩
    have := ih.1; revert this; show Count.other 2 (kind bn (tow n)) = true → Count.other 2 (Count.plus 2 (kind bn (tow n))) = true
    generalize kind bn (tow n) = k; revert k; decide
theorem in_climb {e : Act Bool} : ∀ {n}, e ∈ climb' n → ∃ j, j < n ∧ e = (Y0, tow j)
  | 0, m => nomatch m
  | n + 1, m => (List.mem_cons.1 m).elim (fun c => ⟨n, Nat.lt_succ_self _, c⟩) fun c => let ⟨j, a, b⟩ := in_climb c; ⟨j, Nat.lt_succ_of_lt a, b⟩
theorem to_climb (j : Nat) : ∀ {n}, j < n → (Y0, tow j) ∈ climb' n
  | 0, a => absurd a (Nat.not_lt_zero _)
  | n + 1, a => by
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ a) with c | c
    · exact List.mem_cons_of_mem _ (to_climb j c)
    · rw [c]; exact List.mem_cons_self _ _
theorem climb_ok (n : Nat) : Lawful bn (climb' n) ∧ Step (OnlyThere bn) (climb' n) ∧ (X0, Y0) ∉ climb' n := by
  induction n with
  | zero => exact ⟨trivial, trivial, fun m => nomatch m⟩
  | succ n ih =>
    refine ⟨⟨ih.1, trivial, ?_, (tow_ok n).1, fun m => ?_⟩, ⟨ih.2.1, fun w t => ⟨fun o d => ?_, fun _ d => absurd d (Nat.not_lt_zero _)⟩⟩, fun m => ?_⟩
    · cases n with
      | zero => trivial
      | succ n => exact List.mem_cons_self _ _
    · obtain ⟨j, a, b⟩ := in_climb m; injection b with _ b; have := congrArg depth b; rw [(tow_ok n).2, (tow_ok j).2] at this; omega
    · have d : depth w < depth (tow n) := d
      rw [(tow_ok n).2] at d
      cases w with
      | st s => cases s with
        | false => exact to_climb 0 (by omega)
        | true => cases o
      | two p q =>
        obtain ⟨j, a, b⟩ := in_climb (show (p, q) ∈ climb' n from t); injection b with b1 b2; subst b1; subst b2
        have : depth (two Y0 (tow j)) = j + 1 := (tow_ok (j + 1)).2
        exact to_climb (j + 1) (by omega)
    · obtain ⟨_, _, b⟩ := in_climb m; injection b with b; injection b with b; cases b
/-- **It has to wait for things that are not there yet.** Asked only for what is there, the past of both is not enough: y goes on alone, and [x, y] is never made. -/
theorem what_is_there_is_not_enough : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ Always (Step (OnlyThere bn)) W ∧ GoesOn W ∧ ∀ h, W.shows h → (X0, Y0) ∉ h :=
  growing bn _ climb' (fun n => ⟨List.suffix_cons _ _, by show _ < List.length (_ :: climb' n); rw [List.length_cons]; exact Nat.lt_succ_self _⟩) (fun n => (climb_ok n).1) (fun n => (climb_ok n).2.1) _ fun n => (climb_ok n).2.2
/-! ## 3. Claim C on other nets -/
/-- It is enough wherever every making can be carried on, in c more steps at most, into something other to any given thing. -/
theorem enough_where_it_hangs_together (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (c : Nat) (reach : ∀ p q v : Th S, Right N (two p q) → Right N v → ∃ d, Right N d ∧ (p, q) ∈ into d ∧ depth d ≤ deep (p, q) + c ∧ N.other (kind N v) (kind N d) = true)
    {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (s : Always (Step (Less N)) W) (g : GoesOn W) : All N W := by
  intro a ra; cases a with
  | st c => exact ⟨[], i, trivial⟩
  | two p q =>
    obtain ⟨h, w, ⟨u, v⟩, m, d⟩ := far_enough N all every i l g (deep (p, q) + c + 1)
    have rr := lawful_right N (l h w) (two u v) m
    have wt := waited N (s h w) m
    have d : deep (p, q) + c + 1 ≤ max (depth u) (depth v) := d
    refine ⟨h, w, ?_⟩
    rcases Nat.lt_or_ge (depth v) (depth u) with c' | c'
    · obtain ⟨z, rz, pz, dz, oz⟩ := reach p q v ra rr.2.1
      exact it_tells N (l h w) z (Audit46.both_there N (l h w) ((wt z rz).2 c' oz (by omega))).2 _ pz
    · obtain ⟨z, rz, pz, dz, oz⟩ := reach p q u ra rr.1
      exact it_tells N (l h w) z (Audit46.both_there N (l h w) ((wt z rz).1 c' oz (by omega))).2 _ pz
/-- two pairs, silent to each other -/
def pn : Net (Bool × Bool) (Fin 4 × Fin 4) where
  k := fun s => if s.1 then (0, bn.k s.2) else (bn.k s.2, 0)
  plus := fun a b => (Count.plus a.1 b.1, Count.plus a.2 b.2)
  other := fun a b => xor (Count.other a.1 b.1) (Count.other a.2 b.2)
  swap := fun a b => by
    show (Count.plus a.1 b.1, Count.plus a.2 b.2) = (Count.plus b.1 a.1, Count.plus b.2 a.2)
    rw [show Count.plus a.1 b.1 = Count.plus b.1 a.1 from bn.swap _ _, show Count.plus a.2 b.2 = Count.plus b.2 a.2 from bn.swap _ _]
  back := fun a b => by
    show xor (Count.other a.1 b.1) (Count.other a.2 b.2) = xor (Count.other b.1 a.1) (Count.other b.2 a.2)
    rw [show Count.other a.1 b.1 = Count.other b.1 a.1 from bn.back _ _, show Count.other a.2 b.2 = Count.other b.2 a.2 from bn.back _ _]
  self := fun a => by
    show xor (Count.other a.1 a.1) (Count.other a.2 a.2) = false
    rw [show Count.other a.1 a.1 = false from bn.self _, show Count.other a.2 a.2 = false from bn.self _]; rfl
def emb : Th Bool → Th (Bool × Bool) | st b => st (false, b) | two u v => two (emb u) (emb v)
def embA (e : Act Bool) : Act (Bool × Bool) := (emb e.1, emb e.2)
theorem zero_zero : Count.other 0 0 = false := by decide
theorem other_zero : ∀ k : Fin 4, Count.other k 0 = false ∧ Count.other 0 k = false := by decide
theorem kind_emb (a : Th Bool) : kind pn (emb a) = (kind bn a, 0) := by
  induction a with
  | st b => cases b <;> rfl
  | two u v iu iv => show pn.plus (kind pn (emb u)) (kind pn (emb v)) = _; rw [iu, iv]; exact Prod.ext rfl (by show Count.plus 0 0 = 0; decide)
theorem other_emb (a b : Th Bool) : pn.other (kind pn (emb a)) (kind pn (emb b)) = bn.other (kind bn a) (kind bn b) := by
  rw [kind_emb, kind_emb]; show xor (Count.other _ _) (Count.other 0 0) = _; rw [zero_zero, Bool.xor_false]; rfl
theorem depth_emb (a : Th Bool) : depth (emb a) = depth a := by
  induction a with
  | st b => rfl
  | two u v iu iv => show max _ _ + 1 = max _ _ + 1; rw [iu, iv]
theorem emb_inj : ∀ {a b : Th Bool}, emb a = emb b → a = b := fun {a} => by
  induction a with
  | st s => intro b e; cases b with
    | st t => injection e with e; injection e with _ e; rw [e]
    | two p q => cases e
  | two u v iu iv => intro b e; cases b with
    | st t => cases e
    | two p q => injection e with e1 e2; rw [iu e1, iv e2]
theorem right_emb {a : Th Bool} (r : Right bn a) : Right pn (emb a) := by
  induction a with
  | st s => trivial
  | two u v iu iv => exact ⟨iu r.1, iv r.2.1, by rw [other_emb]; exact r.2.2⟩
/-- a thing that can be made is of the first pair, or it has nothing of the first pair -/
theorem one_or_other_pair : ∀ w, Right pn w → (∃ a, w = emb a ∧ Right bn a) ∨ (kind pn w).1 = 0 := fun w => by
  induction w with
  | st s => intro _; obtain ⟨b, c⟩ := s; cases b with
    | false => exact .inl ⟨st c, rfl, trivial⟩
    | true => exact .inr rfl
  | two p q ip iq =>
    intro r; have o := r.2.2
    rcases ip r.1 with ⟨a, ea, ra⟩ | za <;> rcases iq r.2.1 with ⟨b, eb, rb⟩ | zb
    · subst ea; subst eb; rw [other_emb] at o; exact .inl ⟨two a b, rfl, ra, rb, o⟩
    · exfalso; subst ea; rw [kind_emb] at o; have o : xor (Count.other _ (kind pn q).1) (Count.other 0 _) = true := o
      rw [zb, (other_zero _).1, (other_zero _).2] at o; cases o
    · exfalso; subst eb; rw [kind_emb] at o; have o : xor (Count.other (kind pn p).1 _) (Count.other _ 0) = true := o
      rw [za, (other_zero _).1, (other_zero _).2] at o; cases o
    · refine .inr ?_; show Count.plus (kind pn p).1 (kind pn q).1 = 0; rw [za, zb]; rfl
theorem met_in_the_pair {u : Th Bool} {w : Th (Bool × Bool)} (r : Right pn w) (o : pn.other (kind pn (emb u)) (kind pn w) = true) : ∃ a, w = emb a ∧ Right bn a := by
  rcases one_or_other_pair w r with k | z
  · exact k
  · exfalso; rw [kind_emb] at o; have o : xor (Count.other _ (kind pn w).1) (Count.other 0 _) = true := o
    rw [z, (other_zero _).1, (other_zero _).2] at o; cases o
theorem mem_emb {h : List (Act Bool)} {u v : Th Bool} : (emb u, emb v) ∈ h.map embA ↔ (u, v) ∈ h :=
  ⟨fun m => let ⟨e, me, q⟩ := List.mem_map.1 m; by have a := emb_inj (congrArg Prod.fst q); have b := emb_inj (congrArg Prod.snd q); rw [← a, ← b]; exact me, fun m => List.mem_map.2 ⟨_, m, rfl⟩⟩
theorem there_emb {h : List (Act Bool)} {u : Th Bool} (t : There h u) : There (h.map embA) (emb u) := by
  cases u with
  | st s => trivial
  | two p q => exact mem_emb.2 t
theorem lawful_emb : ∀ {h : List (Act Bool)}, Lawful bn h → Lawful pn (h.map embA)
  | [], _ => trivial
  | _ :: _, l => ⟨lawful_emb l.1, there_emb l.2.1, there_emb l.2.2.1, by rw [other_emb]; exact l.2.2.2.1, fun m => l.2.2.2.2 (mem_emb.1 m)⟩
theorem own_emb : ∀ {h : List (Act Bool)}, Audit46.OwnStep bn h → Audit46.OwnStep pn (h.map embA)
  | [], _ => trivial
  | (u, v) :: h, s => ⟨own_emb s.1, fun w r => ⟨fun (o : pn.other (kind pn (emb u)) (kind pn w) = true) (d : depth w < depth (emb v)) => by
      obtain ⟨a, ea, ra⟩ := met_in_the_pair r o; subst ea; rw [other_emb] at o; rw [depth_emb, depth_emb] at d
      exact mem_emb.2 ((s.2 a ra).1 o d), fun (o : pn.other (kind pn (emb v)) (kind pn w) = true) (d : depth w < depth (emb u)) => by
      obtain ⟨a, ea, ra⟩ := met_in_the_pair r o; subst ea; rw [other_emb] at o; rw [depth_emb, depth_emb] at d
      exact mem_emb.2 ((s.2 a ra).2 o d)⟩⟩
/-- **Where it does not hang together it fails:** two pairs silent to each other. Own step and the past of one are both kept, it goes on for ever, and the second pair never meets. -/
theorem not_enough_on_two_pairs : Adds pn ∧ ∃ W : World (List (Act (Bool × Bool))), W.shows [] ∧ One W ∧ Always (Lawful pn) W ∧ Always (Audit46.OwnStep pn) W ∧ Always (Step (Less pn)) W ∧ GoesOn W ∧ Right pn (two (st (true, false)) (st (true, true))) ∧ ∀ h, W.shows h → (st (true, false), st (true, true)) ∉ h := by
  constructor
  · intro a b c o
    have ad : ∀ a b c : Fin 4, Count.other c (Count.plus a b) = xor (Count.other c a) (Count.other c b) := by decide
    show xor (Count.other c.1 (Count.plus a.1 b.1)) (Count.other c.2 (Count.plus a.2 b.2)) = xor (xor (Count.other c.1 a.1) (Count.other c.2 a.2)) (xor (Count.other c.1 b.1) (Count.other c.2 b.2))
    rw [ad, ad]; cases Count.other c.1 a.1 <;> cases Count.other c.1 b.1 <;> cases Count.other c.2 a.2 <;> cases Count.other c.2 b.2 <;> rfl
  obtain ⟨W, i, one, l, s, g⟩ := Audit46.in_the_bare_frame.2.2
  refine ⟨⟨fun g => ∃ h, W.shows h ∧ g = h.map embA, fun {a b} s ⟨h, w, e⟩ => ?_⟩, ⟨[], i, rfl⟩, ?_, ?_, ?_, ?_, ?_, ⟨trivial, trivial, rfl⟩, ?_⟩
  · obtain ⟨k, q⟩ := s; rw [e] at q
    obtain ⟨h1, h2, e1, _, e3⟩ := List.map_eq_append_iff.1 q.symm
    exact ⟨h2, W.down ⟨h1, e1.symm⟩ w, e3.symm⟩
  · rintro _ _ ⟨h, w, e⟩ ⟨h', w', e'⟩; rw [e, e']
    exact (one h h' w w').imp (fun ⟨p, q⟩ => ⟨p.map embA, by rw [← q, List.map_append]⟩) (fun ⟨p, q⟩ => ⟨p.map embA, by rw [← q, List.map_append]⟩)
  · rintro _ ⟨h, w, e⟩; rw [e]; exact lawful_emb (l h w)
  · rintro _ ⟨h, w, e⟩; rw [e]; exact own_emb (s h w)
  · rintro _ ⟨h, w, e⟩; rw [e]; exact own_is_less pn (own_emb (s h w))
  · rintro _ ⟨h, w, e⟩; obtain ⟨f, k⟩ := g h w; exact ⟨embA f, f :: h, k, by rw [e]; rfl⟩
  · rintro _ ⟨h, w, e⟩ m; rw [e] at m; obtain ⟨f, _, q⟩ := List.mem_map.1 m
    have := congrArg Prod.fst q; cases hf : f.1 with
    | st s => have q' : emb f.1 = st (true, false) := this; rw [hf] at q'; injection q' with q'; injection q' with q'; cases q'
    | two a b => have q' : emb f.1 = st (true, false) := this; rw [hf] at q'; cases q'
/-! ## 4. Claim D -/
/-- **The record of whom it has met fails the test of round 47.** Two acts on x, first a then v, or first v then a (`Audit47.two_orders_no_minus`): what x has met is not the same after both. -/
theorem who_tells_the_order {x a v : Th S} (n : a ≠ v) : who [(two x a, v), (x, a)] x ≠ who [(two x v, a), (x, v)] x := fun e => by
  have k := congrFun (congrArg Prod.snd e) a
  have m : (x, a) ∈ [(two x v, a), (x, v)] := k.mp (List.mem_cons_of_mem _ (List.mem_cons_self _ _))
  have big : ∀ u w : Th S, u ≠ two u w := fun u w e => by have := congrArg depth e; have t : depth u < depth (two u w) := Nat.lt_succ_of_le (Nat.le_max_left _ _); omega
  rcases List.mem_cons.1 m with c | c
  · injection c with c; exact big _ _ c
  · rcases List.mem_cons.1 c with c | c
    · injection c with _ c; exact n c
    · cases c
/-- a thing with all it has met, as the first or as the second -/
def met (h : List (Act S)) (u : Th S) : Th S × (Th S → Prop) := (u, fun w => (u, w) ∈ h ∨ (w, u) ∈ h)
/-- **"Each act changes one of its makers" is the convention that only the first does the meeting.** Counted for both, an act changes both makers, or none at all: -/
theorem both_or_none {h : List (Act S)} {u v : Th S} (n : (u, v) ∉ h) : ((v, u) ∉ h → met ((u, v) :: h) u ≠ met h u ∧ met ((u, v) :: h) v ≠ met h v) ∧ ((v, u) ∈ h → ∀ w, met ((u, v) :: h) w = met h w) := by
  refine ⟨fun n' => ⟨fun e => ?_, fun e => ?_⟩, fun m w => ?_⟩
  · exact ((congrFun (congrArg Prod.snd e) v).mp (.inl (List.mem_cons_self _ _))).elim n n'
  · exact ((congrFun (congrArg Prod.snd e) u).mp (.inr (List.mem_cons_self _ _))).elim n' n
  · unfold met; congr 1; funext z; apply propext
    refine ⟨fun k => ?_, fun k => k.imp (List.mem_cons_of_mem _) (List.mem_cons_of_mem _)⟩
    rcases k with k | k <;> rcases List.mem_cons.1 k with c | c
    · injection c with c1 c2; rw [c1, c2]; exact .inr m
    · exact .inl c
    · injection c with c1 c2; rw [c1, c2]; exact .inl m
    · exact .inr c
/-! ## 5. Claim E: the minus of `two_ways` is the old one -/
/-- one way, with the last act done by [u, v]'s two makers one after the other: first u, then v -/
def old_way (u v : Th S) : Th S := two (two (two (two u v) u) u) v
/-- **The same fact again.** Let w = [u, v]. One way has the very word of [[[w, u], u], v], which can be made too; and the other way is [[[u, w], u], v]. They differ in one making: [w, u] or [u, w]. That is the minus between [a, b] and [b, a]. -/
theorem the_old_minus {N : Net S K} (C : Words N L) (add : Adds N) {u v : Th S} (r : Right N (two u v)) :
    Right N (old_way u v) ∧ lit C (one_way u v) = lit C (old_way u v) ∧ old_way u v = two (two (two (two u v) u) u) v ∧ other_way u v = two (two (two u (two u v)) u) v ∧ lit C (two (two u v) u) = C.neg (lit C (two u (two u v))) := by
  obtain ⟨vu, uw, vw⟩ := a_ring_after_one_act add r.2.2
  have h1 : N.other (kind N (two u v)) (kind N u) = true := by rw [ThreeHits.after add r.2.2, N.self, vu]; rfl
  have h2 : N.other (kind N (two (two u v) u)) (kind N u) = true := by rw [ThreeHits.after add h1, h1, N.self]; rfl
  have h3 : N.other (kind N (two (two (two u v) u) u)) (kind N v) = true := by rw [ThreeHits.after add h2, ThreeHits.after add h1, ThreeHits.after add r.2.2, r.2.2, N.self]; rfl
  refine ⟨⟨⟨⟨r, r.1, h1⟩, r.1, h2⟩, r.2.1, h3⟩, ?_, rfl, rfl, the_other_way C add (u := u) (v := two u v) ⟨r.1, r, uw⟩⟩
  show C.mul (C.mul (C.mul (lit C u) (lit C v)) (lit C u)) (C.mul (lit C u) (lit C v)) = C.mul (C.mul (C.mul (C.mul (lit C u) (lit C v)) (lit C u)) (lit C u)) (lit C v)
  rw [← C.assoc]
/-- **Not three acts in two orders:** on any record the act (u, v) comes before the first act of the other way too, and the two ways have that one act in common. -/
theorem v_acts_first_both_times (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (t : There h (two u (two u v))) : (u, v) ∈ h :=
  it_tells N l _ t _ (List.mem_cons_of_mem _ (List.mem_append_right _ (List.mem_cons_self _ _)))
/-- **Where all of it is made both are there, on one record, also if the world does not go one way** (`the_minus_comes` and `to_forbid_it` ask `One` for nothing). -/
theorem no_need_of_one_way {N : Net S K} (C : Words N L) (add : Adds N) {W : World (List (Act S))} (l : Always (Lawful N) W) (all : All N W) {u v : Th S} (r : Right N (two u v)) :
    ∃ h, W.shows h ∧ There h (one_way u v) ∧ There h (other_way u v) ∧ lit C (one_way u v) = C.neg (lit C (other_way u v)) := by
  obtain ⟨ra, rb, m, same⟩ := two_ways C add r
  have av : N.other (kind N (one_way u v)) (kind N v) = true := by
    have := same v; rw [this, show N.other (kind N (other_way u v)) (kind N v) = _ from ThreeHits.after add rb.2.2, rb.2.2, N.self]; rfl
  have ab : N.other (kind N (one_way u v)) (kind N (other_way u v)) = false := by rw [same, N.self]
  have bv : N.other (kind N v) (kind N (other_way u v)) = true := by rw [N.back, ← same]; exact av
  have big : Right N (two (two (one_way u v) v) (other_way u v)) := ⟨⟨ra, r.2.1, av⟩, rb, by rw [ThreeHits.after add av, ab, bv]; rfl⟩
  obtain ⟨h, s, t⟩ := all _ big
  refine ⟨h, s, ?_, ?_, m⟩
  · exact it_tells N (l h s) _ t _ (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _)))))
  · exact it_tells N (l h s) _ t _ (List.mem_cons_of_mem _ (List.mem_append_right _ (List.mem_cons_self _ _)))
/-- "It goes on" alone: one world with none of them, for no u and v at all. (`it_can_wait` has another world for each u, v.) -/
theorem none_at_all (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∃ W : World (List (Act S)), (W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ GoesOn W) ∧ ∀ u v h, W.shows h → ¬ There h (one_way u v) :=
  ⟨Two.climb x y, Two.climb_goes_on N new xy, fun u v h ⟨n, s⟩ m => by obtain ⟨j, _, q⟩ := Two.in_path (s.subset (show (two (two u v) u, two u v) ∈ h from m)); injection q with _ q; cases q⟩
/-! ## 6. Claim E: if each two have to meet only once, the minus can be forbidden -/
/-- each two meet in one order only -/
def InOneOrder (h : List (Act S)) : Prop := ∀ u v, (u, v) ∈ h → (v, u) ∉ h
theorem one_order_testable : Testable (Always (S := S) InOneOrder) := always_testable _
/-- **A rule that can be tested, names nothing and looks at the two only, and the two ways are never both there.** -/
theorem one_order_forbids_it {N : Net S K} {h : List (Act S)} (l : Lawful N h) (o : InOneOrder h) (u v : Th S) : ¬ (There h (one_way u v) ∧ There h (other_way u v)) := fun ⟨a, b⟩ =>
  o (two u v) u (it_tells N l _ a _ (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _))))
    (it_tells N l _ b _ (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _))))))
/-- who is named first, by what the two mean: x before [x, y] before y -/
def lead (j k : Fin 4) : Bool := (decide (j = 1) && (decide (k = 2) || decide (k = 3))) || (decide (j = 3) && decide (k = 2))
theorem lead_one : ∀ j k : Fin 4, Count.other j k = true → lead j k = !lead k j := by decide
theorem lead_not : ∀ j k : Fin 4, lead j k = true → lead k j = false ∧ Count.other j k = true := by decide
/-- made with the right one named first, all the way down -/
def Fine : Th Bool → Prop | st _ => True | two u v => Fine u ∧ Fine v ∧ lead (kind bn u) (kind bn v) = true
theorem fine_right : ∀ {a}, Fine a → Right bn a := fun {a} => by
  induction a with
  | st s => exact fun _ => trivial
  | two u v iu iv => exact fun f => ⟨iu f.1, iv f.2.1, (lead_not _ _ f.2.2).2⟩
def Led : List (Act Bool) → Prop | [] => True | e :: h => Led h ∧ lead (kind bn e.1) (kind bn e.2) = true ∧ ∀ p q, Fine (two p q) → deep (p, q) < deep e → (p, q) ∈ h
theorem led_fine : ∀ {h : List (Act Bool)}, Lawful bn h → Led h → ∀ a, There h a → Fine a
  | [], _, _, a, t => by cases a with
    | st s => trivial
    | two u v => cases t
  | (u, v) :: h, l, d, a, t => by
    cases a with
    | st s => trivial
    | two p q =>
      rcases List.mem_cons.1 t with c | c
      · injection c with c1 c2; rw [c1, c2]; exact ⟨led_fine l.1 d.1 _ l.2.1, led_fine l.1 d.1 _ l.2.2.1, d.2.1⟩
      · exact led_fine l.1 d.1 (two p q) c
theorem led_low : ∀ {h : List (Act Bool)}, Led h → ∀ e, e ∈ h → ∀ p q, Fine (two p q) → deep (p, q) < deep e → (p, q) ∈ h
  | _ :: h, d, e, m, p, q, f, lt => by
    rcases List.mem_cons.1 m with c | c
    · exact List.mem_cons_of_mem _ (d.2.2 p q f (by rw [← c]; exact lt))
    · exact List.mem_cons_of_mem _ (led_low d.1 e c p q f lt)
theorem tower_fine (n : Nat) : Fine (tower false true n) ∧ lead (kind bn (tower false true n)) 2 = true := by
  induction n with
  | zero => exact ⟨trivial, rfl⟩
  | succ n ih =>
    refine ⟨⟨ih.1, trivial, ih.2⟩, ?_⟩
    have := ih.2; revert this; show _ → lead (Count.plus (kind bn (tower false true n)) 2) 2 = true
    generalize kind bn (tower false true n) = k; revert k; decide
theorem led_next {h : List (Act Bool)} (l : Lawful bn h) (d : Led h) : ∃ e, Lawful bn (e :: h) ∧ Led (e :: h) := by
  have some_left : ∃ e : Act Bool, Fine (two e.1 e.2) ∧ e ∉ h := by
    refine Classical.byContradiction fun no => ?_
    have all : ∀ n, (tower false true n, st true) ∈ h := fun n => Classical.byContradiction fun c => no ⟨(tower false true n, st true), ⟨(tower_fine n).1, trivial, (tower_fine n).2⟩, c⟩
    have b : ∀ h : List (Act Bool), ∃ B, ∀ e, e ∈ h → depth e.1 ≤ B := fun h => by
      induction h with
      | nil => exact ⟨0, fun _ m => nomatch m⟩
      | cons e h ih =>
        obtain ⟨B, k⟩ := ih
        refine ⟨max B (depth e.1), fun f m => ?_⟩
        rcases List.mem_cons.1 m with c | c
        · rw [c]; exact Nat.le_max_right _ _
        · exact Nat.le_trans (k f c) (Nat.le_max_left _ _)
    obtain ⟨B, k⟩ := b h
    have := k _ (all (B + 1))
    rw [(tower_right bn Audit46.bare.2.2.1 Audit46.bare.2.2.2 (B + 1)).2.2] at this; omega
  obtain ⟨e0, k0⟩ := some_left
  obtain ⟨n, ⟨⟨u, v⟩, ⟨f, nu⟩, d1⟩, min⟩ := Audit46.least (P := fun n => ∃ e : Act Bool, (Fine (two e.1 e.2) ∧ e ∉ h) ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
  have less : ∀ p q, Fine (two p q) → deep (p, q) < n → (p, q) ∈ h := fun p q fp lt => Classical.byContradiction fun c => min _ lt ⟨(p, q), ⟨fp, c⟩, rfl⟩
  have there : ∀ a, Fine a → depth a ≤ n → There h a := fun a fa da => by
    cases a with
    | st s => trivial
    | two p q => exact less p q fa da
  have d1 : max (depth u) (depth v) = n := d1
  exact ⟨(u, v), ⟨l, there u f.1 (by omega), there v f.2.1 (by omega), (lead_not _ _ f.2.2).2, nu⟩, d, f.2.2, fun p q fp lt => less p q fp (by rw [← d1]; exact lt)⟩
/-- signed words for one x and one y, x x = y y = 1, x y = minus y x -/
def one_pair : Words bn (Bool × Fin 4) where
  mul := fun a b => (xor (xor a.1 b.1) ((decide (a.2 = 2) || decide (a.2 = 3)) && (decide (b.2 = 1) || decide (b.2 = 3))), Count.plus a.2 b.2)
  neg := fun a => (!a.1, a.2)
  g := fun s => (false, bn.k s)
  assoc := by
    rintro ⟨a, j⟩ ⟨b, k⟩ ⟨c, l⟩
    have pl : ∀ j k l : Fin 4, Count.plus (Count.plus j k) l = Count.plus j (Count.plus k l) := by decide
    have sg : ∀ j k l : Fin 4, xor ((decide (j = 2) || decide (j = 3)) && (decide (k = 1) || decide (k = 3))) ((decide (Count.plus j k = 2) || decide (Count.plus j k = 3)) && (decide (l = 1) || decide (l = 3))) = xor ((decide (k = 2) || decide (k = 3)) && (decide (l = 1) || decide (l = 3))) ((decide (j = 2) || decide (j = 3)) && (decide (Count.plus k l = 1) || decide (Count.plus k l = 3))) := by decide
    refine Prod.ext ?_ (pl j k l)
    have := sg j k l; dsimp only; revert this
    generalize ((decide (j = 2) || decide (j = 3)) && (decide (k = 1) || decide (k = 3))) = p1
    generalize ((decide (Count.plus j k = 2) || decide (Count.plus j k = 3)) && (decide (l = 1) || decide (l = 3))) = p2
    generalize ((decide (k = 2) || decide (k = 3)) && (decide (l = 1) || decide (l = 3))) = p3
    generalize ((decide (j = 2) || decide (j = 3)) && (decide (Count.plus k l = 1) || decide (Count.plus k l = 3))) = p4
    cases a <;> cases b <;> cases c <;> cases p1 <;> cases p2 <;> cases p3 <;> cases p4 <;> decide
  two_neg := fun a => Prod.ext (Bool.not_not _) rfl
  left := fun a b => by refine Prod.ext ?_ rfl; dsimp only; cases a.1 <;> cases b.1 <;> simp
  right := fun a b => by refine Prod.ext ?_ rfl; dsimp only; cases a.1 <;> cases b.1 <;> simp
  swap := fun s t => by cases s <;> cases t <;> rfl
/-- what is made with the right one first has the plain word of what it means -/
theorem fine_word : ∀ {a}, Fine a → lit one_pair a = (false, kind bn a) := fun {a} => by
  induction a with
  | st s => exact fun _ => rfl
  | two u v iu iv =>
    intro f; show one_pair.mul (lit one_pair u) (lit one_pair v) = _; rw [iu f.1, iv f.2.1]
    have : ∀ j k : Fin 4, lead j k = true → (xor (xor false false) ((decide (j = 2) || decide (j = 3)) && (decide (k = 1) || decide (k = 3))), Count.plus j k) = (false, Count.plus j k) := by decide
    exact this _ _ f.2.2
/-- **Against "no rule forbids the minus".** In the bare frame there is a world, one way, that goes on for ever, where each two others that are there do meet, in one order; the rule can be tested; and no two things there that mean the same ever have opposite words, be they made by three acts or by any number. Here the minus is something. -/
theorem each_two_meet_and_no_minus : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ GoesOn W ∧ Always InOneOrder W ∧
    Always (fun h => ∀ e, e ∈ h → lead (kind bn e.1) (kind bn e.2) = true) W ∧
    (∀ h u v, W.shows h → There h u → There h v → bn.other (kind bn u) (kind bn v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g)) ∧
    (∀ h a b, W.shows h → There h a → There h b → kind bn a = kind bn b → lit one_pair a = lit one_pair b) ∧ (∀ a, one_pair.neg a ≠ a) := by
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => Lawful bn h ∧ Led h) ⟨trivial, trivial⟩ (fun _ _ k => ⟨k.1.1, k.2.1⟩) fun h k => led_next k.1 k.2
  have led : Always (fun h => ∀ e, e ∈ h → lead (kind bn e.1) (kind bn e.2) = true) W := fun h w e m => (led_fine (p h w).1 (p h w).2 (two e.1 e.2) m).2.2
  refine ⟨W, i, one, fun h w => (p h w).1, go, fun h w u v m m' => ?_, led, fun h u v w tu tv o => ?_, fun h a b w ta tb e => ?_, fun a e => ?_⟩
  · have a := led h w _ m; have b := led h w _ m'; rw [(lead_not _ _ a).1] at b; cases b
  · obtain ⟨g, wg, e, m, d⟩ := far_enough bn [false, true] (by decide) i (fun h w => (p h w).1) go (max (depth u) (depth v) + 1)
    have fu := led_fine (p h w).1 (p h w).2 u tu; have fv := led_fine (p h w).1 (p h w).2 v tv
    refine ⟨g, wg, ?_⟩
    cases c : lead (kind bn u) (kind bn v) with
    | true => exact .inl (led_low (p g wg).2 e m u v ⟨fu, fv, c⟩ d)
    | false =>
      have c' : lead (kind bn v) (kind bn u) = true := by have := lead_one _ _ o; rw [c] at this; revert this; cases lead (kind bn v) (kind bn u) <;> decide
      exact .inr (led_low (p g wg).2 e m v u ⟨fv, fu, c'⟩ (by show max _ _ < _; rw [Nat.max_comm]; exact d))
  · rw [fine_word (led_fine (p h w).1 (p h w).2 a ta), fine_word (led_fine (p h w).1 (p h w).2 b tb), e]
  · have := congrArg Prod.fst e; revert this; show (!a.1) = a.1 → False; cases a.1 <;> decide
/-! ## 7. Claims A and B, if a thing is what it means -/
theorem first_act : ∀ {h : List (Act Bool)}, Lawful bn h → h ≠ [] → (st false, st true) ∈ h ∨ (st true, st false) ∈ h
  | [], _, n => absurd rfl n
  | (u, v) :: h, l, _ => by
    cases h with
    | cons f k => exact (first_act l.1 (fun e => nomatch e)).imp (List.mem_cons_of_mem _) (List.mem_cons_of_mem _)
    | nil =>
      cases u with
      | two p q => exact absurd l.2.1 (fun m => nomatch m)
      | st a => cases v with
        | two p q => exact absurd l.2.2.1 (fun m => nomatch m)
        | st b =>
          cases a <;> cases b
          · exact absurd l.2.2.2.1 (by decide)
          · exact .inl (List.mem_cons_self _ _)
          · exact .inr (List.mem_cons_self _ _)
          · exact absurd l.2.2.2.1 (by decide)
/-- what u answers to all that is there: its row -/
def row (N : Net S K) (all : List S) (h : List (Act S)) (u : Th S) : List Bool := (Audit46.view N all h).map fun k => N.other (kind N u) k
/-- **Something that can be read of x does tell.** In the bare frame the row of x tells that x and y have met (not in which order): more than one thing there is other to x. -/
theorem its_row_tells {h : List (Act Bool)} (l : Lawful bn h) : 2 ≤ ((row bn [false, true] h (st false)).filter id).length ↔ (st false, st true) ∈ h ∨ (st true, st false) ∈ h := by
  have e : row bn [false, true] h (st false) = false :: true :: h.map fun e => bn.other (kind bn (st false)) (kind bn (two e.1 e.2)) := by
    unfold row Audit46.view; rw [List.map_append, List.map_map, List.map_map]; rfl
  have e' : ((row bn [false, true] h (st false)).filter id).length = ((h.map fun e => bn.other (kind bn (st false)) (kind bn (two e.1 e.2))).filter id).length + 1 := by rw [e]; rfl
  rw [e']
  constructor
  · intro k; refine first_act l fun z => ?_; rw [z] at k; exact absurd k (by decide)
  · intro k
    have some : true ∈ (h.map fun e => bn.other (kind bn (st false)) (kind bn (two e.1 e.2))).filter id := by
      refine List.mem_filter.2 ⟨?_, rfl⟩
      rcases k with k | k
      · exact List.mem_map.2 ⟨_, k, rfl⟩
      · exact List.mem_map.2 ⟨_, k, rfl⟩
    exact Nat.succ_le_succ (List.length_pos_of_mem some)
/-- but not in which order: for that A stands for comparing too -/
theorem no_row_tells_the_order (N : Net S K) (all : List S) (u v w : Th S) (h : List (Act S)) : row N all ((u, v) :: h) w = row N all ((v, u) :: h) w := by
  unfold row Audit46.view; rw [List.map_cons, List.map_cons, show kind N (two (u, v).1 (u, v).2) = kind N (two (v, u).1 (v, u).2) from N.swap _ _]
/-- **And B turns round:** if a thing is what it means, "it goes on" gives all there is, with no rule at all (bare frame). -/
theorem all_that_can_be_meant {W : World (List (Act Bool))} (i : W.shows []) (l : Always (Lawful bn) W) (g : GoesOn W) : ∀ a, Right bn a → ∃ h b, W.shows h ∧ There h b ∧ kind bn b = kind bn a := fun a r => by
  obtain ⟨e, w⟩ := g [] i
  have n := Audit46.bare_kind a r
  have c : ∀ k : Fin 4, k ≠ 0 → k = 1 ∨ k = 2 ∨ k = 3 := by decide
  rcases c _ n with c | c | c
  · exact ⟨[], st false, i, trivial, c.symm⟩
  · exact ⟨[], st true, i, trivial, c.symm⟩
  · rcases first_act (l _ w) (fun e => nomatch e) with m | m
    · exact ⟨_, two (st false) (st true), w, m, c.symm⟩
    · exact ⟨_, two (st true) (st false), w, m, c.symm⟩
/-! ## 8. A rule that names nothing, can be tested, makes each two meet, and forbids the pair -/
/-- each two meet once, and no act goes deeper while two that are there and less deep have not met -/
def OnceInStep (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => OnceInStep N h ∧ (e.2, e.1) ∉ h ∧ ∀ p q, There h p → There h q → N.other (kind N p) (kind N q) = true → deep (p, q) < deep e → (p, q) ∈ h ∨ (q, p) ∈ h
theorem once_one_order (N : Net S K) : ∀ {h : List (Act S)}, Lawful N h → OnceInStep N h → InOneOrder h
  | [], _, _ => fun _ _ m => nomatch m
  | (a, b) :: h, l, o => fun u v m m' => by
    rcases List.mem_cons.1 m with c | c <;> rcases List.mem_cons.1 m' with c' | c'
    · injection c with c1 c2; injection c' with c3 c4; have := l.2.2.2.1; rw [show a = b from c1.symm.trans c4, N.self] at this; cases this
    · injection c with c1 c2; rw [c1, c2] at c'; exact o.2.1 c'
    · injection c' with c1 c2; rw [c1, c2] at c; exact o.2.1 c
    · exact once_one_order N l.1 o.1 u v c c'
theorem once_suffix (N : Net S K) {g : List (Act S)} : ∀ {k}, OnceInStep N (k ++ g) → OnceInStep N g | [], h => h | _ :: _, h => once_suffix N h.1
/-- **With "it goes on", each two others that are there meet, sooner or later; and the two ways are never both there.** Any net, any finite start, any world that goes one way. -/
theorem once_is_enough (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (o : Always (OnceInStep N) W) (go : GoesOn W) :
    (∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g)) ∧ ∀ h u v, W.shows h → ¬ (There h (one_way u v) ∧ There h (other_way u v)) := by
  refine ⟨fun h u v w tu tv uv => ?_, fun h u v w => one_order_forbids_it (l h w) (once_one_order N (l h w) (o h w)) u v⟩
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
  obtain ⟨g, wg, e, m, d⟩ := far_enough N all every i l go (B + deep (u, v) + 1)
  have out : e ∉ h := fun c => by have := k e c; omega
  refine ⟨g, wg, ?_⟩
  rcases one h g w wg with s | s
  · obtain ⟨t, q⟩ := s; subst q
    rcases List.mem_append.1 m with c | c
    · obtain ⟨t1, t2, q⟩ := List.append_of_mem c; subst q
      have big : OnceInStep N (e :: (t2 ++ h)) := once_suffix N (k := t1) (by have := o _ wg; rw [List.append_assoc, List.cons_append] at this; exact this)
      have sub : ∀ x, x ∈ t2 ++ h → x ∈ t1 ++ e :: t2 ++ h := fun x m => by rw [List.append_assoc, List.cons_append]; exact List.mem_append_right _ (List.mem_cons_of_mem _ m)
      exact (big.2.2 u v (there_more ⟨t2, rfl⟩ tu) (there_more ⟨t2, rfl⟩ tv) uv (by omega)).imp (sub _) (sub _)
    · exact absurd c out
  · exact absurd (s.subset m) out
/-- and it is not empty: in the bare frame there is such a world -/
theorem once_world : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ Always (OnceInStep bn) W ∧ GoesOn W := by
  obtain ⟨W, i, one, p, go⟩ := run_on (fun h => Lawful bn h ∧ Led h) ⟨trivial, trivial⟩ (fun _ _ k => ⟨k.1.1, k.2.1⟩) fun h k => led_next k.1 k.2
  have main : ∀ {h : List (Act Bool)}, Lawful bn h → Led h → OnceInStep bn h := fun {h} => by
    induction h with
    | nil => exact fun _ _ => trivial
    | cons e h ih =>
      intro l d
      refine ⟨ih l.1 d.1, fun m => ?_, fun p q tp tq o lt => ?_⟩
      · have a := (led_fine l.1 d.1 (two e.2 e.1) m).2.2; rw [(lead_not _ _ d.2.1).1] at a; cases a
      · have fp := led_fine l.1 d.1 p tp; have fq := led_fine l.1 d.1 q tq
        cases c : lead (kind bn p) (kind bn q) with
        | true => exact .inl (d.2.2 p q ⟨fp, fq, c⟩ lt)
        | false =>
          have c' : lead (kind bn q) (kind bn p) = true := by have := lead_one _ _ o; rw [c] at this; revert this; cases lead (kind bn q) (kind bn p) <;> decide
          exact .inr (d.2.2 q p ⟨fq, fp, c'⟩ (by show max _ _ < _; rw [Nat.max_comm]; exact lt))
  exact ⟨W, i, one, fun h w => (p h w).1, fun h w => main (p h w).1 (p h w).2, go⟩
/-! ## 9. Claims B and D: where makers stay, this "past" is only what is there now -/
/-- **`Less` reads which things are there, and nothing of when or how they came.** -/
theorem it_reads_what_is_there (N : Net S K) {h h' : List (Act S)} (same : ∀ a, There h a ↔ There h' a) (u v : Th S) : Less N h u v ↔ Less N h' u v :=
  ⟨fun k w r => ⟨fun a b c => (same (two u w)).1 ((k w r).1 a b c), fun a b c => (same (two v w)).1 ((k w r).2 a b c)⟩, fun k w r => ⟨fun a b c => (same (two u w)).2 ((k w r).1 a b c), fun a b c => (same (two v w)).2 ((k w r).2 a b c)⟩⟩
end Audit48
#print axioms Audit48.the_first_can_be_enough
#print axioms Audit48.the_deeper_can_be_enough
#print axioms Audit48.as_worded_is_not_enough
#print axioms Audit48.what_is_there_is_not_enough
#print axioms Audit48.enough_where_it_hangs_together
#print axioms Audit48.not_enough_on_two_pairs
#print axioms Audit48.who_tells_the_order
#print axioms Audit48.both_or_none
#print axioms Audit48.the_old_minus
#print axioms Audit48.v_acts_first_both_times
#print axioms Audit48.no_need_of_one_way
#print axioms Audit48.none_at_all
#print axioms Audit48.one_order_forbids_it
#print axioms Audit48.each_two_meet_and_no_minus
#print axioms Audit48.its_row_tells
#print axioms Audit48.no_row_tells_the_order
#print axioms Audit48.all_that_can_be_meant
#print axioms Audit48.once_is_enough
#print axioms Audit48.once_world
#print axioms Audit48.it_reads_what_is_there
