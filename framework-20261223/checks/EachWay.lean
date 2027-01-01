import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Tactic
/-! # Each way once. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 334)
W: the things of one depth. For each link i of one depth, `t i` turns it (Bend.lean: `turn`), and `s i x` is its sign for one who holds the parts of x: plus, minus, or 0. `t i` turns the sign of i and no other (`link_turns`, `link_stays`). `k`: anything that no turn changes, as which links are held with one twin alone.
1. `each_way_once`   then any two ways to give the signs, that differ only by turning, come up in the same number of things.
2. `told_too`        also among the things that tell the same of anything, if that is read off the signs: the number of things that tell it is the number of ways that tell it, times one fixed number. -/
namespace EachWay
variable {X I K : Type*} [DecidableEq X] [Fintype I] [DecidableEq I] [DecidableEq K]
def flip (A : Finset I) (r : I → ℤ) : I → ℤ := fun i => if i ∈ A then - r i else r i
omit [DecidableEq X] in
theorem one_turn (W : Finset X) (t : I → X → X) (s : I → X → ℤ) (k : X → K) (back : ∀ i x, t i (t i x) = x) (closed : ∀ i, ∀ x ∈ W, t i x ∈ W)
    (turns : ∀ i x, s i (t i x) = - s i x) (stays : ∀ i j x, j ≠ i → s j (t i x) = s j x) (keeps : ∀ i x, k (t i x) = k x) (i : I) (r : I → ℤ) (c : K) :
    (W.filter fun x => (∀ j, s j x = r j) ∧ k x = c).card = (W.filter fun x => (∀ j, s j x = flip {i} r j) ∧ k x = c).card := by
  refine Finset.card_bij' (fun x _ => t i x) (fun x _ => t i x) ?_ ?_ (fun x _ => back i x) (fun x _ => back i x)
  · intro x hx; rw [Finset.mem_filter] at hx ⊢
    refine ⟨closed i x hx.1, fun j => ?_, by rw [keeps]; exact hx.2.2⟩
    by_cases h : j = i
    · subst h; rw [turns, hx.2.1]; simp [flip]
    · rw [stays i j x h, hx.2.1]; simp [flip, h]
  · intro x hx; rw [Finset.mem_filter] at hx ⊢
    refine ⟨closed i x hx.1, fun j => ?_, by rw [keeps]; exact hx.2.2⟩
    by_cases h : j = i
    · subst h; rw [turns, hx.2.1]; simp [flip]
    · rw [stays i j x h, hx.2.1]; simp [flip, h]
omit [DecidableEq X] in
/-- **Each way comes up equally often** -/
theorem each_way_once (W : Finset X) (t : I → X → X) (s : I → X → ℤ) (k : X → K) (back : ∀ i x, t i (t i x) = x) (closed : ∀ i, ∀ x ∈ W, t i x ∈ W)
    (turns : ∀ i x, s i (t i x) = - s i x) (stays : ∀ i j x, j ≠ i → s j (t i x) = s j x) (keeps : ∀ i x, k (t i x) = k x) (c : K) (A : Finset I) :
    ∀ r : I → ℤ, (W.filter fun x => (∀ j, s j x = r j) ∧ k x = c).card = (W.filter fun x => (∀ j, s j x = flip A r j) ∧ k x = c).card := by
  induction A using Finset.induction_on with
  | empty => intro r; simp [flip]
  | insert hi ih =>
    rename_i i A
    intro r; rw [ih r, one_turn W t s k back closed turns stays keeps i (flip A r) c]
    have e : flip {i} (flip A r) = flip (insert i A) r := by
      funext j; by_cases h : j = i
      · subst h; simp [flip, hi]
      · simp [flip, h]
    rw [e]
omit [DecidableEq I] in
/-- **And so does each way that tells the same.** ways: the signs that come up for c; tell: what is told, read off the signs; n: how often one way comes up -/
theorem told_too {U : Type*} [DecidableEq U] (W : Finset X) (s : X → I → ℤ) (k : X → K) (c : K) (ways : Finset (I → ℤ)) (n : ℕ) (all : ∀ x ∈ W, k x = c → s x ∈ ways)
    (even : ∀ r ∈ ways, (W.filter fun x => s x = r ∧ k x = c).card = n) (tell : (I → ℤ) → U) (u : U) :
    (W.filter fun x => tell (s x) = u ∧ k x = c).card = n * (ways.filter fun r => tell r = u).card := by
  have e : (W.filter fun x => tell (s x) = u ∧ k x = c) = (ways.filter fun r => tell r = u).biUnion fun r => W.filter fun x => s x = r ∧ k x = c := by
    ext x; simp only [Finset.mem_filter, Finset.mem_biUnion]; constructor
    · rintro ⟨h, h', h''⟩; exact ⟨s x, ⟨all x h h'', h'⟩, h, rfl, h''⟩
    · rintro ⟨r, ⟨_, h⟩, h', rfl, h''⟩; exact ⟨h', h, h''⟩
  rw [e, Finset.card_biUnion (fun a _ b _ ab => Finset.disjoint_left.2 fun x ha hb => ab (by rw [Finset.mem_filter] at ha hb; rw [← ha.2.1, hb.2.1]))]
  rw [Finset.sum_congr rfl fun r hr => even r (Finset.mem_filter.1 hr).1, Finset.sum_const, smul_eq_mul, mul_comm]
end EachWay
#print axioms EachWay.each_way_once
#print axioms EachWay.told_too
