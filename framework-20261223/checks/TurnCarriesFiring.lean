/-! # The turn carries firing to firing. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 106 left one question: may a rule that singles out nothing read a bit that is not the order of the makers, one that is the same for [u, v] and [v, u]?
Yes, when some member is silent and uncharged. The smallest case is here. And one more demand, that the turn carries firing to firing (F18), rules it out.
The frame and its words are copied from OrderEverywhere.lean. -/
namespace TurnCarriesFiring
/-- a frame with its charge (steps 23, 61) -/
structure Frame where
  V : Type
  add : V → V → V
  B : V → V → Bool
  q : V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
variable (W : Frame)
/-- the turn by a: what is other to a gets a added (F18) -/
def turn (a v : W.V) : W.V := if W.B v a then W.add v a else v
/-- what a function c of the meaning adds to a rule. It only changes, meaning by meaning, which of the two answers is called "+". -/
def names (c : W.V → Bool) (p r : W.V) : Bool := xor (xor (c p) (c r)) (c (W.add p r))
/-- a rule on two charged meanings that fire, first maker first, that singles out nothing: every turn by a charged item gives the same rule, up to names -/
def SinglesNone (b : W.V → W.V → Bool) : Prop :=
  ∀ a, W.q a = true → ∃ c : W.V → Bool, ∀ p r, W.q p = true → W.q r = true → W.B p r = true →
    b (turn W a p) (turn W a r) = xor (b p r) (names W c p r)
/-- does the rule tell [u, v] from [v, u], for u and v that mean p and r? -/
def tells (b : W.V → W.V → Bool) (p r : W.V) : Bool := xor (b p r) (b r p)
theorem names_symm (c : W.V → Bool) (p r : W.V) : names W c p r = names W c r p := by
  unfold names; rw [W.comm p r]; cases c p <;> cases c r <;> rfl
/-! ## 1. Such a bit belongs to the charge plane -/
/-- **1.** Let a rule single out nothing, and be the same for [u, v] and [v, u]. Then it has one bit for each charge plane: b(p, r) = b(p, p + r). -/
theorem one_bit_for_each_plane (b : W.V → W.V → Bool) (h : SinglesNone W b) (s : ∀ p r, b p r = b r p) (p r : W.V) (qp : W.q p = true) (qr : W.q r = true)
    (o : W.B p r = true) : b p (W.add p r) = b p r := by
  obtain ⟨c, hc⟩ := h p qp
  have q3 : W.q (W.add p r) = true := by rw [W.charge, qp, qr, o]; rfl
  have tp : turn W p p = p := by unfold turn; rw [W.Bself]; rfl
  have tr : turn W p r = W.add p r := by unfold turn; rw [W.Bsymm, o]; exact W.comm r p
  have t3 : turn W p (W.add p r) = r := by
    unfold turn; rw [W.Badd, W.Bself, W.Bsymm r p, o]
    show W.add (W.add p r) p = r
    rw [W.comm p r, W.back]
  have o3 : W.B r (W.add p r) = true := by rw [W.Bsymm, W.Badd, W.Bself, o]; rfl
  have e1 := hc r (W.add p r) qr q3 o3
  have e2 := hc p r qp qr o
  rw [tr, t3, s (W.add p r) r] at e1; rw [tp, tr] at e2
  have back2 : W.add r (W.add p r) = p := by rw [W.comm r, W.back]
  have n : names W c p r = names W c r (W.add p r) := by
    unfold names; rw [back2]; cases c p <;> cases c r <;> cases c (W.add p r) <;> rfl
  rw [e2, n]; revert e1
  cases b r (W.add p r) <;> cases b p r <;> cases names W c r (W.add p r) <;> simp
/-! ## 2. The turn carries firing to firing -/
/-- The names that a turn by a brings are not free: a turn is itself a firing. What is other to a gets the bit b(v, a), and what is silent gets none. -/
def Carries (b : W.V → W.V → Bool) : Prop :=
  ∀ a p r, W.q a = true → W.q p = true → W.q r = true → W.B p r = true →
    b (turn W a p) (turn W a r) = xor (b p r) (names W (fun v => W.B v a && b v a) p r)
theorem carries_singles_none (b : W.V → W.V → Bool) (h : Carries W b) : SinglesNone W b :=
  fun a qa => ⟨_, fun p r qp qr o => h a p r qa qp qr o⟩
