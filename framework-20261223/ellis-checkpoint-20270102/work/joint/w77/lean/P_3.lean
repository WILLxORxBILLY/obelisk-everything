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
theorem near_is_near : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.1.1 ∧ t.2.1.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.1 ∧ t.2.1.2.1 ≤ 1) ∧ (-1 ≤ t.2.1.2.2 ∧ t.2.1.2.2 ≤ 1) := by decide +kernel
theorem near_is_near2 : ∀ b : Bool, ∀ t ∈ star b, (-1 ≤ t.2.2.1 ∧ t.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.1 ∧ t.2.2.2.1 ≤ 1) ∧ (-1 ≤ t.2.2.2.2 ∧ t.2.2.2.2 ≤ 1) := by decide +kernel
/-- **3. The twelve patches, place by place**, in whole numbers, by the kernel. -/
theorem checked (k : Kind) (p : Pl) (hp : p ∈ box k) : rawLaw k p = 12 * want k p := by
  have h := beq_iff_eq.1 (List.all_eq_true.1 (counted k) p hp)
  rw [← h, count_is, starL_is]
  unfold rawLaw starC
  rw [List.map_map]
  refine congrArg List.sum (List.map_congr_left fun t ht => ?_)
  have a := near_is_near _ t ht; have b := near_is_near2 _ t ht; have c := box_small k p hp
  have s : small (p + t.2.1) ∧ small (p + t.2.2) := by unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega
  have e : codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2) = codeL (p + t.2.1, p + t.2.2) + 34636833 := by
    unfold codeL code stepC; simp only [Prod.fst_add, Prod.snd_add]; omega
  show t.1 * raw k (p + t.2.1, p + t.2.2) = t.1 * find (codeL (p, p) + (stepC t.2.1 * 32768 + stepC t.2.2)) (codes.getD k [])
  rw [e, find_is k s]
end NearRule
