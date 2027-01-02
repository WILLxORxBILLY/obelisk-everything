import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
/-! # A place that keeps a record by itself has three directions at least. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 618)
One place with n links, n = 2 d in d directions: link i goes forth in direction i, link d + i back. Any two steps there are other (step 602). So for two sets of steps, done at the place, A and B, count all pairs and leave out a step with itself: they are other if |A| |B| - |A ∩ B| is odd (`other_sets` has the count). A set is written as a number in twos.
A record: one act c that is other to three different things, silent to each other (the Ellis session's run 94).
1. `line`, `flat`  with two links and with four there is none, whatever c and the three are.
2. `space`         with six there is: the three are to go straight through the place in each of the three directions, and c is one step in each direction. That c is at four points, the place and three neighbours.
3. `twenty_eight`, `thirty_six`  of the 63 sets of steps 28 have the charge 1. Turn the charge by the whole turn, all six steps, and it is 36, and 27 have not. These are the numbers of the Finster session's least world that keeps records.
4. `turn_charge`   the whole turn has the charge of d, by odd and even. So in a flat net it is not made. -/
namespace PlaceKeeps
def size (a : ℕ) : ℕ := ((List.range 10).filter fun i => a.testBit i).length
def other (a b : ℕ) : Bool := (size a * size b + size (a &&& b)) % 2 == 1
def charge (a : ℕ) : ℕ := size a * (size a + 1) / 2 % 2
/-- is there a record among the sets of n steps? -/
def keeps (n : ℕ) : Bool :=
  let S := (List.range (2 ^ n)).drop 1
  S.any fun c => let N := S.filter (other c); N.any fun a => N.any fun b => a < b && !other a b && N.any fun d => b < d && !other a d && !other b d
theorem other_sets {A : Type*} [DecidableEq A] (S T : Finset A) : ((S ×ˢ T).filter fun p => p.1 ≠ p.2).card + (S ∩ T).card = S.card * T.card := by
  rw [← Finset.card_product, ← Finset.filter_card_add_filter_neg_card_eq_card (s := S ×ˢ T) (fun p => p.1 ≠ p.2)]
  congr 1
  refine Finset.card_bij (fun x _ => (x, x)) (fun x h => ?_) (fun _ _ _ _ h => (Prod.mk.inj h).1) (fun p h => ?_)
  · simpa using h
  · obtain ⟨m, e⟩ := Finset.mem_filter.1 h
    rw [Finset.mem_product] at m
    have e : p.1 = p.2 := not_not.1 e
    exact ⟨p.1, Finset.mem_inter.2 ⟨m.1, e ▸ m.2⟩, Prod.ext rfl e⟩
theorem line : keeps 2 = false := by decide
set_option maxRecDepth 20000 in
theorem flat : keeps 4 = false := by decide
/-- straight through in direction 1, 2, 3 is 9, 18, 36; one step in each is 7 -/
theorem space : (other 7 9 && other 7 18 && other 7 36 && !other 9 18 && !other 9 36 && !other 18 36) = true := by decide
set_option maxRecDepth 20000 in
theorem twenty_eight : ((List.range 64).filter fun a => charge a == 1).length = 28 := by decide
set_option maxRecDepth 20000 in
theorem thirty_six : ((List.range 64).filter fun a => (charge a + (other 63 a).toNat) % 2 == 1).length = 36 := by decide
theorem turn_charge (d : ℕ) : (2 * d) * (2 * d + 1) / 2 % 2 = d % 2 := by
  rw [show (2 * d) * (2 * d + 1) = 2 * (d * (2 * d + 1)) by ring, Nat.mul_div_cancel_left _ (by norm_num), Nat.mul_mod, Nat.add_mod]
  simp
end PlaceKeeps
#print axioms PlaceKeeps.other_sets
#print axioms PlaceKeeps.line
#print axioms PlaceKeeps.flat
#print axioms PlaceKeeps.space
#print axioms PlaceKeeps.twenty_eight
#print axioms PlaceKeeps.thirty_six
#print axioms PlaceKeeps.turn_charge
