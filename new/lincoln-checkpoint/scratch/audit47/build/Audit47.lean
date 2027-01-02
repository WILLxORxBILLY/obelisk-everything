/-
Audit47.lean -- audit of CLAIMS.md and Closure.lean (round 47, joint primitive closure). Lean 4.15.0, core only. No `sorry`. Imports Closure.
1. `what_may_be_kept`      of what is left over, just that may be kept beside a shown sign which is the same after both orders. `who_acted_may_be_kept`: so who acted may be kept; who acted first may not.
   `recombined_too`        if what is left over is recombined together with the route, the sign shows, also where the left-over told the order.
2. `two_orders_no_minus`   two acts on one x, a then v or v then a: if both orders are allowed, the literal words are equal. No minus. `not_both_allowed`: if a and v are other, not both orders are allowed.
   `a_lap`                 x, a, v, a, v with a and v silent: the literal word is x times the squares of a and v. The order leaves nothing.
   `which_act_first_is_told`  and which act on x came first is told by comparing, as soon as the two things between mean different things. So `no_sign_without_asking` is about the order inside one making, and not about this order.
3. `own_step_asks`         the own-step rule of round 46 asks who was first. `both_step_does_not_ask`: one that asks for both orders does not. `both_step_enough`: in the bare frame it gives all of it, and there is a world that keeps it and goes on.
   `a_role_asks`           a law that says who is target and who is actor asks who was first.
4. `no_words`              signed words in which the minus is nothing: so a theorem for any `Words` says "other sign" only where the minus is something (`Closure.minus_is_something`).
   `new_is_no_premise`     `new` follows from `Adds`.
-/
import Closure
namespace Audit47
open Audit44 Th Happen Closure
variable {S K L : Type}
/-! ## 1. What may be kept -/
section kept
variable {Z M : Type} [DecidableEq Z] [DecidableEq M]
omit [DecidableEq Z] in
/-- k: what is kept of the left-over, the rest undone -/
theorem what_may_be_kept (k : Z → M) (r0 r1 : Z) : Shows (k r0) (k r1) ↔ k r0 = k r1 := shows_iff _ _
/-- f: anything that is the same when a and v change places, such as "a and v have acted" -/
theorem who_acted_may_be_kept {V : Type} (f : V → V → M) (same : ∀ a v, f a v = f v a) (a v : V) : Shows (f a v) (f v a) := (shows_iff _ _).2 (same a v)
/-- recombine the left-over too: d is what is found there, sum or difference of r0 and r1 -/
def outToo (r0 r1 : Z) (s : Int) (c d : Bool) : Int := out r0 r1 s c r0 + (if d then -1 else 1) * out r0 r1 s c r1
/-- **Route and left-over recombined together: the sign shows.** Same word: the two finds agree. Opposite word: they differ. -/
theorem recombined_too {r0 r1 : Z} (n : r0 ≠ r1) (c d : Bool) : (outToo r0 r1 1 c d ≠ 0 ↔ c = d) ∧ (outToo r0 r1 (-1) c d ≠ 0 ↔ c ≠ d) := by
  unfold outToo out; cases c <;> cases d <;> simp [n, Ne.symm n]
