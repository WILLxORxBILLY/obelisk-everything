/-! # One turn changes one member of a silent set (step 72). Lean 4.15.0 core, no Mathlib.
Words used: a *charge plane* is one started other pair with is, isn't, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent
set* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added.
The turn by a charged a sends x to a + x when they are other, and leaves x alone when they are silent (F18). -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace OneTurnOneMember
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
structure Frame : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
def turn (a x : V) : V := if B a x then add a x else x
variable {add z B q}

/-- **1. One turn changes at most one independent member.** If the turn by a changes both f and g, it leaves f + g alone. -/
theorem two_changed_members_share_one (W : Frame add z B q) (a f g : V) (hf : B a f = true) (hg : B a g = true) :
    turn add B a (add f g) = add f g := by
  have : B a (add f g) = false := by rw [W.Bsymm, W.Badd, W.Bsymm f, W.Bsymm g, hf, hg]; rfl
  unfold turn; rw [this]; rfl

/-- The changed member f is replaced by a + f, which is uncharged and silent to every member that stays. -/
theorem replaced_by_a_member (W : Frame add z B q) (a f k : V) (ha : q a = true) (hf : q f = false) (h : B a f = true)
    (stays : B a k = false) (inSet : B f k = false) : q (add a f) = false ∧ B (add a f) k = false := by
  refine ⟨?_, ?_⟩
  · rw [W.charge, ha, hf, h]; rfl
  · rw [W.Badd, stays, inSet]; rfl

/-- **2.** Let f be in one full set and g in another, and let them be other. Then a = f + g is charged, its turn sends f to g, and it leaves alone
every member that the two sets share. -/
theorem a_turn_settles_one_difference (W : Frame add z B q) (f g : V) (hf : q f = false) (hg : q g = false) (h : B f g = true) :
    q (add f g) = true ∧ turn add B (add f g) f = g ∧ ∀ k, B f k = false → B g k = false → turn add B (add f g) k = k := by
  refine ⟨by rw [W.charge, hf, hg, h]; rfl, ?_, fun k h1 h2 => ?_⟩
  · have e : B (add f g) f = true := by rw [W.Badd, W.Bself, W.Bsymm g f, h]; rfl
    unfold turn; rw [if_pos e, W.comm f g, W.assoc, W.self, W.comm g z, W.zadd]
  · have e : B (add f g) k = false := by rw [W.Badd, h1, h2]; rfl
    unfold turn; rw [e]; rfl

/-- **3.** Take one member out of a full set. Two different profiles that could each make it full again are other to each other. -/
theorem replacements_are_other (f g : V) (fits : V → Prop) (oneOnly : ∀ x y, fits x → fits y → x ≠ y → ¬ (B x y = false))
    (hf : fits f) (hg : fits g) (h : f ≠ g) : B f g = true := by
  cases e : B f g
  · exact absurd e (oneOnly f g hf hg h)
  · rfl

/-- **4.** After one member is taken out, count the profiles silent to the rest: r uncharged (neither included) and a charged. The signed count of
step 70 doubles: from 1 to 2 when nothing was left over, from −2 to −4 when a plane was. So there are 4 profiles, or 16. -/
theorem closed_count (r a : Int) (words : r + a = 4) (count : r - a = 2) : r - 1 = 2 ∧ a = 1 := by omega
theorem open_count (r a : Int) (words : r + a = 16) (count : r - a = -4) : r - 1 = 5 ∧ a = 10 := by omega

/-- **5. The four-step clock.** On words, with a·a = −1 (e is the sign): f goes to a·f, then to −f, then to −a·f, then back. -/
theorem four_turns_return {G : Type} (mul : G → G → G) (one e : G) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a) (ec : ∀ g, mul e g = mul g e) (ee : mul e e = one) (a f : G) (aa : mul a a = e) :
    mul a (mul a f) = mul e f ∧ mul a (mul a (mul a f)) = mul e (mul a f) ∧ mul a (mul a (mul a (mul a f))) = f := by
  have s : ∀ x, mul a (mul a x) = mul e x := fun x => by rw [← assoc, aa]
  refine ⟨s f, s _, ?_⟩
  rw [s, s, ← assoc, ee, one_mul]
end OneTurnOneMember
#print axioms OneTurnOneMember.two_changed_members_share_one
#print axioms OneTurnOneMember.replaced_by_a_member
#print axioms OneTurnOneMember.a_turn_settles_one_difference
#print axioms OneTurnOneMember.replacements_are_other
#print axioms OneTurnOneMember.closed_count
#print axioms OneTurnOneMember.open_count
#print axioms OneTurnOneMember.four_turns_return
