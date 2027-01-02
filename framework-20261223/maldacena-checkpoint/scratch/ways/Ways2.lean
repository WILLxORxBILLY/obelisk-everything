/-
Ways.lean -- how many ways are there of being other? Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Dec 31, 2026 (Maldacena session). Step 188. Step 184 left put in: that a comparison has two answers. Here it may have any number, also without end. `o` is the answer "not other"; every other answer is a WAY of being other.
The demands on a comparison D of things, where [u, v] is made of u and v that are other in some way:
- `sym`, `self`: F2.      - `table`: what [u, v] is to w is fixed by what u is to w and what v is to w, by one table G.
- `fair`: no maker is preferred.      - `nameless`: the ways have no names: G stays the same when two ways change places.      - `New`: [x, y] is not nothing, as x and y see it.
Results.
1. `carry`, `cancel`, `none_from_none`: [u, v] is to w as the one maker that is other to w; if both are other to it in the same way, it is not; nothing comes of nothing.
2. `two_answers`: so among all things made of x and y there are two answers only: "not other", and the way x is other to y.
3. `one_or_three`: if two different ways meet at one thing (u to v in one way, v to w in another), there are just three ways, and both makers other to w in two of them gives the third.
4. `side_by_side`: and then the comparison is two comparisons with two answers each, side by side.
5. `round`: F2's "what a is to b, b is to a" is a demand of its own. Paper, scissors, stone meets all the others: x beats y, y beats [x, y], [x, y] beats x, and so on without end.
6. `other_to_someone_is_not_enough`: "not nothing" has to be read as x and y see it. If [x, y] need only be other to something, one-way and two-way differences can stand in one world (against `OneFact.never_mixed`, which asks the first).
-/
namespace Ways
inductive Thing (I : Type) | item (i : I) | made (u v : Thing I)
open Thing
variable {I A : Type} {o : A}
inductive There (o : A) (D : Thing I → Thing I → A) : Thing I → Prop
  | item (i : I) : There o D (item i)
  | made {u v : Thing I} : There o D u → There o D v → D u v ≠ o → There o D (made u v)
/-- p and q change places -/
noncomputable def swap (p q s : A) : A := @ite _ (s = p) (Classical.propDecidable _) q (@ite _ (s = q) (Classical.propDecidable _) p s)
theorem swap_l (p q : A) : swap p q p = q := @if_pos _ (Classical.propDecidable _) rfl _ _ _
theorem swap_r (p q : A) : swap p q q = p := by
  rcases Classical.em (q = p) with h | h
  · rw [h]; exact swap_l p p
  · exact (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_pos _ (Classical.propDecidable _) rfl _ _ _)
theorem swap_n {p q s : A} (h : s ≠ p) (k : s ≠ q) : swap p q s = s := (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_neg _ (Classical.propDecidable _) k _ _ _)
structure Demands (o : A) (D : Thing I → Thing I → A) (G : A → A → A) : Prop where
  sym : ∀ a b, There o D a → There o D b → D a b = D b a
  self : ∀ a, There o D a → D a a = o
  table : ∀ u v w, There o D u → There o D v → There o D w → D u v ≠ o → D (made u v) w = G (D u w) (D v w)
  fair : ∀ s t, G s t = G t s
  nameless : ∀ p q, p ≠ o → q ≠ o → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t)
/-- x and y are other, and what they make is not nothing -/
structure New (o : A) (D : Thing I → Thing I → A) (x y : Thing I) : Prop where
  tx : There o D x
  ty : There o D y
  xy : D x y ≠ o
  new : ¬ (D (made x y) x = o ∧ D (made x y) y = o)
variable {D : Thing I → Thing I → A} {G : A → A → A}
/-- without names, the table gives none, one of the two, or the only way left -/
theorem few (h : Demands o D G) (s t : A) : G s t = o ∨ G s t = s ∨ G s t = t ∨ ∀ r, r = o ∨ r = s ∨ r = t ∨ r = G s t := by
  apply Classical.byContradiction; intro no
  have no := not_or.1 no; have n2 := not_or.1 no.2; have n3 := not_or.1 n2.2
  apply n3.2; intro r
  apply Classical.byContradiction; intro m
  have m := not_or.1 m; have m2 := not_or.1 m.2; have m3 := not_or.1 m2.2
  have e := h.nameless (G s t) r no.1 m.1 s t
  rw [swap_n (Ne.symm n2.1) (Ne.symm m2.1), swap_n (Ne.symm n3.1) (Ne.symm m3.1), swap_l] at e
  exact m3.2 e.symm
