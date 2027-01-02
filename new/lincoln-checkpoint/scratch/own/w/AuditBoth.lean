/-
AuditBoth.lean -- audit of Lead.lean and Both.lean. Lean 4.15.0, core only. No `sorry`. Imports Both.
1. `no_minus_any_squares`      when no minus is there, for any squares of x and y. `line_or_round`: x x = y y = 1 gives the line of `Lead`; x x = y y = -1, the chain's bare pair (steps 28, 100), gives a round.
   `nobody_first`, `no_minus_and_nobody_first`  on the round none of the three meanings comes first, and a world without a minus goes on so for ever.
2. `two_acts_are_enough`       two start items: the two acts, and not even that comparing adds up. `it_can_be_put_off`: "all of it" alone does not bring the minus early.
3. `giving_up_all_is_enough`   if a law says what may be done: give up "all of it" and nothing else, and a world without a minus is there.
   `then_all_of_it`            if a law says what is done, and no shared turn changes it: as soon as anything is done all of it is.
   `claim_four_needs_one_way`  side by side it fails.
4. `no_minus_from_any_start`   claim 3 from other starts, where the words go by their meaning.
-/
import Both
namespace AuditBoth
open Audit44 Th Happen Audit48 Own Once AuditOnce Lead Both
open Closure hiding along
variable {S K L : Type}
abbrev bn := Audit48.bn
/-! ## 1. What hangs on x x = y y = 1 -/
def hasX (k : Fin 4) : Bool := decide (k = 1) || decide (k = 3)
def hasY (k : Fin 4) : Bool := decide (k = 2) || decide (k = 3)
/-- the sign that comes out when the plain words of j and k are joined. p: x x = -1. q: y y = -1. -/
def sg (p q : Bool) (j k : Fin 4) : Bool := xor (hasY j && hasX k) (xor (p && (hasX j && hasX k)) (q && (hasY j && hasY k)))
theorem sg_assoc : ∀ (p q : Bool) (j k l : Fin 4), xor (sg p q j k) (sg p q (Count.plus j k) l) = xor (sg p q k l) (sg p q j (Count.plus k l)) := by
  intro p q; cases p <;> cases q <;> decide
/-- signed words for one x and one y, with any squares -/
def sq (p q : Bool) : Words bn (Bool × Fin 4) where
  mul := fun a b => (xor (xor a.1 b.1) (sg p q a.2 b.2), Count.plus a.2 b.2)
  neg := fun a => (!a.1, a.2)
  g := fun s => (false, bn.k s)
  assoc := by
    rintro ⟨a, j⟩ ⟨b, k⟩ ⟨c, l⟩
    have pl : ∀ j k l : Fin 4, Count.plus (Count.plus j k) l = Count.plus j (Count.plus k l) := by decide
    refine Prod.ext ?_ (pl j k l)
    have := sg_assoc p q j k l; dsimp only; revert this
    generalize sg p q j k = p1; generalize sg p q (Count.plus j k) l = p2; generalize sg p q k l = p3; generalize sg p q j (Count.plus k l) = p4
    cases a <;> cases b <;> cases c <;> cases p1 <;> cases p2 <;> cases p3 <;> cases p4 <;> decide
  two_neg := fun a => Prod.ext (Bool.not_not _) rfl
  left := fun a b => by refine Prod.ext ?_ rfl; dsimp only; cases a.1 <;> cases b.1 <;> simp
  right := fun a b => by refine Prod.ext ?_ rfl; dsimp only; cases a.1 <;> cases b.1 <;> simp
  swap := fun s t => by cases p <;> cases q <;> cases s <;> cases t <;> rfl
/-- who goes first, for these squares -/
def first (p q : Bool) (j k : Fin 4) : Bool := Count.other j k && !(sg p q j k)
/-- x x = y y = 1: the line x, x + y, y. x x = y y = -1: the round x, y, x + y, x. -/
theorem line_or_round : (∀ j k, first false false j k = lead j k) ∧ (∀ j k, first true true j k = along j k) := by decide
theorem first_one : ∀ (p q : Bool) (j k : Fin 4), Count.other j k = true → first p q j k = !first p q k j := by
  intro p q; cases p <;> cases q <;> decide
