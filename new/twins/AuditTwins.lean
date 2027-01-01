/-
AuditTwins.lean -- audit of Twins.lean. Lean 4.15.0, core only. No `sorry`. Imports Twins, Clock.
1. `no_names_any_net`      claim 2 for every net and every group G of renamings of the start items that keep what is other to what: there is a closed reading, with the whole start, the same under G, that holds of each two others one of the twins at least, and both only where some renaming in G makes the two change places. `change_places_both`: there both are forced.
2. `the_choice_is_free`    where each two are taken once: for any two others u, v there is another choice, as good as the first, that takes [v, u] where the first took [u, v], and holds just the same things apart from those that one of these two went into. So the sign of a ring (turn its deepest link) is the choice, and nothing else fixes it.
3. `by_meaning_it_is_all`  claim 3 says more: a closed reading with the start that goes by meanings only, the same for any two others, is ALL that can be made. So no reading by meanings is a part of the whole.
4. `no_past_goes_by_a_clock`  against claim 7: let the acts of the world go by a clock that treats the twins alike (depth: "in step"; size; the level of step 302). Then no record of it holds just what a thing has behind it, if that thing has a made maker. `no_past_is_in_step`. So there what is read does show that it is only a part.
5. `not_a_past`            against claim 7, the other way: [x, y] and [y, x] and no more are no thing's past. So "this is a thing's own past" can be found wrong by what is read.
-/
import Twins
import Clock
namespace AuditTwins
open Audit44 Th Happen OneLine Twins Clock
variable {S K : Type}
/-! ## 1. No names, any net -/
def ren (g : S → S) : Th S → Th S | st s => st (g s) | two u v => two (ren g u) (ren g v)
theorem ren_ren (g h : S → S) : ∀ a, ren g (ren h a) = ren (fun s => g (h s)) a
  | st _ => rfl
  | two u v => by show two _ _ = two _ _; rw [ren_ren g h u, ren_ren g h v]
theorem ren_id {g : S → S} (e : ∀ s, g s = s) : ∀ a, ren g a = a
  | st s => by show st (g s) = _; rw [e]
  | two u v => by show two _ _ = _; rw [ren_id e u, ren_id e v]
/-- a group of renamings that keep every comparison -/
structure Names (N : Net S K) (G : (S → S) → Prop) : Prop where
  one : G fun s => s
  both : ∀ g h, G g → G h → G fun s => g (h s)
  undo : ∀ g, G g → ∃ h, G h ∧ ∀ s, h (g s) = s
  keeps : ∀ g, G g → ∀ u v, N.other (kind N (ren g u)) (kind N (ren g v)) = N.other (kind N u) (kind N v)
/-- where a renaming makes u and v change places, both twins are held or none -/
theorem change_places_both {P : Th S → Prop} {g : S → S} (even : ∀ a, P a → P (ren g a)) {u v : Th S} (uv : ren g u = v) (vu : ren g v = u) (p : P (two u v)) : P (two v u) := by
  have := even _ p; rw [show ren g (two u v) = two (ren g u) (ren g v) from rfl, uv, vu] at this; exact this