/-- **2. What it says of things.** p, r and a charged, each other to the other two. Whatever the answers e, f, g on the makers u, v and on a are,
[[u, a], [v, a]] is answered as [u, v]. -/
theorem both_makers_turned (b : W.V → W.V → Bool) (h : Carries W b) (a p r : W.V) (qa : W.q a = true) (qp : W.q p = true) (qr : W.q r = true)
    (o : W.B p r = true) (op : W.B p a = true) (or' : W.B r a = true) (e f g : Bool) :
    xor (xor (xor (xor e g) (b p a)) (xor (xor f g) (b r a))) (b (W.add p a) (W.add r a)) = xor (xor e f) (b p r) := by
  have t := h a p r qa qp qr o
  have tp : turn W a p = W.add p a := by unfold turn; rw [op]; rfl
  have tr : turn W a r = W.add r a := by unfold turn; rw [or']; rfl
  have n : names W (fun v => W.B v a && b v a) p r = xor (b p a) (b r a) := by
    show xor (xor (W.B p a && b p a) (W.B r a && b r a)) (W.B (W.add p r) a && b (W.add p r) a) = _
    rw [W.Badd, op, or']; cases b p a <;> cases b r a <;> rfl
  rw [tp, tr, n] at t; rw [t]
  cases b p a <;> cases b r a <;> cases b p r <;> cases e <;> cases f <;> cases g <;> rfl
/-- **3. The sign carries, in every frame** (β as in OrderEverywhere.the_sign_is_one) -/
theorem the_sign_carries (β : W.V → W.V → Bool) (l : ∀ x y w, β (W.add x y) w = xor (β x w) (β y w)) (r : ∀ x y w, β w (W.add x y) = xor (β w x) (β w y))
    (cmp : ∀ x y, xor (β x y) (β y x) = W.B x y) (sq : ∀ x, β x x = W.q x) : Carries W β := by
  intro a p s qa _ _ _
  have c1 := cmp a s; have c2 := sq a; rw [qa] at c2; rw [W.Bsymm a s] at c1
  have key : ∀ P R u v m n : Bool, xor m n = R →
      (match P, R with
        | true, true => xor (xor u v) (xor m true)
        | true, false => xor u m
        | false, true => xor u v
        | false, false => u) = xor u (xor (xor (P && v) (R && n)) (xor P R && xor v n)) := by decide
  have k := key (W.B p a) (W.B s a) (β p s) (β p a) (β a s) (β s a) c1
  show β (turn W a p) (turn W a s) = xor (β p s) (xor (xor (W.B p a && β p a) (W.B s a && β s a)) (W.B (W.add p s) a && β (W.add p s) a))
  rw [W.Badd, l p s a, ← k]; unfold turn
  cases W.B p a <;> cases W.B s a
  · rfl
  · exact r _ _ _
  · exact l _ _ _
  · show β (W.add p a) (W.add s a) = _
    rw [l, r, r, c2]
/-- **4.** The sum of two rules that carry is one that carries. So what a rule reads beside the sign can be looked at alone. -/
theorem sum_carries (b d : W.V → W.V → Bool) (h : Carries W b) (k : Carries W d) : Carries W fun p r => xor (b p r) (d p r) := by
  intro a p r qa qp qr o
  have e := h a p r qa qp qr o; have f := k a p r qa qp qr o
  have dist : ∀ P m n : Bool, (P && xor m n) = xor (P && m) (P && n) := by decide
  have shuffle : ∀ m n i j k i' j' k' : Bool, xor (xor m (xor (xor i j) k)) (xor n (xor (xor i' j') k')) =
      xor (xor m n) (xor (xor (xor i i') (xor j j')) (xor k k')) := by decide
  show xor (b (turn W a p) (turn W a r)) (d (turn W a p) (turn W a r)) = xor (xor (b p r) (d p r))
    (xor (xor (W.B p a && xor (b p a) (d p a)) (W.B r a && xor (b r a) (d r a))) (W.B (W.add p r) a && xor (b (W.add p r) a) (d (W.add p r) a)))
  rw [e, f, dist, dist, dist]; exact shuffle _ _ _ _ _ _ _ _
/-! ## 3. The smallest frame with one more bit: three start items x, y, z, each other to the other two -/
abbrev V3 := Bool × Bool × Bool
def add3 (v w : V3) : V3 := (xor v.1 w.1, xor v.2.1 w.2.1, xor v.2.2 w.2.2)
def B3 (v w : V3) : Bool := xor (xor (v.1 && xor w.2.1 w.2.2) (v.2.1 && xor w.1 w.2.2)) (v.2.2 && xor w.1 w.2.1)
def q3 (v : V3) : Bool := xor (xor (xor v.1 v.2.1) v.2.2) (xor (xor (v.1 && v.2.1) (v.1 && v.2.2)) (v.2.1 && v.2.2))
def three : Frame where
  V := V3
  add := add3
  B := B3
  q := q3
  assoc := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩ ⟨g, h, i⟩; simp only [add3, Bool.xor_assoc]
  comm := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩; simp only [add3, Bool.xor_comm]
  back := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩; simp only [add3, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
  Bsymm := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  Badd := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩ ⟨g, h, i⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;> cases i <;> rfl
  Bself := by rintro ⟨a, b, c⟩; cases a <;> cases b <;> cases c <;> rfl
  charge := by rintro ⟨a, b, c⟩ ⟨d, e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
def x3 : V3 := (true, false, false)
def y3 : V3 := (false, true, false)
def z3 : V3 := (false, false, true)
/-- x + y + z -/
def u3 : V3 := (true, true, true)
/-- it is silent to all, uncharged, and not neither -/
theorem u_is_silent : (∀ v, B3 v u3 = false) ∧ q3 u3 = false ∧ u3 ≠ (false, false, false) := by
  refine ⟨?_, rfl, by decide⟩; rintro ⟨a, b, c⟩; cases a <;> cases b <;> cases c <;> rfl
/-- is v the meaning of a fusion of just two of the three? -/
def two (v : V3) : Bool := decide (v = add3 x3 y3) || decide (v = add3 x3 z3) || decide (v = add3 y3 z3)
/-- the rule: one bit on the plane of x + y, x + z, y + z, and none on the other three planes -/
def extra (p r : V3) : Bool := two p && two r
/-- the names that a turn by a brings: one bit at a + u, when a is x, y or z -/
def pointAt (a v : V3) : Bool := (decide (a = x3) || decide (a = y3) || decide (a = z3)) && decide (v = add3 a u3)
/-- **5. It singles out nothing, and tells no order.** -/
theorem extra_singles_none : SinglesNone three extra ∧ ∀ p r, extra p r = extra r p := by
  refine ⟨fun a qa => ⟨pointAt a, ?_⟩, fun p r => Bool.and_comm _ _⟩
  intro p r
  show q3 p = true → q3 r = true → B3 p r = true → _
  obtain ⟨p1, p2, p3⟩ := p; obtain ⟨r1, r2, r3⟩ := r; obtain ⟨a1, a2, a3⟩ := a
  cases p1 <;> cases p2 <;> cases p3 <;> first | exact fun h => absurd h (by decide) | skip
  all_goals (cases r1 <;> cases r2 <;> cases r3 <;> first | exact fun _ h => absurd h (by decide) | exact fun _ _ h => absurd h (by decide) | skip)
  all_goals (intro _ _ _; cases a1 <;> cases a2 <;> cases a3 <;> first | exact absurd qa (by decide) | decide)
/-- **6. And it is no name.** -/
theorem extra_is_no_name : ¬ ∃ c : V3 → Bool, ∀ p r, q3 p = true → q3 r = true → B3 p r = true → extra p r = names three c p r := by
  rintro ⟨c, h⟩
  have h1 := h x3 y3 rfl rfl rfl; have h2 := h x3 z3 rfl rfl rfl; have h3 := h y3 z3 rfl rfl rfl
  have h4 := h (add3 x3 y3) (add3 x3 z3) rfl rfl rfl
  have g1 : false = xor (xor (c x3) (c y3)) (c (add3 x3 y3)) := h1
  have g2 : false = xor (xor (c x3) (c z3)) (c (add3 x3 z3)) := h2
  have g3 : false = xor (xor (c y3) (c z3)) (c (add3 y3 z3)) := h3
  have g4 : true = xor (xor (c (add3 x3 y3)) (c (add3 x3 z3))) (c (add3 y3 z3)) := h4
  revert g1 g2 g3 g4
  cases c x3 <;> cases c y3 <;> cases c z3 <;> cases c (add3 x3 y3) <;> cases c (add3 x3 z3) <;> cases c (add3 y3 z3) <;> decide
/-- **7. It does not carry:** turned both by x, y and z give [[y, x], [z, x]], which means what [y, z] means and is answered otherwise. -/
theorem extra_does_not_carry : ¬ Carries three extra := by
  intro h
  have t := both_makers_turned three extra h x3 y3 z3 rfl rfl rfl rfl rfl rfl false false false
  revert t; decide
end TurnCarriesFiring
#print axioms TurnCarriesFiring.one_bit_for_each_plane
#print axioms TurnCarriesFiring.both_makers_turned
#print axioms TurnCarriesFiring.the_sign_carries
#print axioms TurnCarriesFiring.sum_carries
#print axioms TurnCarriesFiring.u_is_silent
#print axioms TurnCarriesFiring.extra_singles_none
#print axioms TurnCarriesFiring.extra_is_no_name
#print axioms TurnCarriesFiring.extra_does_not_carry
