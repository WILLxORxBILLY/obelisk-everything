/-
Closure.lean -- primitive closure: what one positive encounter gives for occurrence, origin and sign, and what it does not. Lean 4.15.0, core only. No `sorry`. Imports Audit46 (round 46).
Things are made by acts of two others; the makers stay (`Happen`). `told`: what one who compares is told along the way.
Two different orders are in play. Inside one making: [u, v] or [v, u] (1 to 5, 9, 11). Two acts on one x: a then v, or v then a (6 to 8). See `Audit47` for what separates them.
1. `lawful_turn`             turn any makings round, [u, v] to [v, u], in a whole world: it stays lawful, and all that is told stays the same (`told_turn`).
2. `change_places`, `the_other_way`, `sign_turn`  literal signed words: [v, u] is minus [u, v], and each making turned round is one minus.
3. `no_sign_without_asking`  about the order inside a making: under any law that treats the two makers alike, each lawful world has another beside it: told the same, going on if it does, with a given act the other way round and the other sign. `meanings_do_not_ask`: a law that looks at meanings, and at the two alike, does not ask. A law with a target and an actor does (`Audit47.a_role_asks`).
4. `four_worlds`             sign and progress do not help one another: both signs stand in a world that goes on, and in one that stops.
5. `both_orders_is_all`      both orders of each act come, and stay, just when "all of it" is made. `two_lines`: in the bare frame "it goes on" and each thing in its own step are enough. (That rule asks who was first; `Audit47.both_step_enough` has one that does not.)
6. `one_or_the_other`        two orders, routed side by side and recombined (both supplied): what is left over, if it is left alone, tells the order, or the recombining shows the sign. Just one of the two. `no_recombining_helps`. Who acted may be kept (`Audit47.who_acted_may_be_kept`); if the left-over is recombined too, the sign shows (`Audit47.recombined_too`).
7. `makers_stay`             where makers stay, what is left over always tells. For two acts native words have no minus to show there: if both orders are allowed they are equal (`Audit47.two_orders_no_minus`). For three acts they can have one (`ThreeHits.one_way_or_the_other`, step 282).
8. `the_gate_tells`, `the_gate_hides`  the gate of the rank-eight square (Origin 59): the displaced values differ, since the actors differ; the bit that picks the next actor makes the witness read it. So if the two acts are supplied sum-lifts, their minus is hidden while the displaced value is held and left alone. `after_a_lap`: after a lap nothing is left that tells.
9. `needs_no_reference`      the sign between two things needs no reference just when each start item went into both alike, by twos. `words`: such signed words are there for every finite start on any net.
10. `what_pairs_make`, `never_both`  two pairs: what they make is other just when an odd number of the four cross comparisons is; where all four are, what they make is silent. That the sum-lifts x + y and z + w have one common minus just there is from the contact proof, not from this file.
11. `any_run_of_signs`       what is lived through may have any run of signs, while all that is told is the same.
`Words` allows a minus that is nothing; "the other sign" says something for words like `words`, where it is something (`minus_is_something`).
Not new: the sign is in the record and needs no choice (chain step 100, `TheRecordHoldsTheSign.lean`, for one chart beside another); an item never tells it (104); which-way records against interference (Wootters and Zurek 1979).
-/
import Audit46
namespace Closure
open Audit44 Th Happen
variable {S K : Type}
/-! ## 1. Turning makings round -/
/-- turn round the makings that T picks: [u, v] becomes [v, u], all the way down -/
def turn (T : Th S → Th S → Bool) : Th S → Th S | st s => st s | two u v => if T u v then two (turn T v) (turn T u) else two (turn T u) (turn T v)
def turnAct (T : Th S → Th S → Bool) (e : Act S) : Act S := if T e.1 e.2 then (turn T e.2, turn T e.1) else (turn T e.1, turn T e.2)
theorem turn_two (T : Th S → Th S → Bool) (u v : Th S) : turn T (two u v) = two (turnAct T (u, v)).1 (turnAct T (u, v)).2 := by
  unfold turn turnAct; split <;> rfl
theorem kind_turn (N : Net S K) (T : Th S → Th S → Bool) (a : Th S) : kind N (turn T a) = kind N a := by
  induction a with
  | st s => rfl
  | two u v iu iv =>
    unfold turn; split
    · show N.plus (kind N (turn T v)) (kind N (turn T u)) = N.plus _ _; rw [iu, iv, N.swap]
    · show N.plus (kind N (turn T u)) (kind N (turn T v)) = N.plus _ _; rw [iu, iv]
theorem right_turn (N : Net S K) (T : Th S → Th S → Bool) {a : Th S} (r : Right N a) : Right N (turn T a) := by
  induction a with
  | st s => trivial
  | two u v iu iv =>
    unfold turn; split
    · exact ⟨iv r.2.1, iu r.1, by rw [kind_turn, kind_turn, N.back]; exact r.2.2⟩
    · exact ⟨iu r.1, iv r.2.1, by rw [kind_turn, kind_turn]; exact r.2.2⟩
theorem turn_inj {T : Th S → Th S → Bool} (sy : ∀ u v, T u v = T v u) {a : Th S} : ∀ {b}, turn T a = turn T b → a = b := by
  induction a with
  | st s => intro b e; cases b with
    | st t => exact e
    | two u v => unfold turn at e; split at e <;> cases e
  | two u v iu iv =>
    intro b e; cases b with
    | st t => unfold turn at e; split at e <;> cases e
    | two p q =>
      unfold turn at e
      cases h1 : T u v <;> cases h2 : T p q <;> simp only [h1, h2, if_true, if_false, Bool.false_eq_true] at e <;> injection e with e1 e2
      · rw [iu e1, iv e2]
      · have a1 := iu e1; have a2 := iv e2; subst a1; subst a2; rw [sy, h2] at h1; cases h1
      · have a1 := iv e1; have a2 := iu e2; subst a1; subst a2; rw [sy, h2] at h1; cases h1
      · rw [iv e1, iu e2]