theorem first_only : ∀ (p q : Bool) (j k : Fin 4), first p q j k = true → first p q k j = false ∧ Count.other j k = true := by
  intro p q; cases p <;> cases q <;> decide
def NoMinusIn (p q : Bool) (h : List (Act Bool)) : Prop := ∀ a b, There h a → There h b → kind bn a = kind bn b → lit (sq p q) a = lit (sq p q) b
theorem spread_in (p q : Bool) {h : List (Act Bool)} (l : Lawful bn h) (s : Fin 4 → Bool) (s1 : s 1 = false) (s2 : s 2 = false) (k : ∀ e, e ∈ h → (sq p q).mul (s (kind bn e.1), kind bn e.1) (s (kind bn e.2), kind bn e.2) = (s (kind bn (two e.1 e.2)), kind bn (two e.1 e.2))) : ∀ a, There h a → lit (sq p q) a = (s (kind bn a), kind bn a) := fun a => by
  induction a with
  | st b => intro _; cases b
            · show (sq p q).g false = (s 1, 1); rw [s1]; rfl
            · show (sq p q).g true = (s 2, 2); rw [s2]; rfl
  | two u v iu iv => intro t; show (sq p q).mul (lit (sq p q) u) (lit (sq p q) v) = _; rw [iu (makers l t).1, iv (makers l t).2]; exact k (u, v) t
theorem go_ok : ∀ (p q : Bool) (j k : Fin 4), first p q j k = true → (xor (xor false false) (sg p q j k), Count.plus j k) = (false, Count.plus j k) := by
  intro p q; cases p <;> cases q <;> decide
theorem back_ok : ∀ (p q : Bool) (j k : Fin 4), first p q k j = true → (xor (xor (decide (j = 3)) (decide (k = 3))) (sg p q j k), Count.plus j k) = (decide (Count.plus j k = 3), Count.plus j k) := by
  intro p q; cases p <;> cases q <;> decide
theorem go_only : ∀ (p q : Bool) (j k : Fin 4), Count.other j k = true → xor (xor false false) (sg p q j k) = false → first p q j k = true := by
  intro p q; cases p <;> cases q <;> decide
theorem back_only : ∀ (p q : Bool) (j k : Fin 4), Count.other j k = true → xor (xor (decide (j = 3)) (decide (k = 3))) (sg p q j k) = decide (Count.plus j k = 3) → first p q k j = true := by
  intro p q; cases p <;> cases q <;> decide
theorem word_means (p q : Bool) : ∀ b : Th Bool, (lit (sq p q) b).2 = kind bn b := fun b => by
  induction b with
  | st b => cases b <;> rfl
  | two u v iu iv => show Count.plus (lit (sq p q) u).2 (lit (sq p q) v).2 = _; rw [iu, iv]; rfl
