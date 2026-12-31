/-
Short.lean -- a short proof for step 200, once F2's lines 1 and 2 are there. Lean 4.15.0 core only. No imports. No `sorry`.
Asked by the Maldacena session: is there a short proof for the place "silent to both makers"? Every pair may have a rule of its own. Of c, made by u and v, asked is (step 200, `OwnRule.Made`)
  left   two that u answers alike, and v answers alike, c answers alike;      new   by what c is to u and v it can be told from nothing, from u and from v.
Given F2 one side is enough, so `right` is not asked here.
`new_to_both`      c is other to both its makers.
`silent_to_both`   let w be silent to u and v, and c other to w. Then c and w make e. Both u and v are other to e, for they are other to c and not to w. So e is to u and to v what c is, and c answers e as it answers itself: silent. But e is new to its maker c. (The step is the auditor's of the Lincoln session, `Audit39.step_196_gives`.)
`own_rule`         all four places: the sum, for each pair.
What stays long is "what a is to b, b is to a" (`OwnRule.both_ways`). One pair can not give it: stone, paper, scissors meets all of this. `one_way_alone`.
-/
namespace Short
variable {U : Type} {D : U → U → Bool}
structure Made (D : U → U → Bool) (u v c : U) : Prop where
  left : ∀ w w', D u w = D u w' → D v w = D v w' → D c w = D c w'
  nothing : ¬ (D c u = false ∧ D c v = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
theorem new_to_both (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) {u v c : U} (uv : D u v = true) (m : Made D u v c) : D c u = true ∧ D c v = true := by
  have n := m.nothing; have f := m.first; have s := m.second
  rw [self, uv] at f; rw [self, two v u, uv] at s
  revert n f s; cases D c u <;> cases D c v <;> decide
/-- both makers are other to w: then c is not -/
theorem other_to_both (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) {u v c : U} (uv : D u v = true) (m : Made D u v c) {w : U} (uw : D u w = true) (vw : D v w = true) : D c w = false := by
  obtain ⟨a, b⟩ := new_to_both self two uv m
  rw [m.left w c (by rw [uw, two, a]) (by rw [vw, two, b])]; exact self c
theorem other_to_first (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) {u v c : U} (uv : D u v = true) (m : Made D u v c) {w : U} (uw : D u w = true) (vw : D v w = false) : D c w = true := by
  rw [m.left w v (by rw [uw, uv]) (by rw [vw, self])]; exact (new_to_both self two uv m).2
theorem other_to_second (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) {u v c : U} (uv : D u v = true) (m : Made D u v c) {w : U} (uw : D u w = false) (vw : D v w = true) : D c w = true := by
  rw [m.left w u (by rw [uw, self]) (by rw [vw, two, uv])]; exact (new_to_both self two uv m).1
theorem silent_to_both (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) (makes : ∀ u v, D u v = true → ∃ c, Made D u v c) {u v c : U} (uv : D u v = true) (m : Made D u v c) {w : U} (uw : D u w = false) (vw : D v w = false) : D c w = false := by
  cases cw : D c w with
  | false => rfl
  | true =>
    exfalso
    obtain ⟨e, n⟩ := makes c w cw
    obtain ⟨cu, cv⟩ := new_to_both self two uv m
    have eu : D e u = true := other_to_first self two cw n cu (by rw [two]; exact uw)
    have ev : D e v = true := other_to_first self two cw n cv (by rw [two]; exact vw)
    have ce : D c e = false := other_to_both self two uv m (by rw [two]; exact eu) (by rw [two]; exact ev)
    rw [two, (new_to_both self two cw n).1] at ce; cases ce
/-- **Every pair may have a rule of its own. Then each is the sum.** -/
theorem own_rule (self : ∀ a, D a a = false) (two : ∀ a b, D a b = D b a) (makes : ∀ u v, D u v = true → ∃ c, Made D u v c) {u v c : U} (uv : D u v = true) (m : Made D u v c) (w : U) : D c w = xor (D u w) (D v w) := by
  cases a : D u w <;> cases b : D v w
  · exact silent_to_both self two makes uv m a b
  · exact other_to_second self two uv m a b
  · exact other_to_first self two uv m a b
  · exact other_to_both self two uv m a b
/-- stone, paper, scissors: every pair may have its own rule, on both sides, and what is made is new to both -/
def ring (a b : Fin 3) : Bool := b == a + 1
theorem one_way_alone : (∀ a, ring a a = false) ∧ (∀ u v, ring u v = true → Made ring u v (v + 1) ∧ ∀ w w', ring w u = ring w' u → ring w v = ring w' v → ring w (v + 1) = ring w' (v + 1)) ∧ ring 0 1 = true ∧ ring 1 0 = false := by
  refine ⟨by decide, fun u v h => ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩, by decide, by decide⟩ <;> revert u v <;> decide
#print axioms new_to_both
#print axioms silent_to_both
#print axioms own_rule
#print axioms one_way_alone
end Short
