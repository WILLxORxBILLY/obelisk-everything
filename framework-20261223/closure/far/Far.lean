import Mathlib
/-! # How far is how many facts lie between. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 108.
B u v = 1: other, 0: silent. act u v = v + B u v u: what an act of u does to v. F: the facts that are written. Places p and q are things, and p + q is the link between them (run 107). -/
open Finset
set_option linter.unusedSectionVars false
namespace Far
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
section meanings
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
def act (u v : V) : V := v + B u v • u
/-- the facts that lie between p and q: those that the link is other to -/
def between [DecidableEq V] (F : Finset V) (p q : V) : Finset V := F.filter fun f => B f (p + q) = 1
def far [DecidableEq V] (F : Finset V) (p q : V) : ℕ := (between B F p q).card
/-- a fact lies between p and q just if it is other to one of them and not to the other. So far reads only the facts at p and the facts at q. -/
theorem reads_the_two_ends (f p q : V) : B f (p + q) = 1 ↔ B f p ≠ B f q := by
  rw [map_add]; rcases bit (B f p) with a | a <;> rcases bit (B f q) with b | b <;> rw [a, b] <;> decide
/-- **1. It is a distance.** Nothing from p to p, the same both ways, and the way by a third place is never shorter. -/
theorem it_is_a_distance [DecidableEq V] (F : Finset V) (p q r : V) : far B F p p = 0 ∧ far B F p q = far B F q p ∧ far B F p r ≤ far B F p q + far B F q r := by
  refine ⟨?_, by rw [far, far, between, between, add_comm p q], ?_⟩
  · rw [far, between, card_eq_zero, filter_eq_empty_iff]; intro f _; rw [twice, map_zero]; decide
  · refine (card_le_card fun f hf => ?_).trans (card_union_le _ _)
    simp only [between, mem_union, mem_filter, reads_the_two_ends] at hf ⊢
    by_cases h : B f p = B f q
    · exact .inr ⟨hf.1, h ▸ hf.2⟩
    · exact .inl ⟨hf.1, h⟩
/-- **2. Who lies between.** The way by q is no longer than the straight one just if no fact is crossed twice. -/
theorem who_lies_between [DecidableEq V] (F : Finset V) (p q r : V) : far B F p r = far B F p q + far B F q r ↔ ∀ f ∈ F, ¬ (B f p ≠ B f q ∧ B f q ≠ B f r) := by
  have split : between B F p r = (between B F p q ∪ between B F q r) \ (between B F p q ∩ between B F q r) := by
    ext f; simp only [between, mem_sdiff, mem_union, mem_inter, mem_filter, reads_the_two_ends]
    rcases bit (B f p) with a | a <;> rcases bit (B f q) with b | b <;> rcases bit (B f r) with c | c <;> simp [a, b, c]
  have u := card_union_add_card_inter (between B F p q) (between B F q r)
  have s : (between B F p r).card + (between B F p q ∩ between B F q r).card = (between B F p q ∪ between B F q r).card := by
    rw [split]; exact card_sdiff_add_card_eq_card (inter_subset_left.trans subset_union_left)
  have key : far B F p r = far B F p q + far B F q r ↔ (between B F p q ∩ between B F q r).card = 0 := by unfold far; omega
  rw [key, card_eq_zero, eq_empty_iff_forall_not_mem]
  constructor
  · intro h f hf k
    exact h f (by simp only [between, mem_inter, mem_filter, reads_the_two_ends]; exact ⟨⟨hf, k.1⟩, hf, k.2⟩)
  · intro h f hf
    simp only [between, mem_inter, mem_filter, reads_the_two_ends] at hf; exact h f hf.1.1 ⟨hf.1.2, hf.2.2⟩
/-- **3. Going undoes just these.** The act of the link leaves every other fact as it is. -/
theorem going_undoes [DecidableEq V] (sym : ∀ u v, B u v = B v u) (F : Finset V) (p q : V) : (F.filter fun f => act B (p + q) f ≠ f) = between B F p q := by
  refine filter_congr fun f _ => ?_
  rw [sym f (p + q), act]
  rcases bit (B (p + q) f) with h | h
  · rw [h, zero_smul, add_zero]; simp
  · rw [h, one_smul]
    refine ⟨fun _ => rfl, fun _ e => ?_⟩
    rw [add_right_eq_self] at e; rw [e, map_zero, LinearMap.zero_apply] at h; exact zero_ne_one h