/-- **No names, any net: nothing more is forced.** -/
theorem no_names_any_net (N : Net S K) {G : (S → S) → Prop} (n : Names N G) : ∃ P : Th S → Prop, Closed P ∧ (∀ a, P a → Right N a) ∧ (∀ s, P (st s)) ∧ (∀ g, G g → ∀ a, P a → P (ren g a)) ∧
    ∀ u v, P u → P v → N.other (kind N u) (kind N v) = true → (P (two u v) ∨ P (two v u)) ∧ (P (two u v) ∧ P (two v u) → ∃ g, G g ∧ ren g u = v ∧ ren g v = u) := by
  let orb : Th S → Th S → Act S → Prop := fun u v e => ∃ g, G g ∧ (e = (ren g u, ren g v) ∨ e = (ren g v, ren g u))
  have flip : ∀ u v, orb u v = orb v u := fun u v => funext fun e => propext ⟨fun ⟨g, a, b⟩ => ⟨g, a, b.symm⟩, fun ⟨g, a, b⟩ => ⟨g, a, b.symm⟩⟩
  have back : ∀ g, G g → ∃ h, G h ∧ ∀ a, ren h (ren g a) = a := fun g a => by
    obtain ⟨h, b, c⟩ := n.undo g a; exact ⟨h, b, fun a => by rw [ren_ren]; exact ren_id c a⟩
  have moved : ∀ k, G k → ∀ u v, orb (ren k u) (ren k v) = orb u v := fun k gk u v => funext fun e => propext ⟨fun ⟨g, a, b⟩ => ⟨_, n.both g k a gk, by rw [ren_ren, ren_ren] at b; exact b⟩, fun ⟨g, a, b⟩ => by
    obtain ⟨h, c, d⟩ := back k gk
    have un : ∀ a, ren (fun s => g (h s)) (ren k a) = ren g a := fun a => by rw [← ren_ren g h, d]
    exact ⟨_, n.both g h a c, by rw [un, un]; exact b⟩⟩
  let c : Th S → Th S → Act S := fun u v => Classical.epsilon (h := ⟨(u, v)⟩) (orb u v)
  have is : ∀ u v, orb u v (c u v) := fun u v => Classical.epsilon_spec (p := orb u v) ⟨(u, v), _, n.one, .inl (by rw [ren_id (fun _ => rfl), ren_id (fun _ => rfl)])⟩
  have ct : ∀ u v, c u v = c v u := fun u v => by show Classical.epsilon (h := _) (orb u v) = Classical.epsilon (h := _) (orb v u); rw [flip u v]
  have cm : ∀ k, G k → ∀ u v, c (ren k u) (ren k v) = c u v := fun k gk u v => by show Classical.epsilon (h := _) (orb (ren k u) (ren k v)) = Classical.epsilon (h := _) (orb u v); rw [moved k gk u v]
  let sel : Th S → Th S → Prop := fun u v => ∃ g, G g ∧ c u v = (ren g u, ren g v)
  refine ⟨Pick N sel, fun u v p => ⟨p.1, p.2.1⟩, pick_right N sel, fun _ => trivial, fun k gk a => ?_, fun u v pu pv o => ⟨?_, fun ⟨a, b⟩ => ?_⟩⟩
  · induction a with
    | st s => exact fun _ => trivial
    | two u v iu iv =>
      intro p; obtain ⟨g, a, b⟩ := p.2.2.2; obtain ⟨h, e, d⟩ := back k gk
      have un : ∀ a, ren (fun s => g (h s)) (ren k a) = ren g a := fun a => by rw [← ren_ren g h, d]
      exact ⟨iu p.1, iv p.2.1, by rw [n.keeps k gk]; exact p.2.2.1, _, n.both g h a e, by rw [cm k gk, un, un]; exact b⟩
  · have o' : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact o
    obtain ⟨g, a, b⟩ := is u v
    rcases b with b | b
    · exact .inl ⟨pu, pv, o, g, a, b⟩
    · exact .inr ⟨pv, pu, o', g, a, by rw [ct v u]; exact b⟩
  · obtain ⟨g, gg, e⟩ := a.2.2.2; obtain ⟨k, gk, e'⟩ := b.2.2.2
    rw [ct v u, e] at e'
    have e1 : ren g u = ren k v := congrArg Prod.fst e'; have e2 : ren g v = ren k u := congrArg Prod.snd e'
    obtain ⟨h, gh, d⟩ := back k gk
    exact ⟨_, n.both h g gh gg, by rw [← ren_ren, e1, d], by rw [← ren_ren, e2, d]⟩
