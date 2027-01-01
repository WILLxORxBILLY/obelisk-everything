/-
Once.lean -- each two in both orders, or each two once? Lean 4.15.0, core only. No `sorry`. Imports Audit48 (the audit of Own.lean).
The audit found a rule that can be tested, names nothing, makes each two that are there meet once, and never lets both ways round be there (`Audit48.once_is_enough`). What does "once" cost?
1. `all_is_even`     where all of it is made (each two in both orders), what is made in the end is the same when x and y change names.
2. `once_leans`      where each two meet in one order only, and anything happens at all, what is made is NOT the same when x and y change names: one of the two was named first.
3. `it_does_not_say` and the rule does not say which: for each world that keeps it there is one with the names changed that keeps it too, and goes on if the first does.
(Header corrected after `AuditOnce`.) 2 is for a world that goes one way (`AuditOnce.side_by_side_does_not_lean`). One act at a time, the first act leans under any rule (`the_first_leans`); with both orders it is evened out over the whole run. 3 is so for own step too (`own_step_does_not_say_either`).
"Once" does not keep every minus out (`once_lets_a_minus_in`). What does is in `Lead.lean`.
-/
import Audit48
namespace Once
open Audit44 Th Happen Audit48
abbrev bn := Audit46.bareNet
/-- x and y change names -/
def swap : Th Bool → Th Bool | st b => st (!b) | two u v => two (swap u) (swap v)
def swapAct (e : Act Bool) : Act Bool := (swap e.1, swap e.2)
theorem swap_swap (a : Th Bool) : swap (swap a) = a := by
  induction a with
  | st b => show st (!!b) = st b; rw [Bool.not_not]
  | two u v iu iv => show two _ _ = _; rw [iu, iv]
theorem swapAct_swapAct (e : Act Bool) : swapAct (swapAct e) = e := by show (swap (swap e.1), swap (swap e.2)) = e; rw [swap_swap, swap_swap]
/-- the same on meanings: 1 and 2 change places -/
def sk (k : Fin 4) : Fin 4 := if k = 1 then 2 else if k = 2 then 1 else k
theorem sk_plus : ∀ j k : Fin 4, Count.plus (sk j) (sk k) = sk (Count.plus j k) := by decide
theorem sk_other : ∀ j k : Fin 4, Count.other (sk j) (sk k) = Count.other j k := by decide
theorem kind_swap (a : Th Bool) : kind bn (swap a) = sk (kind bn a) := by
  induction a with
  | st b => cases b <;> decide
  | two u v iu iv => show Count.plus (kind bn (swap u)) (kind bn (swap v)) = _; rw [iu, iv]; exact sk_plus _ _
theorem other_swap (a b : Th Bool) : bn.other (kind bn (swap a)) (kind bn (swap b)) = bn.other (kind bn a) (kind bn b) := by rw [kind_swap, kind_swap]; exact sk_other _ _
theorem depth_swap (a : Th Bool) : depth (swap a) = depth a := by
  induction a with
  | st b => rfl
  | two u v iu iv => show max (depth (swap u)) (depth (swap v)) + 1 = _; rw [iu, iv]; rfl
theorem right_swap {a : Th Bool} (r : Right bn a) : Right bn (swap a) := by
  induction a with
  | st b => trivial
  | two u v iu iv => exact ⟨iu r.1, iv r.2.1, (other_swap u v).trans r.2.2⟩
/-- it is made at some time -/
def Made (W : World (List (Act Bool))) (a : Th Bool) : Prop := ∃ h, W.shows h ∧ There h a
/-- **Each two in both orders: no name matters.** -/
theorem all_is_even {W : World (List (Act Bool))} (l : Always (Lawful bn) W) (all : All bn W) (a : Th Bool) : Made W a ↔ Made W (swap a) :=
  have made : ∀ b, Right bn b ↔ Made W b := fun b => ⟨all b, fun ⟨h, s, t⟩ => lawful_right bn (l h s) b t⟩
  ⟨fun m => all _ (right_swap ((made a).2 m)), fun m => all _ (by have := right_swap ((made _).2 m); rwa [swap_swap] at this)⟩
/-- **Each two in one order: as soon as anything happens, a name matters.** -/
theorem once_leans {W : World (List (Act Bool))} (one : One W) (l : Always (Lawful bn) W) (o : Always InOneOrder W) (some : ∃ h, W.shows h ∧ h ≠ []) : ¬ ∀ a, Made W a → Made W (swap a) := fun e => by
  obtain ⟨h, s, n⟩ := some
  have no : ∀ x y : Bool, y = !x → (st x, st y) ∈ h → False := fun x y c m => by
    obtain ⟨g, sg, tg⟩ := e (two (st x) (st y)) ⟨h, s, m⟩
    have tg : (st (!x), st (!y)) ∈ g := tg
    subst c; rw [Bool.not_not] at tg
    rcases one g h sg s with q | q
    · exact o h s _ _ m (q.subset tg)
    · exact o g sg _ _ (q.subset m) tg
  rcases first_act (l h s) n with m | m
  · exact no false true rfl m
  · exact no true false rfl m
