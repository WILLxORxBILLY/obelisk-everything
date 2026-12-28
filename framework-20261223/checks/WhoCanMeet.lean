/-! # Who can meet? Why bare pairs meet in threes. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
No "place" and no "edge" is used. A bare pair is F5's charge plane: neither, x, j, y, where the last three are alike, so all three are charged
(step 23). An item is its meaning on each pair. r = how many pairs. Different pairs are silent to each other. -/
namespace WhoCanMeet
inductive M | n | x | j | y deriving DecidableEq
/-- fusion on one pair (F5) -/
def fuse : M → M → M
  | .n, b => b
  | a, .n => a
  | .x, .x => .n | .j, .j => .n | .y, .y => .n
  | .x, .j => .y | .j, .x => .y | .x, .y => .j | .y, .x => .j | .j, .y => .x | .y, .j => .x
/-- other on one pair -/
def ot (a b : M) : Bool := a != .n && b != .n && a != b
def Item := Nat → M
def add (u v : Item) : Item := fun k => fuse (u k) (v k)
def B : Nat → Item → Item → Bool
  | 0, _, _ => false
  | r + 1, u, v => xor (B r u v) (ot (u r) (v r))
/-- the charge: on how many pairs the item is not neither, by twos -/
def q : Nat → Item → Bool
  | 0, _ => false
  | r + 1, u => xor (q r u) (u r != .n)
/-- on how many pairs the item is not neither -/
def on : Nat → Item → Nat
  | 0, _ => 0
  | r + 1, u => on r u + (if u r = .n then 0 else 1)
theorem one_pair (a b : M) : (fuse a b != .n) = xor (xor (a != .n) (b != .n)) (ot a b) := by cases a <;> cases b <;> rfl
/-- charge and comparison belong together (step 23) -/
theorem charge_adds (r : Nat) (u v : Item) : q r (add u v) = xor (xor (q r u) (q r v)) (B r u v) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    simp only [q, B, ih, add, one_pair]
    cases q r u <;> cases q r v <;> cases B r u v <;> cases (u r != .n) <;> cases (v r != .n) <;> cases ot (u r) (v r) <;> rfl
theorem charge_is_odd (r : Nat) (u : Item) : q r u = decide (on r u % 2 = 1) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    simp only [q, on, ih]
    by_cases h : u r = .n
    · simp [h]
    · have e : (u r != M.n) = true := by simp [h]
      rw [e]; simp only [h, if_false]
      by_cases k : on r u % 2 = 1
      · have : ¬ (on r u + 1) % 2 = 1 := by omega
        simp [k, this]
      · have : (on r u + 1) % 2 = 1 := by omega
        simp [k, this]
/-- **1. A charged item is on one pair, or on three or more. Never on two.** -/
theorem never_two (r : Nat) (u : Item) (c : q r u = true) : on r u = 1 ∨ 3 ≤ on r u := by
  rw [charge_is_odd] at c; have := of_decide_eq_true c; omega

/-! ## Firing (steps 51 to 54, 61, 83) -/
inductive Made (r : Nat) (S : Item → Prop) : Item → Prop
  | start (u : Item) : S u → Made r S u
  | fire (u v : Item) : Made r S u → Made r S v → B r u v = true → Made r S (add u v)
/-- from a charged start only charged items are made (step 61) -/
theorem made_is_charged (r : Nat) (S : Item → Prop) (h : ∀ u, S u → q r u = true) (u : Item) (m : Made r S u) : q r u = true := by
  induction m with
  | start u s => exact h u s
  | fire u v _ _ b iu iv => rw [charge_adds, iu, iv, b]; rfl
/-- u is on pair k and on no other -/
def Only (r : Nat) (u : Item) (k : Nat) : Prop := k < r ∧ u k ≠ .n ∧ ∀ i, i < r → i ≠ k → u i = .n
theorem on_zero (r : Nat) (u : Item) (h : on r u = 0) : ∀ i, i < r → u i = .n := by
  induction r with
  | zero => intro i l; omega
  | succ r ih =>
    simp only [on] at h
    by_cases k : u r = .n
    · simp only [k, if_true] at h
      intro i l; by_cases e : i = r
      · rw [e]; exact k
      · exact ih (by omega) i (by omega)
    · simp only [k, if_false] at h; omega
