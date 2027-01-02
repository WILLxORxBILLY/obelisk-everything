/-
Audit34.lean -- audit of ONEFACT.md and OneFact.lean (round 34). Lean 4.15.0, core only. No `sorry`. Imports OneFact.
`OneFact.Makes` tells c from nothing, from u and from v by what c is to u and v. `NewEither`: also by what u and v are to c. That asks less.
1. `told_either_way_mixes`  then one-way and two-way differences do stand in one world, even with the sum as the rule.
2. `both_sides`             but if the table holds on both sides (what w is to c is fixed by the same table), they do not, and all is two-way. So the result comes back.
3. `two_way_only_mixes`     if only two that are other to each other make something, they mix too, with "told" as in OneFact. `two_way_only_both_sides`: and also if the table holds on both sides.
   `unless_both_out`       the rule "unless both are" is out without "the same both ways", against a line of step 184.
4. `seven`                  one-way worlds are not only the ring and its copies: one of seven things, each other to three. The rule is "both or neither". Its table does not hold on the other side; the ring's does (`ring_both_sides`).
5. Step 188's demands without "what a is to b, b is to a": nothing other to itself, one table for both sides, no maker preferred, and one made thing that is not nothing.
   `two_way_world`          if two are other to each other, all is two-way and the rule is the sum.
   `one_way_world`          if one difference is one-way, the world is stone, paper, scissors with copies. So there are just these two kinds of world.
   `one_side_is_not_enough` with the table on one side only, those demands do not do it.
-/
import OneFact
namespace Audit34
open OneFact
variable {U : Type}
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
/-- c can be told from nothing, from u and from v, by what c is to them or by what they are to c -/
structure NewEither (D : U → U → Bool) (u v c : U) : Prop where
  nothing : ¬ (D c u = false ∧ D c v = false ∧ D u c = false ∧ D v c = false)
  first : ¬ (D c u = D u u ∧ D c v = D u v ∧ D u c = D u u ∧ D v c = D v u)
  second : ¬ (D c u = D v u ∧ D c v = D v v ∧ D u c = D u v ∧ D v c = D v v)
instance {n : Nat} (D : Fin n → Fin n → Bool) (u v c : Fin n) : Decidable (NewEither D u v c) :=
  if h : ¬ (D c u = false ∧ D c v = false ∧ D u c = false ∧ D v c = false) ∧ ¬ (D c u = D u u ∧ D c v = D u v ∧ D u c = D u u ∧ D v c = D v u) ∧ ¬ (D c u = D v u ∧ D c v = D v v ∧ D u c = D u v ∧ D v c = D v v)
  then .isTrue ⟨h.1, h.2.1, h.2.2⟩ else .isFalse fun k => h ⟨k.nothing, k.first, k.second⟩
/-! ## 1. The weaker "told" -/
/-- 0 and 2 are other to each other; 1 is other to both, and neither is other to 1 -/
def mix (a b : Fin 3) : Bool := (a == 0 && b == 2) || (a == 2 && b == 0) || (a == 1 && b != 1)
/-- **They mix.** 0 and 2 make 1, 1 and 0 make 2, 1 and 2 make 0. The rule is the sum. Each is told from nothing and from its makers, if one may also look at what they are to it. -/
theorem told_either_way_mixes : (∀ a, mix a a = false) ∧ (∀ u v, mix u v = true → ∃ c, (∀ w, mix c w = xor (mix u w) (mix v w)) ∧ NewEither mix u v c) ∧ mix 0 2 = true ∧ mix 2 0 = true ∧ mix 1 0 = true ∧ mix 0 1 = false := by decide
/-! ## 2. The table on both sides -/
structure Both (D : U → U → Bool) (t : Bool → Bool → Bool) : Prop where
  self : ∀ a, D a a = false
  makes : ∀ u v, D u v = true → ∃ c, (∀ w, D c w = t (D u w) (D v w)) ∧ (∀ w, D w c = t (D w u) (D w v)) ∧ NewEither D u v c
