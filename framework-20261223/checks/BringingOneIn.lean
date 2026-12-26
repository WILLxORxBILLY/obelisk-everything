/-! # Bringing one profile into a full silent set (step 74). Lean 4.15.0 core, no Mathlib.
Words used: a *charge plane* is one started other pair with is, isn't, both and neither (F5, F8). A profile is *charged* or *uncharged* (chain step 23). A *silent
set* is a set of uncharged profiles, all silent to each other; it is *full* when no other can be added.
g is an uncharged profile that is not in the set. `q`: true = charged, false = uncharged. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace BringingOneIn
section Labels
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (q : V → Bool)
def turn (a x : V) : V := if B a x then add a x else x
variable {add B q}

/-- **1.** Every member that is other to g has to go if g comes in. If f and x are both other to g, then x + f is silent to g and stays. So exactly
one independent member goes, and g says which. -/
theorem it_says_which_member_goes (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (f x g : V)
    (hf : B f g = true) (hx : B x g = true) : B (add x f) g = false := by rw [Badd, hf, hx]; rfl

/-- f + g is charged, and its turn is the one of step 72. -/
theorem member_and_g_make_a_turn (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)) (f g : V)
    (hf : q f = false) (hg : q g = false) (h : B f g = true) : q (add f g) = true := by rw [charge, hf, hg, h]; rfl

/-- **4.** Let l be charged and silent to every member. Its turn leaves the set alone. If l is other to g, it sends g to l + g, which is uncharged
and takes the place of the same member. -/
theorem left_over_turns_keep_the_set (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w))
    (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)) (inSet : V → Prop) (l g : V) (hl : q l = true)
    (still : ∀ x, inSet x → B l x = false) (hg : q g = false) (h : B l g = true) :
    (∀ x, inSet x → turn add B l x = x) ∧ turn add B l g = add l g ∧ q (add l g) = false ∧ ∀ x, inSet x → B (add l g) x = B g x := by
  refine ⟨fun x hx => ?_, ?_, ?_, fun x hx => ?_⟩
  · unfold turn; rw [still x hx]; rfl
  · unfold turn; rw [if_pos h]
  · rw [charge, hl, hg, h]; rfl
  · rw [Badd, still x hx]; cases B g x <;> rfl
end Labels

section Words
variable {G : Type} (mul : G → G → G) (one e : G)
/-- **2. The two orders give the two signs.** The turn by the word g·f sends the word f to g; the turn by f·g sends it to −g; and g·f = −(f·g). -/
theorem two_orders_two_signs (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one_mul : ∀ a, mul one a = a)
    (mul_one : ∀ a, mul a one = a) (ee : mul e e = one) (f g : G) (ff : mul f f = one) (other : mul f g = mul e (mul g f)) :
    mul (mul g f) f = g ∧ mul (mul f g) f = mul e g ∧ mul g f = mul e (mul f g) := by
  refine ⟨by rw [assoc, ff, mul_one], ?_, ?_⟩
  · rw [other, assoc e, assoc g, ff, mul_one]
  · rw [other, ← assoc, ee, one_mul]

/-- **3.** Bring f back in afterwards. The two orders now send g to f and to −f. So the sign that f had is not recovered unless the order was kept. -/
theorem going_back_forgets_the_order (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (mul_one : ∀ a, mul a one = a)
    (f g : G) (gg : mul g g = one) (other : mul g f = mul e (mul f g)) :
    mul (mul f g) g = f ∧ mul (mul g f) g = mul e f := by
  refine ⟨by rw [assoc, gg, mul_one], ?_⟩
  rw [other, assoc e, assoc f, gg, mul_one]
end Words

/-- With no priority between the two orders (decision 3), p = p'. Then +1 and −1 have equal weight, and the reading is 0. -/
theorem no_priority_cancels (p p' total : Int) (all : p + p' = total) (noPriority : p = p') :
    p * 1 + p' * (-1) = 0 ∧ 2 * p = total := by omega
end BringingOneIn
#print axioms BringingOneIn.it_says_which_member_goes
#print axioms BringingOneIn.member_and_g_make_a_turn
#print axioms BringingOneIn.left_over_turns_keep_the_set
#print axioms BringingOneIn.two_orders_two_signs
#print axioms BringingOneIn.going_back_forgets_the_order
#print axioms BringingOneIn.no_priority_cancels
