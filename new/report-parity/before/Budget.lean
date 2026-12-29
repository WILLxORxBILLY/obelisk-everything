import Init
namespace Budget
set_option autoImplicit false
variable {X A : Type}

abbrev SumBit (X : Type) := (X → Bool) → Bool
def add (p q : X → Bool) := fun x => p x ^^ q x
def weight (m : SumBit X) (p : X → Bool) : SumBit X := fun g => m fun x => p x && g x
def Linear (m : SumBit X) := ∀ p q, m (add p q) = (m p ^^ m q)
def one (X : Type) := fun _ : X => true

theorem weighted {m : SumBit X} (h : Linear m) (p : X → Bool) : Linear (weight m p) := by
  intro u v
  unfold weight
  rw [← h]
  congr 1
  funext x
  unfold add
  cases e : p x <;> simp [e]

def xorSum (m k : SumBit X) : SumBit X := fun g => m g ^^ k g
theorem weight_add {m : SumBit X} (h : Linear m) (p q : X → Bool) :
    weight m (add p q) = xorSum (weight m p) (weight m q) := by
  funext g
  unfold xorSum weight
  rw [← h]
  congr 1
  funext x
  unfold add
  cases e : g x <;> simp [e]

/-- Include the constant one among the named columns. Repetitions allowed. -/
def Moments (q : A → X → Bool) (m : SumBit X) : Nat → Prop
  | 0 => m (one X) = false
  | n+1 => ∀ i, Moments q (weight m (q i)) n

variable {q : A → X → Bool} {m : SumBit X} {d : Nat}

theorem combine {k : SumBit X} (a : Moments q m d) (b : Moments q k d) :
    Moments q (xorSum m k) d := by
  induction d generalizing m k with
  | zero =>
    rw [Moments] at *
    unfold xorSum
    rw [a,b]; rfl
  | succ d ih =>
    rw [Moments] at a b ⊢
    intro i
    exact ih (a i) (b i)

inductive Question (q : A → X → Bool) : (X → Bool) → Prop where
  | col (i : A) : Question q (q i)
  | xor {p r} : Question q p → Question q r → Question q (add p r)

theorem restrict (lin : Linear m) (even : Moments q m (d+1)) {p} (a : Question q p) :
    Moments q (weight m p) d := by
  induction a with
  | col i => exact (show ∀ i, Moments q (weight m (q i)) d from even) i
  | @xor p r _ _ u v => rw [weight_add lin]; exact combine u v

inductive Tree (q : A → X → Bool) : Nat → (X → Bool) → Prop where
  | stop (d : Nat) (b : Bool) : Tree q d (fun _ => b)
  | ask {d p u v} : Question q p → Tree q d u → Tree q d v →
      Tree q (d+1) (fun x => if p x then u x else v x)

theorem constant (unit : ∃ i, q i = one X) (even : Moments q m d) : m (one X) = false := by
  obtain ⟨i,e⟩ := unit
  induction d with
  | zero => exact even
  | succ d ih =>
    rw [Moments] at even
    have h := even i
    rw [e,show weight m (one X) = m by funext g; simp [one,weight]] at h
    exact ih h

theorem obstruction (unit : ∃ i, q i = one X) (lin : Linear m)
    (even : Moments q m d) {g} (t : Tree q d g) : m g = false := by
  induction t generalizing m with
  | stop d b =>
    cases b with
    | true => exact constant unit even
    | false =>
      have e := lin (one X) (one X)
      rw [Bool.xor_self] at e
      exact e
  | @ask n p u v a _ _ l r =>
    obtain ⟨i,h⟩ := unit
    have pos := l (weighted lin p) (restrict lin even a)
    have neg := r (weighted lin (add (q i) p)) (restrict lin even (.xor (.col i) a))
    unfold weight at pos neg
    have split : (fun x => if p x then u x else v x) =
        add (fun x => p x && u x) (fun x => add (q i) p x && v x) := by
      funext x
      rw [h]
      cases e : p x <;> simp [one,add,e]
    rw [split,lin,pos,neg]; rfl

#print axioms weighted
#print axioms weight_add
#print axioms combine
#print axioms restrict
#print axioms constant
#print axioms obstruction
end Budget
