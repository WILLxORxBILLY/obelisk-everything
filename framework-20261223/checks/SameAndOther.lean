/-
SameAndOther.lean -- what the word "other" needs. Lean 4.15.0 core only. No `sorry`. No imports.
Agent-written, Dec 31, 2026 (Maldacena session). Step 196. F2 says two things of "other": nothing is other to itself, and what a is to b, b is to a. Steps 184 and 188 took both as given. Here neither is asked.
A comparison D gives an answer, from any set of answers, for each two things, in each order, also for a thing with itself. There is no answer "silent" in it to begin with.
`Start`: there are two things x and y that can change places: D x x = D y y and D x y = D y x. And comparing tells something of them: D x y is not D x x.
Call the answer that x gives itself `o`. "u is other to v" is to say: D u v is not o.
`World`: whenever u is other to v, u and v make a thing c.
  table      what c is to w is fixed by what u is to w and v is to w, by one table G, and the same for what w is to c.
  fair       the table prefers no maker.      nameless   the answers but o have no names: G stays the same when two of them change places.
  new        c can be told from nothing, from u and from v by what it is to u and v. Asked also when u and v are one thing.
Results, for any number of answers, also without end.
1. `nothing_other_to_itself`   D a a = o for every thing a of the world.
2. `carry`, `cancel`           if one maker is other to w, so is c, in the same way; if both are, in the same way, c is not.
3. `both_ways`                 D a b = D b a for all a and b of the world.
   `other`                     1 to 3 together, with "silent" for the answer that x gives itself.
4. `two`                       with two answers, 1 needs no table at all. (And 3 then is `OneFact.all_two_way`, with the table on one side only.)
Each premise removed: `without_new` (the rule "or"), `someone_is_not_enough` (if someone else, and not the makers, may notice that it is new), `without_one` (if a thing with itself need not make), `without_change` (paper, scissors, stone), `without_nameless` (the answers are counts).
-/
namespace SameAndOther
variable {U A : Type}
/-- p and q change places -/
noncomputable def swap (p q s : A) : A := @ite _ (s = p) (Classical.propDecidable _) q (@ite _ (s = q) (Classical.propDecidable _) p s)
theorem swap_l (p q : A) : swap p q p = q := @if_pos _ (Classical.propDecidable _) rfl _ _ _
theorem swap_r (p q : A) : swap p q q = p := by
  rcases Classical.em (q = p) with h | h
  · rw [h]; exact swap_l p p
  · exact (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_pos _ (Classical.propDecidable _) rfl _ _ _)
theorem swap_n {p q s : A} (h : s ≠ p) (k : s ≠ q) : swap p q s = s := (@if_neg _ (Classical.propDecidable _) h _ _ _).trans (@if_neg _ (Classical.propDecidable _) k _ _ _)
/-- c is what u and v make, new to both -/
structure Made (o : A) (D : U → U → A) (G : A → A → A) (u v c : U) : Prop where
  left : ∀ w, D c w = G (D u w) (D v w)
  right : ∀ w, D w c = G (D w u) (D w v)
  nothing : ¬ (D c u = o ∧ D c v = o)
  first : ¬ (D c u = D u u ∧ D c v = D u v)
  second : ¬ (D c u = D v u ∧ D c v = D v v)
structure World (o : A) (D : U → U → A) (G : A → A → A) : Prop where
  makes : ∀ u v, D u v ≠ o → ∃ c, Made o D G u v c
  fair : ∀ s t, G s t = G t s
  nameless : ∀ p q, p ≠ o → q ≠ o → ∀ s t, G (swap p q s) (swap p q t) = swap p q (G s t)
/-- two things that can change places, and that comparing tells apart -/
structure Start (D : U → U → A) (x y : U) : Prop where
  alike : D x x = D y y
  change : D x y = D y x
  told : D x y ≠ D x x