theorem act_inj {T : Th S → Th S → Bool} (sy : ∀ u v, T u v = T v u) {e f : Act S} (h : turnAct T e = turnAct T f) : e = f := by
  have : turn T (two e.1 e.2) = turn T (two f.1 f.2) := by rw [turn_two, turn_two]; exact congrArg (fun e : Act S => two e.1 e.2) h
  have := turn_inj sy this; injection this with a b; exact Prod.ext a b
theorem there_turn (T : Th S → Th S → Bool) {h : List (Act S)} {a : Th S} (t : There h a) : There (h.map (turnAct T)) (turn T a) := by
  cases a with
  | st s => trivial
  | two u v => rw [turn_two]; exact List.mem_map.2 ⟨(u, v), t, rfl⟩
theorem lawful_cons (N : Net S K) (e : Act S) (h : List (Act S)) : Lawful N (e :: h) ↔ Lawful N h ∧ There h e.1 ∧ There h e.2 ∧ N.other (kind N e.1) (kind N e.2) = true ∧ e ∉ h := by cases e; exact Iff.rfl
/-- **Turned round, a lawful record is lawful.** -/
theorem lawful_turn (N : Net S K) {T : Th S → Th S → Bool} (sy : ∀ u v, T u v = T v u) {h : List (Act S)} (l : Lawful N h) : Lawful N (h.map (turnAct T)) := by
  induction h with
  | nil => trivial
  | cons e h ih =>
    obtain ⟨l, tu, tv, o, n⟩ := (lawful_cons N e h).1 l
    have n' : turnAct T e ∉ h.map (turnAct T) := fun m => by obtain ⟨f, mf, q⟩ := List.mem_map.1 m; exact n (act_inj sy q ▸ mf)
    refine (lawful_cons N _ _).2 ⟨ih l, ?_⟩
    have a := there_turn T tu; have b := there_turn T tv
    unfold turnAct at n' ⊢
    cases h1 : T e.1 e.2 <;> simp only [h1, if_true, if_false, Bool.false_eq_true] at n' ⊢
    · exact ⟨a, b, by rw [kind_turn, kind_turn]; exact o, n'⟩
    · exact ⟨b, a, by rw [kind_turn, kind_turn, N.back]; exact o, n'⟩
/-- the world with every record turned round -/
def turned (T : Th S → Th S → Bool) (W : World (List (Act S))) : World (List (Act S)) where
  shows := fun g => ∃ h, W.shows h ∧ g = h.map (turnAct T)
  down := fun {a b} s ⟨h, w, e⟩ => by
    obtain ⟨k, q⟩ := s; rw [e] at q
    obtain ⟨h1, h2, e1, _, e3⟩ := List.map_eq_append_iff.1 q.symm
    exact ⟨h2, W.down ⟨h1, e1.symm⟩ w, e3.symm⟩
/-- what one who compares can be told along the way: what the start items mean, and what each made thing means, in the order in which they came -/
def told (N : Net S K) (all : List S) (h : List (Act S)) : List K := all.map N.k ++ h.map fun e => kind N (two e.1 e.2)
theorem told_turn (N : Net S K) (T : Th S → Th S → Bool) (all : List S) (h : List (Act S)) : told N all (h.map (turnAct T)) = told N all h := by
  unfold told; rw [List.map_map]; refine congrArg (_ ++ ·) (List.map_congr_left fun e _ => ?_)
  show kind N (two (turnAct T e).1 (turnAct T e).2) = _
  have := turn_two T e.1 e.2; rw [← this, kind_turn]
theorem goes_on_turn (T : Th S → Th S → Bool) {W : World (List (Act S))} (g : GoesOn W) : GoesOn (turned T W) := fun _ ⟨h, w, e⟩ => by
  obtain ⟨f, wf⟩ := g h w; exact ⟨turnAct T f, f :: h, wf, by rw [e]; rfl⟩
theorem one_turn (T : Th S → Th S → Bool) {W : World (List (Act S))} (one : One W) : One (turned T W) := fun _ _ ⟨h, w, e⟩ ⟨k, v, f⟩ => by
  rw [e, f]; exact (one h k w v).imp (fun ⟨p, q⟩ => ⟨p.map (turnAct T), by rw [← q, List.map_append]⟩) (fun ⟨p, q⟩ => ⟨p.map (turnAct T), by rw [← q, List.map_append]⟩)
/-! ## 2. The sign -/
/-- literal words: an associative product, a minus that pulls out, and start items that change places up to the minus that the comparison says -/
structure Words (N : Net S K) (L : Type) where
  mul : L → L → L
  neg : L → L
  g : S → L
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  two_neg : ∀ a, neg (neg a) = a
  left : ∀ a b, mul (neg a) b = neg (mul a b)
  right : ∀ a b, mul a (neg b) = neg (mul a b)
  swap : ∀ s t, mul (g s) (g t) = if N.other (N.k s) (N.k t) then neg (mul (g t) (g s)) else mul (g t) (g s)
