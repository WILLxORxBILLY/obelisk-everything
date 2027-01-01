/-
AuditMirror.lean -- audit of Mirror.lean (round 57). Lean 4.15.0, core only. No `sorry`. Imports Mirror, AuditOnce.
1. `old`                 claim 1 and the heart of claim 2 are round 48: `AuditOnce.swap_ne`, `the_first_leans`, `never_even_twice`. Used here as they are.
2. `one_world_up_to_names` any law in the constructions, from the one first act or from the other: the two runs are each other's mirror, for ever. So up to names there is one run, and the bit says nothing of the world.
3. `any_act_by_some_law` after the first act nothing is fixed: for every history with an act, and every act, some law in the constructions picks it. So "who acts next" is left to the law, all of it.
4. `each_round_again`    if the law reads only the set of things that are there: at the end of every round that set is its own mirror, and no law in the constructions picks a single act. So a run in rounds pays a bit each round.
5. `lone_is_forced`      the other side of claim 2: where just one of the acts that may be done is kept by all the symmetries, every law in the constructions that picks one picks that.
-/
import Mirror
import AuditOnce
namespace AuditMirror
open Mirror Th
/-! ## 2. Up to names -/
/-- the history after n more acts, from the first act a -/
def grow (law : List Th → Th) (a : Th) : Nat → List Th | 0 => [a] | n + 1 => law (grow law a n) :: grow law a n
theorem grow_ne (law : List Th → Th) (a : Th) : ∀ n, grow law a n ≠ [] | 0 => List.cons_ne_nil _ _ | _ + 1 => List.cons_ne_nil _ _
/-- **One run, up to names.** -/
theorem one_world_up_to_names (law : List Th → Th) (s : ∀ h, h ≠ [] → law (mirH h) = mir (law h)) (a : Th) : ∀ n, grow law (mir a) n = mirH (grow law a n)
  | 0 => rfl
  | n + 1 => by show law (grow law (mir a) n) :: grow law (mir a) n = mir (law (grow law a n)) :: mirH (grow law a n); rw [one_world_up_to_names law s a n, s _ (grow_ne law a n)]
/-! ## 3. The law is open -/
theorem any_act_by_some_law {h : List Th} (ne : h ≠ []) (t : Th) : ∃ law : List Th → Th, (∀ k, k ≠ [] → law (mirH k) = mir (law k)) ∧ law h = t := by
  let raw : List Th → Th := fun k => if k = h then t else if k = mirH h then mir t else t
  have m : mirH h ≠ h := by cases h with
    | nil => exact absurd rfl ne
    | cons a l => exact history_breaks a l
  refine ⟨lift raw t, (one_bit_is_enough raw t).1, ?_⟩
  have r1 : raw h = t := if_pos rfl
  have r2 : raw (mirH h) = mir t := by show (if mirH h = h then t else if mirH h = mirH h then mir t else t) = _; rw [if_neg m, if_pos rfl]
  unfold lift; rw [if_neg ne]
  cases bit h
  · exact r1
  · show mir (raw (mirH h)) = t; rw [r2, mir_mir]
/-! ## 4. If only the set is kept -/
open Audit44 Happen Once in
/-- **Every round again.** P: what is there after n rounds of all ready acts. -/
theorem each_round_again (n : Nat) (law : (Audit44.Th Bool → Prop) → Audit44.Th Bool) (s : ∀ P, law (fun a => P (Once.swap a)) = Once.swap (law P)) : False := by
  let P : Audit44.Th Bool → Prop := fun a => Audit44.Right Once.bn a ∧ Audit44.depth a ≤ n
  have e : (fun a => P (Once.swap a)) = P := funext fun a => propext ⟨fun ⟨r, d⟩ => ⟨by have := Once.right_swap r; rwa [Once.swap_swap] at this, by rwa [Once.depth_swap] at d⟩, fun ⟨r, d⟩ => ⟨Once.right_swap r, by rw [Once.depth_swap]; exact d⟩⟩
  have := s P; rw [e] at this; exact AuditOnce.swap_ne _ this.symm
/-! ## 5. A lone one is forced -/
/-- G: the symmetries of a state, each with what it does to acts. may: the acts that may be done. pick: what a law in the constructions does at this state, so each symmetry keeps it. -/
theorem lone_is_forced {Sym Act : Type} (does : Sym → Act → Act) (may : Act → Prop) {pick lone : Act} (allowed : may pick) (kept : ∀ g, does g pick = pick) (only : ∀ a, may a → (∀ g, does g a = a) → a = lone) : pick = lone := only pick allowed kept
end AuditMirror
#print axioms AuditMirror.one_world_up_to_names
#print axioms AuditMirror.any_act_by_some_law
#print axioms AuditMirror.each_round_again
#print axioms AuditMirror.lone_is_forced
