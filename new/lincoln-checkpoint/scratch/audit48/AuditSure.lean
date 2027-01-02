/-
AuditSure.lean -- audit of Sure.lean and SureOnce.lean. Lean 4.15.0, core only. No `sorry`. Imports SureOnce.
1. `sure_without_the_start`  "can be sure of" supposes that the thing knows the whole start, not only the laws. Let it know "in step, one way, all of it is made, from some start", and not which start items there are. Then it is sure of just the less deep things that are made of start items that went into IT (and its own making).
2. `one_thing_two_readings`  claim 4: in step, both orders. One thing is sure of both twins on each link of a ring, and its own past holds one twin of each. So the clock and a bend shut each other out only for one who counts all that it is sure of alike. In that same world a past has its bend.
3. `a_world_is_a_choice`, `sure_of_the_numbers`   support for claim 6, which `same_numbers` alone does not give: every world of "each two once, in step" is one choice; and in any two such worlds, at any moments from when things of one depth are there, the less deep things there are matched one to one, with meaning and depth kept.
4. `not_every_thing_has_a_ring`  against "every deep enough thing has both": in every such world, for every depth, there is a thing all of whose links share one place. So no ring at all is behind it.
5. `one_bend_for_all`        in a world of "once" all things that hold a link hold the same twin. `no_turn_stays`: so a thing with one link turned is not there. So the step from "each thing of one depth once" to "each way once" (chain step 334, Ellis run 83) is not to be had there.
-/
import SureOnce
namespace AuditSure
open Audit44 Th Happen OneLine Clock Sure Twins AuditTwins Audit48 SureOnce
variable {S K : Type}
theorem maker_there (N : Net S K) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (m : (u, v) ∈ h) : There h u ∧ There h v := by
  have t := it_tells N l (two u v) m
  constructor
  · cases u with
    | st s => trivial
    | two p q => exact t (p, q) (List.mem_cons_of_mem _ (List.mem_append_left _ (List.mem_cons_self _ _)))
  · cases v with
    | st s => trivial
    | two p q => exact t (p, q) (List.mem_cons_of_mem _ (List.mem_append_right _ (List.mem_cons_self _ _)))
/-! ## 1. Without knowing the start -/
/-- the start item r went into it -/
def uses : Th S → S → Prop | st s, r => r = s | two u v, r => uses u r ∨ uses v r
def From (T : S → Prop) (a : Th S) : Prop := ∀ r, uses a r → T r
/-- in step, if T are the start items there are -/
def InStepOn (N : Net S K) (T : S → Prop) : List (Act S) → Prop | [] => True | e :: h => InStepOn N T h ∧ ∀ p q, Right N (two p q) → From T (two p q) → deep (p, q) < deep e → (p, q) ∈ h
/-- the same laws, from some start -/
def Somewhere (N : Net S K) (W : World (List (Act S))) : Prop := ∃ T : S → Prop, W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ (∀ h, W.shows h → ∀ e, e ∈ h → From T (two e.1 e.2)) ∧ Always (InStepOn N T) W ∧ ∀ a, Right N a → From T a → ∃ h, W.shows h ∧ There h a
theorem from_closed (T : S → Prop) : Closed (From T) := fun _ _ p => ⟨fun r h => p r (.inl h), fun r h => p r (.inr h)⟩
theorem only_on (N : Net S K) (T : S → Prop) : ∀ {h : List (Act S)}, InStep N h → InStepOn N T (only (From T) h) := fun {h} => by
  induction h with
  | nil => exact fun _ => trivial
  | cons a h ih =>
    intro i; rcases only_cons (From T) a h with e | ⟨e, _⟩
    · rw [e]; exact ⟨ih i.1, fun p q r f lt => in_only.2 ⟨i.2 p q r lt, f⟩⟩
    · rw [e]; exact ih i.1
