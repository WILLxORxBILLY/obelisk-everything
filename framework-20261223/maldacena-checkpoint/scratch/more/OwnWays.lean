/-
OwnWays.lean -- each pair with its own rule, and any number of answers. Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Dec 31, 2026 (Maldacena session). Step 204. Step 200 lets every pair have its own rule, but takes two answers as given. Step 188 lets there be any number of answers, but takes one table for all pairs. Here neither is taken.
A comparison D gives an answer from any set; o is "silent", every other answer is a way of being other. Whenever D u v is not o (one way is enough, and also when u and v are one thing), a thing c is there that they make (`Made`):
  - c has a rule t: what c is to w is t (what u is to w) (what v is to w). And a rule s for what w is to c. Both belong to this one pair.
  - the ways have no names: each rule stays the same when two ways change places.
  - c is new to both: by what c is to u and v it can be told from nothing, from u and from v.
`Three`: at least three ways are allowed. They need not be used.
Results, for any number of things and ways. No start pair is asked, and nothing of both directions.
1. `self`, `both_ways`     nothing is other to itself; what a is to b, b is to a.
2. `own_ways`              for every pair and all they make: a silent maker changes nothing; the same way twice is none; and two different ways give a way that is neither, and then there are just three.
3. `four`                  if four ways are allowed, two things that are other to a third are other to it in one and the same way.   `two_answers`   So in all that hangs together there are two answers.
Each premise removed: `two_ways_only` (only two ways allowed), `with_names`.
-/
namespace OwnWays
variable {U A : Type}
noncomputable def swap (p q s : A) : A := @ite _ (s = p) (Classical.propDecidable _) q (@ite _ (s = q) (Classical.propDecidable _) p s)
theorem swap_l (p q : A) : swap p q p = q := @if_pos _ (Classical.propDecidable _) rfl _ _ _
theorem swap_r (p q : A) : swap p q q = p := by
  rcases Classical.em (q = p) with h | h
  · rw [h]; exact swap_l p p
  · exact (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_pos _ (Classical.propDecidable _) rfl _ _ _)
theorem swap_n {p q s : A} (h : s ≠ p) (k : s ≠ q) : swap p q s = s := (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_neg _ (Classical.propDecidable _) k _ _ _)
/-- the rule names no way -/
def Nameless (o : A) (t : A → A → A) : Prop := ∀ p q, p ≠ o → q ≠ o → ∀ s r, t (swap p q s) (swap p q r) = swap p q (t s r)
structure Made (o : A) (D : U → U → A) (u v c : U) (t s : A → A → A) : Prop where
  left : ∀ w, D c w = t (D u w) (D v w)
  right : ∀ w, D w c = s (D w u) (D w v)
  nt : Nameless o t
  ns : Nameless o s
  nothing : ¬ (D c u = o ∧ D c v = o)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
def World (o : A) (D : U → U → A) : Prop := ∀ u v, D u v ≠ o → ∃ c t s, Made o D u v c t s
/-- three ways are allowed -/
structure Three (o : A) (a b c : A) : Prop where
  a0 : a ≠ o
  b0 : b ≠ o
  c0 : c ≠ o
  ab : a ≠ b
  ac : a ≠ c
  bc : b ≠ c
variable {o : A} {D : U → U → A} {t : A → A → A}
/-! ## Rules without names -/
theorem few (n : Nameless o t) (s r : A) : t s r = o ∨ t s r = s ∨ t s r = r ∨ ((t s r ≠ o ∧ t s r ≠ s ∧ t s r ≠ r) ∧ ∀ x, x = o ∨ x = s ∨ x = r ∨ x = t s r) := by
  rcases Classical.em (t s r = o) with a | a
  · exact .inl a
  rcases Classical.em (t s r = s) with b | b
  · exact .inr (.inl b)
  rcases Classical.em (t s r = r) with c | c
  · exact .inr (.inr (.inl c))
  refine .inr (.inr (.inr ⟨⟨a, b, c⟩, fun x => ?_⟩))
  apply Classical.byContradiction; intro m
  have m := not_or.1 m; have m2 := not_or.1 m.2; have m3 := not_or.1 m2.2
  have e := n (t s r) x a m.1 s r
  rw [swap_n (Ne.symm b) (Ne.symm m2.1), swap_n (Ne.symm c) (Ne.symm m3.1), swap_l] at e
  exact m3.2 e.symm
