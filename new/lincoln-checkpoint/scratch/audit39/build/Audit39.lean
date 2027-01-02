/-
Audit39.lean -- audit of QUIET.md and Quiet.lean (round 39). Lean 4.15.0, core only. No `sorry`. Imports Quiet, SameAndOther (step 196), Turn (round 36).
`Quiet.Quiet` has four clauses: for each maker, and for each direction. Two of them do all the work (`Half`):
   from_v   if v is silent to w, c is to w what u is to w;        to_u   if w is silent to u, w is to c what w is to v.
1. `half_both_ways`     these two alone give: if u is other to v, v is other to u. Any number of answers.
   `half_gives_all`     and with two answers they give the other two clauses. So neither "both sides alike" nor "no favourite" is put in.
   `three_not_enough`   the three clauses without `to_u` do not; nor the three without `from_v`.
2. `step_196_gives`     the premises of step 196, with its start pair, give the whole demand. For any number of answers.
   `not_the_other_way`  the nine things of round 36 meet the demand, and no table fits them. So the demand is weaker.
3. `only_two_way_make`  if only two that are other to each other make something, a one-way difference stands.
4. `last_place_yes`     if the last place is not asked of c itself, "yes" is possible too: the nine again.
-/
import Quiet
import SameAndOther
import Turn
namespace Audit39
variable {U A : Type}
/-! ## 1. Two clauses -/
structure Half (o : A) (D : U → U → A) (u v c : U) : Prop where
  from_v : ∀ w, D v w = o → D c w = D u w
  to_u : ∀ w, D w u = o → D w c = D w v
theorem half_both_ways {o : A} {D : U → U → A} (self : ∀ a, D a a = o) (makes : ∀ u v, D u v ≠ o → ∃ c, Half o D u v c) {u v : U} (uv : D u v ≠ o) : D v u ≠ o := fun vu => by
  obtain ⟨c, h⟩ := makes u v uv
  have uc : D u c = D u v := h.to_u u (self u)
  have vc : D v c = o := (h.to_u v vu).trans (self v)
  exact uv (uc.symm.trans ((h.from_v c vc).symm.trans (self c)))
theorem half_line_two {D : U → U → Bool} (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, Half false D u v c) (a b : U) : D a b = D b a := by
  have key : ∀ a b, D a b = true → D b a = true := fun a b h => by
    have := half_both_ways self (fun u v uv => makes u v (by cases k : D u v with | true => rfl | false => exact absurd k uv)) (u := a) (v := b) (by rw [h]; decide)
    cases k : D b a with | true => rfl | false => exact absurd k this
  cases h : D a b <;> cases k : D b a
  · rfl
  · rw [key b a k] at h; cases h
  · rw [key a b h] at k; cases k
  · rfl
/-- **With two answers the two clauses give all four.** -/
theorem half_gives_all {D : U → U → Bool} (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, Half false D u v c) {u v c : U} (h : Half false D u v c) : Quiet.Quiet false D u v c := by
  have sy := half_line_two self makes
  exact ⟨fun w a => by rw [sy c w, sy v w]; exact h.to_u w (by rw [sy]; exact a), h.from_v, h.to_u, fun w a => by rw [sy w c, sy w u]; exact h.from_v w (by rw [sy]; exact a)⟩
theorem three_not_enough : (∀ a, Quiet.arrow a a = false) ∧ Quiet.arrow 0 1 = true ∧ Quiet.arrow 1 0 = false ∧
    (∀ u v, Quiet.arrow u v = true → ∃ c, (∀ w, Quiet.arrow u w = false → Quiet.arrow c w = Quiet.arrow v w) ∧ (∀ w, Quiet.arrow v w = false → Quiet.arrow c w = Quiet.arrow u w) ∧ ∀ w, Quiet.arrow w v = false → Quiet.arrow w c = Quiet.arrow w u) ∧
    ∀ u v, Quiet.arrow u v = true → ∃ c, (∀ w, Quiet.arrow u w = false → Quiet.arrow c w = Quiet.arrow v w) ∧ (∀ w, Quiet.arrow w u = false → Quiet.arrow w c = Quiet.arrow w v) ∧ ∀ w, Quiet.arrow w v = false → Quiet.arrow w c = Quiet.arrow w u := by decide
