import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # Going and writing on one net. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 606)
Words of step 602: a set of points, the links whose number is changed, the links whose number is read. What two others make is what is in just one of them.
1. `charge_make`  each word with an even number of points has a charge, 0 or 1. What u and v make has the charges of both, and one more if they are other.
2. `made_one`     steps and marks have the charge 1. So all that is made has the charge 1.
3. `star`         all steps at one place at once, with d links there: the charge is 1, 1, 0, 0, 1, 1 for d = 1 to 6. So with three links it is never made.
4. `star_facts`   it is other to the marks of its own links, each of them, and to no step there if d is 3. -/
open Finset
open scoped symmDiff
namespace AllAtOnce
variable {P L : Type*} [DecidableEq P] [DecidableEq L]
abbrev Word (P L : Type*) := Finset P × Finset L × Finset L
def meet (u v : Word P L) : ℕ := (u.1 ∩ v.1).card + (u.2.1 ∩ v.2.2).card + (u.2.2 ∩ v.2.1).card
def other (u v : Word P L) : Prop := meet u v % 2 = 1
instance (u v : Word P L) : Decidable (other u v) := inferInstanceAs (Decidable (_ = _))
def make (u v : Word P L) : Word P L := (u.1 ∆ v.1, u.2.1 ∆ v.2.1, u.2.2 ∆ v.2.2)
def even (u : Word P L) : Prop := u.1.card % 2 = 0
def charge (u : Word P L) : ℕ := (u.1.card / 2 + (u.2.1 ∩ u.2.2).card) % 2
theorem just_one {A : Type*} [DecidableEq A] (S T : Finset A) : (S ∆ T).card + 2 * (S ∩ T).card = S.card + T.card := by
  have a := card_sdiff_add_card_inter S T
  have b := card_sdiff_add_card_inter T S
  have c : (S ∆ T).card = (S \ T).card + (T \ S).card := by
    rw [show S ∆ T = (S \ T) ∪ (T \ S) from rfl, card_union_of_disjoint disjoint_sdiff_sdiff]
  rw [inter_comm T S] at b
  omega
theorem split {A : Type*} [DecidableEq A] (S T U W : Finset A) : (S ∆ T) ∩ (U ∆ W) = ((S ∩ U) ∆ (S ∩ W)) ∆ ((T ∩ U) ∆ (T ∩ W)) := by
  ext x; simp only [mem_inter, mem_symmDiff]; tauto
theorem charge_make (u v : Word P L) (hu : even u) (hv : even v) : even (make u v) ∧ charge (make u v) = (charge u + charge v + meet u v) % 2 := by
  unfold even charge meet make at *
  have p := just_one u.1 v.1
  have q := just_one ((u.2.1 ∩ u.2.2) ∆ (u.2.1 ∩ v.2.2)) ((v.2.1 ∩ u.2.2) ∆ (v.2.1 ∩ v.2.2))
  have q1 := just_one (u.2.1 ∩ u.2.2) (u.2.1 ∩ v.2.2)
  have q2 := just_one (v.2.1 ∩ u.2.2) (v.2.1 ∩ v.2.2)
  have c : (u.2.2 ∩ v.2.1).card = (v.2.1 ∩ u.2.2).card := by rw [inter_comm]
  simp only [split, c]
  omega
inductive Made (S : Word P L → Prop) : Word P L → Prop
  | start {u} : S u → Made S u
  | make {u v} : Made S u → Made S v → other u v → Made S (make u v)
theorem made_one (S : Word P L → Prop) (h : ∀ u, S u → even u ∧ charge u = 1) {u : Word P L} (m : Made S u) : even u ∧ charge u = 1 := by
  induction m with
  | start s => exact h _ s
  | make _ _ o iu iv =>
    obtain ⟨e, c⟩ := charge_make _ _ iu.1 iv.1
    refine ⟨e, ?_⟩
    unfold other at o
    rw [c, iu.2, iv.2]; omega
/-- a place 0 with six links, to the points 1 to 6 -/
def step (e : Fin 6) : Word (Fin 7) (Fin 6) := ({0, e.succ}, {e}, ∅)
def mark (e : Fin 6) : Word (Fin 7) (Fin 6) := (∅, ∅, {e})
def atOnce (d : ℕ) : Word (Fin 7) (Fin 6) := ((List.finRange 6).filter (·.val < d)).foldl (fun w e => make w (step e)) (∅, ∅, ∅)
theorem star : (List.range 7).map (fun d => charge (atOnce d)) = [0, 1, 1, 0, 0, 1, 1] := by decide
theorem star_facts : (∀ e : Fin 6, other (atOnce 3) (mark e) ↔ e.val < 3) ∧ (∀ e : Fin 6, other (atOnce 6) (mark e)) ∧ ∀ e : Fin 6, e.val < 3 → ¬ other (atOnce 3) (step e) := by decide
theorem three_never_made (S : Word (Fin 7) (Fin 6) → Prop) (h : ∀ u, S u → even u ∧ charge u = 1) : ¬ Made S (atOnce 3) := fun m => by
  have := (made_one S h m).2
  revert this; decide
end AllAtOnce
#print axioms AllAtOnce.charge_make
#print axioms AllAtOnce.made_one
#print axioms AllAtOnce.star
#print axioms AllAtOnce.star_facts
#print axioms AllAtOnce.three_never_made
