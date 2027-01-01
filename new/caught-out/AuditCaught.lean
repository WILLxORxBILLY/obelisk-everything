/-
AuditCaught.lean -- audit of Caught.lean. Lean 4.15.0, core only. No `sorry`. Imports Caught.
Readers that compare notes: `Notes H`: wherever H is broken, some things that are there show it together: no world that keeps H has them all.
1. `notes_forbid_too`        what is missing never shows by notes either. `just_the_law`: so for any number of readers, where L leaves room for all of it, all that can be tested of L follows from "only what can be made is there" (`Only`). That is the exact form of claim 2.
2. `once_needs_notes`        by the file's own definition "each two only once" can NOT be tested from inside: a world with [x, y] and [y, x] and no more breaks it, and no single thing shows it. Two that compare notes can. `both_orders_needs_notes`: nor is "both orders happen" seen from one thing.
3. `start_needs_notes`       nor can "all acts fit some start" be tested by one thing, if the start is not known: x with y, x with z, and x with [y, z] stand there, each fine by itself.
4. `makers_first_never_shows`  of the law of what may act only "who with whom" is tested. That makers are there first is not: a world with [[x, y], x] and no [x, y] shows nothing.
5. `every_adding_net`        the good news for claim 3: every net in which comparing adds up, also with start items that depend on each other, mean the same, or are silent to all, allows the same things as some `Table`. (Each start item listed once. `listed_twice`: else `Some` is wrong, [x, y] is then never there.)
6. `two_bits`                against claim 8: let comparing add up, with TWO bits for an answer, and "other" mean "not both 0". Then one thing has behind it x with y, x with z, and x with [y, z]. So what is tested is also "one bit".
-/
import Caught
namespace AuditCaught
open Audit44 Th Happen OneLine Clock Sure Inside Caught
variable {S K : Type}
/-! ## 1. Notes -/
def Notes (H : World (List (Act S)) → Prop) : Prop := ∀ W, ¬ H W → ∃ l : List (Th S), (∀ z, z ∈ l → In W z) ∧ ∀ V, H V → ¬ ∀ z, z ∈ l → In V z
theorem one_is_notes {H : World (List (Act S)) → Prop} (t : FromInside H) : Notes H := fun W n => by
  obtain ⟨z, i, c⟩ := t W n
  exact ⟨[z], fun y m => by rw [List.mem_singleton.1 m]; exact i, fun V k a => by obtain ⟨h, s, m⟩ := a z (List.mem_cons_self _ _); exact c ⟨V, h, k, s, m⟩⟩
