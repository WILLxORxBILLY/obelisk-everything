/-! # What keeps a thing at a place? Core Lean 4.15.0. Agent-written, Jan 2, 2027. (CHAIN step 414)
Things mean sums of start things, x + x = 0, and om says if two are other. `turn y x` is what y makes of x: x + y if they are other, and x if not.
1. `turn_keeps`       a turn by y keeps for any two things if they are other. So it is a symmetry of all comparing.
2. `turn_back`        twice is nothing.
3. `made_alike`       let R be any property of meanings that no turn changes. Then what y makes of x has R just if x has it.
4. `places_alike`     so two places next to each other have R both or neither, and their link as well.
5. `whole_past_alike`  and every made thing has R just if the start thing at the bottom of its line has it. So no such R tells a thing at one place from a thing that is spread over many.
6. `acts_everywhere`  a thing l without a place, silent to all places, is other to p + k just if it is other to the kind k. So it acts at every place alike. -/
namespace Somewhere
variable {M : Type} (add : M → M → M) (zero : M) (om : M → M → Bool)
def turn (y x : M) : M := if om x y then add x y else x
section
variable (adds : ∀ u v w, om (add u v) w = xor (om u w) (om v w)) (adds2 : ∀ u v w, om u (add v w) = xor (om u v) (om u w)) (symm : ∀ u v, om u v = om v u) (self : ∀ u, om u u = false)
include adds adds2 symm self
theorem turn_keeps (y x z : M) : om (turn add om y x) (turn add om y z) = om x z := by
  unfold turn; cases hx : om x y <;> cases hz : om z y <;> simp [adds, adds2, self, hx, hz, symm y z, symm y x]
end
theorem turn_back (adds : ∀ u v w, om (add u v) w = xor (om u w) (om v w)) (self : ∀ u, om u u = false) (assoc : ∀ x y z, add (add x y) z = add x (add y z)) (twice : ∀ x, add x x = zero) (none : ∀ x, add x zero = x) (y x : M) :
    turn add om y (turn add om y x) = x := by
  unfold turn; cases hx : om x y
  · simp [hx]
  · simp [adds, self, hx, assoc, twice, none]
variable (R : M → Prop) (same : ∀ y x, R (turn add om y x) ↔ R x)
include same
theorem made_alike (x y : M) (h : om x y = true) : R (add x y) ↔ R x := by have := same y x; unfold turn at this; rwa [if_pos h] at this
theorem places_alike (comm : ∀ x y, add x y = add y x) (symm : ∀ u v, om u v = om v u) (p q : M) (h : om p q = true) : (R p ↔ R q) ∧ (R (add p q) ↔ R p) := by
  have a := made_alike add om R same p q h
  have b := made_alike add om R same q p (by rw [symm]; exact h)
  rw [comm] at b; exact ⟨a.symm.trans b, a⟩
inductive Th (I : Type) | leaf : I → Th I | act : Th I → Th I → Th I
variable {I : Type} (μ : I → M)
def mean : Th I → M | .leaf i => μ i | .act x y => add (mean x) (mean y)
def Made : Th I → Prop | .leaf _ => True | .act x y => om (mean add μ x) (mean add μ y) = true ∧ Made x ∧ Made y
def bottom : Th I → I | .leaf i => i | .act x _ => bottom x
theorem whole_past_alike : ∀ z : Th I, Made add om μ z → (R (mean add μ z) ↔ R (μ (bottom z)))
  | .leaf _, _ => Iff.rfl
  | .act x _, h => (made_alike add om R same _ _ h.1).trans (whole_past_alike x h.2.1)
omit same in
theorem acts_everywhere (adds : ∀ u v w, om (add u v) w = xor (om u w) (om v w)) (p k l : M) (pl : om p l = false) : om (add p k) l = om k l := by rw [adds, pl]; cases om k l <;> rfl
end Somewhere
#print axioms Somewhere.turn_keeps
#print axioms Somewhere.turn_back
#print axioms Somewhere.made_alike
#print axioms Somewhere.places_alike
#print axioms Somewhere.whole_past_alike
#print axioms Somewhere.acts_everywhere