theorem mem_swap {h : List (Act Bool)} {u v : Th Bool} : (u, v) ∈ h.map swapAct ↔ (swap u, swap v) ∈ h :=
  ⟨fun m => by obtain ⟨e, k, q⟩ := List.mem_map.1 m; have : e = swapAct (u, v) := by rw [← q, swapAct_swapAct]
               rw [this] at k; exact k, fun m => List.mem_map.2 ⟨_, m, swapAct_swapAct (u, v)⟩⟩
theorem there_swap {h : List (Act Bool)} {a : Th Bool} : There (h.map swapAct) a ↔ There h (swap a) := by
  cases a with
  | st b => exact Iff.rfl
  | two u v => exact mem_swap
theorem lawful_swap : ∀ {h : List (Act Bool)}, Lawful bn h → Lawful bn (h.map swapAct)
  | [], _ => trivial
  | (u, v) :: h, l => ⟨lawful_swap l.1, there_swap.2 (by rw [swap_swap]; exact l.2.1), there_swap.2 (by rw [swap_swap]; exact l.2.2.1), (other_swap u v).trans l.2.2.2.1, fun m => l.2.2.2.2 (by have := mem_swap.1 m; rwa [swap_swap, swap_swap] at this)⟩
theorem once_swap : ∀ {h : List (Act Bool)}, OnceInStep bn h → OnceInStep bn (h.map swapAct)
  | [], _ => trivial
  | (u, v) :: h, o => ⟨once_swap o.1, fun m => o.2.1 (by have k : (swap (swap v), swap (swap u)) ∈ h := mem_swap.1 m; rwa [swap_swap, swap_swap] at k), fun p q tp tq k d => by
      have d : max (depth p) (depth q) < max (depth (swap u)) (depth (swap v)) := d
      rw [depth_swap, depth_swap] at d
      have := o.2.2 (swap p) (swap q) (there_swap.1 tp) (there_swap.1 tq) ((other_swap p q).trans k) (by show max (depth (swap p)) (depth (swap q)) < max (depth u) (depth v); rw [depth_swap, depth_swap]; exact d)
      exact this.imp mem_swap.2 mem_swap.2⟩
/-- the world with the names changed -/
def mirror (W : World (List (Act Bool))) : World (List (Act Bool)) := ⟨fun g => W.shows (g.map swapAct), fun {g h} (a : g <:+ h) b => W.down (show g.map swapAct <:+ h.map swapAct from by obtain ⟨k, e⟩ := a; exact ⟨k.map swapAct, by rw [← List.map_append, e]⟩) b⟩
theorem map_map (h : List (Act Bool)) : (h.map swapAct).map swapAct = h := by rw [List.map_map]; exact (List.map_congr_left fun e _ => swapAct_swapAct e).trans (List.map_id _)
/-- **The rule does not say which is first.** -/
theorem it_does_not_say {W : World (List (Act Bool))} (i : W.shows []) (one : One W) (l : Always (Lawful bn) W) (o : Always (OnceInStep bn) W) (g : GoesOn W) :
    (mirror W).shows [] ∧ One (mirror W) ∧ Always (Lawful bn) (mirror W) ∧ Always (OnceInStep bn) (mirror W) ∧ GoesOn (mirror W) ∧ ∀ u v, (∃ h, (mirror W).shows h ∧ (u, v) ∈ h) ↔ ∃ h, W.shows h ∧ (swap u, swap v) ∈ h := by
  have back : ∀ g h : List (Act Bool), g.map swapAct <:+ h.map swapAct → g <:+ h := fun g h ⟨k, e⟩ => ⟨k.map swapAct, by have := congrArg (List.map swapAct) e; rwa [List.map_append, map_map, map_map] at this⟩
  refine ⟨i, fun a b sa sb => (one _ _ sa sb).imp (back _ _) (back _ _), fun h s => ?_, fun h s => ?_, fun h s => ?_, fun u v => ⟨fun ⟨h, s, m⟩ => ⟨_, s, mem_swap.2 (by rw [swap_swap, swap_swap]; exact m)⟩, fun ⟨h, s, m⟩ => ⟨h.map swapAct, by show W.shows _; rw [map_map]; exact s, mem_swap.2 m⟩⟩⟩
  · have := lawful_swap (l _ s); rwa [map_map] at this
  · have := once_swap (o _ s); rwa [map_map] at this
  · obtain ⟨e, s'⟩ := g _ s; exact ⟨swapAct e, by show W.shows (swapAct (swapAct e) :: h.map swapAct); rw [swapAct_swapAct]; exact s'⟩
end Once
#print axioms Once.all_is_even
#print axioms Once.once_leans
#print axioms Once.it_does_not_say