variable {L : Type}
/-- minus, or not -/
def pm {N : Net S K} (C : Words N L) (b : Bool) (a : L) : L := if b then C.neg a else a
theorem pm_pm {N : Net S K} (C : Words N L) (b c : Bool) (a : L) : pm C b (pm C c a) = pm C (xor b c) a := by cases b <;> cases c <;> simp [pm, C.two_neg]
theorem mul_pm {N : Net S K} (C : Words N L) (b : Bool) (a d : L) : C.mul a (pm C b d) = pm C b (C.mul a d) := by cases b <;> simp [pm, C.right]
theorem pm_mul {N : Net S K} (C : Words N L) (b : Bool) (a d : L) : C.mul (pm C b a) d = pm C b (C.mul a d) := by cases b <;> simp [pm, C.left]
def lit {N : Net S K} (C : Words N L) : Th S → L | st s => C.g s | two u v => C.mul (lit C u) (lit C v)
/-- comparing adds up -/
abbrev Adds (N : Net S K) : Prop := Audit46.Adds N
/-- **Two things change places up to just the minus that the comparison says.** -/
theorem change_places {N : Net S K} (C : Words N L) (add : Adds N) : ∀ {a b : Th S}, Right N a → Right N b → C.mul (lit C a) (lit C b) = pm C (N.other (kind N a) (kind N b)) (C.mul (lit C b) (lit C a)) := by
  have start : ∀ (s : S) {b : Th S}, Right N b → C.mul (C.g s) (lit C b) = pm C (N.other (N.k s) (kind N b)) (C.mul (lit C b) (C.g s)) := fun s b => by
    induction b with
    | st t => exact fun _ => C.swap s t
    | two u v iu iv =>
      intro r
      show C.mul (C.g s) (C.mul (lit C u) (lit C v)) = pm C (N.other (N.k s) (N.plus (kind N u) (kind N v))) (C.mul (C.mul (lit C u) (lit C v)) (C.g s))
      rw [← C.assoc, iu r.1, pm_mul, C.assoc, iv r.2.1, mul_pm, pm_pm, ← C.assoc, add _ _ _ r.2.2]
  intro a; induction a with
  | st s => exact fun _ rb => start s rb
  | two u v iu iv =>
    intro b r rb
    show C.mul (C.mul (lit C u) (lit C v)) (lit C b) = pm C (N.other (N.plus (kind N u) (kind N v)) (kind N b)) (C.mul (lit C b) (C.mul (lit C u) (lit C v)))
    rw [C.assoc, iv r.2.1 rb, mul_pm, ← C.assoc, iu r.1 rb, pm_mul, pm_pm, C.assoc, N.back (N.plus _ _), add _ _ _ r.2.2, N.back (kind N b) (kind N u), N.back (kind N b) (kind N v), Bool.xor_comm]
/-- **[v, u] is minus [u, v].** -/
theorem the_other_way {N : Net S K} (C : Words N L) (add : Adds N) {u v : Th S} (r : Right N (two u v)) : lit C (two v u) = C.neg (lit C (two u v)) := by
  have := change_places C add r.2.1 r.1; rw [N.back, r.2.2] at this; exact this
/-- how many makings of a are turned round, odd or even -/
def odd (T : Th S → Th S → Bool) : Th S → Bool | st _ => false | two u v => xor (xor (odd T u) (odd T v)) (T u v)
/-- **Each making turned round is one minus.** -/
theorem sign_turn {N : Net S K} (C : Words N L) (add : Adds N) (T : Th S → Th S → Bool) {a : Th S} (r : Right N a) : lit C (turn T a) = pm C (odd T a) (lit C a) := by
  induction a with
  | st s => rfl
  | two u v iu iv =>
    unfold turn odd
    cases h : T u v <;> simp only [if_true, if_false, Bool.false_eq_true]
    · show C.mul (lit C (turn T u)) (lit C (turn T v)) = _
      rw [iu r.1, iv r.2.1, pm_mul, mul_pm, pm_pm, Bool.xor_false]; rfl
    · show C.mul (lit C (turn T v)) (lit C (turn T u)) = _
      have e := change_places C add r.2.1 r.1; rw [N.back, r.2.2] at e
      rw [iu r.1, iv r.2.1, pm_mul, mul_pm, pm_pm, e, pm_pm, Bool.xor_comm (odd T v)]; rfl
/-! ## 3. A law that does not ask who was first -/
/-- the law says the same if makings are turned round, in the record and in the act -/
def NotAsking (may : List (Act S) → Act S → Prop) : Prop := ∀ T : Th S → Th S → Bool, (∀ u v, T u v = T v u) → ∀ h e, may h e → may (h.map (turnAct T)) (turnAct T e)
def Obeys (may : List (Act S) → Act S → Prop) (W : World (List (Act S))) : Prop := ∀ e h, W.shows (e :: h) → may h e
open Classical in
/-- only u with v, either way round -/
noncomputable def just (u v : Th S) : Th S → Th S → Bool := fun p q => decide ((p = u ∧ q = v) ∨ (p = v ∧ q = u))
open Classical in
theorem just_sym (u v p q : Th S) : just u v p q = just u v q p := by
  unfold just; refine decide_eq_decide.2 ⟨fun h => h.elim (fun a => .inr ⟨a.2, a.1⟩) fun a => .inl ⟨a.2, a.1⟩, fun h => h.elim (fun a => .inr ⟨a.2, a.1⟩) fun a => .inl ⟨a.2, a.1⟩⟩
open Classical in
theorem small (u v : Th S) {a : Th S} (l : makings a ≤ makings u + makings v) : turn (just u v) a = a := by
  induction a with
  | st s => rfl
  | two p q ip iq =>
    have l : makings p + makings q + 1 ≤ makings u + makings v := l
    have n : just u v p q = false := decide_eq_false fun h => by rcases h with ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b <;> omega
    unfold turn; rw [n, if_neg Bool.false_ne_true, ip (by omega), iq (by omega)]
open Classical in
theorem just_act (u v : Th S) : turnAct (just u v) (u, v) = (v, u) := by
  have y : just u v u v = true := decide_eq_true (.inl ⟨rfl, rfl⟩)
  unfold turnAct; rw [if_pos y]; show (turn _ v, turn _ u) = _; rw [small u v (Nat.le_add_left _ _), small u v (Nat.le_add_right _ _)]