theorem notes_forbid_too {H : World (List (Act S)) → Prop} (t : Notes H) {W W' : World (List (Act S))} (k : H W') (less : ∀ z, In W z → In W' z) : H W :=
  Classical.byContradiction fun n => by obtain ⟨l, a, b⟩ := t W n; exact b W' k fun z m => less z (a z m)
/-- **For any number of readers: only who may act with whom.** -/
theorem just_the_law (N : Net S K) {L T : World (List (Act S)) → Prop} {V : World (List (Act S))} (k : L V) (a : All N V) (t : Notes T) (follows : ∀ W, L W → T W) : ∀ W, Only N W → T W := fun W o =>
  notes_forbid_too t (follows V k) fun z i => a z (o z i)
/-! ## 2. Once -/
def NotTwice (N : Net S K) (W : World (List (Act S))) : Prop := ∀ u v, N.other (kind N u) (kind N v) = true → ¬ (In W (two u v) ∧ In W (two v u))
def Twice (N : Net S K) (W : World (List (Act S))) : Prop := ∃ u v, N.other (kind N u) (kind N v) = true ∧ In W (two u v) ∧ In W (two v u)
abbrev bn := Clock.bn
theorem in_stop {g : List (Act S)} {z : Th S} (i : In (stop g) z) : There g z := by obtain ⟨h, s, t⟩ := i; exact there_more s t
theorem there_in {g : List (Act S)} {z : Th S} (t : There g z) : In (stop g) z := ⟨g, List.suffix_refl _, t⟩
/-- **"Each two only once": not by one thing; by two that compare notes, yes.** -/
theorem once_needs_notes : ¬ FromInside (NotTwice bn) ∧ ∀ (N : Net S K), Notes (NotTwice N) := by
  constructor
  · intro t
    obtain ⟨z, i, c⟩ := t (stop [(X, Y), (Y, X)]) fun n => n X Y (by decide) ⟨there_in (by show (X, Y) ∈ _; decide), there_in (by show (Y, X) ∈ _; decide)⟩
    have j := in_stop i
    -- each thing that is there is there in a world with one act
    have one : ∀ e : Act Bool, NotTwice bn (stop [e]) := fun e u v o ⟨a, b⟩ => by
      have a' : (u, v) ∈ [e] := in_stop a; have b' : (v, u) ∈ [e] := in_stop b
      have q := (List.mem_singleton.1 a').trans (List.mem_singleton.1 b').symm
      rw [show u = v from congrArg Prod.fst q, bn.self] at o; cases o
    cases z with
    | st s => exact c ⟨stop [(X, Y)], [(X, Y)], one _, List.suffix_refl _, trivial⟩
    | two u v => exact c ⟨stop [(u, v)], [(u, v)], one _, List.suffix_refl _, List.mem_cons_self _ _⟩
  · intro N W n
    obtain ⟨u, n⟩ := Classical.not_forall.1 n; obtain ⟨v, n⟩ := Classical.not_forall.1 n
    obtain ⟨o, n⟩ := Classical.not_imp.1 n; have n := Classical.not_not.1 n
    refine ⟨[two u v, two v u], fun z m => ?_, fun V k a => k u v o ⟨a _ (List.mem_cons_self _ _), a _ (List.mem_cons_of_mem _ (List.mem_cons_self _ _))⟩⟩
    rcases List.mem_cons.1 m with q | q
    · rw [q]; exact n.1
    · rw [List.mem_singleton.1 q]; exact n.2
/-- **Nor is "both orders happen" seen from one thing.** -/
theorem both_orders_needs_notes : ¬ Seen (Twice bn) := fun t => by
  obtain ⟨z, i, k⟩ := t (stop [(X, Y), (Y, X)]) ⟨X, Y, by decide, there_in (by show (X, Y) ∈ _; decide), there_in (by show (Y, X) ∈ _; decide)⟩
  have bad : ∀ e : Act Bool, ¬ Twice bn (stop [e]) := fun e ⟨u, v, o, a, b⟩ => by
    have a' : (u, v) ∈ [e] := in_stop a; have b' : (v, u) ∈ [e] := in_stop b
    have q := (List.mem_singleton.1 a').trans (List.mem_singleton.1 b').symm
    rw [show u = v from congrArg Prod.fst q, bn.self] at o; cases o
  cases z with
  | st s => exact bad (X, Y) (k _ (there_in trivial))
  | two u v => exact bad (u, v) (k _ (there_in (List.mem_cons_self _ _)))
/-! ## 3. The start not known -/
abbrev F3 := Fin 3
def three : List F3 := [0, 1, 2]
def tab (p q r : Bool) : Table F3 := ⟨fun i j => if i = j then false else if i.val + j.val = 1 then p else if i.val + j.val = 2 then q else r, by decide +revert, by decide +revert⟩
/-- all that is there fits some start -/
def Fits [DecidableEq S] (all : List S) (W : World (List (Act S))) : Prop := ∃ t : Table S, Only (net t all) W
def yz : Act F3 := (st 1, st 2)
def xy : Act F3 := (st 0, st 1)
def xz : Act F3 := (st 0, st 2)
def x_yz : Act F3 := (st 0, two (st 1) (st 2))
def bad3 : List (Act F3) := [x_yz, yz, xz, xy]
/-- **One thing does not show it.** -/
theorem start_needs_notes : ¬ FromInside (Fits three) := fun t => by
  have no : ¬ Fits three (stop bad3) := fun ⟨t, o⟩ => by
    have a := (o (two (st 0) (st 1)) (there_in (by show xy ∈ bad3; decide))).2.2
    have b := (o (two (st 0) (st 2)) (there_in (by show xz ∈ bad3; decide))).2.2
    have c := (o (two (st 0) (two (st 1) (st 2))) (there_in (by show x_yz ∈ bad3; decide))).2.2
    have h : cmp t three (kind (net t three) (st 0)) (kind (net t three) (two (st 1) (st 2))) = xor (cmp t three (kind (net t three) (st 0)) (kind (net t three) (st 1))) (cmp t three (kind (net t three) (st 0)) (kind (net t three) (st 2))) := cmp_add t three _ _ _
    have c' : cmp t three (kind (net t three) (st 0)) (kind (net t three) (two (st 1) (st 2))) = true := c
    have a' : cmp t three (kind (net t three) (st 0)) (kind (net t three) (st 1)) = true := a
    have b' : cmp t three (kind (net t three) (st 0)) (kind (net t three) (st 2)) = true := b
    rw [h, a', b'] at c'; cases c'
  obtain ⟨z, i, c⟩ := t _ no
  have j := in_stop i
  have fine : ∀ (t : Table F3) (h : List (Act F3)), (∀ e, e ∈ h → Right (net t three) (two e.1 e.2)) → Fits three (stop h) := fun t h k => ⟨t, fun w iw => by
    have tw := in_stop iw
    cases w with
    | st s => trivial
    | two u v => exact k (u, v) tw⟩
  cases z with
  | st s => exact c ⟨stop [], [], fine (tab true true true) [] (fun _ m => nomatch m), List.suffix_refl _, trivial⟩
  | two u v =>
    have m : (u, v) ∈ bad3 := j
    simp only [bad3, List.mem_cons, List.not_mem_nil, or_false] at m
    rcases m with q | q | q | q
    · exact c ⟨stop [x_yz, yz], [x_yz, yz], fine (tab true false true) _ (by
        intro e me; simp only [List.mem_cons, List.not_mem_nil, or_false] at me
        rcases me with r | r <;> subst r <;> simp only [x_yz, yz, Right] <;> decide), List.suffix_refl _, by rw [show (two u v) = two x_yz.1 x_yz.2 from by injection q with a b; rw [a, b]; rfl]; exact List.mem_cons_self _ _⟩
    all_goals
      refine c ⟨stop [(u, v)], [(u, v)], fine (tab true true true) _ ?_, List.suffix_refl _, List.mem_cons_self _ _⟩
      intro e me; rw [List.mem_singleton.1 me, q]; simp only [xy, xz, yz, Right]; decide
/-! ## 4. Makers first -/
/-- **That makers are there first never shows.** -/
theorem makers_first_never_shows : ¬ FromInside (fun W => Always (Lawful bn) W) ∧ ¬ Notes (fun W => Always (Lawful bn) W) := by
  have b : ¬ Notes (fun W => Always (Lawful bn) W) := fun t => by
    have no : ¬ Always (Lawful bn) (stop [(two X Y, X)]) := fun a => by
      have := (a _ (List.suffix_refl _)).2.1; exact nomatch (show (X, Y) ∈ ([] : List (Act Bool)) from this)
    refine no (notes_forbid_too t (W' := stop [(two X Y, X), (X, Y)]) (fun h s => ?_) fun z i => ?_)
    · have l : Lawful bn [(two X Y, X), (X, Y)] := ⟨⟨trivial, trivial, trivial, by decide, fun m => nomatch m⟩, by show (X, Y) ∈ _; decide, trivial, by decide, by decide⟩
      obtain ⟨k, q⟩ := s; exact lawful_part bn (k := k) (by rw [q]; exact l)
    · have j := in_stop i
      cases z with
      | st s => exact there_in trivial
      | two u v => exact there_in (by show (u, v) ∈ _; rw [List.mem_singleton.1 (show (u, v) ∈ [(two X Y, X)] from j)]; exact List.mem_cons_self _ _)
  exact ⟨fun t => b (one_is_notes t), b⟩
/-! ## 5. Every start -/
theorem odd_one [DecidableEq S] (i : S) (g : S → Bool) : ∀ l : List S, l.Nodup → odd (fun a => decide (a = i) && g a) l = (decide (i ∈ l) && g i)
  | [], _ => rfl
  | a :: l, n => by
    have n' := List.nodup_cons.1 n
    show xor (decide (a = i) && g a) (odd _ l) = _; rw [odd_one i g l n'.2]
    by_cases e : a = i
    · subst e; simp [n'.1]
    · have e' : ¬ i = a := fun h => e h.symm
      simp [e, e']
theorem cmp_start [DecidableEq S] (t : Table S) {all : List S} (nd : all.Nodup) (every : ∀ s, s ∈ all) (i j : S) : cmp t all (fun a => decide (a = i)) (fun a => decide (a = j)) = t.b i j := by
  unfold cmp; rw [odd_one i _ all nd]
  have : (fun b => t.b i b && decide (b = j)) = fun b => decide (b = j) && t.b i b := funext fun b => Bool.and_comm _ _
  rw [this, odd_one j _ all nd]; simp [every]
/-- the table of a net -/
def tableOf (N : Net S K) : Table S := ⟨fun i j => N.other (N.k i) (N.k j), fun i j => N.back _ _, fun i => N.self _⟩
/-- **Every start of every net in which comparing adds up is covered.** -/
theorem every_adding_net [DecidableEq S] (N : Net S K) (adds : Audit46.Adds N) {all : List S} (nd : all.Nodup) (every : ∀ s, s ∈ all) : ∀ z, Right N z ↔ Right (net (tableOf N) all) z := by
  have A : ∀ s v, Right N v → cmp (tableOf N) all (kind (net (tableOf N) all) (st s)) (kind (net (tableOf N) all) v) = N.other (N.k s) (kind N v) := fun s v => by
    induction v with
    | st j => exact fun _ => cmp_start (tableOf N) nd every s j
    | two p q ip iq =>
      intro r
      rw [show cmp (tableOf N) all (kind (net (tableOf N) all) (st s)) (kind (net (tableOf N) all) (two p q)) = xor _ _ from cmp_add _ _ _ _ _, ip r.1, iq r.2.1]
      exact (adds _ _ _ r.2.2).symm
  have B : ∀ u v, Right N u → Right N v → cmp (tableOf N) all (kind (net (tableOf N) all) u) (kind (net (tableOf N) all) v) = N.other (kind N u) (kind N v) := fun u v => by
    induction u with
    | st s => exact fun _ rv => A s v rv
    | two p q ip iq =>
      intro r rv
      rw [cmp_back, show cmp (tableOf N) all (kind (net (tableOf N) all) v) (kind (net (tableOf N) all) (two p q)) = xor _ _ from cmp_add _ _ _ _ _, cmp_back _ _ _ (kind (net (tableOf N) all) p), cmp_back _ _ _ (kind (net (tableOf N) all) q), ip r.1 rv, iq r.2.1 rv, N.back (kind N p) (kind N v), N.back (kind N q) (kind N v), N.back (kind N (two p q)) (kind N v)]
      exact (adds _ _ _ r.2.2).symm
  intro z; induction z with
  | st s => exact Iff.rfl
  | two u v iu iv =>
    constructor
    · exact fun r => ⟨iu.1 r.1, iv.1 r.2.1, (B u v r.1 r.2.1).trans r.2.2⟩
    · exact fun r => ⟨iu.2 r.1, iv.2 r.2.1, (B u v (iu.2 r.1) (iv.2 r.2.1)).symm.trans r.2.2⟩
/-- a caution: list each start item once -/
theorem listed_twice : ¬ Some [false, false, true, true] (two (st false) (st true)) := fun ⟨t, r⟩ => by
  have h := r.2.2; revert h
  show cmp t _ _ _ = true → False
  unfold cmp; simp only [kind, net, odd]; cases t.b false true <;> simp
/-! ## 6. Two bits -/
/-- two comparisons side by side; other: at least one of them says so. Each adds up. -/
def side [DecidableEq S] (t1 t2 : Table S) (all : List S) : Net S (S → Bool) where
  k s := fun i => decide (i = s)
  plus f g := fun i => xor (f i) (g i)
  other f g := cmp t1 all f g || cmp t2 all f g
  swap f g := funext fun i => Bool.xor_comm _ _
  back f g := by show (cmp t1 all f g || cmp t2 all f g) = (cmp t1 all g f || cmp t2 all g f); rw [cmp_back t1, cmp_back t2]
  self f := by show (cmp t1 all f f || cmp t2 all f f) = false; rw [cmp_self t1, cmp_self t2]; rfl
/-- [[x, z], [[x, y], [x, [y, z]]]] -/
def caughtOne : Th F3 := two (two (st 0) (st 2)) (two (two (st 0) (st 1)) (two (st 0) (two (st 1) (st 2))))
/-- **Comparing adds up, and yet x with y, x with z and x with [y, z] are all behind one thing.** -/
theorem two_bits : Right (side (tab true false true) (tab false true false) three) caughtOne ∧ xy ∈ into caughtOne ∧ xz ∈ into caughtOne ∧ x_yz ∈ into caughtOne ∧ ¬ Some three caughtOne := by
  refine ⟨?_, by decide, by decide, by decide, fun k => never_the_sum three k ⟨(by decide : xy ∈ into caughtOne), (by decide : xz ∈ into caughtOne), (by decide : x_yz ∈ into caughtOne)⟩⟩
  simp only [caughtOne, Right]; decide
end AuditCaught
#print axioms AuditCaught.just_the_law
#print axioms AuditCaught.once_needs_notes
#print axioms AuditCaught.both_orders_needs_notes
#print axioms AuditCaught.start_needs_notes
#print axioms AuditCaught.makers_first_never_shows
#print axioms AuditCaught.every_adding_net
#print axioms AuditCaught.listed_twice
#print axioms AuditCaught.two_bits
