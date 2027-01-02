/-
Clock.lean -- any clock gives a rule on the order that can be found wrong. Lean 4.15.0, core only. No `sorry`. Imports Audit46.
(Header rewritten after `AuditClock`. The first one said that to choose the class that is counted is to choose the order of the acts. That does not hold: one run can go by two clocks with other classes, `AuditClock.one_run_two_clocks`.)
A clock: a count f on things that puts each thing after its makers. Depth is one, size (how many start items went in) is another; the level of step 302 is a third (`AuditClock.shape_is_a_clock`). See step 176.
`By f`: the acts go by f. Nothing with a greater f is made while something with a smaller f is left. Inside one value of f any order will do.
1. `clock_is_late`      a clock is never less than the depth. So from a finite start only finitely many things have f at most n.
2. `by_testable`        "the acts go by f" can be found wrong. `by_is_all`: with "it goes on" it gives all of it. `by_world`: there is a world that keeps it, one way, and goes on.
   `every_run_has_a_clock`  every one-way run in which all of it is made goes by some clock. That says little: number the things as they come.
3. `class_is_order`     in a world that goes by f, for every n, some record holds just the things with f at most n (and the start). So if what counts is all that is there, each once, then at those records it is counted by f. What is counted at the records between is not said.
4. `size_is_a_clock`, `depth_is_a_clock`, `by_depth_is_in_step`, `not_the_same`   depth and size are both clocks, going by depth is "in step", and the two put some things the other way round.
-/
import Audit46
namespace Clock
open Audit44 Th Happen
variable {S K : Type}
/-- each thing comes after its makers -/
def IsClock (f : Th S → Nat) : Prop := ∀ u v, f u < f (two u v) ∧ f v < f (two u v)
theorem clock_is_late {f : Th S → Nat} (c : IsClock f) : ∀ a, depth a ≤ f a := fun a => by
  induction a with
  | st s => exact Nat.zero_le _
  | two u v iu iv =>
    have := c u v; show max (depth u) (depth v) + 1 ≤ _
    exact Nat.succ_le_of_lt (Nat.max_lt.2 ⟨Nat.lt_of_le_of_lt iu this.1, Nat.lt_of_le_of_lt iv this.2⟩)
/-- what the act e makes -/
abbrev made (e : Act S) : Th S := two e.1 e.2
/-- the acts go by f -/
def By (N : Net S K) (f : Th S → Nat) : List (Act S) → Prop | [] => True | e :: h => By N f h ∧ ∀ p q, Right N (two p q) → f (two p q) < f (made e) → (p, q) ∈ h
theorem by_part (N : Net S K) (f : Th S → Nat) {g : List (Act S)} : ∀ {k}, By N f (k ++ g) → By N f g | [], h => h | _ :: _, h => by_part N f h.1
/-- **It can be found wrong.** -/
theorem by_testable (N : Net S K) (f : Th S → Nat) : Testable (Always (By N f)) := always_testable _
/-- a later act has no smaller f -/
theorem later (N : Net S K) (f : Th S → Nat) {e : Act S} : ∀ {h : List (Act S)}, Lawful N (e :: h) → By N f h → ∀ a, a ∈ h → f (made a) ≤ f (made e) := fun {h} l b a m => by
  rcases Nat.lt_or_ge (f (made e)) (f (made a)) with c | c
  · obtain ⟨k, g, q⟩ := List.append_of_mem m
    have ba : By N f (a :: g) := by_part N f (k := k) (by rw [← q]; exact b)
    have r := lawful_right N l (made e) (List.mem_cons_self _ _)
    have : e ∈ g := ba.2 e.1 e.2 r c
    exact absurd (show (e.1, e.2) ∈ h by rw [q]; exact List.mem_append_right _ (List.mem_cons_of_mem _ this)) l.2.2.2.2
  · exact c
