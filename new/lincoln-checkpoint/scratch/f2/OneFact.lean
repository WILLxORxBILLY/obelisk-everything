/-
OneFact.lean -- F2 begins with two assumptions: nothing is other to itself, and otherness is the same both ways. Do they have to be assumed? Lean 4.15.0 core only. No imports. No `sorry`.
A `World`: things, and an answer D a b, yes or no, for "a to b". It is NOT asked that D b a is D a b. Asked is:
  self    nothing is other to itself. (`naming`: that each thing gives itself one and the same answer is the same demand under a name.)
  makes   if u is other to v, one way being enough, a thing c is there that they make. What c is to w is fixed by what u is to w and what v is to w, the same way everywhere: a table t. (One side only: what w is to c is not tabled.)
          c is new to its own two makers: by what c is to u and to v it can be told from nothing (which is silent to both), from u, and from v.
The better form is `Audit34.two_way_world` and `Audit34.one_way_world`: with the table on both sides, no maker preferred, and one made thing that is not nothing, there are just two kinds of world.
1. `all_two_way`   if some two things are other to each other, then otherness is the same both ways, for all things there.
   `the_sum`       and what is made is other to w just when exactly one of its makers is. So F2's line 2 and the sum of F4 follow from one fact: two things are other to each other.
2. `never_mixed`   one-way and two-way differences never stand in one world.
3. `stone_paper_scissors`   (first found in step 188, `Ways.round`) worlds in which every difference is one-way are there: three things in a ring, each other to the next only, and [u, v] is other to w when neither u nor v is.
   `out_of_silence_nothing` they are out if two makers that are silent to w make something silent to w. Then no two-way fact is needed: any difference is two-way.
