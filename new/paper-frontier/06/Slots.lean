namespace SlotBarrier
-- Filtering all r-tuples requires reaching every listed image of a fixed tuple.
theorem terms (words : List (Nat → Nat)) (start : List Nat)
    (targets : List (List Nat)) (nd : targets.Nodup)
    (hit : ∀ t ∈ targets, ∃ w ∈ words, start.map w = t) :
    targets.length ≤ words.length := by
  have h : targets ⊆ words.map (fun f => start.map f) := by
    intro t ht
    obtain ⟨w,hw,hw'⟩ := hit t ht
    exact List.mem_map.mpr ⟨w,hw,hw'⟩
  simpa using nd.length_le_of_subset h

-- One such image is disjoint from the original tuple when there is room.
theorem movement (p : Nat → Nat) (inj : ∀ a b, p a = p b → a = b)
    (s moved : List Nat) (nd : s.Nodup) (ni : (s.map p).Nodup)
    (dis : ∀ x ∈ s, p x ∉ s)
    (support : ∀ x ∈ s ++ s.map p, p x ≠ x → x ∈ moved) :
    2*s.length ≤ moved.length := by
  have both : (s ++ s.map p).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨nd,ni,?_⟩
    intro x hx y hy e
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    exact dis z hz (e ▸ hx)
  have sub : s ++ s.map p ⊆ moved := by
    intro x hx
    apply support x hx
    intro e
    rcases List.mem_append.mp hx with ha|hb
    · exact dis x ha (e.symm ▸ ha)
    · obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hb
      exact dis z hz ((inj _ _ e).symm ▸ hz)
  have t := both.length_le_of_subset sub
  rw [List.length_append,List.length_map] at t
  omega

-- Marginal benefit of one extra repeated label before triple occupancy.
theorem double_step (z l : Nat) : (2*(z+1) ≤ l+z+1) ↔ z<l := by omega
-- Repeating a slot cannot change whether its common label is selected.
theorem repeated (x : Nat) (keep : List Nat) (r : Nat) :
    List.replicate (r+1) x ⊆ keep ↔ x ∈ keep := by
  constructor
  · exact fun h => h (by simp)
  · intro h y hy
    have : y = x := by simpa using hy
    exact this.symm ▸ h
#print axioms terms
#print axioms movement
#print axioms double_step
#print axioms repeated
end SlotBarrier