variable {D : U → U → Bool} {t : Bool → Bool → Bool}
/-- the end of `OneFact.never_mixed`: three places of the table are enough -/
theorem clash (self : ∀ a, D a a = false) (mk : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = t (D u w) (D v w)) (t00 : t false false = true) (t01 : t false true = true) (t10 : t true false = true)
    {y x : U} (yx : D y x = true) (xy : D x y = false) : False := by
  obtain ⟨c, mc⟩ := mk y x yx
  have cc := (mc c).symm.trans (self c)
  have both : ∀ a b, t a b = false → a = true ∧ b = true ∧ t true true = false := fun a b h => by
    cases a <;> cases b
    · rw [t00] at h; cases h
    · rw [t01] at h; cases h
    · rw [t10] at h; cases h
    · exact ⟨rfl, rfl, h⟩
  obtain ⟨_, xc, t11⟩ := both _ _ cc
  have t0 : ∀ b, t false b = true := fun b => by cases b <;> assumption
  obtain ⟨d, md⟩ := mk x c xc
  have dy : D d y = true := by rw [md, xy]; exact t0 _
  obtain ⟨n, mn⟩ := mk d y dy
  have ny : D n y = true := by rw [mn, dy, self]; exact t10
  obtain ⟨e, me⟩ := mk n y ny
  obtain ⟨ne, ye, _⟩ := both _ _ ((me e).symm.trans (self e))
  have de : D d e = false := by
    have := mn e; rw [ne, ye] at this
    cases h : D d e with
    | false => rfl
    | true => rw [h, t11] at this; cases this
  obtain ⟨xe, ce, _⟩ := both _ _ ((md e).symm.trans de)
  have := mc e; rw [ce, ye, xe, t11] at this; cases this
/-- **With the table on both sides the result is back,** also for the weaker "told". -/
theorem both_sides (w : Both D t) {p q : U} (pq : D p q = true) (qp : D q p = true) : (∀ a b, D a b = D b a) ∧ World D t := by
  have mk : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = t (D u w) (D v w) := fun u v h => by obtain ⟨c, m, _⟩ := w.makes u v h; exact ⟨c, m⟩
  have ⟨t01, t10⟩ : t false true = true ∧ t true false = true := by
    obtain ⟨c, r, l, n⟩ := w.makes p q pq
    have r1 := r p; have r2 := r q; have l1 := l p; have l2 := l q
    rw [w.self, qp] at r1; rw [w.self, pq] at r2; rw [w.self, pq] at l1; rw [w.self, qp] at l2
    have n0 := n.nothing; have n1 := n.first; have n2 := n.second
    rw [r1, r2, l1, l2] at n0 n1 n2; rw [w.self, pq, qp] at n1; rw [w.self, pq, qp] at n2
    revert n0 n1 n2; cases t false true <;> cases t true false <;> decide
  have none : ∀ {y x : U}, D y x = true → D x y = false → False := fun {y x} yx xy => by
    refine clash w.self mk ?_ t01 t10 yx xy
    obtain ⟨c, r, l, _⟩ := w.makes y x yx
    have cc := r c; have yc := l y; have xc := l x
    rw [w.self, yx, t01] at yc; rw [w.self, xy] at xc
    rw [w.self, yc, xc] at cc
    cases h : t false false with
    | true => rfl
    | false => rw [h, t10] at cc; cases cc
  have sy : ∀ a b, D a b = D b a := fun a b => by
    cases h : D a b <;> cases k : D b a
    · rfl
    · exact (none k h).elim
    · exact (none h k).elim
    · rfl
  refine ⟨sy, w.self, fun u v h => ?_⟩
  obtain ⟨c, r, _, n⟩ := w.makes u v h
  exact ⟨c, r, fun k => n.nothing ⟨k.1, k.2, (sy u c).trans k.1, (sy v c).trans k.2⟩, fun k => n.first ⟨k.1, k.2, (sy u c).trans k.1, (sy v c).trans (k.2.trans (sy u v))⟩, fun k => n.second ⟨k.1, k.2, (sy u c).trans (k.1.trans (sy v u)), (sy v c).trans k.2⟩⟩
