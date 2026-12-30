/-! # A law that acts in every world where two are other, and still leaves a pair out for ever

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, core only. Steps 93 and 97. Billy, Dec 29, asked "Do you want to require that something
happens in every world where two things are other?", answered "Yes, require it". This file tests what the demand gives by itself.

Two pairs: 16 meanings, 0 to 15, sum xor. The start is one thing each of a, b, c, d in a path: a – b, b – c, c – d are other, the rest silent. The law
reads which meanings are present, and names none: "call a meaning inner when it is other to all but two, or fewer, of the meanings present, itself
counted. If two others are inner, compare only inner ones; else compare any two others."
1. `every_world`: in every world where two are other it permits some pair.
2. `nameless`: a shared turn of the present meanings and the pair never changes its answer.
3. `always_new`: at every record that a run reaches there is a permitted pair not yet done, so its runs never end.
4. `never_made`: [a, b] is made in no run, though a and b are other and there from the start.
5. `kept`: whatever it permits at a reached record it permits at every later one. So who went first shuts nothing out.
So the demand alone does not give "every comparison". Two ways to get it, both for 16 meanings here:
6. `only_the_pair`: the law looks at nothing beyond the two it compares (P2). Then acting once is enough, and the demand adds nothing.
7. `kept_in_company`: the demand, no names, and "more things never take a comparison away". The law here breaks just that: `taken_away`. -/
namespace EveryWorld
abbrev M := Fin 16
def add (m n : M) : M := ⟨m.val ^^^ n.val, Nat.xor_lt_two_pow (n := 4) m.isLt n.isLt⟩
def B (m n : M) : Bool :=
  ((m.val.testBit 0 && n.val.testBit 1) != (m.val.testBit 1 && n.val.testBit 0)) != ((m.val.testBit 2 && n.val.testBit 3) != (m.val.testBit 3 && n.val.testBit 2))
def turn (a m : M) : M := if B a m then add m a else m
def allM : List M := List.finRange 16
def deg (p : M → Bool) (u : M) : Nat := allM.countP fun n => p n && B u n
def inner (p : M → Bool) (u : M) : Bool := decide (allM.countP p ≤ deg p u + 2)
def two (p : M → Bool) : Bool := allM.any fun u => allM.any fun v => p u && p v && B u v && inner p u && inner p v
def law (p : M → Bool) (u v : M) : Bool := !two p || (inner p u && inner p v)
theorem mem_all : ∀ m : M, m ∈ allM := by decide
theorem two_iff (p : M → Bool) : two p = true ↔ ∃ u v, p u = true ∧ p v = true ∧ B u v = true ∧ inner p u = true ∧ inner p v = true := by
  unfold two; simp only [List.any_eq_true, Bool.and_eq_true]
  constructor
  · rintro ⟨u, _, v, _, ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩; exact ⟨u, v, h1, h2, h3, h4, h5⟩
  · rintro ⟨u, v, h1, h2, h3, h4, h5⟩; exact ⟨u, mem_all u, v, mem_all v, ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩
/-- **Something acts in every world where two are other.** -/
theorem every_world (p : M → Bool) (h : ∃ u v, p u = true ∧ p v = true ∧ B u v = true) : ∃ u v, p u = true ∧ p v = true ∧ B u v = true ∧ law p u v = true := by
  cases t : two p with
  | false => obtain ⟨u, v, h1, h2, h3⟩ := h; exact ⟨u, v, h1, h2, h3, by simp [law, t]⟩
  | true => obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := (two_iff p).1 t; exact ⟨u, v, h1, h2, h3, by simp [law, h4, h5]⟩
theorem turn_turn : ∀ a m, turn a (turn a m) = m := by decide
theorem turn_B : ∀ a m n, B (turn a m) (turn a n) = B m n := by decide
theorem turn_perm : ∀ a, (allM.map (turn a)).Perm allM := by
  intro a
  have : ∀ a, (allM.map (turn a)).isPerm allM = true := by decide
  exact List.isPerm_iff.1 (this a)
