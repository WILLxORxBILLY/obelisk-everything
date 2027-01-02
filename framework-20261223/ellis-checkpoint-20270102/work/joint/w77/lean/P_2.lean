import NearA
import NearB
import NearC
/-! # A near rule that meets the law: the theorems. Agent-written, Jan 1, 2027. The net, the law and the patches are in NearNet.lean; the counting for each kind is in NearA, NearB and NearC. -/
open Finset
namespace NearRule
theorem counted (k : Kind) : (box k).all (fun p => count (codes.getD k []) (codeL (p, p)) (starL (odd p)) == 12 * want k p) = true := by
  have h : ∀ k : Kind, k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 := by decide
  rcases h k with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact kind0
  · exact kind1
  · exact kind2
  · exact kind3
  · exact kind4
  · exact kind5
  · exact kind6
  · exact kind7
  · exact kind8
  · exact kind9
  · exact kind10
  · exact kind11
theorem box_small : ∀ k : Kind, ∀ p ∈ box k, (-15 ≤ p.1 ∧ p.1 < 15) ∧ (-15 ≤ p.2.1 ∧ p.2.1 < 15) ∧ (-15 ≤ p.2.2 ∧ p.2.2 < 15) := by decide +kernel
end NearRule
