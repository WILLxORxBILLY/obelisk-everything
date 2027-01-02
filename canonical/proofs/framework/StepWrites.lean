import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # A step that leaves its mark on light writes, and it has just three sides. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 602)
Points P and links L; pts e are the two points of the link e, and no two links have the same two. Two kinds of acts (step 562): a thing steps over the link e and changes the number there (step e), and the number on e is counted (mark e). As words: a set of points, the links whose number is changed, and the links whose number is read. Two words are other if they share an odd number of points, each change met by a read counted as one more.
1. `step_mark`, `step_step`, `mark_mark`  which acts are other: a step and the mark of its own link; two steps that share just one point; no two marks.
2. `writes`       a step is other to its mark, to a step at its one end and to a step at its other end. If these two do not touch, the three are silent to each other.
3. `never_three`  three different steps, silent to each other, are never all other to one step.
4. `two_ends`     two of them that are, touch it at different ends. So of three acts that a step writes on, one is its mark and the others lie one at each end: what was, what comes, and the light. -/
open Finset
namespace StepWrites
variable {P L : Type*} [DecidableEq P] [DecidableEq L]
abbrev Word (P L : Type*) := Finset P × Finset L × Finset L
def other (u v : Word P L) : Prop := ((u.1 ∩ v.1).card + (u.2.1 ∩ v.2.2).card + (u.2.2 ∩ v.2.1).card) % 2 = 1
def step (pts : L → Finset P) (e : L) : Word P L := (pts e, {e}, ∅)
def mark (e : L) : Word P L := (∅, ∅, {e})
theorem step_mark (pts : L → Finset P) (e f : L) : other (step pts e) (mark f) ↔ e = f := by
  unfold other step mark
  by_cases h : e = f
  · subst h; simp
  · have z : ({e} : Finset L) ∩ {f} = ∅ := by ext i; simp; grind
    simp [h, z]
theorem step_step (pts : L → Finset P) (e f : L) : other (step pts e) (step pts f) ↔ (pts e ∩ pts f).card % 2 = 1 := by simp [other, step]
theorem mark_mark (e f : L) : ¬ other (mark e : Word P L) (mark f) := by simp [other, mark]
theorem writes (pts : L → Finset P) (e f g : L) (hf : (pts e ∩ pts f).card = 1) (hg : (pts e ∩ pts g).card = 1) (apart : Disjoint (pts f) (pts g)) (ef : e ≠ f) (eg : e ≠ g) :
    (other (step pts e) (mark e) ∧ other (step pts e) (step pts f) ∧ other (step pts e) (step pts g)) ∧ ¬ other (step pts f) (mark e) ∧ ¬ other (step pts g) (mark e) ∧ ¬ other (step pts f) (step pts g) := by
  refine ⟨⟨(step_mark _ _ _).2 rfl, (step_step _ _ _).2 (by rw [hf]), (step_step _ _ _).2 (by rw [hg])⟩, fun h => ef ((step_mark _ _ _).1 h).symm, fun h => eg ((step_mark _ _ _).1 h).symm, fun h => ?_⟩
  rw [step_step, disjoint_iff_inter_eq_empty.1 apart] at h; simp at h
/-- two different links that share a point are other -/
theorem share (pts : L → Finset P) (two : ∀ e, (pts e).card = 2) (one : Function.Injective pts) {f g : L} (ne : f ≠ g) {x : P} (xf : x ∈ pts f) (xg : x ∈ pts g) : other (step pts f) (step pts g) := by
  rw [step_step]
  have pos : 0 < (pts f ∩ pts g).card := card_pos.2 ⟨x, mem_inter.2 ⟨xf, xg⟩⟩
  have le : (pts f ∩ pts g).card ≤ 2 := (two f) ▸ card_le_card inter_subset_left
  have n2 : (pts f ∩ pts g).card ≠ 2 := fun h => ne (one (by
    have a := eq_of_subset_of_card_le (inter_subset_left : pts f ∩ pts g ⊆ pts f) (by rw [two f, h])
    have b := eq_of_subset_of_card_le (inter_subset_right : pts f ∩ pts g ⊆ pts g) (by rw [two g, h])
    exact a.symm.trans b))
  omega
theorem two_ends (pts : L → Finset P) (two : ∀ e, (pts e).card = 2) (one : Function.Injective pts) (e f g : L) (ne : f ≠ g) (silent : ¬ other (step pts f) (step pts g)) : Disjoint (pts e ∩ pts f) (pts e ∩ pts g) := by
  rw [disjoint_left]
  intro x a b
  exact silent (share pts two one ne (mem_inter.1 a).2 (mem_inter.1 b).2)
theorem never_three (pts : L → Finset P) (two : ∀ e, (pts e).card = 2) (one : Function.Injective pts) (e f g h : L) (fg : f ≠ g) (fh : f ≠ h) (gh : g ≠ h)
    (hf : other (step pts e) (step pts f)) (hg : other (step pts e) (step pts g)) (hh : other (step pts e) (step pts h))
    (a : ¬ other (step pts f) (step pts g)) (b : ¬ other (step pts f) (step pts h)) (c : ¬ other (step pts g) (step pts h)) : False := by
  have d1 := two_ends pts two one e f g fg a
  have d2 := two_ends pts two one e f h fh b
  have d3 := two_ends pts two one e g h gh c
  rw [step_step] at hf hg hh
  have u : ((pts e ∩ pts f) ∪ (pts e ∩ pts g) ∪ (pts e ∩ pts h)).card = (pts e ∩ pts f).card + (pts e ∩ pts g).card + (pts e ∩ pts h).card := by
    rw [card_union_of_disjoint (disjoint_union_left.2 ⟨d2, d3⟩), card_union_of_disjoint d1]
  have s : ((pts e ∩ pts f) ∪ (pts e ∩ pts g) ∪ (pts e ∩ pts h)).card ≤ 2 := (two e) ▸ card_le_card (union_subset (union_subset inter_subset_left inter_subset_left) inter_subset_left)
  omega
end StepWrites
#print axioms StepWrites.writes
#print axioms StepWrites.two_ends
#print axioms StepWrites.never_three
