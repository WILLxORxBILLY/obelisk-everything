/-
Queue.lean -- "first come, first served" by shapes (chain step 302), in the terms of rounds 46 to 48. Lean 4.15.0, core only. No `sorry`. Imports Both.
Asked by the framework session, for section 13 of its audit ("the three problems on two lines"): S1, it goes on; S2, of two acts the one with the earlier younger maker comes first, then the one with the earlier older maker; earlier is asked in the same way down to "a start thing".
`shape`: a thing with the names taken off, the later maker first. `Queue h e`: no act that can be done now is earlier than e.
1. `queue_testable`, `names_nothing`  S2 can be tested, and reads no name.
2. `queue_is_in_step`, `queue_is_own_step`  S2 gives "in step" and "own step", two of the four rules of round 46. It is stronger than both together.
   `queue_is_all`      so with "it goes on" all of it is made, both orders of each two. "In step" gives that already, on any net; own step where the net hangs together (`AuditTwo.queue_where_own_step_fails`).
   `queue_world`       and S2 never gets stuck: there is a world that keeps it and goes on.
3. `minus_at_once`     signed words: with one x and one y, after two acts a minus is there. "In step" is enough for it (`AuditTwo.in_step_brings_it_at_once`). That the minus is something, and that it is read, is not in S1 or S2 (`AuditTwo.minus_is_not_in_the_two_lines`).
-/
import Both
namespace Queue
open Audit44 Th Happen
variable {S K L : Type}
/-! ## Shapes -/
inductive Sh | leaf | node (later earlier : Sh)
open Sh
def cmp : Sh → Sh → Ordering | leaf, leaf => .eq | leaf, node _ _ => .lt | node _ _, leaf => .gt | node a b, node c d => (cmp a c).then (cmp b d)
def high : Sh → Nat | leaf => 0 | node a b => max (high a) (high b) + 1
/-- put the later one first -/
def join (a b : Sh) : Sh := if cmp a b = .lt then node b a else node a b
def shape : Th S → Sh | st _ => leaf | two u v => join (shape u) (shape v)
theorem cmp_refl : ∀ a, cmp a a = .eq | leaf => rfl | node a b => by show (cmp a a).then (cmp b b) = _; rw [cmp_refl a, cmp_refl b]; rfl
theorem cmp_eq : ∀ {a b}, cmp a b = .eq → a = b
  | leaf, leaf, _ => rfl
  | node a b, node c d, h => by
    have h : (cmp a c).then (cmp b d) = .eq := h
    cases p : cmp a c with
    | lt => rw [p] at h; cases h
    | gt => rw [p] at h; cases h
    | eq => rw [p] at h; rw [cmp_eq p, cmp_eq (show cmp b d = .eq from h)]
theorem cmp_swap : ∀ a b, cmp b a = (cmp a b).swap
  | leaf, leaf => rfl | leaf, node _ _ => rfl | node _ _, leaf => rfl
  | node a b, node c d => by
    show (cmp c a).then (cmp d b) = ((cmp a c).then (cmp b d)).swap
    rw [cmp_swap a c, cmp_swap b d]; cases cmp a c <;> rfl
