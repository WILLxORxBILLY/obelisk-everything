import Future
import Turns

/-! Constructive recovery in the table family, and the exact failure when
    even one unknown actor may intervene. No sign readout is assumed. -/
namespace Undo
open Turns Future
set_option autoImplicit false

def back : List X → List X
  | [] => []
  | a :: p => back p ++ [a,a,a]

variable {O Y L : Type} (c : Table) (v : X → O)

theorem left (p : List X) (x : X) : run (R c) (back p) (run (R c) p x) = x := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih =>
    change run _ (back (a :: p)) (run (R c) p (R c a x)) = x
    rw [back,run_append,ih]
    exact four c a x

theorem right (p : List X) (x : X) : run (R c) p (run (R c) (back p) x) = x := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih =>
    rw [back,run_append]
    change run _ p (R c a (R c a (R c a (R c a (run (R c) (back p) x))))) = x
    rw [four,ih]

/-- A single translation of continuations for all inputs and all readouts. -/
theorem restore (p t : List X) (x : X) :
    row (R c) v (run (R c) p x) (back p ++ t) = row (R c) v x t := by
  rw [row,run_append,left]
  rfl

theorem keeps (p : List X) : Keeps (R c) v p := by
  rintro x y ⟨t,e⟩
  exact ⟨back p ++ t,by rw [restore,restore]; exact e⟩

theorem known (q : X → Y) (h : Observable (R c) v q) :
    ∃ d : List X → State (R c) v → Y,
      ∀ p x, d p (record (R c) v (run (R c) p x)) = q x :=
  (actors_iff_recovery (R c) v).mp (fun a => keeps c v [a]) q h

/-- For a permutation action a disclosed label must resolve the induced
    permutation exactly on the observable quotient. -/
theorem label_iff (allow : List X → Prop) (tag : List X → L) :
    Recovers (R c) v allow tag (record (R c) v) ↔
    ∀ p s, allow p → allow s → tag p = tag s → ∀ x, Same (R c) v (run (R c) p x) (run (R c) s x) := by
  rw [recovers_iff]
  constructor
  · intro ok p s hp hs eq x
    let y := run (R c) (back s) (run (R c) p x)
    have e : run (R c) s y = run (R c) p x := right c _ _
    have same : Same (R c) v x y := (record_eq _ _ _ _).mp
      (ok p s hp hs eq x y (by rw [e]; exact fun _ => rfl))
    rw [← e]
    exact fun w => (same_after _ _ s x y same w).symm
  · intro ok p s hp hs eq x y h
    apply (record_eq _ _ _ _).mpr
    have e : Same (R c) v (run (R c) s x) (run (R c) s y) :=
      fun w => (ok p s hp hs eq x w).symm.trans (h w)
    simpa only [left] using same_after _ _ (back s) _ _ e

/-- A single intervening step, with the step count disclosed but no actor
    label or intervening observation. The actor may be silent. -/
theorem hidden (q : X → Y) :
    (∃ d : State (R c) v → Y, ∀ a x, d (record (R c) v (R c a x)) = q x) ↔
    ∀ x y, q x = q y := by
  constructor
  · rintro ⟨d,h⟩ x y
    have fixedAt (u : X) : R c u u = u :=
      (fixed _ _ _).mpr (by simp [Active,self])
    have inv (a u : X) : q u = q (R c a u) :=
      (h a u).symm.trans (by simpa only [fixedAt] using h (R c a u) (R c a u))
    obtain ⟨a,b,e⟩ := two_steps c x y
    exact (inv a x).trans ((inv b _).trans (congrArg q e))
  · intro h
    exact ⟨fun _ => q (false,0),fun _ _ => h _ _⟩

#print axioms left
#print axioms right
#print axioms restore
#print axioms keeps
#print axioms known
#print axioms label_iff
#print axioms hidden
end Undo
