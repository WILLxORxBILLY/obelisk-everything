/-
Lead.lean -- when is no minus there at all? One x and one y. Lean 4.15.0, core only. No `sorry`. Imports AuditOnce (the audit of Once.lean).
The audit showed that "each two once" still lets a minus in (`AuditOnce.once_lets_a_minus_in`). This says just which records have none.
A minus is there: two things that are there mean the same and have opposite words. `lead`: x before x + y, x + y before y, x before y.
(Header corrected after `AuditBoth`.) This is for x x = y y = 1. The chain's bare pair has x x = y y = -1 (steps 28, 100); there the line is a round, x before y, y before x + y, x + y before x, and nobody comes first. For any squares and any start: `Table.lean`.
1. `no_minus_is_one_lead`  a record has no minus just when all its acts go by `lead`, or all go the other way round.
2. `then_once`, `then_it_leans`  so then each two have met in one order only, and what has been done is not the same when x and y change names.
   `both_orders_bring_it`  and two acts that are each other turned round always bring a minus.
3. `no_minus_testable`, `no_minus_can_go_on`  "no minus is there" can be tested, and there is a world that keeps it and goes on for ever.
-/
import AuditOnce
namespace Lead
open Audit44 Th Happen Audit48 Closure Own Once
/-- no two things that are there mean the same and have opposite words -/
def NoMinus (h : List (Act Bool)) : Prop := ∀ a b, There h a → There h b → kind Audit48.bn a = kind Audit48.bn b → lit one_pair a = lit one_pair b
def ByLead (h : List (Act Bool)) : Prop := ∀ e, e ∈ h → lead (kind Audit48.bn e.1) (kind Audit48.bn e.2) = true
def AgainstLead (h : List (Act Bool)) : Prop := ∀ e, e ∈ h → lead (kind Audit48.bn e.2) (kind Audit48.bn e.1) = true
theorem lit_two (u v : Th Bool) : lit one_pair (two u v) = one_pair.mul (lit one_pair u) (lit one_pair v) := rfl
theorem makers {h : List (Act Bool)} (l : Lawful Audit48.bn h) {u v : Th Bool} (m : (u, v) ∈ h) : There h u ∧ There h v := Audit46.both_there Audit48.bn l m
/-- a plain word for everything that is there, if s gives one for the start and each act keeps to it -/
theorem spread {h : List (Act Bool)} (l : Lawful Audit48.bn h) (s : Fin 4 → Bool) (s1 : s 1 = false) (s2 : s 2 = false) (k : ∀ e, e ∈ h → one_pair.mul (s (kind Audit48.bn e.1), kind Audit48.bn e.1) (s (kind Audit48.bn e.2), kind Audit48.bn e.2) = (s (kind Audit48.bn (two e.1 e.2)), kind Audit48.bn (two e.1 e.2))) : ∀ a, There h a → lit one_pair a = (s (kind Audit48.bn a), kind Audit48.bn a) := fun a => by
  induction a with
  | st b => intro _; cases b
            · show one_pair.g false = (s 1, 1); rw [s1]; rfl
            · show one_pair.g true = (s 2, 2); rw [s2]; rfl
  | two u v iu iv => intro t; rw [lit_two, iu (makers l t).1, iv (makers l t).2]; exact k (u, v) t