/-- **4. What must be rewritten.** Each fact f i has a record r i, and that they agree is sure. Let someone go from p to q, and let m be all that is done to the records on the way: m is silent to the facts, and the link is silent to the records. Then every agreement is left alone just if m is other to the records of the facts between, and to no others. -/
theorem what_must_be_rewritten {ι : Type*} (f r : ι → V) (p q m : V) (mf : ∀ i, B m (f i) = 0) (lr : ∀ i, B (p + q) (r i) = 0) : (∀ i, act B (p + q + m) (f i + r i) = f i + r i) ↔ ∀ i, B m (r i) = B (p + q) (f i) := by
  refine forall_congr' fun i => ?_
  have e : B (p + q + m) (f i + r i) = B (p + q) (f i) + B m (r i) := by
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, mf, lr, add_zero, zero_add]
  constructor
  · intro h
    have z : B (p + q + m) (f i + r i) = 0 := by
      rcases bit (B (p + q + m) (f i + r i)) with k | k
      · exact k
      · rw [act, k, one_smul, add_right_eq_self] at h; rw [h, map_zero, LinearMap.zero_apply] at k; exact absurd k (by decide)
    rw [e] at z
    rcases bit (B (p + q) (f i)) with a | a <;> rcases bit (B m (r i)) with b | b <;> rw [a, b] at z ⊢ <;> revert z <;> decide
  · intro h; rw [act, e, h]
    rw [show B (p + q) (f i) + B (p + q) (f i) = 0 by rcases bit (B (p + q) (f i)) with a | a <;> rw [a] <;> decide, zero_smul, add_zero]
/-- **5. One at a time.** A way w of n steps, where each step crosses at most one fact. Then from its start to its end it is not farther than n. So far is the least number of steps. -/
theorem one_at_a_time [DecidableEq V] (F : Finset V) (w : ℕ → V) (one : ∀ i, far B F (w i) (w (i + 1)) ≤ 1) (n : ℕ) : far B F (w 0) (w n) ≤ n := by
  induction n with
  | zero => exact (it_is_a_distance B F (w 0) 0 0).1.le
  | succ n ih => exact ((it_is_a_distance B F (w 0) (w n) (w (n + 1))).2.2).trans (add_le_add ih (one n))
/-- **6. A direction is the facts that one crosses.** Two links cross the same facts just if what they are together is silent to every fact. -/
theorem same_direction (F : Set V) (p q r s : V) : (∀ f ∈ F, (B f (p + q) = 1 ↔ B f (r + s) = 1)) ↔ ∀ f ∈ F, B f ((p + q) + (r + s)) = 0 := by
  refine forall₂_congr fun f _ => ?_
  rw [map_add (B f) (p + q)]; rcases bit (B f (p + q)) with a | a <;> rcases bit (B f (r + s)) with b | b <;> rw [a, b] <;> decide
/-- **7. No farther than what both take part in.** -/
theorem no_farther_than [DecidableEq V] (F : Finset V) (p q : V) : far B F p q ≤ (F.filter fun f => B f p = 1).card + (F.filter fun f => B f q = 1).card := by
  refine (card_le_card fun f hf => ?_).trans (card_union_le _ _)
  simp only [between, mem_union, mem_filter, reads_the_two_ends] at hf ⊢
  rcases bit (B f p) with a | a <;> rcases bit (B f q) with b | b
  · rw [a, b] at hf; exact absurd rfl hf.2
  · exact .inr ⟨hf.1, b⟩
  · exact .inl ⟨hf.1, a⟩
  · exact .inl ⟨hf.1, a⟩
end meanings
/-- **8. Who can tell all places apart.** k cells have 2k + 2 places and hold at most k facts that do not follow from each other. A place is told by what the facts say of it. If every two places are told apart, there are three cells or more. -/
theorem three_cells_at_least (k n : ℕ) (few : n ≤ k) (tells : Fin (2 * k + 2) → Fin n → Bool) (told : Function.Injective tells) : 3 ≤ k := by
  have h := Fintype.card_le_of_injective tells told
  simp only [Fintype.card_fin, Fintype.card_fun, Fintype.card_bool] at h
  have h' : 2 * k + 2 ≤ 2 ^ k := h.trans (Nat.pow_le_pow_right (by norm_num) few)
  by_contra no
  interval_cases k <;> omega
/-- **9. With three cells it is a cube.** Eight places, three facts, every two places told apart. Then each place has just three places one fact away, three places two away, and one place three away: the corners of a cube. -/
theorem it_is_a_cube (tells : Fin 8 → Fin 3 → Bool) (told : Function.Injective tells) (p : Fin 8) : (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 1).card = 3 ∧ (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 2).card = 3 ∧ (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 3).card = 1 := by
  have bij : Function.Bijective tells := (Fintype.bijective_iff_injective_and_card tells).2 ⟨told, by simp⟩
  have move : ∀ n : ℕ, (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = n).card = (univ.filter fun c : Fin 3 → Bool => (univ.filter fun i => tells p i ≠ c i).card = n).card := fun n => by
    rw [← card_map ⟨tells, told⟩]; congr 1; ext c
    simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨q, hq, rfl⟩; exact hq
    · intro hc; obtain ⟨q, rfl⟩ := bij.2 c; exact ⟨q, hc, rfl⟩
  rw [move, move, move]
  generalize tells p = c; revert c; decide