/-- the way of x and y itself -/
theorem first_way (h : Demands o D G) {x y : Thing I} (n : New o D x y) : G o (D x y) = D x y ∧ G (D x y) (D x y) = o := by
  obtain ⟨tx, ty, xy, new⟩ := n
  have yx := h.sym y x ty tx
  have tz : There o D (made x y) := .made tx ty xy
  have zx : D (made x y) x = G o (D x y) := by rw [h.table x y x tx ty tx xy, h.self x tx, yx]
  have zy : D (made x y) y = G o (D x y) := by rw [h.table x y y tx ty ty xy, h.self y ty, h.fair]
  have p0 : G o (D x y) ≠ o := fun e => new ⟨zx.trans e, zy.trans e⟩
  have zz : G (G o (D x y)) (G o (D x y)) = o := by
    have := h.table x y _ tx ty tz xy
    rw [h.self _ tz, h.sym x _ tx tz, h.sym y _ ty tz, zx, zy] at this; exact this.symm
  suffices G o (D x y) = D x y by rw [this] at zz; exact ⟨this, zz⟩
  apply Classical.byContradiction; intro pa
  -- else there are two ways only, and the table changes them
  have two : ∀ r, r = o ∨ r = D x y ∨ r = G o (D x y) := fun r => by
    rcases few h o (D x y) with e | e | e | e
    · exact absurd e p0
    · exact absurd e p0
    · exact absurd e pa
    · rcases e r with e | e | e | e
      · exact .inl e
      · exact .inl e
      · exact .inr (.inl e)
      · exact .inr (.inr e)
  have back : G o (G o (D x y)) = D x y := by
    have := h.nameless _ _ xy p0 o (D x y); rw [swap_l, swap_n (Ne.symm xy) (Ne.symm p0), swap_r] at this; exact this
  have aa : G (D x y) (D x y) = o := by
    have := h.nameless _ _ xy p0 (D x y) (D x y); rw [swap_l, zz] at this
    apply Classical.byContradiction; intro k
    rcases two (G (D x y) (D x y)) with e | e | e
    · exact k e
    · rw [e, swap_l] at this; exact p0 this.symm
    · rw [e, swap_r] at this; exact xy this.symm
  have tzx : D (made x y) x ≠ o := by rw [zx]; exact p0
  have tc : There o D (made (made x y) x) := .made tz tx tzx
  have cz : D (made (made x y) x) (made x y) = D x y := by rw [h.table _ x _ tz tx tz tzx, h.self _ tz, h.sym x _ tx tz, zx]; exact back
  have cx : D (made (made x y) x) x = D x y := by rw [h.table _ x x tz tx tx tzx, zx, h.self x tx, h.fair]; exact back
  have cy : D (made (made x y) x) y = G (G o (D x y)) (D x y) := by rw [h.table _ x y tz tx ty tzx, zy]
  have open2 : G (D x y) (G (G o (D x y)) (D x y)) = D x y := by
    have := h.table x y _ tx ty tc xy
    rw [h.sym _ _ tz tc, cz, h.sym x _ tx tc, cx, h.sym y _ ty tc, cy] at this; exact this.symm
  rcases two (G (G o (D x y)) (D x y)) with e | e | e
  · rw [e, h.fair] at open2; exact pa open2
  · rw [e, aa] at open2; exact xy open2.symm
  · rw [e, h.fair, e] at open2; exact pa open2
/-- **Carried over.** -/
theorem carry (h : Demands o D G) {x y : Thing I} (n : New o D x y) {s : A} (s0 : s ≠ o) : G o s = s ∧ G s o = s := by
  have := h.nameless _ _ n.xy s0 o (D x y)
  rw [swap_l, swap_n (Ne.symm n.xy) (Ne.symm s0), (first_way h n).1, swap_l] at this
  exact ⟨this, by rw [h.fair]; exact this⟩
