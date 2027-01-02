import Mathlib
/-! # Joined records. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 109.
A record has a writer c and three facts, silent to each other, and c is other to each of them (run 94). Here each fact is a side of two records. So records are the knots of a net, and facts are its ties. -/
open Finset
set_option linter.unusedSectionVars false
namespace Join
/-- **1. Four kinds at least.** Each record is joined to three others, and two facts never join the same two (nobody could tell them apart). Then there are four records or more. -/
theorem four_at_least {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj] (three : ∀ v, G.degree v = 3) : 4 ≤ Fintype.card V := by
  obtain ⟨v⟩ := ‹Nonempty V›
  have := G.degree_lt_card_verts v
  rw [three v] at this; omega
/-- **2. With four there is just one pattern:** each is joined to each other one. -/
theorem the_least_pattern {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (three : ∀ v, G.degree v = 3) (four : Fintype.card V = 4) : ∀ v w, v ≠ w → G.Adj v w := by
  intro v w ne
  have sub : G.neighborFinset v ⊆ univ.erase v := fun x hx => mem_erase.2 ⟨fun e => by rw [e, SimpleGraph.mem_neighborFinset] at hx; exact G.loopless v hx, mem_univ _⟩
  have all : G.neighborFinset v = univ.erase v := eq_of_subset_of_card_le sub (by
    rw [card_erase_of_mem (mem_univ v), card_univ, four, SimpleGraph.card_neighborFinset_eq_degree, three])
  have : w ∈ G.neighborFinset v := by rw [all]; exact mem_erase.2 ⟨Ne.symm ne, mem_univ _⟩
  exact (G.mem_neighborFinset v w).1 this
/-- **3. How many rings.** n kinds of records and f facts; each record has three facts and each fact two records, so 2 f = 3 n. A joined net has r = f - n + 1 independent rings (Euler). So r is n / 2 + 1, and with four kinds or more it is three or more, and just three for four. -/
theorem how_many_rings (n f r : ℕ) (ends : 2 * f = 3 * n) (euler : r + n = f + 1) : 2 * r = n + 2 ∧ (4 ≤ n → 3 ≤ r) ∧ (r = 3 ↔ n = 4) := by omega
/-- **4. The least pattern has three free numbers.** Records 0 to 3. Facts: a from 0 to 1, b from 0 to 2, c from 0 to 3, d from 1 to 2, e from 2 to 3, f from 3 to 1. A way is told by how often it crosses each fact, back counted as minus. It comes back to where it began just if at each record as much goes in as out. Then d, e and f are free, and they say the rest. -/
theorem three_free_numbers (a b c d e f : ℤ) : (a + b + c = 0 ∧ a + f = d ∧ b + d = e ∧ c + e = f) ↔ (a = d - f ∧ b = e - d ∧ c = f - e) := by
  omega
/-- **5. Rings last** (the Lincoln session). w: a way along records that ends where it began. A writer c is other to the fact between w i and w (i + 1) if it is one of the two. Then all facts round the ring, together, are silent to every writer. No writer changes them. (A thing that goes over one of the ties does: Pusey session, step 606.) -/
theorem rings_last {ι : Type*} [DecidableEq ι] (w : ℕ → ι) (n : ℕ) (ring : w n = w 0) (c : ι) : ∑ i ∈ range n, ((if c = w i then (1 : ZMod 2) else 0) + if c = w (i + 1) then 1 else 0) = 0 := by
  have h : ∀ m, ∑ i ∈ range m, ((if c = w i then (1 : ZMod 2) else 0) + if c = w (i + 1) then 1 else 0) = (if c = w 0 then 1 else 0) + if c = w m then 1 else 0 := by
    have two : ∀ z : ZMod 2, z + z = 0 := by decide
    intro m; induction m with
    | zero => rw [sum_range_zero, two]
    | succ m ih => rw [sum_range_succ, ih, show ∀ x y z : ZMod 2, x + y + (y + z) = x + (y + y) + z from fun x y z => by ring, two, add_zero]
  rw [h, ring]; split_ifs <;> decide
/-- **6. An odd ring is made.** Facts are made (charge 1) and silent to each other. Then an odd number of them together is made, so it is never nothing. So in the closed pattern, where three facts make a ring, each such ring would be a made thing that is silent to all: one more i. -/
theorem an_odd_ring_is_made {V ι : Type*} [AddCommGroup V] [Module (ZMod 2) V] [DecidableEq ι] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2) (q0 : q 0 = 0) (two : ∀ u v, q (u + v) = q u + q v + B u v) (x : ι → V) (made : ∀ i, q (x i) = 1) (silent : ∀ i j, B (x i) (x j) = 0) (s : Finset ι) : q (∑ i ∈ s, x i) = s.card ∧ (Odd s.card → ∑ i ∈ s, x i ≠ 0) := by
  have h : q (∑ i ∈ s, x i) = s.card := by
    induction s using Finset.induction_on with
    | empty => simpa using q0
    | insert hi ih => rw [sum_insert hi, two, made, ih, map_sum, sum_eq_zero fun j _ => silent _ j, add_zero, card_insert_of_not_mem hi, add_comm]; push_cast; rfl
  refine ⟨h, fun odd z => ?_⟩
  rw [z, q0, ZMod.eq_one_iff_odd.2 odd] at h; exact absurd h (by decide)
