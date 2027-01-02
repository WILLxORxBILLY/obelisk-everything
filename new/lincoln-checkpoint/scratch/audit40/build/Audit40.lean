/-
Audit40.lean -- audit of Lines.lean and Short.lean (round 40). Lean 4.15.0, core only. No `sorry`. Imports Lines, Short, OwnRule (step 200).
1. `newer`                 what is new by step 196's one-sided word is new by `Lines.Made`'s. So `from_silence` holds for it.
   `one_side_is_enough`    and with step 196's word one side alone does it: no table R, and nothing of it.
2. A third road (`Third`). Of c, made of u and v, asked is, only for what c is to others:
     silent   what both makers are silent to, c is silent to;     alike   two that u answers alike, and v answers alike, c answers alike;     new   it can be told from nothing, from u and from v.
   `third_road`            F2's lines 1 and 2, and the sum for every pair. No start pair that is other both ways, and no word on the other side.
3. `one_pair_is_not_enough`  a pair that is other both ways, with what it makes, all as step 200 asks it, and a third thing that one of the two is other to, one way. This, and not the ring, shows that one pair can not give line 2.
4. `same_worlds`           for a world in which something is other to something: step 200's list, round 39's list, the third, and F2 with the sum are the same worlds. So none of them asks for less in the end.
-/
import Lines
import Short
import OwnRule
namespace Audit40
variable {U : Type} {D : U → U → Bool}
/-! ## 1 -/
theorem newer {L R : Bool → Bool → Bool} {u v c : U} (left : ∀ w, D c w = L (D u w) (D v w)) (right : ∀ w, D w c = R (D w u) (D w v)) (nothing : ¬ (D c u = false ∧ D c v = false)) (first : ¬ (D c u = D u u ∧ D c v = D u v)) (second : ¬ (D c u = D v u ∧ D c v = D v v)) :
    Lines.Made D L R u v c := ⟨left, right, fun h => nothing ⟨h.1, h.2.1⟩, fun h => first ⟨h.1, h.2.1⟩, fun h => second ⟨h.1, h.2.1⟩⟩
/-- **One side is enough.** Let u be other to v and v silent to u. Both are silent to u. So c is silent to u. Then c is nothing, or it is u again. -/
theorem one_side_is_enough (self : ∀ a, D a a = false) (makes : ∀ u v, D u v = true → ∃ c, (∀ w, D u w = false → D v w = false → D c w = false) ∧ ¬ (D c u = false ∧ D c v = false) ∧ ¬ (D c u = D u u ∧ D c v = D u v)) (a b : U) : D a b = D b a := by
  have key : ∀ u v, D u v = true → D v u = true := fun u v uv => by
    cases vu : D v u with
    | true => rfl
    | false =>
      obtain ⟨c, s, n, f⟩ := makes u v uv
      have cu := s u (self u) vu
      cases cv : D c v with
      | false => exact absurd ⟨cu, cv⟩ n
      | true => exact absurd ⟨cu.trans (self u).symm, cv.trans uv.symm⟩ f
  cases h : D a b <;> cases k : D b a
  · rfl
  · rw [key b a k] at h; cases h
  · rw [key a b h] at k; cases k
  · rfl
