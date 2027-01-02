/-
Twins.lean -- readings that hold the parts of what they hold, and twins, [u, v] and [v, u]. Lean 4.15.0, core only. No `sorry`. Imports OneLine and Once.
(Header rewritten after `AuditTwins`, which broke what was said of 1, and filled in 2.)
The framework session asked, after Ellis run 82 (both twins held: every ring is as often plus as minus, and there is no bend): under "all of it" and no names, does any reading closed under "a part comes before the whole" hold both twins of a growing share of pairs? No. (Step 322 had one that holds none: a thread.)
A reading: a set P of things that can be made. Closed: with [u, v] it has u and v.
1. `a_reading_is_a_world`   every closed reading is all that is made in some lawful world that goes one way. `a_past_is_a_world`: what a thing has behind it is one. That is so if the world is asked to be lawful and no more. If its acts go by depth or another clock, no past of two acts or more is the whole of it (`AuditTwins.no_past_goes_by_a_clock`).
2. `a_pick`                 let sel say of each two others which goes first. Then there is a closed reading, with the whole start, that holds of each two others in it just one of the twins. So no twins at all, and no two left out.
   `the_whole_can_be_a_pick`  so there is a world in which each two others that are there get compared, and no twins are ever made. Which twin is there is sel, and that is put in (`AuditTwins.the_choice_is_free`).
3. `no_names_pick`          one x and one y: the same can be had with no names (the same when x and y change names), but for the pairs of u with its own mirror, u with x and y changed. `mirror_twins`: for those both twins are forced. For every net: `AuditTwins.no_names_any_net`.
4. `by_meaning_all_twins`   but if whether [u, v] is held hangs on what u and v mean only, and is the same for any two others, then with one thing made all twins are held. And then it is all that can be made (`AuditTwins.by_meaning_it_is_all`).
-/
import OneLine
import Once
namespace Twins
open Audit44 Th Happen OneLine
variable {S K : Type}
/-- with a thing it has the makers -/
def Closed (P : Th S → Prop) : Prop := ∀ u v, P (two u v) → P u ∧ P v
/-- the acts that make something in P -/
noncomputable def only (P : Th S → Prop) (h : List (Act S)) : List (Act S) := h.filter fun a => @decide (P (two a.1 a.2)) (Classical.propDecidable _)
theorem in_only {P : Th S → Prop} {a : Act S} {h : List (Act S)} : a ∈ only P h ↔ a ∈ h ∧ P (two a.1 a.2) := by
  unfold only; rw [List.mem_filter]; exact and_congr_right fun _ => @decide_eq_true_iff _ (Classical.propDecidable _)
theorem there_only {P : Th S → Prop} {h : List (Act S)} {u : Th S} (t : There h u) (p : P u) : There (only P h) u := by
  cases u with
  | st _ => trivial
  | two a b => exact in_only.2 ⟨t, p⟩
theorem only_lawful (N : Net S K) {P : Th S → Prop} (c : Closed P) : ∀ {h : List (Act S)}, Lawful N h → Lawful N (only P h) := fun {h} => by
  induction h with
  | nil => exact fun _ => trivial
  | cons a h ih =>
    obtain ⟨u, v⟩ := a; intro ⟨l, tu, tv, o, n⟩
    rcases Classical.em (P (two u v)) with m | m
    · have : only P ((u, v) :: h) = (u, v) :: only P h := by unfold only; rw [List.filter_cons_of_pos]; simp [m]
      rw [this]; exact ⟨ih l, there_only tu (c u v m).1, there_only tv (c u v m).2, o, fun q => n (in_only.1 q).1⟩
    · have : only P ((u, v) :: h) = only P h := by unfold only; rw [List.filter_cons_of_neg]; simp [m]
      rw [this]; exact ih l
theorem only_part (P : Th S → Prop) {g h : List (Act S)} (s : g <:+ h) : only P g <:+ only P h := by
  obtain ⟨k, q⟩ := s; exact ⟨only P k, by rw [← q]; unfold only; rw [List.filter_append]⟩