/-- **7. In the unrolled net no ring is odd.** There a way comes back only if it has crossed each kind of fact as often forth as back. So its length is even. -/
theorem unrolled_rings_are_even {K : Type*} [Fintype K] [DecidableEq K] (l : List (K × Bool)) (back : ∀ k, l.count (k, true) = l.count (k, false)) : Even l.length := by
  have len : ∀ l : List (K × Bool), l.length = ∑ a, l.count a := fun l => by
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.length_cons, List.count_cons, sum_add_distrib, ← ih, beq_iff_eq, sum_ite_eq, mem_univ, if_true]
  rw [len, Fintype.sum_prod_type]
  refine even_sum _ fun k _ => ?_
  rw [Fintype.sum_bool, back]; exact Even.add_self _
/-- **8. The order does not count.** A place is what was crossed on the way to it, taken together. So two ways that cross the same facts in another order lead to the same place. -/
theorem the_order_does_not_count {M : Type*} [AddCommMonoid M] (start : M) (l l' : List M) (same : l.Perm l') : start + l.sum = start + l'.sum := by rw [same.sum_eq]
/-- **9. No pairs.** If two records had all three facts in common, both writers would be other to just the same facts. What they are together would be silent to every fact: twins, and nobody could tell them apart. So a world of records does not fall into twos. -/
theorem no_pairs {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (F : Set V) (c c' : V) (alike : ∀ f ∈ F, B c f = B c' f) : ∀ f ∈ F, B (c + c') f = 0 := fun f hf => by
  rw [map_add, LinearMap.add_apply, alike f hf]; generalize B c' f = z; revert z; decide
/-- **10. No strangers** (the Finster session). Let each record have d facts, and let every two kinds of records have one fact in common. Then there are d + 1 kinds and (d + 1) d / 2 facts, and so d (d - 1) / 2 independent rings. These are as many as the facts of one record just for d = 3. -/
theorem no_strangers (d : ℕ) (pos : 0 < d) : (d + 1).choose 2 + 1 = d.choose 2 + (d + 1) ∧ (d.choose 2 = d ↔ d = 3) := by
  constructor
  · rw [Nat.choose_succ_succ' d 1, Nat.choose_one_right]; ring
  · rw [Nat.choose_two_right]
    constructor
    · intro e
      have k : d * (d - 1) = 2 * d := by
        have := Nat.div_mul_cancel (Nat.even_mul_pred_self d).two_dvd
        omega
      have : d - 1 = 2 := Nat.eq_of_mul_eq_mul_left pos (by rw [k, mul_comm])
      omega
    · rintro rfl; rfl
/-- **11. Twins among facts.** Two facts of the same two records are other to the same writers. So what they are together is silent to every writer: one meaning, as far as the pattern can tell. A record with three such facts has one side and not three (Finster and Lincoln sessions). -/
theorem twins_among_facts {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (C : Set V) (f g : V) (same : ∀ c ∈ C, B c f = B c g) : ∀ c ∈ C, B c (f + g) = 0 := fun c hc => by
  rw [map_add, same c hc]; generalize B c g = z; revert z; decide
/-- **12. Every pair or none** (the Lincoln session). Let the joining of kinds single out nothing: whatever way the kinds change their names, who was joined is joined. Let each kind have three facts. Then there are four kinds, and each is joined to each other one. Neither the number of kinds nor "no strangers" is put in. -/
theorem every_pair_or_none {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj] (nothing_singled_out : ∀ (σ : Equiv.Perm V) (v w : V), G.Adj v w → G.Adj (σ v) (σ w)) (three : ∀ v, G.degree v = 3) : Fintype.card V = 4 ∧ ∀ v w, v ≠ w → G.Adj v w := by
  obtain ⟨a⟩ := ‹Nonempty V›
  obtain ⟨b, hb⟩ : (G.neighborFinset a).Nonempty := card_pos.1 (by rw [SimpleGraph.card_neighborFinset_eq_degree, three]; norm_num)
  have ab : G.Adj a b := (G.mem_neighborFinset a b).1 hb
  have all : ∀ v w, v ≠ w → G.Adj v w := fun v w ne => by
    have h1 := nothing_singled_out (Equiv.swap a v) a b ab
    rw [Equiv.swap_apply_left] at h1
    have h2 := nothing_singled_out (Equiv.swap (Equiv.swap a v b) w) v _ h1
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h1.ne ne] at h2
    exact h2
  refine ⟨?_, all⟩
  have e : G.neighborFinset a = univ.erase a := by
    ext x; rw [SimpleGraph.mem_neighborFinset, mem_erase]
    exact ⟨fun h => ⟨h.ne', mem_univ _⟩, fun h => all a x (Ne.symm h.1)⟩
  have c := G.card_neighborFinset_eq_degree a
  rw [e, card_erase_of_mem (mem_univ a), card_univ, three] at c
  have : 0 < Fintype.card V := Fintype.card_pos_iff.2 ⟨a⟩
  omega
/-- **13. Back is forth** (the Maldacena session, step 300). In the register a fact crossed twice is nothing. So a place that is told by kinds of facts is told by which of them were crossed an odd number of times. With four kinds of records and three independent rings these are 32 places, and no more. -/
theorem back_is_forth {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (place f : V) : place + f + f = place ∧ Fintype.card (Fin 4 × (Fin 3 → ZMod 2)) = 32 := by
  refine ⟨?_, by decide⟩
  have h : (2 : ZMod 2) • f = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rw [two_smul] at h
  rw [add_assoc, h, add_zero]
/-- **14. And no odd ring there either.** If a ring has crossed each kind of fact an even number of times, its length is even. So that an odd ring may not close is no reason for an endless net. -/
theorem even_by_twos {K : Type*} [Fintype K] [DecidableEq K] (l : List K) (twos : ∀ k, Even (l.count k)) : Even l.length := by
  have len : ∀ l : List K, l.length = ∑ a, l.count a := fun l => by
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.length_cons, List.count_cons, sum_add_distrib, ← ih, beq_iff_eq, sum_ite_eq, mem_univ, if_true]
  rw [len]; exact even_sum _ fun k _ => twos k
/-- **15. One moment** (the Finster session). The act of c takes f to f + B c f c. What was a fact of c before the writing, and what it is after, are other to each other. So the two are never sure at once. And two facts that were silent before are silent after. So each moment has facts that are all silent to each other, and the next moment has them again. -/
theorem one_moment {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (c f g : V) : (B c f = 1 → B f (f + B c f • c) = 1) ∧ (B f g = 0 → B (f + B c f • c) (g + B c g • c) = 0) := by
  constructor
  · intro o; rw [o, one_smul, map_add, self, sym f c, o, zero_add]
  · intro z
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, z, sym f c]
    generalize B c f = a; generalize B c g = b; revert a b; decide
end Join
#print axioms Join.four_at_least
#print axioms Join.the_least_pattern
#print axioms Join.how_many_rings
#print axioms Join.three_free_numbers
#print axioms Join.rings_last
#print axioms Join.an_odd_ring_is_made
#print axioms Join.unrolled_rings_are_even
#print axioms Join.the_order_does_not_count
#print axioms Join.no_pairs
#print axioms Join.no_strangers
#print axioms Join.twins_among_facts
#print axioms Join.every_pair_or_none
#print axioms Join.back_is_forth
#print axioms Join.even_by_twos
#print axioms Join.one_moment