/-! ## 2. The choice is free -/
/-- the same choice, but for these two -/
def but (sel : Th S → Th S → Prop) (u v : Th S) : Th S → Th S → Prop := fun p q => (((p = u ∧ q = v) ∨ (p = v ∧ q = u)) ∧ ¬ sel p q) ∨ (¬ ((p = u ∧ q = v) ∨ (p = v ∧ q = u)) ∧ sel p q)
theorem but_just_one (N : Net S K) {sel : Th S → Th S → Prop} (j : ∀ p q, N.other (kind N p) (kind N q) = true → (sel p q ↔ ¬ sel q p)) (u v : Th S) : ∀ p q, N.other (kind N p) (kind N q) = true → (but sel u v p q ↔ ¬ but sel u v q p) := fun p q o => by
  have h := j p q o
  have sw : ((p = u ∧ q = v) ∨ (p = v ∧ q = u)) ↔ ((q = u ∧ p = v) ∨ (q = v ∧ p = u)) := ⟨fun a => a.elim (fun b => .inr ⟨b.2, b.1⟩) fun b => .inl ⟨b.2, b.1⟩, fun a => a.elim (fun b => .inr ⟨b.2, b.1⟩) fun b => .inl ⟨b.2, b.1⟩⟩
  unfold but; rw [← sw]
  rcases Classical.em ((p = u ∧ q = v) ∨ (p = v ∧ q = u)) with c | c <;> rcases Classical.em (sel q p) with d | d <;> simp [c, d, h]
theorem but_elsewhere (N : Net S K) (sel : Th S → Th S → Prop) (u v : Th S) : ∀ a, (u, v) ∉ into a → (v, u) ∉ into a → (Pick N (but sel u v) a ↔ Pick N sel a) := fun a => by
  induction a with
  | st s => exact fun _ _ => Iff.rfl
  | two p q ip iq =>
    intro n m
    have np := ip (fun h => n (List.mem_cons_of_mem _ (List.mem_append_left _ h))) fun h => m (List.mem_cons_of_mem _ (List.mem_append_left _ h))
    have nq := iq (fun h => n (List.mem_cons_of_mem _ (List.mem_append_right _ h))) fun h => m (List.mem_cons_of_mem _ (List.mem_append_right _ h))
    have c : ¬ ((p = u ∧ q = v) ∨ (p = v ∧ q = u)) := fun h => h.elim (fun h => n (by rw [← h.1, ← h.2]; exact List.mem_cons_self _ _)) fun h => m (by rw [← h.1, ← h.2]; exact List.mem_cons_self _ _)
    show (_ ∧ _ ∧ _ ∧ but sel u v p q) ↔ (_ ∧ _ ∧ _ ∧ sel p q)
    have : but sel u v p q ↔ sel p q := by unfold but; simp [c]
    rw [np, nq, this]
theorem not_in_own_makers (u v : Th S) : (u, v) ∉ into u ∧ (v, u) ∉ into u ∧ (u, v) ∉ into v ∧ (v, u) ∉ into v :=
  ⟨fun h => absurd (Own.less_deep u _ h) (Nat.not_lt.2 (Nat.le_max_left _ _)), fun h => absurd (Own.less_deep u _ h) (Nat.not_lt.2 (Nat.le_max_right _ _)), fun h => absurd (Own.less_deep v _ h) (Nat.not_lt.2 (Nat.le_max_right _ _)), fun h => absurd (Own.less_deep v _ h) (Nat.not_lt.2 (Nat.le_max_left _ _))⟩
/-- **Either twin, by another choice just as good.** -/
theorem the_choice_is_free (N : Net S K) {sel : Th S → Th S → Prop} (j : ∀ p q, N.other (kind N p) (kind N q) = true → (sel p q ↔ ¬ sel q p)) {u v : Th S} (held : Pick N sel (two u v)) :
    ∃ sel' : Th S → Th S → Prop, (∀ p q, N.other (kind N p) (kind N q) = true → (sel' p q ↔ ¬ sel' q p)) ∧ Pick N sel' (two v u) ∧ ¬ Pick N sel' (two u v) ∧ ∀ a, (u, v) ∉ into a → (v, u) ∉ into a → (Pick N sel' a ↔ Pick N sel a) := by
  have b := but_just_one N j u v; have e := but_elsewhere N sel u v; have m := not_in_own_makers u v
  have o : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact held.2.2.1
  have s : but sel u v v u := .inl ⟨.inr ⟨rfl, rfl⟩, fun h => (j v u o).1 h held.2.2.2⟩
  exact ⟨but sel u v, b, ⟨(e v m.2.2.1 m.2.2.2).2 held.2.1, (e u m.1 m.2.1).2 held.1, o, s⟩, fun h => (b v u o).1 s h.2.2.2, e⟩
