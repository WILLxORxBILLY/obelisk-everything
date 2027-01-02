import Mathlib
/-! # Where: places come out of the core. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 107.
B u v = 1: other, 0: silent. act u v = v + B u v u: what an act of u does to v. -/
open Finset
set_option linter.unusedSectionVars false
namespace Where
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
section meanings
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
def act (u v : V) : V := v + B u v • u
/-- **1. What going asks.** If one act of e takes p to another place q, then e is what the two are together, and p and q are other. -/
theorem going_makes_them_other (self : ∀ v, B v v = 0) (e p q : V) (ne : p ≠ q) (go : act B e p = q) : e = p + q ∧ B p q = 1 := by
  have o : B e p = 1 := by
    rcases bit (B e p) with h | h
    · rw [act, h, zero_smul, add_zero] at go; exact absurd go ne
    · exact h
  rw [act, o, one_smul] at go
  have e' : e = p + q := by rw [← go, ← add_assoc, twice, zero_add]
  refine ⟨e', ?_⟩
  rw [e', map_add, LinearMap.add_apply, self, zero_add] at o
  have : B (p + q) (p + q) = 0 := self _
  rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, self, self, o, zero_add, add_zero] at this
  rcases bit (B p q) with h | h
  · rw [h] at this; exact absurd this (by decide)
  · exact h