variable {o : A} {D : U → U → A} {G : A → A → A}
theorem few (h : World o D G) (s t : A) : G s t = o ∨ G s t = s ∨ G s t = t ∨ ∀ r, r = o ∨ r = s ∨ r = t ∨ r = G s t := by
  apply Classical.byContradiction; intro no
  have no := not_or.1 no; have n2 := not_or.1 no.2; have n3 := not_or.1 n2.2
  apply n3.2; intro r
  apply Classical.byContradiction; intro m
  have m := not_or.1 m; have m2 := not_or.1 m.2; have m3 := not_or.1 m2.2
  have e := h.nameless (G s t) r no.1 m.1 s t
  rw [swap_n (Ne.symm n2.1) (Ne.symm m2.1), swap_n (Ne.symm n3.1) (Ne.symm m3.1), swap_l] at e
  exact m3.2 e.symm
/-- **Nothing is other to itself.** If z were, z and z make c. To z, c is not silent (it is not nothing) and not what z is (it is new). With two answers there is nothing left. With more, c is the other way, and what z and c make is nothing. -/
theorem nothing_other_to_itself (h : World o D G) (z : U) : D z z = o := by
  apply Classical.byContradiction; intro zz
  obtain ⟨c, m⟩ := h.makes z z zz
  have cz : D c z = G (D z z) (D z z) := m.left z
  have zc : D z c = G (D z z) (D z z) := m.right z
  have b0 : G (D z z) (D z z) ≠ o := fun e => m.nothing ⟨cz.trans e, cz.trans e⟩
  have ba : G (D z z) (D z z) ≠ D z z := fun e => m.first ⟨cz.trans e, cz.trans e⟩
  have only : ∀ r, r = o ∨ r = D z z ∨ r = G (D z z) (D z z) := fun r => by
    rcases few h (D z z) (D z z) with e | e | e | e
    · exact absurd e b0
    · exact absurd e ba
    · exact absurd e ba
    · rcases e r with e | e | e | e
      · exact .inl e
      · exact .inr (.inl e)
      · exact .inr (.inl e)
      · exact .inr (.inr e)
  obtain ⟨e, n⟩ := h.makes z c (by rw [zc]; exact b0)
  -- the two ways change places, and the table prefers no maker: so together they give none
  have ab : G (D z z) (G (D z z) (D z z)) = o := by
    have k := h.nameless _ _ zz b0 (D z z) (G (D z z) (D z z))
    rw [swap_l, swap_r, h.fair] at k
    rcases only (G (D z z) (G (D z z) (D z z))) with q | q | q
    · exact q
    · rw [q, swap_l] at k; exact absurd k.symm ba
    · rw [q, swap_r] at k; exact absurd k ba
  have cc : D c c = D z z := by
    rw [m.left c, zc]
    have k := h.nameless _ _ zz b0 (D z z) (D z z); rw [swap_l, swap_r] at k; exact k
  apply n.nothing
  constructor
  · rw [n.left z, cz]; exact ab
  · rw [n.left c, zc, cc, h.fair]; exact ab
/-- the way of the start pair -/
theorem first_way (h : World o D G) {x y : U} (xy : D x y ≠ o) (yx : D x y = D y x) : G o (D x y) = D x y ∧ G (D x y) (D x y) = o := by
  have self := nothing_other_to_itself h
  obtain ⟨c, m⟩ := h.makes x y xy
  have cx : D c x = G o (D x y) := by rw [m.left x, self x, ← yx]
  have cy : D c y = G o (D x y) := by rw [m.left y, self y, h.fair]
  have xc : D x c = G o (D x y) := by rw [m.right x, self x]
  have yc : D y c = G o (D x y) := by rw [m.right y, self y, ← yx, h.fair]
  have p0 : G o (D x y) ≠ o := fun e => m.nothing ⟨cx.trans e, cy.trans e⟩
  have pp : G (G o (D x y)) (G o (D x y)) = o := by have := m.left c; rw [self c, xc, yc] at this; exact this.symm
  suffices G o (D x y) = D x y by rw [this] at pp; exact ⟨this, pp⟩
  apply Classical.byContradiction; intro pa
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
    have := h.nameless _ _ xy p0 (D x y) (D x y); rw [swap_l, pp] at this
    apply Classical.byContradiction; intro k
    rcases two (G (D x y) (D x y)) with e | e | e
    · exact k e
    · rw [e, swap_l] at this; exact p0 this.symm
    · rw [e, swap_r] at this; exact xy this.symm
  obtain ⟨d, n⟩ := h.makes c x (by rw [cx]; exact p0)
  have cd : D c d = D x y := by rw [n.right c, self c, cx]; exact back
  have xd : D x d = D x y := by rw [n.right x, xc, self x, h.fair]; exact back
  have yd : D y d = G (G o (D x y)) (D x y) := by rw [n.right y, yc, ← yx]
  have open2 : G (D x y) (G (G o (D x y)) (D x y)) = D x y := by have := m.left d; rw [cd, xd, yd] at this; exact this.symm
  rcases two (G (G o (D x y)) (D x y)) with e | e | e
  · rw [e, h.fair] at open2; exact pa open2
  · rw [e, aa] at open2; exact xy open2.symm
  · rw [e, h.fair, e] at open2; exact pa open2