/-- **Every closed reading is a world.** -/
theorem a_reading_is_a_world (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {P : Th S → Prop} (c : Closed P) (right : ∀ a, P a → Right N a) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ ∀ u v, Done W (u, v) ↔ P (two u v) := by
  obtain ⟨V, _, v0, one, l, _, a⟩ := can_go_on_to_all N all every (h := []) trivial
  refine ⟨⟨fun g => ∃ h, V.shows h ∧ g <:+ only P h, fun s ⟨h, v, q⟩ => ⟨h, v, List.IsSuffix.trans s q⟩⟩, ⟨[], v0, List.nil_suffix⟩, ?_, ?_, fun u v => ⟨?_, fun p => ?_⟩⟩
  · rintro g k ⟨h, v, q⟩ ⟨h', v', q'⟩
    rcases one h h' v v' with s | s
    · exact List.suffix_or_suffix_of_suffix (q.trans (only_part P s)) q'
    · exact List.suffix_or_suffix_of_suffix q (q'.trans (only_part P s))
  · rintro g ⟨h, v, k, q⟩; exact lawful_part N (k := k) (by rw [q]; exact only_lawful N c (l h v))
  · rintro ⟨g, ⟨h, _, q⟩, m⟩; exact (in_only.1 (q.subset m)).2
  · obtain ⟨h, s, t⟩ := a _ (right _ p); exact ⟨_, ⟨h, s, List.suffix_refl _⟩, in_only.2 ⟨t, p⟩⟩
/-- what z has behind it: the start, and all that went into it, itself too -/
def Past (z : Th S) : Th S → Prop | st _ => True | two u v => (u, v) ∈ into z
theorem into_trans : ∀ (z : Th S) {u v : Th S}, (u, v) ∈ into z → (∀ e, e ∈ into u → e ∈ into z) ∧ ∀ e, e ∈ into v → e ∈ into z := fun z => by
  induction z with
  | st s => exact fun m => nomatch m
  | two a b ia ib =>
    intro u v m
    have la : ∀ e, e ∈ into a → e ∈ into (two a b) := fun e q => List.mem_cons_of_mem _ (List.mem_append_left _ q)
    have lb : ∀ e, e ∈ into b → e ∈ into (two a b) := fun e q => List.mem_cons_of_mem _ (List.mem_append_right _ q)
    rcases List.mem_cons.1 m with q | q
    · injection q with q1 q2; rw [q1, q2]; exact ⟨la, lb⟩
    · rcases List.mem_append.1 q with q | q
      · exact ⟨fun e r => la e ((ia q).1 e r), fun e r => la e ((ia q).2 e r)⟩
      · exact ⟨fun e r => lb e ((ib q).1 e r), fun e r => lb e ((ib q).2 e r)⟩
theorem into_right (N : Net S K) : ∀ (z : Th S), Right N z → ∀ u v, (u, v) ∈ into z → Right N (two u v) := fun z => by
  induction z with
  | st s => exact fun _ _ _ m => nomatch m
  | two a b ia ib =>
    intro r u v m
    rcases List.mem_cons.1 m with q | q
    · injection q with q1 q2; rw [q1, q2]; exact r
    · rcases List.mem_append.1 q with q | q
      · exact ia r.1 u v q
      · exact ib r.2.1 u v q
/-- **What a thing has behind it is a world by itself.** -/
theorem a_past_is_a_world (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {z : Th S} (r : Right N z) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ ∀ u v, Done W (u, v) ↔ (u, v) ∈ into z := by
  have part : ∀ w : Th S, (∀ e, e ∈ into w → e ∈ into z) → Past z w := fun w h => by
    cases w with
    | st s => trivial
    | two p q => exact h (p, q) (List.mem_cons_self _ _)
  exact a_reading_is_a_world N all every (P := Past z) (fun u v m => ⟨part u (into_trans z m).1, part v (into_trans z m).2⟩) fun a p => by
    cases a with
    | st s => trivial
    | two u v => exact into_right N z r u v p
/-! ## One of each two -/
/-- what can be made if, of two, only the order that sel names is done -/
def Pick (N : Net S K) (sel : Th S → Th S → Prop) : Th S → Prop | st _ => True | two u v => Pick N sel u ∧ Pick N sel v ∧ N.other (kind N u) (kind N v) = true ∧ sel u v
theorem pick_right (N : Net S K) (sel : Th S → Th S → Prop) : ∀ a, Pick N sel a → Right N a := fun a => by
  induction a with
  | st s => exact fun _ => trivial
  | two u v iu iv => exact fun p => ⟨iu p.1, iv p.2.1, p.2.2.1⟩
/-- **One of each two, and nothing left out.** -/
theorem a_pick (N : Net S K) (sel : Th S → Th S → Prop) (just_one : ∀ u v, N.other (kind N u) (kind N v) = true → (sel u v ↔ ¬ sel v u)) :
    Closed (Pick N sel) ∧ (∀ s, Pick N sel (st s)) ∧ ∀ u v, Pick N sel u → Pick N sel v → N.other (kind N u) (kind N v) = true → (Pick N sel (two u v) ↔ ¬ Pick N sel (two v u)) := by
  refine ⟨fun u v p => ⟨p.1, p.2.1⟩, fun _ => trivial, fun u v pu pv o => ?_⟩
  have o' : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact o
  exact ⟨fun p q => (just_one u v o).1 p.2.2.2 q.2.2.2, fun n => ⟨pu, pv, o, (just_one u v o).2 fun q => n ⟨pv, pu, o', q⟩⟩⟩
/-- some choice for every net: there is one -/
theorem a_choice (S : Type) : ∃ sel : Th S → Th S → Prop, ∀ u v, u ≠ v → (sel u v ↔ ¬ sel v u) := by
  -- the set of the two orders is the same for (u, v) and (v, u); choose one of them
  let pair : Th S → Th S → Act S → Prop := fun u v e => e = (u, v) ∨ e = (v, u)
  have same : ∀ u v, pair u v = pair v u := fun u v => funext fun e => propext Or.comm
  have some : ∀ u v, ∃ e, pair u v e := fun u v => ⟨(u, v), .inl rfl⟩
  let c : Th S → Th S → Act S := fun u v => Classical.epsilon (h := ⟨(u, v)⟩) (pair u v)
  have is : ∀ u v, pair u v (c u v) := fun u v => Classical.epsilon_spec (some u v)
  have cs : ∀ u v, c u v = c v u := fun u v => by show Classical.epsilon (h := _) (pair u v) = Classical.epsilon (h := _) (pair v u); rw [same u v]
  refine ⟨fun u v => c u v = (u, v), fun u v ne => ⟨fun a b => ?_, fun n => ?_⟩⟩
  · have a' : c u v = (u, v) := a; have b' : c v u = (v, u) := b; rw [cs v u, a'] at b'; exact ne (congrArg Prod.fst b')
  · rcases is u v with e | e
    · exact e
    · exact absurd ((cs v u).trans e) n
/-- **The whole can be a pick:** each two others that are there get compared, and no twins are ever made. -/
theorem the_whole_can_be_a_pick (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Forced.EachTwo N W ∧ ∀ u v, ¬ (Done W (u, v) ∧ Done W (v, u)) := by
  obtain ⟨sel, one⟩ := a_choice S
  have ne : ∀ u v, N.other (kind N u) (kind N v) = true → u ≠ v := fun u v o q => by rw [q, N.self] at o; cases o
  have p := a_pick N sel fun u v o => one u v (ne u v o)
  obtain ⟨W, i, w, l, d⟩ := a_reading_is_a_world N all every p.1 (pick_right N sel)
  have in_it : ∀ h a, W.shows h → There h a → Pick N sel a := fun h a s t => by
    cases a with
    | st s => trivial
    | two u v => exact (d u v).1 ⟨h, s, t⟩
  refine ⟨W, i, w, l, fun h u v s tu tv o => ?_, fun u v b => ?_⟩
  · rcases Classical.em (Pick N sel (two u v)) with q | q
    · obtain ⟨g, sg, m⟩ := (d u v).2 q; exact ⟨g, sg, .inl m⟩
    · have q' : Pick N sel (two v u) := Classical.byContradiction fun n => q ((p.2.2 u v (in_it h u s tu) (in_it h v s tv) o).2 n)
      obtain ⟨g, sg, m⟩ := (d v u).2 q'; exact ⟨g, sg, .inr m⟩
  · have a := (d u v).1 b.1; exact (p.2.2 u v a.1 a.2.1 a.2.2.1).1 a ((d v u).1 b.2)
/-! ## With no names -/
open Once (swap swap_swap other_swap)
abbrev bn := Audit46.bareNet
/-- **Forced with no names:** of a thing and its own mirror both twins are held, or none. -/
theorem mirror_twins {P : Th Bool → Prop} (even : ∀ a, P a → P (swap a)) (u : Th Bool) (p : P (two u (swap u))) : P (two (swap u) u) := by
  have := even _ p; rw [show swap (two u (swap u)) = two (swap u) (swap (swap u)) from rfl, swap_swap] at this; exact this
/-- **And no more is forced.** A closed reading, the same when x and y change names, with the whole start; of each two others in it it holds one of the twins at least, and both only for a thing and its own mirror. -/
theorem no_names_pick : ∃ P : Th Bool → Prop, Closed P ∧ (∀ a, P a → Right bn a) ∧ (∀ s, P (st s)) ∧ (∀ a, P a → P (swap a)) ∧
    ∀ u v, P u → P v → bn.other (kind bn u) (kind bn v) = true → (P (two u v) ∨ P (two v u)) ∧ (P (two u v) ∧ P (two v u) → v = swap u) := by
  let four : Th Bool → Th Bool → Act Bool → Prop := fun u v e => (e = (u, v) ∨ e = (swap u, swap v)) ∨ (e = (v, u) ∨ e = (swap v, swap u))
  have turned : ∀ u v, four u v = four v u := fun u v => funext fun e => propext Or.comm
  have mirrored : ∀ u v, four (swap u) (swap v) = four u v := fun u v => funext fun e => propext (by show ((_ ∨ e = (swap (swap u), swap (swap v))) ∨ (_ ∨ e = (swap (swap v), swap (swap u)))) ↔ _; rw [swap_swap, swap_swap]; exact or_congr Or.comm Or.comm)
  let c : Th Bool → Th Bool → Act Bool := fun u v => Classical.epsilon (h := ⟨(st true, st true)⟩) (four u v)
  have is : ∀ u v, four u v (c u v) := fun u v => Classical.epsilon_spec (p := four u v) ⟨(u, v), .inl (.inl rfl)⟩
  have ct : ∀ u v, c u v = c v u := fun u v => by show Classical.epsilon (h := _) (four u v) = Classical.epsilon (h := _) (four v u); rw [turned u v]
  have cm : ∀ u v, c (swap u) (swap v) = c u v := fun u v => by show Classical.epsilon (h := _) (four (swap u) (swap v)) = Classical.epsilon (h := _) (four u v); rw [mirrored u v]
  let sel : Th Bool → Th Bool → Prop := fun u v => c u v = (u, v) ∨ c u v = (swap u, swap v)
  have even : ∀ a, Pick bn sel a → Pick bn sel (swap a) := fun a => by
    induction a with
    | st s => exact fun _ => trivial
    | two u v iu iv =>
      intro p
      refine ⟨iu p.1, iv p.2.1, by rw [other_swap]; exact p.2.2.1, ?_⟩
      show c (swap u) (swap v) = _ ∨ c (swap u) (swap v) = (swap (swap u), swap (swap v)); rw [cm, swap_swap, swap_swap]; exact p.2.2.2.symm
  refine ⟨Pick bn sel, fun u v p => ⟨p.1, p.2.1⟩, pick_right bn sel, fun _ => trivial, even, fun u v pu pv o => ⟨?_, fun ⟨a, b⟩ => ?_⟩⟩
  · have o' : bn.other (kind bn v) (kind bn u) = true := by rw [bn.back]; exact o
    rcases is u v with e | e
    · exact .inl ⟨pu, pv, o, e⟩
    · exact .inr ⟨pv, pu, o', by show c v u = _ ∨ c v u = _; rw [ct v u]; exact e⟩
  · have ne : u ≠ v := fun q => by rw [q, bn.self] at o; cases o
    have s1 : c u v = (u, v) ∨ c u v = (swap u, swap v) := a.2.2.2
    have s2 : c u v = (v, u) ∨ c u v = (swap v, swap u) := by have : c v u = _ ∨ c v u = _ := b.2.2.2; rw [ct v u] at this; exact this
    have inj : ∀ {p q : Th Bool}, swap p = swap q → p = q := fun {p q} e => by rw [← swap_swap p, e, swap_swap]
    rcases s1 with s1 | s1
    · rcases s2 with s2 | s2
      · exact absurd (congrArg Prod.fst (s1.symm.trans s2)) ne
      · exact congrArg Prod.snd (s1.symm.trans s2)
    · rcases s2 with s2 | s2
      · exact (congrArg Prod.fst (s1.symm.trans s2)).symm
      · exact absurd (inj (congrArg Prod.fst (s1.symm.trans s2))) ne
/-! ## By what they mean only -/
/-- **By what they mean only, and the same for any two others: all twins.** -/
theorem by_meaning_all_twins (N : Net S K) {P : Th S → Prop} (c : Closed P) (right : ∀ a, P a → Right N a) (does : K → K → Prop) (same : ∀ j k j' k', N.other j k = true → N.other j' k' = true → does j k → does j' k')
    (by_it : ∀ u v, P u → P v → N.other (kind N u) (kind N v) = true → (P (two u v) ↔ does (kind N u) (kind N v))) {p q : Th S} (made : P (two p q)) : ∀ u v, P u → P v → N.other (kind N u) (kind N v) = true → P (two u v) ∧ P (two v u) := fun u v pu pv o => by
  have m := (by_it p q (c p q made).1 (c p q made).2 (right _ made).2.2).1 made
  have o' : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact o
  exact ⟨(by_it u v pu pv o).2 (same _ _ _ _ (right _ made).2.2 o m), (by_it v u pv pu o').2 (same _ _ _ _ (right _ made).2.2 o' m)⟩
end Twins
#print axioms Twins.a_reading_is_a_world
#print axioms Twins.a_past_is_a_world
#print axioms Twins.a_pick
#print axioms Twins.the_whole_can_be_a_pick
#print axioms Twins.mirror_twins
#print axioms Twins.no_names_pick
#print axioms Twins.by_meaning_all_twins
