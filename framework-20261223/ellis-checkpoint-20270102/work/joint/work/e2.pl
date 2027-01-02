s{  rw \[Finset\.sum_comm\]\n  refine Finset\.sum_congr rfl fun i _ => Finset\.sum_congr rfl fun j _ => by ring}{  simp only [Finset.mul_sum]; rw [Finset.sum_comm]\n  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring};
s{rw \[map_add, LinearMap\.add_apply, map_add, map_add, sil, add_zero\]}{simp only [map_add, LinearMap.add_apply, sil, add_zero]; ring};
s{    rw \[← h2\]; abel\n  obtain}{    have m : ∀ x : V, -x = x := fun x => by rw [neg_eq_iff_add_eq_zero, twoV]\n    have h3 : (B b v) • a + -((B a v) • b) = 0 := by rw [← h2]; abel\n    rwa [m] at h3\n  obtain};
s{have := flips x; rw \[h\] at this; have u := unit x; omega}{have h' : swap x = x := h; have t := flips x; rw [h'] at t; have u := unit x; omega};
s{section one\n}{set_option linter.unusedSectionVars false\nsection one\n};
