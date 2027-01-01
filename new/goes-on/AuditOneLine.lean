/-
AuditOneLine.lean -- audit of OneLine.lean. Lean 4.15.0, core only. No `sorry`. Imports OneLine.
1. `the_line_is_real`            if a theory can not be tested, then in every way of splitting it into a part that can and one line, the line can not.
2. `neither_forced_nor_tested`   "from some depth on, the one that `lead` names goes first". After every record it can still be so and can still not be so, and all of it is made both times. So it is not forced, and no record ever shows it or its contrary.
3. `others_give_it`              "all of it" says that each act IS done. Said so, each follows from all the others.
   `a_ladder`                    and all of it is one endless row of things, of which any endless part gives the rest.
4. `all_or_nothing_both_orders`  with [x, y] and [y, x] as two acts: what is alike fares alike just when all of it is made, or nothing ever is.
-/
import OneLine
namespace AuditOneLine
open Audit44 Th Happen Forced OneLine
variable {S K : Type}
/-- **Where a theory can not be tested, its line can not be tested either.** -/
theorem the_line_is_real {R : Type} [Rec R] {H T L : World R → Prop} (split : ∀ W, H W ↔ T W ∧ L W) (t : Testable T) (no : ¬ Testable H) : ¬ Testable L := fun l => no fun W n => by
  rcases Classical.em (T W) with a | a
  · obtain ⟨h, s, b⟩ := l W fun c => n ((split W).2 ⟨a, c⟩); exact ⟨h, s, fun V v k => b V v ((split V).1 k).2⟩
  · obtain ⟨h, s, b⟩ := t W a; exact ⟨h, s, fun V v k => b V v ((split V).1 k).1⟩
/-! ## Neither forced nor tested -/
theorem fill' (N : Net S K) (n : Nat) (l : List (Act S)) : ∀ h, Lawful N h → Full N n h → (∀ e, e ∈ l → Right N (two e.1 e.2) ∧ deep e ≤ n) → ∃ g, h <:+ g ∧ Lawful N g ∧ (∀ e, e ∈ l → e ∈ g) ∧ ∀ e, e ∈ g → e ∈ h ∨ e ∈ l := by
  induction l with
  | nil => exact fun h w _ _ => ⟨h, List.suffix_refl _, w, (fun _ m => nomatch m), fun _ m => .inl m⟩
  | cons e l ih =>
    intro h w f k
    have k' : ∀ e, e ∈ l → Right N (two e.1 e.2) ∧ deep e ≤ n := fun f m => k f (List.mem_cons_of_mem _ m)
    rcases Classical.em (e ∈ h) with m | m
    · obtain ⟨g, a, b, c, d⟩ := ih h w f k'
      exact ⟨g, a, b, fun x mx => (List.mem_cons.1 mx).elim (fun q => q ▸ a.subset m) (c x), fun x mx => (d x mx).imp id (List.mem_cons_of_mem _)⟩
    · obtain ⟨u, v⟩ := e
      obtain ⟨r, dp⟩ := k (u, v) (List.mem_cons_self _ _)
      have there : ∀ a : Th S, Right N a → depth a ≤ n → There h a := fun a ra da => by
        cases a with
        | st s => trivial
        | two p q => exact f p q ra (Nat.lt_of_succ_le da)
      have w' : Lawful N ((u, v) :: h) := ⟨w, there u r.1 (Nat.le_trans (Nat.le_max_left _ _) dp), there v r.2.1 (Nat.le_trans (Nat.le_max_right _ _) dp), r.2.2, m⟩
      obtain ⟨g, a, b, c, d⟩ := ih ((u, v) :: h) w' (fun p q rp dq => List.mem_cons_of_mem _ (f p q rp dq)) k'
      refine ⟨g, (List.suffix_cons _ _).trans a, b, fun x mx => (List.mem_cons.1 mx).elim (fun q => q ▸ a.subset (List.mem_cons_self _ _)) (c x), fun x mx => ?_⟩
      rcases d x mx with q | q
      · rcases List.mem_cons.1 q with q | q
        · exact .inr (by rw [q]; exact List.mem_cons_self _ _)
        · exact .inl q
      · exact .inr (List.mem_cons_of_mem _ q)