theorem on_part (N : Net S K) (T : S → Prop) {g : List (Act S)} : ∀ {k}, InStepOn N T (k ++ g) → InStepOn N T g | [], h => h | _ :: _, h => on_part N T h.1
theorem some_start (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (T : S → Prop) : ∃ W, Somewhere N W ∧ (∀ h, W.shows h → ∀ e, e ∈ h → From T (two e.1 e.2)) ∧ ∀ a, Right N a → From T a → ∃ h, W.shows h ∧ There h a := by
  obtain ⟨V, _, v0, one, l, st', a⟩ := can_go_on_to_all N all every (h := []) trivial
  have i := st' trivial
  let W : World (List (Act S)) := ⟨fun g => ∃ h, V.shows h ∧ g <:+ only (From T) h, fun s ⟨h, v, q⟩ => ⟨h, v, List.IsSuffix.trans s q⟩⟩
  have inT : ∀ h, W.shows h → ∀ e, e ∈ h → From T (two e.1 e.2) := fun g ⟨h, _, q⟩ e m => (in_only.1 (q.subset m)).2
  have al : ∀ a, Right N a → From T a → ∃ h, W.shows h ∧ There h a := fun x r f => by
    obtain ⟨h, s, t⟩ := a x r; exact ⟨_, ⟨h, s, List.suffix_refl _⟩, there_only t f⟩
  refine ⟨W, ⟨T, ⟨[], v0, List.nil_suffix⟩, ?_, ?_, inT, ?_, al⟩, inT, al⟩
  · rintro g k ⟨h, v, q⟩ ⟨h', v', q'⟩
    rcases one h h' v v' with s | s
    · exact List.suffix_or_suffix_of_suffix (q.trans (only_part _ s)) q'
    · exact List.suffix_or_suffix_of_suffix q (q'.trans (only_part _ s))
  · rintro g ⟨h, v, k, q⟩; exact lawful_part N (k := k) (by rw [q]; exact only_lawful N (from_closed T) (l h v))
  · rintro g ⟨h, v, k, q⟩; exact on_part N T (k := k) (by rw [q]; exact only_on N T (i h v))
theorem on_all (N : Net S K) : ∀ {h : List (Act S)}, InStep N h → InStepOn N (fun _ => True) h
  | [], _ => trivial
  | _ :: _, i => ⟨on_all N i.1, fun p q r _ lt => i.2 p q r lt⟩
/-- **Not knowing the start, it is sure of what is made of its own start items only.** -/
theorem sure_without_the_start (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {u v : Th S} (r : Right N (two u v)) (e : Act S) :
    Sure (Somewhere N) (two u v) e ↔ (Right N (two e.1 e.2) ∧ (∀ x, uses (two e.1 e.2) x → uses (two u v) x) ∧ deep e < deep (u, v)) ∨ e = (u, v) := by
  constructor
  · intro f
    obtain ⟨W, L, inT, al⟩ := some_start N all every (uses (two u v))
    obtain ⟨h, s, t⟩ := al (two u v) r fun _ x => x
    have own := inT h s e (f W h L s t)
    have g : Sure (fun W => Plain N W ∧ Always (InStep N) W) (two u v) e := fun W h ⟨⟨i, o, l, a⟩, st'⟩ s t => f W h ⟨fun _ => True, i, o, l, fun _ _ _ _ _ _ => trivial, fun h s => on_all N (st' h s), fun a' r _ => a a' r⟩ s t
    rcases (in_step_sure N all every r e).1 g with ⟨re, lt⟩ | q
    · exact .inl ⟨re, own, Nat.lt_of_succ_lt_succ lt⟩
    · exact .inr q
  · rintro (⟨re, own, lt⟩ | q) W h ⟨T, _, _, _, inT, st', _⟩ s t
    · obtain ⟨k, g, e'⟩ := List.append_of_mem (show (u, v) ∈ h from t)
      have o : InStepOn N T ((u, v) :: g) := on_part N T (k := k) (by rw [← e']; exact st' h s)
      rw [e']; exact List.mem_append_right _ (List.mem_cons_of_mem _ (o.2 e.1 e.2 re (fun x m => inT h s (u, v) t x (own x m)) lt))
    · rw [q]; exact t
/-! ## 2. The clock and a bend -/
/-- **In step, both orders:** sure of both twins on each link of the ring, and one twin of each in its own past. -/
theorem one_thing_two_readings : ∀ e, e ∈ [(X, Y), (Y, c0), (c0, X)] →
    (Sure (fun W => Plain Clock.bn W ∧ Always (InStep Clock.bn) W) zig e ∧ Sure (fun W => Plain Clock.bn W ∧ Always (InStep Clock.bn) W) zig (e.2, e.1)) ∧ e ∈ into zig ∧ (e.2, e.1) ∉ into zig := fun e m => by
  have r := a_ring.1
  have k := in_step_sure Clock.bn [false, true] (by decide) (u := two Y c0) (v := two c0 X) r
  have mem := a_ring.2.2.1 e m
  refine ⟨⟨(k e).2 (.inl ?_), (k (e.2, e.1)).2 (.inl ?_)⟩, mem, a_ring.2.2.2.2.1 e mem⟩ <;>
  · simp only [List.mem_cons, List.mem_singleton, List.not_mem_nil, or_false] at m
    rcases m with q | q | q <;> subst q <;> refine ⟨?_, by decide⟩ <;> simp only [made, Right] <;> decide
/-! ## 3. What z is sure of under "once" -/
theorem not_twice (N : Net S K) {p q : Th S} (ne : p ≠ q) : ∀ {h : List (Act S)}, OnceInStep N h → (p, q) ∈ h → (q, p) ∉ h := fun {h} => by
  induction h with
  | nil => exact fun _ m => nomatch m
  | cons a h ih =>
    intro o m1 m2
    rcases List.mem_cons.1 m1 with c | c <;> rcases List.mem_cons.1 m2 with d | d
    · rw [← c] at d; exact ne (congrArg Prod.snd d)
    · exact o.2.1 (by rw [← c]; exact d)
    · exact o.2.1 (by rw [← d]; exact c)
    · exact ih o.1 c d
theorem other_ne (N : Net S K) {p q : Th S} (o : N.other (kind N p) (kind N q) = true) : p ≠ q := fun e => by rw [e, N.self] at o; cases o
theorem not_both (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) {p q : Th S} (o : N.other (kind N p) (kind N q) = true) (a : Done W (p, q)) : ¬ Done W (q, p) := fun b => by
  obtain ⟨h, s, m⟩ := a; obtain ⟨g, t, n⟩ := b
  rcases L.2.1 h g s t with x | x
  · exact not_twice N (other_ne N o) (L.2.2.2.1 g t) (x.subset m) n
  · exact not_twice N (other_ne N o) (L.2.2.2.1 h s) m (x.subset n)
/-- **Every world of "once, in step" is one choice.** -/
theorem a_world_is_a_choice (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) : ∃ sel, Good N sel ∧ ∀ u v, Done W (u, v) ↔ Pick N sel (two u v) := by
  obtain ⟨s0, g0⟩ := good_choice N
  let sel : Th S → Th S → Prop := fun p q => Done W (p, q) ∨ (¬ Done W (q, p) ∧ s0 p q)
  have good : Good N sel := fun p q o => by
    have g := g0 p q o
    have o' : N.other (kind N q) (kind N p) = true := by rw [N.back]; exact o
    show (_ ∨ (_ ∧ _)) ↔ ¬ (_ ∨ (_ ∧ _))
    rcases Classical.em (Done W (p, q)) with a | a
    · have b := not_both N L o a; exact ⟨fun _ c => c.elim b fun c => c.1 a, fun _ => .inl a⟩
    · rcases Classical.em (Done W (q, p)) with b | b
      · exact ⟨fun c _ => c.elim a fun c => c.1 b, fun c => absurd (.inl b) c⟩
      · exact ⟨fun c d => c.elim a fun c => d.elim b fun d => g.1 c.2 d.2, fun c => .inr ⟨b, g.2 fun d => c (.inr ⟨a, d⟩)⟩⟩
  have to : ∀ a, (∃ h, W.shows h ∧ There h a) → Pick N sel a := fun a => by
    induction a with
    | st s => exact fun _ => trivial
    | two u v iu iv =>
      intro ⟨h, s, t⟩; have m := maker_there N (L.2.2.1 h s) (u := u) (v := v) t
      exact ⟨iu ⟨h, s, m.1⟩, iv ⟨h, s, m.2⟩, (lawful_right N (L.2.2.1 h s) (two u v) t).2.2, .inl ⟨h, s, t⟩⟩
  have back : ∀ a, Pick N sel a → ∃ h, W.shows h ∧ There h a := fun a => by
    induction a with
    | st s => exact fun _ => ⟨[], L.1, trivial⟩
    | two u v iu iv =>
      intro p; obtain ⟨h, s, t⟩ := iu p.1; obtain ⟨g, s', t'⟩ := iv p.2.1
      have : ∃ k, W.shows k ∧ There k u ∧ There k v := (L.2.1 h g s s').elim (fun x => ⟨g, s', there_more x t, t'⟩) fun x => ⟨h, s, t, there_more x t'⟩
      obtain ⟨k, sk, tu, tv⟩ := this
      obtain ⟨k', sk', m⟩ := L.2.2.2.2 k u v sk tu tv p.2.2.1
      rcases m with m | m
      · exact ⟨k', sk', m⟩
      · exact absurd (Or.inl ⟨k', sk', m⟩ : sel v u) ((good u v p.2.2.1).1 p.2.2.2)
  exact ⟨sel, good, fun u v => ⟨fun ⟨h, s, m⟩ => to _ ⟨h, s, m⟩, fun p => back (two u v) p⟩⟩
/-- **It is sure of the numbers.** Two such worlds, and in each a moment from when a thing of that depth is there. -/
theorem sure_of_the_numbers (N : Net S K) {W W' : World (List (Act S))} (L : Once1 N W) (L' : Once1 N W') {h h' : List (Act S)} (s : W.shows h) (s' : W'.shows h') {z z' : Act S} (m : z ∈ h) (m' : z' ∈ h') (d : deep z = deep z') :
    ∃ f g : Th S → Th S, (∀ a, There h a → depth a ≤ deep z → There h' (f a) ∧ g (f a) = a ∧ kind N (f a) = kind N a ∧ depth (f a) = depth a) ∧ ∀ a, There h' a → depth a ≤ deep z → There h (g a) ∧ f (g a) = a ∧ kind N (g a) = kind N a ∧ depth (g a) = depth a := by
  obtain ⟨s1, g1, d1⟩ := a_world_is_a_choice N L; obtain ⟨s2, g2, d2⟩ := a_world_is_a_choice N L'
  have move : ∀ {W W' : World (List (Act S))} {h h' : List (Act S)} {z' : Act S} {s1 s2 : Th S → Th S → Prop}, Once1 N W' → W.shows h → W'.shows h' → z' ∈ h' → Good N s1 → Good N s2 → (∀ u v, Done W (u, v) ↔ Pick N s1 (two u v)) → (∀ u v, Done W' (u, v) ↔ Pick N s2 (two u v)) →
      ∀ a, There h a → depth a ≤ deep z' → There h' (re s2 a) ∧ re s1 (re s2 a) = a ∧ kind N (re s2 a) = kind N a ∧ depth (re s2 a) = depth a := fun {W W' h h' z' s1 s2} L' s s' m' g1 g2 d1 d2 a t le => by
    have p : Pick N s1 a := by cases a with
      | st s => trivial
      | two u v => exact (d1 u v).1 ⟨h, s, t⟩
    have k := same_numbers N g1 g2 a p
    refine ⟨?_, k.2⟩
    have pk := k.1; have dk := k.2.2.2
    generalize re s2 a = b at pk dk
    cases b with
    | st s => trivial
    | two u v => exact once_class N L' s' m' ((d2 u v).2 pk) (by have : deep (u, v) + 1 = depth a := dk; omega)
  exact ⟨re s2, re s1, fun a t le => move L' s s' m' g1 g2 d1 d2 a t (by omega), fun a t le => move L s' s m g2 g1 d2 d1 a t (by omega)⟩
/-! ## 4. Not every thing has a ring -/
/-- x with y, x with that, x with that, and so on -/
def thread : Nat → Th Bool | 0 => Y | n + 1 => two X (thread n)
theorem thread_right : ∀ n, Right Clock.bn (thread n) ∧ (kind Clock.bn (thread n) = 2 ∨ kind Clock.bn (thread n) = 3) ∧ depth (thread n) = n
  | 0 => ⟨trivial, .inl rfl, rfl⟩
  | n + 1 => by
    obtain ⟨r, k, d⟩ := thread_right n
    refine ⟨⟨trivial, r, ?_⟩, ?_, by show max 0 (depth (thread n)) + 1 = _; rw [d]; omega⟩
    · rcases k with k | k <;> rw [k] <;> decide
    · show Clock.bn.plus (Clock.bn.k false) (kind Clock.bn (thread n)) = 2 ∨ Clock.bn.plus (Clock.bn.k false) (kind Clock.bn (thread n)) = 3
      rcases k with k | k <;> rw [k] <;> decide
theorem star (sel : Th Bool → Th Bool → Prop) : ∀ n e, e ∈ into (re sel (thread n)) → e.1 = X ∨ e.2 = X
  | 0, _, m => nomatch m
  | n + 1, e, m => by
    rcases re_two sel X (thread n) with ⟨_, q⟩ | ⟨_, q⟩
    · rw [show re sel (thread (n + 1)) = _ from q] at m
      rcases List.mem_cons.1 m with c | c
      · rw [c]; exact .inl rfl
      · exact (List.mem_append.1 c).elim (fun c => nomatch c) (star sel n e)
    · rw [show re sel (thread (n + 1)) = _ from q] at m
      rcases List.mem_cons.1 m with c | c
      · rw [c]; exact .inr rfl
      · exact (List.mem_append.1 c).elim (star sel n e) fun c => nomatch c
/-- **In every such world, at every depth, a thing with no ring behind it.** All its links share x; three different places can not all be linked. -/
theorem not_every_thing_has_a_ring {W : World (List (Act Bool))} (L : Once1 Clock.bn W) (n : Nat) : ∃ z : Th Bool, (∃ h, W.shows h ∧ There h z) ∧ depth z = n ∧ (∀ e, e ∈ into z → e.1 = X ∨ e.2 = X) ∧
    ∀ a b c : Th Bool, a ≠ b → b ≠ c → c ≠ a → ¬ (((a, b) ∈ into z ∨ (b, a) ∈ into z) ∧ ((b, c) ∈ into z ∨ (c, b) ∈ into z) ∧ ((c, a) ∈ into z ∨ (a, c) ∈ into z)) := by
  obtain ⟨sel, good, d⟩ := a_world_is_a_choice Clock.bn L
  have t := thread_right n; have p := re_pick Clock.bn good _ t.1; have k := re_keeps Clock.bn sel (thread n); have s := star sel n
  refine ⟨re sel (thread n), ?_, k.2.trans t.2.2, s, fun a b c ab bc ca ⟨l1, l2, l3⟩ => ?_⟩
  · generalize re sel (thread n) = z at p
    cases z with
    | st s => exact ⟨[], L.1, trivial⟩
    | two u v => exact (d u v).2 p
  · have q1 : a = X ∨ b = X := l1.elim (s _) fun m => (s _ m).symm
    have q2 : b = X ∨ c = X := l2.elim (s _) fun m => (s _ m).symm
    have q3 : c = X ∨ a = X := l3.elim (s _) fun m => (s _ m).symm
    rcases q1 with q | q
    · rcases q2 with r | r
      · exact ab (q.trans r.symm)
      · exact ca (r.trans q.symm)
    · rcases q3 with r | r
      · exact bc (q.trans r.symm)
      · exact ab (r.trans q.symm)
/-! ## 5. One bend for all -/
/-- **All things of such a world that hold a link hold the same twin.** -/
theorem one_bend_for_all (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) {a b : Th S} (ta : ∃ h, W.shows h ∧ There h a) (tb : ∃ h, W.shows h ∧ There h b) {p q : Th S} (m : (p, q) ∈ into a) : (q, p) ∉ into b := fun n => by
  obtain ⟨h, s, t⟩ := ta; obtain ⟨g, s', t'⟩ := tb
  have x := it_tells N (L.2.2.1 h s) a t _ m; have y := it_tells N (L.2.2.1 g s') b t' _ n
  exact not_both N L (lawful_right N (L.2.2.1 h s) (two p q) x).2.2 ⟨h, s, x⟩ ⟨g, s', y⟩
/-- so if the thing w has a link the other way round than some thing that is there, w is never made -/
theorem no_turn_stays (N : Net S K) {W : World (List (Act S))} (L : Once1 N W) {a w : Th S} (ta : ∃ h, W.shows h ∧ There h a) {p q : Th S} (m : (p, q) ∈ into a) (n : (q, p) ∈ into w) : ¬ ∃ h, W.shows h ∧ There h w := fun tw => one_bend_for_all N L ta tw m n
end AuditSure
#print axioms AuditSure.sure_without_the_start
#print axioms AuditSure.one_thing_two_readings
#print axioms AuditSure.a_world_is_a_choice
#print axioms AuditSure.sure_of_the_numbers
#print axioms AuditSure.not_every_thing_has_a_ring
#print axioms AuditSure.one_bend_for_all
#print axioms AuditSure.no_turn_stays
