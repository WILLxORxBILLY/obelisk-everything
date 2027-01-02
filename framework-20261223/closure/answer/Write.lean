import Mathlib
/-! # Writing it down. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, added to run 94.
The asking by two acts is step 438 (the Pusey session): p, q, r belong to the one who asks, h is asked. Here: one made thing with three sides is enough for it, in every world. And in a world of links nothing can be written down. -/
open Finset
set_option linter.unusedSectionVars false
namespace Write
section ask
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- what an asking needs: p, q, h, r are made; q, h, r are silent to each other; p is other to q and silent to h and r; and q + h + r is made -/
structure Asking (made : Set V) (p q h r : V) : Prop where
  mp : p ∈ made
  mq : q ∈ made
  mh : h ∈ made
  mr : r ∈ made
  mw : q + h + r ∈ made
  pq : B p q = 1
  ph : B p h = 0
  pr : B p r = 0
  qh : B q h = 0
  qr : B q r = 0
  hr : B h r = 0
variable (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (made : Set V) (act : ∀ u ∈ made, ∀ v ∈ made, B u v = 1 → u + v ∈ made)
include sym self act
/-- **1. The two acts write h down** (step 438). First q acts on p. Then q + h + r acts on what came. p has become p + h + r. And h and r stay, for both actors are silent to them. -/
theorem it_writes (p q h r : V) (a : Asking B made p q h r) : B (q + h + r) (p + q) = 1 ∧ p + q + (q + h + r) = p + h + r ∧ p + h + r ∈ made ∧ B (q + h + r) h = 0 ∧ B (q + h + r) r = 0 := by
  have w : B (q + h + r) (p + q) = 1 := by
    simp [sym q p, sym h p, sym r p, sym h q, sym r q, a.pq, a.ph, a.pr, a.qh, a.qr, self]
  have e : p + q + (q + h + r) = p + h + r := by rw [show p + q + (q + h + r) = (q + q) + (p + h + r) by abel, twice, zero_add]
  refine ⟨w, e, e ▸ act _ (act p a.mp q a.mq a.pq) _ a.mw (by rw [sym]; exact w), ?_, ?_⟩
  · simp [a.qh, self, sym r h, a.hr]
  · simp [a.qr, a.hr, self]
/-- c is other to u, v and w. t is other to u and v and silent to w. Then something made is other to w alone. -/
theorem third (c u v w t : V) (mc : c ∈ made) (mu : u ∈ made) (mt : t ∈ made) (cu : B c u = 1) (cv : B c v = 1) (cw : B c w = 1) (uv : B u v = 0) (uw : B u w = 0) (tu : B t u = 1) (tv : B t v = 1) (tw : B t w = 0) : ∃ d ∈ made, B d w = 1 ∧ B d u = 0 ∧ B d v = 0 := by
  have two : (1 : ZMod 2) + 1 = 0 := rfl
  rcases bit (B c t) with z | z
  · exact ⟨c + u + t, act _ (act c mc u mu cu) t mt (by simp [z, sym u t, tu]), by simp [cw, uw, tw], by simp [cu, self, tu, two], by simp [cv, uv, tv, two]⟩
  · exact ⟨c + t, act c mc t mt z, by simp [cw, tw], by simp [cu, tu, two], by simp [cv, tv, two]⟩
/-- **2. One made thing with three sides is enough for an asking, in every world.** c is other to q, h and r, which are silent to each other. Some made t tells them apart: it does not answer all three alike. Then an asking can be made with them. One of the three takes the part of q, and either of the other two can be asked. -/
theorem three_sides_ask (c q h r t : V) (mc : c ∈ made) (mq : q ∈ made) (mh : h ∈ made) (mr : r ∈ made) (mt : t ∈ made) (cq : B c q = 1) (ch : B c h = 1) (cr : B c r = 1) (qh : B q h = 0) (qr : B q r = 0) (hr : B h r = 0) (apart : ¬ (B t q = B t h ∧ B t h = B t r)) : ∃ p, Asking B made p q h r ∨ Asking B made p h q r ∨ Asking B made p r q h := by
  have two : (1 : ZMod 2) + 1 = 0 := rfl
  have hq := (sym h q).trans qh; have rq := (sym r q).trans qr; have rh := (sym r h).trans hr
  have mw : q + h + r ∈ made := by
    have m3 := act _ (act _ (act c mc r mr cr) h mh (by simp [ch, rh])) q mq (by simp [cq, rq, hq])
    have m4 := act c mc _ m3 (by simp [self, cq, ch, cr, two])
    rwa [show c + (c + r + h + q) = (c + c) + (q + h + r) by abel, twice, zero_add] at m4
  have mw' : h + q + r ∈ made := by rwa [add_comm h q]
  have mw'' : r + q + h ∈ made := by rwa [show r + q + h = q + h + r by abel]
  have askq : ∀ p ∈ made, B p q = 1 → B p h = 0 → B p r = 0 → Asking B made p q h r := fun p m a b c => ⟨m, mq, mh, mr, mw, a, b, c, qh, qr, hr⟩
  have askh : ∀ p ∈ made, B p h = 1 → B p q = 0 → B p r = 0 → Asking B made p h q r := fun p m a b c => ⟨m, mh, mq, mr, mw', a, b, c, hq, hr, qr⟩
  have askr : ∀ p ∈ made, B p r = 1 → B p q = 0 → B p h = 0 → Asking B made p r q h := fun p m a b c => ⟨m, mr, mq, mh, mw'', a, b, c, rq, rh, qh⟩
  rcases bit (B t q) with a | a <;> rcases bit (B t h) with b | b <;> rcases bit (B t r) with d | d
  · exact (apart ⟨a.trans b.symm, b.trans d.symm⟩).elim
  · exact ⟨t, .inr (.inr (askr t mt d a b))⟩
  · exact ⟨t, .inr (.inl (askh t mt b a d))⟩
  · obtain ⟨p, mp, p1, p2, p3⟩ := third B sym self made act c h r q t mc mh mt ch cr cq hr hq b d a
    exact ⟨p, .inl (askq p mp p1 p2 p3)⟩
  · exact ⟨t, .inl (askq t mt a b d)⟩
  · obtain ⟨p, mp, p1, p2, p3⟩ := third B sym self made act c q r h t mc mq mt cq cr ch qr qh a d b
    exact ⟨p, .inr (.inl (askh p mp p1 p2 p3))⟩
  · obtain ⟨p, mp, p1, p2, p3⟩ := third B sym self made act c q h r t mc mq mt cq ch cr qh qr a b d
    exact ⟨p, .inr (.inr (askr p mp p1 p2 p3))⟩
  · exact (apart ⟨a.trans b.symm, b.trans d.symm⟩).elim
end ask
/-! ## A world of links -/
section links
variable {X : Type*} [DecidableEq X]
/-- the turn by the link between i and j: a set of points with just one of the two gets the other in its place -/
def turn (l : X × X) (s : Finset X) : Finset X := if (l.1 ∈ s ∧ l.2 ∉ s) ∨ (l.1 ∉ s ∧ l.2 ∈ s) then symmDiff s {l.1, l.2} else s
/-- **3. In a world of links each act swaps two points.** -/
theorem turn_is_swap (l : X × X) (s : Finset X) : turn l s = s.map (Equiv.swap l.1 l.2).toEmbedding := by
  obtain ⟨i, j⟩ := l
  ext p
  rw [mem_map_equiv, Equiv.symm_swap, turn]
  by_cases pi : p = i
  · subst pi; rw [Equiv.swap_apply_left]; by_cases a : p ∈ s <;> by_cases b : j ∈ s <;> simp [mem_symmDiff, a, b]
  · by_cases pj : p = j
    · subst pj; rw [Equiv.swap_apply_right]; by_cases a : i ∈ s <;> by_cases b : p ∈ s <;> simp [mem_symmDiff, a, b]
    · rw [Equiv.swap_apply_of_ne_of_ne pi pj]; split_ifs <;> simp [mem_symmDiff, pi, pj]
/-- so any acts, in any order, move the points about and do no more -/
theorem acts_are_a_move (L : List (X × X)) : ∃ σ : Equiv.Perm X, ∀ s, L.foldl (fun s l => turn l s) s = s.map σ.toEmbedding := by
  induction L with
  | nil => exact ⟨1, fun s => by ext p; simp⟩
  | cons l L ih =>
    obtain ⟨σ, h⟩ := ih
    refine ⟨Equiv.trans (Equiv.swap l.1 l.2) σ, fun s => ?_⟩
    rw [List.foldl_cons, h, turn_is_swap, map_map]; rfl
/-- **4. In a world of links nothing can be written down.** sure: all that is sure before. Let any acts go by that leave x as it is. Afterwards r, a part with no point of x, agrees with x. Then there was a part r₀ before, with no point of x, that agreed with x already, and the acts have only carried r₀ to r. -/
theorem nothing_is_written (sure : Set (Finset X)) (L : List (X × X)) (x r : Finset X) (stays : L.foldl (fun s l => turn l s) x = x) (apart : Disjoint r x) (agree : ∃ s ∈ sure, L.foldl (fun s l => turn l s) s = r ∪ x) : ∃ r₀, Disjoint r₀ x ∧ r₀ ∪ x ∈ sure ∧ L.foldl (fun s l => turn l s) r₀ = r := by
  obtain ⟨σ, hσ⟩ := acts_are_a_move L
  obtain ⟨s, hs, e⟩ := agree
  rw [hσ] at stays e
  have back : (r.map σ.symm.toEmbedding).map σ.toEmbedding = r := by ext p; simp
  refine ⟨r.map σ.symm.toEmbedding, ?_, ?_, by rw [hσ, back]⟩
  · rw [← disjoint_map σ.toEmbedding, back, stays]; exact apart
  · have : s = r.map σ.symm.toEmbedding ∪ x := map_injective σ.toEmbedding (by rw [e, map_union, back, stays])
    rwa [← this]
/-- **5. And the same as far as comparing tells.** No comparing tells a set of points from all the other points. So let agree mean: the set or its rest is sure. Then it is still so. (In a row of seven links, between eight points, the one who asks can hold all the other six points. That is an asking as far as comparing tells. This theorem does not forbid it: r₀ may be a thing that reaches across to x. See run 95, writes.log.) -/
theorem nothing_is_written_to_comparing [Fintype X] (sure : Set (Finset X)) (L : List (X × X)) (x r : Finset X) (stays : L.foldl (fun s l => turn l s) x = x) (apart : Disjoint r x) (agree : ∃ s ∈ sure, L.foldl (fun s l => turn l s) s = r ∪ x ∨ L.foldl (fun s l => turn l s) s = (r ∪ x)ᶜ) : ∃ r₀, Disjoint r₀ x ∧ (r₀ ∪ x ∈ sure ∨ (r₀ ∪ x)ᶜ ∈ sure) ∧ L.foldl (fun s l => turn l s) r₀ = r := by
  obtain ⟨σ, hσ⟩ := acts_are_a_move L
  have co : ∀ s : Finset X, sᶜ.map σ.toEmbedding = (s.map σ.toEmbedding)ᶜ := fun s => by ext p; simp [mem_map_equiv]
  obtain ⟨r₀, d, m, e⟩ := nothing_is_written {s | s ∈ sure ∨ sᶜ ∈ sure} L x r stays apart (by
    obtain ⟨s, hs, h | h⟩ := agree
    · exact ⟨s, .inl hs, h⟩
    · refine ⟨sᶜ, .inr (by rwa [compl_compl]), ?_⟩
      rw [hσ] at h ⊢; rw [co, h, compl_compl])
  exact ⟨r₀, d, m, e⟩
end links
end Write
#print axioms Write.it_writes
#print axioms Write.three_sides_ask
#print axioms Write.turn_is_swap
#print axioms Write.nothing_is_written
#print axioms Write.nothing_is_written_to_comparing
