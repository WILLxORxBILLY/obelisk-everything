/-
Fork.lean -- is the start made of links or of places? Lean 4.15.0, core only. No `sorry`, no imports.
The core: comparing is one bit, a thing is silent to itself, and comparing adds up (`om (u + v) w = om u w xor om v w`).
A *claw*: one start thing x other to three start things y, z, w that are silent to each other.
1. `links_have_no_claw`   in a start of links (a link has two ends; two links are other when they share just one end), if x is other to three different links, two of those are other. So a start of links never has a claw. (Beineke 1970: line graphs have no claw.)
2. `grid_has_a_claw`      in a start of places on the square net (places other when next to each other), every place has a claw: three of its neighbours are silent to each other. The same in every number of directions from two on.
3. `silence_shows`        comparing adds up, so when x is other to y and to w, the act [[x, y], w] can be made just when y and w are silent. A silence between start things shows as an act that is there.
4. `claw_shows`           so a claw shows as six acts: [x,y], [x,z], [x,w], and [[x,y],z], [[x,y],w], [[x,z],w]. And a start of links never has all six (by 1 and 3).
5. `not_claw_shows`       and [[x,y],[x,z]] can be made just when y and z are other: an act that refutes a claw at x.
So nothing in the core picks the start: any pattern of other and silent is a start. But which one holds is of the sort that acts can show.
-/
namespace Fork
/-! ## 1. Links -/
section links
variable {L P : Type} (ends : L → P → Prop)
/-- two links are other when they are different and share an end (two different links of a simple net share at most one) -/
def Other (u v : L) : Prop := u ≠ v ∧ ∃ p, ends u p ∧ ends v p
/-- **1. No claw in a start of links.** x has just the ends a and b. -/
theorem links_have_no_claw {x y z w : L} {a b : P} (only : ∀ p, ends x p → p = a ∨ p = b)
    (hy : Other ends x y) (hz : Other ends x z) (hw : Other ends x w) (yz : y ≠ z) (yw : y ≠ w) (zw : z ≠ w) :
    Other ends y z ∨ Other ends y w ∨ Other ends z w := by
  obtain ⟨_, p, xp, yp⟩ := hy; obtain ⟨_, q, xq, zq⟩ := hz; obtain ⟨_, r, xr, wr⟩ := hw
  rcases only p xp with rfl | rfl <;> rcases only q xq with rfl | rfl <;> rcases only r xr with rfl | rfl
  all_goals first
    | exact Or.inl ⟨yz, _, yp, zq⟩
    | exact Or.inr (Or.inl ⟨yw, _, yp, wr⟩)
    | exact Or.inr (Or.inr ⟨zw, _, zq, wr⟩)
end links
/-! ## 2. Places on the square net -/
def next (p q : Int × Int) : Bool := (p.1 - q.1).natAbs + (p.2 - q.2).natAbs == 1
/-- **2. Every place of the square net has a claw.** -/
theorem grid_has_a_claw (p : Int × Int) :
    let y := (p.1 + 1, p.2); let z := (p.1 - 1, p.2); let w := (p.1, p.2 + 1)
    next p y ∧ next p z ∧ next p w ∧ !next y z ∧ !next y w ∧ !next z w := by
  simp only [next]; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp <;> omega
/-! ## 3 to 5. Silence shows as an act -/
section core
variable {M : Type} [Add M] (om : M → M → Bool) (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w))
include adds
/-- **3.** -/
theorem silence_shows {x y w : M} (xw : om x w = true) : om (x + y) w = true ↔ om y w = false := by
  rw [adds, xw]; cases om y w <;> simp
/-- **4.** a claw, read off acts that are there -/
theorem claw_shows {x y z w : M} (xy : om x y = true) (xz : om x z = true) (xw : om x w = true)
    (a1 : om (x + y) z = true) (a2 : om (x + y) w = true) (a3 : om (x + z) w = true) :
    om y z = false ∧ om y w = false ∧ om z w = false :=
  ⟨(silence_shows om adds xz).1 a1, (silence_shows om adds xw).1 a2, (silence_shows om adds xw).1 a3⟩
/-- **5.** when both sides can be compared as sums -/
theorem not_claw_shows (symm : ∀ u v, om u v = om v u) (self : ∀ u, om u u = false)
    (adds2 : ∀ u v w, om u (v + w) = xor (om u v) (om u w)) {x y z : M} (xy : om x y = true) (xz : om x z = true) :
    om (x + y) (x + z) = true ↔ om y z = true := by
  rw [adds, adds2, adds2, self, xz, symm y x, xy]; cases om y z <;> simp
end core
end Fork
#print axioms Fork.links_have_no_claw
#print axioms Fork.grid_has_a_claw
#print axioms Fork.silence_shows
#print axioms Fork.claw_shows
#print axioms Fork.not_claw_shows