/-- **No sign without asking who was first.** A lawful world that obeys such a law, and any act in it. Then there is another: lawful, it obeys the law, each record in it is told just as the one it comes from, it goes on if the first does; and there the act is the other way round, with the other sign. -/
theorem no_sign_without_asking {N : Net S K} (C : Words N L) (add : Adds N) (all : List S) {may : List (Act S) → Act S → Prop} (na : NotAsking may) {W : World (List (Act S))} (l : Always (Lawful N) W) (ob : Obeys may W) {h : List (Act S)} (w : W.shows h) {u v : Th S} (m : (u, v) ∈ h) :
    ∃ (W' : World (List (Act S))) (f : List (Act S) → List (Act S)), Always (Lawful N) W' ∧ Obeys may W' ∧ (∀ g, W'.shows g ↔ ∃ k, W.shows k ∧ g = f k) ∧ (∀ k, (f k).length = k.length ∧ told N all (f k) = told N all k) ∧ (GoesOn W → GoesOn W') ∧ (v, u) ∈ f h ∧ lit C (two v u) = C.neg (lit C (two u v)) := by
  refine ⟨turned (just u v) W, List.map (turnAct (just u v)), ?_, ?_, fun _ => Iff.rfl, fun k => ⟨List.length_map _ _, told_turn N _ all k⟩, goes_on_turn _, List.mem_map.2 ⟨_, m, just_act u v⟩, the_other_way C add (lawful_right N (l h w) (two u v) m)⟩
  · rintro _ ⟨k, wk, e⟩; rw [e]; exact lawful_turn N (just_sym u v) (l k wk)
  · rintro e g ⟨k, wk, q⟩; cases k with
    | nil => cases q
    | cons f k => injection q with q1 q2; rw [q1, q2]; exact na _ (just_sym u v) _ _ (ob f k wk)
/-- A law that looks at meanings only, in what is there and in the two, does not ask. -/
theorem meanings_do_not_ask (N : Net S K) (all : List S) (P : List K → K → K → Prop) (both : ∀ l p q, P l p q → P l q p) : NotAsking fun (h : List (Act S)) (e : Act S) => P (told N all h) (kind N e.1) (kind N e.2) := fun T _ h e k => by
  show P (told N all (h.map (turnAct T))) _ _; rw [told_turn]; unfold turnAct; split
  · show P _ (kind N (turn T e.2)) (kind N (turn T e.1)); rw [kind_turn, kind_turn]; exact both _ _ _ k
  · show P _ (kind N (turn T e.1)) (kind N (turn T e.2)); rw [kind_turn, kind_turn]; exact k
/-! ## 4. Sign and progress do not help one another -/
theorem stop_stops (h : List (Act S)) : ¬ GoesOn (stop h) := fun g => by
  obtain ⟨e, m⟩ := g h (List.suffix_refl _)
  have := List.IsSuffix.length_le (show e :: h <:+ h from m); rw [List.length_cons] at this; omega
/-- **Four worlds.** Any lawful record h with an act in it. There is a record h', told just as h, with that act the other way round and the other sign. Each of the two stands in a lawful world that goes on for ever, and in one that stops there. -/
theorem four_worlds {N : Net S K} (C : Words N L) (add : Adds N) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) {u v : Th S} (m : (u, v) ∈ h) :
    ∃ h', told N all h' = told N all h ∧ (v, u) ∈ h' ∧ lit C (two v u) = C.neg (lit C (two u v)) ∧ ∀ k, k = h ∨ k = h' →
      (∃ W : World (List (Act S)), W.shows k ∧ Always (Lawful N) W ∧ GoesOn W) ∧ (∃ W : World (List (Act S)), W.shows k ∧ Always (Lawful N) W ∧ ¬ GoesOn W) := by
  refine ⟨h.map (turnAct (just u v)), told_turn N _ all h, List.mem_map.2 ⟨_, m, just_act u v⟩, the_other_way C add (lawful_right N l (two u v) m), fun k e => ?_⟩
  have lk : Lawful N k := e.elim (fun e => e ▸ l) fun e => e ▸ lawful_turn N (just_sym u v) l
  obtain ⟨W, a, _, one, b, _, c⟩ := can_go_on_to_all N all every lk
  obtain ⟨d, e, _⟩ := or_stop N new xy lk
  exact ⟨⟨W, a, b, all_is_going_on N new xy one c⟩, ⟨stop k, d, e, stop_stops k⟩⟩
/-! ## 5. Both orders come, and stay, just when all of it is made -/
theorem both_orders_is_all (N : Net S K) {W : World (List (Act S))} (i : W.shows []) (one : One W) : All N W ↔ ∀ u v, Right N (two u v) → ∃ h, W.shows h ∧ ∀ g, W.shows g → h <:+ g → There g (two u v) ∧ There g (two v u) := by
  constructor
  · intro a u v r
    obtain ⟨h, w, t⟩ := a _ r; obtain ⟨k, w', t'⟩ := a (two v u) ⟨r.2.1, r.1, (N.back _ _).trans r.2.2⟩
    rcases one h k w w' with s | s
    · exact ⟨k, w', fun g _ q => ⟨there_more (s.trans q) t, there_more q t'⟩⟩
    · exact ⟨h, w, fun g _ q => ⟨there_more q t, there_more (s.trans q) t'⟩⟩
  · intro b a r; cases a with
    | st s => exact ⟨[], i, trivial⟩
    | two u v => obtain ⟨h, w, k⟩ := b u v r; exact ⟨h, w, (k h w (List.suffix_refl _)).1⟩