/-! ## 3. If only two that are other to each other make something -/
theorem two_way_only_mixes : (∀ a, mix a a = false) ∧ (∀ u v, mix u v = true → mix v u = true → ∃ c, (∀ w, mix c w = xor (mix u w) (mix v w)) ∧ ¬ (mix c u = false ∧ mix c v = false) ∧ ¬ (mix c u = mix u u ∧ mix c v = mix u v) ∧ ¬ (mix c u = mix v u ∧ mix c v = mix v v)) ∧
    mix 0 2 = true ∧ mix 2 0 = true ∧ mix 1 0 = true ∧ mix 0 1 = false := by decide
/-- 0, 1, 2 each other to the two others; 0 and 1 are other to 3, and 3 to nothing -/
def mix4 (a b : Fin 4) : Bool := (a != b && a != 3 && b != 3) || (b == 3 && (a == 0 || a == 1))
theorem two_way_only_both_sides : (∀ a, mix4 a a = false) ∧ (∀ u v, mix4 u v = true → mix4 v u = true → ∃ c, (∀ w, mix4 c w = xor (mix4 u w) (mix4 v w)) ∧ (∀ w, mix4 w c = xor (mix4 w u) (mix4 w v)) ∧
      ¬ (mix4 c u = false ∧ mix4 c v = false) ∧ ¬ (mix4 c u = mix4 u u ∧ mix4 c v = mix4 u v) ∧ ¬ (mix4 c u = mix4 v u ∧ mix4 c v = mix4 v v)) ∧ mix4 0 1 = true ∧ mix4 1 0 = true ∧ mix4 0 3 = true ∧ mix4 3 0 = false := by decide
/-- **"Unless both are" is out,** with no word on "the same both ways": if two others u and v are there, and a thing that is silent to both. (Step 184 says that this rule is left beside the sum when "the same both ways" is not asked.) -/
theorem unless_both_out (self : ∀ a, D a a = false) (mk : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = !(D u w && D v w)) {u v a : U} (uv : D u v = true) (vu : D v u = true) (ua : D u a = false) (va : D v a = false) : False := by
  have w : World D fun p q => !(p && q) := ⟨self, fun u v h => by
    obtain ⟨c, m⟩ := mk u v h
    have cu : D c u = true := by rw [m, self]; rfl
    have cv : D c v = true := by rw [m, self]; cases D u v <;> rfl
    exact ⟨c, m, fun k => by rw [cu] at k; exact absurd k.1 (by decide), fun k => by rw [cu, self] at k; exact absurd k.1 (by decide), fun k => by rw [cv, self] at k; exact absurd k.2 (by decide)⟩⟩
  obtain ⟨c, m⟩ := w.makes u v uv
  have h := the_sum w uv vu uv m a
  rw [m.table a, ua, va] at h; cases h
/-! ## 4. One-way worlds -/
/-- seven things in a ring, each other to those 3, 5 and 6 further on -/
def sev (a b : Fin 7) : Bool := b == a + 3 || b == a + 5 || b == a + 6
def alike (a b : Bool) : Bool := a == b
/-- **Seven.** Every demand of `OneFact.World` is met, and every difference is one-way. Each two different things are related. -/
theorem seven : World sev alike ∧ sev 0 3 = true ∧ (∀ a b, sev a b = true → sev b a = false) ∧ ∀ a b, a ≠ b → sev a b = true ∨ sev b a = true := by
  have h : ∀ u v, sev u v = true → ∃ c, (∀ w, sev c w = alike (sev u w) (sev v w)) ∧ ¬ (sev c u = false ∧ sev c v = false) ∧ ¬ (sev c u = sev u u ∧ sev c v = sev u v) ∧ ¬ (sev c u = sev v u ∧ sev c v = sev v v) := by decide
  exact ⟨⟨by decide, fun u v k => by obtain ⟨c, a, b, d, e⟩ := h u v k; exact ⟨c, a, b, d, e⟩⟩, by decide, by decide, by decide⟩
