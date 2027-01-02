/-
OneLine.lean -- "one line that can not be tested, everything else forced or tested": is that so? Lean 4.15.0, core only. No `sorry`. Imports Part.
(Header rewritten after `AuditOneLine`, which broke two of the first readings: 3 and 4.)
Known (round 46, `Happen`): "all of it" can not be tested (`neither_is_testable`), and adds nothing that can be (`all_adds_no_test`). `Tested H`: the most of H that can be tested.
1. `any_theory`           every rule is a part that can be tested, and one line that no record can break. So every theory that can not be tested as a whole has that form (then the line can not be tested either: `AuditOneLine.the_line_is_real`). The form says nothing. Which part is which does. (Alpern and Schneider 1985, for runs.)
2. `no_test_from_it`      a demand on records of acts that can be tested, and follows from "all of it", follows without it. `seen_to_come`: that a thing comes can be found right.
   `with_a_rule`          add "in step", and "it goes on" gives all of it; what can then be tested is just "in step". That is one demand more, and not the same said otherwise.
3. `not_forced_not_out`   "x acts first on y" is not forced. But it can be tested. So it does not break "forced or tested". What breaks it is a question about the end: `AuditOneLine.neither_forced_nor_tested`.
4. `each_by_itself`       take any act e that can be. In some world each act that is ever ready gets done, but for e: e is ready, and waits for ever. So as "whatever gets ready gets done" it is one promise for each act, and none follows from the others. As "each thing gets made" it is not so: there the later ones hold the earlier (`AuditOneLine.others_give_it`).
-/
import Part
namespace OneLine
open Audit44 Th Happen Forced
section any
variable {R : Type} [Rec R]
/-- no record can break it: whatever is there, it is so in some world that has it -/
def NoRecordBreaks (H : World R → Prop) : Prop := ∀ h : R, ∃ V : World R, V.shows h ∧ H V
/-- **Every rule is a part that can be tested, and one line that no record can break.** -/
theorem any_theory (H : World R → Prop) : ∃ T L : World R → Prop, (∀ W, H W ↔ T W ∧ L W) ∧ Testable T ∧ NoRecordBreaks L := by
  refine ⟨Tested H, fun W => H W ∨ ¬ Tested H W, fun W => ⟨fun k => ⟨fun h s => ⟨W, s, k⟩, .inl k⟩, fun ⟨t, l⟩ => l.elim id fun n => absurd t n⟩, tested_is_testable H, fun h => ?_⟩
  rcases Classical.em (∃ V : World R, V.shows h ∧ H V) with ⟨V, s, k⟩ | n
  · exact ⟨V, s, .inl k⟩
  · exact ⟨stop h, Rec.refl h, .inr fun t => n (t h (Rec.refl h))⟩