theorem carry (h : World o D G) {x y : U} (xy : D x y ≠ o) (yx : D x y = D y x) {s : A} (s0 : s ≠ o) : G o s = s ∧ G s o = s := by
  have := h.nameless _ _ xy s0 o (D x y)
  rw [swap_l, swap_n (Ne.symm xy) (Ne.symm s0), (first_way h xy yx).1, swap_l] at this
  exact ⟨this, by rw [h.fair]; exact this⟩
theorem cancel (h : World o D G) {x y : U} (xy : D x y ≠ o) (yx : D x y = D y x) {s : A} (s0 : s ≠ o) : G s s = o := by
  have := h.nameless _ _ xy s0 (D x y) (D x y)
  rw [swap_l, (first_way h xy yx).2, swap_n (Ne.symm xy) (Ne.symm s0)] at this; exact this
/-- **What a is to b, b is to a.** For all a and b of the world, if some two things are other to each other in one way. -/
theorem both_ways (h : World o D G) {x y : U} (xy : D x y ≠ o) (yx : D x y = D y x) (a b : U) : D a b = D b a := by
  have self := nothing_other_to_itself h
  have key : ∀ u v, D u v ≠ o → D u v = D v u := by
    intro u v uv
    obtain ⟨c, m⟩ := h.makes u v uv
    have uc : D u c = D u v := by rw [m.right u, self u]; exact (carry h xy yx uv).1
    have cv : D c v = D u v := by rw [m.left v, self v]; exact (carry h xy yx uv).2
    rcases Classical.em (D v u = o) with vu | vu
    · -- one way only: open [u, v] against [u, c] from both sides
      exfalso
      have vc : D v c = G o o := by rw [m.right v, self v, vu]
      have cu : D c u = G o o := by rw [m.left u, self u, vu]
      obtain ⟨e, n⟩ := h.makes u c (by rw [uc]; exact uv)
      have ue : D u e = D u v := by rw [n.right u, self u, uc]; exact (carry h xy yx uv).1
      have ce : D c e = G (G o o) o := by rw [n.right c, cu, self c]
      have ve : D v e = G o (G o o) := by rw [n.right v, vu, vc]
      have open2 : G (G o o) o = G (D u v) (G o (G o o)) := by have := m.left e; rw [ce, ue, ve] at this; exact this
      rcases Classical.em (G o o = o) with g | g
      · rw [g, g, (carry h xy yx uv).2] at open2; exact uv open2.symm
      · -- two silent makers make something other: then there is one way only
        have one : G o o = D u v := by
          have k := h.nameless _ _ g uv o o; rw [swap_n (Ne.symm g) (Ne.symm uv), swap_l] at k; exact k
        rw [one, (carry h xy yx uv).2, (carry h xy yx uv).1, cancel h xy yx uv] at open2; exact uv open2
    · have vc : D v c = D v u := by rw [m.right v, self v]; exact (carry h xy yx vu).2
      have cu : D c u = D v u := by rw [m.left u, self u]; exact (carry h xy yx vu).1
      obtain ⟨d, n⟩ := h.makes u c (by rw [uc]; exact uv)
      have cd : D c d = D v u := by rw [n.right c, cu, self c]; exact (carry h xy yx vu).2
      have ud : D u d = D u v := by rw [n.right u, self u, uc]; exact (carry h xy yx uv).1
      have vd : D v d = o := by rw [n.right v, vc]; exact cancel h xy yx vu
      have := m.left d; rw [cd, ud, vd, (carry h xy yx uv).2] at this; exact this.symm
  rcases Classical.em (D a b = o) with e | e
  · rcases Classical.em (D b a = o) with k | k
    · rw [e, k]
    · exact (key b a k).symm
  · exact key a b e