/-- **The same way twice is none.** -/
theorem cancel (h : Demands o D G) {x y : Thing I} (n : New o D x y) {s : A} (s0 : s ≠ o) : G s s = o := by
  have := h.nameless _ _ n.xy s0 (D x y) (D x y)
  rw [swap_l, (first_way h n).2, swap_n (Ne.symm n.xy) (Ne.symm s0)] at this; exact this
/-- **Nothing comes of nothing.** -/
theorem none_from_none (h : Demands o D G) {x y : Thing I} (n : New o D x y) {u v w : Thing I} (tu : There o D u) (tv : There o D v) (tw : There o D w) (uv : D u v ≠ o) (a : D u w = o) (b : D v w = o) :
    D (made u v) w = o := by
  apply Classical.byContradiction; intro r0
  have tt : There o D (made u v) := .made tu tv uv
  have wt : D w (made u v) ≠ o := by rw [h.sym _ _ tw tt]; exact r0
  have ts : There o D (made w (made u v)) := .made tw tt wt
  have t_u : D (made u v) u = D u v := by rw [h.table u v u tu tv tu uv, h.self u tu, h.sym v u tv tu]; exact (carry h n uv).1
  have t_v : D (made u v) v = D u v := by rw [h.table u v v tu tv tv uv, h.self v tv]; exact (carry h n uv).2
  have su : D (made w (made u v)) u = D u v := by rw [h.table _ _ u tw tt tu wt, h.sym w u tw tu, a, t_u]; exact (carry h n uv).1
  have sv : D (made w (made u v)) v = D u v := by rw [h.table _ _ v tw tt tv wt, h.sym w v tw tv, b, t_v]; exact (carry h n uv).1
  have one : D (made u v) (made w (made u v)) = o := by rw [h.table u v _ tu tv ts uv, h.sym u _ tu ts, h.sym v _ tv ts, su, sv]; exact cancel h n uv
  have two : D (made w (made u v)) (made u v) = D w (made u v) := by rw [h.table _ _ _ tw tt tt wt, h.self _ tt]; exact (carry h n wt).2
  rw [h.sym _ _ ts tt, one] at two; exact wt two.symm
/-- the things made of x and y -/
inductive Of (o : A) (D : Thing I → Thing I → A) (x y : Thing I) : Thing I → Prop
  | left : Of o D x y x
  | right : Of o D x y y
  | made {u v : Thing I} : Of o D x y u → Of o D x y v → D u v ≠ o → Of o D x y (made u v)
/-- **Two answers.** -/
theorem two_answers (h : Demands o D G) {x y : Thing I} (n : New o D x y) : ∀ c d, Of o D x y c → Of o D x y d → D c d = o ∨ D c d = D x y := by
  have there : ∀ {c}, Of o D x y c → There o D c := fun k => by
    induction k with
    | left => exact n.tx
    | right => exact n.ty
    | made _ _ b iu iv => exact .made iu iv b
  have step : ∀ {w}, There o D w → (D x w = o ∨ D x w = D x y) → (D y w = o ∨ D y w = D x y) → ∀ c, Of o D x y c → D c w = o ∨ D c w = D x y := by
    intro w tw hx hy c k
    induction k with
    | left => exact hx
    | right => exact hy
    | made ku kv b iu iv =>
      rcases iu with p | p <;> rcases iv with q | q
      · exact .inl (none_from_none h n (there ku) (there kv) tw b p q)
      · rw [h.table _ _ _ (there ku) (there kv) tw b, p, q]; exact .inr (carry h n n.xy).1
      · rw [h.table _ _ _ (there ku) (there kv) tw b, p, q]; exact .inr (carry h n n.xy).2
      · rw [h.table _ _ _ (there ku) (there kv) tw b, p, q]; exact .inl (cancel h n n.xy)
  have hx := step n.tx (.inl (h.self x n.tx)) (.inr (h.sym y x n.ty n.tx))
  have hy := step n.ty (.inr rfl) (.inl (h.self y n.ty))
  intro c d kc kd
  exact step (there kd) (by rw [h.sym x d n.tx (there kd)]; exact hx d kd) (by rw [h.sym y d n.ty (there kd)]; exact hy d kd) c kc
