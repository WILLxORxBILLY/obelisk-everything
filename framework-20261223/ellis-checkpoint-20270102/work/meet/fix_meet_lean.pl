# Turns the first Meet.lean (136e2c7a) into the second one: perl -0pi fix_meet_lean.pl Meet.lean
s|end Meet\n|/-- **6. The cell's own frame is just the cell.** What is in W and is seen by none of its ten items is "neither". So W has no room for a fourth plane: "no place is left out" allows no W that is larger than the cell. (Asked by the framework session.) -/
theorem frame_is_the_cell (r : Rules B q) (c : Cell B q) (x : V) (hx : x ∈ c.W) (hp : ∀ i, B x (c.p i) = 0) (he : ∀ i j, i ≠ j → B x (c.e i j) = 0) : x = 0 := by
  have sees : ∀ m i j, i ≠ j → B (c.p m) (c.e i j) = if m = i ∨ m = j then 1 else 0 := fun m i j h => by rw [r.sym, c.ends i j h]
  rcases bit (q x) with h \| h
  · -- uncharged: then p 0 + x is charged and silent to all places, so it is a place
    obtain ⟨m, hm⟩ := c.full (c.p 0 + x) (c.W.add_mem (c.pW 0) hx) (fun i => by rw [map_add, LinearMap.add_apply, c.pp, hp, add_zero]) (by rw [r.polar, c.qp, h, r.sym, hp]; rfl)
    have look : ∀ i j, i ≠ j → B (c.p 0) (c.e i j) = B (c.p m) (c.e i j) := fun i j hij => by rw [← hm, map_add, LinearMap.add_apply, he i j hij, add_zero]
    have m0 : m = 0 := by
      have a := look 0 1 (by decide); have b := look 0 2 (by decide)
      rw [sees 0 0 1 (by decide), sees m 0 1 (by decide)] at a; rw [sees 0 0 2 (by decide), sees m 0 2 (by decide)] at b
      revert a b; clear hm look; revert m; decide
    subst m0; exact add_right_eq_self.mp hm
  · -- charged: then x is a place, but every place is seen by an edge
    exfalso
    obtain ⟨m, hm⟩ := c.full x hx hp h
    obtain ⟨j, hj⟩ := (show ∀ m : Fin 4, ∃ j, m ≠ j by decide) m
    have := he m j hj; rw [hm, sees m m j hj] at this; simp at this
end Meet
|;
s|(#print axioms Meet.other_side\n)|$1#print axioms Meet.frame_is_the_cell\n|;