/-- **10. And there is such a world.** Places 0 to 7 as corners, the facts are three faces of four places. Each two share an even number of places, so they are silent to each other. A link along an edge lies over just one of them. -/
def faces : List (List Nat) := [[1, 3, 5, 7], [2, 3, 6, 7], [4, 5, 6, 7]]
theorem the_cube_is_there : (faces.all fun f => faces.all fun g => (f.filter fun p => g.contains p).length % 2 == 0) = true ∧ ((List.range 8).all fun p => (List.range 8).all fun q => p == q || faces.any fun f => f.contains p != f.contains q) = true := by decide
/-- **11. Written, and not all that follows.** If all that follows from the three facts is counted too, seven sure things in all, then every two places lie four apart, and nothing is near. -/
theorem all_that_follows (c d : Fin 3 → Bool) (ne : c ≠ d) : (univ.filter fun s : Finset (Fin 3) => (s.filter fun i => c i ≠ d i).card % 2 = 1).card = 4 := by
  revert c d; decide
/-- **12. Four axes.** Count only made facts. Of a full set four are made, and together they are nothing, so each place is at an even number of them (the Finster session). If they tell eight places apart, each place has just one opposite, four facts away, and six near ones, two facts away. So the eight lie on four axes. -/
theorem four_axes (tells : Fin 8 → Fin 4 → Bool) (told : Function.Injective tells) (even : ∀ p, (univ.filter fun i => tells p i = true).card % 2 = 0) (p : Fin 8) : (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 4).card = 1 ∧ (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 2).card = 6 := by
  let E : Finset (Fin 4 → Bool) := univ.filter fun c => (univ.filter fun i => c i = true).card % 2 = 0
  have img : univ.map ⟨tells, told⟩ = E := eq_of_subset_of_card_le (fun c hc => by
    obtain ⟨q, -, rfl⟩ := mem_map.1 hc; exact mem_filter.2 ⟨mem_univ _, even q⟩) (by rw [card_map]; decide)
  have move : ∀ n : ℕ, (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = n).card = (E.filter fun c => (univ.filter fun i => tells p i ≠ c i).card = n).card := fun n => by
    rw [← img, ← card_map ⟨tells, told⟩]; congr 1; ext c
    simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨⟨q, rfl⟩, hq⟩
    · rintro ⟨⟨q, rfl⟩, hq⟩; exact ⟨q, hq, rfl⟩
  rw [move, move]
  have hp : tells p ∈ E := mem_filter.2 ⟨mem_univ _, even p⟩
  generalize tells p = c at hp; revert c; decide
section writer
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **13. Acts keep the charge** (the Finster session). q: 1 if a thing is made, 0 if not. The charge of two together is the sum of both, and one more if they are other. Then an act of a made thing leaves the charge of everything as it is. So what is made never becomes what is not. -/
theorem acts_keep_the_charge (q : V → ZMod 2) (two : ∀ u v, q (u + v) = q u + q v + B u v) (e x : V) (me : q e = 1) : q (act B e x) = q x := by
  rw [act]; rcases bit (B e x) with h | h
  · rw [h, zero_smul, add_zero]
  · rw [h, one_smul, add_comm x e, two, me, h]; rcases bit (q x) with k | k <;> rw [k] <;> decide
/-- **14. Before and after.** o and o' are the two ends of the writer c = o + o'; i and j are other places. The act of c takes the place i as seen from o to the same place as seen from o'. And it leaves the way from i to j alone. So only the one who looks has gone over. -/
theorem before_and_after (self : ∀ v, B v v = 0) (o o' i j : V) (a' : B o' o = 1) (oi : B o i = 1) (oi' : B o' i = 1) (oj : B o j = 1) (oj' : B o' j = 1) : act B (o + o') (o + i) = o' + i ∧ act B (o + o') (i + j) = i + j := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  constructor
  · rw [act, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, self, a', oi, oi', t, add_zero, zero_add, one_smul, show o + i + (o + o') = (o + o) + (o' + i) by abel, twice, zero_add]
  · rw [act, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, oi, oi', oj, oj', t, add_zero, zero_smul, add_zero]
end writer
end Far
#print axioms Far.it_is_a_distance
#print axioms Far.who_lies_between
#print axioms Far.going_undoes
#print axioms Far.what_must_be_rewritten
#print axioms Far.one_at_a_time
#print axioms Far.same_direction
#print axioms Far.no_farther_than
#print axioms Far.three_cells_at_least
#print axioms Far.it_is_a_cube
#print axioms Far.the_cube_is_there
#print axioms Far.all_that_follows
#print axioms Far.four_axes
#print axioms Far.acts_keep_the_charge
#print axioms Far.before_and_after