theorem seven_not_both_sides : ∃ u v, sev u v = true ∧ ∀ c, (∀ w, sev c w = alike (sev u w) (sev v w)) → ∃ w, sev w c ≠ alike (sev w u) (sev w v) := by decide
theorem ring_both_sides : ∀ u v, ring u v = true → ∃ c, (∀ w, ring c w = neither (ring u w) (ring v w)) ∧ ∀ w, ring w c = neither (ring w u) (ring w v) := by decide
/-! ## 5. The demands of step 188, without "what a is to b, b is to a" -/
/-- nothing is other to itself; one table serves both sides; no maker is preferred; whatever is other to something makes something with it -/
structure Sides (D : U → U → Bool) (t : Bool → Bool → Bool) : Prop where
  self : ∀ a, D a a = false
  fair : ∀ a b, t a b = t b a
  makes : ∀ u v, D u v = true → ∃ c, (∀ w, D c w = t (D u w) (D v w)) ∧ ∀ w, D w c = t (D w u) (D w v)
/-- one made thing is not nothing, as its two makers see it -/
def NotNothing (D : U → U → Bool) (t : Bool → Bool → Bool) (u v : U) : Prop := ∀ c, (∀ w, D c w = t (D u w) (D v w)) → ¬ (D c u = false ∧ D c v = false)
/-- **Two that are other to each other: then all is two-way, and the rule is the sum.** "Not nothing" is asked of what these two make, and of nothing else. -/
theorem two_way_world (w : Sides D t) {p q : U} (pq : D p q = true) (qp : D q p = true) (nn : NotNothing D t p q) : (∀ a b, D a b = D b a) ∧ ∀ u v c, D u v = true → (∀ a, D c a = t (D u a) (D v a)) → ∀ a, D c a = xor (D u a) (D v a) := by
  have mk : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = t (D u w) (D v w) := fun u v h => by obtain ⟨c, m, _⟩ := w.makes u v h; exact ⟨c, m⟩
  have t01 : t false true = true := by
    obtain ⟨c, r, _⟩ := w.makes p q pq
    have n := nn c r
    rw [r p, r q, w.self, w.self, pq, qp, w.fair true false] at n
    cases h : t false true with
    | true => rfl
    | false => exact absurd ⟨h, h⟩ n
  have t10 : t true false = true := (w.fair _ _).trans t01
  have none : ∀ {y x : U}, D y x = true → D x y = false → False := fun {y x} yx xy => by
    refine clash w.self mk ?_ t01 t10 yx xy
    obtain ⟨c, r, l⟩ := w.makes y x yx
    have cc := r c; have yc := l y; have xc := l x
    rw [w.self, yx, t01] at yc; rw [w.self, xy] at xc
    rw [w.self, yc, xc] at cc
    cases h : t false false with
    | true => rfl
    | false => rw [h, t10] at cc; cases cc
  have sy : ∀ a b, D a b = D b a := fun a b => by
    cases h : D a b <;> cases k : D b a
    · rfl
    · exact (none k h).elim
    · exact (none h k).elim
    · rfl
  have made : ∀ u v c, D u v = true → (∀ a, D c a = t (D u a) (D v a)) → Makes D t u v c := fun u v c h r => by
    have cu : D c u = true := by rw [r, w.self, sy v u, h]; exact t01
    have cv : D c v = true := by rw [r, w.self, h]; exact t10
    exact ⟨r, fun k => absurd (cu.symm.trans k.1) (by decide), fun k => absurd (cu.symm.trans (k.1.trans (w.self u))) (by decide), fun k => absurd (cv.symm.trans (k.2.trans (w.self v))) (by decide)⟩
  have W : World D t := ⟨w.self, fun u v h => by obtain ⟨c, r⟩ := mk u v h; exact ⟨c, made u v c h r⟩⟩
  exact ⟨sy, fun u v c h r a => the_sum W pq qp h (made u v c h r) a⟩