theorem lt_trans' : ∀ {a b c}, cmp a b = .lt → cmp b c = .lt → cmp a c = .lt
  | leaf, node _ _, node _ _, _, _ => rfl
  | node a b, node c d, node e f, h, k => by
    have h : (cmp a c).then (cmp b d) = .lt := h; have k : (cmp c e).then (cmp d f) = .lt := k
    show (cmp a e).then (cmp b f) = .lt
    cases p : cmp a c with
    | gt => rw [p] at h; cases h
    | lt =>
      cases q : cmp c e with
      | gt => rw [q] at k; cases k
      | lt => rw [lt_trans' p q]; rfl
      | eq => rw [← cmp_eq q, p]; rfl
    | eq =>
      rw [p] at h; have h : cmp b d = .lt := h; rw [cmp_eq p]
      cases q : cmp c e with
      | gt => rw [q] at k; cases k
      | lt => rfl
      | eq => rw [q] at k; exact lt_trans' h k
/-- in order: at each joint the later one stands first -/
def Fit : Sh → Prop | leaf => True | node a b => Fit a ∧ Fit b ∧ cmp a b ≠ .lt
theorem fit_join {a b : Sh} (fa : Fit a) (fb : Fit b) : Fit (join a b) := by
  unfold join; split
  · rename_i h; exact ⟨fb, fa, by rw [cmp_swap a b, h]; intro c; cases c⟩
  · rename_i h; exact ⟨fa, fb, h⟩
theorem fit_shape : ∀ a : Th S, Fit (shape a) | st _ => trivial | two u v => fit_join (fit_shape u) (fit_shape v)
/-- less deep is earlier -/
theorem low_first : ∀ {a b}, Fit a → Fit b → high a < high b → cmp a b = .lt
  | leaf, node _ _, _, _, _ => rfl
  | leaf, leaf, _, _, h => absurd h (Nat.lt_irrefl _)
  | node _ _, leaf, _, _, h => absurd h (Nat.not_lt_zero _)
  | node a b, node c d, fa, fb, h => by
    have ha : high b ≤ high a := Nat.le_of_not_lt fun l => fa.2.2 (low_first fa.1 fa.2.1 l)
    have hc : high d ≤ high c := Nat.le_of_not_lt fun l => fb.2.2 (low_first fb.1 fb.2.1 l)
    have h : max (high a) (high b) + 1 < max (high c) (high d) + 1 := h
    have : high a < high c := by rw [Nat.max_eq_left ha, Nat.max_eq_left hc] at h; omega
    show (cmp a c).then (cmp b d) = .lt
    rw [low_first fa.1 fb.1 this]; rfl
termination_by a b => sizeOf a + sizeOf b
theorem high_join (a b : Sh) : high (join a b) = max (high a) (high b) + 1 := by
  unfold join; split
  · show max (high b) (high a) + 1 = _; rw [Nat.max_comm]
  · rfl
theorem high_shape : ∀ a : Th S, high (shape a) = depth a | st _ => rfl | two u v => by show high (join _ _) = max _ _ + 1; rw [high_join, high_shape u, high_shape v]
theorem join_comm (a b : Sh) : join a b = join b a := by
  unfold join; rw [cmp_swap a b]; cases h : cmp a b with
  | lt => rfl
  | gt => rfl
  | eq => have e := cmp_eq h; subst e; rfl
/-! ## The rule -/
/-- act a is earlier than act e -/
def earlier (a e : Act S) : Prop := cmp (shape (two a.1 a.2)) (shape (two e.1 e.2)) = .lt
/-- a can be done now -/
def Ready (N : Net S K) (h : List (Act S)) (a : Act S) : Prop := There h a.1 ∧ There h a.2 ∧ N.other (kind N a.1) (kind N a.2) = true ∧ a ∉ h
def Queue (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => Queue N h ∧ ∀ a, Ready N h a → ¬ earlier a e
/-- **S2 can be tested.** -/
theorem queue_testable (N : Net S K) : Testable (Always (Queue N)) := always_testable _
def rename {S' : Type} (f : S → S') : Th S → Th S' | st s => st (f s) | two u v => two (rename f u) (rename f v)
/-- **It reads no name:** whatever the start things are called, the order of two acts is the same. -/
theorem names_nothing {S' : Type} (f : S → S') (a e : Act S) : earlier (rename f a.1, rename f a.2) (rename f e.1, rename f e.2) ↔ earlier a e := by
  have s : ∀ x : Th S, shape (rename f x) = shape x := fun x => by
    induction x with
    | st s => rfl
    | two u v iu iv => show join _ _ = join _ _; rw [iu, iv]
  show cmp (join _ _) (join _ _) = _ ↔ cmp (join _ _) (join _ _) = _; rw [s, s, s, s]
theorem deep_earlier {a e : Act S} (d : deep a < deep e) : earlier a e := low_first (fit_shape _) (fit_shape _) (by rw [high_shape, high_shape]; exact Nat.succ_lt_succ d)
/-- what is earlier than a done act, and could be done, is done: seen from the makings up -/
theorem no_gap (N : Net S K) {h : List (Act S)} {e : Act S} (q : ∀ a, Ready N h a → ¬ earlier a e) : ∀ (n : Nat) (p v : Th S), deep (p, v) ≤ n → Right N (two p v) → earlier (p, v) e → (p, v) ∈ h := fun n => by
  induction n with
  | zero =>
    intro p v d r o; refine Classical.byContradiction fun m => q (p, v) ⟨?_, ?_, r.2.2, m⟩ o
    · cases p with | st s => trivial | two a b => exact absurd (Nat.le_trans (Nat.le_max_left _ _) d) (by simp [depth])
    · cases v with | st s => trivial | two a b => exact absurd (Nat.le_trans (Nat.le_max_right _ _) d) (by simp [depth])
  | succ n ih =>
    intro p v d r o; refine Classical.byContradiction fun m => ?_
    -- a maker is made by an act that is less deep, so earlier
    have there : ∀ x : Th S, Right N x → depth x ≤ deep (p, v) → There h x := fun x rx dx => by
      cases x with
      | st s => trivial
      | two a b =>
        have l : deep (a, b) < deep (p, v) := dx
        exact ih a b (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le l d)) rx (lt_trans' (deep_earlier l) o)
    exact q (p, v) ⟨there p r.1 (Nat.le_max_left _ _), there v r.2.1 (Nat.le_max_right _ _), r.2.2, m⟩ o
/-- **S2 gives "in step".** -/
theorem queue_is_in_step (N : Net S K) : ∀ {h : List (Act S)}, Queue N h → InStep N h
  | [], _ => trivial
  | _ :: _, q => ⟨queue_is_in_step N q.1, fun p v r d => no_gap N q.2 _ p v (Nat.le_refl _) r (deep_earlier d)⟩
/-- an act of u with one less deep than v is earlier than that of u and v -/
theorem smaller_partner (u v w : Th S) (d : depth w < depth v) : earlier (u, w) (u, v) := by
  have wv : cmp (shape w) (shape v) = .lt := low_first (fit_shape _) (fit_shape _) (by rw [high_shape, high_shape]; exact d)
  show cmp (join (shape u) (shape w)) (join (shape u) (shape v)) = .lt
  generalize shape u = a at *; generalize shape w = b at *; generalize shape v = c at *
  have ng : ¬ (Ordering.gt = Ordering.lt) := by decide
  have ne : ¬ (Ordering.eq = Ordering.lt) := by decide
  unfold join
  cases p : cmp a c with
  | lt =>
    -- v is the later one of its act
    split
    · rw [if_pos rfl]; show (cmp b c).then (cmp a a) = .lt; rw [wv]; rfl
    · rw [if_pos rfl]; show (cmp a c).then (cmp b a) = .lt; rw [p]; rfl
  | eq =>
    have e := cmp_eq p; subst e
    rw [cmp_swap b a, wv]; simp only [Ordering.swap, if_neg ng, if_neg ne]
    show (cmp a a).then (cmp b a) = .lt; rw [cmp_refl, wv]; rfl
  | gt =>
    have ba : cmp b a = .lt := lt_trans' wv (by rw [cmp_swap a c, p]; rfl)
    rw [cmp_swap b a, ba]; simp only [Ordering.swap, if_neg ng]
    show (cmp a a).then (cmp b c) = .lt; rw [cmp_refl, wv]; rfl
theorem earlier_turned {a b : Th S} {e : Act S} : earlier (a, b) e ↔ earlier (b, a) e := by show cmp (join _ _) _ = _ ↔ cmp (join _ _) _ = _; rw [join_comm]
theorem later_turned {a b : Th S} {e : Act S} : earlier e (a, b) ↔ earlier e (b, a) := by show cmp _ (join _ _) = _ ↔ cmp _ (join _ _) = _; rw [join_comm]
/-- **And "own step":** each thing meets the less deep before the deeper. -/
theorem queue_is_own_step (N : Net S K) : ∀ {h : List (Act S)}, Lawful N h → Queue N h → Audit46.OwnStep N h
  | [], _, _ => trivial
  | (u, v) :: h, l, q => by
    have r : Right N (two u v) := lawful_right N l (two u v) (List.mem_cons_self _ _)
    refine ⟨queue_is_own_step N l.1 q.1, fun w rw' => ⟨fun o d => no_gap N q.2 _ u w (Nat.le_refl _) ⟨r.1, rw', o⟩ (smaller_partner u v w d), fun o d => no_gap N q.2 _ v w (Nat.le_refl _) ⟨r.2.1, rw', o⟩ (later_turned.1 (smaller_partner v u w d))⟩⟩
/-- **S1 and S2: all of it,** both orders of each two. Any finite start on any net. -/
theorem queue_is_all (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {W : World (List (Act S))} (i : W.shows []) (l : Always (Lawful N) W) (q : Always (Queue N) W) (g : GoesOn W) : All N W :=
  going_on_is_all N all every i l (fun h w => queue_is_in_step N (q h w)) g
/-! ## It never gets stuck -/
theorem first_of (f : Act S → Sh) : ∀ k : List (Act S), k ≠ [] → ∃ e, e ∈ k ∧ ∀ a, a ∈ k → cmp (f a) (f e) ≠ .lt
  | [], n => absurd rfl n
  | [e], _ => ⟨e, List.mem_cons_self _ _, fun a m => by rw [List.mem_singleton.1 m, cmp_refl]; intro c; cases c⟩
  | b :: c :: k, _ => by
    obtain ⟨e, m, le⟩ := first_of f (c :: k) (fun h => nomatch h)
    cases p : cmp (f b) (f e) with
    | lt =>
      refine ⟨b, List.mem_cons_self _ _, fun a ma => ?_⟩
      rcases List.mem_cons.1 ma with h | h
      · rw [h, cmp_refl]; intro c; cases c
      · intro h'; exact le a h (lt_trans' h' p)
    | eq =>
      refine ⟨e, List.mem_cons_of_mem _ m, fun a ma => ?_⟩
      rcases List.mem_cons.1 ma with h | h
      · rw [h, p]; intro c; cases c
      · exact le a h
    | gt =>
      refine ⟨e, List.mem_cons_of_mem _ m, fun a ma => ?_⟩
      rcases List.mem_cons.1 ma with h | h
      · rw [h, p]; intro c; cases c
      · exact le a h
theorem queue_next (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) (q : Queue N h) : ∃ e, Lawful N (e :: h) ∧ Queue N (e :: h) := by
  classical
  let T : List (Th S) := all.map st ++ h.map fun e => two e.1 e.2
  have mem : ∀ a, There h a ↔ a ∈ T := fun a => by
    constructor
    · intro t; cases a with
      | st s => exact List.mem_append_left _ (List.mem_map.2 ⟨s, every s, rfl⟩)
      | two u v => exact List.mem_append_right _ (List.mem_map.2 ⟨(u, v), t, rfl⟩)
    · intro m; rcases List.mem_append.1 m with m | m
      · obtain ⟨s, _, e⟩ := List.mem_map.1 m; rw [← e]; trivial
      · obtain ⟨f, k, e⟩ := List.mem_map.1 m; rw [← e]; exact k
  let pairs : List (Act S) := T.flatMap fun a => T.map fun b => (a, b)
  let now := pairs.filter fun a => decide (Ready N h a)
  have inn : ∀ a, a ∈ now ↔ Ready N h a := fun a => by
    constructor
    · intro m; exact of_decide_eq_true (List.mem_filter.1 m).2
    · intro r; exact List.mem_filter.2 ⟨List.mem_flatMap.2 ⟨a.1, (mem _).1 r.1, List.mem_map.2 ⟨a.2, (mem _).1 r.2.1, rfl⟩⟩, decide_eq_true r⟩
  have some : now ≠ [] := fun none => by
    -- something is left; the least deep of what is left is ready
    obtain ⟨a, ra, na⟩ := always_left N new xy h
    have left : ∃ n, ∃ p v, Right N (two p v) ∧ (p, v) ∉ h ∧ deep (p, v) = n := by
      cases a with | st s => exact absurd trivial na | two p v => exact ⟨_, p, v, ra, na, rfl⟩
    obtain ⟨n, hn⟩ := left
    obtain ⟨m, ⟨p, v, r, nm, dm⟩, least⟩ := Audit46.least (P := fun n => ∃ p v, Right N (two p v) ∧ (p, v) ∉ h ∧ deep (p, v) = n) n hn
    have there : ∀ x : Th S, Right N x → depth x ≤ deep (p, v) → There h x := fun x rx dx => by
      cases x with
      | st s => trivial
      | two a b => exact Classical.byContradiction fun c => least (deep (a, b)) (by rw [← dm]; exact dx) ⟨a, b, rx, c, rfl⟩
    have := (inn (p, v)).2 ⟨there p r.1 (Nat.le_max_left _ _), there v r.2.1 (Nat.le_max_right _ _), r.2.2, nm⟩
    rw [none] at this; cases this
  obtain ⟨e, me, le⟩ := first_of (fun a => shape (two a.1 a.2)) now some
  have r := (inn e).1 me
  exact ⟨e, ⟨l, r.1, r.2.1, r.2.2.1, r.2.2.2⟩, q, fun a ra => le a ((inn a).2 ra)⟩
/-- **There is a world that keeps S2 and goes on.** -/
theorem queue_world (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (Queue N) W ∧ GoesOn W :=
  let ⟨W, i, o, p, g⟩ := Audit48.run_on (fun h => Lawful N h ∧ Queue N h) ⟨trivial, trivial⟩ (fun _ _ k => ⟨k.1.1, k.2.1⟩) fun h k => queue_next N all every new xy k.1 k.2
  ⟨W, i, o, fun h w => (p h w).1, fun h w => (p h w).2, g⟩
/-- **One x, one y: two acts under S2, and a minus is there,** for any signed words. -/
theorem minus_at_once (C : Closure.Words Audit46.bareNet L) {e f : Act Bool} (l : Lawful Audit46.bareNet [f, e]) (q : Queue Audit46.bareNet [f, e]) : Both.Minus C [f, e] := by
  have i := queue_is_in_step _ q
  have both : (st false, st true) ∈ [f, e] ∧ (st true, st false) ∈ [f, e] := by
    -- the first is of two start things; if the second is not its turned round, that one was earlier
    have h1 := Audit48.first_act l.1 (fun h => nomatch h)
    have other : ∀ p v : Th Bool, e = (p, v) → p = st false ∧ v = st true ∨ p = st true ∧ v = st false → (v, p) ∈ [f, e] := fun p v he hp => by
      refine Classical.byContradiction fun n => ?_
      have nf : f ≠ (v, p) := fun c => n (by rw [c]; exact List.mem_cons_self _ _)
      have ne : (v, p) ∉ [e] := fun m => n (List.mem_cons_of_mem _ m)
      have rd : Ready Audit46.bareNet [e] (v, p) := by rcases hp with ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b <;> exact ⟨trivial, trivial, by decide, ne⟩
      -- f is an act of start things, so it is e or its turned round, or it is deeper
      by_cases d : deep f = 0
      · obtain ⟨a, b⟩ := f
        have da : depth a = 0 := Nat.le_zero.1 (d ▸ Nat.le_max_left _ _); have db : depth b = 0 := Nat.le_zero.1 (d ▸ Nat.le_max_right _ _)
        cases a with
        | two _ _ => cases da
        | st s => cases b with
          | two _ _ => cases db
          | st t =>
            have o := l.2.2.2.1; have ng := l.2.2.2.2
            rcases hp with ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b <;> subst he <;> cases s <;> cases t
            · exact absurd o (by decide)
            · exact ng (List.mem_cons_self _ _)
            · exact nf rfl
            · exact absurd o (by decide)
            · exact absurd o (by decide)
            · exact nf rfl
            · exact ng (List.mem_cons_self _ _)
            · exact absurd o (by decide)
      · refine q.2 (v, p) rd (deep_earlier ?_)
        have : deep (v, p) = 0 := by rcases hp with ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b <;> rfl
        rw [this]; exact Nat.pos_of_ne_zero d
    rcases h1 with m | m
    · have he := (List.mem_singleton.1 m).symm
      exact ⟨List.mem_cons_of_mem _ m, other _ _ he (.inl ⟨rfl, rfl⟩)⟩
    · have he := (List.mem_singleton.1 m).symm
      exact ⟨other _ _ he (.inr ⟨rfl, rfl⟩), List.mem_cons_of_mem _ m⟩
  exact Both.turned C Audit46.bare.1 (u := st false) (v := st true) ⟨trivial, trivial, by decide⟩ both.1 both.2
end Queue
#print axioms Queue.queue_testable
#print axioms Queue.names_nothing
#print axioms Queue.queue_is_in_step
#print axioms Queue.queue_is_own_step
#print axioms Queue.queue_is_all
#print axioms Queue.queue_world
#print axioms Queue.minus_at_once