/-! ## 3. By meanings it is all -/
theorem by_meaning_it_is_all (N : Net S K) {P : Th S → Prop} (c : Closed P) (start : ∀ s, P (st s)) (right : ∀ a, P a → Right N a) (does : K → K → Prop) (same : ∀ j k j' k', N.other j k = true → N.other j' k' = true → does j k → does j' k')
    (by_it : ∀ u v, P u → P v → N.other (kind N u) (kind N v) = true → (P (two u v) ↔ does (kind N u) (kind N v))) {p q : Th S} (made : P (two p q)) : ∀ a, P a ↔ Right N a := fun a =>
  ⟨right a, by
    induction a with
    | st s => exact fun _ => start s
    | two u v iu iv => exact fun r => (by_meaning_all_twins N c right does same by_it made u v (iu r.1) (iv r.2.1) r.2.2).1⟩
/-! ## 4. A past shows that it is a part, where the acts go by a clock -/
theorem part_less {f : Th S → Nat} (c : IsClock f) : ∀ a e, e ∈ into a → two e.1 e.2 = a ∨ f (two e.1 e.2) < f a := fun a => by
  induction a with
  | st s => exact fun _ m => nomatch m
  | two u v iu iv =>
    intro e m; have k := c u v
    rcases List.mem_cons.1 m with q | q
    · exact .inl (by rw [q])
    · rcases List.mem_append.1 q with q | q
      · rcases iu e q with x | x
        · exact .inr (by rw [x]; exact k.1)
        · exact .inr (Nat.lt_trans x k.1)
      · rcases iv e q with x | x
        · exact .inr (by rw [x]; exact k.2)
        · exact .inr (Nat.lt_trans x k.2)