/-! ## 2 -/
structure Third (D : U → U → Bool) (u v c : U) : Prop where
  silent : ∀ w, D u w = false → D v w = false → D c w = false
  alike : ∀ w w', D u w = D u w' → D v w = D v w' → D c w = D c w'
  nothing : ¬ (D c u = false ∧ D c v = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
theorem third_road (makes : ∀ u v, D u v = true → ∃ c, Third D u v c) : (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧ ∀ u v c, D u v = true → Third D u v c → ∀ w, D c w = xor (D u w) (D v w) := by
  have self : ∀ z, D z z = false := fun z => by
    cases k : D z z with
    | false => rfl
    | true => obtain ⟨c, m⟩ := makes z z k; cases e : D c z with
      | false => exact absurd ⟨e, e⟩ m.nothing
      | true => exact absurd ⟨e.trans k.symm, e.trans k.symm⟩ m.first
  have two := one_side_is_enough self fun u v uv => (makes u v uv).imp fun _ m => ⟨m.silent, m.nothing, m.first⟩
  refine ⟨self, two, fun u v c uv m w => ?_⟩
  have s : Short.Made D u v c := ⟨m.alike, m.nothing, m.first, m.second⟩
  cases a : D u w <;> cases b : D v w
  · exact m.silent w a b
  · exact Short.other_to_second self two uv s a b
  · exact Short.other_to_first self two uv s a b
  · exact Short.other_to_both self two uv s a b
/-! ## 3 -/
theorem one_pair_is_not_enough : OwnRule.Made Audit39.mix 0 1 2 ∧ Audit39.mix 0 1 = true ∧ Audit39.mix 1 0 = true ∧ (∀ a, Audit39.mix a a = false) ∧ Audit39.mix 0 3 = true ∧ Audit39.mix 3 0 = false :=
  ⟨⟨by decide, by decide, by decide, by decide, by decide⟩, by decide, by decide, by decide, by decide, by decide⟩
/-! ## 4 -/
/-- F2, and the sum for what each pair makes -/
def Sum (D : U → U → Bool) : Prop := (∀ a, D a a = false) ∧ (∀ a b, D a b = D b a) ∧ (∃ x y, D x y = true) ∧ ∀ u v, D u v = true → ∃ c, ∀ w, D c w = xor (D u w) (D v w)
def Step200 (D : U → U → Bool) : Prop := OwnRule.World D ∧ ∃ x y, D x y = true ∧ D y x = true
def Round39 (D : U → U → Bool) : Prop := (∃ x y, D x y = true) ∧ (∀ z, D z z = true → ∃ c, Quiet.NewToItself D z c) ∧ ∀ u v, D u v = true → ∃ c, OwnRule.Quietly D u v c
def ThirdList (D : U → U → Bool) : Prop := (∃ x y, D x y = true) ∧ ∀ u v, D u v = true → ∃ c, Third D u v c
theorem same_worlds : (Step200 D ↔ Sum D) ∧ (Round39 D ↔ Sum D) ∧ (ThirdList D ↔ Sum D) := by
  have new : Sum D → ∀ u v, D u v = true → ∃ c, (∀ w, D c w = xor (D u w) (D v w)) ∧ ¬ (D c u = false ∧ D c v = false) ∧ ¬ (D c u = D u u ∧ D c v = D u v) ∧ ¬ (D c u = D v u ∧ D c v = D v v) := fun ⟨self, two, _, makes⟩ u v uv => by
    obtain ⟨c, s⟩ := makes u v uv
    have cu : D c u = true := by rw [s, self, two v u, uv]; rfl
    have cv : D c v = true := by rw [s, self, uv]; rfl
    exact ⟨c, s, fun h => by rw [cu] at h; exact absurd h.1 (by decide), fun h => by rw [cu, self] at h; exact absurd h.1 (by decide), fun h => by rw [cv, self] at h; exact absurd h.2 (by decide)⟩
  refine ⟨⟨fun ⟨W, x, y, xy, yx⟩ => ?_, fun S => ?_⟩, ⟨fun ⟨e, i, q⟩ => ?_, fun S => ?_⟩, ⟨fun ⟨e, m⟩ => ?_, fun S => ?_⟩⟩
  · obtain ⟨self, two, s⟩ := OwnRule.own_rule W xy yx
    exact ⟨self, two, ⟨x, y, xy⟩, fun u v uv => (W u v uv).imp fun c m w => (s u v c uv m w).1⟩
  · obtain ⟨x, y, xy⟩ := S.2.2.1
    refine ⟨fun u v uv => ?_, x, y, xy, (S.2.1 y x).trans xy⟩
    obtain ⟨c, s, n, f, g⟩ := new S u v uv
    have r : ∀ w, D w c = xor (D w u) (D w v) := fun w => by rw [S.2.1 w c, s, S.2.1 u w, S.2.1 v w]
    exact ⟨c, fun w w' a b => by rw [s, s, a, b], fun w w' a b => by rw [r, r, a, b], n, f, g⟩
  · have self := Quiet.itself i
    obtain ⟨two, s⟩ := OwnRule.short_road self q
    exact ⟨self, two, e, fun u v uv => (q u v uv).imp fun c m => s u v c uv m⟩
  · refine ⟨S.2.2.1, fun z h => absurd (h.symm.trans (S.1 z)) (by decide), fun u v uv => ?_⟩
    obtain ⟨c, s⟩ := S.2.2.2 u v uv
    exact ⟨c, fun w h => by rw [s, h]; cases D u w <;> rfl, fun w h => by rw [S.2.1 w c, s, S.2.1 u w, h, S.2.1 v w]; cases D w v <;> rfl, fun w w' a b a' b' => by rw [s, s, a, b, a', b']⟩
  · obtain ⟨self, two, s⟩ := third_road m
    exact ⟨self, two, e, fun u v uv => (m u v uv).imp fun c t => s u v c uv t⟩
  · refine ⟨S.2.2.1, fun u v uv => ?_⟩
    obtain ⟨c, s, n, f, g⟩ := new S u v uv
    exact ⟨c, fun w a b => by rw [s, a, b]; rfl, fun w w' a b => by rw [s, s, a, b], n, f, g⟩
end Audit40
#print axioms Audit40.newer
#print axioms Audit40.one_side_is_enough
#print axioms Audit40.third_road
#print axioms Audit40.one_pair_is_not_enough
#print axioms Audit40.same_worlds