theorem on_one (r : Nat) (u : Item) (h : on r u = 1) : ∃ k, Only r u k := by
  induction r with
  | zero => simp [on] at h
  | succ r ih =>
    simp only [on] at h
    by_cases k : u r = .n
    · simp only [k, if_true] at h
      obtain ⟨l, a, b, c⟩ := ih (by omega)
      refine ⟨l, by omega, b, fun i hi e => ?_⟩
      by_cases f : i = r
      · rw [f]; exact k
      · exact c i (by omega) e
    · simp only [k, if_false] at h
      exact ⟨r, by omega, k, fun i hi e => on_zero r u (by omega) i (by omega)⟩
theorem silent_apart (r : Nat) (u v : Item) (k l : Nat) (hu : Only r u k) (hv : Only r v l) (ne : k ≠ l) : B r u v = false := by
  have g : ∀ m, m ≤ r → B m u v = false := by
    intro m; induction m with
    | zero => intro _; rfl
    | succ m ih =>
      intro lm; simp only [B, ih (by omega), Bool.false_xor]
      by_cases e : m = k
      · have : v m = .n := hv.2.2 m (by omega) (by omega)
        simp [ot, this]
      · have : u m = .n := hu.2.2 m (by omega) e
        simp [ot, this]
  exact g r (Nat.le_refl r)
/-- **2. Bare pairs do not meet in twos.** Let the start be charged, and let no start item be on three pairs or more. Then every item ever made is on
one pair only, and two made items that are other are on the same pair. So no firing ever crosses from one pair to another. -/
theorem no_meeting_below_three (r : Nat) (S : Item → Prop) (c : ∀ u, S u → q r u = true) (small : ∀ u, S u → on r u < 3) :
    (∀ u, Made r S u → ∃ k, Only r u k) ∧
    ∀ u v k l, Made r S u → Made r S v → Only r u k → Only r v l → B r u v = true → k = l := by
  have cross : ∀ (u v : Item) (k l : Nat), Only r u k → Only r v l → B r u v = true → k = l := by
    intro u v k l hu hv b
    by_cases e : k = l
    · exact e
    · rw [silent_apart r u v k l hu hv e] at b; cases b
  refine ⟨fun u m => ?_, fun u v k l _ _ hu hv b => cross u v k l hu hv b⟩
  induction m with
  | start u s =>
    rcases never_two r u (c u s) with h | h
    · exact on_one r u h
    · have := small u s; omega
  | fire u v mu mv b iu iv =>
    obtain ⟨k, hu⟩ := iu; obtain ⟨l, hv⟩ := iv
    have e := cross u v k l hu hv b; subst e
    have ch := made_is_charged r S c _ (Made.fire u v mu mv b)
    have away : ∀ i, i < r → i ≠ k → add u v i = .n := fun i hi ne => by
      show fuse (u i) (v i) = .n; rw [hu.2.2 i hi ne, hv.2.2 i hi ne]; rfl
    refine ⟨k, hu.1, fun z => ?_, away⟩
    have all : ∀ i, i < r → add u v i = .n := fun i hi => by
      by_cases e : i = k
      · rw [e]; exact z
      · exact away i hi e
    have zero : ∀ m, m ≤ r → q m (add u v) = false := by
      intro m; induction m with
      | zero => intro _; rfl
      | succ m ih => intro lm; simp [q, ih (by omega), all m (by omega)]
    rw [zero r (Nat.le_refl r)] at ch; cases ch
/-- **3. So if anything on two different bare pairs is ever linked, some start item is on three pairs or more, and there are three pairs or more.** -/
theorem meeting_needs_three (r : Nat) (S : Item → Prop) (c : ∀ u, S u → q r u = true) (u v : Item) (k l : Nat) (mu : Made r S u) (mv : Made r S v)
    (hu : u k ≠ .n) (hv : v l ≠ .n) (lk : k < r) (ll : l < r) (ne : k ≠ l) (b : B r u v = true) : ∃ w, S w ∧ 3 ≤ on r w := by
  by_cases h : ∃ w, S w ∧ 3 ≤ on r w
  · exact h
  · have small : ∀ w, S w → on r w < 3 := fun w s => by
      by_cases g : on r w < 3
      · exact g
      · exact absurd ⟨w, s, by omega⟩ h
    obtain ⟨one, same⟩ := no_meeting_below_three r S c small
    obtain ⟨a, ha⟩ := one u mu; obtain ⟨d, hd⟩ := one v mv
    have ea : a = k := by
      by_cases e : k = a
      · exact e.symm
      · exact absurd (ha.2.2 k lk e) hu
    have ed : d = l := by
      by_cases e : l = d
      · exact e.symm
      · exact absurd (hd.2.2 l ll e) hv
    exact absurd (same u v a d mu mv ha hd b) (by rw [ea, ed]; exact ne)