/-- **What "other" needs.** Let "silent" be the answer that x gives itself. A start of two that can change places and are told apart, and a world where what others make is new to them: then F2 holds, for every thing, and what is made goes by the sum. -/
theorem other {x y : U} (st : Start D x y) (h : World (D x x) D G) :
    (∀ a, D a a = D x x) ∧ (∀ a b, D a b = D b a) ∧ (∀ s, s ≠ D x x → G (D x x) s = s ∧ G s (D x x) = s ∧ G s s = D x x) :=
  ⟨nothing_other_to_itself h, both_ways h st.told st.change, fun _ s0 => ⟨(carry h st.told st.change s0).1, (carry h st.told st.change s0).2, cancel h st.told st.change s0⟩⟩
/-! ## Two answers -/
/-- **With two answers no table is needed.** Let z and z make c, and let c be new to z: not silent to it, and not what z is to it. Then z is not other to itself. -/
theorem two {D : U → U → Bool} {z : U} (makes : D z z = true → ∃ c, D c z ≠ false ∧ D c z ≠ D z z) : D z z = false := by
  cases k : D z z with
  | false => rfl
  | true => obtain ⟨c, a, b⟩ := makes k; rw [k] at b; cases e : D c z with
    | false => exact absurd e a
    | true => exact absurd e b