/-- **In the bare frame two lines are enough for that:** it goes on, and each thing meets the less deep before the deeper. -/
theorem two_lines {W : World (List (Act Bool))} (i : W.shows []) (one : One W) (l : Always (Lawful Audit46.bareNet) W) (s : Always (Audit46.OwnStep Audit46.bareNet) W) (g : GoesOn W) :
    ∀ u v, Right Audit46.bareNet (two u v) → ∃ h, W.shows h ∧ ∀ g, W.shows g → h <:+ g → There g (two u v) ∧ There g (two v u) :=
  (both_orders_is_all _ i one).1 (Audit46.in_the_bare_frame.2.1 W i l s g)
/-! ## 6. Kept, or shown by recombining: never both -/
section kept
variable {Z : Type} [DecidableEq Z]
/-- Two orders side by side, routed in two sectors and recombined. r0, r1: what is left over after the one order and after the other. s: 1 or -1, the second word beside the first. c: the sector (false: sum, true: difference). What is found with left-over r. -/
def out (r0 r1 : Z) (s : Int) (c : Bool) (r : Z) : Int := (if r = r0 then 1 else 0) + (if c then -s else s) * (if r = r1 then 1 else 0)
/-- the sector says the sign: for the same word the one sector is empty, for the opposite word the other -/
def Shows (r0 r1 : Z) : Prop := (∀ r, out r0 r1 1 true r = 0) ∧ ∀ r, out r0 r1 (-1) false r = 0
/-- something reads off the left-over which order it was -/
def Tells (r0 r1 : Z) : Prop := ∃ f : Z → Bool, f r0 ≠ f r1
theorem shows_iff (r0 r1 : Z) : Shows r0 r1 ↔ r0 = r1 := by
  constructor
  · intro ⟨a, _⟩; have := a r0; unfold out at this
    refine Classical.byContradiction fun n => ?_
    rw [if_pos rfl, if_neg n] at this; simp at this
  · intro e; subst e; constructor <;> intro r <;> unfold out <;> by_cases h : r = r0 <;> simp [h]
theorem tells_iff (r0 r1 : Z) : Tells r0 r1 ↔ r0 ≠ r1 := ⟨fun ⟨f, n⟩ e => n (congrArg f e), fun n => ⟨fun r => decide (r = r0), by simp [Ne.symm n]⟩⟩
/-- **One or the other.** What is left over tells the order, or recombining shows the sign: just one of the two. -/
theorem one_or_the_other (r0 r1 : Z) : (Tells r0 r1 ∧ ¬ Shows r0 r1) ∨ (¬ Tells r0 r1 ∧ Shows r0 r1) := by
  rw [tells_iff, shows_iff]; by_cases h : r0 = r1
  · exact .inr ⟨fun n => n h, h⟩
  · exact .inl ⟨h, h⟩
/-- **And no other recombining helps, as long as the left-over is left alone:** for each left-over r, any weights p, q on the two sectors give the same for the two signs, up to a minus. -/
theorem no_recombining_helps {r0 r1 : Z} (n : r0 ≠ r1) (r : Z) (p q : Int) :
    p * out r0 r1 (-1) false r + q * out r0 r1 (-1) true r = p * out r0 r1 1 false r + q * out r0 r1 1 true r ∨
    p * out r0 r1 (-1) false r + q * out r0 r1 (-1) true r = -(p * out r0 r1 1 false r + q * out r0 r1 1 true r) := by
  unfold out; by_cases h : r = r0
  · left; subst h; simp [n]
  · right; by_cases k : r = r1
    · subst k; simp [h]; omega
    · simp [h, k]
