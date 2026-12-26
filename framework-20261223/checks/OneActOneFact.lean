/-! # One act, one fact (step 72). Lean 4.15.0 core, no Mathlib. See `related/One-act-one-fact.md`.
Facts held are readable words, all silent to each other. The turn by an actor a sends a word x to a + x when they are other, and
leaves it alone when they are silent (F18). `q` is the charge: true = acts, false = can be read. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace OneActOneFact
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool) (q : V → Bool)
structure World : Prop where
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

/-- **1. One act changes at most one independent fact.** If the act a changes both f and g, it leaves f + g alone. So everything
held is one changed fact together with facts that stay. -/
theorem two_changed_facts_share_one (W : World add z B q) (a f g : V) (hf : B a f = true) (hg : B a g = true) :
    turn add B a (add f g) = add f g := by
  have : B a (add f g) = false := by rw [W.Bsymm, W.Badd, W.Bsymm f, W.Bsymm g, hf, hg]; rfl
  unfold turn; rw [this]; rfl

/-- The changed fact is replaced by a fact: a + f can be read, and it is silent to every fact that stays. -/
theorem replaced_by_a_fact (W : World add z B q) (a f k : V) (ha : q a = true) (hf : q f = false) (h : B a f = true)
    (stays : B a k = false) (held : B f k = false) : q (add a f) = false ∧ B (add a f) k = false := by
  refine ⟨?_, ?_⟩
  · rw [W.charge, ha, hf, h]; rfl
  · rw [W.Badd, stays, held]; rfl

/-- **2. There is always an act that settles one difference.** Let f be held now, let g be held in the other state of knowledge, and
let them be other. Then a = f + g acts, it turns f into g, and it leaves every fact that the two states share. So the least number of
acts between two full sets of facts is the number of independent facts in which they differ. -/
theorem an_act_settles_one_difference (W : World add z B q) (f g : V) (hf : q f = false) (hg : q g = false) (h : B f g = true) :
    q (add f g) = true ∧ turn add B (add f g) f = g ∧ ∀ k, B f k = false → B g k = false → turn add B (add f g) k = k := by
  refine ⟨by rw [W.charge, hf, hg, h]; rfl, ?_, fun k h1 h2 => ?_⟩
  · have e : B (add f g) f = true := by rw [W.Badd, W.Bself, W.Bsymm g f, h]; rfl
    unfold turn; rw [if_pos e, W.comm f g, W.assoc, W.self, W.comm g z, W.zadd]
  · have e : B (add f g) k = false := by rw [W.Badd, h1, h2]; rfl
    unfold turn; rw [e]; rfl

/-- **3. The facts that could fill one gap are all other to each other.** Let one fact go from a full set, and let f and g be two
different words that could each make it full again. If they were silent, both could be held, and that is one fact too many. -/
theorem fillers_are_other (f g : V) (fillers : V → Prop) (oneGap : ∀ x y, fillers x → fillers y → x ≠ y → ¬ (B x y = false))
    (hf : fillers f) (hg : fillers g) (h : f ≠ g) : B f g = true := by
  cases e : B f g
  · exact absurd e (oneGap f g hf hg h)
  · rfl

/-- **4. Closed: forced. Open: free.** After one fact is let go, count the words apart from the facts that stay: r can be read
("nothing" included) and a act. The signed count of step 70 doubles when a fact is let go: from 1 to 2 when nothing was left, from −2
to −4 when a witness was left. Closed: 4 words. Open: 16 words. -/
theorem closed_gap (r a : Int) (words : r + a = 4) (count : r - a = 2) : r - 1 = 2 ∧ a = 1 := by omega
theorem open_gap (r a : Int) (words : r + a = 16) (count : r - a = -4) : r - 1 = 5 ∧ a = 10 := by omega

/-- **5. The four-step clock.** On words, with a·a = −1 (e is the sign): f goes to a·f, then to −f, then to −a·f, then back. -/
theorem four_step_clock {G : Type} (mul : G → G → G) (one e : G) (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a) (ec : ∀ g, mul e g = mul g e) (ee : mul e e = one) (a f : G) (aa : mul a a = e) :
    mul a (mul a f) = mul e f ∧ mul a (mul a (mul a f)) = mul e (mul a f) ∧ mul a (mul a (mul a (mul a f))) = f := by
  have s : ∀ x, mul a (mul a x) = mul e x := fun x => by rw [← assoc, aa]
  refine ⟨s f, s _, ?_⟩
  rw [s, s, ← assoc, ee, one_mul]
end OneActOneFact
#print axioms OneActOneFact.two_changed_facts_share_one
#print axioms OneActOneFact.replaced_by_a_fact
#print axioms OneActOneFact.an_act_settles_one_difference
#print axioms OneActOneFact.fillers_are_other
#print axioms OneActOneFact.closed_gap
#print axioms OneActOneFact.open_gap
#print axioms OneActOneFact.four_step_clock