/-- **2. Every two places are other, also the farthest.** P: the places. near: from p one can go to q by one act, and this moves nobody at any other place. If chains of near places join them all, then every two different places are other to each other. -/
theorem all_places_are_other (self : ∀ v, B v v = 0) (P : Set V) (near : V → V → Prop) (go : ∀ p q, near p q → p ≠ q ∧ ∃ e, act B e p = q ∧ ∀ r ∈ P, r ≠ p → r ≠ q → act B e r = r) (p r : V) (hr : r ∈ P) (joined : Relation.ReflTransGen near p r) (ne : p ≠ r) : B p r = 1 := by
  induction joined using Relation.ReflTransGen.head_induction_on with
  | refl => exact absurd rfl ne
  | @head p q pq _ ih =>
    obtain ⟨d, e, hg, still⟩ := go p q pq
    obtain ⟨e', o⟩ := going_makes_them_other B self e p q d hg
    by_cases h : q = r
    · rw [← h]; exact o
    · have s := still r hr (Ne.symm ne) (Ne.symm h)
      have z : B e r = 0 := by
        rcases bit (B e r) with k | k
        · exact k
        · rw [act, k, one_smul, add_right_eq_self] at s
          rw [s, map_zero, LinearMap.zero_apply] at k; exact absurd k (by decide)
      rw [e', map_add, LinearMap.add_apply, ih h] at z
      rcases bit (B p r) with k | k
      · rw [k] at z; exact absurd z (by decide)
      · exact k
/-- **3. And then going works.** Places: each two other. The act of what p and q are together takes p to q and q to p, and leaves everybody else where they are. -/
theorem a_link_moves (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (p q r : V) (pq : B p q = 1) (pr : B p r = 1) (qr : B q r = 1) : act B (p + q) p = q ∧ act B (p + q) q = p ∧ act B (p + q) r = r := by
  refine ⟨?_, ?_, ?_⟩
  · rw [act, map_add, LinearMap.add_apply, self, sym q p, pq, zero_add, one_smul, ← add_assoc, twice, zero_add]
  · rw [act, map_add, LinearMap.add_apply, self, pq, add_zero, one_smul, add_comm p q, ← add_assoc, twice, zero_add]
  · rw [act, map_add, LinearMap.add_apply, pr, qr, show (1 : ZMod 2) + 1 = 0 from rfl, zero_smul, add_zero]
/-- what the places in A are together, asked from a place q: how many others there are in A -/
theorem ask (P : Finset V) [DecidableEq V] (self : ∀ v, B v v = 0) (other : ∀ p ∈ P, ∀ q ∈ P, p ≠ q → B p q = 1) (A : Finset V) (hA : A ⊆ P) (q : V) (hq : q ∈ P) : B q (∑ p ∈ A, p) = (A.card : ZMod 2) + if q ∈ A then 1 else 0 := by
  rw [map_sum]
  have h : ∀ p ∈ A, B q p = 1 + if p = q then 1 else 0 := fun p hp => by
    by_cases e : p = q
    · rw [if_pos e, e, self]; rfl
    · rw [if_neg e, add_zero]; exact other q hq p (hA hp) (Ne.symm e)
  rw [sum_congr rfl h, sum_add_distrib, sum_ite_eq' A q]; simp
/-- **4. A new cell opens a place.** u and v: a new cell, silent to all places. The place p opens into p + u, p + v and p + u + v. These are each two other, and other to every old place r. Together they are p. And the links between them are u, v and u + v: the three ways of the new cell. -/
theorem a_place_opens (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (p u v : V) (uv : B u v = 1) (pu : B p u = 0) (pv : B p v = 0) : (B (p + u) (p + v) = 1 ∧ B (p + u) (p + (u + v)) = 1 ∧ B (p + v) (p + (u + v)) = 1) ∧ (∀ r, B r p = 1 → B r u = 0 → B r v = 0 → B r (p + u) = 1 ∧ B r (p + v) = 1 ∧ B r (p + (u + v)) = 1) ∧ (p + u) + (p + v) + (p + (u + v)) = p ∧ (p + v) + (p + (u + v)) = u ∧ (p + u) + (p + (u + v)) = v ∧ (p + u) + (p + v) = u + v := by
  have up : B u p = 0 := by rw [sym]; exact pu
  have vp : B v p = 0 := by rw [sym]; exact pv
  have vu : B v u = 1 := by rw [sym]; exact uv
  have k : ∀ a b : V, a + b + b = a := fun a b => by rw [add_assoc, twice, add_zero]
  refine ⟨⟨?_, ?_, ?_⟩, fun r a b c => ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · simp [self, uv, pu, pv, up]
  · simp [self, uv, pu, pv, up]
  · simp [self, vu, pu, pv, vp]
  · simp [a, b]
  · simp [a, c]
  · simp [a, b, c]
  · rw [show p + u + (p + v) + (p + (u + v)) = p + (p + p) + (u + u) + (v + v) by abel, twice, twice, twice]; simp
  · rw [show p + v + (p + (u + v)) = u + (p + p) + (v + v) by abel, twice, twice]; simp
  · rw [show p + u + (p + (u + v)) = v + (p + p) + (u + u) by abel, twice, twice]; simp
  · rw [show p + u + (p + v) = u + v + (p + p) by abel, twice, add_zero]
/-- a full set of places: each two other, and together nothing (so their number is odd) -/
structure IsPlaces [DecidableEq V] (P : Finset V) : Prop where
  other : ∀ p ∈ P, ∀ q ∈ P, p ≠ q → B p q = 1
  none : ∑ p ∈ P, p = 0
  odd : Odd P.card
/-- where a thing is: the places that it is other to -/
def At [DecidableEq V] (P : Finset V) (t : V) : Finset V := P.filter fun p => B t p = 1
/-- **5. A thing is at an even number of places.** -/
theorem at_even [DecidableEq V] (P : Finset V) (h : IsPlaces B P) (t : V) : ((At B P t).card : ZMod 2) = 0 := by
  have : B t (∑ p ∈ P, p) = ((At B P t).card : ZMod 2) := by
    rw [map_sum, At, card_filter, Nat.cast_sum]; refine sum_congr rfl fun p _ => ?_
    rcases bit (B t p) with k | k <;> simp [k]
  rw [← this, h.none, map_zero]
/-- take from t the places it is at: what is left is silent to every place -/
theorem left_is_silent [DecidableEq V] (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (P : Finset V) (h : IsPlaces B P) (t q : V) (hq : q ∈ P) : B q (t + ∑ p ∈ At B P t, p) = 0 := by
  have hA : At B P t ⊆ P := filter_subset _ _
  rw [map_add, ask B P self h.other (At B P t) hA q hq, at_even B P h, zero_add, sym q t]
  rcases bit (B t q) with k | k
  · simp [At, hq, k]
  · simp [At, hq, k]; rfl
/-- **6. Every world has places.** Any finite world in which something is other to something and only nothing is silent to all. Then there are places: things, each two other, such that every thing is just the sum of the places which it is other to. No place is put in. -/
theorem every_world_has_places [Fintype V] [DecidableEq V] [Nontrivial V] (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (full : ∀ v, (∀ u, B u v = 0) → v = 0) : ∃ P : Finset V, IsPlaces B P ∧ ∀ t, t = ∑ p ∈ At B P t, p := by
  classical
  have some : ∀ t : V, t ≠ 0 → ∃ u, B t u = 1 := fun t ht => by
    by_contra no; push_neg at no
    exact ht (full t fun u => by rw [sym]; exact (bit _).resolve_right (no u))
  have ne0 : ∃ P : Finset V, IsPlaces B P := by
    obtain ⟨x, hx⟩ := exists_ne (0 : V)
    refine ⟨{0}, ⟨?_, by simp, by simp⟩⟩
    intro p hp q hq n; rw [mem_singleton] at hp hq; exact absurd (hp.trans hq.symm) n
  obtain ⟨P, hP, big⟩ := (univ.filter fun P : Finset V => IsPlaces B P).exists_max_image card (by obtain ⟨P, h⟩ := ne0; exact ⟨P, by simp [h]⟩)
  rw [mem_filter] at hP
  have h := hP.2
  refine ⟨P, h, fun t => ?_⟩
  by_contra no
  have t0 : t + ∑ p ∈ At B P t, p ≠ 0 := fun e => no (by
    have := congrArg (· + ∑ p ∈ At B P t, p) e
    simpa [add_assoc, twice] using this)
  obtain ⟨u', hu'⟩ := some _ t0
  set a := t + ∑ p ∈ At B P t, p with ha
  have sa : ∀ q ∈ P, B q a = 0 := fun q hq => left_is_silent B self sym P h t q hq
  set b := u' + ∑ p ∈ At B P u', p with hb
  have sb : ∀ q ∈ P, B q b = 0 := fun q hq => left_is_silent B self sym P h u' q hq
  have ab : B a b = 1 := by
    rw [hb, map_add, hu', map_sum, sum_eq_zero fun p hp => by rw [sym]; exact sa p (filter_subset _ _ hp), add_zero]
  obtain ⟨p, hp⟩ : P.Nonempty := card_pos.1 h.odd.pos
  obtain ⟨⟨o1, o2, o3⟩, old, tog, -⟩ := a_place_opens B self sym p a b ab (sa p hp) (sb p hp)
  have diff : ∀ x y : V, B x y = 1 → x ≠ y := fun x y k e => by rw [e, self] at k; exact absurd k (by decide)
  have new : ∀ x, (x = p + a ∨ x = p + b ∨ x = p + (a + b)) → ∀ r ∈ P.erase p, B r x = 1 := by
    rintro x hx r hr
    obtain ⟨n, hr⟩ := mem_erase.1 hr
    obtain ⟨k1, k2, k3⟩ := old r (h.other r hr p hp n) (sa r hr) (sb r hr)
    rcases hx with rfl | rfl | rfl <;> assumption
  have out : ∀ x, (x = p + a ∨ x = p + b ∨ x = p + (a + b)) → x ∉ P.erase p := fun x hx hm => diff x x (new x hx x hm) rfl
  let N : Finset V := {p + a, p + b, p + (a + b)}
  have memN : ∀ x, x ∈ N ↔ (x = p + a ∨ x = p + b ∨ x = p + (a + b)) := fun x => by simp [N]
  have dis : Disjoint (P.erase p) N := disjoint_right.2 fun x hx => out x ((memN x).1 hx)
  have n1 := diff _ _ o1
  have n2 := diff _ _ o2
  have n3 := diff _ _ o3
  have cN : N.card = 3 := card_eq_three.2 ⟨_, _, _, n1, n2, n3, rfl⟩
  have sN : ∑ x ∈ N, x = p := by rw [sum_insert (by simp [n1, n2]), sum_insert (by simp [n3]), sum_singleton, ← add_assoc]; exact tog
  have c : (P.erase p ∪ N).card = P.card + 2 := by
    rw [card_union_of_disjoint dis, cN, card_erase_of_mem hp]; have := h.odd.pos; omega
  have good : IsPlaces B (P.erase p ∪ N) := by
    refine ⟨fun x hx y hy n => ?_, ?_, ?_⟩
    · rcases mem_union.1 hx with hx | hx <;> rcases mem_union.1 hy with hy | hy
      · exact h.other x (mem_of_mem_erase hx) y (mem_of_mem_erase hy) n
      · exact new y ((memN y).1 hy) x hx
      · rw [sym]; exact new x ((memN x).1 hx) y hy
      · rcases (memN x).1 hx with rfl | rfl | rfl <;> rcases (memN y).1 hy with rfl | rfl | rfl <;> first | exact absurd rfl n | assumption | (rw [sym]; assumption)
    · rw [sum_union dis, sN, sum_erase_add _ _ hp]; exact h.none
    · rw [c]; exact h.odd.add_even even_two
  have := big _ (mem_filter.2 ⟨mem_univ _, good⟩)
  rw [c] at this; omega
/-- **7. Other means: an odd number of places shared.** So the whole table of a world is a count of shared places. -/
theorem other_is_shared_places [DecidableEq V] (P : Finset V) (s t : V) (ht : t = ∑ p ∈ At B P t, p) : B s t = ((At B P s ∩ At B P t).card : ZMod 2) := by
  conv_lhs => rw [ht]
  have e : At B P s ∩ At B P t = (At B P t).filter fun p => B s p = 1 := by ext; simp only [At, mem_inter, mem_filter]; tauto
  rw [map_sum, e, card_filter, Nat.cast_sum]; refine sum_congr rfl fun p _ => ?_
  rcases bit (B s p) with k | k <;> simp [k]
/-- **8. The same step at another place.** Seen from one place the others are P, and the links are the p and the p + q. Let two different links be one and the same thing: p + q = r, or p + q = r + s. Then P has just three members. So there are four places, one cell, and three directions. -/
theorem the_same_step_elsewhere [DecidableEq V] (self : ∀ v, B v v = 0) (P : Finset V) (h : IsPlaces B P) (A : Finset V) (hA : A ⊆ P) (few : A.card = 3 ∨ A.card = 4) (same : ∑ p ∈ A, p = 0) : P.card = 3 := by
  have k : ∀ q ∈ P, (A.card : ZMod 2) + (if q ∈ A then 1 else 0) = 0 := fun q hq => by rw [← ask B P self h.other A hA q hq, same, map_zero]
  rcases few with c | c
  · have : P ⊆ A := fun q hq => by
      by_contra no; have := k q hq; rw [c, if_neg no] at this; exact absurd this (by decide)
    rw [← c, Subset.antisymm hA this]
  · obtain ⟨q, hq⟩ : A.Nonempty := card_pos.1 (by omega)
    have := k q (hA hq); rw [c, if_pos hq] at this; exact absurd this (by decide)
/-- **12. Who writes goes to no place.** An act of four places: c is what p and three others are together. It takes p to the three others together, and that is no place. (The Finster session's `goes_to_no_place`, by another proof.) -/
theorem who_writes_goes_to_no_place [DecidableEq V] (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (P : Finset V) (h : IsPlaces B P) (A : Finset V) (hA : A ⊆ P) (four : A.card = 4) (p : V) (hp : p ∈ A) : act B (∑ x ∈ A, x) p = ∑ x ∈ A.erase p, x ∧ ∑ x ∈ A.erase p, x ∉ P := by
  have o : B (∑ x ∈ A, x) p = 1 := by rw [sym, ask B P self h.other A hA p (hA hp), four, if_pos hp]; decide
  have e : p + ∑ x ∈ A, x = ∑ x ∈ A.erase p, x := by rw [← sum_erase_add A _ hp, add_comm, add_assoc]; rw [twice, add_zero]
  refine ⟨by rw [act, o, one_smul, e], fun q => ?_⟩
  set z := ∑ x ∈ A.erase p, x with hz
  have three : (A.erase p).card = 3 := by rw [card_erase_of_mem hp, four]
  have sub : A.erase p ⊆ P := (erase_subset _ _).trans hA
  have k := ask B P self h.other (A.erase p) sub
  have inA : z ∈ A.erase p := by
    have := k z q; rw [← hz, self, three] at this
    by_contra no; rw [if_neg no] at this; exact absurd this (by decide)
  obtain ⟨y, hy⟩ : ((A.erase p).erase z).Nonempty := card_pos.1 (by rw [card_erase_of_mem inA, three]; norm_num)
  obtain ⟨n, hy⟩ := mem_erase.1 hy
  have a := k y (sub hy)
  rw [← hz, h.other y (sub hy) z q n, three, if_pos hy] at a; exact absurd a (by decide)
end meanings
section words
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **9. Who is carried over.** p and q are made and other. Stay, and that counts 1, or take the link p q, and that counts c. Then p is at p with 1 - c², and at q with 2 c. So for c = 1 all of it is at q. And who surely takes the link, is at p as before, with a sign. -/
theorem carried_over (p q : R) (c : ℝ) (p2 : p * p = -1) (q2 : q * q = -1) (o : q * p = -(p * q)) : (1 + c • (p * q)) * p * (1 - c • (p * q)) = (1 - c ^ 2) • p + (2 * c) • q ∧ p * q * p * (q * p) = -p := by
  have a : p * q * p = q := by rw [mul_assoc, o, mul_neg, ← mul_assoc, p2]; noncomm_ring
  have b : p * (p * q) = -q := by rw [← mul_assoc, p2]; noncomm_ring
  have d : q * (p * q) = p := by rw [← mul_assoc, o, neg_mul, mul_assoc, q2]; noncomm_ring
  have e : q * (q * p) = -p := by rw [← mul_assoc, q2]; noncomm_ring
  constructor
  · simp only [add_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add, a, b, d]; module
  · rw [a, e]
end words
/-- **10. Who meets.** Links as pairs of places. Four different links, each two sharing just one place, all meet at one place. So whoever knows only which links are other, knows the places (Whitney, 1932). For three links there is one more case: a ring. Checked for all links between 5 places. Four links that all share a place with the first one have no more. -/
def links : List (Nat × Nat) := (List.range 5).flatMap fun a => (List.range a).map fun b => (b, a)
def touch (p : Nat) (e : Nat × Nat) : Bool := e.1 == p || e.2 == p
def share (e f : Nat × Nat) : Bool := e != f && (touch e.1 f || touch e.2 f)
def meet (l : List (Nat × Nat)) : Bool := (List.range 5).any fun p => l.all (touch p)
def ring (l : List (Nat × Nat)) : Bool := ((List.range 5).filter fun p => l.any (touch p)).length == 3
theorem four_links_meet : (links.all fun a => links.all fun b => links.all fun c => !(share a b && share a c && share b c) || ((meet [a, b, c] != ring [a, b, c]) && links.all fun d => !(share a d && share b d && share c d) || meet [a, b, c, d])) = true := by decide +kernel
/-- **13. From links alone no record.** A link that is other to three links, of which no two share a place: there is none. So where all acts are links, nothing has the three sides of a record. (The Finster session's `no_three_sides`, and run 94.) Five places are enough, since each of the three has one place of the link. -/
theorem no_record_from_links : (links.all fun m => links.all fun a => links.all fun b => links.all fun c => !(share m a && share m b && share m c) || share a b || share a c || share b c || a == b || a == c || b == c) = true := by decide +kernel
/-- **11. Two cells: six places, and no choice.** The things are 1 to 15, two bits for each cell. fives: all sets of five, each two other. There are just six. Each thing is in just two of them, two of them share just one thing, and two things are other just if they share just one of them. -/
def oth (u v : Nat) : Bool := (((u >>> 1) &&& v &&& 5) ^^^ (u &&& (v >>> 1) &&& 5)) ∈ [1, 4]
def grow : Nat → List (List Nat) → List (List Nat)
  | 0, l => l
  | n + 1, l => grow n (l.flatMap fun s => ((List.range 16).filter fun v => s.all fun u => u < v && oth u v).map fun v => s ++ [v])
def fives : List (List Nat) := grow 4 ((List.range 15).map fun i => [i + 1])
def things : List Nat := (List.range 15).map (· + 1)
theorem six_places : fives.length = 6 ∧ (things.all fun t => (fives.filter fun s => s.contains t).length == 2) = true ∧ (fives.all fun s => fives.all fun s' => s == s' || (s.filter fun t => s'.contains t).length == 1) = true ∧ (things.all fun t => things.all fun t' => t == t' || (oth t t' == ((fives.filter fun s => s.contains t && s.contains t').length == 1))) = true := by decide +kernel
end Where
#print axioms Where.going_makes_them_other
#print axioms Where.all_places_are_other
#print axioms Where.a_link_moves
#print axioms Where.a_place_opens
#print axioms Where.at_even
#print axioms Where.every_world_has_places
#print axioms Where.other_is_shared_places
#print axioms Where.the_same_step_elsewhere
#print axioms Where.carried_over
#print axioms Where.four_links_meet
#print axioms Where.six_places
#print axioms Where.who_writes_goes_to_no_place
#print axioms Where.no_record_from_links
