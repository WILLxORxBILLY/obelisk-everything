import Mathlib.Tactic
import Mathlib.Combinatorics.SimpleGraph.Finite
/-! # Joined records counted as the register counts. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027 (Maldacena session; CHAIN
step 300, an attack on the Ellis session's run 109, `closure/join`).
* `back_is_forth`, `crossed_twice`: where places are sums of facts over ZMod 2, crossing a fact back is crossing it forth, and
  crossing it twice is nothing. So run 109's rule "as often forth as back" can only be read as "an even number of times".
* `places_are_few`: places that are sums of the facts of a pattern are finite, 2 ^ (number of facts) at most.
* `mod_two_rings_are_even`: a way that crosses each fact an even number of times has even length (no odd ring closes).
* `each_with_each_is_four`: if every record has three facts and each kind meets each other kind, there are exactly four kinds. -/
namespace JoinModTwo
theorem back_is_forth {K : Type*} (x : K → ZMod 2) : -x = x := by
  funext k; simp only [Pi.neg_apply]; exact ZMod.neg_eq_self_mod_two (x k)
theorem crossed_twice {K : Type*} (x : K → ZMod 2) : x + x = 0 := by
  funext k; simp only [Pi.add_apply, Pi.zero_apply]; exact CharTwo.add_self_eq_zero (x k)
theorem places_are_few (K : Type*) [Fintype K] [DecidableEq K] : Fintype.card (K → ZMod 2) = 2 ^ Fintype.card K := by
  rw [Fintype.card_fun, ZMod.card]
theorem sum_even : ∀ l : List ℕ, (∀ x ∈ l, Even x) → Even l.sum
  | [], _ => by simp
  | x :: xs, h => by
    rw [List.sum_cons]; exact (h x (List.mem_cons_self x xs)).add (sum_even xs (fun y hy => h y (List.mem_cons_of_mem x hy)))
theorem mod_two_rings_are_even {K : Type*} [DecidableEq K] (l : List K) (even : ∀ k, Even (l.count k)) : Even l.length := by
  rw [← List.sum_map_count_dedup_eq_length]
  apply sum_even
  intro x hx; simp only [List.mem_map] at hx; obtain ⟨k, _, rfl⟩ := hx; exact even k
theorem each_with_each_is_four {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (v : V)
    (three : G.degree v = 3) (each : ∀ a b : V, a ≠ b → G.Adj a b) : Fintype.card V = 4 := by
  have hn : G.neighborFinset v = Finset.univ.erase v := by
    ext w; simp only [SimpleGraph.mem_neighborFinset, Finset.mem_erase, Finset.mem_univ, and_true]
    exact ⟨fun h => (G.ne_of_adj h).symm, fun h => each v w (Ne.symm h)⟩
  have h := G.card_neighborFinset_eq_degree v
  rw [hn, Finset.card_erase_of_mem (Finset.mem_univ v), Finset.card_univ, three] at h
  have : 0 < Fintype.card V := Fintype.card_pos_iff.mpr ⟨v⟩
  omega
end JoinModTwo
#print axioms JoinModTwo.back_is_forth
#print axioms JoinModTwo.crossed_twice
#print axioms JoinModTwo.places_are_few
#print axioms JoinModTwo.mod_two_rings_are_even
#print axioms JoinModTwo.each_with_each_is_four
