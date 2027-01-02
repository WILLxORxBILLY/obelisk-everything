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
theorem in_box : ∀ k : Kind, ∀ q ∈ ends k, ((lo k).1 ≤ q.1 ∧ q.1 ≤ (hi k).1) ∧ ((lo k).2.1 ≤ q.2.1 ∧ q.2.1 ≤ (hi k).2.1) ∧ ((lo k).2.2 ≤ q.2.2 ∧ q.2.2 ≤ (hi k).2.2) := by decide +kernel
theorem mem_run {a b x : ℤ} (h1 : a - 1 ≤ x) (h2 : x ≤ b + 1) : x ∈ run a b := by
  unfold run
  refine List.mem_map.2 ⟨(x - a + 1).toNat, ?_, ?_⟩
  · rw [List.mem_range]; omega
  · show a - 1 + (((x - a + 1).toNat : ℕ) : ℤ) = x; omega
theorem raw_mem {k : Kind} {f : Pl × Pl} (h : raw k f ≠ 0) : f.1 ∈ ends k := by
  have hs : ∃ v, (patches.getD k default).2.lookup f = some v := by
    unfold raw at h
    cases hl : (patches.getD k default).2.lookup f with
    | none => rw [hl] at h; exact absurd rfl h
    | some v => exact ⟨v, rfl⟩
  obtain ⟨v, hv⟩ := hs
  have key : ∀ l : List ((Pl × Pl) × ℤ), l.lookup f = some v → (f, v) ∈ l := by
    intro l
    induction l with
    | nil => intro h; simp at h
    | cons a t ih =>
      intro h
      obtain ⟨a1, a2⟩ := a
      rw [List.lookup_cons] at h
      by_cases e : f = a1
      · subst e; simp at h; subst h; simp
      · have : (f == a1) = false := by simpa using e
        rw [this] at h; exact List.mem_cons_of_mem _ (ih h)
  have hm := key _ hv
  unfold ends
  exact List.mem_append_right _ (List.mem_flatMap.2 ⟨(f, v), hm, by simp⟩)
/-- **4. And at every place of the endless net.** -/
theorem everywhere (k : Kind) (p : Pl) : rawLaw k p = 12 * want k p := by
  by_cases hp : p ∈ box k
  · exact checked k p hp
  · have out : ∀ q ∈ ends k, ¬ ((-1 ≤ q.1 - p.1 ∧ q.1 - p.1 ≤ 1) ∧ (-1 ≤ q.2.1 - p.2.1 ∧ q.2.1 - p.2.1 ≤ 1) ∧ (-1 ≤ q.2.2 - p.2.2 ∧ q.2.2 - p.2.2 ≤ 1)) := by
      intro q hq h
      apply hp
      obtain ⟨a, b, c⟩ := in_box k q hq
      unfold box
      exact List.mem_flatMap.2 ⟨p.1, mem_run (by omega) (by omega), List.mem_flatMap.2 ⟨p.2.1, mem_run (by omega) (by omega), List.mem_map.2 ⟨p.2.2, mem_run (by omega) (by omega), rfl⟩⟩⟩
    have l0 : rawLaw k p = 0 := by
      unfold rawLaw
      apply List.sum_eq_zero
      intro x hx
      obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
      by_contra hne
      have hr : raw k (p + t.2.1, p + t.2.2) ≠ 0 := fun h => hne (by rw [h, mul_zero])
      have hn := near_is_near _ t ht
      refine out _ (raw_mem hr) ?_
      simp only [Prod.fst_add, Prod.snd_add, add_sub_cancel_left]
      exact hn
    have z : ∀ i ∈ ([0,1,2,3] : List ℤ), ind p (spot k i) = 0 := by
      intro i hi
      unfold ind
      rw [if_neg]
      rintro rfl
      refine out (spot k i) ?_ (by simp)
      unfold ends
      apply List.mem_append_left
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hi ⊢
      rcases hi with rfl | rfl | rfl | rfl <;> simp
    rw [l0]; unfold want
    rw [z 0 (by simp), z 1 (by simp), z 2 (by simp), z 3 (by simp)]; norm_num
end NearRule