/-! ## Each premise removed -/
/-- some thing of n can be looked for -/
instance someFin {n : Nat} (P : Fin n → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  if h : ∀ x, ¬ P x then .isFalse fun ⟨x, k⟩ => h x k else .isTrue (Classical.byContradiction fun k => h fun x p => k ⟨x, p⟩)
/-- things 0, 1 and what they make, 2, by the rule "or" -/
def orD (a b : Fin 3) : Bool := !(a == b) || a == 2
/-- **Without "new to each maker".** The start is as asked, one table serves both sides and prefers no maker, and what is made is not nothing. But 2 is other to itself: 0 and 2 make 2 again. -/
theorem without_new : (orD 0 0 = orD 1 1 ∧ orD 0 1 = orD 1 0 ∧ orD 0 1 ≠ orD 0 0) ∧ (∀ u v, orD u v = true → ∃ c, (∀ w, orD c w = (orD u w || orD v w)) ∧ (∀ w, orD w c = (orD w u || orD w v)) ∧ ¬ (orD c u = false ∧ orD c v = false)) ∧ orD 2 2 = true := by decide
/-- 0, 1 and what they make, 2, by the sum; and 3, other to itself and to nothing else -/
def loneD (a b : Fin 4) : Bool := if a == 3 || b == 3 then a == b else !(a == b)
/-- **If a thing with itself need not make.** All else is met, and 3 is other to itself. -/
theorem without_one : (loneD 0 0 = loneD 1 1 ∧ loneD 0 1 = loneD 1 0 ∧ loneD 0 1 ≠ loneD 0 0) ∧ (∀ u v, u ≠ v → loneD u v = true → ∃ c, (∀ w, loneD c w = xor (loneD u w) (loneD v w)) ∧ (∀ w, loneD w c = xor (loneD w u) (loneD w v)) ∧
    ¬ (loneD c u = false ∧ loneD c v = false) ∧ ¬ (loneD c u = loneD u u ∧ loneD c v = loneD u v) ∧ ¬ (loneD c u = loneD v u ∧ loneD c v = loneD v v)) ∧ loneD 3 3 = true := by decide
/-- five things, 0 and 1 the start, by the rule "neither" -/
def fiveD (a b : Fin 5) : Bool := (([10, 9, 20, 11, 4] : List Nat).getD a.1 0).testBit b.1
/-- **If someone else may be the one who notices.** All else is met, also for a thing with itself, and each made thing can be told from nothing, from u and from v by someone who is there and is not the made thing itself. Yet a thing is other to itself. -/
theorem someone_is_not_enough : (fiveD 0 0 = fiveD 1 1 ∧ fiveD 0 1 = fiveD 1 0 ∧ fiveD 0 1 ≠ fiveD 0 0) ∧ (∀ u v, fiveD u v = true → ∃ c, (∀ w, fiveD c w = !(fiveD u w || fiveD v w)) ∧ (∀ w, fiveD w c = !(fiveD w u || fiveD w v)) ∧
    (∃ w, w ≠ c ∧ fiveD c w ≠ false) ∧ (∃ w, w ≠ c ∧ fiveD c w ≠ fiveD u w) ∧ (∃ w, w ≠ c ∧ fiveD c w ≠ fiveD v w)) ∧ ∃ a, fiveD a a = true := by decide
/-- each beats the next -/
def ringD (a b : Fin 3) : Bool := b == a + 1
/-- **If the two can not change places.** Paper, scissors, stone (step 188): all else is met, also for a thing with itself; and otherness goes one way. -/
theorem without_change : (ringD 0 0 = ringD 1 1 ∧ ringD 0 1 ≠ ringD 0 0 ∧ ringD 0 1 ≠ ringD 1 0) ∧ ∀ u v, ringD u v = true → ∃ c, (∀ w, ringD c w = !(ringD u w || ringD v w)) ∧ (∀ w, ringD w c = !(ringD w u || ringD w v)) ∧
    ¬ (ringD c u = false ∧ ringD c v = false) ∧ ¬ (ringD c u = ringD u u ∧ ringD c v = ringD u v) ∧ ¬ (ringD c u = ringD v u ∧ ringD c v = ringD v v) := by decide
/-- **If the ways have names.** The answers are counts. a and b give (a + 1)(b + 1); what is made gives the sum of what its makers give, on both sides. It is new each time, and each thing is other to itself. -/
theorem without_nameless : let D : Nat → Nat → Nat := fun a b => (a + 1) * (b + 1)
    (∀ u v, D u v ≠ 0 → Made 0 D (fun s t => s + t) u v (u + v + 1)) ∧ (∀ s t : Nat, s + t = t + s) ∧ ∀ a, D a a ≠ 0 := by
  have pos : ∀ a b : Nat, (a + 1) * (b + 1) ≠ 0 := fun a b => Nat.pos_iff_ne_zero.1 (Nat.mul_pos (Nat.succ_pos a) (Nat.succ_pos b))
  have split : ∀ u v w : Nat, (u + v + 1 + 1) * (w + 1) = (u + 1) * (w + 1) + (v + 1) * (w + 1) := fun u v w => by rw [← Nat.add_mul]; congr 1; omega
  refine ⟨fun u v _ => ⟨fun w => split u v w, fun w => ?_, fun e => pos _ _ e.1, fun e => ?_, fun e => ?_⟩, Nat.add_comm, fun a => pos a a⟩
  · show (w + 1) * (u + v + 1 + 1) = (w + 1) * (u + 1) + (w + 1) * (v + 1)
    rw [← Nat.mul_add]; congr 1; omega
  · have := e.1; have s := split u v u; have q := pos v u; simp only at this; omega
  · have := e.2; have s := split u v v; have q := pos u v; simp only at this; omega
#print axioms nothing_other_to_itself
#print axioms both_ways
#print axioms other
#print axioms two
#print axioms without_new
#print axioms someone_is_not_enough
#print axioms without_one
#print axioms without_change
#print axioms without_nameless
end SameAndOther