theorem on_le (r : Nat) (u : Item) : on r u ≤ r := by
  induction r with
  | zero => exact Nat.le_refl _
  | succ r ih => simp only [on]; split <;> omega

/-! ## The general rule, for any two parts that are silent to each other -/
/-- **4. A charged item can join two silent parts exactly when one of the parts has an uncharged meaning besides neither.** Parts of any kind:
q1, q2 are their charges, z1, z2 their neither. Charge adds over silent parts. -/
theorem joining_rule {V W : Type} (q1 : V → Bool) (q2 : W → Bool) (z1 : V) (z2 : W) (c1 : ∃ u, u ≠ z1 ∧ q1 u = true) (c2 : ∃ w, w ≠ z2 ∧ q2 w = true) :
    (∃ u w, u ≠ z1 ∧ w ≠ z2 ∧ xor (q1 u) (q2 w) = true) ↔ (∃ u, u ≠ z1 ∧ q1 u = false) ∨ ∃ w, w ≠ z2 ∧ q2 w = false := by
  constructor
  · rintro ⟨u, w, hu, hw, e⟩
    cases a : q1 u
    · exact Or.inl ⟨u, hu, a⟩
    · cases b : q2 w
      · exact Or.inr ⟨w, hw, b⟩
      · rw [a, b] at e; cases e
  · rintro (⟨u, hu, a⟩ | ⟨w, hw, a⟩)
    · obtain ⟨w, hw, b⟩ := c2; exact ⟨u, w, hu, hw, by rw [a, b]; rfl⟩
    · obtain ⟨u, hu, b⟩ := c1; exact ⟨u, w, hu, hw, by rw [a, b]; rfl⟩
/-- a bare pair has no such meaning; three alike meanings must all be charged -/
theorem bare_pair : (∀ m : M, m ≠ .n → (m != .n) = true) ∧
    ∀ f : M → Bool, (∀ a b, f (fuse a b) = xor (xor (f a) (f b)) (ot a b)) → f .x = f .j → f .j = f .y → ∀ m, f m = (m != .n) := by
  refine ⟨by intro m h; simp [h], fun f h a b m => ?_⟩
  have n1 : f .n = false := by
    have t : f .n = xor (xor (f .n) (f .n)) false := h .n .n
    cases e : f .n
    · rfl
    · rw [e] at t; cases t
  have y1 : f .y = true := by
    have t : f .y = xor (xor (f .x) (f .j)) true := h .x .j
    rw [a] at t; rw [t]; cases f .j <;> rfl
  have j1 : f .j = true := b.trans y1
  have x1 : f .x = true := a.trans j1
  cases m
  · rw [n1]; rfl
  · rw [x1]; rfl
  · rw [j1]; rfl
  · rw [y1]; rfl

/-! ## Nets (`related/ELLIS-net.md`, section 1: "Let each edge be a charge plane (F8), and let each place be a charged profile on three edges") -/
/-- the item with one meaning x on each of the edges p that meet at a place -/
def placeOn (p : Nat → Bool) : Item := fun k => if p k then .x else .n
/-- **5. The edges at a place are the pairs that the place is on.** So if the place is charged their number is odd: one, or three or more. -/
theorem edges_at_a_place (r : Nat) (p : Nat → Bool) :
    on r (placeOn p) = ((List.range r).filter p).length ∧
    (q r (placeOn p) = true → ((List.range r).filter p).length = 1 ∨ 3 ≤ ((List.range r).filter p).length) := by
  have h : on r (placeOn p) = ((List.range r).filter p).length := by
    induction r with
    | zero => rfl
    | succ r ih =>
      rw [List.range_succ, List.filter_append, List.length_append, ← ih]
      simp only [on]
      by_cases e : p r = true <;> simp [placeOn, e]
  exact ⟨h, fun c => by rw [← h]; exact never_two r _ c⟩

/-! ## Why the joining item must be charged, once the order sign is kept -/
/-- **6. On signed words, an item made of two silent charged words does not square to the sign.** So by step 64 (`charged_word_squares_to_the_sign`:
a word whose turn carries x to t·x and keeps the square of x squares to the sign) it cannot act. e is the sign, 1 the empty word. -/
theorem two_charged_words_cannot_act {G : Type} (mul : G → G → G) (one e : G) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (ee : mul e e = one) (ne : e ≠ one) (a b : G) (ha : mul a a = e) (hb : mul b b = e) (silent : mul a b = mul b a) :
    mul (mul a b) (mul a b) = one ∧ mul (mul a b) (mul a b) ≠ e := by
  have h : mul (mul a b) (mul a b) = one := by
    rw [assoc a b, ← assoc b a b, ← silent, assoc a b b, hb, ← assoc a a e, ha, ee]
  exact ⟨h, by rw [h]; exact fun x => ne x.symm⟩