end kept
/-! ## 2. Two acts on one thing -/
theorem silent_if_both {N : Net S K} (add : Adds N) {x a v : Th S} (r : Right N (two (two x a) v)) (r' : Right N (two (two x v) a)) : N.other (kind N a) (kind N v) = false := by
  have h1 : N.other (N.plus (kind N x) (kind N a)) (kind N v) = true := r.2.2
  rw [N.back, add _ _ _ r.1.2.2, N.back (kind N v) (kind N x), r'.1.2.2, N.back (kind N v)] at h1
  cases h : N.other (kind N a) (kind N v) with
  | false => rfl
  | true => rw [h] at h1; cases h1
/-- **Both orders allowed: the same literal word.** -/
theorem two_orders_no_minus {N : Net S K} (C : Words N L) (add : Adds N) {x a v : Th S} (r : Right N (two (two x a) v)) (r' : Right N (two (two x v) a)) : lit C (two (two x a) v) = lit C (two (two x v) a) := by
  have e := change_places C add r.1.2.1 r.2.1; rw [silent_if_both add r r'] at e
  show C.mul (C.mul (lit C x) (lit C a)) (lit C v) = C.mul (C.mul (lit C x) (lit C v)) (lit C a)
  rw [C.assoc, C.assoc]; exact congrArg (C.mul _) e
theorem not_both_allowed {N : Net S K} (add : Adds N) {x a v : Th S} (o : N.other (kind N a) (kind N v) = true) : ¬ (Right N (two (two x a) v) ∧ Right N (two (two x v) a)) := fun ⟨r, r'⟩ => by rw [silent_if_both add r r'] at o; cases o
theorem a_lap {N : Net S K} (C : Words N L) (add : Adds N) {x a v : Th S} (ra : Right N a) (rv : Right N v) (q : N.other (kind N a) (kind N v) = false) : lit C (two (two (two (two x a) v) a) v) = C.mul (lit C x) (C.mul (C.mul (lit C a) (lit C a)) (C.mul (lit C v) (lit C v))) := by
  have e : C.mul (lit C a) (lit C v) = C.mul (lit C v) (lit C a) := by have := change_places C add ra rv; rw [q] at this; exact this
  show C.mul (C.mul (C.mul (C.mul (lit C x) (lit C a)) (lit C v)) (lit C a)) (lit C v) = _
  simp only [C.assoc]; rw [← C.assoc (lit C v) (lit C a), ← e, C.assoc]
theorem which_act_first_is_told (N : Net S K) (all : List S) {x a v : Th S} (n : kind N (two x a) ≠ kind N (two x v)) : told N all [(two x a, v), (x, a)] ≠ told N all [(two x v, a), (x, v)] := fun e => by
  have e := List.append_cancel_left e; injection e with _ e; injection e with e _; exact n e
/-! ## 3. Which laws ask -/
theorem depth_turn (T : Th S → Th S → Bool) (a : Th S) : depth (turn T a) = depth a := by
  induction a with
  | st s => rfl
  | two u v iu iv =>
    unfold turn; split
    · show max (depth (turn T v)) (depth (turn T u)) + 1 = max _ _ + 1; rw [iu, iv, Nat.max_comm]
    · show max (depth (turn T u)) (depth (turn T v)) + 1 = max _ _ + 1; rw [iu, iv]
/-- everything is something turned round -/
theorem from_a_turn (N : Net S K) {T : Th S → Th S → Bool} (sy : ∀ u v, T u v = T v u) (w : Th S) : Right N w → ∃ w0, turn T w0 = w ∧ Right N w0 := by
  induction w with
  | st s => exact fun _ => ⟨st s, rfl, trivial⟩
  | two p q ip iq =>
    intro r; obtain ⟨p0, ep, rp⟩ := ip r.1; obtain ⟨q0, eq, rq⟩ := iq r.2.1
    have kp : kind N p0 = kind N p := by rw [← ep, kind_turn]
    have kq : kind N q0 = kind N q := by rw [← eq, kind_turn]
    cases h : T p0 q0 with
    | true => exact ⟨two q0 p0, by unfold turn; rw [sy, h, if_pos rfl, ep, eq], rq, rp, by rw [kp, kq, N.back]; exact r.2.2⟩
    | false => exact ⟨two p0 q0, by unfold turn; rw [h, if_neg Bool.false_ne_true, ep, eq], rp, rq, by rw [kp, kq]; exact r.2.2⟩
/-- **The own-step rule asks who was first:** it wants [y, x] before y goes on, and is content without [x, y]. -/
theorem own_step_asks : ¬ NotAsking fun (h : List (Act Bool)) (e : Act Bool) => Audit46.Waits Audit46.bareNet h e.1 e.2 := fun na => by
  have k := na (fun _ _ => true) (fun _ _ => rfl) [(st true, st false)] (two (st true) (st false), st true) (fun w _ => ⟨fun _ d => absurd d (Nat.not_lt_zero _), fun o d => by
    cases w with
    | two p q => exact absurd d (by simp [depth])
    | st s => cases s with
      | false => exact List.mem_cons_self _ _
      | true => cases o⟩)
  have := (k (st false) trivial).1 rfl (by decide)
  rcases List.mem_cons.1 this with c | c
  · injection c with c; injection c with c; cases c
  · cases c
/-- u has met all others that are less deep than v, in both orders; and v all others that are less deep than u -/
def Both (N : Net S K) (h : List (Act S)) (u v : Th S) : Prop := ∀ w, Right N w → (N.other (kind N u) (kind N w) = true → depth w < depth v → (u, w) ∈ h ∧ (w, u) ∈ h) ∧ (N.other (kind N v) (kind N w) = true → depth w < depth u → (v, w) ∈ h ∧ (w, v) ∈ h)
theorem both_swap {N : Net S K} {h : List (Act S)} {u v : Th S} (b : Both N h u v) : Both N h v u := fun w r => ⟨(b w r).2, (b w r).1⟩
/-- **If it asks for both orders, it does not ask who was first.** -/
theorem both_step_does_not_ask (N : Net S K) : NotAsking fun (h : List (Act S)) (e : Act S) => Both N h e.1 e.2 := fun T sy h e k => by
  have map : ∀ a b : Th S, (a, b) ∈ h ∧ (b, a) ∈ h → (turn T a, turn T b) ∈ h.map (turnAct T) ∧ (turn T b, turn T a) ∈ h.map (turnAct T) := fun a b ⟨m, m'⟩ => by
    have t : turnAct T (a, b) ∈ h.map (turnAct T) := List.mem_map.2 ⟨_, m, rfl⟩; have t' : turnAct T (b, a) ∈ h.map (turnAct T) := List.mem_map.2 ⟨_, m', rfl⟩
    unfold turnAct at t t' ⊢; dsimp only at t t'; rw [sy b a] at t'
    cases q : T a b <;> rw [q] at t t' <;> simp only [if_true, if_false, Bool.false_eq_true] at t t'
    · exact ⟨t, t'⟩
    · exact ⟨t', t⟩
  have main : Both N (h.map (turnAct T)) (turn T e.1) (turn T e.2) := fun w r => by
    obtain ⟨w0, ew, rw0⟩ := from_a_turn N sy w r; subst ew
    rw [kind_turn, kind_turn, kind_turn, depth_turn, depth_turn, depth_turn]
    exact ⟨fun o d => map _ _ ((k w0 rw0).1 o d), fun o d => map _ _ ((k w0 rw0).2 o d)⟩
  show Both N _ (turnAct T e).1 (turnAct T e).2
  have := main; unfold turnAct at this ⊢
  cases T e.1 e.2
  · exact this
  · exact both_swap this
def BothStep (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => BothStep N h ∧ Both N h e.1 e.2
theorem both_is_own (N : Net S K) : ∀ {h : List (Act S)}, BothStep N h → Audit46.OwnStep N h
  | [], _ => trivial
  | _ :: _, s => ⟨both_is_own N s.1, fun w r => ⟨fun o d => ((s.2 w r).1 o d).1, fun o d => ((s.2 w r).2 o d).1⟩⟩
theorem never_stuck (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) (s : BothStep N h) : ∃ e, Lawful N (e :: h) ∧ BothStep N (e :: h) := by
  let Left : Act S → Prop := fun e => Right N (two e.1 e.2) ∧ e ∉ h
  have some_left : ∃ e, Left e := by
    obtain ⟨a, r, n⟩ := always_left N new xy h
    cases a with
    | st s => exact absurd trivial n
    | two p q => exact ⟨(p, q), r, n⟩
  obtain ⟨e0, k0⟩ := some_left
  obtain ⟨n, ⟨e1, k1, d1⟩, min1⟩ := Audit46.least (P := fun n => ∃ e, Left e ∧ deep e = n) (deep e0) ⟨e0, k0, rfl⟩
  obtain ⟨j, ⟨⟨u, v⟩, ⟨r, nu⟩, d2, d3⟩, min2⟩ := Audit46.least (P := fun j => ∃ e, Left e ∧ deep e = n ∧ Audit46.low e = j) (Audit46.low e1) ⟨e1, k1, d1, rfl⟩
  have less : ∀ e : Act S, Right N (two e.1 e.2) → deep e < n → e ∈ h := fun e re d => Classical.byContradiction fun c => min1 _ d ⟨e, ⟨re, c⟩, rfl⟩
  have less' : ∀ e : Act S, Right N (two e.1 e.2) → deep e = n → Audit46.low e < j → e ∈ h := fun e re d d' => Classical.byContradiction fun c => min2 _ d' ⟨e, ⟨re, c⟩, d, rfl⟩
  have there : ∀ a : Th S, Right N a → depth a ≤ n → There h a := fun a ra da => by
    cases a with
    | st s => trivial
    | two p q => exact less (p, q) ra (Nat.lt_of_succ_le da)
  have d2 : max (depth u) (depth v) = n := d2
  have d3 : min (depth u) (depth v) = j := d3
  have one : ∀ p q : Th S, Right N (two p q) → max (depth p) (depth q) ≤ n → (max (depth p) (depth q) = n → min (depth p) (depth q) < j) → (p, q) ∈ h := fun p q rr c d => by
    rcases Nat.lt_or_ge (max (depth p) (depth q)) n with k | k
    · exact less (p, q) rr k
    · exact less' (p, q) rr (Nat.le_antisymm c k) (d (Nat.le_antisymm c k))
  have go : ∀ a b w : Th S, Right N a → Right N w → N.other (kind N a) (kind N w) = true → max (depth a) (depth b) = n → min (depth a) (depth b) = j → depth w < depth b → (a, w) ∈ h ∧ (w, a) ∈ h := fun a b w ra rw' o m1 m2 dw =>
    ⟨one a w ⟨ra, rw', o⟩ (by omega) (fun _ => by omega), one w a ⟨rw', ra, (N.back _ _).trans o⟩ (by omega) (fun _ => by omega)⟩
  exact ⟨(u, v), ⟨l, there u r.1 (by omega), there v r.2.1 (by omega), r.2.2, nu⟩, s, fun w rw' => ⟨fun o d => go u v w r.1 rw' o d2 d3 d, fun o d => go v u w r.2.1 rw' o (by rw [Nat.max_comm]; exact d2) (by rw [Nat.min_comm]; exact d3) d⟩⟩
/-- a world from any condition on records that never gets stuck -/
theorem build {P : List (Act S) → Prop} (p0 : P []) (part : ∀ e h, P (e :: h) → P h) (next : ∀ h, P h → ∃ e, P (e :: h)) : ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always P W ∧ GoesOn W := by
  let run : Nat → { h : List (Act S) // P h } := fun n => Nat.rec ⟨[], p0⟩ (fun _ g => ⟨Classical.choose (next g.1 g.2) :: g.1, Classical.choose_spec (next g.1 g.2)⟩) n
  have grow : ∀ n, ∃ e, (run (n + 1)).1 = e :: (run n).1 := fun n => ⟨_, rfl⟩
  have grows : ∀ n j, (run n).1 <:+ (run (n + j)).1 := fun n j => by
    induction j with
    | zero => exact List.suffix_refl _
    | succ j ih => obtain ⟨e, q⟩ := grow (n + j); exact ih.trans (by show _ <:+ (run (n + j + 1)).1; rw [q]; exact List.suffix_cons _ _)
  have parts : ∀ {g : List (Act S)} {k}, P (k ++ g) → P g := fun {g k} => by
    induction k with
    | nil => exact id
    | cons e k ih => exact fun h => ih (part e _ h)
  refine ⟨⟨fun g => ∃ n, g <:+ (run n).1, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩, ⟨0, List.nil_suffix⟩, ?_, ?_, ?_⟩
  · rintro g k ⟨n, a⟩ ⟨j, b⟩
    have b' := b.trans (grows j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix (a.trans (grows n j)) b'
  · rintro g ⟨n, k, e⟩; exact parts (k := k) (by rw [e]; exact (run n).2)
  · rintro g ⟨n, k, e⟩
    rcases List.eq_nil_or_concat k with z | ⟨k', b, z⟩
    · subst z; obtain ⟨f, q⟩ := grow n; exact ⟨f, n + 1, by rw [q, ← e]; exact List.suffix_refl _⟩
    · exact ⟨b, n, k', by rw [← e, z, List.concat_eq_append, List.append_assoc]; rfl⟩
/-- **In the bare frame a law that does not ask, with "it goes on", gives all of it. And there is such a world.** -/
theorem both_step_enough : (∀ W : World (List (Act Bool)), W.shows [] → Always (Lawful Audit46.bareNet) W → Always (BothStep Audit46.bareNet) W → GoesOn W → All Audit46.bareNet W) ∧ ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (fun h => Lawful Audit46.bareNet h ∧ BothStep Audit46.bareNet h) W ∧ GoesOn W :=
  ⟨fun W i l s g => Audit46.in_the_bare_frame.2.1 W i l (fun h w => both_is_own _ (s h w)) g,
   build ⟨trivial, trivial⟩ (fun _ _ h => ⟨((lawful_cons _ _ _).1 h.1).1, h.2.1⟩) fun _ h => let ⟨e, a, b⟩ := never_stuck _ Audit46.bare.2.2.1 Audit46.bare.2.2.2 h.1 h.2; ⟨e, a, b⟩⟩
/-- **A law with roles asks.** Here: the actor, named second, has to be y. -/
theorem a_role_asks : ¬ NotAsking fun (_ : List (Act Bool)) (e : Act Bool) => e.2 = st true := fun na => by
  have := na (fun _ _ => true) (fun _ _ => rfl) [] (st false, st true) rfl
  injection (show (st false : Th Bool) = st true from this) with e; cases e
/-! ## 4. Premises -/
/-- signed words in which the minus is nothing -/
def no_words (N : Net S K) : Words N Unit := ⟨fun _ _ => (), fun _ => (), fun _ => (), fun _ _ _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ => by split <;> rfl⟩
theorem new_is_no_premise (N : Net S K) (add : Adds N) : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true := fun a b o => by
  rw [N.back, add _ _ _ o, N.self, N.back, o]; rfl
end Audit47
#print axioms Audit47.what_may_be_kept
#print axioms Audit47.recombined_too
#print axioms Audit47.two_orders_no_minus
#print axioms Audit47.not_both_allowed
#print axioms Audit47.a_lap
#print axioms Audit47.which_act_first_is_told
#print axioms Audit47.own_step_asks
#print axioms Audit47.both_step_does_not_ask
#print axioms Audit47.both_step_enough
#print axioms Audit47.a_role_asks
#print axioms Audit47.new_is_no_premise