/-- **One or three.** -/
theorem one_or_three (h : Demands o D G) {x y : Thing I} (n : New o D x y) {u v w : Thing I} (tu : There o D u) (tv : There o D v) (tw : There o D w) (uv : D u v ≠ o) (vw : D v w ≠ o) (ne : D u v ≠ D v w) :
    ∃ c, c ≠ o ∧ c ≠ D u v ∧ c ≠ D v w ∧ G (D u v) (D v w) = c ∧ ∀ r, r = o ∨ r = D u v ∨ r = D v w ∨ r = c := by
  -- neither of the two: they would have to change places
  have na : G (D u v) (D v w) ≠ D u v := fun e => by
    have := h.nameless _ _ uv vw (D u v) (D v w); rw [swap_l, swap_r, e, swap_l, h.fair, e] at this; exact ne this
  have nb : G (D u v) (D v w) ≠ D v w := fun e => by
    have := h.nameless _ _ uv vw (D u v) (D v w); rw [swap_l, swap_r, e, swap_r, h.fair, e] at this; exact ne this.symm
  rcases Classical.em (G (D u v) (D v w) = o) with e | k
  · exfalso
    -- then two different ways always give none
    have all : ∀ s t, s ≠ o → t ≠ o → s ≠ t → G s t = o := by
      intro s t s0 t0 st
      have e1 : G s (swap (D u v) s (D v w)) = o := by
        have := h.nameless _ _ uv s0 (D u v) (D v w); rw [swap_l, e, swap_n (Ne.symm uv) (Ne.symm s0)] at this; exact this
      have q0 : swap (D u v) s (D v w) ≠ o := by
        rcases Classical.em (D v w = s) with k | k
        · rw [k, swap_r]; exact uv
        · rw [swap_n (Ne.symm ne) k]; exact vw
      have qs : swap (D u v) s (D v w) ≠ s := by
        rcases Classical.em (D v w = s) with k | k
        · rw [k, swap_r]; exact fun j => ne (j.trans k.symm)
        · rw [swap_n (Ne.symm ne) k]; exact k
      have := h.nameless _ _ q0 t0 s (swap (D u v) s (D v w)); rw [swap_l, e1, swap_n (Ne.symm q0) (Ne.symm t0), swap_n (Ne.symm qs) st] at this; exact this
    -- a thing that is to v as u is, and to w as v is
    have good : ∀ t, There o D t → D t v = D u v → D t w = D v w → False := by
      intro t tt a b
      have tv0 : D t v ≠ o := by rw [a]; exact uv
      have ts : There o D (made v w) := .made tv tw vw
      have tr : There o D (made t v) := .made tt tv tv0
      have l : D (made t v) (made v w) = D v w := by
        rw [h.table t v _ tt tv ts tv0, h.sym t _ tt ts, h.table v w t tv tw tt vw, h.sym v t tv tt, h.sym w t tw tt, a, b, e, h.sym v _ tv ts, h.table v w v tv tw tv vw, h.self v tv, h.sym w v tw tv, (carry h n vw).1]
        exact (carry h n vw).1
      have r : D (made v w) (made t v) = D u v := by
        rw [h.table v w _ tv tw tr vw, h.sym v _ tv tr, h.table t v v tt tv tv tv0, a, h.self v tv, (carry h n uv).2, h.sym w _ tw tr, h.table t v w tt tv tw tv0, b, cancel h n vw]
        exact (carry h n uv).2
      rw [h.sym _ _ tr ts, r] at l; exact ne l
    have silent : ∀ t, There o D t → D t v = D u v → D t w = o → False := by
      intro t tt a b
      have tv0 : D t v ≠ o := by rw [a]; exact uv
      exact good (made t v) (.made tt tv tv0) (by rw [h.table t v v tt tv tv tv0, a, h.self v tv]; exact (carry h n uv).2) (by rw [h.table t v w tt tv tw tv0, b]; exact (carry h n vw).1)
    rcases Classical.em (D u w = D v w) with k | k
    · exact good u tu rfl k
    · rcases Classical.em (D u w = o) with j | j
      · exact silent u tu rfl j
      · exact silent (made u v) (.made tu tv uv) (by rw [h.table u v v tu tv tv uv, h.self v tv]; exact (carry h n uv).2) (by rw [h.table u v w tu tv tw uv]; exact all _ _ j vw k)
  · rcases few h (D u v) (D v w) with e | e | e | e
    · exact absurd e k
    · exact absurd e na
    · exact absurd e nb
    · exact ⟨_, k, na, nb, rfl, e⟩
