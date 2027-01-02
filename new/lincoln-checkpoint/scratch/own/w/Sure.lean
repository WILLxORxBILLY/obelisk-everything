/-
Sure.lean -- what can a thing be sure of? Lean 4.15.0, core only. No `sorry`. Imports Clock and OneLine.
The question: what does an experience read, and when does it look? Both are on the list of what is supplied (framework audit 15). Here the one who reads is one of the things.
`Sure L z e`: whenever z is there, in any world that keeps the laws L, the act e has been done by then. It does not ask when one looks: it is so at every moment from when z is there. So the moment is left out here by definition. And z knows the laws, and the net with its start (see `AuditSure.sure_without_the_start`, `Start.all_went_in`).
1. `sure_of_its_past`      the laws: one way, lawful, all of it is made. Then z is sure of just the acts that went into it.
2. `sure_by_a_clock`       the acts go by a clock f as well. Then z is sure of all that is earlier by f, and of its own making, and of nothing else.
   `in_step_sure`          for depth: of all that is less deep.
3. `a_clock_shows_twins`   if f treats the twins alike, then of each two that are earlier z is sure of both orders. So by Ellis (run 82) each ring there is as often plus as minus.
4. `a_past_is_a_thing`     two made things that have the same behind them are one thing. So who reads and what is read are one.
-/
import Clock
import OneLine
namespace Sure
open Audit44 Th Happen OneLine Clock
variable {S K : Type}
def Sure (L : World (List (Act S)) → Prop) (z : Th S) (e : Act S) : Prop := ∀ W h, L W → W.shows h → There h z → e ∈ h
/-- one way, lawful, and all of it is made -/
def Plain (N : Net S K) (W : World (List (Act S))) : Prop := W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ All N W
/-- **With no rule on the order: its own past, and no more.** -/
theorem sure_of_its_past (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {z : Th S} (r : Right N z) (e : Act S) : Sure (Plain N) z e ↔ e ∈ into z := by
  refine ⟨fun f => ?_, fun m W h l s t => it_tells N (l.2.2.1 h s) z t e m⟩
  obtain ⟨g, _, l, t, only⟩ := just_that N z r [] trivial
  obtain ⟨W, sg, i, one, lW, _, a⟩ := can_go_on_to_all N all every l
  exact (only e (f W g ⟨i, one, lW, a⟩ sg t)).elim (fun m => nomatch m) id
/-- a record with just the things up to n by f is the beginning of a world that goes by f -/
theorem from_just (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) {m : Nat} {g0 : List (Act S)} (j : Just N f m g0) :
    ∃ W : World (List (Act S)), W.shows g0 ∧ Plain N W ∧ Always (By N f) W := by
  let run : (n : Nat) → { g // Just N f (m + n) g } := fun n => Nat.rec ⟨g0, j⟩ (fun n g => ⟨Classical.choose (next N all every c (m + n) g.1 g.2), (Classical.choose_spec (next N all every c (m + n) g.1 g.2)).2⟩) n
  have grow : ∀ n, (run n).1 <:+ (run (n + 1)).1 := fun n => (Classical.choose_spec (next N all every c (m + n) (run n).1 (run n).2)).1
  have grows : ∀ n k, (run n).1 <:+ (run (n + k)).1 := fun n k => by
    induction k with
    | zero => exact List.suffix_refl _
    | succ k ih => exact ih.trans (grow _)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.suffix_refl _⟩, ⟨⟨0, List.nil_suffix⟩, ?_, ?_, ?_⟩, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨i, b⟩
    have a' := a.trans (grows n i); have b' := b.trans (grows i n); rw [Nat.add_comm i n] at b'
    exact List.suffix_or_suffix_of_suffix a' b'
  · rintro g ⟨n, k, e⟩; exact lawful_part N (k := k) (by rw [e]; exact (run n).2.1)
  · intro a r; cases a with
    | st s => exact ⟨[], ⟨0, List.nil_suffix⟩, trivial⟩
    | two p q => exact ⟨_, ⟨f (two p q), List.suffix_refl _⟩, ((run _).2.2.2 (p, q)).2 ⟨r, Nat.le_add_left _ _⟩⟩
  · rintro g ⟨n, k, e⟩; exact by_part N f (k := k) (by rw [e]; exact (run n).2.2.1)
/-- there is a record with just the things up to n by f -/
theorem just (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) : ∀ n, ∃ g, Just N f n g
  | 0 => ⟨[], trivial, trivial, fun e => ⟨fun m => (nomatch m), fun ⟨_, le⟩ => absurd (c e.1 e.2).1 (by rw [Nat.le_zero.1 le]; exact Nat.not_lt_zero _)⟩⟩
  | n + 1 => by obtain ⟨g, j⟩ := just N all every c n; obtain ⟨g', _, j'⟩ := next N all every c n g j; exact ⟨g', j'⟩
/-- **If the acts go by a clock: all that is earlier, and its own making.** -/
theorem sure_by_a_clock (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) {u v : Th S} (r : Right N (two u v)) (e : Act S) :
    Sure (fun W => Plain N W ∧ Always (By N f) W) (two u v) e ↔ (Right N (made e) ∧ f (made e) < f (two u v)) ∨ e = (u, v) := by
  constructor
  · intro s
    have pos : 0 < f (two u v) := Nat.lt_of_le_of_lt (Nat.zero_le _) (c u v).1
    obtain ⟨n, hn⟩ : ∃ n, f (two u v) = n + 1 := ⟨f (two u v) - 1, (Nat.succ_pred_eq_of_pos pos).symm⟩
    obtain ⟨g, l, b, only⟩ := just N all every c n
    have there : ∀ w, Right N w → f w ≤ n → There g w := fun w rw' lw => by
      cases w with
      | st s => trivial
      | two p q => exact (only (p, q)).2 ⟨rw', lw⟩
    have new : (u, v) ∉ g := fun m => by have := ((only (u, v)).1 m).2; rw [show made (u, v) = two u v from rfl, hn] at this; exact absurd this (Nat.not_succ_le_self n)
    have cu := c u v; rw [hn] at cu
    have l' : Lawful N ((u, v) :: g) := ⟨l, there u r.1 (Nat.le_of_lt_succ cu.1), there v r.2.1 (Nat.le_of_lt_succ cu.2), r.2.2, new⟩
    have b' : By N f ((u, v) :: g) := ⟨b, fun p q rp lt => (only (p, q)).2 ⟨rp, Nat.le_of_lt_succ (Nat.lt_of_lt_of_le lt (Nat.le_of_eq hn))⟩⟩
    obtain ⟨g', sub, p1, p2, p3, p4⟩ := step N c n (acts (level N all (n + 1))) ((u, v) :: g) l' b' (fun e re le => List.mem_cons_of_mem _ ((only e).2 ⟨re, le⟩))
      fun e m => (List.mem_cons.1 m).elim (fun z => by rw [z]; exact Nat.le_of_eq hn) fun z => Nat.le_succ_of_le ((only e).1 z).2
    have j' : Just N f (n + 1) g' := ⟨p1, p2, fun e => ⟨fun m => ⟨lawful_right N p1 (made e) m, p3 e m⟩, fun ⟨re, le⟩ => p4 e (few N all every c _ e re le) re le⟩⟩
    obtain ⟨W, sg, pl, by_f⟩ := from_just N all every c j'
    have m := s W ((u, v) :: g) ⟨pl, by_f⟩ (W.down (show Rec.le ((u, v) :: g) g' from sub) sg) (List.mem_cons_self _ _)
    rcases List.mem_cons.1 m with z | z
    · exact .inr z
    · exact .inl ⟨((only e).1 z).1, by rw [hn]; exact Nat.lt_succ_of_le ((only e).1 z).2⟩
  · rintro (⟨re, lt⟩ | z) W h ⟨_, b⟩ s t
    · obtain ⟨k, g, q⟩ := List.append_of_mem (show (u, v) ∈ h from t)
      have bg : By N f ((u, v) :: g) := by_part N f (k := k) (by rw [← q]; exact b h s)
      rw [q]; exact List.mem_append_right _ (List.mem_cons_of_mem _ (bg.2 e.1 e.2 re lt))
    · rw [z]; exact t
theorem in_step_sure (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {u v : Th S} (r : Right N (two u v)) (e : Act S) :
    Sure (fun W => Plain N W ∧ Always (InStep N) W) (two u v) e ↔ (Right N (made e) ∧ depth (made e) < depth (two u v)) ∨ e = (u, v) := by
  rw [← sure_by_a_clock N all every depth_is_a_clock r e]
  have same : ∀ W : World (List (Act S)), Always (InStep N) W ↔ Always (By N depth) W := fun W => ⟨fun a h s => (by_depth_is_in_step N h).2 (a h s), fun a h s => (by_depth_is_in_step N h).1 (a h s)⟩
  exact ⟨fun f W h l => f W h ⟨l.1, (same W).2 l.2⟩, fun f W h l => f W h ⟨l.1, (same W).1 l.2⟩⟩
/-- **Of each two that are earlier, both orders.** -/
theorem a_clock_shows_twins (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) (alike : ∀ u v, f (two u v) = f (two v u)) {u v : Th S} (r : Right N (two u v)) {p q : Th S}
    (s : Sure (fun W => Plain N W ∧ Always (By N f) W) (two u v) (p, q)) (ne : (p, q) ≠ (u, v)) : Sure (fun W => Plain N W ∧ Always (By N f) W) (two u v) (q, p) := by
  rcases (sure_by_a_clock N all every c r (p, q)).1 s with ⟨rp, lt⟩ | z
  · exact (sure_by_a_clock N all every c r (q, p)).2 (.inl ⟨⟨rp.2.1, rp.1, by rw [N.back]; exact rp.2.2⟩, by show f (two q p) < _; rw [alike]; exact lt⟩)
  · exact absurd z ne
/-- **Who reads and what is read are one.** -/
theorem a_past_is_a_thing {u v p q : Th S} (same : ∀ e, e ∈ into (two u v) ↔ e ∈ into (two p q)) : two u v = two p q := by
  have a := (same (u, v)).1 (List.mem_cons_self _ _); have b := (same (p, q)).2 (List.mem_cons_self _ _)
  rcases List.mem_cons.1 a with z | z
  · injection z with z1 z2; rw [z1, z2]
  · rcases List.mem_cons.1 b with y | y
    · injection y with y1 y2; rw [y1, y2]
    · have d1 : deep (u, v) < deep (p, q) := (List.mem_append.1 z).elim (fun m => Nat.lt_of_lt_of_le (into_depth p _ m) (Nat.le_max_left _ _)) fun m => Nat.lt_of_lt_of_le (into_depth q _ m) (Nat.le_max_right _ _)
      have d2 : deep (p, q) < deep (u, v) := (List.mem_append.1 y).elim (fun m => Nat.lt_of_lt_of_le (into_depth u _ m) (Nat.le_max_left _ _)) fun m => Nat.lt_of_lt_of_le (into_depth v _ m) (Nat.le_max_right _ _)
      exact absurd (Nat.lt_trans d1 d2) (Nat.lt_irrefl _)
end Sure
#print axioms Sure.sure_of_its_past
#print axioms Sure.sure_by_a_clock
#print axioms Sure.in_step_sure
#print axioms Sure.a_clock_shows_twins
#print axioms Sure.a_past_is_a_thing
