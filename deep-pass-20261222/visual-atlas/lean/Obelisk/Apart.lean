/-
  Lemma 3 of RESULTS.md: a connected family with more than three members, in which no two members have the same relations, is mixing. Agent-written.
  Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Main

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

variable {V : Type*} [Fintype V] [AddCommGroup V] [DecidableEq V] {C : Comparison V} {M : Finset V}

/-- the comparison tells any two members apart: no two have the same relation to every member -/
def ToldApart (C : Comparison V) (M : Finset V) : Prop := ∀ a ∈ M, ∀ b ∈ M, (∀ x ∈ M, C.form x a = C.form x b) → a = b

/-- **Lemma 3 (a).** -/
theorem told_apart_mixing (hM : Closed C M) (hcon : Connected C M) (big : 3 < M.card) (apart : ToldApart C M) : Mixing C M := by
  intro z hz v hv hzv
  by_contra hno
  push_neg at hno
  have vz : C.form v z = 1 := other_symm hzv
  have zv : C.form z v = 1 := hzv
  -- suppose no two common neighbours of z and v are other
  have ind : ∀ e ∈ M, ∀ f ∈ M, C.form e z = 1 → C.form e v = 1 → C.form f z = 1 → C.form f v = 1 → C.form e f = 0 :=
    fun e he f hf h1 h2 h3 h4 => (z2 _).resolve_right (hno e he f hf h1 h2 h3 h4)
  have dM : z + v ∈ M := hM z hz v hv hzv
  -- then each of them is a twin of z + v, so it is z + v
  have twin : ∀ a ∈ M, C.form a z = 1 → C.form a v = 1 → a = z + v := by
    intro a ha az av
    apply apart a ha (z + v) dM
    intro x hx
    rw [C.add_right]
    rcases z2 (C.form x z) with xz | xz <;> rcases z2 (C.form x v) with xv | xv
    · rw [xz, xv]
      refine (z2 _).resolve_right (fun h => ?_)
      have m : x + a ∈ M := hM x hx a ha h
      have k := ind (x + a) m a ha (by rw [C.add_left, xz, az]; decide) (by rw [C.add_left, xv, av]; decide) az av
      rw [C.add_left, C.self, h] at k
      exact absurd k (by decide)
    · have m : x + v ∈ M := hM x hx v hv xv
      have k := ind (x + v) m a ha (by rw [C.add_left, xz, vz]; decide) (by rw [C.add_left, xv, C.self]; decide) az av
      rw [C.add_left, C.symm v a, av] at k
      rw [xz, xv]
      generalize C.form x a = t at k ⊢
      revert k; revert t; decide
    · have m : x + z ∈ M := hM x hx z hz xz
      have k := ind (x + z) m a ha (by rw [C.add_left, xz, C.self]; decide) (by rw [C.add_left, xv, zv]; decide) az av
      rw [C.add_left, C.symm z a, az] at k
      rw [xz, xv]
      generalize C.form x a = t at k ⊢
      revert k; revert t; decide
    · rw [xz, xv, ind x hx a ha xz xv az av]; decide
  have cancel : ∀ a b : V, a + b = z + v → b = z → a = v := by
    intro a b h e
    rw [e, add_comm z v] at h
    exact add_right_cancel h
  have cancel' : ∀ a b : V, a + b = z + v → b = v → a = z := by
    intro a b h e
    rw [e] at h
    exact add_right_cancel h
  -- so z, v and z + v have no neighbour but each other
  have inside : ∀ b, Relation.ReflTransGen (fun u w => u ∈ M ∧ w ∈ M ∧ C.other u w) z b → b = z ∨ b = v ∨ b = z + v := by
    intro b h
    induction h with
    | refl => exact Or.inl rfl
    | @tail c d _ hcd ih =>
      obtain ⟨_, hd, h⟩ := hcd
      have h : C.form d c = 1 := other_symm h
      have one : C.form d z = 1 → C.form d v = 0 → d = v := fun h1 h2 =>
        cancel d z (twin (d + z) (hM d hd z hz h1) (by rw [C.add_left, h1, C.self]; decide) (by rw [C.add_left, h2, zv]; decide)) rfl
      have two : C.form d v = 1 → C.form d z = 0 → d = z := fun h1 h2 =>
        cancel' d v (twin (d + v) (hM d hd v hv h1) (by rw [C.add_left, h2, vz]; decide) (by rw [C.add_left, h1, C.self]; decide)) rfl
      rcases ih with rfl | rfl | rfl
      · rcases z2 (C.form d v) with h2 | h2
        · exact Or.inr (Or.inl (one h h2))
        · exact Or.inr (Or.inr (twin d hd h h2))
      · rcases z2 (C.form d z) with h2 | h2
        · exact Or.inl (two h h2)
        · exact Or.inr (Or.inr (twin d hd h2 h))
      · rw [C.add_right] at h
        rcases z2 (C.form d z) with h1 | h1 <;> rcases z2 (C.form d v) with h2 | h2
        · rw [h1, h2] at h; exact absurd h (by decide)
        · exact Or.inl (two h2 h1)
        · exact Or.inr (Or.inl (one h1 h2))
        · rw [h1, h2] at h; exact absurd h (by decide)
  have sub : M ⊆ {z, v, z + v} := by
    intro b hb
    simp only [mem_insert, mem_singleton]
    exact inside b (hcon z hz b hb)
  have := (card_le_card sub).trans card_le_three
  omega

/-- **Theorem 5 in the words of the collection.** On a connected family that the comparison tells apart, with more than three meanings, the shares tend to equal
    in complete rounds, from every finite start that generates the family. -/
theorem told_apart_become_equal (hM : Closed C M) (hcon : Connected C M) (big : 3 < M.card) (apart : ToldApart C M) {b : V → ℕ} (hg : Generates C M b) {v : V} (hv : v ∈ M) :
    Tendsto (fun t => (count C M b t v : ℝ) / ∑ w ∈ M, (count C M b t w : ℝ)) atTop (𝓝 (1 / M.card)) :=
  rounds_become_equal hM (told_apart_mixing hM hcon big apart) hcon (by omega) hg hv

end Obelisk

#print axioms Obelisk.told_apart_mixing
#print axioms Obelisk.told_apart_become_equal