/-- with three ways allowed, one way in the question gives no other way in the answer -/
theorem plain {p q r : A} (h3 : Three o p q r) (n : Nameless o t) {s r' a : A} (hs : s = o ∨ s = a) (hr : r' = o ∨ r' = a) : t s r' = o ∨ t s r' = a := by
  rcases few n s r' with e | e | e | ⟨_, e⟩
  · exact .inl e
  · rcases hs with k | k <;> rw [e, k] <;> simp
  · rcases hr with k | k <;> rw [e, k] <;> simp
  · -- else all ways are a or the answer: only two
    exfalso
    have two : ∀ x, x ≠ o → x = a ∨ x = t s r' := fun x x0 => by
      rcases e x with k | k | k | k
      · exact (x0 k).elim
      · rcases hs with j | j
        · exact (x0 (k.trans j)).elim
        · exact .inl (k.trans j)
      · rcases hr with j | j
        · exact (x0 (k.trans j)).elim
        · exact .inl (k.trans j)
      · exact .inr k
    rcases two p h3.a0 with i | i <;> rcases two q h3.b0 with j | j <;> rcases two r h3.c0 with k | k
    · exact h3.ab (i.trans j.symm)
    · exact h3.ab (i.trans j.symm)
    · exact h3.ac (i.trans k.symm)
    · exact h3.bc (j.trans k.symm)
    · exact h3.bc (j.trans k.symm)
    · exact h3.ac (i.trans k.symm)
    · exact h3.ab (i.trans j.symm)
    · exact h3.ab (i.trans j.symm)
/-! ## F2, with no start pair -/
theorem self {p q r : A} (h3 : Three o p q r) (W : World o D) (z : U) : D z z = o := by
  apply Classical.byContradiction; intro zz
  obtain ⟨c, t, s, m⟩ := W z z zz
  have cz := m.left z
  rcases plain h3 m.nt (s := D z z) (r' := D z z) (a := D z z) (.inr rfl) (.inr rfl) with e | e
  · exact m.nothing ⟨cz.trans e, cz.trans e⟩
  · exact m.first ⟨cz.trans e, cz.trans e⟩
/-- no one-way pair: what they make would be silent to u, and to v either silent or as u is -/
theorem back {p q r : A} (h3 : Three o p q r) (W : World o D) {u v : U} (uv : D u v ≠ o) : D v u ≠ o := fun vu => by
  obtain ⟨c, t, s, m⟩ := W u v uv
  have uu := self h3 W u; have vv := self h3 W v
  have cu := m.left u; rw [uu, vu] at cu
  have cv := m.left v; rw [vv] at cv
  have t0 : t o o = o := by rcases plain h3 m.nt (s := o) (r' := o) (a := o) (.inl rfl) (.inl rfl) with e | e <;> exact e
  rcases plain h3 m.nt (s := D u v) (r' := o) (a := D u v) (.inr rfl) (.inl rfl) with e | e
  · exact m.nothing ⟨cu.trans t0, cv.trans e⟩
  · exact m.first ⟨(cu.trans t0).trans uu.symm, cv.trans e⟩
/-- what u and v make is to each of them what the other is, both ways -/
theorem ends {p q r : A} (h3 : Three o p q r) (W : World o D) {u v c : U} {t s : A → A → A} (m : Made o D u v c t s) (uv : D u v ≠ o) :
    D c u = D v u ∧ D c v = D u v ∧ D u c = D u v ∧ D v c = D v u ∧ t o (D v u) = D v u ∧ t (D u v) o = D u v ∧ s o (D u v) = D u v ∧ s (D v u) o = D v u ∧ t (D u v) (D v u) = o := by
  have uu := self h3 W u; have vv := self h3 W v; have vu := back h3 W uv
  have cu := m.left u; rw [uu] at cu
  have cv := m.left v; rw [vv] at cv
  have uc := m.right u; rw [uu] at uc
  have vc := m.right v; rw [vv] at vc
  have a : t o (D v u) = D v u := by
    rcases plain h3 m.nt (s := o) (r' := D v u) (a := D v u) (.inl rfl) (.inr rfl) with e | e
    · exfalso
      rcases plain h3 m.nt (s := D u v) (r' := o) (a := D u v) (.inr rfl) (.inl rfl) with k | k
      · exact m.nothing ⟨cu.trans e, cv.trans k⟩
      · exact m.first ⟨(cu.trans e).trans uu.symm, cv.trans k⟩
    · exact e
  have b : t (D u v) o = D u v := by
    rcases plain h3 m.nt (s := D u v) (r' := o) (a := D u v) (.inr rfl) (.inl rfl) with k | k
    · exact (m.second ⟨cu.trans a, (cv.trans k).trans vv.symm⟩).elim
    · exact k
  have cu' := cu.trans a; have cv' := cv.trans b
  have a' : s o (D u v) = D u v := by
    rcases plain h3 m.ns (s := o) (r' := D u v) (a := D u v) (.inl rfl) (.inr rfl) with e | e
    · exact (back h3 W (u := c) (v := u) (by rw [cu']; exact vu) (uc.trans e)).elim
    · exact e
  have b' : s (D v u) o = D v u := by
    rcases plain h3 m.ns (s := D v u) (r' := o) (a := D v u) (.inr rfl) (.inl rfl) with e | e
    · exact (back h3 W (u := c) (v := v) (by rw [cv']; exact uv) (vc.trans e)).elim
    · exact e
  have cc := m.left c; rw [self h3 W c, uc.trans a', vc.trans b'] at cc
  exact ⟨cu', cv', uc.trans a', vc.trans b', a, b, a', b', cc.symm⟩
/-- **What a is to b, b is to a.** -/
theorem both_ways {p q r : A} (h3 : Three o p q r) (W : World o D) (u v : U) : D u v = D v u := by
  rcases Classical.em (D u v = o) with uv | uv
  · rcases Classical.em (D v u = o) with vu | vu
    · rw [uv, vu]
    · exact (back h3 W vu uv).elim
  apply Classical.byContradiction; intro ne
  have vu := back h3 W uv
  obtain ⟨c, t, s, m⟩ := W u v uv
  obtain ⟨cu, cv, uc, vc, _, tb, _, _, tab⟩ := ends h3 W m uv
  obtain ⟨e, t', s', m'⟩ := W u c (by rw [uc]; exact uv)
  obtain ⟨_, _, ue, ce, _⟩ := ends h3 W m' (by rw [uc]; exact uv)
  -- c is to e by its own rule, and e's
  have k := m.left e
  rw [ce, cu, ue, uc] at k
  have ve := m'.right v; rw [vc] at ve
  rcases plain h3 m'.ns (s := D v u) (r' := D v u) (a := D v u) (.inr rfl) (.inr rfl) with x | x
  · rw [ve, x, tb] at k; exact ne k.symm
  · rw [ve, x, tab] at k; exact vu k
/-! ## The rules -/
/-- a rule with "a silent maker changes nothing" and "the same way twice is none" -/
structure Rule (o : A) (D : U → U → A) (u v c : U) (t : A → A → A) : Prop where
  left : ∀ w, D c w = t (D u w) (D v w)
  n : Nameless o t
  lo : ∀ x, t o x = x
  ro : ∀ x, t x o = x
  same : ∀ x, t x x = o
theorem rule {p q r : A} (h3 : Three o p q r) (W : World o D) {u v c : U} {t s : A → A → A} (m : Made o D u v c t s) (uv : D u v ≠ o) : Rule o D u v c t := by
  obtain ⟨_, _, _, _, ta, tb, _, _, tab⟩ := ends h3 W m uv
  rw [← both_ways h3 W u v] at ta tab
  have t0 : t o o = o := by rcases plain h3 m.nt (s := o) (r' := o) (a := o) (.inl rfl) (.inl rfl) with e | e <;> exact e
  have o1 : ∀ x, x ≠ o → swap (D u v) x o = o := fun x x0 => swap_n (Ne.symm uv) (Ne.symm x0)
  refine ⟨m.left, m.nt, fun x => ?_, fun x => ?_, fun x => ?_⟩ <;> rcases Classical.em (x = o) with x0 | x0
  · rw [x0, t0]
  · have k := m.nt _ _ uv x0 o (D u v); rw [o1 x x0, swap_l, ta, swap_l] at k; exact k
  · rw [x0, t0]
  · have k := m.nt _ _ uv x0 (D u v) o; rw [o1 x x0, swap_l, tb, swap_l] at k; exact k
  · rw [x0, t0]
  · have k := m.nt _ _ uv x0 (D u v) (D u v); rw [swap_l, tab, o1 x x0] at k; exact k
/-- one thing for each other pair, with its rule -/
theorem get {p q r : A} (h3 : Three o p q r) (W : World o D) {u v : U} (uv : D u v ≠ o) : ∃ c t, Rule o D u v c t := by
  obtain ⟨c, t, s, m⟩ := W u v uv; exact ⟨c, t, rule h3 W m uv⟩
/-! ## Two different ways at one thing -/
section
variable (Z : ∀ a, D a a = o) (B : ∀ a b, D a b = D b a) (G : ∀ u v, D u v ≠ o → ∃ c t, Rule o D u v c t)
include Z B G
/-- u is to v and to w in the way s, v to w in the way t -/
theorem meet_first {u v w c : U} {t : A → A → A} (R : Rule o D u v c t) {a b : A} (a0 : a ≠ o) (b0 : b ≠ o) (ab : a ≠ b) (uv : D u v = a) (uw : D u w = a) (vw : D v w = b) : t a b ≠ o ∧ t a b ≠ a ∧ t a b ≠ b := by
  obtain ⟨f, φ, F⟩ := G u w (by rw [uw]; exact a0)
  obtain ⟨g, γ, H⟩ := G v w (by rw [vw]; exact b0)
  have cw : D c w = t a b := by rw [R.left, uw, vw]
  have cu : D c u = a := by rw [R.left, Z, B v u, uv, R.lo]
  have cv : D c v = a := by rw [R.left, Z, uv, R.ro]
  have gu : D g u = o := by rw [H.left, B v u, B w u, uv, uw, H.same]
  have gv : D g v = b := by rw [H.left, Z, B w v, vw, H.lo]
  have gw : D g w = b := by rw [H.left, Z, vw, H.ro]
  have fu : D f u = a := by rw [F.left, Z, B w u, uw, F.lo]
  have fw : D f w = a := by rw [F.left, Z, uw, F.ro]
  have fv : D f v = φ a b := by rw [F.left, uv, B w v, vw]
  have e1 : γ a (t a b) = b := by
    have k := B g c; rw [H.left, B v c, cv, B w c, cw, R.left, B u g, gu, B v g, gv, R.lo] at k; exact k
  have e2 : t a (φ a b) = φ a (t a b) := by
    have k := B c f; rw [R.left, B u f, fu, B v f, fv, F.left, B u c, cu, B w c, cw] at k; exact k
  have e3 : γ (φ a b) a = b := by
    have k := B g f; rw [H.left, B v f, fv, B w f, fw, F.left, B u g, gu, B w g, gw, F.lo] at k; exact k
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_⟩
  · rw [x, H.ro] at e1; exact ab e1
  · rw [x, H.same] at e1; exact b0 e1.symm
  · rw [x] at e1 e2
    have e4 : γ b a = a := by have k := H.n _ _ a0 b0 a b; rw [swap_l, swap_r, e1, swap_r] at k; exact k
    rcases few F.n a b with y | y | y | ⟨⟨y0, ya, yb⟩, _⟩
    · rw [y, R.ro] at e2; exact a0 e2
    · rw [y, R.same] at e2; exact a0 e2.symm
    · rw [y, e4] at e3; exact ab e3
    · have k := H.n _ _ b0 y0 b a; rw [swap_l, swap_n ab (Ne.symm ya), e4, swap_n ab (Ne.symm ya)] at k
      exact ab (k.symm.trans e3)
/-- v is to u and to w in the way b, u to w in the way a -/
theorem meet_second {u v w c : U} {t : A → A → A} (R : Rule o D u v c t) {a b : A} (a0 : a ≠ o) (b0 : b ≠ o) (ab : a ≠ b) (uv : D u v = b) (uw : D u w = a) (vw : D v w = b) : t a b ≠ o ∧ t a b ≠ a ∧ t a b ≠ b := by
  obtain ⟨f, φ, F⟩ := G u w (by rw [uw]; exact a0)
  obtain ⟨g, γ, H⟩ := G v w (by rw [vw]; exact b0)
  have cw : D c w = t a b := by rw [R.left, uw, vw]
  have cu : D c u = b := by rw [R.left, Z, B v u, uv, R.lo]
  have cv : D c v = b := by rw [R.left, Z, uv, R.ro]
  have fv : D f v = o := by rw [F.left, uv, B w v, vw, F.same]
  have fu : D f u = a := by rw [F.left, Z, B w u, uw, F.lo]
  have fw : D f w = a := by rw [F.left, Z, uw, F.ro]
  have gv : D g v = b := by rw [H.left, Z, B w v, vw, H.lo]
  have gw : D g w = b := by rw [H.left, Z, vw, H.ro]
  have gu : D g u = γ b a := by rw [H.left, B v u, uv, B w u, uw]
  have e1 : φ b (t a b) = a := by
    have k := B f c; rw [F.left, B u c, cu, B w c, cw, R.left, B u f, fu, B v f, fv, R.ro] at k; exact k
  have e2 : t (γ b a) b = γ b (t a b) := by
    have k := B c g; rw [R.left, B u g, gu, B v g, gv, H.left, B v c, cv, B w c, cw] at k; exact k
  have e3 : φ (γ b a) b = a := by
    have k := B f g; rw [F.left, B u g, gu, B w g, gw, H.left, B v f, fv, B w f, fw, H.lo] at k; exact k
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_⟩
  · rw [x, F.ro] at e1; exact ab e1.symm
  · rw [x] at e1 e2
    have e4 : φ a b = b := by have k := F.n _ _ a0 b0 b a; rw [swap_l, swap_r, e1, swap_l] at k; exact k
    rcases few H.n b a with y | y | y | ⟨⟨y0, yb, ya⟩, _⟩
    · rw [y, R.lo] at e2; exact b0 e2
    · rw [y, R.same] at e2; exact b0 e2.symm
    · rw [y, e4] at e3; exact ab e3.symm
    · have k := F.n _ _ a0 y0 a b; rw [swap_l, swap_n (Ne.symm ab) (Ne.symm yb), e4, swap_n (Ne.symm ab) (Ne.symm yb)] at k
      exact ab (e3.symm.trans k)
  · rw [x, F.same] at e1; exact a0 e1.symm
/-- u to v, u to w and v to w in three different ways -/
theorem meet_third {u v w c : U} {t : A → A → A} (R : Rule o D u v c t) {a b p : A} (a0 : a ≠ o) (b0 : b ≠ o) (p0 : p ≠ o) (ab : a ≠ b) (pa : p ≠ a) (pb : p ≠ b) (uv : D u v = p) (uw : D u w = a) (vw : D v w = b) : t a b ≠ o ∧ t a b ≠ a ∧ t a b ≠ b := by
  obtain ⟨f, φ, F⟩ := G u w (by rw [uw]; exact a0)
  obtain ⟨g, γ, H⟩ := G v w (by rw [vw]; exact b0)
  have cw : D c w = t a b := by rw [R.left, uw, vw]
  have cu : D c u = p := by rw [R.left, Z, B v u, uv, R.lo]
  have cv : D c v = p := by rw [R.left, Z, uv, R.ro]
  have fu : D f u = a := by rw [F.left, Z, B w u, uw, F.lo]
  have fv : D f v = φ p b := by rw [F.left, uv, B w v, vw]
  have gv : D g v = b := by rw [H.left, Z, B w v, vw, H.lo]
  have gu : D g u = γ p a := by rw [H.left, B v u, uv, B w u, uw]
  have e2 : t a (φ p b) = φ p (t a b) := by
    have k := B c f; rw [R.left, B u f, fu, B v f, fv, F.left, B u c, cu, B w c, cw] at k; exact k
  have e3 : t (γ p a) b = γ p (t a b) := by
    have k := B c g; rw [R.left, B u g, gu, B v g, gv, H.left, B v c, cv, B w c, cw] at k; exact k
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_⟩
  · rw [x, F.ro] at e2
    rcases few F.n p b with y | y | y | ⟨⟨y0, yp, yb⟩, y⟩
    · rw [y, R.ro] at e2; exact pa e2.symm
    · rw [y] at e2
      have k := R.n _ _ b0 p0 a b; rw [swap_n ab (Ne.symm pa), swap_l, x, swap_n (Ne.symm b0) (Ne.symm p0), e2] at k; exact p0 k
    · rw [y, x] at e2; exact p0 e2.symm
    · rcases y a with k | k | k | k
      · exact a0 k
      · exact pa k.symm
      · exact ab k
      · rw [← k, R.same] at e2; exact p0 e2.symm
  · -- c is to w as u is: then [u, w] sees two ways at c
    have k := meet_second Z B G (u := u) (v := w) (w := c) F p0 a0 pa uw (by rw [B u c, cu]) (by rw [B w c, cw, x])
    rw [x] at e2
    rcases few F.n p a with y | y | y | ⟨_, y⟩
    · exact k.1 y
    · exact k.2.1 y
    · exact k.2.2 y
    · have h : φ p a = b := by
        rcases y b with i | i | i | i
        · exact (b0 i).elim
        · exact (pb i.symm).elim
        · exact (ab i.symm).elim
        · exact i.symm
      have j := F.n _ _ a0 b0 p a; rw [swap_n pa pb, swap_l, h, swap_r] at j
      rw [j, R.same, h] at e2; exact b0 e2.symm
  · have k := meet_second Z B G (u := v) (v := w) (w := c) H p0 b0 pb vw (by rw [B v c, cv]) (by rw [B w c, cw, x])
    rw [x] at e3
    rcases few H.n p b with y | y | y | ⟨_, y⟩
    · exact k.1 y
    · exact k.2.1 y
    · exact k.2.2 y
    · have h : γ p b = a := by
        rcases y a with i | i | i | i
        · exact (a0 i).elim
        · exact (pa i.symm).elim
        · exact (ab i).elim
        · exact i.symm
      have j := H.n _ _ b0 a0 p b; rw [swap_n pb pa, swap_l, h, swap_r] at j
      rw [j, R.same, h] at e3; exact a0 e3.symm
theorem meet {u v w c : U} {t : A → A → A} (R : Rule o D u v c t) (uv : D u v ≠ o) (uw : D u w ≠ o) (vw : D v w ≠ o) (ne : D u w ≠ D v w) : D c w ≠ o ∧ D c w ≠ D u w ∧ D c w ≠ D v w ∧ ∀ x, x = o ∨ x = D u w ∨ x = D v w ∨ x = D c w := by
  have k : t (D u w) (D v w) ≠ o ∧ t (D u w) (D v w) ≠ D u w ∧ t (D u w) (D v w) ≠ D v w := by
    rcases Classical.em (D u v = D u w) with e | e
    · exact meet_first Z B G R uw vw ne e rfl rfl
    rcases Classical.em (D u v = D v w) with e' | e'
    · exact meet_second Z B G R uw vw ne e' rfl rfl
    · exact meet_third Z B G R uw vw uv ne e e' rfl rfl rfl
  rw [R.left w]
  rcases few R.n (D u w) (D v w) with y | y | y | ⟨_, y⟩
  · exact (k.1 y).elim
  · exact (k.2.1 y).elim
  · exact (k.2.2 y).elim
  · exact ⟨k.1, k.2.1, k.2.2, y⟩
end
/-- **Each pair with its own rule, and any number of ways.** At least three are allowed, and have no names. Then nothing is other to itself; what a is to b, b is to a; and for every pair, and all that they make: a silent maker changes nothing; the same way twice is none; two different ways give a further one, and then there are just three. -/
theorem own_ways {p q r : A} (h3 : Three o p q r) (W : World o D) : (∀ a, D a a = o) ∧ (∀ a b, D a b = D b a) ∧ ∀ u v c t s, D u v ≠ o → Made o D u v c t s → ∀ w,
    (D v w = o → D c w = D u w) ∧ (D u w = o → D c w = D v w) ∧ (D u w = D v w → D c w = o) ∧
    (D u w ≠ o → D v w ≠ o → D u w ≠ D v w → D c w ≠ o ∧ D c w ≠ D u w ∧ D c w ≠ D v w ∧ ∀ x, x = o ∨ x = D u w ∨ x = D v w ∨ x = D c w) :=
  ⟨self h3 W, both_ways h3 W, fun _ _ _ _ _ uv m w => have R := rule h3 W m uv
    ⟨fun e => by rw [R.left, e, R.ro], fun e => by rw [R.left, e, R.lo], fun e => by rw [R.left, e, R.same], fun a b ne => meet (self h3 W) (both_ways h3 W) (fun _ _ h => get h3 W h) R uv a b ne⟩⟩
/-- **Four ways allowed: then only one is ever used at a thing.** -/
theorem four {p q r d : A} (h3 : Three o p q r) (d0 : d ≠ o) (dp : d ≠ p) (dq : d ≠ q) (dr : d ≠ r) (W : World o D) {u v w : U} (uw : D u w ≠ o) (vw : D v w ≠ o) : D u w = D v w := by
  have Z := self h3 W; have B := both_ways h3 W; have G : ∀ u v, D u v ≠ o → ∃ c t, Rule o D u v c t := fun _ _ h => get h3 W h
  -- three values can not hold four ways
  have full : ∀ a b c : A, (∀ x, x = o ∨ x = a ∨ x = b ∨ x = c) → False := fun a b c h => by
    have g : ∀ x, x ≠ o → x = a ∨ x = b ∨ x = c := fun x x0 => (h x).resolve_left x0
    rcases g p h3.a0 with i | i | i <;> rcases g q h3.b0 with j | j | j <;> rcases g r h3.c0 with k | k | k <;> rcases g d d0 with l | l | l <;>
      first
        | exact h3.ab (i.trans j.symm)
        | exact h3.ac (i.trans k.symm)
        | exact h3.bc (j.trans k.symm)
        | exact dp (l.trans i.symm)
        | exact dq (l.trans j.symm)
        | exact dr (l.trans k.symm)
  apply Classical.byContradiction; intro ne
  rcases Classical.em (D u v = o) with uv | uv
  · obtain ⟨f, φ, F⟩ := G u w uw
    obtain ⟨g, γ, H⟩ := G v w vw
    have gu : D u g = D u w := by rw [B u g, H.left, B v u, uv, H.lo, B w u]
    have gw : D w g = D v w := by rw [B w g, H.left, Z w, H.ro]
    have k := meet Z B G F (w := g) uw (by rw [gu]; exact uw) (by rw [gw]; exact vw) (by rw [gu, gw]; exact ne)
    exact full _ _ _ k.2.2.2
  · obtain ⟨c, t, R⟩ := G u v uv
    exact full _ _ _ (meet Z B G R uv uw vw ne).2.2.2
/-- b can be reached from a by things that are other -/
inductive Linked (o : A) (D : U → U → A) (a : U) : U → Prop
  | here : Linked o D a a
  | next {b c : U} : Linked o D a b → D b c ≠ o → Linked o D a c
/-- **Two answers.** Four ways allowed. In all that hangs together with x and y there are two answers: silent, and the way x is other to y. -/
theorem two_answers {p q r d : A} (h3 : Three o p q r) (d0 : d ≠ o) (dp : d ≠ p) (dq : d ≠ q) (dr : d ≠ r) (W : World o D) {x y : U} (xy : D x y ≠ o) {a : U} (h : Linked o D x a) : ∀ b, D a b = o ∨ D a b = D x y := by
  have B := both_ways h3 W
  induction h with
  | here => intro b; rcases Classical.em (D x b = o) with e | e
            · exact .inl e
            · exact .inr (by have := four h3 d0 dp dq dr W (u := b) (v := y) (w := x) (by rw [B b x]; exact e) (by rw [B y x]; exact xy); rw [B b x, B y x] at this; exact this)
  | @next e c _ ec ih => intro b; rcases Classical.em (D c b = o) with k | k
                         · exact .inl k
                         · have := four h3 d0 dp dq dr W (u := b) (v := e) (w := c) (by rw [B b c]; exact k) ec
                           rw [B b c] at this; exact .inr (this.trans ((ih c).resolve_left ec))
/-! ## Each premise removed -/
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
/-- three things in a row; 0 is silent, 1 and 2 are the ways -/
def rowD (a b : Fin 3) : Fin 3 := match a, b with | 0, 1 => 1 | 1, 0 => 1 | 1, 2 => 2 | 2, 1 => 2 | _, _ => 0
/-- the two ways change places -/
def other (x : Fin 3) : Fin 3 := match x with | 0 => 0 | 1 => 2 | 2 => 1
/-- a rule for two ways without names: what it gives for (silent, s), for (s, silent), for (s, s), for (s, the other): 0 silent, 1 s, 2 the other -/
def pick (k s : Fin 3) : Fin 3 := match k with | 0 => 0 | 1 => s | 2 => other s
def ruleOf (k l m j s r : Fin 3) : Fin 3 := if s == 0 && r == 0 then 0 else if s == 0 then pick k r else if r == 0 then pick l s else if s == r then pick m s else pick j s
/-- **Only two ways allowed.** Then both are met in a world of three things. Each pair has its own rule on each side, and each rule stays the same when the two ways change places. (There "the other way" can be said without a name.) -/
theorem two_ways_only : (∀ k l m j s r, ruleOf k l m j (other s) (other r) = other (ruleOf k l m j s r)) ∧ (rowD 0 1 = 1 ∧ rowD 1 0 = 1 ∧ rowD 1 2 = 2) ∧ ∀ u v, rowD u v ≠ 0 → ∃ c, (∃ k l m j, ∀ w, rowD c w = ruleOf k l m j (rowD u w) (rowD v w)) ∧ (∃ k l m j, ∀ w, rowD w c = ruleOf k l m j (rowD w u) (rowD w v)) ∧
    ¬ (rowD c u = 0 ∧ rowD c v = 0) ∧ ¬ (rowD c u = rowD u u ∧ rowD c v = rowD u v) ∧ ¬ (rowD c u = rowD v u ∧ rowD c v = rowD v v) := by decide +kernel
/-- three things, three ways, with names -/
def namedD (a b : Fin 3) : Fin 4 := match a, b with | 0, 1 => 1 | 1, 0 => 1 | 0, 2 => 2 | 2, 0 => 3 | _, _ => 0
/-- **If the ways may have names.** Each pair has its own rule on each side: what u and v answer alike, c answers alike, and the same for answers to them. What is made is new to both. Yet three ways are met among three things, and 0 is to 2 what 2 is not to 0. -/
theorem with_names : (∀ u v, namedD u v ≠ 0 → ∃ c, (∀ w w', namedD u w = namedD u w' → namedD v w = namedD v w' → namedD c w = namedD c w') ∧ (∀ w w', namedD w u = namedD w' u → namedD w v = namedD w' v → namedD w c = namedD w' c) ∧
    ¬ (namedD c u = 0 ∧ namedD c v = 0) ∧ ¬ (namedD c u = namedD u u ∧ namedD c v = namedD u v) ∧ ¬ (namedD c u = namedD v u ∧ namedD c v = namedD v v)) ∧ namedD 0 2 = 2 ∧ namedD 2 0 = 3 := by decide
#print axioms both_ways
#print axioms own_ways
#print axioms four
#print axioms two_answers
#print axioms two_ways_only
#print axioms with_names
end OwnWays
