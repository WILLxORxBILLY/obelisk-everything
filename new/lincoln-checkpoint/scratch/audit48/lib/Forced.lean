/-
Forced.lean -- if each two sooner or later get compared, it goes on. Lean 4.15.0, core only. No `sorry`. Imports AuditTwo and AuditBoth.
(Header rewritten after `AuditForced`. The first one said that "it goes on" is forced by one act. It is not.)
`Met W u v`: in the world W, u and v get compared at some time, in one order at least.
1. `meeting_goes_on`      if each two others that are there get compared, once is enough, then there is always a next act. Any net with two others in the start, one way, no beat. `if_it_stops`: so if it stops, some two others never get compared.
2. `one_act_is_enough`    let whether two ever get compared hang on what the two mean only, and be the same for any two others. Then, beside one act, each two get compared, and it goes on. But beside one act that premise says just this, that each two get compared (`AuditForced.with_one_act_it_is_all_of_it`). So it gives no ground for it. Known: `Now.ever_all`.
   `bare_same`            for one x and one y "the same for any two others" follows from "no shared turn makes a difference". For every frame: `Every.any_two`. That x and y may change names is not enough (`AuditForced.changing_names_is_not_enough`).
3. `it_can_not_be_found_wrong`  that each two get compared can not be tested: no record shows that it is broken. And the same record is there in a world that goes on and in one that stops (`AuditForced.the_same_evidence`).
4. `any_beginning`        it says nothing of the order: every lawful record is the beginning of a world that keeps it.
5. `made_so`, `named`     leave out "what they mean only", or the shared turns: then the world that stops after one act keeps the rest.
-/
import AuditTwo
import AuditBoth
namespace Forced
open Audit44 Th Happen
variable {S K : Type}
def Met (W : World (List (Act S))) (u v : Th S) : Prop := ∃ h, W.shows h ∧ ((u, v) ∈ h ∨ (v, u) ∈ h)
/-- each two others that are there get compared, at some time, in one order at least -/
def EachTwo (N : Net S K) (W : World (List (Act S))) : Prop := ∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → Met W u v
/-- the deepest act of a record -/
theorem deepest : ∀ h : List (Act S), h ≠ [] → ∃ e, e ∈ h ∧ ∀ f, f ∈ h → deep f ≤ deep e
  | [], n => absurd rfl n
  | [e], _ => ⟨e, List.mem_cons_self _ _, fun f m => by rw [List.mem_singleton.1 m]; exact Nat.le_refl _⟩
  | b :: c :: k, _ => by
    obtain ⟨e, m, le⟩ := deepest (c :: k) (fun h => nomatch h)
    rcases Nat.lt_or_ge (deep e) (deep b) with d | d
    · refine ⟨b, List.mem_cons_self _ _, fun f mf => ?_⟩
      rcases List.mem_cons.1 mf with q | q
      · rw [q]; exact Nat.le_refl _
      · exact Nat.le_trans (le f q) (Nat.le_of_lt d)
    · refine ⟨e, List.mem_cons_of_mem _ m, fun f mf => ?_⟩
      rcases List.mem_cons.1 mf with q | q
      · rw [q]; exact d
      · exact le f q
/-- on every lawful record two others are there that have not met on it -/
theorem two_left (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) :
    ∃ u v, There h u ∧ There h v ∧ N.other (kind N u) (kind N v) = true ∧ (u, v) ∉ h ∧ (v, u) ∉ h := by
  rcases Classical.em (h = []) with z | z
  · subst z; exact ⟨st x, st y, trivial, trivial, xy, (fun m => nomatch m), fun m => nomatch m⟩
  · obtain ⟨e, m, le⟩ := deepest h z
    have r := lawful_right N l (two e.1 e.2) m
    have t := Audit46.both_there N l (u := e.1) (v := e.2) m
    -- the deepest thing made, and its second maker: an act of these two would be deeper still
    have d : deep e < deep (two e.1 e.2, e.2) := Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (Nat.le_max_left _ _)
    refine ⟨two e.1 e.2, e.2, m, t.2, new _ _ r.2.2, fun c => absurd (le _ c) (Nat.not_le.2 d), fun c => absurd (le _ c) (Nat.not_le.2 ?_)⟩
    show deep e < max (depth e.2) (depth (two e.1 e.2)); exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (Nat.le_max_right _ _)
/-- if a record goes beyond h, then there is a next act after h -/
theorem next_one {W : World (List (Act S))} {h g : List (Act S)} (sg : W.shows g) (s : h <:+ g) (ne : ¬ g <:+ h) : ∃ e, W.shows (e :: h) := by
  obtain ⟨k, e⟩ := s
  rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
  · subst z; exact absurd (by rw [← e]; exact List.suffix_refl _) ne
  · refine ⟨b, W.down (show b :: h <:+ g from ⟨k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩) sg⟩
