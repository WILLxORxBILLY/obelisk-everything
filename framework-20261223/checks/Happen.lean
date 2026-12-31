/-
Happen.lean -- what makes something actually happen? Lean 4.15.0 core only. No `sorry`. Imports Audit44 (things of any start on any net).
A world is a way it goes: which records are ever there. A rule is `Testable` if, wherever it is broken, some record there shows it. `stop h`: it goes as far as h, and that is all. The one who tests has the whole record; so 1 holds for all who see less.
1. For records of any sort; only "is a part of" is asked, no clock, no order, no beginning.
   `may_stop`          a testable rule that holds anywhere also holds if it all stops there.
   `no_evidence_forces_a_next`  so no evidence, with any testable rules, forces that more happens. `not_even_a_first`: they hold where nothing ever happens.
   `forced_is_past`    what they force to be so at some time is so already.
   `a_test_only_forbids`  a testable rule says which records may not be, and no more. `Tested`, `the_most`: what can be tested of any rule.
2. The things of any finite start on any net; an act makes a thing of two others that are there, each act once.
   `going_on_is_all`   if nothing goes deeper while a less deep act is left (`InStep`, testable) and there is always a next act (`GoesOn`), all that can be made is made (`All`).
   `all_is_going_on`   and if all is made, there is always a next act.
   `a_deep_act_tells`  in step, one deep act proves all that are less deep. But "in step" looks at what others have done (`Two.in_step_looks_further`), and it is not the only rule that will do (`Audit46.own_step_is_enough`, `no_weakest`).
3. `can_go_on_to_all`, `or_stop`  whatever has happened, it may go on so that all is made, or stop. `neither_is_testable`, `all_adds_no_test`.
4. `what_a_thing_tells`  given that makers must be there, a thing is evidence of the acts that went into it, and of no other act.
Known before: rules that can be found broken at some moment are "safety", and doing nothing meets them (Lamport 1977; Alpern and Schneider 1985).
-/
import Audit44
namespace Happen
/-! ## 1. Any records at all -/
/-- records, and "g is a part of h". Nothing else is asked: no clock, no order of acts, no beginning. -/
class Rec (R : Type) where
  le : R → R → Prop
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c
open Rec
/-- a way it goes: which records are ever there. With a record its parts are there. -/
structure World (R : Type) [Rec R] where
  shows : R → Prop
  down : ∀ {g h}, le g h → shows h → shows g
variable {R : Type} [Rec R]
/-- it goes as far as h, and that is all -/
def stop (h : R) : World R := ⟨fun g => le g h, fun a b => trans a b⟩
/-- **testable:** wherever the rule is broken, some record there shows it -/
def Testable (H : World R → Prop) : Prop := ∀ W, ¬ H W → ∃ h, W.shows h ∧ ∀ V : World R, V.shows h → ¬ H V
/-- there is more than h -/
def More (W : World R) (h : R) : Prop := ∃ g, W.shows g ∧ le h g ∧ ¬ le g h
/-- **A testable rule that holds anywhere holds if it all stops there.** -/
theorem may_stop {H : World R → Prop} (t : Testable H) {W : World R} (k : H W) {h : R} (s : W.shows h) : H (stop h) :=
  Classical.byContradiction fun n => let ⟨_, a, b⟩ := t _ n; b W (W.down a s) k
theorem no_more (h : R) : ¬ More (stop h) h := fun ⟨_, a, _, c⟩ => c a
/-- **No evidence and no testable rule make a next act.** read: anything kept of a record. r: what was read. -/
theorem no_evidence_forces_a_next {H : World R → Prop} (t : Testable H) {Z : Type} (read : R → Z) (r : Z) (seen : ∃ W h, H W ∧ W.shows h ∧ read h = r) :
    ¬ ∀ W h, H W → W.shows h → read h = r → More W h := fun f =>
  let ⟨_, h, k, s, e⟩ := seen; no_more h (f (stop h) h (may_stop t k s) (refl h) e)