4. `there_is_one`  the world of x, y and both meets it all.
5. Each premise removed: `not_new_from_nothing`, `not_new_from_a_maker`.
-/
namespace OneFact
variable {U : Type} {D : U → U → Bool} {t : Bool → Bool → Bool}
/-- c is what u and v make, and is new to them -/
structure Makes (D : U → U → Bool) (t : Bool → Bool → Bool) (u v c : U) : Prop where
  table : ∀ w, D c w = t (D u w) (D v w)
  nothing : ¬ (D c u = false ∧ D c v = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
structure World (D : U → U → Bool) (t : Bool → Bool → Bool) : Prop where
  self : ∀ a, D a a = false
  makes : ∀ u v, D u v = true → ∃ c, Makes D t u v c
/-- **Only a name.** Let each thing give itself one and the same answer s, whichever it is. Then "not the answer s" is silent on itself. -/
theorem naming {D : U → U → Bool} {s : Bool} (h : ∀ a, D a a = s) : (∀ a, xor (D a a) s = false) ∧ ∀ a b, xor (D a b) s = true ↔ D a b ≠ s :=
  ⟨fun a => by rw [h a]; cases s <;> rfl, fun a b => by cases D a b <;> cases s <;> decide⟩
/-- what a two-way difference says of the table -/
theorem from_two_way (w : World D t) {p q : U} (pq : D p q = true) (qp : D q p = true) : t false true = true ∧ t true false = true := by
  obtain ⟨c, m⟩ := w.makes p q pq
  have hp := m.table p; have hq := m.table q
  rw [w.self, qp] at hp; rw [w.self, pq] at hq
  have n := m.nothing; have f := m.first; have s := m.second
  rw [hp, hq] at n f s; rw [w.self, pq] at f; rw [w.self, qp] at s
  revert n f s; cases t false true <;> cases t true false <;> decide
/-- what a one-way difference says of the table -/
theorem from_one_way (w : World D t) {y x : U} (yx : D y x = true) (xy : D x y = false) : t false false = true := by
  obtain ⟨c, m⟩ := w.makes y x yx
  have hy := m.table y; have hx := m.table x
  rw [w.self, xy] at hy; rw [w.self, yx] at hx
  have n := m.nothing; have f := m.first
  rw [hy, hx] at n f; rw [w.self, yx] at f
  revert n f; cases t false false <;> cases t true false <;> decide
/-- **Never mixed.** -/
theorem never_mixed (w : World D t) {p q : U} (pq : D p q = true) (qp : D q p = true) {y x : U} (yx : D y x = true) (xy : D x y = false) : False := by
  obtain ⟨t01, t10⟩ := from_two_way w pq qp
  have t00 := from_one_way w yx xy
  -- c = [y, x] is silent to itself: so t true true = false, and y and x are other to c
  obtain ⟨c, mc⟩ := w.makes y x yx
  have cc := (mc.table c).symm.trans (w.self c)
  have both : ∀ a b, t a b = false → a = true ∧ b = true ∧ t true true = false := fun a b h => by
    cases a <;> cases b
    · rw [t00] at h; cases h
    · rw [t01] at h; cases h
    · rw [t10] at h; cases h
    · exact ⟨rfl, rfl, h⟩
  obtain ⟨_, xc, t11⟩ := both _ _ cc
  have t0 : ∀ b, t false b = true := fun b => by cases b <;> assumption
  -- d = [x, c] is other to y; n = [d, y] is other to y; e = [n, y] can not be silent to itself
  obtain ⟨d, md⟩ := w.makes x c xc
  have dy : D d y = true := by rw [md.table, xy]; exact t0 _
  obtain ⟨n, mn⟩ := w.makes d y dy
  have ny : D n y = true := by rw [mn.table, dy, w.self]; exact t10
  obtain ⟨e, me⟩ := w.makes n y ny
  obtain ⟨ne, ye, _⟩ := both _ _ ((me.table e).symm.trans (w.self e))
  have de : D d e = false := by
    have := mn.table e; rw [ne, ye] at this
    cases h : D d e with
    | false => rfl
    | true => rw [h, t11] at this; cases this
  obtain ⟨xe, ce, _⟩ := both _ _ ((md.table e).symm.trans de)
  have := mc.table e; rw [ce, ye, xe, t11] at this; cases this
/-- **One fact is enough.** If some two things are other to each other, otherness is the same both ways for all things there. -/
theorem all_two_way (w : World D t) {p q : U} (pq : D p q = true) (qp : D q p = true) : ∀ a b, D a b = D b a := fun a b => by
  cases h : D a b <;> cases k : D b a
  · rfl
  · exact (never_mixed w pq qp k h).elim
  · exact (never_mixed w pq qp h k).elim
  · rfl
/-- **And the rule is the sum:** what u and v make is other to w just when exactly one of the two is. -/
theorem the_sum (w : World D t) {p q : U} (pq : D p q = true) (qp : D q p = true) {u v c : U} (uv : D u v = true) (m : Makes D t u v c) (a : U) : D c a = xor (D u a) (D v a) := by
  have sy := all_two_way w pq qp
  obtain ⟨t01, t10⟩ := from_two_way w pq qp
  have cu : D c u = true := by rw [m.table, w.self, sy, uv]; exact t01
  have cv : D c v = true := by rw [m.table, w.self, uv]; exact t10
  have t11 : t true true = false := by have := m.table c; rwa [w.self, sy u, cu, sy v, cv, eq_comm] at this
  rw [m.table a]
  cases hu : D u a <;> cases hv : D v a
  · -- a is silent to both. If c were other to a, then [a, c] would be other to c, and c not to it
    show t false false = false
    cases t00 : t false false with
    | false => rfl
    | true =>
      have ca : D c a = true := by rw [m.table, hu, hv]; exact t00
      have ac := (sy a c).trans ca
      obtain ⟨e, me⟩ := w.makes a c ac
      have ue : D u e = true := by rw [sy, me.table, sy a, hu, cu]; exact t01
      have ve : D v e = true := by rw [sy, me.table, sy a, hv, cv]; exact t01
      have ec : D e c = true := by rw [me.table, ac, w.self]; exact t10
      have ce : D c e = false := by rw [m.table, ue, ve]; exact t11
      rw [sy, ce] at ec; cases ec
  · exact t01
  · exact t10
  · exact t11
/-- **Out of silence nothing.** If two makers that are silent to w always make something silent to w, every difference is two-way, with no further fact. -/
theorem out_of_silence_nothing (w : World D t) (quiet : t false false = false) : ∀ a b, D a b = D b a := fun a b => by
  cases h : D a b <;> cases k : D b a
  · rfl
  · rw [from_one_way w k h] at quiet; cases quiet
  · rw [from_one_way w h k] at quiet; cases quiet
  · rfl
/-! ## The worlds -/
def ring (a b : Fin 3) : Bool := b == a + 1
def neither (a b : Bool) : Bool := !a && !b
theorem by_table {n : Nat} {D : Fin n → Fin n → Bool} {t : Bool → Bool → Bool} (m : Fin n → Fin n → Fin n) (h1 : ∀ a, D a a = false) (h2 : ∀ u v w, D u v = true → D (m u v) w = t (D u w) (D v w))
    (h3 : ∀ u v, D u v = true → ¬ (D (m u v) u = false ∧ D (m u v) v = false) ∧ ¬ (D (m u v) u = D u u ∧ D (m u v) v = D u v) ∧ ¬ (D (m u v) u = D v u ∧ D (m u v) v = D v v)) : World D t :=
  ⟨h1, fun u v h => ⟨m u v, fun w => h2 u v w h, (h3 u v h).1, (h3 u v h).2.1, (h3 u v h).2.2⟩⟩
/-- **Stone, paper, scissors.** Three things in a ring, each other to the next and to no more. What two of them make is the third. Every demand is met, and no difference is two-way. -/
theorem stone_paper_scissors : World ring neither ∧ ring 0 1 = true ∧ ∀ a b, ring a b = true → ring b a = false := ⟨by_table (fun a b => 0 - (a + b)) (by decide) (by decide) (by decide), by decide, by decide⟩
/-- the world of x, y and both: each other to the two others -/
theorem there_is_one : World (fun a b : Fin 3 => a != b) xor ∧ ((0 : Fin 3) != 1) = true ∧ ((1 : Fin 3) != 0) = true := ⟨by_table (fun a b => 0 - (a + b)) (by decide) (by decide) (by decide), by decide, by decide⟩
/-! ## Each premise removed -/
/-- without "told from nothing": what two others make may always be nothing. Two others, and a thing silent to all. -/
theorem not_new_from_nothing : let D : Fin 3 → Fin 3 → Bool := fun a b => a != b && a != 2 && b != 2
    (∀ a, D a a = false) ∧ (∀ u v w, D u v = true → D 2 w = false) ∧ (∀ u v, D u v = true → ¬ (D 2 u = D u u ∧ D 2 v = D u v) ∧ ¬ (D 2 u = D v u ∧ D 2 v = D v v)) ∧ D 0 1 = true ∧ D 1 0 = true := by decide
/-- without "told from its makers": a made thing may be its first maker over again, and then a one-way difference stands beside a two-way one -/
theorem not_new_from_a_maker : let D : Fin 3 → Fin 3 → Bool := fun a b => (a == 0 && b == 1) || (a == 1 && b == 0) || (a == 2 && b == 0)
    (∀ a, D a a = false) ∧ (∀ u v w, D u v = true → D u w = (fun a _ => a) (D u w) (D v w)) ∧ (∀ u v, D u v = true → ¬ (D u u = false ∧ D u v = false)) ∧ D 0 1 = true ∧ D 1 0 = true ∧ D 2 0 = true ∧ D 0 2 = false := by decide
#print axioms naming
#print axioms from_two_way
#print axioms from_one_way
#print axioms never_mixed
#print axioms all_two_way
#print axioms the_sum
#print axioms out_of_silence_nothing
#print axioms stone_paper_scissors
#print axioms there_is_one
#print axioms not_new_from_nothing
#print axioms not_new_from_a_maker
end OneFact