end any
variable {S K : Type}
/-- **What can be tested and follows from "all of it", follows without it.** -/
theorem no_test_from_it (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {T : World (List (Act S)) → Prop} (t : Testable T)
    (follows : ∀ W, One W → Always (Lawful N) W → All N W → T W) : ∀ W, Always (Lawful N) W → T W := fun W l =>
  the_most (H := fun V => One V ∧ Always (Lawful N) V ∧ All N V) t (fun V k => follows V k.1 k.2.1 k.2.2) W fun h s => by
    obtain ⟨V, vh, _, one, lV, _, a⟩ := can_go_on_to_all N all every (l h s); exact ⟨V, vh, one, lV, a⟩
/-- that a thing comes can be found right -/
theorem seen_to_come (a : Th S) : Audit46.FoundRight fun W : World (List (Act S)) => ∃ h, W.shows h ∧ There h a := fun _ ⟨h, s, t⟩ => ⟨h, s, fun _ v => ⟨h, v, t⟩⟩
/-- **With "in step" beside "it goes on":** all of it, and just "in step" to be tested. -/
theorem with_a_rule (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    (∀ W : World (List (Act S)), W.shows [] → Always (Lawful N) W → Always (InStep N) W → GoesOn W → All N W) ∧
    ∀ W : World (List (Act S)), Tested (fun V => One V ∧ Always (Lawful N) V ∧ Always (InStep N) V ∧ GoesOn V) W ↔ Always (Lawful N) W ∧ Always (InStep N) W := by
  refine ⟨fun W i l s g => going_on_is_all N all every i l s g, fun W => ⟨fun t => ⟨fun h s => ?_, fun h s => ?_⟩, fun ⟨l, i⟩ h s => ?_⟩⟩
  · obtain ⟨V, v, _, l, _, _⟩ := t h s; exact l h v
  · obtain ⟨V, v, _, _, i, _⟩ := t h s; exact i h v
  · obtain ⟨V, vh, _, one, lV, iV, a⟩ := can_go_on_to_all N all every (l h s)
    exact ⟨V, vh, one, lV, iV (i h s), all_is_going_on N new xy one a⟩
/-- the first act is x on y -/
def First (x y : S) (h : List (Act S)) : Prop := h = [] ∨ ∃ k, h = k ++ [(st x, st y)]
/-- **Not forced, and not ruled out.** -/
theorem not_forced_not_out : Testable (Always (First false true)) ∧
    (∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ All bn W ∧ Always (First false true) W) ∧
    ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ All bn W ∧ ¬ Always (First false true) W := by
  have two : ∀ s : Bool, s ∈ [false, true] := fun s => by cases s <;> decide
  refine ⟨always_testable _, ?_, ?_⟩
  · obtain ⟨W, w, w0, one, l, _, a⟩ := can_go_on_to_all bn [false, true] two once_lawful
    refine ⟨W, w0, one, l, a, fun h s => ?_⟩
    rcases one once h w s with ⟨k, e⟩ | c
    · exact .inr ⟨k, e.symm⟩
    · obtain ⟨k, e⟩ := c
      cases h with
      | nil => exact .inl rfl
      | cons b h => cases k with
        | nil => exact .inr ⟨[], e⟩
        | cons c k => have := congrArg List.length e; simp [once] at this
  · have l1 : Lawful bn [(st true, st false)] := ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
    obtain ⟨W, w, w0, one, l, _, a⟩ := can_go_on_to_all bn [false, true] two l1
    refine ⟨W, w0, one, l, a, fun f => ?_⟩
    rcases f _ w with e | ⟨k, e⟩
    · cases e
    · cases k with
      | nil => injection e with e _; injection e with e _; injection e with e; cases e
      | cons c k => have := congrArg List.length e; simp at this
/-! ## As many promises as acts -/
/-- what went into a thing is no deeper than it -/
theorem into_depth : ∀ (a : Th S) (e : Act S), e ∈ into a → deep e < depth a := fun a => by
  induction a with
  | st s => exact fun e m => nomatch m
  | two u v iu iv =>
    intro e m; rcases List.mem_cons.1 m with q | q
    · rw [q]; show deep (u, v) < deep (u, v) + 1; exact Nat.lt_succ_self _
    · rcases List.mem_append.1 q with q | q
      · exact Nat.lt_of_lt_of_le (iu e q) (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_succ _))
      · exact Nat.lt_of_lt_of_le (iv e q) (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_succ _))
/-- leave out the act e, and all that it went into -/
noncomputable def without (e : Act S) (h : List (Act S)) : List (Act S) := h.filter fun a => @decide (e ∉ into (two a.1 a.2)) (Classical.propDecidable _)
theorem in_without {e a : Act S} {h : List (Act S)} : a ∈ without e h ↔ a ∈ h ∧ e ∉ into (two a.1 a.2) := by
  unfold without; rw [List.mem_filter]; exact and_congr_right fun _ => @decide_eq_true_iff _ (Classical.propDecidable _)
theorem there_without {e : Act S} {h : List (Act S)} {u : Th S} (t : There h u) (f : e ∉ into u) : There (without e h) u := by
  cases u with
  | st _ => trivial
  | two p q => exact in_without.2 ⟨t, f⟩
theorem without_lawful (N : Net S K) (e : Act S) : ∀ {h : List (Act S)}, Lawful N h → Lawful N (without e h) := fun {h} => by
  induction h with
  | nil => exact fun _ => trivial
  | cons a h ih =>
    obtain ⟨u, v⟩ := a; intro ⟨l, tu, tv, o, n⟩
    rcases Classical.em (e ∈ into (two u v)) with m | m
    · have : without e ((u, v) :: h) = without e h := by unfold without; rw [List.filter_cons_of_neg]; simp [m]
      rw [this]; exact ih l
    · have : without e ((u, v) :: h) = (u, v) :: without e h := by unfold without; rw [List.filter_cons_of_pos]; simp [m]
      rw [this]
      have f : e ∉ into u ∧ e ∉ into v := ⟨fun c => m (List.mem_cons_of_mem _ (List.mem_append_left _ c)), fun c => m (List.mem_cons_of_mem _ (List.mem_append_right _ c))⟩
      exact ⟨ih l, there_without tu f.1, there_without tv f.2, o, fun c => n (in_without.1 c).1⟩
