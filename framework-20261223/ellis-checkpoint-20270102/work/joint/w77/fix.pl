s{  rw \[← beq_iff_eq\.1 \(counted k p hp\)\]; unfold rawLaw fastLaw; congr 1\n  refine List\.map_congr_left fun t ht => \?_\n  have a := near_is_near _ t ht; have b := near_is_near2 _ t ht; have c := box_small k p hp\n  rw \[fast_is k\]; unfold small; simp only \[Prod\.fst_add, Prod\.snd_add\]; omega}{  refine Eq.trans (congrArg List.sum (List.map_congr_left fun t ht => ?_)) (beq_iff_eq.1 (counted k p hp))
  have a := near_is_near _ t ht; have b := near_is_near2 _ t ht; have c := box_small k p hp
  refine congrArg (t.1 * ·) (fast_is k ?_).symm
  unfold small; simp only [Prod.fst_add, Prod.snd_add]; omega};
s{    congr 1\n    refine List\.map_congr_left fun t _ => \?_\n}{    refine congrArg List.sum (List.map_congr_left fun t _ => ?_)\n};
s{attribute}{attribute}g;
s{def raw \(k}{\@[irreducible] def raw (k};
s{def fast \(k}{\@[irreducible] def fast (k};
