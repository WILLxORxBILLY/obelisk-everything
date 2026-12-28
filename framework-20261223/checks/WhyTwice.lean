/-! # Why twice. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The bare register has one pair, x and y (step 60). The first firing makes two things, t = [x, y] and s = [y, x], with one meaning x + y (step 96). A reader is an
item, so its answers add up over fusion (F3, F8), and it is known by its four answers: on x, y, t, s. The old readers are those that answer t and s as
they answer x + y. A new reader discloses a thing when it answers it otherwise (step 59). -/
namespace WhyTwice
/-- the answers of a reader on x, y, t, s -/
structure R where
  x : Bool
  y : Bool
  t : Bool
  s : Bool
deriving DecidableEq
def add (a b : R) : R := ⟨xor a.x b.x, xor a.y b.y, xor a.t b.t, xor a.s b.s⟩
/-- a reader of the old frame: t and s mean x + y -/
def old (a : R) : Prop := a.t = xor a.x a.y ∧ a.s = xor a.x a.y
/-- the same reader with the order of the two makers turned round: x and y stay, [x, y] and [y, x] change places -/
def turned (a : R) : R := ⟨a.x, a.y, a.s, a.t⟩
def tells (a : R) : Prop := a.t ≠ a.s
/-- which of the two things a reader discloses -/
def disclosesT (a : R) : Bool := a.t != xor a.x a.y
def disclosesS (a : R) : Bool := a.s != xor a.x a.y
/-- **1. A reader that tells the two things apart discloses exactly one of them, and the reader turned round discloses the other.** So reading with one of them
alone singles out an order. -/
theorem tells_one (a : R) (h : tells a) : (disclosesT a != disclosesS a) = true ∧ disclosesT (turned a) = disclosesS a ∧ disclosesS (turned a) = disclosesT a := by
  obtain ⟨x, y, t, s⟩ := a
  revert h; cases x <;> cases y <;> cases t <;> cases s <;> simp [tells, disclosesT, disclosesS, turned]
/-- A view: readings that can be fused, the old ones among them. -/
structure View where
  has : R → Prop
  olds : ∀ a, old a → has a
  adds : ∀ a b, has a → has b → has (add a b)
/-- **2. Forced.** A view that tells the two things apart, and that singles out no order, has every reading of the four things: each of t and s is disclosed,
separately. -/
theorem no_order_reads_both (W : View) (even : ∀ a, W.has a → W.has (turned a)) (a : R) (ha : W.has a) (h : tells a) : ∀ b, W.has b := by
  have one : ∀ p q : Bool, W.has ⟨p, q, xor p q, xor p q⟩ := fun p q => W.olds _ ⟨rfl, rfl⟩
  have k := even a ha
  -- a reader that answers only t, and one that answers only s
  have both : W.has ⟨false, false, true, false⟩ ∧ W.has ⟨false, false, false, true⟩ := by
    obtain ⟨x, y, t, s⟩ := a
    have o := one x y
    have u := W.adds _ _ ha o
    have v := W.adds _ _ k o
    revert u v h; simp only [add, turned, tells]
    cases x <;> cases y <;> cases t <;> cases s <;> simp <;> intro u v <;> first | exact ⟨u, v⟩ | exact ⟨v, u⟩
  rintro ⟨x, y, t, s⟩
  have o := one x y
  have pt := W.adds _ _ o both.1
  have ps := W.adds _ _ o both.2
  have pp := W.adds _ _ pt both.2
  revert o pt ps pp; simp only [add]
  cases x <;> cases y <;> cases t <;> cases s <;> simp <;> intros <;> assumption
