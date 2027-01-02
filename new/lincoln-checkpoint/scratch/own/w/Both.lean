/-
Both.lean -- "all of it" and "no minus": can both hold? Lean 4.15.0, core only. No `sorry`. Imports Lead.
The framework session asked (Jan 1): under "all of it", is the native minus forced, and does "no minus" contradict it outright?
`Minus C h`: two things that are there, read alike by everything, have opposite words. C: any signed words.
1. `one_round_brings_it`  any start on any net, any signed words: once all acts less deep than n are done, and two others less deep than n are there to act, a minus is there. With two start items that are other: after the first round. Without rounds it can be put off as long as one likes (`AuditBoth.it_can_be_put_off`).
   `all_brings_it`        where all of it is made (each two in both orders), a minus is there on some record. The world need not go one way.
   `not_both`             so "all of it" and "no minus" can not both hold, where the minus is something.
2. `half_at_most`         one x and one y: where no minus is ever there, of [u, v] and [v, u] one at most is ever made.
   `but_each_two_can_meet`  but each two that are there can still meet, once. So "no minus" does not go against "each two get compared", if once is enough.
3. `a_law_that_names_nothing`  one x and one y: take a law on what is done that goes by what the two mean and is the same when x and y change names. As soon as anything is done under it, a minus comes. (Header corrected after `AuditBoth`.) The law says what is DONE, for a world that goes one way; then all of it is done as soon as anything is (`AuditBoth.then_all_of_it`).
   If the laws only say what MAY be done, one can keep them, give up "all of it", and have no minus (`AuditBoth.giving_up_all_is_enough`). For any squares: `Table.a_law_that_treats_both_alike`.
-/
import Lead
namespace Both
open Audit44 Th Happen Audit48 Closure Own Once Lead
variable {S K L : Type}
/-- two things that are there are read alike by everything, and their words are opposite -/
def Minus {N : Net S K} (C : Words N L) (h : List (Act S)) : Prop := ∃ a b, There h a ∧ There h b ∧ (∀ w : Th S, N.other (kind N a) (kind N w) = N.other (kind N b) (kind N w)) ∧ lit C a = C.neg (lit C b)
theorem turned {N : Net S K} (C : Words N L) (add : Closure.Adds N) {h : List (Act S)} {u v : Th S} (r : Right N (two u v)) (m : (u, v) ∈ h) (m' : (v, u) ∈ h) : Minus C h :=
  ⟨two v u, two u v, m', m, fun w => by show N.other (N.plus _ _) _ = N.other (N.plus _ _) _; rw [N.swap], the_other_way C add r⟩
/-- **Once a round is done, a minus is there.** -/
theorem one_round_brings_it {N : Net S K} (C : Words N L) (add : Closure.Adds N) {n : Nat} {h : List (Act S)} (f : Full N n h) {u v : Th S} (r : Right N (two u v)) (d : deep (u, v) < n) : Minus C h :=
  turned C add r (f u v r d) (f v u ⟨r.2.1, r.1, (N.back _ _).trans r.2.2⟩ (by show max _ _ < n; rw [Nat.max_comm]; exact d))
/-- two start items that are other: after the first round -/
theorem the_first_round {N : Net S K} (C : Words N L) (add : Closure.Adds N) {h : List (Act S)} (f : Full N 1 h) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : Minus C h :=
  one_round_brings_it C add f (u := st x) (v := st y) ⟨trivial, trivial, xy⟩ (by show max 0 0 < 1; decide)
/-- **"All of it" brings a minus.** -/
theorem all_brings_it {N : Net S K} (C : Words N L) (add : Closure.Adds N) {W : World (List (Act S))} (l : Always (Lawful N) W) (all : All N W) {u v : Th S} (r : Right N (two u v)) : ∃ h, W.shows h ∧ Minus C h := by
  obtain ⟨h, w, a, b, m⟩ := no_need_of_one_way C add l all r
  exact ⟨h, w, _, _, a, b, (two_ways C add r).2.2.2, m⟩
/-- no two that are read alike have different words -/
def Never {N : Net S K} (C : Words N L) (h : List (Act S)) : Prop := ∀ a b, There h a → There h b → (∀ w : Th S, N.other (kind N a) (kind N w) = N.other (kind N b) (kind N w)) → lit C a = lit C b
/-- **So not both,** where the minus is something. -/
theorem not_both {N : Net S K} (C : Words N L) (something : ∀ a, C.neg a ≠ a) (add : Closure.Adds N) {W : World (List (Act S))} (l : Always (Lawful N) W) {u v : Th S} (r : Right N (two u v)) : ¬ (All N W ∧ Always (Never C) W) := fun ⟨all, no⟩ => by
  obtain ⟨h, w, a, b, ta, tb, e, m⟩ := all_brings_it C add l all r
  exact something _ (m.symm.trans (no h w a b ta tb e))
/-- **One x and one y, no minus ever: of the two orders one at most is made.** -/
theorem half_at_most {W : World (List (Act Bool))} (one : One W) (l : Always (Lawful Audit48.bn) W) (k : Always NoMinus W) (u v : Th Bool) : ¬ (Made W (two u v) ∧ Made W (two v u)) := fun ⟨⟨g, sg, tg⟩, ⟨h, sh, th⟩⟩ => by
  rcases one g h sg sh with s | s
  · exact then_once (l h sh) (k h sh) u v (s.subset tg) th
  · exact then_once (l g sg) (k g sg) u v tg (s.subset th)
/-- **But each two that are there can still meet.** -/
theorem but_each_two_can_meet : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful Audit48.bn) W ∧ GoesOn W ∧ Always NoMinus W ∧
    ∀ h u v, W.shows h → There h u → There h v → Audit48.bn.other (kind Audit48.bn u) (kind Audit48.bn v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g) := no_minus_can_go_on
/-- **A law that goes by what the two mean and names nothing brings a minus as soon as anything is done.** may: what is done in the end, by the two meanings. -/
theorem a_law_that_names_nothing {W : World (List (Act Bool))} (one : One W) (l : Always (Lawful Audit48.bn) W) (may : Fin 4 → Fin 4 → Bool)
    (law : ∀ u v, Made W u → Made W v → Audit48.bn.other (kind Audit48.bn u) (kind Audit48.bn v) = true → (Made W (two u v) ↔ may (kind Audit48.bn u) (kind Audit48.bn v) = true))
    (no_names : ∀ j k, may (sk j) (sk k) = may j k) (some : ∃ h, W.shows h ∧ h ≠ []) : ¬ Always NoMinus W := fun k => by
  obtain ⟨h, s, n⟩ := some
  have st' : ∀ b : Bool, Made W (st b) := fun b => ⟨h, s, trivial⟩
  have both : may 1 2 = true ↔ may 2 1 = true := by rw [← no_names 1 2]; exact Iff.rfl
  have xy := law (st false) (st true) (st' _) (st' _) (by decide)
  have yx := law (st true) (st false) (st' _) (st' _) (by decide)
  rcases first_act (l h s) n with m | m
  · exact half_at_most one l k (st false) (st true) ⟨⟨h, s, m⟩, yx.2 (both.1 (xy.1 ⟨h, s, m⟩))⟩
  · exact half_at_most one l k (st false) (st true) ⟨xy.2 (both.2 (yx.1 ⟨h, s, m⟩)), ⟨h, s, m⟩⟩
end Both
#print axioms Both.one_round_brings_it
#print axioms Both.the_first_round
#print axioms Both.all_brings_it
#print axioms Both.not_both
#print axioms Both.half_at_most
#print axioms Both.but_each_two_can_meet
#print axioms Both.a_law_that_names_nothing
