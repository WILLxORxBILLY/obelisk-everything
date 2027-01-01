/-
SureOnce.lean -- each two compared once, in step: what can a thing be sure of? Lean 4.15.0, core only. No `sorry`. Imports Sure and AuditTwins.
`OnceInStep` (round 48): no two are compared a second time the other way round, and nothing goes deeper while two that are there and less deep have not met.
1. `once_by_choice`     for every choice of who goes first there is a world that keeps it, one way, in which each two others that are there get compared, and just the things of that choice are made.
2. `once_class`         from when z is there, all that is ever made less deep is there. So z is sure that all two less deep have met.
3. `once_sure`          but in which order they met, z is sure of for its own past only.
4. `same_numbers`       how many things there are of each meaning and depth does not hang on the choice: turning each making the way the other choice has it is one to one, and keeps meaning and depth.
5. `a_ring`             one x and one y: a thing three deep whose past has a ring, x with y, y with [x, y], [x, y] with x, and no twins; and another with one link the other way.
(Added after `AuditSure`: "once" is not needed for a thing to be sure of an even share and to have a ring with a sign in its own past. In step with both orders will do, `AuditSure.one_thing_two_readings`. And not every thing has such a ring, `AuditSure.not_every_thing_has_a_ring`.)
-/
import Sure
import AuditTwins
namespace SureOnce
open Audit44 Th Happen OneLine Clock Sure Twins AuditTwins Audit48
variable {S K : Type}
/-- of two others just one goes first -/
def Good (N : Net S K) (sel : Th S → Th S → Prop) : Prop := ∀ u v, N.other (kind N u) (kind N v) = true → (sel u v ↔ ¬ sel v u)
theorem good_choice (N : Net S K) : ∃ sel, Good N sel := by
  obtain ⟨sel, one⟩ := a_choice S
  exact ⟨sel, fun u v o => one u v fun q => by rw [q, N.self] at o; cases o⟩
/-- the laws: one way, lawful, each two once and in step -/
def Once1 (N : Net S K) (W : World (List (Act S))) : Prop := W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (OnceInStep N) W ∧ Forced.EachTwo N W
theorem only_cons (P : Th S → Prop) (a : Act S) (h : List (Act S)) : only P (a :: h) = a :: only P h ∨ (only P (a :: h) = only P h ∧ ¬ P (two a.1 a.2)) := by
  rcases Classical.em (P (two a.1 a.2)) with m | m
  · left; unfold only; rw [List.filter_cons_of_pos]; simp [m]
  · right; exact ⟨by unfold only; rw [List.filter_cons_of_neg]; simp [m], m⟩
