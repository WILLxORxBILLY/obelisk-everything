import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Group.Defs

/-! Greedy extension of a binary subspace avoiding a forbidden set. -/
set_option autoImplicit false
namespace Directions
open Finset
variable {G : Type} [AddCommGroup G] [DecidableEq G] [Fintype G]

/-- If every triple of generators has a forbidden nonempty subset sum,
    then four times the forbidden set covers the size of the space.
    For the application the set includes zero, so dependent triples
    automatically satisfy the hypothesis in characteristic two. -/
theorem bound (s : Finset G)
    (hit : ∀ a b c : G, a ∈ s ∨ b ∈ s ∨ b+a ∈ s ∨
      c ∈ s ∨ c+a ∈ s ∨ c+b ∈ s ∨ c+b+a ∈ s) :
    Fintype.card G ≤ 4 * s.card := by
  by_contra small
  have escape : ∀ t : Finset G, t.card < Fintype.card G → ∃ x, x ∉ t := by
    intro t h
    by_contra! all
    have e : t = univ := eq_univ_of_forall all
    rw [e,card_univ] at h
    exact (lt_irrefl _) h
  have grow : ∀ (t : Finset G) (d : G),
      (t ∪ t.image (fun x => x - d)).card ≤ 2*t.card := by
    intro t d
    exact (card_union_le _ _).trans (by
      have hh := card_image_le (s := t) (f := fun x => x - d)
      omega)
  have avoid : ∀ (t : Finset G) (d x : G),
      x ∉ t ∪ t.image (fun y => y - d) → x ∉ t ∧ x+d ∉ t := by
    intro t d x hx
    refine ⟨fun h => hx (mem_union_left _ h),fun h => hx (mem_union_right _ ?_)⟩
    exact mem_image.mpr ⟨x+d,h,add_sub_cancel_right _ _⟩
  obtain ⟨a,ha⟩ := escape s (by omega)
  let t := s ∪ s.image (fun y => y-a)
  have ht : t.card ≤ 2*s.card := grow s a
  obtain ⟨b,hb⟩ := escape t (by omega)
  obtain ⟨c,hc⟩ := escape _ (lt_of_le_of_lt (grow t b) (by omega))
  obtain ⟨b0,b1⟩ := avoid s a b hb
  obtain ⟨c0,c1⟩ := avoid t b c hc
  obtain ⟨c00,c01⟩ := avoid s a c c0
  obtain ⟨c10,c11⟩ := avoid s a (c+b) c1
  exact (hit a b c).elim ha (fun f => f.elim b0 (fun g => g.elim b1
    (fun i => i.elim c00 (fun j => j.elim c01 (fun k => k.elim c10 c11)))))

theorem nine (bad : Finset G) (nz : 0 ∉ bad) (size : Fintype.card G = 512)
    (hit : ∀ a b c : G, let s := insert 0 bad
      a ∈ s ∨ b ∈ s ∨ b+a ∈ s ∨ c ∈ s ∨ c+a ∈ s ∨ c+b ∈ s ∨ c+b+a ∈ s) :
    127 ≤ bad.card := by
  have h := bound (insert 0 bad) hit
  rw [card_insert_of_notMem nz, size] at h
  omega

#print axioms bound
#print axioms nine
end Directions