/-- three such words, silent to each other, do square to the sign -/
theorem three_can {G : Type} (mul : G → G → G) (one e : G) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (left : ∀ a, mul one a = a)
    (ee : mul e e = one) (a b c : G) (ha : mul a a = e) (hb : mul b b = e) (hc : mul c c = e) (ab : mul a b = mul b a)
    (ac : mul a c = mul c a) (bc : mul b c = mul c b) : mul (mul (mul a b) c) (mul (mul a b) c) = e := by
  have h : mul (mul a b) (mul a b) = one := by rw [assoc a b, ← assoc b a b, ← ab, assoc a b b, hb, ← assoc a a e, ha, ee]
  have k : mul c (mul a b) = mul (mul a b) c := by rw [← assoc, ← ac, assoc, ← bc, ← assoc]
  rw [assoc (mul a b) c, ← assoc c (mul a b) c, k, assoc (mul a b) c c, hc, ← assoc, h, left]

/-- **It can act together with an i,** a word that swaps freely with it and squares to the sign: then the two together square to the sign. -/
theorem with_an_i {G : Type} (mul : G → G → G) (one e : G) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (right : ∀ a, mul a one = a)
    (i w : G) (hi : mul i i = e) (hw : mul w w = one) (free : mul i w = mul w i) : mul (mul i w) (mul i w) = e := by
  rw [assoc i w, ← assoc w i w, ← free, assoc i w w, hw, right, hi]
/-- what is silent to a whole bare pair is neither there -/
theorem silent_to_a_pair (a : M) (h : ∀ b, ot a b = false) : a = .n := by
  have hx := h .x; have hj := h .j
  cases a
  · rfl
  · cases hj
  · cases hx
  · cases hx
/-- **But an i that is an item of the frame is on a third pair:** it is charged, and it is silent to all of the first two. -/
theorem an_i_is_on_a_third_pair (r : Nat) (c : Item) (h : q r c = true) (k l : Nat) (ck : c k = .n) (cl : c l = .n) :
    ∃ m, m < r ∧ m ≠ k ∧ m ≠ l ∧ c m ≠ .n := by
  by_cases g : ∃ m, m < r ∧ c m ≠ .n
  · obtain ⟨m, lm, hm⟩ := g
    exact ⟨m, lm, fun e => hm (e ▸ ck), fun e => hm (e ▸ cl), hm⟩
  · have zero : ∀ n, n ≤ r → q n c = false := by
      intro n; induction n with
      | zero => intro _; rfl
      | succ n ih =>
        intro ln
        have : c n = .n := by
          by_cases e : c n = .n
          · exact e
          · exact absurd ⟨n, by omega, e⟩ g
        simp [q, ih (by omega), this]
    rw [zero r (Nat.le_refl r)] at h; cases h

/-! ## Places: the two readings of step 91 hold the same record -/
/-- **7. A comparison with a fused place is the fused comparison.** So the row over the start's places gives the row over all of them, for free. -/
theorem fused_place (r : Nat) (e u v : Item) : B r e (add u v) = xor (B r e u) (B r e v) := by
  have one : ∀ a b c : M, ot a (fuse b c) = xor (ot a b) (ot a c) := by intro a b c; cases a <;> cases b <;> cases c <;> rfl
  induction r with
  | zero => rfl
  | succ r ih => simp only [B, ih, add, one]; cases B r e u <;> cases B r e v <;> cases ot (e r) (u r) <;> cases ot (e r) (v r) <;> rfl
end WhoCanMeet
#print axioms WhoCanMeet.never_two
#print axioms WhoCanMeet.made_is_charged
#print axioms WhoCanMeet.no_meeting_below_three
#print axioms WhoCanMeet.meeting_needs_three
#print axioms WhoCanMeet.joining_rule
#print axioms WhoCanMeet.bare_pair
#print axioms WhoCanMeet.edges_at_a_place
#print axioms WhoCanMeet.two_charged_words_cannot_act
#print axioms WhoCanMeet.three_can
#print axioms WhoCanMeet.with_an_i
#print axioms WhoCanMeet.silent_to_a_pair
#print axioms WhoCanMeet.an_i_is_on_a_third_pair
#print axioms WhoCanMeet.fused_place