/-- an in step record of all of it, kept to one choice, is once and in step -/
theorem only_once (N : Net S K) {sel : Th S → Th S → Prop} (good : Good N sel) : ∀ {h : List (Act S)}, Lawful N h → InStep N h → OnceInStep N (only (Pick N sel) h) := fun {h} => by
  have cl := (a_pick N sel good).1
  induction h with
  | nil => exact fun _ _ => trivial
  | cons a h ih =>
    intro l i
    rcases only_cons (Pick N sel) a h with e | ⟨e, _⟩
    · rw [e]
      have pa : Pick N sel (two a.1 a.2) := (in_only.1 (by rw [e]; exact List.mem_cons_self _ _ : a ∈ only (Pick N sel) (a :: h))).2
      refine ⟨ih l.1 i.1, fun m => (good a.1 a.2 pa.2.2.1).1 pa.2.2.2 (in_only.1 m).2.2.2.2, fun p q tp tq o lt => ?_⟩
      have get : ∀ w, There (only (Pick N sel) h) w → Pick N sel w := fun w t => by
        cases w with
        | st s => trivial
        | two r s => exact (in_only.1 t).2
      have pp := get p tp; have pq := get q tq
      have o' : N.other (kind N q) (kind N p) = true := by rw [N.back]; exact o
      rcases Classical.em (sel p q) with s | s
      · exact .inl (in_only.2 ⟨i.2 p q ⟨pick_right N sel p pp, pick_right N sel q pq, o⟩ lt, pp, pq, o, s⟩)
      · exact .inr (in_only.2 ⟨i.2 q p ⟨pick_right N sel q pq, pick_right N sel p pp, o'⟩ (by show max (depth q) (depth p) < _; rw [Nat.max_comm]; exact lt), pq, pp, o', (good q p o').2 s⟩)
    · rw [e]; exact ih l.1 i.1
/-- **For every choice there is such a world.** -/
theorem once_by_choice (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {sel : Th S → Th S → Prop} (good : Good N sel) : ∃ W : World (List (Act S)), Once1 N W ∧ ∀ u v, Done W (u, v) ↔ Pick N sel (two u v) := by
  obtain ⟨V, _, v0, one, l, st', a⟩ := can_go_on_to_all N all every (h := []) trivial
  have i := st' trivial
  have p := a_pick N sel good
  let P := Pick N sel
  let W : World (List (Act S)) := ⟨fun g => ∃ h, V.shows h ∧ g <:+ only P h, fun s ⟨h, v, q⟩ => ⟨h, v, List.IsSuffix.trans s q⟩⟩
  have done : ∀ u v, Done W (u, v) ↔ P (two u v) := fun u v => ⟨fun ⟨g, ⟨h, _, q⟩, m⟩ => (in_only.1 (q.subset m)).2, fun p => by
    obtain ⟨h, s, t⟩ := a _ (pick_right N sel _ p); exact ⟨_, ⟨h, s, List.suffix_refl _⟩, in_only.2 ⟨t, p⟩⟩⟩
  have in_it : ∀ h w, W.shows h → There h w → P w := fun h w s t => by
    cases w with
    | st s => trivial
    | two u v => exact (done u v).1 ⟨h, s, t⟩
  refine ⟨W, ⟨⟨[], v0, List.nil_suffix⟩, ?_, ?_, ?_, fun h u v s tu tv o => ?_⟩, done⟩
  · rintro g k ⟨h, v, q⟩ ⟨h', v', q'⟩
    rcases one h h' v v' with s | s
    · exact List.suffix_or_suffix_of_suffix (q.trans (only_part P s)) q'
    · exact List.suffix_or_suffix_of_suffix q (q'.trans (only_part P s))
  · rintro g ⟨h, v, k, q⟩; exact lawful_part N (k := k) (by rw [q]; exact only_lawful N p.1 (l h v))
  · rintro g ⟨h, v, k, q⟩; exact once_suffix N (k := k) (by rw [q]; exact only_once N good (l h v) (i h v))
  · rcases Classical.em (P (two u v)) with q | q
    · obtain ⟨g, sg, m⟩ := (done u v).2 q; exact ⟨g, sg, .inl m⟩
    · obtain ⟨g, sg, m⟩ := (done v u).2 (Classical.byContradiction fun n => q ((p.2.2 u v (in_it h u s tu) (in_it h v s tv) o).2 n)); exact ⟨g, sg, .inr m⟩
/-- nothing less deep comes later -/
theorem no_later (N : Net S K) : ∀ n, ∀ (h : List (Act S)) (a : Act S), h.length ≤ n → Lawful N (a :: h) → OnceInStep N (a :: h) → ∀ e, e ∈ h → deep e ≤ deep a
  | 0, [], _, _, _, _, _, m => nomatch m
  | 0, _ :: _, _, le, _, _, _, _ => absurd le (Nat.not_succ_le_zero _)
  | n + 1, h, a, le, l, o, e, m => by
    refine Nat.le_of_not_lt fun lt => ?_
    obtain ⟨k, g, q⟩ := List.append_of_mem m
    have og : OnceInStep N (e :: g) := once_suffix N (k := k) (by rw [← q]; exact o.1)
    -- a maker of a is less deep than e; so it was there before e
    have early : ∀ w, There h w → depth w ≤ deep a → There g w := fun w t d => by
      cases w with
      | st s => trivial
      | two r s =>
        have dr : deep (r, s) < deep e := Nat.lt_of_lt_of_le (Nat.lt_of_succ_le d) (Nat.le_of_lt lt)
        have mem : (r, s) ∈ k ++ e :: g := by rw [← q]; exact t
        rcases List.mem_append.1 mem with c | c
        · obtain ⟨k1, k2, q'⟩ := List.append_of_mem c
          have hh : h = k1 ++ ((r, s) :: (k2 ++ e :: g)) := by rw [q, q', List.append_assoc]; rfl
          have l' : Lawful N ((r, s) :: (k2 ++ e :: g)) := lawful_part N (k := k1) (by rw [← hh]; exact l.1)
          have o' : OnceInStep N ((r, s) :: (k2 ++ e :: g)) := once_suffix N (k := k1) (by rw [← hh]; exact o.1)
          have short : (k2 ++ e :: g).length ≤ n := by
            have : h.length = k1.length + ((k2 ++ e :: g).length + 1) := by rw [hh, List.length_append]; rfl
            omega
          exact absurd dr (Nat.not_lt.2 (no_later N n _ _ short l' o' e (List.mem_append_right _ (List.mem_cons_self _ _))))
        · rcases List.mem_cons.1 c with c | c
          · rw [c] at dr; exact absurd dr (Nat.lt_irrefl _)
          · exact c
    have sub : ∀ x, x ∈ g → x ∈ h := fun x mx => by rw [q]; exact List.mem_append_right _ (List.mem_cons_of_mem _ mx)
    rcases og.2.2 a.1 a.2 (early _ l.2.1 (Nat.le_max_left _ _)) (early _ l.2.2.1 (Nat.le_max_right _ _)) l.2.2.2.1 lt with c | c
    · exact l.2.2.2.2 (sub _ c)
    · exact o.2.1 (sub _ c)
/-- **All that is ever made less deep is there.** -/
theorem once_class (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) {h : List (Act S)} (s : W.shows h) {z : Act S} (m : z ∈ h) {e : Act S} (d : Done W e) (lt : deep e < deep z) : e ∈ h := by
  obtain ⟨g, sg, me⟩ := d
  rcases L.2.1 g h sg s with q | q
  · exact q.subset me
  · obtain ⟨k, hk⟩ := q
    rcases List.mem_append.1 (show e ∈ k ++ h by rw [hk]; exact me) with c | c
    · obtain ⟨k1, k2, q'⟩ := List.append_of_mem c
      have gg : g = k1 ++ (e :: (k2 ++ h)) := by rw [← hk, q', List.append_assoc]; rfl
      have := no_later N _ (k2 ++ h) e (Nat.le_refl _) (lawful_part N (k := k1) (by rw [← gg]; exact L.2.2.1 g sg)) (once_suffix N (k := k1) (by rw [← gg]; exact L.2.2.2.1 g sg)) z (List.mem_append_right _ m)
      exact absurd lt (Nat.not_lt.2 this)
    · exact c
/-- so z is sure that any two that are there and less deep have met -/
theorem once_met (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) {h : List (Act S)} (s : W.shows h) {z : Act S} (m : z ∈ h) {p q : Th S} (tp : There h p) (tq : There h q) (o : N.other (kind N p) (kind N q) = true) (lt : deep (p, q) < deep z) : (p, q) ∈ h ∨ (q, p) ∈ h := by
  obtain ⟨g, sg, c⟩ := L.2.2.2.2 h p q s tp tq o
  exact c.elim (fun c => .inl (once_class N L s m ⟨g, sg, c⟩ lt)) fun c => .inr (once_class N L s m ⟨g, sg, c⟩ (by show max (depth q) (depth p) < _; rw [Nat.max_comm]; exact lt))
/-- a thing without twins behind it belongs to some choice -/
theorem twin_free_is_a_pick (N : Net S K) {z : Th S} (r : Right N z) (free : ∀ p q, (p, q) ∈ into z → (q, p) ∉ into z) : ∃ sel, Good N sel ∧ Pick N sel z := by
  obtain ⟨s0, g0⟩ := good_choice N
  let sel : Th S → Th S → Prop := fun p q => (p, q) ∈ into z ∨ ((q, p) ∉ into z ∧ s0 p q)
  refine ⟨sel, fun p q o => ?_, ?_⟩
  · have g := g0 p q o
    show (_ ∨ (_ ∧ _)) ↔ ¬ (_ ∨ (_ ∧ _))
    rcases Classical.em ((p, q) ∈ into z) with a | a
    · have b := free p q a; exact ⟨fun _ c => c.elim b fun c => c.1 a, fun _ => .inl a⟩
    · rcases Classical.em ((q, p) ∈ into z) with b | b
      · exact ⟨fun c _ => c.elim a fun c => c.1 b, fun c => absurd (.inl b) c⟩
      · exact ⟨fun c d => c.elim a fun c => d.elim b fun d => g.1 c.2 d.2, fun c => .inr ⟨b, g.2 fun d => c (.inr ⟨a, d⟩)⟩⟩
  · have go : ∀ w, Right N w → (∀ e, e ∈ into w → e ∈ into z) → Pick N sel w := fun w => by
      induction w with
      | st s => exact fun _ _ => trivial
      | two u v iu iv => exact fun rw' sub => ⟨iu rw'.1 fun e m => sub e (List.mem_cons_of_mem _ (List.mem_append_left _ m)), iv rw'.2.1 fun e m => sub e (List.mem_cons_of_mem _ (List.mem_append_right _ m)), rw'.2.2, .inl (sub _ (List.mem_cons_self _ _))⟩
    exact go z r fun _ m => m
theorem pick_parts (N : Net S K) (sel : Th S → Th S → Prop) : ∀ z, Pick N sel z → ∀ e, e ∈ into z → Pick N sel (two e.1 e.2) := fun z => by
  induction z with
  | st s => exact fun _ _ m => nomatch m
  | two u v iu iv => exact fun p e m => (List.mem_cons.1 m).elim (fun c => by rw [c]; exact p) fun m => (List.mem_append.1 m).elim (iu p.1 e) (iv p.2.1 e)
/-- **In which order they met, it is sure of for its own past only.** -/
theorem once_sure (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {u v : Th S} (r : Right N (two u v)) (free : ∀ p q, (p, q) ∈ into (two u v) → (q, p) ∉ into (two u v)) (e : Act S) : Sure (Once1 N) (two u v) e ↔ e ∈ into (two u v) := by
  refine ⟨fun f => Classical.byContradiction fun no => ?_, fun m W h L s t => it_tells N (L.2.2.1 h s) _ t e m⟩
  obtain ⟨sel, good, pz⟩ := twin_free_is_a_pick N r free
  have has : ∀ {sel}, Good N sel → Pick N sel (two u v) → Pick N sel (two e.1 e.2) := fun {sel} good pz => by
    obtain ⟨W, L, d⟩ := once_by_choice N all every good
    obtain ⟨h, s, m⟩ := (d u v).2 pz
    exact (d e.1 e.2).1 ⟨h, s, f W h L s m⟩
  have pe := has good pz
  have no' : (e.2, e.1) ∉ into (two u v) := fun m => (good e.1 e.2 pe.2.2.1).1 pe.2.2.2 (pick_parts N sel _ pz _ m).2.2.2
  have pe' := has (but_just_one N good e.1 e.2) ((but_elsewhere N sel e.1 e.2 (two u v) no no').2 pz)
  exact pe'.2.2.2.elim (fun c => c.2 pe.2.2.2) fun c => c.1 (.inl ⟨rfl, rfl⟩)
/-! ## The numbers do not hang on the choice -/
open Classical in
/-- each making turned the way sel has it -/
noncomputable def re (sel : Th S → Th S → Prop) : Th S → Th S | st s => st s | two u v => if sel (re sel u) (re sel v) then two (re sel u) (re sel v) else two (re sel v) (re sel u)
theorem re_two (sel : Th S → Th S → Prop) (u v : Th S) : (sel (re sel u) (re sel v) ∧ re sel (two u v) = two (re sel u) (re sel v)) ∨ (¬ sel (re sel u) (re sel v) ∧ re sel (two u v) = two (re sel v) (re sel u)) := by
  rcases Classical.em (sel (re sel u) (re sel v)) with c | c
  · exact .inl ⟨c, if_pos c⟩
  · exact .inr ⟨c, if_neg c⟩
theorem re_keeps (N : Net S K) (sel : Th S → Th S → Prop) : ∀ a, kind N (re sel a) = kind N a ∧ depth (re sel a) = depth a := fun a => by
  induction a with
  | st s => exact ⟨rfl, rfl⟩
  | two u v iu iv =>
    rcases re_two sel u v with ⟨_, e⟩ | ⟨_, e⟩ <;> rw [e]
    · exact ⟨by show N.plus _ _ = N.plus _ _; rw [iu.1, iv.1], by show max _ _ + 1 = max _ _ + 1; rw [iu.2, iv.2]⟩
    · exact ⟨by show N.plus _ _ = N.plus _ _; rw [iu.1, iv.1, N.swap], by show max _ _ + 1 = max _ _ + 1; rw [iu.2, iv.2, Nat.max_comm]⟩
theorem re_pick (N : Net S K) {sel : Th S → Th S → Prop} (good : Good N sel) : ∀ a, Right N a → Pick N sel (re sel a) := fun a => by
  induction a with
  | st s => exact fun _ => trivial
  | two u v iu iv =>
    intro r
    have o : N.other (kind N (re sel u)) (kind N (re sel v)) = true := by rw [(re_keeps N sel u).1, (re_keeps N sel v).1]; exact r.2.2
    have o' : N.other (kind N (re sel v)) (kind N (re sel u)) = true := by rw [N.back]; exact o
    rcases re_two sel u v with ⟨c, e⟩ | ⟨c, e⟩ <;> rw [e]
    · exact ⟨iu r.1, iv r.2.1, o, c⟩
    · exact ⟨iv r.2.1, iu r.1, o', (good _ _ o').2 c⟩
/-- **As many of each meaning and depth, whoever goes first.** There and back is where one was. -/
theorem same_numbers (N : Net S K) {s1 s2 : Th S → Th S → Prop} (g1 : Good N s1) (g2 : Good N s2) : ∀ a, Pick N s1 a → Pick N s2 (re s2 a) ∧ re s1 (re s2 a) = a ∧ kind N (re s2 a) = kind N a ∧ depth (re s2 a) = depth a := fun a p =>
  ⟨re_pick N g2 a (pick_right N s1 a p), by
    induction a with
    | st s => rfl
    | two u v iu iv =>
      have hu := iu p.1; have hv := iv p.2.1
      rcases re_two s2 u v with ⟨_, e⟩ | ⟨_, e⟩ <;> rw [e]
      · rcases re_two s1 (re s2 u) (re s2 v) with ⟨_, d⟩ | ⟨c, _⟩
        · rw [d, hu, hv]
        · rw [hu, hv] at c; exact absurd p.2.2.2 c
      · rcases re_two s1 (re s2 v) (re s2 u) with ⟨c, _⟩ | ⟨_, d⟩
        · rw [hu, hv] at c; exact absurd c ((g1 u v p.2.2.1).1 p.2.2.2)
        · rw [d, hu, hv], re_keeps N s2 a⟩
/-! ## A ring behind one thing -/
abbrev c0 : Th Bool := two X Y
/-- y with [x, y], and [x, y] with x -/
def zig : Th Bool := two (two Y c0) (two c0 X)
/-- the same with the last link the other way -/
def zag : Th Bool := two (two Y c0) (two X c0)
theorem a_ring : Right Clock.bn zig ∧ Right Clock.bn zag ∧ (∀ e, e ∈ [(X, Y), (Y, c0), (c0, X)] → e ∈ into zig) ∧ (∀ e, e ∈ [(X, Y), (Y, c0), (X, c0)] → e ∈ into zag) ∧
    (∀ e, e ∈ into zig → (e.2, e.1) ∉ into zig) ∧ ∀ e, e ∈ into zag → (e.2, e.1) ∉ into zag := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide⟩ <;> simp only [zig, zag, Right] <;> decide
end SureOnce
#print axioms SureOnce.once_by_choice
#print axioms SureOnce.no_later
#print axioms SureOnce.once_class
#print axioms SureOnce.once_met
#print axioms SureOnce.twin_free_is_a_pick
#print axioms SureOnce.once_sure
#print axioms SureOnce.same_numbers
#print axioms SureOnce.a_ring