theorem without_part (e : Act S) {g h : List (Act S)} (s : g <:+ h) : without e g <:+ without e h := by
  obtain ⟨k, q⟩ := s; exact ⟨without e k, by rw [← q]; unfold without; rw [List.filter_append]⟩
/-- a is ready at some time -/
def Ready (N : Net S K) (W : World (List (Act S))) (a : Act S) : Prop := ∃ h, W.shows h ∧ There h a.1 ∧ There h a.2 ∧ N.other (kind N a.1) (kind N a.2) = true
def Done (W : World (List (Act S))) (a : Act S) : Prop := ∃ h, W.shows h ∧ a ∈ h
/-- **Each promise stands by itself.** -/
theorem each_by_itself (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (e : Act S) (r : Right N (two e.1 e.2)) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Ready N W e ∧ ¬ Done W e ∧ ∀ a, a ≠ e → Ready N W a → Done W a := by
  obtain ⟨V, _, v0, one, l, _, a⟩ := can_go_on_to_all N all every (h := []) trivial
  have free : e ∉ into e.1 ∧ e ∉ into e.2 := ⟨fun c => absurd (into_depth _ _ c) (Nat.not_lt.2 (Nat.le_max_left _ _)), fun c => absurd (into_depth _ _ c) (Nat.not_lt.2 (Nat.le_max_right _ _))⟩
  refine ⟨⟨fun g => ∃ h, V.shows h ∧ g <:+ without e h, fun s ⟨h, v, q⟩ => ⟨h, v, List.IsSuffix.trans s q⟩⟩, ⟨[], v0, List.nil_suffix⟩, ?_, ?_, ?_, ?_, ?_⟩
  · rintro g k ⟨h, v, q⟩ ⟨h', v', q'⟩
    rcases one h h' v v' with s | s
    · exact List.suffix_or_suffix_of_suffix (q.trans (without_part e s)) q'
    · exact List.suffix_or_suffix_of_suffix q (q'.trans (without_part e s))
  · rintro g ⟨h, v, k, q⟩; exact lawful_part N (k := k) (by rw [q]; exact without_lawful N e (l h v))
  · obtain ⟨h, v, t⟩ := a _ r.1; obtain ⟨h', v', t'⟩ := a _ r.2.1
    rcases one h h' v v' with s | s
    · exact ⟨without e h', ⟨h', v', List.suffix_refl _⟩, there_without (there_more s t) free.1, there_without t' free.2, r.2.2⟩
    · exact ⟨without e h, ⟨h, v, List.suffix_refl _⟩, there_without t free.1, there_without (there_more s t') free.2, r.2.2⟩
  · rintro ⟨g, ⟨h, _, q⟩, m⟩; exact (in_without.1 (q.subset m)).2 (List.mem_cons_self _ _)
  · rintro ⟨u, v⟩ ne ⟨g, ⟨h, vh, q⟩, tu, tv, o⟩
    have lw := without_lawful N e (l h vh)
    have clean : ∀ w, There g w → e ∉ into w := fun w t c => (in_without.1 (it_tells N lw w (there_more q t) e c)).2 (List.mem_cons_self _ _)
    obtain ⟨h', v', t'⟩ := a (two u v) ⟨lawful_right N lw u (there_more q tu), lawful_right N lw v (there_more q tv), o⟩
    refine ⟨without e h', ⟨h', v', List.suffix_refl _⟩, in_without.2 ⟨t', fun c => ?_⟩⟩
    rcases List.mem_cons.1 c with c | c
    · exact ne c.symm
    · rcases List.mem_append.1 c with c | c
      · exact clean u tu c
      · exact clean v tv c
end OneLine
#print axioms OneLine.any_theory
#print axioms OneLine.no_test_from_it
#print axioms OneLine.seen_to_come
#print axioms OneLine.with_a_rule
#print axioms OneLine.not_forced_not_out
#print axioms OneLine.each_by_itself
