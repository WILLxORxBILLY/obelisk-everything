import Mathlib
/-! On step 254, question (c), for every net. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
G = the places (any group of steps), W = the ways. A thing: where it is and its way. Two things are next to each other if a way leads from the one to the other. Then they change ways, and each goes one link. Else each just goes. -/
namespace PairAll
variable {G : Type*} [AddCommGroup G]
abbrev T (G : Type*) := G × G   -- (place, way)
open Classical in
noncomputable def beat (W : Set G) (s : T G × T G) : T G × T G :=
  if s.1.1 - s.2.1 ∈ W then ((s.1.1 + s.2.2, s.2.2), (s.2.1 + s.1.2, s.1.2)) else ((s.1.1 + s.1.2, s.1.2), (s.2.1 + s.2.2, s.2.2))
/-- The first stands one step of its own way ahead of the second: they are about to go apart, or to go on together. -/
def pair (b u v : G) : T G × T G := ((b + u, u), (b, v))
/-- 1. One beat: again such a pair, with the ways changed over, one step of u further. -/
theorem one_beat (W : Set G) (b u v : G) (hu : u ∈ W) : beat W (pair b u v) = pair (b + u) v u := by
  simp only [beat, pair, add_sub_cancel_left, hu, if_true]
/-- **2. So any two ways hold together for ever, and the pair goes on by the mean of the two:** after 2 n beats it stands n (u + v) further. -/
theorem holds_and_goes (W : Set G) (b u v : G) (hu : u ∈ W) (hv : v ∈ W) (n : ℕ) : (beat W)^[2 * n] (pair b u v) = pair (b + n • (u + v)) u v := by
  induction n with
  | zero => simp
  | succ n ih => rw [show 2 * (n + 1) = 2 + 2 * n by ring, Function.iterate_add_apply, ih]; simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id]; rw [one_beat W _ _ _ hu, one_beat W _ _ _ hv, succ_nsmul]; congr 1; abel
/-- 3. If the ways are opposite, it stays where it is. -/
theorem at_rest (W : Set G) (b u : G) (hu : u ∈ W) (hv : -u ∈ W) (n : ℕ) : (beat W)^[2 * n] (pair b u (-u)) = pair b u (-u) := by
  rw [holds_and_goes W b u (-u) hu hv]; simp
end PairAll
#print axioms PairAll.holds_and_goes
#print axioms PairAll.at_rest