/-- **Side by side.** With three ways the comparison is two comparisons with two answers each. f and g read them off; together they tell all four answers apart; and each goes by the rule of step 184. -/
theorem side_by_side (h : Demands o D G) {x y : Thing I} (n : New o D x y) {u v w : Thing I} (tu : There o D u) (tv : There o D v) (tw : There o D w) (uv : D u v ≠ o) (vw : D v w ≠ o) (ne : D u v ≠ D v w) :
    ∃ f g : A → Bool, f o = false ∧ g o = false ∧ (∀ r s, f r = f s → g r = g s → r = s) ∧
      ∀ a b c, There o D a → There o D b → There o D c → D a b ≠ o → f (D (made a b) c) = (f (D a c) != f (D b c)) ∧ g (D (made a b) c) = (g (D a c) != g (D b c)) := by
  obtain ⟨c, c0, ca, cb, gab, all⟩ := one_or_three h n tu tv tw uv vw ne
  revert uv vw ne ca cb gab all; generalize D u v = a; generalize D v w = b; intro a0 b0 ab ca cb gab all
  have gac : G a c = b := by have := h.nameless _ _ b0 c0 a b; rw [swap_n ab (Ne.symm ca), swap_l, gab, swap_r] at this; exact this
  have gbc : G b c = a := by have := h.nameless _ _ a0 c0 b a; rw [swap_n (Ne.symm ab) (Ne.symm cb), swap_l, h.fair b a, gab, swap_r] at this; exact this
  let f : A → Bool := fun r => @decide (r = a ∨ r = c) (Classical.propDecidable _)
  let g : A → Bool := fun r => @decide (r = b ∨ r = c) (Classical.propDecidable _)
  have ft : ∀ {r}, (r = a ∨ r = c) → f r = true := fun k => @decide_eq_true _ (Classical.propDecidable _) k
  have ff : ∀ {r}, ¬ (r = a ∨ r = c) → f r = false := fun k => @decide_eq_false _ (Classical.propDecidable _) k
  have gt : ∀ {r}, (r = b ∨ r = c) → g r = true := fun k => @decide_eq_true _ (Classical.propDecidable _) k
  have gf : ∀ {r}, ¬ (r = b ∨ r = c) → g r = false := fun k => @decide_eq_false _ (Classical.propDecidable _) k
  have fo : f o = false := ff fun k => k.elim (fun k => a0 k.symm) (fun k => c0 k.symm)
  have go : g o = false := gf fun k => k.elim (fun k => b0 k.symm) (fun k => c0 k.symm)
  have fa : f a = true := ft (.inl rfl)
  have ga : g a = false := gf fun k => k.elim ab (fun k => ca k.symm)
  have fb : f b = false := ff fun k => k.elim (fun k => ab k.symm) (fun k => cb k.symm)
  have gb : g b = true := gt (.inl rfl)
  have fc : f c = true := ft (.inr rfl)
  have gc : g c = true := gt (.inr rfl)
  refine ⟨f, g, fo, go, fun r s e e' => ?_, fun p q r tp tq tr pq => ?_⟩
  · rcases all r with k | k | k | k <;> rcases all s with j | j | j | j <;> rw [k, j] at e e' ⊢ <;> simp only [fo, go, fa, ga, fb, gb, fc, gc] at e e' <;> first | exact absurd e (by decide) | exact absurd e' (by decide)
  · rcases Classical.em (D p r = o ∧ D q r = o) with z | z
    · rw [none_from_none h n tp tq tr pq z.1 z.2, z.1, z.2, fo, go]; exact ⟨rfl, rfl⟩
    · rw [h.table p q r tp tq tr pq]
      rcases all (D p r) with k | k | k | k <;> rcases all (D q r) with j | j | j | j
      · exact absurd ⟨k, j⟩ z
      all_goals rw [k, j]
      all_goals simp only [(carry h n a0).1, (carry h n a0).2, (carry h n b0).1, (carry h n b0).2, (carry h n c0).1, (carry h n c0).2, cancel h n a0, cancel h n b0, cancel h n c0, gab, gac, gbc, h.fair b a, h.fair c a, h.fair c b, fo, go, fa, ga, fb, gb, fc, gc]
      all_goals decide