/-- **When no minus is there, for any squares.** All acts go by `first p q`, or all the other way round. So "x, x + y, y" is the case x x = y y = 1. With x x = y y = -1 it is a round, and none of the three comes first. -/
theorem no_minus_any_squares (p q : Bool) {h : List (Act Bool)} (l : Lawful bn h) (n : h ≠ []) : NoMinusIn p q h ↔ (∀ e, e ∈ h → first p q (kind bn e.1) (kind bn e.2) = true) ∨ ∀ e, e ∈ h → first p q (kind bn e.2) (kind bn e.1) = true := by
  have right : ∀ a, There h a → Right bn a := lawful_right bn l
  constructor
  · intro k
    have same : ∀ (s3 : Bool) (c : Th Bool), There h c → lit (sq p q) c = (s3, 3) → ∀ a, There h a → lit (sq p q) a = ((if kind bn a = 3 then s3 else false), kind bn a) := fun s3 c tc wc a ta => by
      have kc : kind bn c = 3 := by rw [← word_means p q c, wc]
      rcases three _ (Audit46.bare_kind a (right a ta)) with e | e | e
      · rw [k a (st false) ta trivial e, e]; rfl
      · rw [k a (st true) ta trivial e, e]; rfl
      · rw [k a c ta tc (e.trans kc.symm), wc, e]; rfl
    rcases first_act l n with m | m
    · refine .inl fun e me => ?_
      have w := same false (two (st false) (st true)) m (by cases p <;> cases q <;> rfl)
      have t := makers l (u := e.1) (v := e.2) me
      have wu := w e.1 t.1; have wv := w e.2 t.2; have wt := w (two e.1 e.2) me
      rw [ite_self] at wu wv wt
      have wt : (sq p q).mul (lit (sq p q) e.1) (lit (sq p q) e.2) = _ := wt
      rw [wu, wv] at wt
      exact go_only p q _ _ (right (two e.1 e.2) me).2.2 (congrArg Prod.fst wt)
    · refine .inr fun e me => ?_
      have w := same true (two (st true) (st false)) m (by cases p <;> cases q <;> rfl)
      have t := makers l (u := e.1) (v := e.2) me
      have fix : ∀ j : Fin 4, (if j = 3 then true else false) = decide (j = 3) := by decide
      have wu := w e.1 t.1; have wv := w e.2 t.2; have wt := w (two e.1 e.2) me
      rw [fix] at wu wv wt
      have wt : (sq p q).mul (lit (sq p q) e.1) (lit (sq p q) e.2) = _ := wt
      rw [wu, wv] at wt
      exact back_only p q _ _ (right (two e.1 e.2) me).2.2 (congrArg Prod.fst wt)
  · rintro (k | k) a b ta tb e
    · have w := spread_in p q l (fun _ => false) rfl rfl fun f m => go_ok p q _ _ (k f m)
      rw [w a ta, w b tb, e]
    · have w := spread_in p q l (fun j => decide (j = 3)) rfl rfl fun f m => back_ok p q _ _ (k f m)
      rw [w a ta, w b tb, e]