end kept
/-! ## 7. Makers that stay always tell -/
/-- x, and what acts on it one after the other, the newest first; each time a new thing is made and the old one stays -/
def acted (x : S) : List (Th S) → Th S | [] => st x | v :: w => two (acted x w) v
theorem acted_inj {x : S} : ∀ {w w' : List (Th S)}, acted x w = acted x w' → w = w'
  | [], [], _ => rfl
  | [], _ :: _, e => nomatch e
  | _ :: _, [], e => nomatch e
  | _ :: _, _ :: _, e => by injection e with a b; rw [acted_inj a, b]
open Classical in
/-- **So where makers stay, no recombining shows the sign of two different orders.** -/
theorem makers_stay (x : S) {w w' : List (Th S)} (n : w ≠ w') : Tells (acted x w) (acted x w') ∧ ¬ Shows (acted x w) (acted x w') :=
  have n : acted x w ≠ acted x w' := fun e => n (acted_inj e)
  ⟨(tells_iff _ _).2 n, fun s => n ((shows_iff _ _).1 s)⟩
/-! ## 8. The gate of the square -/
section gate
variable {V : Type} (plus : V → V → V) (b : V → V → Bool) (lin : ∀ x y z, b x (plus y z) = xor (b x y) (b x z))
include lin in
/-- **The bit that picks the next actor tells the two orders apart.** x: the target, a: the last actor, v: the next one, t: the witness. The gate asks B(t, a + v) = 1. Then t reads what is displaced, x + a or x + v, differently after the two orders. -/
theorem the_gate_tells {t x a v : V} (gate : b t (plus a v) = true) : b t (plus x a) ≠ b t (plus x v) := by
  rw [lin] at gate; rw [lin, lin]; revert gate; cases b t x <;> cases b t a <;> cases b t v <;> decide
include lin in
/-- **So while the displaced value is held, recombining the two orders does not show their sign.** -/
theorem the_gate_hides [DecidableEq V] {t x a v : V} (gate : b t (plus a v) = true) : ¬ Shows (plus x a) (plus x v) := fun s => the_gate_tells plus b lin (x := x) gate (congrArg (b t) ((shows_iff _ _).1 s))
/-- **Both orders end at the same target, and a whole lap ends where it began.** After a lap what is held is as if nothing had been done: then the sign can show, and nothing tells that there was a lap. -/
theorem after_a_lap (comm : ∀ x y, plus x y = plus y x) (assoc : ∀ x y z, plus (plus x y) z = plus x (plus y z)) (undo : ∀ x y, plus (plus x y) y = x) (x a v : V) :
    plus (plus x a) v = plus (plus x v) a ∧ plus (plus (plus (plus x a) v) a) v = x ∧ plus (plus (plus (plus (plus x a) v) a) v) a = plus x a := by
  have e : ∀ x : V, plus (plus x a) v = plus (plus x v) a := fun x => by rw [assoc, comm a v, ← assoc]
  have l : plus (plus (plus (plus x a) v) a) v = x := by rw [e x, undo, undo]
  exact ⟨e x, l, by rw [l]⟩
end gate
/-! ## 9. Which signs need a reference -/
/-- choose the sign of each start item anew -/
def dot (c : S → Bool) : Th S → Bool | st s => c s | two u v => xor (dot c u) (dot c v)
def again {N : Net S K} (C : Words N L) (c : S → Bool) : Words N L where
  mul := C.mul
  neg := C.neg
  g := fun s => pm C (c s) (C.g s)
  assoc := C.assoc
  two_neg := C.two_neg
  left := C.left
  right := C.right
  swap := fun s t => by
    rw [pm_mul, mul_pm, pm_mul, mul_pm, pm_pm, pm_pm, C.swap]
    cases c s <;> cases c t <;> split <;> simp [pm, C.two_neg]
theorem lit_again {N : Net S K} (C : Words N L) (c : S → Bool) (a : Th S) : lit (again C c) a = pm C (dot c a) (lit C a) := by
  induction a with
  | st s => rfl
  | two u v iu iv => show C.mul (lit (again C c) u) (lit (again C c) v) = _; rw [iu, iv, pm_mul, mul_pm, pm_pm]; rfl
variable [DecidableEq S]
/-- is t in the making of a an odd number of times -/
def holds (t : S) (a : Th S) : Bool := dot (fun s => decide (s = t)) a
def total (all : List S) (f : S → Bool) : Bool := all.foldr (fun s b => xor (f s) b) false
omit [DecidableEq S] in
theorem total_xor (all : List S) (f g : S → Bool) : total all (fun s => xor (f s) (g s)) = xor (total all f) (total all g) := by
  induction all with
  | nil => rfl
  | cons s l ih => show xor (xor (f s) (g s)) (total l fun s => xor (f s) (g s)) = xor (xor (f s) (total l f)) (xor (g s) (total l g)); rw [ih]; cases f s <;> cases g s <;> cases total l f <;> cases total l g <;> rfl
omit [DecidableEq S] in
theorem total_none {all : List S} {f : S → Bool} (h : ∀ s, s ∈ all → f s = false) : total all f = false := by
  induction all with
  | nil => rfl
  | cons s l ih => show xor (f s) (total l f) = false; rw [h s (List.mem_cons_self _ _), ih fun t m => h t (List.mem_cons_of_mem _ m)]; rfl
theorem total_one {all : List S} (o : all.Pairwise (· ≠ ·)) {s : S} (m : s ∈ all) (c : S → Bool) : total all (fun t => c t && decide (s = t)) = c s := by
  induction all with
  | nil => cases m
  | cons t l ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 o
    show xor (c t && decide (s = t)) (total l _) = c s
    rcases List.mem_cons.1 m with e | m
    · subst e; rw [total_none fun u mu => by simp [a u mu]]; simp
    · rw [ih b m]; simp [Ne.symm (a s m)]
theorem dot_is (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) (c : S → Bool) (a : Th S) : dot c a = total all fun t => c t && holds t a := by
  induction a with
  | st s => exact (total_one o (every s) c).symm
  | two u v iu iv =>
    show xor (dot c u) (dot c v) = _; rw [iu, iv, ← total_xor]
    exact congrArg (total all) (funext fun t => by show _ = (c t && xor (holds t u) (holds t v)); cases c t <;> cases holds t u <;> cases holds t v <;> rfl)
/-- **The sign between two things needs no reference just when each start item went into both, or into neither, by twos.** Otherwise some choice of the signs of the start items turns it. -/
theorem needs_no_reference (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) (a b : Th S) : (∀ c : S → Bool, dot c a = dot c b) ↔ ∀ t, holds t a = holds t b :=
  ⟨fun h t => h _, fun h c => by rw [dot_is all every o, dot_is all every o]; exact congrArg (total all) (funext fun t => by rw [h t])⟩
omit [DecidableEq S] in
/-- So the two orders of any one act need none. -/
theorem two_orders_need_none (c : S → Bool) (u v : Th S) : dot c (two v u) = dot c (two u v) := Bool.xor_comm _ _
/-! ## 9b. Such words are there, for every finite start on any net -/
/-- bring p r to the order of the list: one minus for each other pair that changes places -/
def past (N : Net S K) : List S → (S → Bool) → (S → Bool) → Bool
  | [], _, _ => false
  | s :: l, p, r => xor (r s && total l fun i => p i && N.other (N.k i) (N.k s)) (past N l p r)
omit [DecidableEq S] in
theorem past_left (N : Net S K) (l : List S) (p p' r : S → Bool) : past N l (fun i => xor (p i) (p' i)) r = xor (past N l p r) (past N l p' r) := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    have : (total l fun i => xor (p i) (p' i) && N.other (N.k i) (N.k s)) = xor (total l fun i => p i && N.other (N.k i) (N.k s)) (total l fun i => p' i && N.other (N.k i) (N.k s)) := by
      rw [← total_xor]; exact congrArg (total l) (funext fun i => by cases p i <;> cases p' i <;> cases N.other (N.k i) (N.k s) <;> rfl)
    unfold past; rw [ih, this]
    cases r s <;> cases total l (fun i => p i && N.other (N.k i) (N.k s)) <;> cases total l (fun i => p' i && N.other (N.k i) (N.k s)) <;> cases past N l p r <;> cases past N l p' r <;> rfl
omit [DecidableEq S] in
theorem past_right (N : Net S K) (l : List S) (p r r' : S → Bool) : past N l p (fun i => xor (r i) (r' i)) = xor (past N l p r) (past N l p r') := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    unfold past; rw [ih]
    show xor (xor (r s) (r' s) && _) _ = _
    cases r s <;> cases r' s <;> cases total l (fun i => p i && N.other (N.k i) (N.k s)) <;> cases past N l p r <;> cases past N l p r' <;> rfl
omit [DecidableEq S] in
theorem past_none (N : Net S K) {l : List S} {p r : S → Bool} (h : (∀ s, s ∈ l → p s = false) ∨ ∀ s, s ∈ l → r s = false) : past N l p r = false := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    unfold past; rw [ih (h.imp (fun h t m => h t (List.mem_cons_of_mem _ m)) fun h t m => h t (List.mem_cons_of_mem _ m))]
    rcases h with h | h
    · rw [total_none fun i m => by rw [h i (List.mem_cons_of_mem _ m)]; rfl, Bool.and_false]; rfl
    · rw [h s (List.mem_cons_self _ _)]; rfl
theorem past_two (N : Net S K) {l : List S} (o : l.Pairwise (· ≠ ·)) {s t : S} (ms : s ∈ l) (mt : t ∈ l) :
    xor (past N l (fun i => decide (i = s)) fun i => decide (i = t)) (past N l (fun i => decide (i = t)) fun i => decide (i = s)) = N.other (N.k s) (N.k t) := by
  induction l with
  | nil => cases ms
  | cons u l ih =>
    obtain ⟨a, b⟩ := List.pairwise_cons.1 o
    have away : ∀ i, i ∈ l → (decide (i = u)) = false := fun i m => decide_eq_false (Ne.symm (a i m))
    have pick : ∀ {v}, v ∈ l → (total l fun i => decide (i = v) && N.other (N.k i) (N.k u)) = N.other (N.k v) (N.k u) := fun {v} m => by
      rw [← total_one b m fun i => N.other (N.k i) (N.k u)]; exact congrArg (total l) (funext fun i => by rw [Bool.and_comm]; exact congrArg (_ && ·) (decide_eq_decide.2 ⟨Eq.symm, Eq.symm⟩))
    unfold past; dsimp only
    rcases List.mem_cons.1 ms with e | m1 <;> rcases List.mem_cons.1 mt with e' | m2
    · subst e; subst e'
      rw [N.self, past_none N (.inl away), total_none fun i m => by show (decide (i = _) && _) = false; rw [away i m]; rfl]; simp
    · subst e; rw [past_none N (.inl away), past_none N (.inr away), pick m2, decide_eq_false (a t m2), N.back]; simp
    · subst e'; rw [past_none N (.inl away), past_none N (.inr away), pick m1, decide_eq_false (a s m1)]; simp
    · rw [decide_eq_false (a t m2), decide_eq_false (a s m1), ← ih b m1 m2]; simp
/-- **Signed words of any finite start on any net.** The minus is not nothing (`minus_is_something`). -/
def words (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) : Words N (Bool × (S → Bool)) where
  mul := fun a b => (xor (xor a.1 b.1) (past N all a.2 b.2), fun i => xor (a.2 i) (b.2 i))
  neg := fun a => (!a.1, a.2)
  g := fun s => (false, fun i => decide (i = s))
  assoc := fun a b c => Prod.ext (by
    show xor (xor (xor (xor a.1 b.1) (past N all a.2 b.2)) c.1) (past N all (fun i => xor (a.2 i) (b.2 i)) c.2) = xor (xor a.1 (xor (xor b.1 c.1) (past N all b.2 c.2))) (past N all a.2 fun i => xor (b.2 i) (c.2 i))
    rw [past_left, past_right]
    cases a.1 <;> cases b.1 <;> cases c.1 <;> cases past N all a.2 b.2 <;> cases past N all a.2 c.2 <;> cases past N all b.2 c.2 <;> rfl) (funext fun i => Bool.xor_assoc _ _ _)
  two_neg := fun a => Prod.ext (Bool.not_not _) rfl
  left := fun a b => Prod.ext (by show xor (xor (!a.1) b.1) _ = !(xor (xor a.1 b.1) _); cases a.1 <;> cases b.1 <;> cases past N all a.2 b.2 <;> rfl) rfl
  right := fun a b => Prod.ext (by show xor (xor a.1 (!b.1)) _ = !(xor (xor a.1 b.1) _); cases a.1 <;> cases b.1 <;> cases past N all a.2 b.2 <;> rfl) rfl
  swap := fun s t => by
    have h := past_two N o (every s) (every t)
    have c : (fun i => xor (decide (i = s)) (decide (i = t))) = fun i => xor (decide (i = t)) (decide (i = s)) := funext fun i => Bool.xor_comm _ _
    cases k : N.other (N.k s) (N.k t) <;> rw [k] at h
    · rw [if_neg Bool.false_ne_true]; refine Prod.ext ?_ c
      show xor (xor false false) (past N all _ _) = xor (xor false false) (past N all _ _)
      revert h; cases past N all (fun i => decide (i = s)) (fun i => decide (i = t)) <;> cases past N all (fun i => decide (i = t)) (fun i => decide (i = s)) <;> simp
    · rw [if_pos rfl]; refine Prod.ext ?_ c
      show xor (xor false false) (past N all _ _) = !(xor (xor false false) (past N all _ _))
      revert h; cases past N all (fun i => decide (i = s)) (fun i => decide (i = t)) <;> cases past N all (fun i => decide (i = t)) (fun i => decide (i = s)) <;> simp
theorem minus_is_something (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (o : all.Pairwise (· ≠ ·)) (a : Bool × (S → Bool)) : (words N all every o).neg a ≠ a := fun e => by
  have := congrArg Prod.fst e; exact absurd this (by show (!a.1) ≠ a.1; cases a.1 <;> decide)
/-! ## 10. The sixteen cross patterns -/
/-- a, b, c, d: are x and z, x and w, y and z, y and w other? **What the two pairs make is other just when an odd number of the four is; then the four are not alike. So where one minus stands for both orders of the two joint acts (all four other), what the pairs make is silent, and there is no act between them.** -/
theorem never_both : ∀ a b c d : Bool, (xor (xor a b) (xor c d) = true → ¬ (a = b ∧ b = c ∧ c = d)) ∧ (a = b ∧ b = c ∧ c = d → xor (xor a b) (xor c d) = false) := by decide
omit [DecidableEq S] in
theorem what_pairs_make {N : Net S K} (add : Adds N) {x y z w : Th S} (r : Right N (two x y)) (r' : Right N (two z w)) :
    N.other (kind N (two x y)) (kind N (two z w)) = xor (xor (N.other (kind N x) (kind N z)) (N.other (kind N x) (kind N w))) (xor (N.other (kind N y) (kind N z)) (N.other (kind N y) (kind N w))) := by
  show N.other (N.plus _ _) (N.plus _ _) = _
  rw [add _ _ _ r'.2.2, N.back (N.plus _ _), add _ _ _ r.2.2, N.back (N.plus _ _), add _ _ _ r.2.2, N.back (kind N z), N.back (kind N z), N.back (kind N w), N.back (kind N w)]
  cases N.other (kind N x) (kind N z) <;> cases N.other (kind N x) (kind N w) <;> cases N.other (kind N y) (kind N z) <;> cases N.other (kind N y) (kind N w) <;> rfl
/-! ## 11. What is lived through may have any run of signs -/
open Classical in
noncomputable def along (x y : S) (c : Nat → Bool) : Th S → Th S → Bool := fun u v => decide (∃ n, c n = true ∧ ((u = tower x y n ∧ v = st y) ∨ (v = tower x y n ∧ u = st y)))
omit [DecidableEq S] in
open Classical in
/-- **Any run of signs.** From one world that goes on for ever: for each list d of signs there is another that goes on for ever, in which each record is told the same, and the n-th thing has the sign d n beside the first world's. -/
theorem any_run_of_signs {N : Net S K} (C : Words N L) (add : Adds N) (all : List S) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (d : Nat → Bool) (d0 : d 0 = false) :
    ∃ T : Th S → Th S → Bool, Always (Lawful N) (turned T (Two.climb x y)) ∧ GoesOn (turned T (Two.climb x y)) ∧ (∀ h, told N all (h.map (turnAct T)) = told N all h) ∧ ∀ n, lit C (turn T (tower x y n)) = pm C (d n) (lit C (tower x y n)) := by
  have sy : ∀ c u v, along x y c u v = along x y c v u := fun c u v => by
    unfold along; exact decide_eq_decide.2 ⟨fun ⟨n, a, b⟩ => ⟨n, a, b.symm⟩, fun ⟨n, a, b⟩ => ⟨n, a, b.symm⟩⟩
  have at_ : ∀ c n, along x y c (tower x y n) (st y) = c n := fun c n => by
    unfold along
    have inj : ∀ n m, tower x y n = tower x y m → n = m := fun n m e => by have := congrArg depth e; rwa [(tower_right N new xy n).2.2, (tower_right N new xy m).2.2] at this
    have ne : ∀ m, st y ≠ tower x y m := fun m e => by
      cases m with
      | zero => injection e with e; rw [e, N.self] at xy; cases xy
      | succ m => cases e
    cases h : c n with
    | true => exact decide_eq_true ⟨n, h, .inl ⟨rfl, rfl⟩⟩
    | false => exact decide_eq_false fun ⟨m, a, b⟩ => b.elim (fun b => by rw [inj n m b.1, a] at h; cases h) (fun b => ne m b.1)
  obtain ⟨_, _, l, g⟩ := Two.climb_goes_on N new xy
  refine ⟨along x y fun n => xor (d n) (d (n + 1)), fun _ ⟨k, wk, e⟩ => by rw [e]; exact lawful_turn N (sy _) (l k wk), goes_on_turn _ g, told_turn N _ all, fun n => ?_⟩
  rw [sign_turn C add _ (tower_right N new xy n).1]
  congr 1; induction n with
  | zero => exact d0.symm
  | succ n ih => show xor (xor (odd _ (tower x y n)) false) (along x y _ (tower x y n) (st y)) = _; rw [ih, at_]; cases d n <;> cases d (n + 1) <;> rfl
#print axioms change_places
#print axioms sign_turn
#print axioms no_sign_without_asking
#print axioms meanings_do_not_ask
#print axioms four_worlds
#print axioms both_orders_is_all
#print axioms two_lines
#print axioms one_or_the_other
#print axioms no_recombining_helps
#print axioms makers_stay
#print axioms the_gate_hides
#print axioms after_a_lap
#print axioms needs_no_reference
#print axioms words
#print axioms minus_is_something
#print axioms what_pairs_make
#print axioms any_run_of_signs
end Closure