/-- m = [p, q] and w are the two makers of z, and w is a start item or comes no later than m -/
theorem twin_is_missing (N : Net S K) {f : Th S → Nat} (c : IsClock f) (sym : ∀ u v, f (two u v) = f (two v u)) {p q w : Th S} (rm : Right N (two p q)) (o : N.other (kind N (two p q)) (kind N w) = true) (late : into w = [] ∨ f w ≤ f (two p q)) :
    (q, p) ∉ into (two p q) ∧ (q, p) ∉ into w := by
  have ne : ¬ two q p = two p q := fun e => by injection e with e1 _; have := rm.2.2; rw [e1, N.self] at this; cases this
  refine ⟨fun m => ?_, fun m => ?_⟩
  · rcases part_less c _ _ m with x | x
    · exact ne x
    · exact absurd x (by show ¬ f (two q p) < f (two p q); rw [sym q p]; exact Nat.lt_irrefl _)
  · rcases late with l | l
    · rw [l] at m; cases m
    · rcases part_less c _ _ m with x | x
      · have x' : two q p = w := x
        rw [← x'] at o; have k : kind N (two q p) = kind N (two p q) := N.swap _ _
        rw [k, N.self] at o; cases o
      · exact absurd (Nat.lt_of_lt_of_le x l) (by show ¬ f (two q p) < f (two p q); rw [sym q p]; exact Nat.lt_irrefl _)
/-- **No record of a world that goes by such a clock is a thing's past.** -/
theorem no_past_goes_by_a_clock (N : Net S K) {f : Th S → Nat} (c : IsClock f) (sym : ∀ u v, f (two u v) = f (two v u)) {u v : Th S} (r : Right N (two u v)) (deep : into u ≠ [] ∨ into v ≠ []) {h : List (Act S)} (b : By N f h) : ¬ ∀ p q, (p, q) ∈ h ↔ (p, q) ∈ into (two u v) := fun same => by
  obtain ⟨k, g, e⟩ := List.append_of_mem ((same u v).2 (List.mem_cons_self _ _))
  have bg : By N f ((u, v) :: g) := by_part N f (k := k) (by rw [← e]; exact b)
  have low : ∀ p q, Right N (two p q) → f (two p q) < f (two u v) → (p, q) ∈ into (two u v) := fun p q rp lt => (same p q).1 (by rw [e]; exact List.mem_append_right _ (List.mem_cons_of_mem _ (bg.2 p q rp lt)))
  have o' : N.other (kind N v) (kind N u) = true := by rw [N.back]; exact r.2.2
  have k := c u v
  have left : ∀ p q, u = two p q → (into v = [] ∨ f v ≤ f u) → False := fun p q eu l => by
    subst eu
    have t := twin_is_missing N c sym r.1 r.2.2 l
    have rt : Right N (two q p) := ⟨r.1.2.1, r.1.1, by rw [N.back]; exact r.1.2.2⟩
    have lt : f (two q p) < f (two (two p q) v) := by rw [sym q p]; exact k.1
    rcases List.mem_cons.1 (low q p rt lt) with m | m
    · have e : two q p = two (two p q) v := by injection m with m1 m2; rw [← m1, ← m2]
      rw [e] at lt; exact Nat.lt_irrefl _ lt
    · exact (List.mem_append.1 m).elim t.1 t.2
  have right : ∀ p q, v = two p q → (into u = [] ∨ f u ≤ f v) → False := fun p q ev l => by
    subst ev
    have t := twin_is_missing N c sym r.2.1 o' l
    have rt : Right N (two q p) := ⟨r.2.1.2.1, r.2.1.1, by rw [N.back]; exact r.2.1.2.2⟩
    have lt : f (two q p) < f (two u (two p q)) := by rw [sym q p]; exact k.2
    rcases List.mem_cons.1 (low q p rt lt) with m | m
    · have e : two q p = two u (two p q) := by injection m with m1 m2; rw [← m1, ← m2]
      rw [e] at lt; exact Nat.lt_irrefl _ lt
    · exact (List.mem_append.1 m).elim t.2 t.1
  cases u with
  | st s => cases v with
    | st s' => exact deep.elim (fun x => x rfl) fun x => x rfl
    | two p q => exact right p q rfl (.inl rfl)
  | two p q => cases v with
    | st s' => exact left p q rfl (.inl rfl)
    | two p' q' => exact (Nat.le_total (f (two p' q')) (f (two p q))).elim (fun l => left p q rfl (.inr l)) fun l => right p' q' rfl (.inr l)
/-- for "in step" -/
theorem no_past_is_in_step (N : Net S K) {u v : Th S} (r : Right N (two u v)) (deep : into u ≠ [] ∨ into v ≠ []) {h : List (Act S)} (b : InStep N h) : ¬ ∀ p q, (p, q) ∈ h ↔ (p, q) ∈ into (two u v) :=
  no_past_goes_by_a_clock N depth_is_a_clock (fun u v => by show max _ _ + 1 = max _ _ + 1; rw [Nat.max_comm]) r deep ((by_depth_is_in_step N h).2 b)
/-! ## 5. What is no past -/
theorem not_a_past {x y : Th S} (ne : x ≠ y) : ¬ ∃ z : Th S, (x, y) ∈ into z ∧ (y, x) ∈ into z ∧ ∀ e, e ∈ into z → e = (x, y) ∨ e = (y, x) := fun ⟨z, a, b, c⟩ => by
  cases z with
  | st s => cases a
  | two u v =>
    have m := not_in_own_makers x y
    rcases c (u, v) (List.mem_cons_self _ _) with q | q
    · injection q with q1 q2; subst q1; subst q2
      rcases List.mem_cons.1 b with w | w
      · exact ne (congrArg Prod.fst w).symm
      · exact (List.mem_append.1 w).elim m.2.1 m.2.2.2
    · injection q with q1 q2; subst q1; subst q2
      rcases List.mem_cons.1 a with w | w
      · exact ne (congrArg Prod.fst w)
      · exact (List.mem_append.1 w).elim m.2.2.1 m.1
end AuditTwins
#print axioms AuditTwins.no_names_any_net
#print axioms AuditTwins.change_places_both
#print axioms AuditTwins.the_choice_is_free
#print axioms AuditTwins.by_meaning_it_is_all
#print axioms AuditTwins.no_past_goes_by_a_clock
#print axioms AuditTwins.no_past_is_in_step
#print axioms AuditTwins.not_a_past