/-- **What evidence and testable rules force is past:** a fact is forced to be so at some time just when it is so already. -/
theorem forced_is_past {H : World R → Prop} (t : Testable H) {Z : Type} (read : R → Z) (r : Z) (fact : R → Prop) :
    (∀ W h, H W → W.shows h → read h = r → ∃ g, W.shows g ∧ fact g) ↔ (∀ W h, H W → W.shows h → read h = r → ∃ g, le g h ∧ fact g) :=
  ⟨fun f _ h k s e => f (stop h) h (may_stop t k s) (refl h) e, fun f W h k s e => let ⟨g, a, b⟩ := f W h k s e; ⟨g, W.down a s, b⟩⟩
/-- So a rule that makes a next act is not testable. -/
theorem a_rule_that_makes_is_untestable {H : World R → Prop} {W : World R} {h : R} (k : H W) (s : W.shows h) (f : ∀ V : World R, H V → V.shows h → More V h) : ¬ Testable H :=
  fun t => no_more h (f _ (may_stop t k s) (refl h))
/-- Many testable rules together are one. -/
theorem many {I : Type} {H : I → World R → Prop} (t : ∀ i, Testable (H i)) : Testable fun W => ∀ i, H i W := fun W n =>
  Classical.byContradiction fun c => n fun i => Classical.byContradiction fun m => let ⟨h, a, b⟩ := t i W m; c ⟨h, a, fun V v k => b V v (k i)⟩
/-- **A testable rule only forbids:** it says which records may not be. -/
theorem a_test_only_forbids (H : World R → Prop) : Testable H ↔ ∃ may : R → Prop, ∀ W, H W ↔ ∀ h, W.shows h → may h := by
  constructor
  · refine fun t => ⟨fun h => ∃ V : World R, V.shows h ∧ H V, fun W => ⟨fun k h s => ⟨W, s, k⟩, fun f => Classical.byContradiction fun n => ?_⟩⟩
    obtain ⟨h, a, b⟩ := t W n; obtain ⟨V, v, k⟩ := f h a; exact b V v k
  · rintro ⟨may, e⟩ W n
    refine Classical.byContradiction fun c => n ((e W).2 fun h s => Classical.byContradiction fun m => c ⟨h, s, fun V v k => m ((e V).1 k h v)⟩)
/-- **Not even a first one.** b: the empty record, a part of every record. Every testable rule that holds anywhere holds where nothing ever happens. -/
theorem not_even_a_first {H : World R → Prop} (t : Testable H) {W : World R} (k : H W) {h b : R} (s : W.shows h) (empty : ∀ g, le b g) : H (stop b) ∧ ∀ g, (stop b).shows g → le g b := ⟨may_stop t k (W.down (empty h) s), fun _ a => a⟩
/-- what can be tested of a rule: every record that is there is in some world where the rule holds -/
def Tested (H : World R → Prop) (W : World R) : Prop := ∀ h, W.shows h → ∃ V : World R, V.shows h ∧ H V
theorem tested_is_testable (H : World R → Prop) : Testable (Tested H) := (a_test_only_forbids _).2 ⟨fun h => ∃ V : World R, V.shows h ∧ H V, fun _ => Iff.rfl⟩
/-- **It is the most that can be tested of it.** -/
theorem the_most {H T : World R → Prop} (t : Testable T) (f : ∀ W, H W → T W) (W : World R) (k : Tested H W) : T W :=
  Classical.byContradiction fun n => let ⟨h, a, b⟩ := t W n; let ⟨V, v, y⟩ := k h a; b V v (f V y)
