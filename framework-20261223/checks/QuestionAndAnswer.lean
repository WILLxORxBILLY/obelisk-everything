/-! # A change is a question, and its answer is an order (step 74). Lean 4.15.0 core, no Mathlib. See `related/Question-and-answer.md`.
Held facts are readable words, silent to each other. A question is a readable word g. `q`: true = acts, false = can be read. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace QuestionAndAnswer
section Labels
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (q : V → Bool)
def turn (a x : V) : V := if B a x then add a x else x
variable {add B q}

/-- **1. The question says which fact goes.** To hold an answer to g, every held fact that is other to g must go. If f and x both
are, then x + f is silent to g and stays. So exactly one independent fact goes, and g alone says which. -/
theorem question_says_which_fact_goes (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (f x g : V)
    (hf : B f g = true) (hx : B x g = true) : B (add x f) g = false := by rw [Badd, hf, hx]; rfl

/-- The old fact and the question together are an act, and it is the one of step 72. -/
theorem fact_and_question_make_an_act (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)) (f g : V)
    (hf : q f = false) (hg : q g = false) (h : B f g = true) : q (add f g) = true := by rw [charge, hf, hg, h]; rfl

/-- **5. The witness that is left can change the question, and no fact.** Let l act and be silent to every held fact. It leaves the
facts alone. If it is other to the question g, it turns g into l + g, which is again a question, and it asks for the same fact to go. -/
theorem leftover_changes_only_the_question (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w))
    (charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)) (held : V → Prop) (l g : V) (hl : q l = true)
    (still : ∀ x, held x → B l x = false) (hg : q g = false) (h : B l g = true) :
    (∀ x, held x → turn add B l x = x) ∧ turn add B l g = add l g ∧ q (add l g) = false ∧ ∀ x, held x → B (add l g) x = B g x := by
  refine ⟨fun x hx => ?_, ?_, ?_, fun x hx => ?_⟩
  · unfold turn; rw [still x hx]; rfl
  · unfold turn; rw [if_pos h]
  · rw [charge, hl, hg, h]; rfl
  · rw [Badd, still x hx]; cases B g x <;> rfl
end Labels

section Words
variable {G : Type} (mul : G → G → G) (one e : G)
/-- **2. The two answers are the two orders.** Let f be held and g asked, both readable, and other to each other. The act g·f turns
the fact f into g. The act f·g turns it into −g. They are the same act up to the sign: g·f = −(f·g). -/
theorem two_orders_two_answers (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one_mul : ∀ a, mul one a = a)
    (mul_one : ∀ a, mul a one = a) (ee : mul e e = one) (f g : G) (ff : mul f f = one) (other : mul f g = mul e (mul g f)) :
    mul (mul g f) f = g ∧ mul (mul f g) f = mul e g ∧ mul g f = mul e (mul f g) := by
  refine ⟨by rw [assoc, ff, mul_one], ?_, ?_⟩
  · rw [other, assoc e, assoc g, ff, mul_one]
  · rw [other, ← assoc, ee, one_mul]

/-- **4. Asking back does not bring the old answer back.** After g, ask f again. The two orders now turn g into f and into −f. So what
was held before cannot be read off: both old answers lead to the same two places. -/
theorem asking_back_forgets (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (mul_one : ∀ a, mul a one = a)
    (f g : G) (gg : mul g g = one) (other : mul g f = mul e (mul f g)) :
    mul (mul f g) g = f ∧ mul (mul g f) g = mul e f := by
  refine ⟨by rw [assoc, gg, mul_one], ?_⟩
  rw [other, assoc e, assoc f, gg, mul_one]
end Words

/-- **3. Chance is no priority.** Give the order "g, then f" the weight p and the order "f, then g" the weight p'. With no priority
between what is held and what is asked, p = p'. Then the answers +1 and −1 have equal weight, and the reading is 0: a fair coin. -/
theorem no_priority_is_a_fair_coin (p p' total : Int) (all : p + p' = total) (noPriority : p = p') :
    p * 1 + p' * (-1) = 0 ∧ 2 * p = total := by omega
end QuestionAndAnswer
#print axioms QuestionAndAnswer.question_says_which_fact_goes
#print axioms QuestionAndAnswer.fact_and_question_make_an_act
#print axioms QuestionAndAnswer.leftover_changes_only_the_question
#print axioms QuestionAndAnswer.two_orders_two_answers
#print axioms QuestionAndAnswer.asking_back_forgets
#print axioms QuestionAndAnswer.no_priority_is_a_fair_coin