/-- the acts of h with f at most n are an earlier record -/
theorem cut (N : Net S K) (f : Th S → Nat) (n : Nat) : ∀ h : List (Act S), Lawful N h → By N f h → ∃ g, g <:+ h ∧ ∀ a, a ∈ g ↔ a ∈ h ∧ f (made a) ≤ n
  | [], _, _ => ⟨[], List.suffix_refl _, fun _ => ⟨fun m => (nomatch m), fun m => m.1⟩⟩
  | e :: h, l, b => by
    rcases Nat.lt_or_ge n (f (made e)) with c | c
    · obtain ⟨g, s, k⟩ := cut N f n h l.1 b.1
      refine ⟨g, s.trans (List.suffix_cons _ _), fun a => ⟨fun m => ⟨List.mem_cons_of_mem _ ((k a).1 m).1, ((k a).1 m).2⟩, fun m => ?_⟩⟩
      rcases List.mem_cons.1 m.1 with q | q
      · rw [q] at m; exact absurd m.2 (Nat.not_le.2 c)
      · exact (k a).2 ⟨q, m.2⟩
    · refine ⟨e :: h, List.suffix_refl _, fun a => ⟨fun m => ⟨m, ?_⟩, fun m => m.1⟩⟩
      rcases List.mem_cons.1 m with q | q
      · rw [q]; exact c
      · exact Nat.le_trans (later N f l b.1 a q) c
theorem short {α : Type} : ∀ {l k : List α}, l.Nodup → (∀ a, a ∈ l → a ∈ k) → l.length ≤ k.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, k, nd, sub => by
    have nd' := List.nodup_cons.1 nd
    obtain ⟨k1, k2, q⟩ := List.append_of_mem (sub a (List.mem_cons_self _ _))
    have := short (l := l) (k := k1 ++ k2) nd'.2 fun b m => by
      have h := sub b (List.mem_cons_of_mem _ m); rw [q] at h
      rcases List.mem_append.1 h with h | h
      · exact List.mem_append_left _ h
      · rcases List.mem_cons.1 h with h | h
        · exact absurd (h ▸ m) nd'.1
        · exact List.mem_append_right _ h
    rw [q, List.length_append]; rw [List.length_append] at this; show l.length + 1 ≤ k1.length + (k2.length + 1); omega
/-- all acts that make something with f at most n are in this list -/
theorem few (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) (n : Nat) (e : Act S) (r : Right N (made e)) (le : f (made e) ≤ n) : e ∈ acts (level N all n) :=
  mem_acts.2 ((level_is N all every _ _).2 ⟨r, Nat.le_trans (clock_is_late c _) le⟩)