/-- **One that is other to something and not the other way: then the world is stone, paper, scissors with copies,** and nothing else. Each thing is one of three kinds, and a is other to b just when b's kind is the next after a's. -/
theorem one_way_world (w : Sides D t) {y x : U} (yx : D y x = true) (xy : D x y = false) (nn : NotNothing D t y x) : ∃ k : U → Fin 3, ∀ a b, D a b = ring (k a) (k b) := by
  have mk : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = t (D u w) (D v w) := fun u v h => by obtain ⟨c, m, _⟩ := w.makes u v h; exact ⟨c, m⟩
  obtain ⟨z, r, l⟩ := w.makes y x yx
  have zy := r y; have zx := r x; have yz := l y; have xz := l x; have zz := r z
  rw [w.self, xy] at zy; rw [w.self, yx] at zx; rw [w.self, yx] at yz; rw [w.self, xy] at xz; rw [w.self, yz, xz] at zz
  have n := nn z r; rw [zy, zx, w.fair true false] at n
  -- the table
  have t00 : t false false = true := by
    cases h : t false false with
    | true => rfl
    | false => cases k : t false true with
      | false => exact absurd ⟨h, k⟩ n
      | true => rw [h, k, w.fair, k] at zz; cases zz
  have t01 : t false true = false := by
    cases k : t false true with
    | false => rfl
    | true => exact (clash w.self mk t00 k ((w.fair _ _).trans k) yx xy).elim
  have t10 : t true false = false := (w.fair _ _).trans t01
  -- so nothing is two-way
  have way : ∀ a b, D a b = true → D b a = false := fun a b h => by
    cases k : D b a with
    | false => rfl
    | true =>
      obtain ⟨c, r, l⟩ := w.makes a b h
      have ac := l a; have bc := l b; have cc := r c
      rw [w.self, h, t01] at ac; rw [w.self, k, t10] at bc; rw [w.self, ac, bc, t00] at cc; cases cc
  -- no three in a row with a short way
  have short : ∀ u v s, D u v = true → D v s = true → D u s = true → False := fun u v s uv vs us => by
    have vu := way _ _ uv; have sv := way _ _ vs; have su := way _ _ us
    obtain ⟨c, rc, lc⟩ := w.makes u v uv; obtain ⟨g, rg, lg⟩ := w.makes u s us
    have ug := lg u; rw [w.self, us, t01] at ug
    have vg := lg v; rw [vu, vs, t01] at vg
    have uc := lc u; rw [w.self, uv, t01] at uc
    have vc := lc v; rw [vu, w.self, t00] at vc
    have sc := lc s; rw [su, sv, t00] at sc
    have sg := lg s; rw [su, w.self, t00] at sg
    have t11 : t true true = false := by have := rc s; rw [us, vs, way _ _ sc] at this; exact this.symm
    have cg := rc g; rw [ug, vg, t00] at cg
    obtain ⟨h, rh, lh⟩ := w.makes c g cg
    have uh := lh u; rw [uc, ug, t00] at uh
    have vh := lh v; rw [vc, vg, t10] at vh
    have sh := lh s; rw [sc, sg, t11] at sh
    have ch := rc h; rw [uh, vh, t10] at ch
    have gh := rg h; rw [uh, sh, t10] at gh
    have hh := rh h; rw [w.self, ch, gh, t00] at hh; cases hh
  rw [t00] at zy xz; rw [t10] at zx; rw [t01] at yz
  -- y to x to z to y. Each thing is hit by one of the three, and hits the one after the next
  have hit : ∀ a, (D y a = true ∧ D x a = false ∧ D z a = false) ∨ (D y a = false ∧ D x a = true ∧ D z a = false) ∨ (D y a = false ∧ D x a = false ∧ D z a = true) := fun a => by
    have := r a
    cases h1 : D y a <;> cases h2 : D x a <;> rw [h1, h2] at this
    · exact .inr (.inr ⟨rfl, rfl, this.trans t00⟩)
    · exact .inr (.inl ⟨rfl, rfl, this.trans t01⟩)
    · exact .inl ⟨rfl, rfl, this.trans t10⟩
    · exact (short y x a yx h2 h1).elim
  have hits : ∀ a, D a z = t (D a y) (D a x) := l
  -- the three kinds: like y is what z is other to, like x what y is, like z what x is
  have after : ∀ {u v s : U}, D u v = true → D v s = true → D s u = true → (∀ a, D a s = t (D a u) (D a v)) → ∀ {a b}, D u a = true → D v b = true → D a b = true := by
    intro u v s uv vs su ls a b ua vb
    -- a hits s, b hits u
    have au := way _ _ ua; have bv := way _ _ vb
    have bu : D b u = true := by
      have := ls b; rw [bv] at this
      cases h : D b u with
      | true => rfl
      | false => rw [h, t00] at this; exact (short v b s vb this vs).elim
    obtain ⟨e, re, le⟩ := w.makes u a ua
    have eb := re b; rw [way _ _ bu] at eb
    cases h : D a b with
    | true => rfl
    | false =>
      rw [h, t00] at eb
      have eu := re u; rw [w.self, au, t00] at eu
      exact (short e b u eb bu eu).elim
  have lx : ∀ a, D a x = t (D a z) (D a y) := fun a => by
    have h := hits a
    cases h1 : D a y <;> cases h2 : D a x <;> rw [h1, h2] at h
    · rw [h, t00, t10]
    · rw [h, t01, t00]
    · rw [h, t10, t01]
    · exact (short a y x h1 yx h2).elim
  have ly : ∀ a, D a y = t (D a x) (D a z) := fun a => by
    have h := hits a
    cases h1 : D a y <;> cases h2 : D a x <;> rw [h1, h2] at h
    · rw [h, t00, t01]
    · rw [h, t01, t10]
    · rw [h, t10, t00]
    · exact (short a y x h1 yx h2).elim
  have xy1 : ∀ {a b}, D z a = true → D y b = true → D a b = true := after zy yx xz lx
  have xy2 : ∀ {a b}, D y a = true → D x b = true → D a b = true := after yx xz zy hits
  have xy3 : ∀ {a b}, D x a = true → D z b = true → D a b = true := after xz zy yx ly
  have alikes : ∀ {s a b}, D s a = true → D s b = true → D a b = false := fun {s a b} h k => by
    cases e : D a b with
    | false => rfl
    | true => exact (short s a b h e k).elim
  refine ⟨fun a => if D z a = true then 0 else if D y a = true then 1 else 2, fun a b => ?_⟩
  rcases hit a with ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ | ⟨a1, a2, a3⟩ <;> rcases hit b with ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ | ⟨b1, b2, b3⟩ <;>
    simp only [a1, a3, b1, b3, if_true, if_false, Bool.false_eq_true]
  · exact (alikes a1 b1).trans (by decide)
  · exact (xy2 a1 b2).trans (by decide)
  · exact (way _ _ (xy1 b3 a1)).trans (by decide)
  · exact (way _ _ (xy2 b1 a2)).trans (by decide)
  · exact (alikes a2 b2).trans (by decide)
  · exact (xy3 a2 b3).trans (by decide)
  · exact (xy1 a3 b1).trans (by decide)
  · exact (way _ _ (xy3 b2 a3)).trans (by decide)
  · exact (alikes a3 b3).trans (by decide)
/-- with the table on one side only the demands of step 188 are not enough: `mix` meets them all. No maker is preferred by the sum, and what is made is not nothing to its makers. -/
theorem one_side_is_not_enough : (∀ a, mix a a = false) ∧ (∀ u v, mix u v = true → ∃ c, (∀ w, mix c w = xor (mix u w) (mix v w)) ∧ ¬ (mix c u = false ∧ mix c v = false)) ∧ mix 0 2 = true ∧ mix 2 0 = true ∧ mix 1 0 = true ∧ mix 0 1 = false := by decide
end Audit34
#print axioms Audit34.told_either_way_mixes
#print axioms Audit34.clash
#print axioms Audit34.both_sides
#print axioms Audit34.two_way_only_mixes
#print axioms Audit34.two_way_only_both_sides
#print axioms Audit34.unless_both_out
#print axioms Audit34.seven
#print axioms Audit34.seven_not_both_sides
#print axioms Audit34.ring_both_sides
#print axioms Audit34.two_way_world
#print axioms Audit34.one_way_world
#print axioms Audit34.one_side_is_not_enough