/-- sel: who goes first. From every lawful record some world goes on so that all of it is made, and each later pair is begun by the one that sel names. -/
theorem led_from (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (sel : Act S → Bool) {h : List (Act S)} (w : Lawful N h) : ∃ W : World (List (Act S)), W.shows h ∧ W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ All N W ∧
    ∀ u v, Right N (two u v) → sel (u, v) = true → sel (v, u) = false → (v, u) ∉ h → ∃ m, W.shows m ∧ (u, v) ∈ m ∧ (v, u) ∉ m := by
  let P : Nat → List (Act S) → Prop := fun n g => Lawful N g ∧ Full N n g ∧ ∀ e, e ∈ g → deep e < n ∨ e ∈ h
  let Mid : Nat → List (Act S) → Prop := fun n g' => ∃ m, m <:+ g' ∧ ∀ u v, Right N (two u v) → deep (u, v) = n → sel (u, v) = true → sel (v, u) = false → (v, u) ∉ h → (u, v) ∈ m ∧ (v, u) ∉ m
  have next : ∀ n g, P n g → ∃ g', g <:+ g' ∧ P (n + 1) g' ∧ Mid n g' := fun n g ⟨a, b, c⟩ => by
    have inl : ∀ u v, (u, v) ∈ acts (level N all (n + 1)) ↔ Right N (two u v) ∧ deep (u, v) ≤ n := fun u v => by rw [mem_acts, level_is N all every]; exact and_congr_right fun _ => ⟨Nat.le_of_succ_le_succ, Nat.succ_le_succ⟩
    obtain ⟨g1, p1, q1, r1, s1⟩ := fill' N n ((acts (level N all (n + 1))).filter sel) g a b fun e m => (inl e.1 e.2).1 (List.mem_filter.1 m).1
    have b1 : Full N n g1 := fun p q rp dq => p1.subset (b p q rp dq)
    obtain ⟨g2, p2, q2, r2, s2⟩ := fill' N n (acts (level N all (n + 1))) g1 q1 b1 fun e m => (inl e.1 e.2).1 m
    refine ⟨g2, p1.trans p2, ⟨q2, fun u v ru du => r2 _ ((inl u v).2 ⟨ru, Nat.le_of_lt_succ du⟩), fun e m => ?_⟩, g1, p2, fun u v ru du su sv nh => ⟨r1 _ (List.mem_filter.2 ⟨(inl u v).2 ⟨ru, Nat.le_of_eq du⟩, su⟩), fun m => ?_⟩⟩
    · rcases s2 e m with m | m
      · rcases s1 e m with m | m
        · exact (c e m).imp Nat.lt_succ_of_lt id
        · exact .inl (Nat.lt_succ_of_le ((inl e.1 e.2).1 (List.mem_filter.1 m).1).2)
      · exact .inl (Nat.lt_succ_of_le ((inl e.1 e.2).1 m).2)
    · rcases s1 _ m with m | m
      · rcases c _ m with d | d
        · have : deep (v, u) = deep (u, v) := Nat.max_comm _ _; omega
        · exact nh d
      · have := (List.mem_filter.1 m).2; rw [sv] at this; cases this
  let run : (n : Nat) → { g // P n g } := fun n => Nat.rec ⟨h, w, (fun _ _ _ d => absurd d (Nat.not_lt_zero _)), fun _ m => .inr m⟩ (fun n g => ⟨Classical.choose (next n g.1 g.2), (Classical.choose_spec (next n g.1 g.2)).2.1⟩) n
  have grow : ∀ n, (run n).1 <:+ (run (n + 1)).1 := fun n => (Classical.choose_spec (next n (run n).1 (run n).2)).1
  have mid : ∀ n, Mid n (run (n + 1)).1 := fun n => (Classical.choose_spec (next n (run n).1 (run n).2)).2.2
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => exact ih.trans (grow _)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.suffix_refl _⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have a' := a.trans (grows n j); have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix a' b'
  · rintro g ⟨n, k, e⟩; exact lawful_part N (k := k) (by rw [e]; exact (run n).2.1)
  · intro a r; cases a with
    | st s => exact ⟨[], ⟨0, List.nil_suffix⟩, trivial⟩
    | two p q => exact ⟨_, ⟨deep (p, q) + 1, List.suffix_refl _⟩, (run _).2.2.1 p q r (Nat.lt_succ_self _)⟩
  · intro u v r su sv nh
    obtain ⟨m, s, k⟩ := mid (deep (u, v)); exact ⟨m, ⟨_, s⟩, k u v r rfl su sv nh⟩
/-- who goes first, by what the two mean (`Audit48.lead`) -/
def leads (e : Act Bool) : Bool := Audit48.lead (kind bn e.1) (kind bn e.2)
/-- from some depth on, of each two the one that `lead` names goes first -/
def InTheEnd (W : World (List (Act Bool))) : Prop := ∃ B, ∀ u v, Right bn (two u v) → leads (u, v) = true → B ≤ deep (u, v) → ∃ m, W.shows m ∧ (u, v) ∈ m ∧ (v, u) ∉ m
/-- **Neither forced nor tested.** Whatever has happened, it can go on so that all of it is made and this is so, and so that all of it is made and this is not so. -/
theorem neither_forced_nor_tested {h : List (Act Bool)} (w : Lawful bn h) :
    (∃ W : World (List (Act Bool)), W.shows h ∧ W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ All bn W ∧ InTheEnd W) ∧
    ∃ W : World (List (Act Bool)), W.shows h ∧ W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ All bn W ∧ ¬ InTheEnd W := by
  have ev : ∀ s : Bool, s ∈ [false, true] := fun s => by cases s <;> decide
  have bound : ∃ B, ∀ e, e ∈ h → deep e < B := by
    clear w; induction h with
    | nil => exact ⟨0, fun _ m => nomatch m⟩
    | cons e h ih =>
      obtain ⟨B, k⟩ := ih
      refine ⟨max B (deep e + 1), fun f m => ?_⟩
      rcases List.mem_cons.1 m with c | c
      · rw [c]; exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (Nat.le_max_right _ _)
      · exact Nat.lt_of_lt_of_le (k f c) (Nat.le_max_left _ _)
  obtain ⟨B, top⟩ := bound
  have back : ∀ u v, leads (u, v) = true → leads (v, u) = false := fun u v l => (Audit48.lead_not _ _ l).1
  have out : ∀ u v, B ≤ deep (u, v) → (u, v) ∉ h := fun u v d m => absurd (top _ m) (Nat.not_lt.2 d)
  constructor
  · obtain ⟨W, a, b, c, d, e, f⟩ := led_from bn [false, true] ev leads w
    exact ⟨W, a, b, c, d, e, B, fun u v r l dd => f u v r l (back u v l) (out v u (by show B ≤ max _ _; rw [Nat.max_comm]; exact dd))⟩
  · obtain ⟨W, a, b, one, d, e, f⟩ := led_from bn [false, true] ev (fun e => leads (e.2, e.1)) w
    refine ⟨W, a, b, one, d, e, fun ⟨B', k⟩ => ?_⟩
    have t := Audit48.tower_fine (max B B')
    have dt : depth (tower false true (max B B')) = max B B' := (tower_right bn Audit46.bare.2.2.1 Audit46.bare.2.2.2 _).2.2
    have dd : max B B' ≤ deep (tower false true (max B B'), (st true : Th Bool)) := by show _ ≤ max _ _; rw [dt]; exact Nat.le_max_left _ _
    have l : leads (tower false true (max B B'), st true) = true := t.2
    have r : Right bn (two (tower false true (max B B')) (st true)) := Audit48.fine_right ⟨t.1, trivial, t.2⟩
    obtain ⟨m, sm, i, o⟩ := k _ _ r l (Nat.le_trans (Nat.le_max_right _ _) dd)
    obtain ⟨m', sm', i', o'⟩ := f (st true) _ ⟨r.2.1, r.1, (bn.back _ _).trans r.2.2⟩ l (back _ _ l) (out _ _ (Nat.le_trans (Nat.le_max_left _ _) dd))
    rcases one m m' sm sm' with s | s
    · exact o' (s.subset i)
    · exact o (s.subset i')
/-! ## Promises -/
/-- **Each act is done: that follows from all the others being done.** For something made with e is among them. -/
theorem others_give_it (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {W : World (List (Act S))} (l : Always (Lawful N) W) (e : Act S) (r : Right N (two e.1 e.2)) (others : ∀ a : Act S, a ≠ e → Right N (two a.1 a.2) → Done W a) : Done W e := by
  have ne : (two e.1 e.2, e.2) ≠ e := fun c => by
    have := congrArg (fun a : Act S => depth a.1) c
    have d : depth e.1 < depth (two e.1 e.2) := Nat.lt_succ_of_le (Nat.le_max_left _ _)
    exact absurd this (Nat.ne_of_gt d)
  obtain ⟨h, s, m⟩ := others _ ne ⟨r, r.2.1, new _ _ r.2.2⟩
  exact ⟨h, s, (Audit46.both_there N (l h s) m).1⟩
/-- **All of it is an endless row of things, z 0, z 1, z 2, ...: all of it is made just when each of these is; and if endlessly many of them are, all of it is.** -/
theorem a_ladder (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Closure.Adds N) (tell : Audit46.Tells N) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ z : Nat → Th S, (∀ n, Right N (z n)) ∧ ∀ W : World (List (Act S)), W.shows [] → Always (Lawful N) W → (All N W ↔ ∀ n, ∃ h, W.shows h ∧ There h (z n)) ∧ ((∀ m, ∃ n, m ≤ n ∧ ∃ h, W.shows h ∧ There h (z n)) → All N W) := by
  have pick : ∀ n, ∃ z, Right N z ∧ Audit48.Holds N n z := fun n => by obtain ⟨_, k⟩ := Audit48.full N all every add tell xy n; obtain ⟨z, r, _, _, hh⟩ := k (st x) trivial; exact ⟨z, r, hh⟩
  have up : ∀ W : World (List (Act S)), W.shows [] → Always (Lawful N) W → (∀ m, ∃ n, m ≤ n ∧ ∃ h, W.shows h ∧ There h (Classical.choose (pick n))) → All N W := fun W i l k a r => by
    cases a with
    | st s => exact ⟨[], i, trivial⟩
    | two p q =>
      obtain ⟨n, le, h, s, t⟩ := k (deep (p, q) + 1)
      exact ⟨h, s, it_tells N (l h s) _ t _ ((Classical.choose_spec (pick n)).2 p q r le)⟩
  exact ⟨fun n => Classical.choose (pick n), fun n => (Classical.choose_spec (pick n)).1, fun W i l => ⟨⟨fun a n => a _ (Classical.choose_spec (pick n)).1, fun k => up W i l fun m => ⟨m, Nat.le_refl _, k m⟩⟩, up W i l⟩⟩
/-! ## Both orders as two acts -/
/-- whether [u, v] gets made hangs on what u and v mean, in this order, and is the same for any two others -/
def AlikeBoth (N : Net S K) (W : World (List (Act S))) : Prop := ∃ does : K → K → Bool, (∀ j k j' k', N.other j k = true → N.other j' k' = true → does j k = does j' k') ∧
  ∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → (Done W (u, v) ↔ does (kind N u) (kind N v) = true)
/-- **All of it, both orders, or nothing.** -/
theorem all_or_nothing_both_orders (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) : AlikeBoth N W ↔ All N W ∨ ∀ h, W.shows h → h = [] := by
  constructor
  · rintro ⟨does, same, only⟩
    rcases Classical.em (∃ h, W.shows h ∧ h ≠ []) with ⟨h, w, n⟩ | no
    · refine .inl fun a => ?_
      induction a with
      | st s => exact fun _ => ⟨[], i, trivial⟩
      | two u v iu iv =>
        intro r; obtain ⟨g, sg, tg⟩ := iu r.1; obtain ⟨g', sg', tg'⟩ := iv r.2.1
        have joint : ∃ k, W.shows k ∧ There k u ∧ There k v := (one g g' sg sg').elim (fun s => ⟨g', sg', there_more s tg, tg'⟩) fun s => ⟨g, sg, tg, there_more s tg'⟩
        obtain ⟨k, sk, tu, tv⟩ := joint
        cases h with
        | nil => exact absurd rfl n
        | cons e h =>
          have t := Audit46.both_there N (l _ w) (u := e.1) (v := e.2) (List.mem_cons_self _ _)
          have oe : N.other (kind N e.1) (kind N e.2) = true := (lawful_right N (l _ w) (two e.1 e.2) (List.mem_cons_self _ _)).2.2
          have d := (only _ e.1 e.2 w t.1 t.2 oe).1 ⟨_, w, List.mem_cons_self _ _⟩
          exact (only k u v sk tu tv r.2.2).2 (by rw [same _ _ _ _ r.2.2 oe]; exact d)
    · exact .inr fun h w => Classical.byContradiction fun n => no ⟨h, w, n⟩
  · rintro (a | none)
    · exact ⟨fun _ _ => true, fun _ _ _ _ _ _ => rfl, fun h u v w tu tv o => ⟨fun _ => rfl, fun _ => a (two u v) ⟨lawful_right N (l h w) u tu, lawful_right N (l h w) v tv, o⟩⟩⟩
    · refine ⟨fun _ _ => false, fun _ _ _ _ _ _ => rfl, fun h u v w tu tv o => ⟨fun ⟨g, sg, m⟩ => ?_, fun c => nomatch c⟩⟩
      rw [none g sg] at m; cases m
end AuditOneLine
#print axioms AuditOneLine.the_line_is_real
#print axioms AuditOneLine.neither_forced_nor_tested
#print axioms AuditOneLine.others_give_it
#print axioms AuditOneLine.a_ladder
#print axioms AuditOneLine.all_or_nothing_both_orders