/-! ## Paper, scissors, stone -/
/-- 0 = x, 1 = y; what two different ones make is the third -/
def hand : Thing Bool → Fin 3 | item false => 0 | item true => 1 | made u v => 0 - (hand u + hand v)
/-- c beats d -/
def beats (c d : Thing Bool) : Bool := hand d == hand c + 1
/-- **Without "what a is to b, b is to a".** All else holds, for all things and from both sides: nothing beats itself; what [u, v] is to w is fixed by u to w and v to w, and w to [u, v] by w to u and w to v, by one table that prefers no maker; one way only, so no names; [x, y] is not nothing, not x, not y. And beating goes one way. -/
theorem round : let G : Bool → Bool → Bool := fun p q => !(p || q)
    (∀ c, beats c c = false) ∧ (∀ u v w, beats u v = true → beats (made u v) w = G (beats u w) (beats v w) ∧ beats w (made u v) = G (beats w u) (beats w v)) ∧ (∀ p q, G p q = G q p) ∧
    (let x := item false; let y := item true; let z := made x y; beats x y = true ∧ beats y z = true ∧ beats z x = true ∧ beats y x = false ∧ beats z y = false ∧ beats x z = false) ∧
    ∀ c d, beats c d = true → beats d c = false := by
  have k1 : ∀ i : Fin 3, (i == i + 1) = false := by decide
  have k2 : ∀ i j l : Fin 3, (j == i + 1) = true → (l == (0 - (i + j)) + 1) = (!((l == i + 1) || (l == j + 1))) ∧ ((0 - (i + j)) == l + 1) = (!((i == l + 1) || (j == l + 1))) := by decide
  have k3 : ∀ i j : Fin 3, (j == i + 1) = true → (i == j + 1) = false := by decide
  exact ⟨fun c => k1 _, fun u v w h => k2 _ _ _ h, by decide, by decide, fun c d h => k3 _ _ h⟩
/-! ## What "not nothing" has to say -/
/-- three items 0, 1, 2: 0 and 1 are other to each other, both are other to 2, and 2 is not other to them -/
def start (i j : Nat) : Bool := (i, j) == (0, 1) || (i, j) == (1, 0) || (i, j) == (0, 2) || (i, j) == (1, 2)
/-- things are groups of items, written as numbers 1 to 7; a is other to b if every item of a is other to every item of b -/
def apart (a b : Fin 7) : Bool := (List.range 3).all fun i => (List.range 3).all fun j => !((a.1 + 1).testBit i && (b.1 + 1).testBit j) || start i j
/-- **Other to someone is not enough.** The rule "if both are". Nothing is other to itself; two others always make a thing, by one table on both sides that prefers no maker; what 0 and 1 make is other to 2. Yet 0 and 1 are other both ways, and 0 and 2 one way. But 0 and 1 themselves see nothing in what they make. -/
theorem other_to_someone_is_not_enough : (∀ a, apart a a = false) ∧ (∀ u v, apart u v = true → ∃ c, ∀ w, apart c w = (apart u w && apart v w) ∧ apart w c = (apart w u && apart w v)) ∧
    (apart 0 1 = true ∧ apart 1 0 = true) ∧ (apart 0 3 = true ∧ apart 3 0 = false) ∧ (∀ w, apart 2 w = (apart 0 w && apart 1 w)) ∧ apart 2 3 = true ∧ (apart 2 0 = false ∧ apart 2 1 = false) := by
  have h : ∀ u v, apart u v = true → ∀ w, apart ⟨((u.1 + 1) ||| (v.1 + 1)) - 1, by have : (u.1 + 1) ||| (v.1 + 1) < 2 ^ 3 := Nat.or_lt_two_pow (by omega) (by omega); omega⟩ w = (apart u w && apart v w) ∧ apart w ⟨((u.1 + 1) ||| (v.1 + 1)) - 1, by have : (u.1 + 1) ||| (v.1 + 1) < 2 ^ 3 := Nat.or_lt_two_pow (by omega) (by omega); omega⟩ = (apart w u && apart w v) := by decide
  exact ⟨by decide, fun u v k => ⟨_, h u v k⟩, by decide, by decide, by decide, by decide, by decide⟩
#print axioms few
#print axioms first_way
#print axioms none_from_none
#print axioms two_answers
#print axioms one_or_three
#print axioms side_by_side
#print axioms round
#print axioms other_to_someone_is_not_enough
end Ways