/-- the round is the same when x becomes y, y becomes x + y, x + y becomes x; the line is not; and when x and y change names the round is turned the other way -/
theorem nobody_first : (∀ j k, along (tk j) (tk k) = along j k) ∧ ¬ (∀ j k, lead (tk j) (tk k) = lead j k) ∧ ∀ j k, along (sk j) (sk k) = along k j := by decide
/-- always the next one round; its partner is x, y or [x, y] -/
def spin' : Nat → Th Bool | 0 => st false | n + 1 => two (spin' n) (if kind bn (spin' n) = 1 then st true else if kind bn (spin' n) = 2 then two (st false) (st true) else st false)
theorem spin'_good (n : Nat) : Good bn along (spin' n) ∧ kind bn (spin' n) ≠ 0 ∧ n ≤ depth (spin' n) := by
  induction n with
  | zero => exact ⟨trivial, by decide, Nat.le_refl _⟩
  | succ n ih =>
    obtain ⟨g, z, d⟩ := ih
    have up : ∀ v, n + 1 ≤ depth (two (spin' n) v) := fun v => Nat.succ_le_succ (Nat.le_trans d (Nat.le_max_left _ _))
    rcases three _ z with c | c | c
    · have e : spin' (n + 1) = two (spin' n) (st true) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, trivial, by rw [c]; decide⟩, by show Count.plus (kind bn (spin' n)) 2 ≠ 0; rw [c]; decide, up _⟩
    · have e : spin' (n + 1) = two (spin' n) (two (st false) (st true)) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, ⟨trivial, trivial, by decide⟩, by rw [c]; decide⟩, by show Count.plus (kind bn (spin' n)) 3 ≠ 0; rw [c]; decide, up _⟩
    · have e : spin' (n + 1) = two (spin' n) (st false) := by show two _ _ = _; rw [c]; rfl
      rw [e]; exact ⟨⟨g, trivial, by rw [c]; decide⟩, by show Count.plus (kind bn (spin' n)) 1 ≠ 0; rw [c]; decide, up _⟩
/-- **x x = y y = -1: a world without a minus in which neither x nor y nor x + y comes first.** It goes on, and each two that are there meet once. -/
theorem no_minus_and_nobody_first : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ Always (OnceInStep bn) W ∧ GoesOn W ∧ Always (NoMinusIn true true) W ∧
    Always (fun h => ∀ e, e ∈ h → along (kind bn e.1) (kind bn e.2) = true) W := by
  obtain ⟨W, i, one, l, o, g, m⟩ := led_world bn [false, true] (by decide) along (by show ∀ j k, Count.other j k = true → along j k = !along k j; decide) (by show ∀ j k, along j k = true → along k j = false ∧ Count.other j k = true; decide) fun n => by
    have s := spin'_good (n + 1); exact ⟨spin' n, _, s.1, Nat.le_trans (spin'_good n).2.2 (Nat.le_max_left _ _)⟩
  have by_round : ∀ h, W.shows h → ∀ e, e ∈ h → along (kind bn e.1) (kind bn e.2) = true := fun h w e me => ((m (two e.1 e.2)).1 ⟨h, w, me⟩).2.2
  refine ⟨W, i, one, l, o, g, fun h w => ?_, by_round⟩
  rcases List.eq_nil_or_concat h with z | ⟨h', b, z⟩
  · subst z; intro a b ta tb e
    cases a with
    | two => cases ta
    | st a => cases b with
      | two => cases tb
      | st b => cases a <;> cases b <;> first | rfl | exact absurd e (by decide)
  · exact (no_minus_any_squares true true (l h w) (by rw [z, List.concat_eq_append]; simp)).2 (.inl fun e me => by rw [line_or_round.2]; exact by_round h w e me)
/-! ## 2. Claim 1 -/
/-- **Two start items need nothing but the two acts:** not even that comparing adds up. -/
theorem two_acts_are_enough {N : Net S K} (C : Words N L) {h : List (Act S)} {x y : S} (xy : N.other (N.k x) (N.k y) = true) (m : (st x, st y) ∈ h) (m' : (st y, st x) ∈ h) : Minus C h :=
  ⟨two (st y) (st x), two (st x) (st y), m', m, fun w => by show N.other (N.plus _ _) _ = N.other (N.plus _ _) _; rw [N.swap], by
    show C.mul (C.g y) (C.g x) = C.neg (C.mul (C.g x) (C.g y)); rw [C.swap x y, if_pos xy, C.two_neg]⟩
/-- **But "early" is rounds, and not "all of it":** for every n there is a world, one way, where all of it is made and no minus is there in its first n acts. -/
theorem it_can_be_put_off (n : Nat) : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ All bn W ∧ ∃ h, W.shows h ∧ h.length = n ∧ NoMinus h := by
  obtain ⟨V, i, _, l, g, k, _⟩ := no_minus_can_go_on
  obtain ⟨h, w, e⟩ := Audit46.long i g n
  obtain ⟨W, s, i', one, l', _, all⟩ := can_go_on_to_all bn [false, true] (by decide) (l h w)
  exact ⟨W, i', one, l', all, h, s, e, k h w⟩
/-! ## 3. Claims 4 and 6: what a law is about -/
/-- **If a law says what MAY be done, giving up "all of it" is enough.** The law here: every two others may meet, in both orders. It looks at the two only, by what they mean, and is the same under every change of names. A world keeps it, goes on for ever, lets each two that are there meet, and no minus is ever there. -/
theorem giving_up_all_is_enough : ∃ (may : Fin 4 → Fin 4 → Bool) (W : World (List (Act Bool))), (∀ j k, may j k = Count.other j k) ∧ (∀ j k, may (sk j) (sk k) = may j k) ∧ (∀ j k, may (tk j) (tk k) = may j k) ∧
    W.shows [] ∧ One W ∧ Always (Lawful bn) W ∧ GoesOn W ∧ Always (fun h => ∀ e, e ∈ h → may (kind bn e.1) (kind bn e.2) = true) W ∧
    (∀ h u v, W.shows h → There h u → There h v → bn.other (kind bn u) (kind bn v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g)) ∧ Always NoMinus W := by
  obtain ⟨W, i, one, l, g, k, m⟩ := no_minus_can_go_on
  exact ⟨Count.other, W, fun _ _ => rfl, by decide, by decide, i, one, l, g, fun h w e me => (lawful_right bn (l h w) (two e.1 e.2) me).2.2, m, k⟩
/-- a shared turn: what is other to a becomes what it makes with a (`OnlyThoseTwo.turn`) -/
def tu (a j : Fin 4) : Fin 4 := if Count.other a j then Count.plus j a else j
/-- **If a law says what IS done, and no shared turn changes it** (`OnlyThoseTwo.NoNames`, decision 3), **then as soon as anything is done all of it is.** So then one can not give up "all of it" and keep the rest: this is step 52 and `Settled.performed_now`. The world need not go one way. -/
theorem then_all_of_it {W : World (List (Act Bool))} (l : Always (Lawful bn) W) (may : Fin 4 → Fin 4 → Bool)
    (law : ∀ u v, Made W u → Made W v → bn.other (kind bn u) (kind bn v) = true → (Made W (two u v) ↔ may (kind bn u) (kind bn v) = true))
    (no_names : ∀ a j k, may (tu a j) (tu a k) = may j k) (some : ∃ h, W.shows h ∧ h ≠ []) : All bn W := by
  obtain ⟨h, s, n⟩ := some
  have st' : ∀ b : Bool, Made W (st b) := fun b => ⟨h, s, trivial⟩
  have a12 : may 1 2 = may 2 1 := (no_names 3 1 2).symm
  have a13 : may 1 3 = may 1 2 := (no_names 1 1 2)
  have a32 : may 3 2 = may 1 2 := (no_names 2 1 2)
  have a23 : may 2 3 = may 1 3 := (no_names 3 1 3)
  have a31 : may 3 1 = may 3 2 := (no_names 3 3 2)
  have y12 : may 1 2 = true := by
    rcases first_act (l h s) n with m | m
    · exact (law (st false) (st true) (st' _) (st' _) (by decide)).1 ⟨h, s, m⟩
    · rw [a12]; exact (law (st true) (st false) (st' _) (st' _) (by decide)).1 ⟨h, s, m⟩
  have yes : ∀ j k : Fin 4, Count.other j k = true → may j k = true := fun j k o => by
    have c : ∀ j k : Fin 4, Count.other j k = true → (j = 1 ∧ k = 2) ∨ (j = 2 ∧ k = 1) ∨ (j = 1 ∧ k = 3) ∨ (j = 3 ∧ k = 2) ∨ (j = 2 ∧ k = 3) ∨ (j = 3 ∧ k = 1) := by decide
    rcases c j k o with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ <;> subst a <;> subst b
    · exact y12
    · rw [← a12]; exact y12
    · rw [a13]; exact y12
    · rw [a32]; exact y12
    · rw [a23, a13]; exact y12
    · rw [a31, a32]; exact y12
  intro a; induction a with
  | st b => exact fun _ => st' b
  | two u v iu iv => exact fun r => (law u v (iu r.1) (iv r.2.1) r.2.2).2 (yes _ _ r.2.2)
/-- **Claim 4 needs "one way".** Side by side, [x, y] on one record and [y, x] on another: a law on what is done, by meaning, the same when x and y change names; something is done; and no record has a minus. -/
theorem claim_four_needs_one_way : ∃ (W : World (List (Act Bool))) (may : Fin 4 → Fin 4 → Bool), W.shows [] ∧ Always (Lawful bn) W ∧
    (∀ u v, Made W u → Made W v → bn.other (kind bn u) (kind bn v) = true → (Made W (two u v) ↔ may (kind bn u) (kind bn v) = true)) ∧
    (∀ j k, may (sk j) (sk k) = may j k) ∧ (∃ h, W.shows h ∧ h ≠ []) ∧ Always NoMinus W := by
  let a : Act Bool := (st false, st true); let b : Act Bool := (st true, st false)
  let W : World (List (Act Bool)) := ⟨fun h => h <:+ [a] ∨ h <:+ [b], fun s k => k.imp (List.IsSuffix.trans s) (List.IsSuffix.trans s)⟩
  have shape : ∀ h, W.shows h → h = [] ∨ h = [a] ∨ h = [b] := fun h s => by
    rcases s with s | s <;> rcases List.suffix_cons_iff.1 s with c | c
    · exact .inr (.inl c)
    · exact .inl (List.eq_nil_of_suffix_nil c)
    · exact .inr (.inr c)
    · exact .inl (List.eq_nil_of_suffix_nil c)
  have law' : Always (Lawful bn) W := fun h s => by
    rcases shape h s with e | e | e <;> rw [e]
    · trivial
    · exact ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
    · exact ⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩
  have made : ∀ c, Made W c → c = st false ∨ c = st true ∨ c = two (st false) (st true) ∨ c = two (st true) (st false) := fun c ⟨h, s, t⟩ => by
    cases c with
    | st b => cases b
              · exact .inl rfl
              · exact .inr (.inl rfl)
    | two u v =>
      have t : (u, v) ∈ h := t
      rcases shape h s with e | e | e <;> rw [e] at t
      · cases t
      · have := List.mem_singleton.1 t; injection this with p q; rw [p, q]; exact .inr (.inr (.inl rfl))
      · have := List.mem_singleton.1 t; injection this with p q; rw [p, q]; exact .inr (.inr (.inr rfl))
  have ma : Made W (two (st false) (st true)) := ⟨[a], .inl (List.suffix_refl _), List.mem_cons_self _ _⟩
  have mb : Made W (two (st true) (st false)) := ⟨[b], .inr (List.suffix_refl _), List.mem_cons_self _ _⟩
  refine ⟨W, fun j k => decide (j = 1 ∧ k = 2) || decide (j = 2 ∧ k = 1), .inl List.nil_suffix, law', fun u v mu mv o => ?_, by decide, ⟨[a], .inl (List.suffix_refl _), fun e => nomatch e⟩, fun h s => ?_⟩
  · constructor
    · intro m
      rcases made _ m with e | e | e | e
      · cases e
      · cases e
      · injection e with p q; rw [p, q]; decide
      · injection e with p q; rw [p, q]; decide
    · intro m
      rcases made u mu with e | e | e | e <;> rcases made v mv with e' | e' | e' | e' <;> subst e <;> subst e' <;> first | exact ma | exact mb | (exfalso; revert m; decide)
  · rcases shape h s with e | e | e <;> rw [e]
    · intro c d tc td k
      cases c with
      | two => cases tc
      | st c => cases d with
        | two => cases td
        | st d => cases c <;> cases d <;> first | rfl | exact absurd k (by decide)
    · exact (no_minus_is_one_lead (law' [a] (.inl (List.suffix_refl _))) (fun e => nomatch e)).2 (.inl fun f m => by rw [List.mem_singleton.1 m]; decide)
    · exact (no_minus_is_one_lead (law' [b] (.inr (List.suffix_refl _))) (fun e => nomatch e)).2 (.inr fun f m => by rw [List.mem_singleton.1 m]; decide)
/-! ## 4. Claim 3 from other starts -/
/-- **Each two can meet, and no minus is ever there, from any start whose words go by their meaning.** nf: one word for each meaning, such that the words of two others join to the word of what they make, or to its minus (when the start items are independent there always is one: on paper). -/
theorem no_minus_from_any_start (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (add : Closure.Adds N) (C : Words N L) (something : ∀ a, C.neg a ≠ a) (nf : K → L) (g : ∀ s, C.g s = nf (N.k s))
    (join : ∀ j k, N.other j k = true → C.mul (nf j) (nf k) = nf (N.plus j k) ∨ C.mul (nf j) (nf k) = C.neg (nf (N.plus j k))) (opp : ∀ j k, N.other j k = true → C.mul (nf j) (nf k) = C.neg (C.mul (nf k) (nf j))) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (OnceInStep N) W ∧ GoesOn W ∧ ∀ h a, W.shows h → There h a → lit C a = nf (kind N a) := by
  let ld : K → K → Bool := fun j k => N.other j k && @decide (C.mul (nf j) (nf k) = nf (N.plus j k)) (Classical.propDecidable _)
  have ld_is : ∀ j k, ld j k = true ↔ N.other j k = true ∧ C.mul (nf j) (nf k) = nf (N.plus j k) := fun j k => by show (_ && _) = true ↔ _; rw [Bool.and_eq_true, @decide_eq_true_iff _ (Classical.propDecidable _)]
  have one' : ∀ j k, ld j k = true → ld k j = true → False := fun j k a b => by
    have a := (ld_is j k).1 a; have b := (ld_is k j).1 b
    have := opp j k a.1; rw [a.2, b.2, N.swap k j] at this; exact something _ this.symm
  have some' : ∀ j k, N.other j k = true → ld j k = true ∨ ld k j = true := fun j k o => by
    rcases join j k o with c | c
    · exact .inl ((ld_is j k).2 ⟨o, c⟩)
    · refine .inr ((ld_is k j).2 ⟨(N.back _ _).trans o, ?_⟩)
      have := opp k j ((N.back _ _).trans o); rw [this, c, C.two_neg, N.swap]
  have either : ∀ j k, N.other j k = true → ld j k = !ld k j := fun j k o => by
    cases a : ld j k <;> cases b : ld k j
    · rcases some' j k o with c | c
      · rw [a] at c; cases c
      · rw [b] at c; cases c
    · rfl
    · rfl
    · exact (one' j k a b).elim
  have only : ∀ j k, ld j k = true → ld k j = false ∧ N.other j k = true := fun j k a => ⟨by cases b : ld k j; rfl; exact (one' j k a b).elim, ((ld_is j k).1 a).1⟩
  have tower : ∀ n, ∃ p q, Good N ld (two p q) ∧ n ≤ deep (p, q) := fun n => by
    have up : ∀ n, ∃ t, Good N ld t ∧ n ≤ depth t ∧ N.other (kind N t) (N.k y) = true := fun n => by
      induction n with
      | zero => exact ⟨st x, trivial, Nat.zero_le _, xy⟩
      | succ n ih =>
        obtain ⟨t, gt, dt, o⟩ := ih
        have o' : N.other (N.plus (kind N t) (N.k y)) (N.k y) = true := by rw [N.back, add _ _ _ o, N.self, N.back, o]; rfl
        rcases some' _ _ o with c | c
        · exact ⟨two t (st y), ⟨gt, trivial, c⟩, Nat.succ_le_succ (Nat.le_trans dt (Nat.le_max_left _ _)), o'⟩
        · exact ⟨two (st y) t, ⟨trivial, gt, c⟩, Nat.succ_le_succ (Nat.le_trans dt (Nat.le_max_right _ _)), by show N.other (N.plus (N.k y) (kind N t)) _ = true; rw [N.swap]; exact o'⟩
    obtain ⟨t, gt, dt, o⟩ := up n
    rcases some' _ _ o with c | c
    · exact ⟨t, st y, ⟨gt, trivial, c⟩, Nat.le_trans dt (Nat.le_max_left _ _)⟩
    · exact ⟨st y, t, ⟨trivial, gt, c⟩, Nat.le_trans dt (Nat.le_max_right _ _)⟩
  obtain ⟨W, i, one, l, o, go, m⟩ := led_world N all every ld either only tower
  have word : ∀ a, Good N ld a → lit C a = nf (kind N a) := fun a => by
    induction a with
    | st s => exact fun _ => g s
    | two u v iu iv => intro k; show C.mul (lit C u) (lit C v) = _; rw [iu k.1, iv k.2.1]; exact ((ld_is _ _).1 k.2.2).2
  exact ⟨W, i, one, l, o, go, fun h a w t => word a ((m a).1 ⟨h, w, t⟩)⟩
end AuditBoth
#print axioms AuditBoth.no_minus_any_squares
#print axioms AuditBoth.nobody_first
#print axioms AuditBoth.no_minus_and_nobody_first
#print axioms AuditBoth.two_acts_are_enough
#print axioms AuditBoth.it_can_be_put_off
#print axioms AuditBoth.giving_up_all_is_enough
#print axioms AuditBoth.then_all_of_it
#print axioms AuditBoth.claim_four_needs_one_way
#print axioms AuditBoth.no_minus_from_any_start