/-! ## 2. Against step 196 -/
open SameAndOther in
theorem step_196_gives {o : A} {D : U → U → A} {G : A → A → A} (h : World o D G) {x y : U} (xy : D x y ≠ o) (yx : D x y = D y x) {u v c : U} (uv : D u v ≠ o) (m : Made o D G u v c) : Quiet.Quiet o D u v c := by
  have self := nothing_other_to_itself h
  have sy := both_ways h xy yx
  have ca := fun {s : A} (s0 : s ≠ o) => carry h xy yx s0
  have cu : D c u = D u v := by rw [m.left, self, sy v u]; exact (ca uv).1
  have cv : D c v = D u v := by rw [m.left, self]; exact (ca uv).2
  -- two makers that are silent to w
  have none : ∀ w, D u w = o → D v w = o → G o o = o := fun w a b => by
    apply Classical.byContradiction; intro r
    have cw : D c w = G o o := by rw [m.left, a, b]
    have wc : D w c ≠ o := by rw [sy, cw]; exact r
    obtain ⟨e, n⟩ := h.makes w c wc
    have eu : D e u = D u v := by rw [n.left, sy w u, a, cu]; exact (ca uv).1
    have ev : D e v = D u v := by rw [n.left, sy w v, b, cv]; exact (ca uv).1
    have ce : D c e = o := by rw [m.left, sy u e, sy v e, eu, ev]; exact cancel h xy yx uv
    have ec : D e c = D w c := by rw [n.left, self]; exact (ca wc).2
    rw [sy, ce] at ec; exact wc ec.symm
  have lu : ∀ w, D u w = o → D c w = D v w := fun w a => by
    rw [m.left, a]
    rcases Classical.em (D v w = o) with b | b
    · rw [b]; exact none w a b
    · exact (ca b).1
  have lv : ∀ w, D v w = o → D c w = D u w := fun w b => by
    rw [m.left, b]
    rcases Classical.em (D u w = o) with a | a
    · rw [a]; exact none w a b
    · exact (ca a).2
  exact ⟨lu, lv, fun w a => by rw [sy w c, sy w v]; exact lu w (by rw [sy]; exact a), fun w b => by rw [sy w c, sy w u]; exact lv w (by rw [sy]; exact b)⟩
/-- nine things, each other to the eight others -/
def nine (a b : Fin 9) : Bool := a != b
/-- **Not the other way.** The nine meet the demand and "nothing is other to itself", what is made is Turn's third on the line, and no table fits: with both makers other to w the answer is yes for some w and no for another. -/
theorem not_the_other_way : (∀ a, nine a a = false) ∧ (∀ u v, nine u v = true → Quiet.Quiet false nine u v (Turn.line u v)) ∧ ¬ ∃ G : Bool → Bool → Bool, ∀ u v w, nine u v = true → nine (Turn.line u v) w = G (nine u w) (nine v w) := by
  refine ⟨by decide, fun u v h => ⟨?_, ?_, ?_, ?_⟩, fun ⟨G, h⟩ => ?_⟩
  · revert u v; decide
  · revert u v; decide
  · revert u v; decide
  · revert u v; decide
  · have a := h 0 1 2 (by decide); have b := h 0 1 3 (by decide)
    have e : nine (Turn.line 0 1) 2 ≠ nine (Turn.line 0 1) 3 := by decide
    exact e (a.trans b.symm)
/-! ## 3. If only two-way others make -/
/-- 0, 1, 2 each other to the two others; 0 and 1 are other to 3, and 3 to nothing -/
def mix (a b : Fin 4) : Bool := (a != b && a != 3 && b != 3) || (b == 3 && (a == 0 || a == 1))
def third (a b : Fin 4) : Fin 4 := match a, b with | 0, 1 | 1, 0 => 2 | 0, 2 | 2, 0 => 1 | 1, 2 | 2, 1 => 0 | _, _ => 3
theorem only_two_way_make : (∀ a, mix a a = false) ∧ (∀ u v, mix u v = true → mix v u = true → (∀ w, mix u w = false → mix (third u v) w = mix v w) ∧ (∀ w, mix v w = false → mix (third u v) w = mix u w) ∧ (∀ w, mix w u = false → mix w (third u v) = mix w v) ∧ ∀ w, mix w v = false → mix w (third u v) = mix w u) ∧
    mix 0 3 = true ∧ mix 3 0 = false ∧ mix 0 1 = true ∧ mix 1 0 = true := by decide
/-! ## 4. The last place -/
theorem last_place_yes : ∀ u v w, nine u v = true → nine u w = true → nine v w = true → w ≠ Turn.line u v → nine (Turn.line u v) w = true := by decide
end Audit39
#print axioms Audit39.half_both_ways
#print axioms Audit39.half_gives_all
#print axioms Audit39.three_not_enough
#print axioms Audit39.step_196_gives
#print axioms Audit39.not_the_other_way
#print axioms Audit39.only_two_way_make
#print axioms Audit39.last_place_yes
