import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic

namespace Recovery
variable {X Y E R : Type}

def readBit (b : X → Bool) (s : X × Bool) : X × Bool :=
  (s.1, xor s.2 (b s.1))

theorem clean (b : X → Bool) (x : X) :
    readBit b (x,false) = (x,b x) := by simp [readBit]

theorem echo (b : X → Bool) (s : X × Bool) :
    readBit b (readBit b s) = s := by
  obtain ⟨x,a⟩ := s
  cases a <;> cases h : b x <;> simp [readBit,h]

theorem redundant (b : X → Bool) (x : X) :
    readBit b (x,b x) = (x,false) := by
  rw [← clean b x, echo]

theorem noExport (f : X → Y) (g : X → E)
    (h : Function.Injective (fun x => (f x,g x))) (c : ∀ x y, g x = g y) :
    Function.Injective f := by
  intro x y eq
  exact h (Prod.ext eq (c x y))

theorem capacity [Fintype X] [Fintype R] [Fintype E]
    (F : X × R → Y × E) (h : Function.Injective F)
    (y : Y) (reset : ∀ p, (F p).1 = y) :
    Fintype.card X * Fintype.card R ≤ Fintype.card E := by
  rw [← Fintype.card_prod]
  apply Fintype.card_le_of_injective (fun p => (F p).2)
  intro p q eq
  exact h (Prod.ext ((reset p).trans (reset q).symm) eq)

theorem history [Fintype R] [Fintype E] (n : ℕ)
    (F : (Fin n → Bool) × R → Y × E) (h : Function.Injective F)
    (y : Y) (reset : ∀ p, (F p).1 = y) :
    2^n * Fintype.card R ≤ Fintype.card E := by
  simpa using capacity F h y reset

theorem attain [Fintype X] [Fintype R] [Fintype E]
    (y : Y) (size : Fintype.card X * Fintype.card R ≤ Fintype.card E) :
    ∃ F : X × R → Y × E, Function.Injective F ∧ ∀ p, (F p).1 = y := by
  rw [← Fintype.card_prod] at size
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le size
  exact ⟨fun p => (y,g p),fun _ _ h => g.injective (congrArg Prod.snd h),fun _ => rfl⟩

#print axioms echo
#print axioms history
#print axioms attain
end Recovery

namespace Recovery
variable {E : Type}
def safe (U : Bool × E → Bool × E) : ℕ → E → Prop
  | 0, _ => True
  | n+1, e => ∀ b, (U (b,e)).1 = false ∧ safe U n (U (b,e)).2

open scoped Classical in
noncomputable def count [Fintype E] (U : Bool × E → Bool × E) (n : ℕ) :=
  Fintype.card {e // safe U n e}

open scoped Classical in
theorem halves [Fintype E] (U : Bool × E → Bool × E)
    (h : Function.Injective U) (n : ℕ) :
    2 * count U (n+1) ≤ count U n := by
  unfold count
  rw [← Fintype.card_bool, ← Fintype.card_prod]
  have step (p : Bool × {e // safe U (n+1) e}) :
      (U (p.1,p.2.val)).1 = false ∧ safe U n (U (p.1,p.2.val)).2 := by
    have hp := p.2.property
    rw [safe] at hp
    exact hp p.1
  apply Fintype.card_le_of_injective
    (fun p => (⟨(U (p.1,p.2.val)).2,(step p).2⟩ : {e // safe U n e}))
  intro p q eq
  have eq' : (p.1,p.2.val) = (q.1,q.2.val) :=
    h (Prod.ext ((step p).1.trans (step q).1.symm) (congrArg Subtype.val eq))
  exact Prod.ext (congrArg (@Prod.fst Bool E) eq') (Subtype.ext (congrArg (@Prod.snd Bool E) eq'))

open scoped Classical in
theorem lifetime [Fintype E] (U : Bool × E → Bool × E)
    (h : Function.Injective U) (n : ℕ) :
    2^n * count U n ≤ Fintype.card E := by
  induction n with
  | zero =>
    rw [pow_zero, one_mul]
    unfold count
    exact Fintype.card_le_of_injective _ Subtype.val_injective
  | succ n ih =>
    rw [pow_succ, mul_assoc]
    exact le_trans (Nat.mul_le_mul_left _ (halves U h n)) ih

#print axioms lifetime
end Recovery
