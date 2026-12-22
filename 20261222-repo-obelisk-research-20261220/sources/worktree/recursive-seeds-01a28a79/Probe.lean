import Obelisk.Readings.PortRecovery
namespace Seeds
#print axioms Obelisk.recovery_iff_constant_on_fibres
abbrev P := Bool × Bool
def op (a b c : P) : P := (a.1 ^^ b.1 ^^ c.1, a.2 ^^ b.2 ^^ c.2)
inductive Generated (S : P → Prop) : P → Prop where
 | seed {x} : S x → Generated S x
 | compose {x y z} : Generated S x → Generated S y → Generated S z → Generated S (op x y z)
def Closed (S : P → Prop) := ∀ a b c, S a → S b → S c → S (op a b c)
theorem least (S T : P → Prop) (h : ∀ x, S x → T x) (c : Closed T) :
    ∀ x, Generated S x → T x := by
  intro x g
  induction g with
  | seed s => exact h _ s
  | compose _ _ _ ia ib ic => exact c _ _ _ ia ib ic
theorem generated_closed (S : P → Prop) : Closed (Generated S) := by
  intro a b c x y z
  exact .compose x y z
theorem null : ∀ x, ¬ Generated (fun _ => False) x := by
  intro x g
  induction g with
  | seed h => exact h
  | compose _ _ _ a _ _ => exact a
theorem idempotent (a : P) : op a a a = a := by
  rcases a with ⟨a,b⟩
  cases a <;> cases b <;> rfl
theorem singleton (a x : P) : Generated (fun y => y = a) x ↔ x = a := by
  constructor
  · intro g
    induction g with
    | seed h => exact h
    | compose _ _ _ ia ib ic => rw [ia,ib,ic,idempotent]
  · intro h
    exact .seed h
theorem two_closed (a b : P) : Closed (fun x => x = a ∨ x = b) := by
  rcases a with ⟨a₁,a₂⟩
  rcases b with ⟨b₁,b₂⟩
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
    intro x y z hx hy hz <;> rcases hx with rfl|rfl <;>
    rcases hy with rfl|rfl <;> rcases hz with rfl|rfl <;> decide
theorem two (a b x : P) : Generated (fun y => y = a ∨ y = b) x ↔ x = a ∨ x = b := by
  constructor
  · exact least _ _ (fun _ h => h) (two_closed a b) x
  · exact fun h => .seed h
def s3 (x : P) := x = (false,false) ∨ x = (true,false) ∨ x = (false,true)
theorem fourth : Generated s3 (true,true) := by
  have a : Generated s3 (false,false) := .seed (Or.inl rfl)
  have b : Generated s3 (true,false) := .seed (Or.inr (Or.inl rfl))
  have c : Generated s3 (false,true) := .seed (Or.inr (Or.inr rfl))
  exact .compose a b c
theorem all_four (x : P) : Generated s3 x := by
  rcases x with ⟨a,b⟩
  cases a <;> cases b
  · exact .seed (Or.inl rfl)
  · exact .seed (Or.inr (Or.inr rfl))
  · exact .seed (Or.inr (Or.inl rfl))
  · exact fourth
def read (_ : Bool) : Unit := ()
def target (w : Bool) := w
def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
theorem collision : ¬ Recovers read target := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)
theorem repair : Recovers (fun w => (read w,target w)) target := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  exact (Prod.mk.inj h).2
end Seeds
#print axioms Seeds.least
#print axioms Seeds.generated_closed
#print axioms Seeds.null
#print axioms Seeds.singleton
#print axioms Seeds.two
#print axioms Seeds.fourth
#print axioms Seeds.all_four
#print axioms Seeds.collision
#print axioms Seeds.repair
