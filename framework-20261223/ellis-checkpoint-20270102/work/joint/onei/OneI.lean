import Mathlib
/-! # One i for all places. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 96.
A place is complete just when it has an i: a sum of its things that is silent to all of them and odd in charge (the Finster session). i p: the i of place p.
B u v = 1: other, 0: silent. q: the charge, by twos. What acts make is odd in charge. -/
open Finset
set_option linter.unusedSectionVars false
namespace OneI
section world
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
/-- the turn by c -/
def turn (c v : V) : V := v + B c v • c
/-- **1. Kept by every act is silent to everything.** An i that no made thing turns is silent to all that is made, and so to every sum of it. -/
theorem kept_iff (made : Set V) (i : V) (ne : ∀ c ∈ made, c ≠ 0) : (∀ c ∈ made, turn B c i = i) ↔ ∀ v ∈ Submodule.span (ZMod 2) made, B v i = 0 := by
  constructor
  · intro h v hv
    refine Submodule.span_induction (p := fun v _ => B v i = 0) (fun c hc => ?_) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hv
    rcases bit (B c i) with z | z
    · exact z
    · exfalso; refine ne c hc ?_
      have := h c hc; rw [turn, z, one_smul] at this; exact add_right_eq_self.1 this
  · intro h c hc; rw [turn, h c (Submodule.subset_span hc), zero_smul, add_zero]
/-- **2. If each place keeps its i, whatever acts, there is one i.** No comparing tells the i of one place from the i of any other. Nothing else is asked: no reading for each link, and no rule for links. -/
theorem one_i {P : Type*} (made : Set V) (i : P → V) (ne : ∀ c ∈ made, c ≠ 0) (kept : ∀ p, ∀ c ∈ made, turn B c (i p) = i p) (p r : P) : ∀ v ∈ Submodule.span (ZMod 2) made, B v (i p) = B v (i r) := fun v hv => by
  rw [(kept_iff B made (i p) ne).1 (kept p) v hv, (kept_iff B made (i r) ne).1 (kept r) v hv]
/-- **3. A third place decides.** c links the places p and r and is silent to the things of a third place s, and so to its i. If c turns the i of p, then p and s do not keep their agreement: it is other to c. So with three places or more all i's agree for good only if no link turns any of them. -/
theorem third_place {P : Type*} (i : P → V) (c : V) (p s : P) (far : B c (i s) = 0) : B c (i p + i s) = 0 ↔ B c (i p) = 0 := by
  rw [map_add, far, add_zero]
/-- **4. With an i, every question is carried.** Let J be silent to everything and odd. Then of v and v + J, which no comparing tells apart, just one is odd. So if all that is odd and not silent to everything is made, a made thing carries v. -/
theorem carried (q : V → ZMod 2) (pol : ∀ u v, q (u + v) = q u + q v + B u v) (J : V) (sil : ∀ v, B v J = 0) (odd : q J = 1) (made : Set V) (all : ∀ v, q v = 1 → (∃ w, B w v = 1) → v ∈ made) (v : V) (told : ∃ w, B w v = 1) : (v ∈ made ∨ v + J ∈ made) ∧ ∀ w, B w (v + J) = B w v := by
  have same : ∀ w, B w (v + J) = B w v := fun w => by rw [map_add, sil, add_zero]
  refine ⟨?_, same⟩
  rcases bit (q v) with z | z
  · right; refine all _ (by rw [pol, z, odd, sil, zero_add, add_zero]) ?_
    obtain ⟨w, hw⟩ := told; exact ⟨w, by rw [same, hw]⟩
  · exact .inl (all v z told)
/-- **5. So any two cells make a complete place, with that same i.** a, b, c, d: made, each two other. Then e = a + b + c + d + J is odd, is other to each of the four, and the five together are J. -/
theorem any_two_cells (q : V → ZMod 2) (pol : ∀ u v, q (u + v) = q u + q v + B u v) (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (J : V) (sil : ∀ v, B v J = 0) (odd : q J = 1) (a b c d : V) (qa : q a = 1) (qb : q b = 1) (qc : q c = 1) (qd : q d = 1) (ab : B a b = 1) (ac : B a c = 1) (ad : B a d = 1) (bc : B b c = 1) (bd : B b d = 1) (cd : B c d = 1) : q (a + b + c + d + J) = 1 ∧ B a (a + b + c + d + J) = 1 ∧ B b (a + b + c + d + J) = 1 ∧ B c (a + b + c + d + J) = 1 ∧ B d (a + b + c + d + J) = 1 ∧ a + b + c + d + (a + b + c + d + J) = J := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  have ba := (sym b a).trans ab; have ca := (sym c a).trans ac; have da := (sym d a).trans ad
  have cb := (sym c b).trans bc; have db := (sym d b).trans bd; have dc := (sym d c).trans cd
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [pol, map_add, LinearMap.add_apply, qa, qb, qc, qd, odd, sil, ab, ac, ad, bc, bd, cd]; decide
  · simp only [map_add, self, sil, ab, ac, ad]; decide
  · simp only [map_add, self, sil, ba, bc, bd]; decide
  · simp only [map_add, self, sil, ca, cb, cd]; decide
  · simp only [map_add, self, sil, da, db, dc]; decide
  · rw [show a + b + c + d + (a + b + c + d + J) = (a + b + c + d) + (a + b + c + d) + J by abel, twice, zero_add]
end world
/-! ## How a link looks at a place -/
/-- the meanings of two cells, and other, as in run 95 -/
abbrev V2 := (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2)
def B2 (u v : V2) : ZMod 2 := ∑ i, (u.1 i * v.2 i + u.2 i * v.1 i)
/-- five things, each two other. Their sum is nothing but the i. -/
def five : Fin 5 → V2 := ![(![1, 0], ![0, 0]), (![0, 0], ![1, 0]), (![1, 1], ![1, 0]), (![1, 0], ![1, 1]), (![1, 1], ![1, 1])]
/-- **6. A link that leaves the i alone looks at the place like one of its own things, or like nothing.** f j: is the link other to thing j of the place. It is silent to the i just when it is other to an even number of the five. And just then some meaning of the place gives the same five answers, and only one. -/
theorem looks_like_a_thing : ∀ f : Fin 5 → ZMod 2, (∑ j, f j = 0) ↔ ∃! v : V2, ∀ j, B2 v (five j) = f j := by
  simp only [B2, ExistsUnique]; decide
end OneI
#print axioms OneI.kept_iff
#print axioms OneI.one_i
#print axioms OneI.third_place
#print axioms OneI.carried
#print axioms OneI.any_two_cells
#print axioms OneI.looks_like_a_thing
