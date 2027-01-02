s{/-- \*\*8\. Space is not shared in this way\.\*\*.*?(?=end register)}{/-- **8. Who has read an answer.** h is the thing of one cell, and its answer is read, so h is sure. y is another way of this cell, other to h. z is a way of another cell, silent to h. Then neither y nor y + z is sure, now or by more that becomes sure beside h. So this reader can not know how y stands to z. -/
theorem ways_stay_apart (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0) (h y z : V) (hs : h ∈ S) (o : B h y = 1) (far : B h z = 0) : y ∉ S ∧ y + z ∉ S := by
  refine ⟨fun k => ?_, fun k => ?_⟩
  · have := iso _ hs _ k; rw [o] at this; exact one_ne_zero this
  · have := iso _ hs _ k; rw [map_add, o, far, add_zero] at this; exact one_ne_zero this
/-- **9. Who has read none can know how they stand.** x, y are two ways of one cell, other to each other, and x', y' two ways of another. The cells are silent to each other. Then x + x' and y + y' are silent to each other, and so is the third pair, (x + y) + (x' + y'). So all three relations can be sure together, while each of the ways is open: x + x' is silent to x, but y + y' is other to it. -/
theorem ways_can_be_joined (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (x y x' y' : V) (o : B x y = 1) (o' : B x' y' = 1) (f₁ : B x x' = 0) (f₂ : B x y' = 0) (f₃ : B y x' = 0) (f₄ : B y y' = 0) : B (x + x') (y + y') = 0 ∧ B (x + x') (x + y + (x' + y')) = 0 ∧ B (y + y') (x + y + (x' + y')) = 0 ∧ B (y + y') x = 1 ∧ B (x + x') y = 1 := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  have a : B (x + x') (y + y') = 0 := by simp only [map_add, LinearMap.add_apply, o, o', f₂, sym x' y, f₃]; decide
  have b : B (x + x') (x + x') = 0 := self _
  have c : B (y + y') (y + y') = 0 := self _
  have e : x + y + (x' + y') = (x + x') + (y + y') := by abel
  refine ⟨a, by rw [e, map_add, a, b, add_zero], by rw [e, map_add, c, sym, a, add_zero], ?_, ?_⟩
  · rw [map_add, LinearMap.add_apply, sym y x, o, sym y' x, f₂, add_zero]
  · rw [map_add, LinearMap.add_apply, o, sym x' y, f₃, add_zero]
}s or die 1;
s/(#print axioms Shared\.ways_stay_apart\n)/$1#print axioms Shared.ways_can_be_joined\n/ or die 2;
s/and both are still open beside it\. -\/|\z//;