/-- **With "it goes on" it gives all of it.** -/
theorem by_is_all (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (b : Always (By N f) W) (g : GoesOn W) : All N W := fun a r => by
  cases a with
  | st s => exact ⟨[], i, trivial⟩
  | two p q =>
    refine Classical.byContradiction fun no => ?_
    obtain ⟨h, s, len⟩ := Audit46.long i g ((acts (level N all (f (two p q)))).length + 1)
    have sub : ∀ e, e ∈ h → e ∈ acts (level N all (f (two p q))) := fun e m => by
      refine few N all every c _ e (lawful_right N (l h s) (made e) m) ?_
      rcases Nat.lt_or_ge (f (two p q)) (f (made e)) with d | d
      · obtain ⟨k, g', q'⟩ := List.append_of_mem m
        have be : By N f (e :: g') := by_part N f (k := k) (by rw [← q']; exact b h s)
        exact absurd ⟨h, s, show (p, q) ∈ h by rw [q']; exact List.mem_append_right _ (List.mem_cons_of_mem _ (be.2 p q r d))⟩ no
      · exact d
    have := short (lawful_once N (l h s)) sub
    omega
/-- **What is there runs through the classes of f.** -/
theorem class_is_order (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (b : Always (By N f) W) (a : All N W) (n : Nat) :
    ∃ h, W.shows h ∧ ∀ u v, There h (two u v) ↔ Right N (two u v) ∧ f (two u v) ≤ n := by
  have all_in : ∀ k : List (Act S), ∃ h, W.shows h ∧ ∀ e, e ∈ k → Right N (made e) → e ∈ h := fun k => by
    induction k with
    | nil => exact ⟨[], i, fun _ m => nomatch m⟩
    | cons e k ih =>
      obtain ⟨h, s, t⟩ := ih
      rcases Classical.em (Right N (made e)) with r | r
      · obtain ⟨g, sg, tg⟩ := a _ r
        rcases one h g s sg with q | q
        · exact ⟨g, sg, fun x m rx => (List.mem_cons.1 m).elim (fun z => by rw [z]; exact tg) fun z => q.subset (t x z rx)⟩
        · exact ⟨h, s, fun x m rx => (List.mem_cons.1 m).elim (fun z => by rw [z]; exact q.subset tg) fun z => t x z rx⟩
      · exact ⟨h, s, fun x m rx => (List.mem_cons.1 m).elim (fun z => absurd (z ▸ rx) r) fun z => t x z rx⟩
  obtain ⟨h, s, t⟩ := all_in (acts (level N all n))
  obtain ⟨g, q, k⟩ := cut N f n h (l h s) (b h s)
  refine ⟨g, W.down (show Rec.le g h from q) s, fun u v => ⟨fun m => ?_, fun ⟨r, le⟩ => ?_⟩⟩
  · exact ⟨lawful_right N (l h s) _ ((k (u, v)).1 m).1, ((k (u, v)).1 m).2⟩
  · exact (k (u, v)).2 ⟨t _ (few N all every c n (u, v) r le) r, le⟩
/-! ## There is such a world -/
/-- g holds just the acts that make something with f at most n -/
def Just (N : Net S K) (f : Th S → Nat) (n : Nat) (g : List (Act S)) : Prop := Lawful N g ∧ By N f g ∧ ∀ e, e ∈ g ↔ Right N (made e) ∧ f (made e) ≤ n
/-- do the acts of k, all of one value of f, one by one -/
theorem step (N : Net S K) {f : Th S → Nat} (c : IsClock f) (n : Nat) (k : List (Act S)) : ∀ g, Lawful N g → By N f g → (∀ e, Right N (made e) → f (made e) ≤ n → e ∈ g) → (∀ e, e ∈ g → f (made e) ≤ n + 1) →
    ∃ g', g <:+ g' ∧ Lawful N g' ∧ By N f g' ∧ (∀ e, e ∈ g' → f (made e) ≤ n + 1) ∧ ∀ e, e ∈ k → Right N (made e) → f (made e) ≤ n + 1 → e ∈ g' := by
  induction k with
  | nil => exact fun g a b _ d => ⟨g, List.suffix_refl _, a, b, d, fun _ m => nomatch m⟩
  | cons x k ih =>
    intro g a b low up
    rcases Classical.em (Right N (made x) ∧ f (made x) ≤ n + 1 ∧ x ∉ g) with ⟨r, le, nx⟩ | no
    · have there : ∀ w, Right N w → f w ≤ n → There g w := fun w rw' lw => by
        cases w with
        | st s => trivial
        | two p q => exact low (p, q) rw' lw
      have cx := c x.1 x.2
      have a' : Lawful N (x :: g) := ⟨a, there _ r.1 (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le cx.1 le)), there _ r.2.1 (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le cx.2 le)), r.2.2, nx⟩
      obtain ⟨g', s, p1, p2, p3, p4⟩ := ih (x :: g) a' ⟨b, fun p q rp lt => low (p, q) rp (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le lt le))⟩ (fun e re le => List.mem_cons_of_mem _ (low e re le)) fun e m => (List.mem_cons.1 m).elim (fun z => by rw [z]; exact le) (up e)
      exact ⟨g', (List.suffix_cons _ _).trans s, p1, p2, p3, fun e m re le' => (List.mem_cons.1 m).elim (fun z => by rw [z]; exact s.subset (List.mem_cons_self _ _)) fun z => p4 e z re le'⟩
    · obtain ⟨g', s, p1, p2, p3, p4⟩ := ih g a b low up
      refine ⟨g', s, p1, p2, p3, fun e m re le' => (List.mem_cons.1 m).elim (fun z => ?_) fun z => p4 e z re le'⟩
      subst z; exact s.subset (Classical.byContradiction fun nx => no ⟨re, le', nx⟩)
theorem next (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) (n : Nat) (g : List (Act S)) (j : Just N f n g) : ∃ g', g <:+ g' ∧ Just N f (n + 1) g' := by
  obtain ⟨g', s, p1, p2, p3, p4⟩ := step N c n (acts (level N all (n + 1))) g j.1 j.2.1 (fun e r le => (j.2.2 e).2 ⟨r, le⟩) fun e m => Nat.le_succ_of_le ((j.2.2 e).1 m).2
  exact ⟨g', s, p1, p2, fun e => ⟨fun m => ⟨lawful_right N p1 (made e) m, p3 e m⟩, fun ⟨r, le⟩ => p4 e (few N all every c _ e r le) r le⟩⟩
/-- **There is a world that keeps it:** one way, and all of it is made. -/
theorem by_world (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) : ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (By N f) W ∧ All N W := by
  have zero : Just N f 0 [] := ⟨trivial, trivial, fun e => ⟨fun m => (nomatch m), fun ⟨_, le⟩ => absurd (c e.1 e.2).1 (by rw [Nat.le_zero.1 le]; exact Nat.not_lt_zero _)⟩⟩
  let run : (n : Nat) → { g // Just N f n g } := fun n => Nat.rec ⟨[], zero⟩ (fun n g => ⟨Classical.choose (next N all every c n g.1 g.2), (Classical.choose_spec (next N all every c n g.1 g.2)).2⟩) n
  have grow : ∀ n, (run n).1 <:+ (run (n + 1)).1 := fun n => (Classical.choose_spec (next N all every c n (run n).1 (run n).2)).1
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => exact ih.trans (grow _)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have a' := a.trans (grows n j); have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix a' b'
  · rintro g ⟨n, k, e⟩; exact lawful_part N (k := k) (by rw [e]; exact (run n).2.1)
  · rintro g ⟨n, k, e⟩; exact by_part N f (k := k) (by rw [e]; exact (run n).2.2.1)
  · intro a r; cases a with
    | st s => exact ⟨[], ⟨0, List.nil_suffix⟩, trivial⟩
    | two p q => exact ⟨_, ⟨f (two p q), List.suffix_refl _⟩, ((run _).2.2.2 (p, q)).2 ⟨r, Nat.le_refl _⟩⟩
/-! ## Every run has its own clock -/
/-- a is there in a record of n acts, and in no shorter one -/
def Since (W : World (List (Act S))) (a : Th S) (n : Nat) : Prop := (∃ h, W.shows h ∧ h.length = n ∧ There h a) ∧ ∀ h, W.shows h → There h a → n ≤ h.length
theorem since {W : World (List (Act S))} {a : Th S} (d : ∃ h, W.shows h ∧ There h a) : ∃ n, Since W a n := by
  obtain ⟨h, s, t⟩ := d
  obtain ⟨m, p, q⟩ := Audit46.least (P := fun n => ∃ h, W.shows h ∧ h.length = n ∧ There h a) h.length ⟨h, s, rfl, t⟩
  exact ⟨m, p, fun g sg tg => Nat.le_of_not_lt fun c => q _ c ⟨g, sg, rfl, tg⟩⟩
open Classical in
/-- when a came; for what can not be made, some number that keeps it a clock -/
noncomputable def came (N : Net S K) (W : World (List (Act S))) : Th S → Nat
  | st _ => 0
  | two u v => if d : Right N (two u v) ∧ ∃ h, W.shows h ∧ There h (two u v) then Classical.choose (since d.2) else came N W u + came N W v + 1
theorem came_is (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (a : All N W) : ∀ x, Right N x → Since W x (came N W x) := fun x r => by
  cases x with
  | st s => exact ⟨⟨[], i, rfl, trivial⟩, fun _ _ _ => Nat.zero_le _⟩
  | two u v => have d := And.intro r (a _ r); unfold came; rw [dif_pos d]; exact Classical.choose_spec (since d.2)
/-- **Every run in which all of it is made goes by a clock: by when each thing came.** -/
theorem every_run_has_a_clock (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) (l : Always (Lawful N) W) (a : All N W) : ∃ f : Th S → Nat, IsClock f ∧ Always (By N f) W := by
  have before : ∀ u v, Right N (two u v) → came N W u < came N W (two u v) ∧ came N W v < came N W (two u v) := fun u v r => by
    obtain ⟨⟨h, s, len, t⟩, _⟩ := came_is N i a _ r
    obtain ⟨k, g, q⟩ := List.append_of_mem (show (u, v) ∈ h from t)
    have sg : W.shows ((u, v) :: g) := W.down (show Rec.le ((u, v) :: g) h from ⟨k, q.symm⟩) s
    have sg' : W.shows g := W.down (show Rec.le g ((u, v) :: g) from List.suffix_cons _ _) sg
    have lg := l _ sg
    have short : g.length < came N W (two u v) := by rw [← len, q, List.length_append]; show _ < k.length + (g.length + 1); omega
    exact ⟨Nat.lt_of_le_of_lt ((came_is N i a u r.1).2 g sg' lg.2.1) short, Nat.lt_of_le_of_lt ((came_is N i a v r.2.1).2 g sg' lg.2.2.1) short⟩
  refine ⟨came N W, fun u v => ?_, fun h s => ?_⟩
  · rcases Classical.em (Right N (two u v)) with r | r
    · exact before u v r
    · have : came N W (two u v) = came N W u + came N W v + 1 := by rw [came, dif_neg fun d => r d.1]
      rw [this]; omega
  · induction h with
    | nil => trivial
    | cons e h ih =>
      have sh : W.shows h := W.down (show Rec.le h (e :: h) from List.suffix_cons _ _) s
      refine ⟨ih sh, fun p q r lt => ?_⟩
      have up : came N W (made e) ≤ h.length + 1 := (came_is N i a _ (lawful_right N (l _ s) (made e) (List.mem_cons_self _ _))).2 _ s (List.mem_cons_self _ _)
      obtain ⟨⟨g, sg, len, t⟩, _⟩ := came_is N i a _ r
      rcases one g h sg sh with z | z
      · exact z.subset t
      · have : g = h := (z.eq_of_length_le (by omega)).symm
        rw [this] at t; exact t
/-! ## Two clocks -/
def size : Th S → Nat | st _ => 1 | two u v => size u + size v
theorem size_pos : ∀ a : Th S, 0 < size a | st _ => Nat.one_pos | two u _ => Nat.lt_of_lt_of_le (size_pos u) (Nat.le_add_right _ _)
theorem size_is_a_clock : IsClock (S := S) size := fun u v => ⟨Nat.lt_add_of_pos_right (size_pos v), Nat.lt_add_of_pos_left (size_pos u)⟩
theorem depth_is_a_clock : IsClock (S := S) depth := fun _ _ => ⟨Nat.lt_succ_of_le (Nat.le_max_left _ _), Nat.lt_succ_of_le (Nat.le_max_right _ _)⟩
/-- going by depth is "in step" -/
theorem by_depth_is_in_step (N : Net S K) : ∀ h : List (Act S), By N depth h ↔ InStep N h
  | [] => Iff.rfl
  | _ :: h => and_congr (by_depth_is_in_step N h) ⟨fun k p q r d => k p q r (Nat.succ_lt_succ d), fun k p q r d => k p q r (Nat.lt_of_succ_lt_succ d)⟩
abbrev bn := Audit46.bareNet
abbrev X : Th Bool := st false
abbrev Y : Th Bool := st true
/-- deep and small, or flat and large -/
def thin : Th Bool := two X (two X (two X (two X Y)))
def wide : Th Bool := two (two X (two X Y)) (two Y (two X Y))
theorem not_the_same : Right bn thin ∧ Right bn wide ∧ size thin < size wide ∧ depth wide < depth thin := by
  refine ⟨?_, ?_, by decide, by decide⟩ <;> simp only [thin, wide, Right] <;> decide
end Clock
#print axioms Clock.clock_is_late
#print axioms Clock.by_testable
#print axioms Clock.by_is_all
#print axioms Clock.class_is_order
#print axioms Clock.by_world
#print axioms Clock.every_run_has_a_clock
#print axioms Clock.by_depth_is_in_step
#print axioms Clock.size_is_a_clock
#print axioms Clock.not_the_same