theorem count_turn (a : M) (q : M → Bool) : (allM.countP fun n => q (turn a n)) = allM.countP q := by
  have h := (turn_perm a).countP_eq q
  rw [List.countP_map] at h; exact h
theorem inner_turn (a : M) (p : M → Bool) (u : M) : inner (fun m => p (turn a m)) (turn a u) = inner p u := by
  have d : deg (fun m => p (turn a m)) (turn a u) = deg p u := by
    unfold deg
    have e : (fun n => p (turn a n) && B (turn a u) n) = fun n => (fun n => p n && B u n) (turn a n) := by
      funext n; have := turn_B a u (turn a n); rw [turn_turn] at this; simp only [this]
    rw [e, count_turn a fun n => p n && B u n]
  unfold inner; rw [d, count_turn a p]
/-- **The law names nothing.** -/
theorem nameless (a : M) (p : M → Bool) (u v : M) : law (fun m => p (turn a m)) (turn a u) (turn a v) = law p u v := by
  have t : two (fun m => p (turn a m)) = two p := by
    have g : ∀ p, two p = true → two (fun m => p (turn a m)) = true := by
      intro p h; obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := (two_iff p).1 h
      exact (two_iff _).2 ⟨turn a u, turn a v, by simp only [turn_turn]; exact h1, by simp only [turn_turn]; exact h2, by rw [turn_B]; exact h3, by rw [inner_turn]; exact h4, by rw [inner_turn]; exact h5⟩
    cases h : two p with
    | true => exact g p h
    | false =>
      cases h' : two (fun m => p (turn a m)) with
      | false => rfl
      | true => have := g _ h'; simp only [turn_turn] at this; rw [h] at this; exact this.symm
  unfold law; rw [t, inner_turn, inner_turn]

inductive Thing | start (m : M) | made (u v : Thing)
deriving DecidableEq
open Thing
def mean : Thing → M | start m => m | made u v => add (mean u) (mean v)
abbrev Rec := List Thing
def here (R : Rec) (m : M) : Bool := R.any fun t => mean t == m
/-- u and v are there and are other, [u, v] is not yet made, and the law permits it -/
def Allowed (R : Rec) (u v : Thing) : Prop := u ∈ R ∧ v ∈ R ∧ B (mean u) (mean v) = true ∧ made u v ∉ R ∧ law (here R) (mean u) (mean v) = true
def a : Thing := start 1
def b : Thing := start 2
def c : Thing := start 5
def d : Thing := start 8
def S : Rec := [a, b, c, d]
theorem path : B 1 2 = true ∧ B 2 5 = true ∧ B 5 8 = true ∧ B 1 5 = false ∧ B 1 8 = false ∧ B 2 8 = false := by decide
inductive Reach : Rec → Prop
  | start : Reach S
  | act {R : Rec} {u v : Thing} : Reach R → Allowed R u v → Reach (made u v :: R)
