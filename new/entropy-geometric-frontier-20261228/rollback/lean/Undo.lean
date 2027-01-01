import Terminal
import Mathlib.Data.Fintype.EquivFin

/-! Reverse input is absent. A letter is the entire authenticated event payload.
    Reversed prefixes let cons denote adding the newest event. -/
namespace Undo
open Nine Paired
set_option autoImplicit false
set_option maxHeartbeats 15000000
set_option maxRecDepth 8192

variable {A S : Type*} (ok : List A → Prop) (code : List A → S)
    (back : S → Option (A × S))

def Exact : Prop :=
    back (code []) = none ∧
    ∀ w a, ok (a::w) → ok w ∧ back (code (a::w)) = some (a, code w)

theorem separation (hx : Exact ok code back) :
    ∀ w v, ok w → ok v → code w = code v → w = v := by
  intro w
  induction w with
  | nil =>
    intro v _ hv h
    cases v with
    | nil => rfl
    | cons a v =>
      have h' := congrArg back h
      rw [hx.1, (hx.2 v a hv).2] at h'
      contradiction
  | cons a w ih =>
    intro v hw hv h
    have h' := congrArg back h
    rw [(hx.2 w a hw).2] at h'
    cases v with
    | nil =>
      rw [hx.1] at h'
      contradiction
    | cons b v =>
      rw [(hx.2 v b hv).2, Option.some.injEq, Prod.mk.injEq] at h'
      exact congrArg₂ List.cons h'.1 (ih v (hx.2 w a hw).1 (hx.2 v b hv).1 h'.2)

theorem realization (closed : ∀ w a, ok (a::w) → ok w)
    (sep : ∀ w v, ok w → ok v → code w = code v → w = v) :
    ∃ decoder, Exact ok code decoder := by
  classical
  let result : List A → Option (A × S) := fun w => match w with
    | [] => none
    | a::v => some (a, code v)
  let dec : S → Option (A × S) := fun x =>
    if h : ∃ w, ok w ∧ code w = x then result h.choose else none
  have aux (w : List A) (hw : ok w) : dec (code w) = result w := by
    have ex : ∃ v, ok v ∧ code v = code w := ⟨w, hw, rfl⟩
    simp only [dec, dite_eq_left ex]
    rw [sep _ _ ex.choose_spec.1 hw ex.choose_spec.2]
  by_cases hz : ok []
  · exact ⟨dec, aux [] hz, fun w a h => ⟨closed w a h, aux _ h⟩⟩
  · have never (w : List A) : ¬ok w := by
      induction w with
      | nil => exact hz
      | cons a w ih => exact fun h => ih (closed w a h)
    exact ⟨fun _ => none, rfl, fun w a h => (never _ h).elim⟩

theorem capacity [Fintype S] (hx : Exact ok code back)
    (routes : List (List A)) (uniq : routes.Nodup) (live : ∀ w ∈ routes, ok w) :
    routes.length ≤ Fintype.card S := by
  classical
  have nd := uniq.map_on (f := code) fun x hx' y hy => separation ok code back hx
    x y (live x hx') (live y hy)
  simpa only [List.toFinset_card_of_nodup nd, List.length_map] using
    Finset.card_le_univ (routes.map code).toFinset

theorem with_observation {O : Type*} [Fintype S]
    (read : List A → O) (decoder : O × S → Option (A × O × S))
    (hx : Exact ok (fun w => (read w, code w)) decoder)
    (routes : List (List A)) (uniq : routes.Nodup) (live : ∀ w ∈ routes, ok w)
    (o : O) (obs : ∀ w ∈ routes, read w = o) :
    routes.length ≤ Fintype.card S := by
  classical
  have nd := uniq.map_on (f := code) fun x hx' y hy h => separation _ _ _ hx
    x y (live x hx') (live y hy) (Prod.ext ((obs _ hx').trans (obs _ hy).symm) h)
  simpa only [List.toFinset_card_of_nodup nd, List.length_map] using
    Finset.card_le_univ (routes.map code).toFinset

/-! Net grade, actual E event, and all 44 successful words of the earlier Lean enumeration. -/
def issued (w : List Nat) : List Nat := w.take 4 ++ [4] ++ w.drop 4
def layer (L : List (List Nat)) (n : Nat) :=
  (L.map fun w => ((issued w).take n).reverse).eraseDups
def grades (w : List Nat) : Grade :=
  w.foldl (fun g a => g ^^^ (if a == 4 then 0 else call a)) 128
def census (L : List (List Nat)) :=
  (List.range 10).map fun n => (layer L n).length
def allNodes := (List.range 10).flatMap (layer orders)
def roster := allNodes.map grades
def peak := allNodes.filter (fun w => grades w == 128)
def stats (L : List (List Nat)) :=
  (List.range 10).map fun n =>
    let v := (layer L n).map grades
    (v.eraseDups.map fun x => v.count x).foldl max 0

theorem widths :
    census orders = [1,2,6,10,24,24,32,44,44,44] ∧
    census routes16 = [1,2,4,4,4,4,8,16,16,16] := by decide

theorem carriers :
    stats orders = [1,1,2,3,4,4,10,10,22,44] ∧
    stats routes16 = [1,1,1,2,4,4,4,4,8,16] := by decide

theorem all_rollback :
    allNodes.length = 231 ∧ peak.length = 59 ∧ peak.Nodup ∧
    (roster.eraseDups.map fun x => roster.count x).foldl max 0 = 59 := by decide

theorem grade_rollback [Fintype S] (keep : List Nat → S)
    (decoder : Grade × S → Option (Nat × Grade × S))
    (hx : Exact (fun w => w ∈ allNodes) (fun w => (grades w, keep w)) decoder) :
    59 ≤ Fintype.card S := by
  have b := with_observation _ keep grades decoder hx peak all_rollback.2.2.1
    (fun w h => (List.mem_filter.mp h).1) 128
    (fun w h => eq_of_beq (List.mem_filter.mp h).2)
  exact all_rollback.2.1 ▸ b

end Undo

namespace Undo
set_option maxHeartbeats 18000000
set_option maxRecDepth 8192
theorem distinct_nodes : allNodes.Nodup := by decide

theorem standalone {S : Type*} [Fintype S] (keep : List Nat → S)
    (decoder : S → Option (Nat × S))
    (hx : Exact (fun w => w ∈ allNodes) keep decoder) :
    231 ≤ Fintype.card S := by
  have h := capacity _ _ _ hx allNodes distinct_nodes (fun _ x => x)
  rwa [all_rollback.1] at h
end Undo

#print axioms Undo.separation
#print axioms Undo.realization
#print axioms Undo.capacity
#print axioms Undo.with_observation
#print axioms Undo.widths
#print axioms Undo.carriers
#print axioms Undo.all_rollback
#print axioms Undo.grade_rollback
#print axioms Undo.distinct_nodes
#print axioms Undo.standalone
