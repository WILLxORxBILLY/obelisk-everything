/-! # Order is read everywhere or nowhere. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Step 104 asks what kind of reading lasts when firing is repeated. Two things were left open there: that the answers "add up" was a demand on the view, and more than
one pair was only counted. Here: "adds up" follows from losing nothing, and the rest holds in every frame. -/
namespace OrderEverywhere
/-! ## 1. Losing nothing -/
/-- how a made thing is answered, given the answers e and e' on its two makers. It loses nothing when the answer on the made thing and on one maker
give back the answer on the other maker. -/
def LosesNothing (f : Bool → Bool → Bool) : Prop := (∀ e d e', f e e' = f d e' → e = d) ∧ ∀ e e' d', f e e' = f e d' → e' = d'
/-- **1. Forced.** If nothing is lost, the answers add up, but for one constant bit. -/
theorem then_it_adds_up (f : Bool → Bool → Bool) (h : LosesNothing f) (e e' : Bool) : f e e' = xor (xor e e') (f false false) := by
  have key : ∀ w x y z : Bool, w ≠ y → x ≠ z → w ≠ x →
      w = xor (xor false false) w ∧ x = xor (xor false true) w ∧ y = xor (xor true false) w ∧ z = xor (xor true true) w := by decide
  have k := key (f false false) (f false true) (f true false) (f true true)
    (fun i => Bool.noConfusion (h.1 _ _ _ i)) (fun i => Bool.noConfusion (h.1 _ _ _ i)) (fun i => Bool.noConfusion (h.2 _ _ _ i))
  cases e <;> cases e'
  · exact k.1
  · exact k.2.1
  · exact k.2.2.1
  · exact k.2.2.2
/-- and such an answer does lose nothing -/
theorem adding_up_loses_nothing (k : Bool) : LosesNothing fun e e' => xor (xor e e') k :=
  ⟨fun e d e' => by cases e <;> cases d <;> cases e' <;> cases k <;> decide, fun e e' d' => by cases e <;> cases e' <;> cases d' <;> cases k <;> decide⟩
/-! ## 2. Every frame -/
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
/-- names do not touch what the rule tells of the order; so what it tells is the same after every turn -/
theorem tells_turned (b : W.V → W.V → Bool) (h : SinglesNone W b) (a p r : W.V) (qa : W.q a = true) (qp : W.q p = true) (qr : W.q r = true)
    (o : W.B p r = true) : tells W b (turn W a p) (turn W a r) = tells W b p r := by
  obtain ⟨c, hc⟩ := h a qa
  unfold tells
  rw [hc p r qp qr o, hc r p qr qp (by rw [W.Bsymm]; exact o), names_symm W c r p]
  cases b p r <;> cases b r p <;> cases names W c p r <;> rfl
theorem tells_symm (b : W.V → W.V → Bool) (p r : W.V) : tells W b p r = tells W b r p := Bool.xor_comm _ _
/-- one turn takes (p, r) to (p, r') when r and r' are other -/
theorem one_turn (b : W.V → W.V → Bool) (h : SinglesNone W b) (p r r' : W.V) (qp : W.q p = true) (qr : W.q r = true) (qr' : W.q r' = true)
    (o : W.B p r = true) (o' : W.B p r' = true) (l : W.B r r' = true) : tells W b p r' = tells W b p r := by
  have qa : W.q (W.add r r') = true := by rw [W.charge, qr, qr', l]; rfl
  have t := tells_turned W b h (W.add r r') p r qa qp qr o
  have e1 : turn W (W.add r r') p = p := by
    unfold turn; rw [W.Bsymm p, W.Badd, W.Bsymm r p, W.Bsymm r' p, o, o']; rfl
  have e2 : turn W (W.add r r') r = r' := by
    unfold turn; rw [W.Bsymm r, W.Badd, W.Bself, W.Bsymm r' r, l]
    show W.add r (W.add r r') = r'
    rw [W.comm r (W.add r r'), W.comm r r', W.back]
  rw [e1, e2] at t; exact t
/-- **2. Two pairs with one member in common:** the order is told in both or in neither. -/
theorem shared_member (b : W.V → W.V → Bool) (h : SinglesNone W b) (p r r' : W.V) (qp : W.q p = true) (qr : W.q r = true) (qr' : W.q r' = true)
    (o : W.B p r = true) (o' : W.B p r' = true) : tells W b p r' = tells W b p r := by
  cases l : W.B r r' with
  | true => exact one_turn W b h p r r' qp qr qr' o o' l
  | false =>
    -- go by r + p, which is other to p and to r'
    have q2 : W.q (W.add r p) = true := by rw [W.charge, qr, qp, W.Bsymm r p, o]; rfl
    have o2 : W.B p (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, W.Bsymm r p, o]; rfl
    have l1 : W.B r (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, o]; rfl
    have l2 : W.B (W.add r p) r' = true := by rw [W.Badd, l, o']; rfl
    rw [one_turn W b h p (W.add r p) r' qp q2 qr' o2 o' l2, one_turn W b h p r (W.add r p) qp qr q2 o o2 l1]
/-- charged meanings joined by a run of other pairs -/
inductive Linked : W.V → W.V → Prop
  | here (p : W.V) : Linked p p
  | step (p r s : W.V) : Linked p r → W.q r = true → W.q s = true → W.B r s = true → Linked p s
/-- **3. Everywhere or nowhere.** In every frame: a rule that singles out nothing tells the order of the makers at every firing that is linked to a given
one, or at none of them. -/
theorem everywhere_or_nowhere (b : W.V → W.V → Bool) (h : SinglesNone W b) (p r : W.V) (qp : W.q p = true) (qr : W.q r = true) (o : W.B p r = true)
    (p' : W.V) (l : Linked W p p') : ∀ r', W.q p' = true → W.q r' = true → W.B p' r' = true → tells W b p' r' = tells W b p r := by
  induction l with
  | here => intro r' _ qr' o'; exact shared_member W b h p r r' qp qr qr' o o'
  | step m s _ qm qs os ih =>
    intro r' _ qr' o'
    rw [shared_member W b h s m r' qs qm qr' (by rw [W.Bsymm]; exact os) o', tells_symm, ih s qm qs os]
/-! ## 3. The sign is such a rule, in every frame -/
/-- **4.** Any rule β that adds up, leaves the comparison when the order is changed, and has the charge as its square: that is the order sign (step 26). It singles out nothing. -/
theorem the_sign_is_one (β : W.V → W.V → Bool) (l : ∀ x y w, β (W.add x y) w = xor (β x w) (β y w)) (r : ∀ x y w, β w (W.add x y) = xor (β w x) (β w y))
    (cmp : ∀ x y, xor (β x y) (β y x) = W.B x y) (sq : ∀ x, β x x = W.q x) : SinglesNone W β := by
  intro a qa
  refine ⟨fun p => W.B p a && β p a, fun p s _ _ _ => ?_⟩
  have c1 := cmp a s; have c2 := sq a; rw [qa] at c2
  have c3 : W.B a s = W.B s a := W.Bsymm a s
  rw [c3] at c1
  -- the identity on values: P, R say whether p, s are other to a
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
theorem and_it_tells (β : W.V → W.V → Bool) (cmp : ∀ x y, xor (β x y) (β y x) = W.B x y) (p r : W.V) (o : W.B p r = true) : tells W β p r = true := by
  unfold tells; rw [cmp, o]
/-- **5. So of the order, a rule that singles out nothing reads what the sign reads, or nothing,** on everything that is linked. -/
theorem order_is_the_sign (b β : W.V → W.V → Bool) (h : SinglesNone W b) (cmp : ∀ x y, xor (β x y) (β y x) = W.B x y)
    (p r : W.V) (qp : W.q p = true) (qr : W.q r = true) (o : W.B p r = true) :
    (∀ p' r', Linked W p p' → W.q p' = true → W.q r' = true → W.B p' r' = true → tells W b p' r' = false) ∨
    (∀ p' r', Linked W p p' → W.q p' = true → W.q r' = true → W.B p' r' = true → tells W b p' r' = tells W β p' r') := by
  cases e : tells W b p r with
  | false => exact .inl fun p' r' l q1 q2 o' => by rw [everywhere_or_nowhere W b h p r qp qr o p' l r' q1 q2 o', e]
  | true => exact .inr fun p' r' l q1 q2 o' => by rw [everywhere_or_nowhere W b h p r qp qr o p' l r' q1 q2 o', e, and_it_tells W β cmp p' r' o']
end OrderEverywhere
#print axioms OrderEverywhere.then_it_adds_up
#print axioms OrderEverywhere.adding_up_loses_nothing
#print axioms OrderEverywhere.shared_member
#print axioms OrderEverywhere.everywhere_or_nowhere
#print axioms OrderEverywhere.the_sign_is_one
#print axioms OrderEverywhere.order_is_the_sign