/-- the two worlds a run is in: the four start meanings, without or with b + c -/
def w4 (m : M) : Bool := m == 1 || m == 2 || m == 5 || m == 8
def w5 (m : M) : Bool := w4 m || m == 7
def In (m : M) : Prop := m = 2 ∨ m = 5 ∨ m = 7
theorem here_iff (R : Rec) (m : M) : here R m = true ↔ ∃ t ∈ R, mean t = m := by unfold here; simp
/-- everything made means b, c or b + c -/
def Inv (R : Rec) : Prop := (∀ t ∈ S, t ∈ R) ∧ ∀ t ∈ R, t ∈ S ∨ ((∃ u v, t = made u v ∧ In (mean u) ∧ In (mean v)) ∧ In (mean t))
theorem worlds {R : Rec} (h : Inv R) : here R = w4 ∨ here R = w5 := by
  have there : ∀ m, w4 m = true → here R m = true := by
    intro m hm; refine (here_iff R m).2 ?_
    have : ∀ m, w4 m = true → ∃ t ∈ S, mean t = m := by decide
    obtain ⟨t, ht, e⟩ := this m hm; exact ⟨t, h.1 t ht, e⟩
  have only : ∀ m, here R m = true → w5 m = true := by
    intro m hm; obtain ⟨t, ht, rfl⟩ := (here_iff R m).1 hm
    rcases h.2 t ht with k | ⟨_, k⟩
    · have : ∀ t ∈ S, w5 (mean t) = true := by decide
      exact this t k
    · rcases k with k | k | k <;> rw [k] <;> decide
  have same : ∀ m, w5 m = true → m ≠ 7 → w4 m = true := by decide
  cases k : here R 7 with
  | true =>
    right; funext m; cases e : w5 m with
    | true => by_cases z : m = 7
              · rw [z]; exact k
              · exact there m (same m e z)
    | false => cases f : here R m with
      | false => rfl
      | true => rw [only m f] at e; exact absurd e (by decide)
  | false =>
    left; funext m; cases e : w4 m with
    | true => exact there m e
    | false => cases f : here R m with
      | false => rfl
      | true =>
        by_cases z : m = 7
        · rw [z, k] at f; exact absurd f (by decide)
        · rw [same m (only m f) z] at e; exact absurd e (by decide)
theorem law4 : ∀ u v, w4 u = true → w4 v = true → B u v = true → law w4 u v = true → (u = 2 ∧ v = 5) ∨ (u = 5 ∧ v = 2) := by decide
theorem law5 : ∀ u v, w5 u = true → w5 v = true → B u v = true → law w5 u v = true → (u = 2 ∨ u = 5 ∨ u = 7) ∧ (v = 2 ∨ v = 5 ∨ v = 7) := by decide
theorem law5' : ∀ u v, (u = 2 ∨ u = 5 ∨ u = 7) → (v = 2 ∨ v = 5 ∨ v = 7) → law w5 u v = true := by decide
theorem sums : ∀ u v : M, (u = 2 ∨ u = 5 ∨ u = 7) → (v = 2 ∨ v = 5 ∨ v = 7) → B u v = true → (add u v = 2 ∨ add u v = 5 ∨ add u v = 7) := by decide
theorem allowed_in {R : Rec} (h : Inv R) {u v : Thing} (al : Allowed R u v) : In (mean u) ∧ In (mean v) := by
  have hu := (here_iff R _).2 ⟨u, al.1, rfl⟩; have hv := (here_iff R _).2 ⟨v, al.2.1, rfl⟩
  have l := al.2.2.2.2
  rcases worlds h with e | e <;> rw [e] at hu hv l
  · rcases law4 _ _ hu hv al.2.2.1 l with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨Or.inl h1, Or.inr (Or.inl h2)⟩
    · exact ⟨Or.inr (Or.inl h1), Or.inl h2⟩
  · exact law5 _ _ hu hv al.2.2.1 l
theorem inv {R : Rec} (r : Reach R) : Inv R := by
  induction r with
  | start => exact ⟨fun _ h => h, fun _ h => Or.inl h⟩
  | @act R u v _ al ih =>
    have k := allowed_in ih al
    refine ⟨fun t h => List.mem_cons_of_mem _ (ih.1 t h), fun t h => ?_⟩
    rcases List.mem_cons.1 h with rfl | h
    · exact Or.inr ⟨⟨u, v, rfl, k⟩, sums _ _ k.1 k.2 al.2.2.1⟩
    · exact ih.2 t h
/-- **[a, b] is made in no run.** -/
theorem never_made : a ∈ S ∧ b ∈ S ∧ B (mean a) (mean b) = true ∧ ∀ R, Reach R → made a b ∉ R := by
  refine ⟨by decide, by decide, by decide, fun R r h => ?_⟩
  rcases (inv r).2 _ h with k | ⟨⟨u, v, e, k, _⟩, _⟩
  · exact absurd k (by decide)
  · injection e with e1 _; rw [← e1] at k; exact absurd k (by unfold In; decide)