theorem along_ok : ∀ j k : Fin 4, lead j k = true → one_pair.mul (false, j) (false, k) = (false, Count.plus j k) := by decide
theorem against_ok : ∀ j k : Fin 4, lead k j = true → one_pair.mul (decide (j = 3), j) (decide (k = 3), k) = (decide (Count.plus j k = 3), Count.plus j k) := by decide
theorem along_only : ∀ j k : Fin 4, Count.other j k = true → (one_pair.mul (false, j) (false, k)).1 = false → lead j k = true := by decide
theorem against_only : ∀ j k : Fin 4, Count.other j k = true → (one_pair.mul (decide (j = 3), j) (decide (k = 3), k)).1 = decide (Count.plus j k = 3) → lead k j = true := by decide
theorem three : ∀ k : Fin 4, k ≠ 0 → k = 1 ∨ k = 2 ∨ k = 3 := by decide
/-- **No minus is there just when all acts go one way round.** -/
theorem no_minus_is_one_lead {h : List (Act Bool)} (l : Lawful Audit48.bn h) (n : h ≠ []) : NoMinus h ↔ ByLead h ∨ AgainstLead h := by
  have right : ∀ a, There h a → Right Audit48.bn a := lawful_right Audit48.bn l
  constructor
  · intro k
    -- the word of each thing there is that of x, of y, or of the first thing made, by what it means
    have same : ∀ (s3 : Bool) (c : Th Bool), There h c → lit one_pair c = (s3, 3) → ∀ a, There h a → lit one_pair a = ((if kind Audit48.bn a = 3 then s3 else false), kind Audit48.bn a) := fun s3 c tc wc a ta => by
      have kc : kind Audit48.bn c = 3 := by
        have : ∀ b : Th Bool, (lit one_pair b).2 = kind Audit48.bn b := fun b => by
          induction b with
          | st b => cases b <;> rfl
          | two u v iu iv => show Count.plus (lit one_pair u).2 (lit one_pair v).2 = _; rw [iu, iv]; rfl
        rw [← this c, wc]
      rcases three _ (Audit46.bare_kind a (right a ta)) with e | e | e
      · rw [k a (st false) ta trivial e, e]; rfl
      · rw [k a (st true) ta trivial e, e]; rfl
      · rw [k a c ta tc (e.trans kc.symm), wc, e]; rfl
    rcases first_act l n with m | m
    · refine .inl fun e me => ?_
      have w := same false (two (st false) (st true)) m rfl
      have t := makers l (u := e.1) (v := e.2) me
      have wu := w e.1 t.1; have wv := w e.2 t.2; have wt := w (two e.1 e.2) me
      rw [ite_self] at wu wv wt; rw [lit_two, wu, wv] at wt
      exact along_only _ _ (right (two e.1 e.2) me).2.2 (congrArg Prod.fst wt)
    · refine .inr fun e me => ?_
      have w := same true (two (st true) (st false)) m rfl
      have t := makers l (u := e.1) (v := e.2) me
      have fix : ∀ j : Fin 4, (if j = 3 then true else false) = decide (j = 3) := by decide
      have wu := w e.1 t.1; have wv := w e.2 t.2; have wt := w (two e.1 e.2) me
      rw [fix] at wu wv wt; rw [lit_two, wu, wv] at wt
      exact against_only _ _ (right (two e.1 e.2) me).2.2 (congrArg Prod.fst wt)
  · rintro (k | k) a b ta tb e
    · have w := spread l (fun _ => false) rfl rfl fun f m => along_ok _ _ (k f m)
      rw [w a ta, w b tb, e]
    · have w := spread l (fun j => decide (j = 3)) rfl rfl fun f m => against_ok _ _ (k f m)
      rw [w a ta, w b tb, e]
/-- **Then each two have met in one order only** -/
theorem then_once {h : List (Act Bool)} (l : Lawful Audit48.bn h) (k : NoMinus h) : InOneOrder h := fun u v m m' => by
  rcases (no_minus_is_one_lead l (fun e => by rw [e] at m; cases m)).1 k with q | q
  · exact absurd (q _ m') (by rw [(lead_not _ _ (q _ m)).1]; exact Bool.false_ne_true)
  · exact absurd (q _ m') (by rw [(lead_not _ _ (q _ m)).1]; exact Bool.false_ne_true)
/-- so an act and its turned round always bring a minus -/
theorem both_orders_bring_it {h : List (Act Bool)} (l : Lawful Audit48.bn h) {u v : Th Bool} (m : (u, v) ∈ h) (m' : (v, u) ∈ h) : ¬ NoMinus h := fun k => then_once l k u v m m'
/-- **and a name matters:** what has been done is not the same when x and y change names. -/
theorem then_it_leans {h : List (Act Bool)} (l : Lawful Audit48.bn h) (n : h ≠ []) (k : NoMinus h) : ¬ AuditOnce.Even h := fun e => by
  have no : ∀ x y : Bool, y = !x → (st x, st y) ∈ h → False := fun x y c m => by
    have q := e _ m; subst c
    have q : (st (!x), st (!!x)) ∈ h := q
    rw [Bool.not_not] at q; exact then_once l k _ _ m q
  rcases first_act l n with m | m
  · exact no false true rfl m
  · exact no true false rfl m
/-- "no minus is there" can be tested -/
theorem no_minus_testable : Testable (Always NoMinus) := always_testable _
/-- **and some world keeps it, goes on for ever, and lets each two that are there meet.** -/
theorem no_minus_can_go_on : ∃ W : World (List (Act Bool)), W.shows [] ∧ One W ∧ Always (Lawful Audit48.bn) W ∧ GoesOn W ∧ Always NoMinus W ∧
    ∀ h u v, W.shows h → There h u → There h v → Audit48.bn.other (kind Audit48.bn u) (kind Audit48.bn v) = true → ∃ g, W.shows g ∧ ((u, v) ∈ g ∨ (v, u) ∈ g) :=
  let ⟨W, i, one, l, g, _, _, m, k, _⟩ := each_two_meet_and_no_minus; ⟨W, i, one, l, g, fun h w a b => k h a b w, m⟩
end Lead
#print axioms Lead.no_minus_is_one_lead
#print axioms Lead.then_once
#print axioms Lead.both_orders_bring_it
#print axioms Lead.then_it_leans
#print axioms Lead.no_minus_testable
#print axioms Lead.no_minus_can_go_on