/-! ## 2. The things of any start on any net -/
open Audit44 Th
variable {S K : Type}
instance {A : Type} : Rec (List A) := ⟨fun g h => g <:+ h, fun _ => List.suffix_refl _, fun a b => List.IsSuffix.trans a b⟩
/-- an act: u and v make [u, v] -/
abbrev Act (S : Type) := Th S × Th S
/-- a is there: given, or made. The newest act stands first. -/
def There (h : List (Act S)) : Th S → Prop | st _ => True | two u v => (u, v) ∈ h
/-- **what may act:** two that are there, other to each other, each act once -/
def Lawful (N : Net S K) : List (Act S) → Prop | [] => True | (u, v) :: h => Lawful N h ∧ There h u ∧ There h v ∧ N.other (kind N u) (kind N v) = true ∧ (u, v) ∉ h
/-- how deep an act goes -/
def deep (e : Act S) : Nat := max (depth e.1) (depth e.2)
/-- **in step:** nothing goes deeper while an act that is less deep is left -/
def InStep (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => InStep N h ∧ ∀ p q, Right N (two p q) → deep (p, q) < deep e → (p, q) ∈ h
def Always (P : List (Act S) → Prop) (W : World (List (Act S))) : Prop := ∀ h, W.shows h → P h
theorem always_testable (P : List (Act S) → Prop) : Testable (Always P) := (a_test_only_forbids _).2 ⟨P, fun _ => Iff.rfl⟩
/-- one way it goes, not many side by side -/
def One (W : World (List (Act S))) : Prop := ∀ g h, W.shows g → W.shows h → g <:+ h ∨ h <:+ g
/-- there is always a next act -/
def GoesOn (W : World (List (Act S))) : Prop := ∀ h, W.shows h → ∃ e, W.shows (e :: h)
/-- **"all of it":** all that can be made is made at some time -/
def All (N : Net S K) (W : World (List (Act S))) : Prop := ∀ a, Right N a → ∃ h, W.shows h ∧ There h a
theorem there_more {g h : List (Act S)} (s : g <:+ h) {a : Th S} (t : There g a) : There h a := by
  cases a with
  | st s => trivial
  | two u v => exact s.subset t
theorem lawful_part (N : Net S K) {g : List (Act S)} : ∀ {k}, Lawful N (k ++ g) → Lawful N g | [], h => h | _ :: _, h => lawful_part N h.1
theorem step_part (N : Net S K) {g : List (Act S)} : ∀ {k}, InStep N (k ++ g) → InStep N g | [], h => h | _ :: _, h => step_part N h.1
theorem lawful_right (N : Net S K) {h : List (Act S)} (l : Lawful N h) : (∀ a, There h a → Right N a) := by
  induction h with
  | nil => intro a t; cases a with
    | st s => trivial
    | two u v => cases t
  | cons e h ih =>
    obtain ⟨u, v⟩ := e; obtain ⟨l, tu, tv, o, _⟩ := l
    intro a t; cases a with
    | st s => trivial
    | two p q =>
      rcases List.mem_cons.1 t with e | m
      · injection e with e1 e2; subst e1; subst e2; exact ⟨ih l _ tu, ih l _ tv, o⟩
      · exact ih l (two p q) m
theorem lawful_once (N : Net S K) {h : List (Act S)} (l : Lawful N h) : h.Pairwise (· ≠ ·) := by
  induction h with
  | nil => exact .nil
  | cons e h ih => exact List.pairwise_cons.2 ⟨fun b m c => l.2.2.2.2 (c ▸ m), ih l.1⟩
/-- **In step, one deep act proves all that is less deep.** -/
theorem a_deep_act_tells (N : Net S K) {h : List (Act S)} (s : InStep N h) {e : Act S} (m : e ∈ h) {p q : Th S} (r : Right N (two p q)) (d : deep (p, q) < deep e) : (p, q) ∈ h := by
  induction h with
  | nil => cases m
  | cons f h ih =>
    rcases List.mem_cons.1 m with c | c
    · exact List.mem_cons_of_mem _ (s.2 p q r (c ▸ d))
    · exact List.mem_cons_of_mem _ (ih s.1 c)
/-- **If acts go in step and there is always a next one, then all of it is made.** Without "in step" it does not (`Two.any_one_can_wait`). all: the start items. -/
theorem going_on_is_all (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (s : Always (InStep N) W) (g : GoesOn W) : All N W := by
  intro a ra; cases a with
  | st c => exact ⟨[], i, trivial⟩
  | two p q =>
    refine Classical.byContradiction fun no => ?_
    have not : ∀ h, W.shows h → (p, q) ∉ h := fun h w m => no ⟨h, w, m⟩
    have short : ∀ h, W.shows h → h.length ≤ (level N all (deep (p, q) + 1)).length := fun h w => by
      have := not_more (l := h.map fun e => two e.1 e.2) (l' := level N all (deep (p, q) + 1)) (List.pairwise_map.2 ((lawful_once N (l h w)).imp fun ne e => ne (by injection e with e1 e2; exact Prod.ext e1 e2))) fun b m => by
        obtain ⟨e, me, r⟩ := List.mem_map.1 m; subst r
        refine (level_is N all every _ _).2 ⟨lawful_right N (l h w) (two e.1 e.2) me, Nat.succ_le_succ (Nat.le_of_not_lt fun d => not h w (a_deep_act_tells N (s h w) me ra d))⟩
      rwa [List.length_map] at this
    have long : ∀ n, ∃ h, W.shows h ∧ h.length = n := fun n => by
      induction n with
      | zero => exact ⟨[], i, rfl⟩
      | succ n ih => obtain ⟨h, w, e⟩ := ih; obtain ⟨f, w'⟩ := g h w; exact ⟨f :: h, w', by rw [List.length_cons, e]⟩
    obtain ⟨h, w, e⟩ := long ((level N all (deep (p, q) + 1)).length + 1)
    have := short h w; omega
/-- a tower: x, [x, y], [[x, y], y], ... -/
def tower (x y : S) : Nat → Th S | 0 => st x | n + 1 => two (tower x y n) (st y)
theorem tower_right (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (n : Nat) : Right N (tower x y n) ∧ N.other (kind N (tower x y n)) (N.k y) = true ∧ depth (tower x y n) = n := by
  induction n with
  | zero => exact ⟨trivial, xy, rfl⟩
  | succ n ih => exact ⟨⟨ih.1, trivial, ih.2.1⟩, new _ _ ih.2.1, by show max (depth (tower x y n)) 0 + 1 = n + 1; rw [ih.2.2, Nat.max_zero]⟩
/-- **Something is always left.** new: what two others make is other to its makers. -/
theorem always_left (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (h : List (Act S)) : ∃ a, Right N a ∧ ¬ There h a := by
  have b : ∀ h : List (Act S), ∃ B, ∀ e, e ∈ h → depth e.1 ≤ B := fun h => by
    induction h with
    | nil => exact ⟨0, fun _ m => nomatch m⟩
    | cons e h ih =>
      obtain ⟨B, k⟩ := ih
      refine ⟨max B (depth e.1), fun f m => ?_⟩
      rcases List.mem_cons.1 m with c | c
      · rw [c]; exact Nat.le_max_right _ _
      · exact Nat.le_trans (k f c) (Nat.le_max_left _ _)
  obtain ⟨B, k⟩ := b h
  refine ⟨tower x y (B + 2), (tower_right N new xy _).1, fun t => ?_⟩
  have := k (tower x y (B + 1), st y) t; rw [(tower_right N new xy _).2.2] at this; omega
/-- **And if all of it is made, there is always a next one.** -/
theorem all_is_going_on (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {W : World (List (Act S))} (one : One W) (f : All N W) : GoesOn W := fun h w => by
  obtain ⟨a, r, n⟩ := always_left N new xy h; obtain ⟨g, wg, t⟩ := f a r
  rcases one g h wg w with s | s
  · exact absurd (there_more s t) n
  · obtain ⟨k, e⟩ := s
    rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
    · subst z; rw [List.nil_append] at e; subst e; exact absurd t n
    · refine ⟨b, W.down (h := g) ?_ wg⟩
      exact ⟨k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩
/-! ## 3. "All of it" can be neither refuted nor confirmed -/
def acts : List (Th S) → List (Act S) | [] => [] | st _ :: l => acts l | two u v :: l => (u, v) :: acts l
theorem mem_acts {u v : Th S} : ∀ {l : List (Th S)}, (u, v) ∈ acts l ↔ two u v ∈ l
  | [] => ⟨(fun h => nomatch h), fun h => nomatch h⟩
  | st s :: l => by show _ ∈ acts l ↔ _; rw [mem_acts, List.mem_cons]; exact ⟨.inr, fun h => h.elim (fun e => nomatch e) id⟩
  | two p q :: l => by
    show _ ∈ (p, q) :: acts l ↔ _; rw [List.mem_cons, List.mem_cons, mem_acts]
    exact or_congr ⟨fun e => by injection e with a b; rw [a, b], fun e => by injection e with a b; rw [a, b]⟩ Iff.rfl
/-- all acts less deep than n are done -/
def Full (N : Net S K) (n : Nat) (h : List (Act S)) : Prop := ∀ p q, Right N (two p q) → deep (p, q) < n → (p, q) ∈ h
/-- do the acts of l that are left, one by one -/
theorem fill (N : Net S K) (n : Nat) (l : List (Act S)) : ∀ h, Lawful N h → Full N n h → (∀ e, e ∈ l → Right N (two e.1 e.2) ∧ deep e ≤ n) → ∃ g, h <:+ g ∧ Lawful N g ∧ (InStep N h → InStep N g) ∧ ∀ e, e ∈ l → e ∈ g := by
  induction l with
  | nil => exact fun h w _ _ => ⟨h, List.suffix_refl _, w, id, fun _ m => nomatch m⟩
  | cons e l ih =>
    intro h w f k
    have k' : ∀ e, e ∈ l → Right N (two e.1 e.2) ∧ deep e ≤ n := fun f m => k f (List.mem_cons_of_mem _ m)
    rcases Classical.em (e ∈ h) with m | m
    · obtain ⟨g, a, b, c, d⟩ := ih h w f k'
      exact ⟨g, a, b, c, fun x mx => (List.mem_cons.1 mx).elim (fun q => q ▸ a.subset m) (d x)⟩
    · obtain ⟨u, v⟩ := e
      obtain ⟨r, dp⟩ := k (u, v) (List.mem_cons_self _ _)
      have there : ∀ a : Th S, Right N a → depth a ≤ n → There h a := fun a ra da => by
        cases a with
        | st s => trivial
        | two p q => exact f p q ra (Nat.lt_of_succ_le da)
      have w' : Lawful N ((u, v) :: h) := ⟨w, there u r.1 (Nat.le_trans (Nat.le_max_left _ _) dp), there v r.2.1 (Nat.le_trans (Nat.le_max_right _ _) dp), r.2.2, m⟩
      obtain ⟨g, a, b, c, d⟩ := ih ((u, v) :: h) w' (fun p q rp dq => List.mem_cons_of_mem _ (f p q rp dq)) k'
      exact ⟨g, (List.suffix_cons _ _).trans a, b, fun s => c ⟨s, fun p q rp dq => f p q rp (Nat.lt_of_lt_of_le dq dp)⟩, fun x mx => (List.mem_cons.1 mx).elim (fun q => q ▸ a.subset (List.mem_cons_self _ _)) (d x)⟩
/-- **Never refuted.** Whatever has happened, it can go on so that all of it is made; and in step, if it was in step. -/
theorem can_go_on_to_all (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {h : List (Act S)} (w : Lawful N h) : ∃ W : World (List (Act S)), W.shows h ∧ W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ (InStep N h → Always (InStep N) W) ∧ All N W := by
  let P : Nat → List (Act S) → Prop := fun n g => Lawful N g ∧ Full N n g ∧ (InStep N h → InStep N g)
  have next : ∀ n g, P n g → ∃ g', g <:+ g' ∧ P (n + 1) g' := fun n g ⟨a, b, c⟩ => by
    obtain ⟨g', p, q, r, s⟩ := fill N n (acts (level N all (n + 1))) g a b fun e m => by
      have := (level_is N all every _ _).1 (mem_acts.1 m); exact ⟨this.1, Nat.le_of_succ_le_succ this.2⟩
    exact ⟨g', p, q, fun u v ru du => s (u, v) (mem_acts.2 ((level_is N all every _ _).2 ⟨ru, Nat.succ_le_succ (Nat.le_of_lt_succ du)⟩)), fun x => r (c x)⟩
  let run : (n : Nat) → { g // P n g } := fun n => Nat.rec ⟨h, w, fun _ _ _ d => absurd d (Nat.not_lt_zero _), id⟩ (fun n g => ⟨Classical.choose (next n g.1 g.2), (Classical.choose_spec (next n g.1 g.2)).2⟩) n
  have grow : ∀ n, (run n).1 <:+ (run (n + 1)).1 := fun n => (Classical.choose_spec (next n (run n).1 (run n).2)).1
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => exact ih.trans (grow _)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.suffix_refl _⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have a' := a.trans (grows n j); have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix a' b'
  · rintro g ⟨n, k, e⟩; exact lawful_part N (k := k) (by rw [e]; exact (run n).2.1)
  · rintro s g ⟨n, k, e⟩; exact step_part N (k := k) (by rw [e]; exact (run n).2.2.2 s)
  · intro a r; cases a with
    | st s => exact ⟨[], ⟨0, List.nil_suffix⟩, trivial⟩
    | two p q => exact ⟨_, ⟨deep (p, q) + 1, List.suffix_refl _⟩, (run _).2.2.1 p q r (Nat.lt_succ_self _)⟩
/-- **Never confirmed.** Whatever has happened, it may stop, and then not all of it is made. -/
theorem or_stop (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (w : Lawful N h) : (stop h).shows h ∧ Always (Lawful N) (stop h) ∧ ¬ All N (stop h) := by
  refine ⟨List.suffix_refl _, fun g ⟨k, e⟩ => lawful_part N (k := k) (by rw [e]; exact w), fun f => ?_⟩
  obtain ⟨a, r, n⟩ := always_left N new xy h; obtain ⟨g, s, t⟩ := f a r; exact n (there_more s t)
/-- "All of it" is not testable, nor is "there is always a next one". -/
theorem neither_is_testable (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ¬ Testable (fun W => Always (Lawful N) W ∧ All N W) ∧ ¬ Testable (fun W => Always (Lawful N) W ∧ GoesOn W) := by
  obtain ⟨W, a, _, one, l, _, f⟩ := can_go_on_to_all N all every (h := []) trivial
  refine ⟨fun t => (or_stop N new xy (h := []) trivial).2.2 (may_stop t ⟨l, f⟩ a).2, a_rule_that_makes_is_untestable (W := W) (h := []) ⟨l, all_is_going_on N new xy one f⟩ a fun V k s => ?_⟩
  obtain ⟨e, m⟩ := k.2 [] s; exact ⟨[e], m, List.nil_suffix, fun c => by have := List.IsSuffix.length_le (show [e] <:+ [] from c); cases this⟩
/-- **So "all of it" adds nothing that can be tested** to the law of what may act. -/
theorem all_adds_no_test (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (W : World (List (Act S))) : Tested (fun V => Always (Lawful N) V ∧ All N V) W ↔ Always (Lawful N) W :=
  ⟨fun k h s => let ⟨_, v, l, _⟩ := k h s; l h v, fun l h s => let ⟨V, a, _, _, b, _, c⟩ := can_go_on_to_all N all every (l h s); ⟨V, a, b, c⟩⟩
/-! ## 4. What a thing is evidence of -/
/-- the acts that went into a -/
def into : Th S → List (Act S) | st _ => [] | two u v => (u, v) :: (into u ++ into v)
theorem it_tells (N : Net S K) {h : List (Act S)} (l : Lawful N h) : ∀ a, There h a → ∀ e, e ∈ into a → e ∈ h := by
  induction h with
  | nil => intro a t e m; cases a with
    | st s => cases m
    | two u v => cases t
  | cons f h ih =>
    obtain ⟨u, v⟩ := f; intro a t e m
    cases a with
    | st s => cases m
    | two p q =>
      rcases List.mem_cons.1 t with c | c
      · injection c with c1 c2; subst c1; subst c2
        rcases List.mem_cons.1 m with d | d
        · rw [d]; exact List.mem_cons_self _ _
        · exact List.mem_cons_of_mem _ ((List.mem_append.1 d).elim (ih l.1 _ l.2.1 e) (ih l.1 _ l.2.2.1 e))
      · exact List.mem_cons_of_mem _ (ih l.1 (two p q) c e m)
theorem just_that (N : Net S K) (a : Th S) (r : Right N a) : ∀ h, Lawful N h → ∃ g, h <:+ g ∧ Lawful N g ∧ There g a ∧ ∀ e, e ∈ g → e ∈ h ∨ e ∈ into a := by
  induction a with
  | st s => exact fun h l => ⟨h, List.suffix_refl _, l, trivial, fun _ m => .inl m⟩
  | two u v iu iv =>
    intro h l
    obtain ⟨g, a1, a2, a3, a4⟩ := iu r.1 h l; obtain ⟨k, b1, b2, b3, b4⟩ := iv r.2.1 g a2
    have sub : ∀ e, e ∈ k → e ∈ h ∨ e ∈ into (two u v) := fun e m => by
      rcases b4 e m with c | c
      · rcases a4 e c with d | d
        · exact .inl d
        · exact .inr (List.mem_cons_of_mem _ (List.mem_append_left _ d))
      · exact .inr (List.mem_cons_of_mem _ (List.mem_append_right _ c))
    rcases Classical.em ((u, v) ∈ k) with m | m
    · exact ⟨k, a1.trans b1, b2, m, sub⟩
    · refine ⟨(u, v) :: k, (a1.trans b1).trans (List.suffix_cons _ _), ⟨b2, there_more b1 a3, b3, r.2.2, m⟩, List.mem_cons_self _ _, fun e q => ?_⟩
      rcases List.mem_cons.1 q with c | c
      · exact .inr (c ▸ List.mem_cons_self _ _)
      · exact sub e c
/-- **A thing is evidence of its own makings, and of no other act, past or to come.** -/
theorem what_a_thing_tells (N : Net S K) {a : Th S} (r : Right N a) (e : Act S) :
    (∀ W h, Always (Lawful N) W → W.shows h → There h a → ∃ g, W.shows g ∧ e ∈ g) ↔ e ∈ into a := by
  constructor
  · intro f
    obtain ⟨g, _, l, t, s⟩ := just_that N a r [] trivial
    obtain ⟨k, sk, m⟩ := f (stop g) g (fun k ⟨j, q⟩ => lawful_part N (k := j) (by rw [q]; exact l)) (List.suffix_refl _) t
    exact (s e ((show k <:+ g from sk).subset m)).elim (fun h => nomatch h) id
  · exact fun m W h l s t => ⟨h, s, it_tells N (l h s) a t e m⟩
#print axioms may_stop
#print axioms no_evidence_forces_a_next
#print axioms forced_is_past
#print axioms a_rule_that_makes_is_untestable
#print axioms not_even_a_first
#print axioms a_test_only_forbids
#print axioms the_most
#print axioms going_on_is_all
#print axioms all_is_going_on
#print axioms can_go_on_to_all
#print axioms or_stop
#print axioms neither_is_testable
#print axioms all_adds_no_test
#print axioms what_a_thing_tells
end Happen