/-- **If each two get compared, it goes on for ever.** -/
theorem meeting_goes_on (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {W : World (List (Act S))} (one : One W) (l : Always (Lawful N) W) (each : EachTwo N W) : GoesOn W := fun h w => by
  obtain ⟨u, v, tu, tv, o, n1, n2⟩ := two_left N new xy (l h w)
  obtain ⟨g, sg, m⟩ := each h u v w tu tv o
  rcases one h g w sg with s | s
  · refine next_one sg s fun back => ?_
    rcases m with m | m
    · exact n1 (back.subset m)
    · exact n2 (back.subset m)
  · rcases m with m | m
    · exact absurd (s.subset m) n1
    · exact absurd (s.subset m) n2
/-- **One act is enough.** does j k: do two that mean j and k get compared? -/
theorem one_act_is_enough (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {W : World (List (Act S))} (one : One W) (l : Always (Lawful N) W)
    (does : K → K → Bool) (only_the_two : ∀ h u v, W.shows h → There h u → There h v → N.other (kind N u) (kind N v) = true → (Met W u v ↔ does (kind N u) (kind N v) = true))
    (same : ∀ j k j' k', N.other j k = true → N.other j' k' = true → does j k = does j' k')
    (one_act : ∃ h, W.shows h ∧ h ≠ []) : EachTwo N W ∧ GoesOn W := by
  obtain ⟨h, w, n⟩ := one_act
  have each : EachTwo N W := fun g u v sg tu tv o => by
    cases h with
    | nil => exact absurd rfl n
    | cons e h =>
      have lw := l _ w
      have t : There (e :: h) e.1 ∧ There (e :: h) e.2 := Audit46.both_there N lw (u := e.1) (v := e.2) (List.mem_cons_self _ _)
      have oe : N.other (kind N e.1) (kind N e.2) = true := (lawful_right N lw (two e.1 e.2) (List.mem_cons_self _ _)).2.2
      have d := (only_the_two _ e.1 e.2 w t.1 t.2 oe).1 ⟨_, w, .inl (List.mem_cons_self _ _)⟩
      exact (only_the_two g u v sg tu tv o).2 (by rw [same _ _ _ _ o oe]; exact d)
  exact ⟨each, meeting_goes_on N new xy one l each⟩
/-- one x and one y: if no shared turn makes a difference, it is the same for any two others -/
theorem bare_same (does : Fin 4 → Fin 4 → Bool) (no_names : ∀ a j k, does (AuditBoth.tu a j) (AuditBoth.tu a k) = does j k) : ∀ j k j' k' : Fin 4, Count.other j k = true → Count.other j' k' = true → does j k = does j' k' := by
  have all : ∀ j k : Fin 4, Count.other j k = true → does j k = does 1 2 := by
    have v1 : does 2 1 = does 1 2 := no_names 3 1 2
    have v2 : does 3 2 = does 1 2 := no_names 2 1 2
    have v3 : does 1 3 = does 1 2 := no_names 1 1 2
    have v4 : does 2 3 = does 1 2 := (show does 2 3 = does 1 3 from no_names 3 1 3).trans v3
    have v5 : does 3 1 = does 1 2 := (show does 3 2 = does 3 1 from no_names 3 3 1).symm.trans v2
    intro j k o
    rcases (by revert j k; decide : ∀ j k : Fin 4, Count.other j k = true → (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) ∨ (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 1) ∨ (j = 2 ∧ k = 3) ∨ (j = 3 ∧ k = 2)) j k o with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b
    · rfl
    · exact v1
    · exact v3
    · exact v5
    · exact v4
    · exact v2
  exact fun j k j' k' o o' => (all j k o).trans (all j' k' o').symm
/-- **If it stops,** some two others that are there never get compared. -/
theorem if_it_stops (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {W : World (List (Act S))} (one : One W) (l : Always (Lawful N) W) (stops : ¬ GoesOn W) :
    ∃ h u v, W.shows h ∧ There h u ∧ There h v ∧ N.other (kind N u) (kind N v) = true ∧ ¬ Met W u v := Classical.byContradiction fun no => stops <| meeting_goes_on N new xy one l fun h u v w tu tv o =>
  Classical.byContradiction fun n => no ⟨h, u, v, w, tu, tv, o, n⟩
/-- **No record shows that it is broken.** -/
theorem it_can_not_be_found_wrong (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ¬ Testable fun W : World (List (Act S)) => One W ∧ Always (Lawful N) W ∧ EachTwo N W := by
  obtain ⟨W, w0, _, one, l, _, a⟩ := can_go_on_to_all N all every (h := []) trivial
  have each : EachTwo N W := fun h u v w tu tv o => by
    have r := lawful_right N (l h w)
    obtain ⟨g, sg, tg⟩ := a (two u v) ⟨r u tu, r v tv, o⟩; exact ⟨g, sg, .inl tg⟩
  refine a_rule_that_makes_is_untestable (W := W) (h := []) ⟨one, l, each⟩ w0 fun V ⟨o, lV, eV⟩ s => ?_
  obtain ⟨e, se⟩ := meeting_goes_on N new xy o lV eV [] s
  exact ⟨[e], se, List.nil_suffix, fun c => by have := List.eq_nil_of_suffix_nil c; cases this⟩
/-- **It says nothing of the order:** whatever has happened lawfully, some world that begins so keeps it. -/
theorem any_beginning (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {h : List (Act S)} (lh : Lawful N h) : ∃ W : World (List (Act S)), W.shows h ∧ One W ∧ Always (Lawful N) W ∧ EachTwo N W := by
  obtain ⟨W, wh, _, one, l, _, a⟩ := can_go_on_to_all N all every lh
  exact ⟨W, wh, one, l, fun g u v w tu tv o => by
    have r := lawful_right N (l g w)
    obtain ⟨k, sk, tk⟩ := a (two u v) ⟨r u tu, r v tv, o⟩; exact ⟨k, sk, .inl tk⟩⟩
/-! ## What is needed -/
abbrev bn := Audit46.bareNet
def once : List (Act Bool) := [(st false, st true)]
theorem once_lawful : Lawful bn once := ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
theorem there_once {a : Th Bool} : ∀ {h : List (Act Bool)}, h <:+ once → There h a → (∃ s, a = st s) ∨ a = two (st false) (st true) := fun {h} s t => by
  cases a with
  | st s => exact .inl ⟨s, rfl⟩
  | two u v => have := s.subset (show (u, v) ∈ h from t); have := List.mem_singleton.1 this; injection this with a b; exact .inr (by rw [a, b])
theorem met_once (u v : Th Bool) : Met (stop once) u v ↔ (u = st false ∧ v = st true) ∨ (u = st true ∧ v = st false) := by
  constructor
  · rintro ⟨h, s, m | m⟩
    · have := List.mem_singleton.1 (List.IsSuffix.subset s m); injection this with a b; exact .inl ⟨a, b⟩
    · have := List.mem_singleton.1 (List.IsSuffix.subset s m); injection this with a b; exact .inr ⟨b, a⟩
  · rintro (⟨a, b⟩ | ⟨a, b⟩) <;> subst a <;> subst b
    · exact ⟨once, List.suffix_refl _, .inl (List.mem_cons_self _ _)⟩
    · exact ⟨once, List.suffix_refl _, .inr (List.mem_cons_self _ _)⟩
def given : Th Bool → Bool | st _ => true | two _ _ => false
/-- **Without "what they mean only":** let just given things get compared. That looks at the two only and names nobody. One act, and it stops. -/
theorem made_so : Always (Lawful bn) (stop once) ∧ ¬ GoesOn (stop once) ∧ ∀ h u v, (stop once).shows h → There h u → There h v → bn.other (kind bn u) (kind bn v) = true → (Met (stop once) u v ↔ (given u && given v) = true) := by
  refine ⟨fun h s => by obtain ⟨k, e⟩ := s; exact lawful_part bn (k := k) (by rw [e]; exact once_lawful), fun g => ?_, fun h u v s tu tv o => ?_⟩
  · obtain ⟨e, s⟩ := g once (List.suffix_refl _); have := List.IsSuffix.length_le s; exact absurd this (by show ¬ 2 ≤ 1; decide)
  · rw [met_once]
    rcases there_once s tu with ⟨a, ea⟩ | ea <;> rcases there_once s tv with ⟨b, eb⟩ | eb <;> subst ea <;> subst eb
    · cases a <;> cases b <;> first | exact absurd o (by decide) | simp [given]
    · simp [given]
    · simp [given]
    · simp [given]
def xy_only (j k : Fin 4) : Bool := (decide (j = 1) && decide (k = 2)) || (decide (j = 2) && decide (k = 1))
/-- **Without "no names":** let just what means x and what means y get compared. That looks at what the two mean only. One act, and it stops. -/
theorem named : ∀ h u v, (stop once).shows h → There h u → There h v → bn.other (kind bn u) (kind bn v) = true → (Met (stop once) u v ↔ xy_only (kind bn u) (kind bn v) = true) := fun h u v s tu tv o => by
  rw [met_once]
  rcases there_once s tu with ⟨a, ea⟩ | ea <;> rcases there_once s tv with ⟨b, eb⟩ | eb <;> subst ea <;> subst eb
  · cases a <;> cases b <;> first | exact absurd o (by decide) | (constructor <;> intro _ <;> first | decide | simp)
  · cases a <;> (constructor <;> intro c <;> first | (exact absurd c (by decide)) | simp at c)
  · cases b <;> (constructor <;> intro c <;> first | (exact absurd c (by decide)) | simp at c)
  · exact absurd o (by decide)
end Forced
#print axioms Forced.meeting_goes_on
#print axioms Forced.one_act_is_enough
#print axioms Forced.bare_same
#print axioms Forced.if_it_stops
#print axioms Forced.it_can_not_be_found_wrong
#print axioms Forced.any_beginning
#print axioms Forced.made_so
#print axioms Forced.named
