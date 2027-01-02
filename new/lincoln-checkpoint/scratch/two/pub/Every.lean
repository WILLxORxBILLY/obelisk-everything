/-
Every.lean -- `Forced.one_act_is_enough` for every frame and every start. What that theorem says and does not say: see the header of `Forced.lean`. Lean 4.15.0, core only. No `sorry`. Imports Forced, and OnlyThoseTwo (Maldacena session, Dec 29).
A frame: meanings that add up, with a comparison that goes both ways, is silent to itself and adds up. `net F k`: the start items s, each with its meaning k s.
`one_act_any_start`  let whether two that are there get compared hang on what the two mean only, and let no shared turn change it. Then, if two start items are other and one act is done, each two others get compared, and it goes on for ever.
`any_two`            by `OnlyThoseTwo.spread`: shared turns carry any two others to any other two.
-/
import Forced
import OnlyThoseTwo
namespace Every
open Audit44 Th Happen Forced
variable {S M : Type} (F : OnlyThoseTwo.Frame M)
def net (k : S → M) : Net S M := ⟨k, F.add, F.B, F.comm, F.symm, F.self⟩
theorem new (a b : M) (h : F.B a b = true) : F.B (F.add a b) b = true := by rw [OnlyThoseTwo.B_add', h, F.self]; rfl
theorem any_two (does : M → M → Bool) (no_names : ∀ a m n, does (OnlyThoseTwo.turn F a m) (OnlyThoseTwo.turn F a n) = does m n) (j k j' k' : M) (o : F.B j k = true) (o' : F.B j' k' = true) : does j k = does j' k' := by
  have up : ∀ {m n m' n' : M}, F.B m n = true → F.B m' n' = true → does m n = true → does m' n' = true := fun h h' p =>
    OnlyThoseTwo.spread F (fun m n => does m n = true) (fun a m n q => (no_names a m n).trans q) h h' p
  cases a : does j k with
  | true => exact (up o o' a).symm
  | false => cases b : does j' k' with
    | true => rw [up o' o b] at a; cases a
    | false => rfl
/-- **One act is enough, for every start.** -/
theorem one_act_any_start (k : S → M) {x y : S} (xy : F.B (k x) (k y) = true) {W : World (List (Act S))} (one : One W) (l : Always (Lawful (net F k)) W)
    (does : M → M → Bool) (only_the_two : ∀ h u v, W.shows h → There h u → There h v → F.B (kind (net F k) u) (kind (net F k) v) = true → (Met W u v ↔ does (kind (net F k) u) (kind (net F k) v) = true))
    (no_names : ∀ a m n, does (OnlyThoseTwo.turn F a m) (OnlyThoseTwo.turn F a n) = does m n) (one_act : ∃ h, W.shows h ∧ h ≠ []) : EachTwo (net F k) W ∧ GoesOn W :=
  one_act_is_enough (net F k) (new F) xy one l does only_the_two (any_two F does no_names) one_act
end Every
#print axioms Every.any_two
#print axioms Every.one_act_any_start
