s{theorem checked \(k.*?omega\n}{theorem checked (k : Kind) (p : Pl) (hp : p ∈ box k) : rawLaw k p = 12 * want k p := by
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
}s;
