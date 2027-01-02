s{end register\n}{/-- what an act of u does to x -/
def act (u x : V) : V := x + B u x • u
/-- **10. Two acts make the thing and its record change places.** h: the thing, r: its record, both made and silent to each other. v: any made thing that is other to both (an open way across). Then h + r + v is made as well. Let v act, and then h + r + v. The thing is where its record was, and the record where the thing was. And whatever is silent to v and to h + r stays as it is: the kept thing, "they agree", and all the rest of the world. In any world. (Asked by the Lincoln session.) -/
theorem change_places (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (pol : ∀ x y, q (x + y) = q x + q y + B x y) (h r v : V) (qh : q h = 1) (qr : q r = 1) (qv : q v = 1) (hr : B h r = 0) (vh : B v h = 1) (vr : B v r = 1) : q (h + r + v) = 1 ∧ act B (h + r + v) (act B v h) = r ∧ act B (h + r + v) (act B v r) = h ∧ ∀ x, B v x = 0 → B (h + r) x = 0 → act B (h + r + v) (act B v x) = x := by
  have tw : ∀ x : V, x + x = 0 := fun x => by
    have k : (2 : ZMod 2) • x = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at k
  have hv : B h v = 1 := by rw [sym]; exact vh
  have rv : B r v = 1 := by rw [sym]; exact vr
  have rh : B r h = 0 := by rw [sym]; exact hr
  refine ⟨?_, ?_, ?_, fun x a b => ?_⟩
  · rw [pol, pol, qh, qr, qv, hr, map_add, LinearMap.add_apply, hv, rv]; decide
  · have e : B (h + r + v) (h + v) = 1 := by simp only [map_add, LinearMap.add_apply, self, hv, rv, rh, vh]; decide
    rw [act, act, vh, one_smul, e, one_smul, show h + v + (h + r + v) = (h + h) + (v + v) + r by abel, tw, tw, zero_add, zero_add]
  · have e : B (h + r + v) (r + v) = 1 := by simp only [map_add, LinearMap.add_apply, self, hv, rv, hr, vr]; decide
    rw [act, act, vr, one_smul, e, one_smul, show r + v + (h + r + v) = (r + r) + (v + v) + h by abel, tw, tw, zero_add, zero_add]
  · rw [act, act, a, zero_smul, add_zero, map_add, LinearMap.add_apply, b, a, add_zero, zero_smul, add_zero]
end register
} or die 1;
$_ .= "#print axioms Shared.change_places\n";