/-- **What is permitted stays permitted.** -/
theorem kept {R : Rec} (r : Reach R) {u v : Thing} (al : Allowed R u v) {T : Rec} (t : Reach T) (sub : ∀ i ∈ R, i ∈ T) : law (here T) (mean u) (mean v) = true := by
  have k := allowed_in (inv r) al
  rcases worlds (inv t) with e | e
  · -- T has no b + c, so neither has R
    have l := al.2.2.2.2; have hu := (here_iff R _).2 ⟨u, al.1, rfl⟩; have hv := (here_iff R _).2 ⟨v, al.2.1, rfl⟩
    rcases worlds (inv r) with f | f
    · rw [e, ← f]; exact l
    · exfalso; have h7 : here R 7 = true := by rw [f]; decide
      obtain ⟨i, hi, m⟩ := (here_iff R 7).1 h7
      have := (here_iff T 7).2 ⟨i, sub i hi, m⟩; rw [e] at this; exact absurd this (by decide)
  · rw [e]; exact law5' _ _ k.1 k.2
/-- a longest thing among those that mean b, c or b + c -/
theorem longest : ∀ (R : Rec), (∃ t ∈ R, In (mean t)) → ∃ t ∈ R, In (mean t) ∧ ∀ u ∈ R, In (mean u) → sizeOf u ≤ sizeOf t
  | [], h => by obtain ⟨t, h, _⟩ := h; cases h
  | x :: R, h => by
    by_cases k : ∃ t ∈ R, In (mean t)
    · obtain ⟨t, ht, m, top⟩ := longest R k
      by_cases q : In (mean x) ∧ sizeOf t < sizeOf x
      · refine ⟨x, List.mem_cons_self _ _, q.1, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_refl _
        · exact Nat.le_of_lt (Nat.lt_of_le_of_lt (top u hu mu) q.2)
      · refine ⟨t, List.mem_cons_of_mem _ ht, m, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_of_not_lt fun z => q ⟨mu, z⟩
        · exact top u hu mu
    · obtain ⟨t, ht, m⟩ := h
      rcases List.mem_cons.1 ht with rfl | ht
      · refine ⟨t, List.mem_cons_self _ _, m, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_refl _
        · exact absurd ⟨u, hu, mu⟩ k
      · exact absurd ⟨t, ht, m⟩ k
/-- **There is always a next act,** and it makes something new. -/
theorem always_new {R : Rec} (r : Reach R) : ∃ u v, Allowed R u v := by
  have i := inv r
  obtain ⟨z, hz, mz, top⟩ := longest R ⟨b, i.1 b (by decide), Or.inl rfl⟩
  have bR := i.1 b (by decide); have cR := i.1 c (by decide)
  -- a partner that is there from the start
  obtain ⟨y, hy, my, bz⟩ : ∃ y ∈ R, In (mean y) ∧ B (mean z) (mean y) = true := by
    rcases mz with e | e | e
    · exact ⟨c, cR, Or.inr (Or.inl rfl), by rw [e]; decide⟩
    · exact ⟨b, bR, Or.inl rfl, by rw [e]; decide⟩
    · exact ⟨b, bR, Or.inl rfl, by rw [e]; decide⟩
  have new : made z y ∉ R := fun h => by
    have := top _ h (sums _ _ mz my bz); simp at this; omega
  refine ⟨z, y, hz, hy, bz, new, ?_⟩
  rcases worlds i with e | e
  · -- without b + c the longest thing is b or c itself
    have h7 : mean z ≠ 7 := fun k => by have := (here_iff R 7).2 ⟨z, hz, k⟩; rw [e] at this; exact absurd this (by decide)
    have y7 : mean y ≠ 7 := fun k => by have := (here_iff R 7).2 ⟨y, hy, k⟩; rw [e] at this; exact absurd this (by decide)
    have g : ∀ u v : M, (u = 2 ∨ u = 5 ∨ u = 7) → (v = 2 ∨ v = 5 ∨ v = 7) → u ≠ 7 → v ≠ 7 → B u v = true → law w4 u v = true := by decide
    rw [e]; exact g _ _ mz my h7 y7 bz
  · rw [e]; exact law5' _ _ mz my