/-- the same reader with the names x and y swapped: it answers y as it answered x, and [y, x] as it answered [x, y] -/
def swapped (a : R) : R := ⟨a.y, a.x, a.s, a.t⟩
/-- **2b. The same from the names alone.** A view that tells the two things apart, and that does not depend on which start item is called x, has every reading. -/
theorem no_name_reads_both (W : View) (even : ∀ a, W.has a → W.has (swapped a)) (a : R) (ha : W.has a) (h : tells a) : ∀ b, W.has b := by
  have k := even a ha
  have u := W.adds _ _ ha (W.olds ⟨a.x, a.y, xor a.x a.y, xor a.x a.y⟩ ⟨rfl, rfl⟩)
  have v := W.adds _ _ k (W.olds ⟨a.y, a.x, xor a.y a.x, xor a.y a.x⟩ ⟨rfl, rfl⟩)
  have w : ∀ c, W.has c → W.has (turned c) := by
    -- both one-thing readers are in the view, so turning any reader round stays in it
    have both : W.has ⟨false, false, true, false⟩ ∧ W.has ⟨false, false, false, true⟩ := by
      obtain ⟨x, y, t, s⟩ := a
      revert u v h; simp only [add, swapped, tells]
      cases x <;> cases y <;> cases t <;> cases s <;> simp <;> intro u v <;> first | exact ⟨u, v⟩ | exact ⟨v, u⟩
    intro c hc
    by_cases e : c.t = c.s
    · have : turned c = c := by obtain ⟨x, y, t, s⟩ := c; simp only [turned]; simp only at e; rw [e]
      rw [this]; exact hc
    · have p := W.adds _ _ (W.adds _ _ hc both.1) both.2
      have : add (add c ⟨false, false, true, false⟩) ⟨false, false, false, true⟩ = turned c := by
        obtain ⟨x, y, t, s⟩ := c; revert e; cases x <;> cases y <;> cases t <;> cases s <;> simp [add, turned]
      rw [← this]; exact p
  exact no_order_reads_both W w a ha h
/-- **3. Two, and not fewer.** With the old readers alone, or with the one reader "is it made?" beside them, which is the same turned round, the two things are not
told apart. With one reader that tells them apart, there is a reading missing: the same one turned round. -/
theorem fewer_do_not (a : R) (h : tells a) : (∀ b, old b → ¬ tells b) ∧ (∀ b, old b → ¬ tells (add b ⟨false, false, true, true⟩)) ∧
    ¬ old (turned a) ∧ ¬ old (add a (turned a)) := by
  refine ⟨fun b o t => t (o.1.trans o.2.symm), fun b o t => t (by show xor b.t true = xor b.s true; rw [o.1, o.2]), ?_, ?_⟩
  · obtain ⟨x, y, t, s⟩ := a; revert h; cases x <;> cases y <;> cases t <;> cases s <;> simp [tells, old, turned]
  · obtain ⟨x, y, t, s⟩ := a; revert h; cases x <;> cases y <;> cases t <;> cases s <;> simp [tells, old, turned, add]
/-! ## Deeper: every made thing disclosed. From x and y, a, a, c things mean x, y, x + y (step 58). -/
def things : Nat → Nat × Nat
  | 0 => (1, 0)
  | n + 1 => (1 + 2 * ((things n).1 * (things n).2), 2 * ((things n).1 * (things n).1))
/-- made things at most n + 1 deep: ordered other pairs of things at most n deep. They come in twos, [u, v] and [v, u]. -/
def made : Nat → Nat
  | 0 => 0
  | n + 1 => 2 * ((things n).1 * (things n).1 + 2 * ((things n).1 * (things n).2))
theorem made_is_all_but_two (n : Nat) : 2 * (things n).1 + (things n).2 = 2 + made n := by
  cases n with
  | zero => rfl
  | succ n => simp only [things, made]; omega
/-- **4. At every depth the number of disclosures is even.** So by step 98 the frame is one of bare pairs only, `1 + made n` of them: 1, 3, 11, 91, 5083. -/
theorem always_even (n : Nat) : made n % 2 = 0 := by cases n <;> simp [made]
theorem how_many : [1 + made 0, 1 + made 1, 1 + made 2, 1 + made 3, 1 + made 4] = [1, 3, 11, 91, 5083] := by decide
end WhyTwice
#print axioms WhyTwice.tells_one
#print axioms WhyTwice.no_order_reads_both
#print axioms WhyTwice.no_name_reads_both
#print axioms WhyTwice.fewer_do_not
#print axioms WhyTwice.made_is_all_but_two
#print axioms WhyTwice.always_even
#print axioms WhyTwice.how_many
