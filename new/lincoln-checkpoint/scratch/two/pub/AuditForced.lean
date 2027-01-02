/-
AuditForced.lean -- audit of Forced.lean ("it goes on" is forced). Lean 4.15.0, core only. No `sorry`. Imports Forced.
1. `all_or_nothing`          the premise of `one_act_is_enough` (whether two that are there ever get compared hangs on what they mean, and is the same for any two others) holds just when each two get compared, or nothing ever is. Any net, one way or not.
   `with_one_act_it_is_all_of_it`  so beside one act the premise IS "each two get compared, sooner or later": not a ground for it.
2. `the_same_evidence`       every lawful record is in a world that keeps the premise and goes on, and in one that stops there. And each rule that can be tested and holds in the first holds in the second.
3. `changing_names_is_not_enough`  "just what means x with what means y" stays the same when x and y change names. One act, and it stops. What is needed is that x is as good as [x, y].
4. `one_way_is_needed`       each two get compared, and some record has no next act.
5. `the_premise_is_untestable`     of the premise itself, not only of "each two".
-/
import Forced
namespace AuditForced
open Audit44 Th Happen Forced
variable {S K : Type}
/-- the premise of `Forced.one_act_is_enough` -/
def Alike (N : Net S K) (W : World (List (Act S))) : Prop := ∃ does : K → K → Bool, (∀ j k j' k', N.other j k = true → N.other j' k' = true → does j k = does j' k') ∧
  ∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → (Met W u v ↔ does (kind N u) (kind N v) = true)
/-- **All or nothing.** -/
theorem all_or_nothing (N : Net S K) {W : World (List (Act S))} (l : Always (Lawful N) W) : Alike N W ↔ EachTwo N W ∨ ∀ h, W.shows h → h = [] := by
  constructor
  · rintro ⟨does, same, only⟩
    rcases Classical.em (∃ h, W.shows h ∧ h ≠ []) with ⟨h, w, n⟩ | no
    · refine .inl fun g u v sg tu tv o => ?_
      cases h with
      | nil => exact absurd rfl n
      | cons e h =>
        have t := Audit46.both_there N (l _ w) (u := e.1) (v := e.2) (List.mem_cons_self _ _)
        have oe : N.other (kind N e.1) (kind N e.2) = true := (lawful_right N (l _ w) (two e.1 e.2) (List.mem_cons_self _ _)).2.2
        have d := (only _ e.1 e.2 w t.1 t.2 oe).1 ⟨_, w, .inl (List.mem_cons_self _ _)⟩
        exact (only g u v sg tu tv o).2 (by rw [same _ _ _ _ o oe]; exact d)
    · exact .inr fun h w => Classical.byContradiction fun n => no ⟨h, w, n⟩
  · rintro (each | none)
    · exact ⟨fun _ _ => true, fun _ _ _ _ _ _ => rfl, fun h u v w tu tv o => ⟨fun _ => rfl, fun _ => each h u v w tu tv o⟩⟩
    · refine ⟨fun _ _ => false, fun _ _ _ _ _ _ => rfl, fun h u v w tu tv o => ⟨fun ⟨g, sg, m⟩ => ?_, fun c => nomatch c⟩⟩
      rw [none g sg] at m; rcases m with m | m <;> cases m
/-- **Beside one act, the premise and "each two get compared, sooner or later" are the same.** -/
theorem with_one_act_it_is_all_of_it (N : Net S K) {W : World (List (Act S))} (l : Always (Lawful N) W) (one_act : ∃ h, W.shows h ∧ h ≠ []) : Alike N W ↔ EachTwo N W :=
  (all_or_nothing N l).trans ⟨fun k => k.elim id fun none => let ⟨h, w, n⟩ := one_act; absurd (none h w) n, .inl⟩