/-- **With P2 it is enough.** If the answer looks at nothing beyond the two compared, that is, at whether they are other, then a law that acts in some
world where two are other permits every other pair in every world. -/
theorem only_the_pair (L : (M → Bool) → M → M → Bool) (f : Bool → Bool) (p2 : ∀ p u v, L p u v = f (B u v))
    (some : ∃ p u v, p u = true ∧ p v = true ∧ B u v = true ∧ L p u v = true) : ∀ p u v, B u v = true → L p u v = true := by
  obtain ⟨p, u, v, _, _, b, l⟩ := some
  have k := p2 p u v; rw [l, b] at k
  intro q x y h; rw [p2, h]; exact k.symm
theorem pair_turn : ∀ u v, B u v = true → turn (add u v) u = v ∧ turn (add u v) v = u ∧ u ≠ v := by decide
theorem B_self : ∀ u, B u u = false := by decide
/-- **With the demand, one thing more is enough: more things never take a comparison away.** Then a law that names nothing and acts in every world where
two are other permits every other pair that is there. -/
theorem kept_in_company (L : (M → Bool) → M → M → Bool) (names_nothing : ∀ a p u v, L (fun m => p (turn a m)) (turn a u) (turn a v) = L p u v)
    (demand : ∀ p, (∃ u v, p u = true ∧ p v = true ∧ B u v = true) → ∃ u v, p u = true ∧ p v = true ∧ B u v = true ∧ L p u v = true)
    (more : ∀ p q u v, (∀ m, p m = true → q m = true) → L p u v = true → L q u v = true) :
    ∀ p u v, p u = true → p v = true → B u v = true → L p u v = true := by
  intro p u v hu hv b
  obtain ⟨tu, tv, _⟩ := pair_turn u v b
  -- the world of u and v alone
  let q : M → Bool := fun m => m == u || m == v
  have q_iff : ∀ m, q m = true ↔ m = u ∨ m = v := fun m => by simp [q]
  have qq : (fun m => q (turn (add u v) m)) = q := by
    funext m; apply Bool.eq_iff_iff.2; rw [q_iff, q_iff]
    constructor
    · rintro (h | h)
      · right; rw [← turn_turn (add u v) m, h, tu]
      · left; rw [← turn_turn (add u v) m, h, tv]
    · rintro (h | h)
      · right; rw [h, tu]
      · left; rw [h, tv]
  have l : L q u v = true := by
    obtain ⟨x, y, hx, hy, bxy, l⟩ := demand q ⟨u, v, (q_iff u).2 (Or.inl rfl), (q_iff v).2 (Or.inr rfl), b⟩
    rcases (q_iff x).1 hx with rfl | rfl <;> rcases (q_iff y).1 hy with rfl | rfl
    · rw [B_self] at bxy; exact absurd bxy (by decide)
    · exact l
    · have k := names_nothing (add y x) q x y; rw [qq, tu, tv] at k; rw [k]; exact l
    · rw [B_self] at bxy; exact absurd bxy (by decide)
  exact more q p u v (fun m h => by rcases (q_iff m).1 h with rfl | rfl <;> assumption) l
/-- the law of this file breaks just that: alone, 1 and 2 are compared; with 5 and 8 there, they are not -/
theorem taken_away : law (fun m => m == 1 || m == 2) 1 2 = true ∧ law w4 1 2 = false := by decide
end EveryWorld
#print axioms EveryWorld.every_world
#print axioms EveryWorld.nameless
#print axioms EveryWorld.never_made
#print axioms EveryWorld.kept
#print axioms EveryWorld.always_new
#print axioms EveryWorld.only_the_pair
#print axioms EveryWorld.kept_in_company
#print axioms EveryWorld.taken_away