/-- **The same evidence.** h: what has happened. It is in a world that goes on, and in one that stops there, and no rule that can be tested and holds in the first is broken in the second. -/
theorem the_same_evidence (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (lh : Lawful N h) :
    (stop h).shows h ∧ ¬ GoesOn (stop h) ∧ ∃ W : World (List (Act S)), W.shows h ∧ One W ∧ Alike N W ∧ GoesOn W ∧ ∀ T : World (List (Act S)) → Prop, Testable T → T W → T (stop h) := by
  refine ⟨List.suffix_refl _, fun g => ?_, ?_⟩
  · obtain ⟨e, s⟩ := g h (List.suffix_refl _); have := List.IsSuffix.length_le s; rw [List.length_cons] at this; omega
  · obtain ⟨W, wh, one, l, each⟩ := any_beginning N all every lh
    exact ⟨W, wh, one, (all_or_nothing N l).2 (.inl each), meeting_goes_on N new xy one l each, fun _ t k => may_stop t k wh⟩
/-- **"No names", read as: x and y may change names, is not enough.** The law of `Forced.named` stays the same. What breaks it is the turn that puts x + y for x. -/
theorem changing_names_is_not_enough : (∀ j k, xy_only (Once.sk j) (Once.sk k) = xy_only j k) ∧ (∀ j k, xy_only j k = xy_only k j) ∧
    (∀ h u v, (stop once).shows h → There h u → There h v → bn.other (kind bn u) (kind bn v) = true → (Met (stop once) u v ↔ xy_only (kind bn u) (kind bn v) = true)) ∧ ¬ GoesOn (stop once) ∧ ¬ ∀ j k, xy_only (AuditBoth.tu 2 j) (AuditBoth.tu 2 k) = xy_only j k :=
  ⟨by decide, by decide, named, made_so.2.1, by decide⟩
/-- **"One way" is needed.** Side by side: each two get compared on some record, and [y, x] alone has no next act. -/
theorem one_way_is_needed : ∃ W : World (List (Act Bool)), W.shows [] ∧ Always (Lawful bn) W ∧ EachTwo bn W ∧ ¬ GoesOn W := by
  let b : List (Act Bool) := [(st true, st false)]
  have lb : Lawful bn b := ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
  obtain ⟨V, vo, v0, one, l, _, all⟩ := can_go_on_to_all bn [false, true] (by decide) once_lawful
  have notb : ¬ V.shows b := fun s => by
    have big : ∀ p q : Act Bool, [p] <:+ [q] → p = q := fun p q s => by have := s.eq_of_length rfl; injection this
    rcases one _ _ s vo with c | c
    · have := big _ _ c; injection this with this; injection this with this; cases this
    · have := big _ _ c; injection this with this; injection this with this; cases this
  let W : World (List (Act Bool)) := ⟨fun h => V.shows h ∨ h <:+ b, fun s k => k.imp (V.down s) (List.IsSuffix.trans s)⟩
  have lW : Always (Lawful bn) W := fun h s => s.elim (l h) fun s => by obtain ⟨k, e⟩ := s; exact lawful_part bn (k := k) (by rw [e]; exact lb)
  refine ⟨W, .inl v0, lW, fun h u v w tu tv o => ?_, fun g => ?_⟩
  · have r := lawful_right bn (lW h w)
    obtain ⟨g, sg, tg⟩ := all (two u v) ⟨r u tu, r v tv, o⟩; exact ⟨g, .inl sg, .inl tg⟩
  · obtain ⟨e, s⟩ := g b (.inr (List.suffix_refl _))
    rcases s with s | s
    · exact notb (V.down (List.suffix_cons _ _) s)
    · have := List.IsSuffix.length_le s; exact absurd this (by show ¬ 2 ≤ 1; decide)
/-- **The premise itself can not be found wrong.** -/
theorem the_premise_is_untestable : ¬ Testable fun W : World (List (Act Bool)) => One W ∧ Always (Lawful bn) W ∧ Alike bn W := fun t => by
  obtain ⟨W, wh, one, l, each⟩ := any_beginning bn [false, true] (by decide) once_lawful
  obtain ⟨o, l', a⟩ := may_stop t ⟨one, l, (all_or_nothing bn l).2 (.inl each)⟩ wh
  have e := (with_one_act_it_is_all_of_it bn l' ⟨once, List.suffix_refl _, fun h => nomatch h⟩).1 a
  exact made_so.2.1 (meeting_goes_on bn Audit46.bare.2.2.1 Audit46.bare.2.2.2 o l' e)
end AuditForced
#print axioms AuditForced.all_or_nothing
#print axioms AuditForced.with_one_act_it_is_all_of_it
#print axioms AuditForced.the_same_evidence
#print axioms AuditForced.changing_names_is_not_enough
#print axioms AuditForced.one_way_is_needed
#print axioms AuditForced.the_premise_is_untestable
